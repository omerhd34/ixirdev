<?php

require_once __DIR__ . '/../../../init.php';
require_once __DIR__ . '/../../../includes/gatewayfunctions.php';
require_once __DIR__ . '/../../../includes/invoicefunctions.php';

use WHMCS\Database\Capsule;

$gateway = getGatewayVariables('tiko');
if (empty($gateway['type'])) {
    http_response_code(503);
    exit('Module Not Activated');
}
require_once __DIR__ . '/../tiko.php';

function tiko_callback_process(array $gateway, $orderId, $tries)
{
    $invoiceId = tiko_invoice_id($orderId);
    $invoice = $invoiceId ? Capsule::table('tblinvoices')->where('id', $invoiceId)->first(['id', 'userid']) : null;
    if (!$invoice) {
        return ['unknown', 0];
    }

    $merchantId = trim((string) $gateway['merchantId']);
    do {
        $answer = tiko_request($gateway, 'payment/status', [
            'MerchantId' => $merchantId,
            'OrderId' => $orderId,
            'Hash' => tiko_sign($merchantId . $orderId, $gateway),
        ], 20);
        $result = is_array($answer['Result'] ?? null) ? $answer['Result'] : [];
        $state = (string) ($result['Status'] ?? '');
        $tries--;
    } while ($tries > 0 && $state === '100' && sleep(2) === 0);

    $log = array_intersect_key($result, array_flip(['OrderId', 'TransId', 'Amount', 'Currency', 'Installment', 'Status', 'ErrorMsg']));
    if ((string) ($answer['Status'] ?? '') !== '200' || $state === '') {
        logTransaction($gateway['name'], [
            'OrderId' => $orderId,
            'Status' => $answer['Status'] ?? '',
            'Description' => $answer['Description'] ?? '',
        ], 'Ödeme sonucu sorgulanamadı');
        return ['retry', $invoiceId];
    }
    if ($state === '100') {
        return ['retry', $invoiceId];
    }
    if ((string) ($result['OrderId'] ?? '') !== $orderId
        || (string) ($result['MerchantId'] ?? '') !== $merchantId
        || !tiko_result_is_signed($result, $gateway)) {
        logTransaction($gateway['name'], $log, 'İmza uyuşmadı, ödeme işlenmedi');
        return ['retry', $invoiceId];
    }
    if ($state !== '200') {
        logTransaction($gateway['name'], $log, 'Başarısız');
        return ['failed', $invoiceId];
    }

    $amount = (float) ($result['Amount'] ?? 0);
    if ($amount <= 0) {
        logTransaction($gateway['name'], $log, 'Geçersiz tutar');
        return ['retry', $invoiceId];
    }

    $locked = Capsule::selectOne('SELECT GET_LOCK(?, 15) AS ok', ['tiko_' . $orderId]);
    if (empty($locked->ok)) {
        return ['retry', $invoiceId];
    }
    $recorded = static function () use ($orderId) {
        return Capsule::table('tblaccounts')->where('gateway', 'tiko')->where('transid', $orderId)->exists();
    };
    if ($recorded()) {
        return ['paid', $invoiceId];
    }

    $code = strtoupper((string) ($result['Currency'] ?? ''));
    $paidCurrency = (int) Capsule::table('tblcurrencies')->where('code', $code === 'TL' ? 'TRY' : $code)->value('id');
    $clientCurrency = (int) Capsule::table('tblclients')->where('id', $invoice->userid)->value('currency');
    if (!$paidCurrency || !$clientCurrency) {
        logTransaction($gateway['name'], $log, 'Para birimi bulunamadı');
        return ['retry', $invoiceId];
    }
    if ($paidCurrency !== $clientCurrency) {
        $amount = convertCurrency($amount, $paidCurrency, $clientCurrency);
    }

    addInvoicePayment($invoiceId, $orderId, $amount, 0, 'tiko');
    if (!$recorded()) {
        logTransaction($gateway['name'], $log, 'Ödeme faturaya işlenemedi');
        return ['retry', $invoiceId];
    }
    logTransaction($gateway['name'], $log, 'Başarılı');
    return ['paid', $invoiceId];
}

$fromBrowser = isset($_GET['siparis']);
$input = $fromBrowser ? ['OrderId' => $_GET['siparis']] : json_decode((string) file_get_contents('php://input'), true);
if (!is_array($input)) {
    $input = $_POST;
}
$orderId = is_string($input['OrderId'] ?? null) ? $input['OrderId'] : '';
[$state, $invoiceId] = tiko_callback_process($gateway, $orderId, $fromBrowser ? 3 : 1);

header_remove('Set-Cookie');
if (!$fromBrowser) {
    http_response_code($state === 'retry' ? 503 : 200);
    header('Content-Type: text/plain; charset=utf-8');
    exit($state === 'retry' ? 'RETRY' : 'OK');
}

$flags = ['paid' => 'paymentsuccess', 'failed' => 'paymentfailed', 'retry' => 'pendingreview'];
$target = rtrim((string) Capsule::table('tblconfiguration')->where('setting', 'SystemURL')->value('value'), '/') . ($invoiceId
    ? '/viewinvoice.php?id=' . $invoiceId . '&' . $flags[$state] . '=true'
    : '/clientarea.php?action=invoices');
header('Content-Type: text/html; charset=utf-8');
header('Cache-Control: no-store');
echo '<!DOCTYPE html><html lang="tr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Faturaya dönülüyor</title></head>'
    . '<body style="font-family:Arial,sans-serif;text-align:center;padding:48px 16px"><p>Faturanıza dönülüyor…</p>'
    . '<p><a target="_top" href="' . htmlspecialchars($target, ENT_QUOTES, 'UTF-8') . '">Faturaya git</a></p>'
    . '<script>(window.top || window).location.replace(' . json_encode($target, JSON_HEX_TAG | JSON_HEX_AMP) . ');</script></body></html>';
