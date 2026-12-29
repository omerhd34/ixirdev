<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function iyzico_MetaData()
{
    return [
        'DisplayName' => 'iyzico',
        'APIVersion' => '1.1',
        'DisableLocalCreditCardInput' => true,
        'TokenisedStorage' => false,
    ];
}

function iyzico_config()
{
    $installments = ['1' => 'Taksit yok (tek çekim)'];
    foreach ([2, 3, 6, 9, 12] as $count) {
        $installments[(string) $count] = 'En fazla ' . $count . ' taksit';
    }
    return [
        'FriendlyName' => ['Type' => 'System', 'Value' => 'Kredi Kartı Ödeme (iyzico)'],
        'apiKey' => [
            'FriendlyName' => 'API Anahtarı',
            'Type' => 'text',
            'Size' => '50',
            'Description' => 'iyzico paneli > Ayarlar > Firma Ayarları > API Anahtarları',
        ],
        'secretKey' => ['FriendlyName' => 'Güvenlik Anahtarı', 'Type' => 'password', 'Size' => '50', 'Description' => 'Secret Key'],
        'installmentLimit' => ['FriendlyName' => 'Taksit', 'Type' => 'dropdown', 'Options' => $installments, 'Default' => '1'],
        'testMode' => [
            'FriendlyName' => 'Test Modu',
            'Type' => 'yesno',
            'Default' => 'on',
            'Description' => 'Açıkken iyzico sandbox kullanılır (sandbox anahtarları gerekir), gerçek para çekilmez ve ödeme düğmesini yalnızca aynı tarayıcıda yönetici girişi yapmış kişi görür.',
        ],
    ];
}

function iyzico_request(array $params, $path, array $fields, $timeout)
{
    $body = json_encode($fields, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE);
    $random = bin2hex(random_bytes(12));
    $apiKey = trim((string) $params['apiKey']);
    $signature = hash_hmac('sha256', $random . $path . $body, trim((string) $params['secretKey']));
    $authorization = base64_encode('apiKey:' . $apiKey . '&randomKey:' . $random . '&signature:' . $signature);
    $ch = curl_init((empty($params['testMode']) ? 'https://api.iyzipay.com' : 'https://sandbox-api.iyzipay.com') . $path);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST => true,
        CURLOPT_POSTFIELDS => $body,
        CURLOPT_HTTPHEADER => [
            'Accept: application/json',
            'Content-Type: application/json',
            'Authorization: IYZWSv2 ' . $authorization,
            'x-iyzi-rnd: ' . $random,
        ],
        CURLOPT_CONNECTTIMEOUT => 10,
        CURLOPT_TIMEOUT => $timeout,
        CURLOPT_SSL_VERIFYPEER => true,
        CURLOPT_SSL_VERIFYHOST => 2,
    ]);
    $response = curl_exec($ch);
    $error = curl_error($ch);
    curl_close($ch);
    $json = is_string($response) ? json_decode($response, true) : null;
    return is_array($json) ? $json : [
        'status' => 'unreachable',
        'errorMessage' => $error !== '' ? $error : 'iyzico geçersiz cevap verdi',
    ];
}

function iyzico_price($amount)
{
    $price = rtrim(number_format((float) $amount, 2, '.', ''), '0');
    return substr($price, -1) === '.' ? $price . '0' : $price;
}

function iyzico_client_ip()
{
    $ip = '';
    if (is_callable(['\WHMCS\Utility\Environment\CurrentRequest', 'getIP'])) {
        try {
            $ip = (string) \WHMCS\Utility\Environment\CurrentRequest::getIP();
        } catch (\Throwable $e) {
        }
    }
    return $ip !== '' ? $ip : (string) ($_SERVER['REMOTE_ADDR'] ?? '');
}

function iyzico_order_id($invoiceId)
{
    return 'IXR' . (int) $invoiceId . 'T' . bin2hex(random_bytes(8));
}

function iyzico_invoice_id($orderId)
{
    return preg_match('/^IXR([1-9]\d{0,9})T[0-9a-f]{16}$/D', (string) $orderId, $match) ? (int) $match[1] : 0;
}

function iyzico_result_is_signed(array $result, $secretKey)
{
    $values = [];
    foreach (['paymentStatus', 'paymentId', 'currency', 'basketId', 'conversationId', 'paidPrice', 'price', 'token'] as $name) {
        $values[] = (string) ($result[$name] ?? '');
    }
    return hash_equals(hash_hmac('sha256', implode(':', $values), trim((string) $secretKey)), (string) ($result['signature'] ?? ''));
}

