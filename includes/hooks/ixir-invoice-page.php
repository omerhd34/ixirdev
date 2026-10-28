<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_invoice_is_bank_method($paymentMethod, $gateway = '')
{
    $hay = strtolower(trim((string) $paymentMethod . ' ' . (string) $gateway));
    if ($hay === '') {
        return false;
    }

    foreach (['havale', 'eft', 'banka', 'bank transfer', 'banktransfer', 'mailin', 'transfer'] as $needle) {
        if (strpos($hay, $needle) !== false) {
            return true;
        }
    }

    return false;
}

add_hook('ClientAreaPageViewInvoice', 1, function ($vars) {
    $method = (string) ($vars['paymentmethod'] ?? '');
    $gateway = (string) ($vars['paymentmodule'] ?? $vars['gateway'] ?? '');

    return [
        'ixirIsBankPay' => ixir_invoice_is_bank_method($method, $gateway) ? 1 : 0,
    ];
});

add_hook('ShoppingCartCheckoutCompletePage', 1, function ($vars) {
    $invoiceId = (int) ($vars['invoiceid'] ?? 0);
    if ($invoiceId <= 0) {
        return;
    }

    $root = '';
    if (function_exists('ixir_web_root')) {
        $root = rtrim((string) ixir_web_root(), '/');
    } elseif (!empty($vars['WEB_ROOT'])) {
        $root = rtrim((string) $vars['WEB_ROOT'], '/');
    }

    $target = ($root !== '' ? $root : '') . '/fatura/' . $invoiceId;
    if (!headers_sent()) {
        header('Location: ' . $target, true, 302);
        exit;
    }
});
