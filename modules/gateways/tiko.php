<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function tiko_MetaData()
{
    return [
        'DisplayName' => 'Tiko',
        'APIVersion' => '1.1',
        'DisableLocalCreditCardInput' => true,
        'TokenisedStorage' => false,
    ];
}

function tiko_config()
{
    return [
        'FriendlyName' => ['Type' => 'System', 'Value' => 'Kredi Kartı Ödeme (Tiko)'],
        'merchantId' => [
            'FriendlyName' => 'Üye İşyeri No',
            'Type' => 'text',
            'Size' => '20',
            'Description' => 'Tiko tarafından verilen MerchantId',
        ],
        'secretKey' => ['FriendlyName' => 'API Anahtarı', 'Type' => 'password', 'Size' => '50', 'Description' => 'Tiko tarafından verilen secret'],
        'apiPassword' => ['FriendlyName' => 'API Parolası', 'Type' => 'password', 'Size' => '50', 'Description' => 'Tiko tarafından verilen password'],
        'testMode' => [
            'FriendlyName' => 'Test Modu',
            'Type' => 'yesno',
            'Default' => 'on',
            'Description' => 'Açıkken Tiko sandbox kullanılır, gerçek para çekilmez ve ödeme düğmesini yalnızca aynı tarayıcıda yönetici girişi yapmış kişi görür.',
        ],
    ];
}

function tiko_sign($text, array $params)
{
    return base64_encode(hash_hmac('sha256', $text . trim((string) $params['apiPassword']), trim((string) $params['secretKey']), true));
}

function tiko_request(array $params, $path, array $fields, $timeout)
{
    $base = empty($params['testMode']) ? 'https://www.tikokart.com/api-sanalpos/' : 'https://www.tikokart.com/api-sanalpos-sandbox/';
    $ch = curl_init($base . $path);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST => true,
        CURLOPT_POSTFIELDS => http_build_query($fields),
        CURLOPT_CONNECTTIMEOUT => 10,
        CURLOPT_TIMEOUT => $timeout,
        CURLOPT_SSL_VERIFYPEER => true,
        CURLOPT_SSL_VERIFYHOST => 2,
    ]);
    $response = curl_exec($ch);
    $error = curl_error($ch);
    curl_close($ch);
    $json = is_string($response) ? json_decode($response, true) : null;
    if (!is_array($json)) {
        return ['Status' => 'unreachable', 'Description' => $error !== '' ? $error : 'Tiko geçersiz cevap verdi'];
    }
    if (is_array($json['Result'] ?? null) && preg_match('/"Amount"\s*:\s*"?(-?[\d.]+)/', $response, $match)) {
        $json['Result']['AmountText'] = $match[1];
    }
    return $json;
}

function tiko_order_id($invoiceId)
{
    return 'IXR' . (int) $invoiceId . 'T' . bin2hex(random_bytes(8));
}

function tiko_invoice_id($orderId)
{
    return preg_match('/^IXR([1-9]\d{0,9})T[0-9a-f]{16}$/D', (string) $orderId, $match) ? (int) $match[1] : 0;
}

function tiko_result_is_signed(array $result, array $params)
{
    $amount = (float) ($result['Amount'] ?? 0);
    foreach ([(string) ($result['AmountText'] ?? ''), (string) $amount, number_format($amount, 2, '.', '')] as $text) {
        $line = ($result['MerchantId'] ?? '') . ($result['OrderId'] ?? '') . $text . ($result['Currency'] ?? '')
            . ($result['Installment'] ?? '') . ($result['Status'] ?? '') . ($result['TransId'] ?? '');
        if (hash_equals(tiko_sign($line, $params), (string) ($result['Hash'] ?? ''))) {
            return true;
        }
    }
    return false;
}

function tiko_start_payment(array $params)
{
    $client = $params['clientdetails'];
    $text = static function ($value, $limit) {
        return mb_substr(trim(preg_replace('/\s+/u', ' ', html_entity_decode((string) $value, ENT_QUOTES, 'UTF-8'))), 0, $limit, 'UTF-8');
    };
    $orderId = tiko_order_id($params['invoiceid']);
    $back = rtrim($params['systemurl'], '/') . '/modules/gateways/callback/tiko.php?siparis=' . $orderId;
    $fields = [
        'MerchantId' => trim((string) $params['merchantId']),
        'OrderId' => $orderId,
        'Amount' => number_format((float) $params['amount'], 2, '.', ''),
        'Currency' => strtoupper($params['currency']),
        'Installment' => '0',
        'UrlOk' => $back,
        'UrlFail' => $back,
        'UserName' => $text(($client['firstname'] ?? '') . ' ' . ($client['lastname'] ?? ''), 60),
        'UserEmail' => $text($client['email'] ?? '', 100),
        'IsTest' => empty($params['testMode']) ? '0' : '1',
    ];
    $fields['Hash'] = tiko_sign(
        $fields['MerchantId'] . $orderId . $back . $back . $fields['Amount'] . $fields['Currency'] . $fields['IsTest'],
        $params
    );

    $answer = tiko_request($params, empty($params['testMode']) ? 'gateway/onus3D' : 'gateway/onus3d', $fields, 20);
    $link = is_array($answer['Result'] ?? null) ? (string) ($answer['Result']['Link'] ?? '') : '';
    if ((string) ($answer['Status'] ?? '') !== '200' || strpos($link, 'https://') !== 0) {
        logTransaction($params['name'], [
            'invoiceid' => $params['invoiceid'],
            'OrderId' => $orderId,
            'Status' => $answer['Status'] ?? '',
            'Description' => $answer['Description'] ?? 'Bilinmeyen hata',
        ], 'Ödeme formu açılamadı');
        return ['status' => 'error', 'reason' => (string) ($answer['Description'] ?? '')];
    }
    return ['status' => 'success', 'url' => $link];
}

