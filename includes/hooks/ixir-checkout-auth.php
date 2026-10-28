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

function ixir_checkout_require_login()
{
    if (ixir_checkout_is_logged_in()) {
        return;
    }

    $root = function_exists('ixir_web_root') ? ixir_web_root() : '';
    $return = $root . '/sepet';

    if (session_status() === PHP_SESSION_NONE) {
        @session_start();
    }
    if (session_status() === PHP_SESSION_ACTIVE) {
        $_SESSION['loginurlredirect'] = $return;
        $_SESSION['ixir_checkout_return'] = $return;
    }

    header('Location: ' . $root . '/hesabim', true, 302);
    exit;
}

add_hook('UserLogin', 20, function () {
    $target = '';
    if (!empty($_SESSION['ixir_checkout_return'])) {
        $target = (string) $_SESSION['ixir_checkout_return'];
    } elseif (!empty($_SESSION['loginurlredirect']) && preg_match('#/sepet(?:/odeme)?/?$#', (string) $_SESSION['loginurlredirect'])) {
        $target = (string) $_SESSION['loginurlredirect'];
    }
    if ($target === '') {
        return;
    }
    unset($_SESSION['ixir_checkout_return']);
    $_SESSION['loginurlredirect'] = $target;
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
