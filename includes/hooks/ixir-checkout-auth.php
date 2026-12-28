<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_checkout_is_logged_in()
{
    if (function_exists('ixir_corporate_is_logged_in')) {
        return ixir_corporate_is_logged_in();
    }

    if (!empty($_SESSION['uid'])) {
        return true;
    }

    try {
        if (class_exists('\WHMCS\Authentication\CurrentUser')) {
            $current = new \WHMCS\Authentication\CurrentUser();
            if (method_exists($current, 'isAuthenticatedUser') && $current->isAuthenticatedUser()) {
                return true;
            }
            if (method_exists($current, 'user') && $current->user()) {
                return true;
            }
        }
    } catch (\Throwable $e) {
        // ignore
    }

    return false;
}

function ixir_checkout_return_url()
{
    $root = function_exists('ixir_web_root') ? ixir_web_root() : '';
    return rtrim($root, '/') . '/sepet/odeme';
}

function ixir_checkout_normalize_return_url($target)
{
    $target = trim((string) $target);
    if ($target === '') {
        return '';
    }

    if (preg_match('#/sepet/?$#i', $target)) {
        $target = preg_replace('#/sepet/?$#i', '/sepet/odeme', $target);
    }

    return $target;
}

function ixir_checkout_remember_return($return = null)
{
    $return = ixir_checkout_normalize_return_url($return ?: ixir_checkout_return_url());
    if ($return === '') {
        return;
    }

    if (session_status() === PHP_SESSION_NONE) {
        @session_start();
    }
    if (session_status() !== PHP_SESSION_ACTIVE) {
        return;
    }

    $_SESSION['loginurlredirect'] = $return;
    $_SESSION['ixir_checkout_return'] = $return;
}

function ixir_checkout_consume_return_url()
{
    if (session_status() === PHP_SESSION_NONE) {
        @session_start();
    }

    $candidates = [
        $_SESSION['ixir_checkout_return'] ?? '',
        $_SESSION['loginurlredirect'] ?? '',
    ];

    $target = '';
    foreach ($candidates as $candidate) {
        $candidate = ixir_checkout_normalize_return_url($candidate);
        if ($candidate === '') {
            continue;
        }
        if (preg_match('#/sepet(?:/odeme)?/?$#i', $candidate) || stripos($candidate, '/sepet/odeme') !== false) {
            $target = $candidate;
            break;
        }
    }

    if ($target === '') {
        return '';
    }

    unset($_SESSION['ixir_checkout_return'], $_SESSION['loginurlredirect']);
    return $target;
}

function ixir_checkout_redirect_to_return()
{
    $target = ixir_checkout_consume_return_url();
    if ($target === '') {
        return false;
    }

    if (!headers_sent()) {
        header('Location: ' . $target, true, 303);
        exit;
    }

    if (session_status() === PHP_SESSION_ACTIVE) {
        $_SESSION['ixir_checkout_return'] = $target;
        $_SESSION['loginurlredirect'] = $target;
    }

    return false;
}

function ixir_checkout_require_login()
{
    if (ixir_checkout_is_logged_in()) {
        return;
    }

    $root = function_exists('ixir_web_root') ? ixir_web_root() : '';
    ixir_checkout_remember_return(ixir_checkout_return_url());

    header('Location: ' . rtrim($root, '/') . '/hesabim', true, 302);
    exit;
}

add_hook('UserLogin', 999, function () {
    ixir_checkout_redirect_to_return();
});

add_hook('ClientLogin', 999, function () {
    ixir_checkout_redirect_to_return();
});

add_hook('ClientAreaPageCart', 1, function ($vars) {
    $isCheckout = !empty($vars['checkout'])
        || (isset($_GET['a']) && (string) $_GET['a'] === 'checkout')
        || (isset($_REQUEST['a']) && (string) $_REQUEST['a'] === 'checkout');

    if (!$isCheckout) {
        return [];
    }

    $method = strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET'));
    if ($method === 'POST' && !empty($_POST['checkout'])) {
        if (!ixir_checkout_is_logged_in()) {
            ixir_checkout_require_login();
        }
        return [];
    }

    if ($method === 'GET' || $method === 'HEAD') {
        ixir_checkout_require_login();
    }

    return [];
});
