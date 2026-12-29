<?php

require_once __DIR__ . '/../../../init.php';
require_once __DIR__ . '/../../../includes/gatewayfunctions.php';
require_once __DIR__ . '/../../../includes/invoicefunctions.php';

use WHMCS\Database\Capsule;

$gateway = getGatewayVariables('iyzico');
if (empty($gateway['type'])) {
    http_response_code(503);
    exit('Module Not Activated');
}
require_once __DIR__ . '/../iyzico.php';

function iyzico_callback_process(array $gateway, $token)
{
    $result = iyzico_request($gateway, '/payment/iyzipos/checkoutform/auth/ecom/detail', [
        'locale' => 'tr',
        'conversationId' => bin2hex(random_bytes(8)),
        'token' => $token,
    ], 30);
    if (($result['status'] ?? '') === 'unreachable') {
        logTransaction($gateway['name'], ['errorMessage' => $result['errorMessage']], 'Ödeme sonucu sorgulanamadı');
        return ['retry', 0];
    }

    $log = array_intersect_key($result, array_flip([
        'status', 'paymentStatus', 'fraudStatus', 'paymentId', 'basketId', 'price', 'paidPrice', 'currency',
        'installment', 'cardAssociation', 'cardFamily', 'lastFourDigits', 'errorCode', 'errorMessage',
    ]));
    $invoiceId = iyzico_invoice_id($result['basketId'] ?? '');
    $invoice = $invoiceId ? Capsule::table('tblinvoices')->where('id', $invoiceId)->first(['id', 'userid']) : null;
    if (!$invoice) {
        return ['unknown', 0];
    }

    $state = (string) ($result['paymentStatus'] ?? '');
    if (in_array($state, ['INIT_BANK_TRANSFER', 'INIT_CREDIT', 'PENDING_CREDIT'], true)) {
        return ['pending', $invoiceId];
    }
    if (($result['status'] ?? '') !== 'success' || $state !== 'SUCCESS') {
        if ($state === 'FAILURE') {
            logTransaction($gateway['name'], $log, 'Başarısız');
        }
        return ['failed', $invoiceId];
    }
    if (!iyzico_result_is_signed($result, $gateway['secretKey'])) {
        logTransaction($gateway['name'], $log, 'İmza uyuşmadı, ödeme işlenmedi');
        return ['retry', $invoiceId];
    }
    $fraud = (string) ($result['fraudStatus'] ?? '');
    if ($fraud !== '1') {
        logTransaction($gateway['name'], $log, $fraud === '0' ? 'iyzico incelemesinde' : 'iyzico reddetti');
        return [$fraud === '0' ? 'pending' : 'failed', $invoiceId];
    }

    $paymentId = (string) ($result['paymentId'] ?? '');
    $amount = min((float) ($result['price'] ?? 0), (float) ($result['paidPrice'] ?? 0));
    if ($paymentId === '' || $amount <= 0) {
        logTransaction($gateway['name'], $log, 'Geçersiz tutar');
        return ['retry', $invoiceId];
    }

    $locked = Capsule::selectOne('SELECT GET_LOCK(?, 15) AS ok', ['iyzico_' . $paymentId]);
    if (empty($locked->ok)) {
        return ['retry', $invoiceId];
    }
    $recorded = static function () use ($paymentId) {
        return Capsule::table('tblaccounts')->where('gateway', 'iyzico')->where('transid', $paymentId)->exists();
    };
    if ($recorded()) {
        return ['paid', $invoiceId];
    }

    $paidCurrency = (int) Capsule::table('tblcurrencies')->where('code', strtoupper((string) ($result['currency'] ?? '')))->value('id');
    $clientCurrency = (int) Capsule::table('tblclients')->where('id', $invoice->userid)->value('currency');
    if (!$paidCurrency || !$clientCurrency) {
        logTransaction($gateway['name'], $log, 'Para birimi bulunamadı');
        return ['retry', $invoiceId];
    }
    if ($paidCurrency !== $clientCurrency) {
        $amount = convertCurrency($amount, $paidCurrency, $clientCurrency);
    }

    addInvoicePayment($invoiceId, $paymentId, $amount, 0, 'iyzico');
    if (!$recorded()) {
        logTransaction($gateway['name'], $log, 'Ödeme faturaya işlenemedi');
        return ['retry', $invoiceId];
    }
    logTransaction($gateway['name'], $log, 'Başarılı');
    return ['paid', $invoiceId];
}

$fromBrowser = isset($_POST['token']);
$input = $fromBrowser ? $_POST : json_decode((string) file_get_contents('php://input'), true);
$token = is_array($input) && is_string($input['token'] ?? null) ? $input['token'] : '';
$valid = (bool) preg_match('/^[A-Za-z0-9-]{8,100}$/D', $token);
[$state, $invoiceId] = $valid ? iyzico_callback_process($gateway, $token) : ['unknown', 0];

header_remove('Set-Cookie');
if (!$fromBrowser) {
    http_response_code($state === 'retry' ? 503 : 200);
    header('Content-Type: text/plain; charset=utf-8');
    exit($state === 'retry' ? 'RETRY' : 'OK');
}

$flags = ['paid' => 'paymentsuccess', 'failed' => 'paymentfailed', 'pending' => 'pendingreview', 'retry' => 'pendingreview'];
$target = rtrim((string) Capsule::table('tblconfiguration')->where('setting', 'SystemURL')->value('value'), '/') . ($invoiceId
    ? '/viewinvoice.php?id=' . $invoiceId . '&' . $flags[$state] . '=true'
    : '/clientarea.php?action=invoices');
header('Content-Type: text/html; charset=utf-8');
header('Cache-Control: no-store');
echo '<!DOCTYPE html><html lang="tr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Faturaya dönülüyor</title></head>'
    . '<body style="font-family:Arial,sans-serif;text-align:center;padding:48px 16px"><p>Faturanıza dönülüyor…</p>'
    . '<p><a href="' . htmlspecialchars($target, ENT_QUOTES, 'UTF-8') . '">Faturaya git</a></p>'
    . '<script>window.location.replace(' . json_encode($target, JSON_HEX_TAG | JSON_HEX_AMP) . ');</script></body></html>';