function iyzico_start_payment(array $params)
{
    $client = $params['clientdetails'];
    $text = static function ($value, $limit) {
        return mb_substr(trim(preg_replace('/\s+/u', ' ', html_entity_decode((string) $value, ENT_QUOTES, 'UTF-8'))), 0, $limit, 'UTF-8');
    };
    $address = $text(($client['address1'] ?? '') . ' ' . ($client['address2'] ?? ''), 300);
    $city = $text(($client['city'] ?? '') !== '' ? $client['city'] : ($client['state'] ?? ''), 60);
    $first = $text($client['firstname'] ?? '', 60);
    $last = $text($client['lastname'] ?? '', 60);
    if ($address === '' || $city === '' || $first === '') {
        return ['status' => 'profile'];
    }

    $country = $text(($client['countryname'] ?? '') !== '' ? $client['countryname'] : ($client['country'] ?? 'TR'), 60);
    $postcode = $text($client['postcode'] ?? '', 20);
    $phone = preg_replace('/[^\d+]/', '', (string) ($client['phonenumber'] ?? ''));
    $orderId = iyzico_order_id($params['invoiceid']);
    $price = iyzico_price($params['amount']);
    $limit = max(1, (int) $params['installmentLimit']);
    $billing = [
        'contactName' => trim($first . ' ' . $last),
        'city' => $city,
        'country' => $country,
        'address' => $address,
    ];
    $buyer = [
        'id' => 'M' . (int) ($client['userid'] ?? $client['id'] ?? 0),
        'name' => $first,
        'surname' => $last !== '' ? $last : $first,
        'identityNumber' => '11111111111',
        'email' => $text($client['email'] ?? '', 100),
        'registrationAddress' => $address,
        'city' => $city,
        'country' => $country,
        'ip' => iyzico_client_ip(),
    ];
    if ($phone !== '') {
        $buyer['gsmNumber'] = $phone;
    }
    if ($postcode !== '') {
        $billing['zipCode'] = $postcode;
        $buyer['zipCode'] = $postcode;
    }

    $answer = iyzico_request($params, '/payment/iyzipos/checkoutform/initialize/auth/ecom', [
        'locale' => 'tr',
        'conversationId' => $orderId,
        'price' => $price,
        'basketId' => $orderId,
        'paymentGroup' => 'PRODUCT',
        'buyer' => $buyer,
        'shippingAddress' => $billing,
        'billingAddress' => $billing,
        'basketItems' => [[
            'id' => 'F' . (int) $params['invoiceid'],
            'price' => $price,
            'name' => 'Fatura #' . (int) $params['invoiceid'],
            'category1' => 'Hizmet',
            'itemType' => 'VIRTUAL',
        ]],
        'callbackUrl' => rtrim($params['systemurl'], '/') . '/modules/gateways/callback/iyzico.php',
        'currency' => strtoupper($params['currency']),
        'paidPrice' => $price,
        'enabledInstallments' => array_values(array_filter([1, 2, 3, 6, 9, 12], static function ($count) use ($limit) {
            return $count <= $limit;
        })),
    ], 20);

    if (($answer['status'] ?? '') !== 'success' || strpos((string) ($answer['paymentPageUrl'] ?? ''), 'https://') !== 0) {
        logTransaction($params['name'], [
            'invoiceid' => $params['invoiceid'],
            'basketId' => $orderId,
            'errorCode' => $answer['errorCode'] ?? '',
            'errorMessage' => $answer['errorMessage'] ?? 'Bilinmeyen hata',
        ], 'Ödeme sayfası açılamadı');
        return ['status' => 'error', 'reason' => (string) ($answer['errorMessage'] ?? '')];
    }
    return ['status' => 'success', 'url' => $answer['paymentPageUrl']];
}

function iyzico_link($params)
{
    $note = static function ($text) {
        return '<p class="iyzico-note">' . htmlspecialchars($text, ENT_QUOTES, 'UTF-8') . '</p>';
    };
    $testing = !empty($params['testMode']);
    if ($testing && empty($_SESSION['adminid'])) {
        return $note('Kartla ödeme şu anda kullanılamıyor. Lütfen başka bir ödeme yöntemi seçin.');
    }
    if (trim((string) $params['apiKey']) === '' || trim((string) $params['secretKey']) === '') {
        return $note('Kartla ödeme henüz hazır değil. Lütfen başka bir ödeme yöntemi seçin.');
    }

    $action = $params['returnurl'] . (strpos($params['returnurl'], '?') === false ? '?' : '&') . 'iyzico=1';
    $button = '<form method="post" action="' . htmlspecialchars($action, ENT_QUOTES, 'UTF-8') . '">'
        . '<button type="submit" class="btn btn-success ixir-invoice-btn">Kartla Öde' . ($testing ? ' (TEST)' : '') . '</button></form>';
    if (empty($_GET['iyzico']) || (int) ($_GET['id'] ?? 0) !== (int) $params['invoiceid']) {
        return $button;
    }

    static $answers = [];
    $id = (int) $params['invoiceid'];
    $answers[$id] = $answers[$id] ?? iyzico_start_payment($params);
    $answer = $answers[$id];
    if ($answer['status'] === 'profile') {
        return $note('Kartla ödemek için Üyelik Bilgilerim sayfasında ad, adres ve şehir bilgilerinizi tamamlayın.') . $button;
    }
    if ($answer['status'] !== 'success') {
        $reason = $testing && $answer['reason'] !== '' ? ' (' . $answer['reason'] . ')' : '';
        return $note('Ödeme sayfası açılamadı. Lütfen biraz sonra tekrar deneyin.' . $reason) . $button;
    }

    return $note('iyzico ödeme sayfasına yönlendiriliyorsunuz…')
        . '<a class="btn btn-success ixir-invoice-btn" href="' . htmlspecialchars($answer['url'], ENT_QUOTES, 'UTF-8') . '">Ödeme Sayfasına Git</a>
<script>
(function () {
 if (window.history.replaceState) {
  var url = new URL(window.location.href);
  url.searchParams.delete("iyzico");
  history.replaceState(null, "", url.href);
 }
 window.location.href = ' . json_encode($answer['url'], JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) . ';
})();
</script>';
}

function iyzico_refund($params)
{
    $answer = iyzico_request($params, '/v2/payment/refund', [
        'locale' => 'tr',
        'conversationId' => 'IADE' . bin2hex(random_bytes(8)),
        'paymentId' => (string) $params['transid'],
        'price' => iyzico_price($params['amount']),
        'ip' => iyzico_client_ip(),
    ], 60);
    $ok = ($answer['status'] ?? '') === 'success';
    return [
        'status' => $ok ? 'success' : 'declined',
        'rawdata' => $answer,
        'transid' => $ok ? (string) ($answer['refundHostReference'] ?? $answer['conversationId'] ?? $params['transid']) : '',
    ];
}