function tiko_link($params)
{
    $note = static function ($text) {
        return '<p class="tiko-note">' . htmlspecialchars($text, ENT_QUOTES, 'UTF-8') . '</p>';
    };
    $testing = !empty($params['testMode']);
    if ($testing && empty($_SESSION['adminid'])) {
        return $note('Kartla ödeme şu anda kullanılamıyor. Lütfen başka bir ödeme yöntemi seçin.');
    }
    if (trim((string) $params['merchantId']) === '' || trim((string) $params['secretKey']) === '' || trim((string) $params['apiPassword']) === '') {
        return $note('Kartla ödeme henüz hazır değil. Lütfen başka bir ödeme yöntemi seçin.');
    }

    $action = $params['returnurl'] . (strpos($params['returnurl'], '?') === false ? '?' : '&') . 'tiko=1';
    $button = '<form method="post" action="' . htmlspecialchars($action, ENT_QUOTES, 'UTF-8') . '">'
        . '<button type="submit" class="btn btn-success ixir-invoice-btn">Kartla Öde' . ($testing ? ' (TEST)' : '') . '</button></form>';
    if (empty($_GET['tiko']) || (int) ($_GET['id'] ?? 0) !== (int) $params['invoiceid']) {
        return $button;
    }

    static $answers = [];
    $id = (int) $params['invoiceid'];
    $answers[$id] = $answers[$id] ?? tiko_start_payment($params);
    $answer = $answers[$id];
    if ($answer['status'] !== 'success') {
        $reason = $testing && $answer['reason'] !== '' ? ' (' . $answer['reason'] . ')' : '';
        return $note('Ödeme formu açılamadı. Lütfen biraz sonra tekrar deneyin.' . $reason) . $button;
    }

    return $button . '
<style>
.tiko-layer{position:fixed;inset:0;z-index:99999;overflow:auto;-webkit-overflow-scrolling:touch;padding:24px 12px;background:rgba(9,19,34,.72)}
.tiko-box{max-width:520px;margin:0 auto;border-radius:16px;overflow:hidden;background:#fff}
.tiko-head{display:flex;align-items:center;justify-content:space-between;padding:12px 18px;border-bottom:1px solid #e6edf5;color:#172033;font-weight:700}
.tiko-close{width:40px;height:40px;border:0;border-radius:10px;background:#f1f5f9;color:#172033;font-size:22px;line-height:1;cursor:pointer}
.tiko-box iframe{display:block;width:100%;height:720px;border:0}
@media print{.tiko-layer{display:none}}
</style>
<div class="tiko-layer" id="tikoLayer" role="dialog" aria-modal="true" aria-labelledby="tikoTitle">
 <div class="tiko-box">
  <div class="tiko-head"><span id="tikoTitle">Kartla Ödeme' . ($testing ? ' (TEST)' : '') . '</span><button type="button" class="tiko-close" aria-label="Kapat">&times;</button></div>
  <iframe src="' . htmlspecialchars($answer['url'], ENT_QUOTES, 'UTF-8') . '" title="Tiko ödeme formu"></iframe>
 </div>
</div>
<script>
(function () {
 var layer = document.getElementById("tikoLayer");
 document.body.appendChild(layer);
 if (window.history.replaceState) {
  var url = new URL(window.location.href);
  url.searchParams.delete("tiko");
  history.replaceState(null, "", url.href);
 }
 layer.querySelector(".tiko-close").addEventListener("click", function () { layer.remove(); });
 layer.querySelector(".tiko-close").focus();
})();
</script>';
}

function tiko_refund($params)
{
    $merchantId = trim((string) $params['merchantId']);
    $answer = tiko_request($params, 'payment/cancel', [
        'MerchantId' => $merchantId,
        'OrderId' => $params['transid'],
        'Amount' => number_format((float) $params['amount'], 2, '.', ''),
        'Hash' => tiko_sign($merchantId . $params['transid'], $params),
    ], 60);
    $ok = (string) ($answer['Status'] ?? '') === '200';
    return [
        'status' => $ok ? 'success' : 'declined',
        'rawdata' => $answer,
        'transid' => $ok ? (string) ($answer['Result']['TransId'] ?? $params['transid']) : '',
    ];
}
