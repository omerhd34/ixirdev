<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_domain_search_root()
{
    $root = \WHMCS\Utility\Environment\WebHelper::getBaseUrl();
    return rtrim(str_replace('\\', '/', (string) $root), '/');
}

function ixir_domain_search_path()
{
    $uri = $_SERVER['IXIR_FRIENDLY_URI'] ?? $_SERVER['REQUEST_URI'] ?? '/';
    return strtolower(rtrim((string) parse_url($uri, PHP_URL_PATH), '/') ?: '/');
}

function ixir_domain_search_is_ajax()
{
    $requested = strtolower((string) ($_SERVER['HTTP_X_REQUESTED_WITH'] ?? ''));
    if ($requested === 'xmlhttprequest') {
        return true;
    }
    $accept = strtolower((string) ($_SERVER['HTTP_ACCEPT'] ?? ''));
    return strpos($accept, 'application/json') !== false && strpos($accept, 'text/html') === false;
}

function ixir_domain_search_posted_term()
{
    $term = trim((string) ($_POST['query'] ?? $_POST['domain'] ?? ''));
    if ($term === '' || in_array(strtolower($term), ['register', 'transfer'], true)) {
        return '';
    }
    return $term;
}

function ixir_domain_search_is_page()
{
    if (ixir_domain_search_is_ajax()) {
        return false;
    }
    $path = ixir_domain_search_path();
    if (preg_match('#/(?:domain-sorgu|domain-sorgula)$#', $path)) {
        return true;
    }
    $action = (string) ($_GET['a'] ?? '');
    $domain = (string) ($_GET['domain'] ?? '');
    return $action === 'add' && $domain === 'register';
}

function ixir_domain_transfer_is_page()
{
    if (ixir_domain_search_is_ajax()) {
        return false;
    }
    $path = ixir_domain_search_path();
    if (preg_match('#/domain-transfer$#', $path)) {
        return true;
    }
    $action = (string) ($_GET['a'] ?? '');
    $domain = (string) ($_GET['domain'] ?? '');
    return $action === 'add' && $domain === 'transfer';
}

function ixir_domain_search_is_lookup()
{
    $action = (string) ($_POST['a'] ?? $_GET['a'] ?? '');
    $rp = (string) ($_GET['rp'] ?? $_SERVER['IXIR_INTERNAL_RP'] ?? $_SERVER['PATH_INFO'] ?? '');
    $uri = (string) ($_SERVER['REQUEST_URI'] ?? '');
    $path = ixir_domain_search_path();

    if (strpos($rp, '/domain/check') !== false
        || strpos($uri, '/domain/check') !== false
        || preg_match('#/domain/check/?$#', $path)
    ) {
        return true;
    }

    if ($action === 'checkDomain') {
        return true;
    }

    if ($action === 'validateCaptcha' && ixir_domain_search_posted_term() !== '') {
        return true;
    }

    return false;
}

function ixir_domain_search_disable_captcha_config()
{
    global $CONFIG;
    if (!isset($CONFIG) || !is_array($CONFIG)) {
        return;
    }
    foreach (['CaptchaForms', 'CaptchaForm'] as $key) {
        if (empty($CONFIG[$key])) {
            continue;
        }
        $forms = $CONFIG[$key];
        if (is_string($forms) && preg_match('/^a:\d+:\{/', $forms)) {
            $un = @unserialize($forms);
            if (is_array($un)) {
                $forms = $un;
            }
        }
        if (is_array($forms)) {
            $CONFIG[$key] = array_values(array_filter($forms, function ($form) {
                return stripos((string) $form, 'domain') === false;
            }));
        } elseif (is_string($forms)) {
            $CONFIG[$key] = trim(preg_replace('/,?(?:domainchecker|domainChecker|domain_checker),?/i', ',', $forms), ',');
        }
    }
    if (ixir_domain_search_is_lookup()) {
        $CONFIG['EnableCaptcha'] = '';
    }
}

function ixir_domain_search_satisfy_captcha()
{
    $code = '';
    if (!empty($_SESSION['ixirDomainCaptcha'])) {
        $code = (string) $_SESSION['ixirDomainCaptcha'];
    }
    if ($code === '') {
        try {
            $code = bin2hex(random_bytes(3));
        } catch (\Throwable $e) {
            $code = substr(md5(uniqid((string) mt_rand(), true)), 0, 6);
        }
        $_SESSION['ixirDomainCaptcha'] = $code;
    }

    $_POST['code'] = $code;
    $_REQUEST['code'] = $code;
    $hash = md5(strtolower($code));

    if (class_exists('\WHMCS\Session')) {
        try {
            \WHMCS\Session::set('captchaValue', $hash);
            \WHMCS\Session::set('captcha', $code);
            \WHMCS\Session::set('captchaHash', $hash);
        } catch (\Throwable $e) {
            // ignore
        }
    }
    if (isset($_SESSION) && is_array($_SESSION)) {
        $_SESSION['captchaValue'] = $hash;
        $_SESSION['captcha'] = $code;
        $_SESSION['captchaHash'] = $hash;
    }

    ixir_domain_search_disable_captcha_config();

    return $code;
}

function ixir_domain_spotlight_tlds()
{
    $offers = ixir_domain_register_offers();
    $listed = [];
    foreach (ixir_domain_price_list() as $row) {
        $key = strtolower(ltrim((string) ($row['tld'] ?? ''), '.'));
        if ($key !== '') {
            $listed[$key] = $row;
        }
    }
    $spots = [];
    foreach (ixir_domain_catalog_tlds() as $tld) {
        $key = strtolower(ltrim((string) $tld, '.'));
        if ($key === '') {
            continue;
        }
        $register = $offers[$key]['register'] ?? ($listed[$key]['register'] ?? '-');
        if ($register === '-' || $register === '') {
            $register = $listed[$key]['renew'] ?? '-';
        }
        $spots[] = [
            'tld' => '.' . $key,
            'tldNoDots' => str_replace('.', '', $key),
            'register' => $register === '' ? '-' : $register,
        ];
    }
    return $spots;
}

function ixir_domain_split($domain)
{
    $domain = strtolower(trim((string) $domain));
    $domain = preg_replace('#^https?://#', '', $domain);
    $domain = preg_replace('#^www\.#', '', $domain);
    $domain = explode('/', explode('?', $domain)[0])[0];
    if ($domain === '') {
        return ['sld' => '', 'tld' => 'com', 'full' => '', 'tldNoDots' => 'com'];
    }
    if (strpos($domain, '.') === false) {
        return ['sld' => $domain, 'tld' => 'com', 'full' => $domain . '.com', 'tldNoDots' => 'com'];
    }
    $parts = explode('.', $domain);
    $last = $parts[count($parts) - 1];
    $second = $parts[count($parts) - 2] ?? '';
    $doubles = ['com', 'net', 'org', 'info', 'biz', 'gen', 'web', 'name', 'tv', 'co', 'dr', 'av', 'k12', 'bel', 'gov'];
    $tld = $last;
    $sld = implode('.', array_slice($parts, 0, -1));
    $compound = ($last === 'tr' && in_array($second, $doubles, true)) || ($last === 'uk' && $second === 'co');
    if ($compound && count($parts) >= 3) {
        $tld = $second . '.' . $last;
        $sld = implode('.', array_slice($parts, 0, -2));
    }
    if ($sld !== '' && ixir_domain_price_list() && !ixir_domain_tld_is_sold($tld)) {
        return ['sld' => $sld, 'tld' => 'com', 'full' => $sld . '.com', 'tldNoDots' => 'com'];
    }
    return ['sld' => $sld, 'tld' => $tld, 'full' => $sld . '.' . $tld, 'tldNoDots' => str_replace('.', '', $tld)];
}

function ixir_domain_tld_is_sold($tld)
{
    $tld = strtolower(ltrim((string) $tld, '.'));
    if ($tld === '') {
        return false;
    }
    foreach (ixir_domain_price_list() as $row) {
        if (strcasecmp(ltrim((string) ($row['tld'] ?? ''), '.'), $tld) === 0) {
            return true;
        }
    }
    return false;
}

function ixir_domain_price_for_tld($tld)
{
    $key = strtolower(ltrim((string) $tld, '.'));
    $tld = '.' . $key;
    $offer = ixir_domain_register_offers()[$key] ?? null;
    foreach (ixir_domain_price_list() as $row) {
        if (strcasecmp($row['tld'], $tld) === 0) {
            $register = $row['register'];
            if (($register === '-' || $register === '') && $offer) {
                $register = $offer['register'];
            }
            $pricing = [
                '1' => [
                    'register' => $register,
                    'transfer' => $row['transfer'],
                    'renew' => $row['renew'],
                ],
            ];
            if ($offer && (int) $offer['years'] > 1) {
                $pricing[(string) $offer['years']] = [
                    'register' => $offer['register'],
                    'transfer' => $row['transfer'],
                    'renew' => $row['renew'],
                ];
            }
            return $pricing;
        }
    }
    if ($offer) {
        return [
            (string) $offer['years'] => [
                'register' => $offer['register'],
                'transfer' => '-',
                'renew' => '-',
            ],
        ];
    }
    return [
        '1' => [
            'register' => '-',
            'transfer' => '-',
            'renew' => '-',
        ],
    ];
}

function ixir_domain_whois_server($domain)
{
    $parts = explode('.', strtolower(trim((string) $domain)));
    $tld = $parts[count($parts) - 1] ?? '';
    $servers = [
        'com' => 'whois.verisign-grs.com',
        'net' => 'whois.verisign-grs.com',
        'org' => 'whois.pir.org',
        'info' => 'whois.nic.info',
        'biz' => 'whois.biz',
        'xyz' => 'whois.nic.xyz',
        'pro' => 'whois.nic.pro',
        'club' => 'whois.nic.club',
        'online' => 'whois.nic.online',
        'site' => 'whois.nic.site',
        'tech' => 'whois.nic.tech',
        'work' => 'whois.nic.work',
        'blog' => 'whois.nic.blog',
        'app' => 'whois.nic.google',
        'live' => 'whois.nic.live',
        'market' => 'whois.nic.market',
        'io' => 'whois.nic.io',
        'co' => 'whois.registry.co',
        'eu' => 'whois.eu',
        'me' => 'whois.nic.me',
        'pw' => 'whois.nic.pw',
        'tv' => 'whois.nic.tv',
        'tr' => 'whois.trabis.gov.tr',
    ];
    return $servers[$tld] ?? ('whois.nic.' . $tld);
}

function ixir_domain_whois_parse($out)
{
    if (trim((string) $out) === '') {
        return null;
    }
    $text = strtolower($out);
    if (strpos($text, 'tld is not supported') !== false
        || strpos($text, 'unsupported tld') !== false
        || strpos($text, 'whois server is being retired') !== false
        || strpos($text, 'please use rdap') !== false
    ) {
        return null;
    }
    $available = [
        'no match',
        'not found',
        'no entries found',
        'no object found',
        'no data found',
        'status: available',
        'status: free',
        'domain not found',
        'the queried object does not exist',
        'nothing found',
        'available for registration',
        'no information found',
    ];
    foreach ($available as $needle) {
        if (strpos($text, $needle) !== false) {
            return true;
        }
    }
    if (preg_match('/(?:^|\R)\s*domain:\s*[a-z0-9][a-z0-9.-]*\s*(?:\R|$)/i', $out)) {
        return false;
    }
    $taken = [
        'domain name:',
        'nserver:',
        'name server:',
        'nameserver:',
        'registry domain id:',
        'creation date:',
        'created date:',
        'created on:',
        'status: active',
        'status: ok',
        'status: clienttransferprohibited',
    ];
    foreach ($taken as $needle) {
        if (strpos($text, $needle) !== false) {
            return false;
        }
    }
    return null;
}

function ixir_domain_rdap_url($domain)
{
    $domain = strtolower(trim((string) $domain));
    if ($domain === '' || strpos($domain, '.') === false) {
        return '';
    }
    $parts = explode('.', $domain);
    $tld = $parts[count($parts) - 1];
    if ($tld === 'tr') {
        return '';
    }
    if ($tld === 'com' || $tld === 'net') {
        return 'https://rdap.verisign.com/' . $tld . '/v1/domain/' . rawurlencode($domain);
    }
    $identity = [
        'info', 'pro', 'me', 'kim', 'blue', 'pink', 'black', 'green', 'lgbt', 'poker', 'red',
        'vote', 'voto', 'archi', 'bio', 'ski', 'bet', 'promo', 'pet', 'lotto',
        'live', 'studio', 'market',
        'life', 'world', 'today', 'email', 'group', 'company', 'ltd', 'services',
        'solutions', 'network', 'digital', 'agency', 'guru', 'expert',
    ];
    if (in_array($tld, $identity, true)) {
        return 'https://rdap.identitydigital.services/rdap/domain/' . rawurlencode($domain);
    }
    $radix = 'https://rdap.radix.host/rdap/domain/';
    $direct = [
        'org' => 'https://rdap.publicinterestregistry.org/rdap/domain/',
        'app' => 'https://pubapi.registry.google/rdap/domain/',
        'dev' => 'https://pubapi.registry.google/rdap/domain/',
        'xyz' => 'https://rdap.centralnic.com/xyz/domain/',
        'biz' => 'https://rdap.nic.biz/domain/',
        'club' => 'https://rdap.nic.club/domain/',
        'work' => 'https://rdap.nic.work/domain/',
        'blog' => 'https://rdap.blog.fury.ca/rdap/domain/',
        'online' => $radix,
        'site' => $radix,
        'tech' => $radix,
        'pw' => $radix,
        'fun' => $radix,
        'host' => $radix,
        'press' => $radix,
        'space' => $radix,
        'store' => $radix,
        'uno' => $radix,
        'website' => $radix,
    ];
    if (isset($direct[$tld])) {
        return $direct[$tld] . rawurlencode($domain);
    }
    return 'https://rdap.org/domain/' . rawurlencode($domain);
}

function ixir_domain_rdap_status($httpCode, $body)
{
    $blob = strtolower((string) $body);
    foreach ([
        'globalblock',
        'blocked domain',
        'this name has been blocked',
        'domain is blocked',
        'registry reserved',
    ] as $needle) {
        if ($blob !== '' && strpos($blob, $needle) !== false) {
            return false;
        }
    }
    $code = (int) $httpCode;
    $json = json_decode((string) $body, true);
    $errorCode = is_array($json) ? (int) ($json['errorCode'] ?? 0) : 0;
    if ($code === 404 || $errorCode === 404) {
        $title = is_array($json) ? strtolower((string) ($json['title'] ?? '')) : '';
        $description = '';
        if (is_array($json) && isset($json['description'])) {
            $description = strtolower(implode(' ', (array) $json['description']));
        }
        if (strpos($title . ' ' . $description, 'no rdap service') !== false) {
            return null;
        }
        return true;
    }
    if ($code === 200 && is_array($json)) {
        if ($errorCode >= 400) {
            return $errorCode === 404 ? true : null;
        }
        if (!empty($json['objectClassName']) && strtolower((string) $json['objectClassName']) === 'domain') {
            return false;
        }
        if (!empty($json['ldhName']) || !empty($json['unicodeName']) || !empty($json['handle'])) {
            return false;
        }
        return null;
    }
    return null;
}

function ixir_domain_http_get($url, $timeout = 6)
{
    if (function_exists('curl_init')) {
        $ch = curl_init($url);
        curl_setopt_array($ch, [
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_FOLLOWLOCATION => true,
            CURLOPT_MAXREDIRS => 5,
            CURLOPT_CONNECTTIMEOUT => 3,
            CURLOPT_TIMEOUT => $timeout,
            CURLOPT_USERAGENT => 'ixirhost-domain-check/1.0',
            CURLOPT_HTTPHEADER => ['Accept: application/rdap+json, application/json'],
            CURLOPT_SSL_VERIFYPEER => true,
            CURLOPT_ENCODING => '',
        ]);
        $body = curl_exec($ch);
        $code = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $err = curl_errno($ch);
        curl_close($ch);
        if ($err) {
            return ['code' => 0, 'body' => ''];
        }
        return ['code' => $code, 'body' => (string) $body];
    }
    $ctx = stream_context_create([
        'http' => [
            'method' => 'GET',
            'timeout' => $timeout,
            'ignore_errors' => true,
            'header' => "Accept: application/rdap+json, application/json\r\nUser-Agent: ixirhost-domain-check/1.0\r\n",
        ],
    ]);
    $body = @file_get_contents($url, false, $ctx);
    $code = 0;
    if (!empty($http_response_header[0]) && preg_match('/\s(\d{3})\s/', $http_response_header[0], $m)) {
        $code = (int) $m[1];
    }
    return ['code' => $code, 'body' => (string) $body];
}

function ixir_domain_handle_id($handle)
{
    if (is_object($handle)) {
        return spl_object_id($handle);
    }
    return (int) $handle;
}

function ixir_domain_http_parallel(array $urls, $timeout = 6)
{
    $results = [];
    if (!$urls) {
        return $results;
    }
    if (!function_exists('curl_multi_init') || count($urls) === 1) {
        foreach ($urls as $key => $url) {
            $results[$key] = ixir_domain_http_get($url, $timeout);
        }
        return $results;
    }
    $mh = curl_multi_init();
    $map = [];
    foreach ($urls as $key => $url) {
        $ch = curl_init($url);
        curl_setopt_array($ch, [
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_FOLLOWLOCATION => true,
            CURLOPT_MAXREDIRS => 5,
            CURLOPT_CONNECTTIMEOUT => 3,
            CURLOPT_TIMEOUT => $timeout,
            CURLOPT_USERAGENT => 'ixirhost-domain-check/1.0',
            CURLOPT_HTTPHEADER => ['Accept: application/rdap+json, application/json'],
            CURLOPT_SSL_VERIFYPEER => true,
            CURLOPT_ENCODING => '',
        ]);
        curl_multi_add_handle($mh, $ch);
        $map[ixir_domain_handle_id($ch)] = ['key' => $key, 'ch' => $ch];
    }
    $running = null;
    do {
        $status = curl_multi_exec($mh, $running);
        if ($running) {
            curl_multi_select($mh, 0.2);
        }
    } while ($running && $status === CURLM_OK);
    foreach ($map as $row) {
        $ch = $row['ch'];
        if (curl_errno($ch)) {
            $results[$row['key']] = ['code' => 0, 'body' => ''];
        } else {
            $results[$row['key']] = [
                'code' => (int) curl_getinfo($ch, CURLINFO_HTTP_CODE),
                'body' => (string) curl_multi_getcontent($ch),
            ];
        }
        curl_multi_remove_handle($mh, $ch);
        curl_close($ch);
    }
    curl_multi_close($mh);
    return $results;
}

function ixir_domain_rdap_parallel(array $domains, $timeout = 6)
{
    $status = [];
    $urls = [];
    foreach ($domains as $domain) {
        $domain = strtolower(trim((string) $domain));
        if ($domain === '') {
            continue;
        }
        $url = ixir_domain_rdap_url($domain);
        if ($url === '') {
            $status[$domain] = null;
            continue;
        }
        $urls[$domain] = $url;
    }
    foreach (ixir_domain_http_parallel($urls, $timeout) as $domain => $row) {
        $status[$domain] = ixir_domain_rdap_status($row['code'] ?? 0, $row['body'] ?? '');
    }
    return $status;
}

function ixir_domain_lookup_provider()
{
    if (!class_exists('\WHMCS\Domains\DomainLookup\Provider')) {
        return null;
    }
    try {
        return \WHMCS\Domains\DomainLookup\Provider::factory();
    } catch (\Throwable $e) {
        return null;
    }
}

function ixir_domain_lookup_registrar()
{
    if (!class_exists('\WHMCS\Config\Setting')) {
        return '';
    }
    foreach (['domainLookupRegistrar', 'DomainLookupRegistrar'] as $key) {
        try {
            $value = trim((string) \WHMCS\Config\Setting::getValue($key));
        } catch (\Throwable $e) {
            $value = '';
        }
        if ($value !== '') {
            return $value;
        }
    }
    return '';
}

function ixir_domain_search_result_name($result)
{
    $name = '';
    if (is_array($result)) {
        $name = (string) ($result['domainName'] ?? $result['domain'] ?? '');
        if ($name === '' && !empty($result['sld']) && !empty($result['tld'])) {
            $name = $result['sld'] . '.' . ltrim((string) $result['tld'], '.');
        }
    } elseif (is_object($result)) {
        if (method_exists($result, 'getDomain')) {
            $name = (string) $result->getDomain();
        }
        if ($name === '' && method_exists($result, 'getSld') && method_exists($result, 'getTld')) {
            $sld = trim((string) $result->getSld());
            $tld = ltrim(trim((string) $result->getTld()), '.');
            if ($sld !== '' && $tld !== '') {
                $name = $sld . '.' . $tld;
            }
        }
    }
    return strtolower(trim($name, " \t\n\r\0\x0B."));
}

function ixir_domain_search_result_available($result)
{
    $status = '';
    $flag = null;
    if (is_array($result)) {
        if (array_key_exists('isAvailable', $result)) {
            $flag = (bool) $result['isAvailable'];
        }
        $status = strtolower(trim((string) ($result['status'] ?? '')));
    } elseif (is_object($result)) {
        if (method_exists($result, 'getStatus')) {
            $status = strtolower(trim((string) $result->getStatus()));
        }
        if (method_exists($result, 'isAvailable')) {
            $flag = $result->isAvailable() ? true : false;
        }
    }
    if ($flag === true || ($status !== '' && strpos($status, 'unavail') === false && strpos($status, 'available') !== false)) {
        return true;
    }
    if (strpos($status, 'reserved') !== false) {
        return 'reserved';
    }
    if ($flag === false || strpos($status, 'registered') !== false || strpos($status, 'unavailable') !== false) {
        return false;
    }
    return null;
}

function ixir_domain_collect_lookup_results($results, array $wanted)
{
    $status = [];
    if (is_array($results) && isset($results['error'])) {
        return $status;
    }
    if (!is_iterable($results)) {
        return $status;
    }
    foreach ($results as $result) {
        $name = ixir_domain_search_result_name($result);
        $available = ixir_domain_search_result_available($result);
        if ($name === '' || $available === null || !isset($wanted[$name])) {
            continue;
        }
        $status[$name] = $available;
    }
    return $status;
}

function ixir_domain_registrar_map(array $domains)
{
    $wanted = [];
    $groups = [];
    foreach ($domains as $domain) {
        $domain = strtolower(trim((string) $domain));
        $dot = strpos($domain, '.');
        if ($domain === '' || $dot === false) {
            continue;
        }
        $wanted[$domain] = true;
        $groups[substr($domain, 0, $dot)][substr($domain, $dot)] = $domain;
    }
    if (!$wanted) {
        return [];
    }

    $provider = ixir_domain_lookup_provider();
    if ($provider && method_exists($provider, 'checkAvailability') && class_exists('\WHMCS\Domains\DomainLookup\SearchResult')) {
        $status = [];
        foreach ($groups as $sld => $tlds) {
            try {
                $search = new \WHMCS\Domains\DomainLookup\SearchResult($sld, ltrim((string) array_key_first($tlds), '.'));
                $results = $provider->checkAvailability($search, array_keys($tlds));
            } catch (\Throwable $e) {
                continue;
            }
            $status += ixir_domain_collect_lookup_results($results, $wanted);
        }
        if ($status) {
            return $status;
        }
    }

    $registrar = ixir_domain_lookup_registrar();
    if ($registrar === '' || !class_exists('\WHMCS\Module\Registrar')) {
        return [];
    }
    try {
        $module = new \WHMCS\Module\Registrar();
        if (!$module->load($registrar)) {
            return [];
        }
    } catch (\Throwable $e) {
        return [];
    }
    $premium = false;
    if (class_exists('\WHMCS\Config\Setting')) {
        try {
            $premium = (bool) \WHMCS\Config\Setting::getValue('PremiumDomains');
        } catch (\Throwable $e) {
            $premium = false;
        }
    }
    $status = [];
    foreach ($groups as $sld => $tlds) {
        $puny = $sld;
        if (function_exists('idn_to_ascii')) {
            $converted = @idn_to_ascii($sld);
            if (is_string($converted) && $converted !== '') {
                $puny = $converted;
            }
        }
        try {
            $results = $module->call('CheckAvailability', [
                'searchTerm' => $sld,
                'punyCodeSearchTerm' => $puny,
                'tldsToInclude' => array_keys($tlds),
                'isIdnDomain' => $puny !== $sld,
                'premiumEnabled' => $premium,
            ]);
        } catch (\Throwable $e) {
            continue;
        }
        $status += ixir_domain_collect_lookup_results($results, $wanted);
    }
    return $status;
}

function ixir_domain_availability_map(array $domains, $timeout = 6, $useRegistrar = true)
{
    $list = [];
    foreach ($domains as $domain) {
        $domain = strtolower(trim((string) $domain));
        if ($domain !== '') {
            $list[$domain] = true;
        }
    }
    $status = array_fill_keys(array_keys($list), null);
    if (!$status) {
        return $status;
    }
    $registrar = [];
    if ($useRegistrar) {
        $registrar = ixir_domain_registrar_map(array_keys($status));
    }
    $pending = array_keys($status);
    if ($pending) {
        foreach (ixir_domain_rdap_parallel($pending, $timeout) as $domain => $value) {
            if ($value !== null) {
                $status[$domain] = $value;
            }
        }
    }
    $retry = [];
    foreach ($status as $domain => $value) {
        if ($value === null) {
            $retry[] = $domain;
        }
    }
    if ($retry && count($retry) < count($status)) {
        foreach (ixir_domain_rdap_parallel($retry, $timeout) as $domain => $value) {
            if ($value !== null) {
                $status[$domain] = $value;
            }
        }
    }
    $pending = [];
    foreach ($status as $domain => $value) {
        if ($value === null) {
            $pending[] = $domain;
        }
    }
    if ($pending) {
        foreach (ixir_domain_whois_parallel($pending, min(4, $timeout)) as $domain => $value) {
            if ($value !== null) {
                $status[$domain] = $value;
            }
        }
    }
    foreach ($status as $domain => $value) {
        $reg = $registrar[$domain] ?? null;
        if ($value === false || $reg === 'reserved' || ixir_domain_name_is_reserved($domain)) {
            $status[$domain] = false;
            continue;
        }
        if ($reg === true || $value === true) {
            $status[$domain] = true;
            continue;
        }
        if ($reg === false) {
            $status[$domain] = false;
        }
    }
    return $status;
}

function ixir_domain_name_is_reserved($domain)
{
    $domain = strtolower(trim((string) $domain));
    if (substr($domain, -3) !== '.tr') {
        return false;
    }
    $label = explode('.', $domain)[0] ?? '';
    if ($label === '') {
        return false;
    }
    static $names = [
        'google' => true,
        'gmail' => true,
        'youtube' => true,
        'android' => true,
        'facebook' => true,
        'instagram' => true,
        'whatsapp' => true,
        'amazon' => true,
        'apple' => true,
        'microsoft' => true,
        'windows' => true,
        'linkedin' => true,
        'netflix' => true,
        'paypal' => true,
        'twitter' => true,
        'tiktok' => true,
        'spotify' => true,
        'yahoo' => true,
        'samsung' => true,
        'huawei' => true,
        'garanti' => true,
        'ziraat' => true,
        'isbank' => true,
        'akbank' => true,
        'yapikredi' => true,
        'halkbank' => true,
        'vakifbank' => true,
        'denizbank' => true,
    ];
    return isset($names[$label]);
}

function ixir_domain_whois_parallel(array $domains, $timeout = 4)
{
    $status = [];
    $socks = [];
    foreach ($domains as $domain) {
        $domain = strtolower(trim((string) $domain));
        if ($domain === '') {
            continue;
        }
        $server = ixir_domain_whois_server($domain);
        $fp = @stream_socket_client('tcp://' . $server . ':43', $errno, $errstr, 2);
        if (!$fp) {
            $status[$domain] = null;
            continue;
        }
        stream_set_blocking($fp, false);
        fwrite($fp, $domain . "\r\n");
        $socks[(int) $fp] = ['fp' => $fp, 'domain' => $domain, 'out' => ''];
    }
    $deadline = microtime(true) + $timeout;
    while ($socks && microtime(true) < $deadline) {
        $read = [];
        foreach ($socks as $row) {
            $read[] = $row['fp'];
        }
        $write = $except = null;
        $changed = @stream_select($read, $write, $except, 0, 200000);
        if ($changed === false) {
            break;
        }
        foreach ($read as $fp) {
            $id = (int) $fp;
            if (!isset($socks[$id])) {
                continue;
            }
            $chunk = fread($fp, 4096);
            if ($chunk === false || $chunk === '') {
                if (feof($fp)) {
                    $status[$socks[$id]['domain']] = ixir_domain_whois_parse($socks[$id]['out']);
                    fclose($fp);
                    unset($socks[$id]);
                }
                continue;
            }
            $socks[$id]['out'] .= $chunk;
            if (feof($fp)) {
                $status[$socks[$id]['domain']] = ixir_domain_whois_parse($socks[$id]['out']);
                fclose($fp);
                unset($socks[$id]);
            }
        }
    }
    foreach ($socks as $row) {
        $status[$row['domain']] = ixir_domain_whois_parse($row['out']);
        fclose($row['fp']);
    }
    return $status;
}

function ixir_domain_whois_socket($domain)
{
    $domain = strtolower(trim((string) $domain));
    $server = ixir_domain_whois_server($domain);
    $fp = @fsockopen($server, 43, $errno, $errstr, 5);
    if (!$fp) {
        return null;
    }
    stream_set_timeout($fp, 5);
    fwrite($fp, $domain . "\r\n");
    $out = '';
    while (!feof($fp)) {
        $chunk = fgets($fp, 2048);
        if ($chunk === false) {
            break;
        }
        $out .= $chunk;
    }
    fclose($fp);
    return ixir_domain_whois_parse($out);
}

function ixir_domain_whois_available($domain)
{
    $domain = strtolower(trim((string) $domain));
    $map = ixir_domain_availability_map([$domain]);
    return $map[$domain] ?? null;
}

function ixir_domain_lookup_item($sld, $tld)
{
    $tld = ltrim((string) $tld, '.');
    $sld = strtolower(trim((string) $sld));
    if ($sld === '' || $tld === '') {
        return null;
    }
    $full = $sld . '.' . $tld;
    $available = ixir_domain_whois_available($full);
    if ($available === null) {
        return null;
    }
    return [
        'domainName' => $full,
        'idnDomainName' => $full,
        'sld' => $sld,
        'tld' => $tld,
        'tldNoDots' => str_replace('.', '', $tld),
        'isValidDomain' => (bool) preg_match('/^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$/i', $sld),
        'isAvailable' => $available,
        'pricing' => ixir_domain_price_for_tld($tld),
    ];
}

function ixir_domain_suggestion_label($label)
{
    $label = strtolower(trim((string) $label, '-'));
    $label = preg_replace('/[^a-z0-9-]/', '', $label);
    $label = preg_replace('/-+/', '-', (string) $label);
    $label = trim((string) $label, '-');
    if ($label === '' || strlen($label) > 63) {
        return '';
    }
    if (!preg_match('/^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$/', $label)) {
        return '';
    }
    return $label;
}

function ixir_domain_suggestion_labels($sld)
{
    $sld = ixir_domain_suggestion_label($sld);
    $stem = ixir_domain_suggestion_label(str_replace('-', '', $sld));
    if ($stem === '') {
        return [];
    }
    $suffixes = [
        'group', 'design', 'studio', 'digital', 'hub', 'lab', 'media', 'shop', 'store', 'app',
        'pro', 'plus', 'hq', 'works', 'cloud', 'market', 'team', 'world', 'web', 'online',
        'now', 'ajans', 'grup', 'ofis', 'center', 'global', 'creative', 'official',
    ];
    $prefixes = ['get', 'my', 'the', 'try', 'hey', 'go', 'use'];
    $labels = [];
    $add = function ($label) use (&$labels, $sld) {
        $label = ixir_domain_suggestion_label($label);
        if ($label === '' || $label === $sld || isset($labels[$label])) {
            return;
        }
        $labels[$label] = true;
    };
    foreach ($suffixes as $suffix) {
        if (substr($stem, -strlen($suffix)) === $suffix) {
            continue;
        }
        $add($stem . $suffix);
        $add($stem . '-' . $suffix);
    }
    foreach ($prefixes as $prefix) {
        $add($prefix . $stem);
        $add($prefix . '-' . $stem);
    }
    foreach (['24', '360', '365', '1'] as $suffix) {
        $add($stem . $suffix);
    }
    return array_keys($labels);
}

function ixir_domain_catalog_tlds()
{
    return [
        'com', 'net', 'com.tr', 'net.tr', 'tr', 'xyz', 'info', 'pro', 'org', 'biz',
        'co', 'io', 'tv', 'in', 'gen.tr', 'biz.tr', 'info.tr', 'org.tr', 'web.tr', 'av.tr',
        'dr.tr', 'k12.tr', 'name.tr', 'bel.tr', 'gov.tr', 'eu', 'me', 'nl', 'pw', 'kim',
        'club', 'tech', 'market', 'work', 'ru', 'co.uk', 'site', 'online', 'blog', 'studio',
        'live', 'app',
    ];
}

function ixir_domain_suggestion_tlds()
{
    $priced = [];
    $seen = [];
    foreach (ixir_domain_catalog_tlds() as $tld) {
        $price = ixir_domain_price_for_tld($tld);
        if (($price['1']['register'] ?? '-') === '-') {
            continue;
        }
        $priced[] = $tld;
        $seen[$tld] = true;
    }
    foreach (ixir_domain_price_list() as $row) {
        $tld = strtolower(ltrim((string) ($row['tld'] ?? ''), '.'));
        if ($tld === '' || isset($seen[$tld]) || ($row['register'] ?? '-') === '-') {
            continue;
        }
        $priced[] = $tld;
        $seen[$tld] = true;
    }
    return $priced ?: ixir_domain_catalog_tlds();
}

function ixir_domain_suggestion_candidates(array $parsed)
{
    $sld = ixir_domain_suggestion_label($parsed['sld'] ?? '');
    $searchedTld = strtolower(ltrim((string) ($parsed['tld'] ?? ''), '.'));
    if ($sld === '') {
        return [];
    }
    $tlds = ixir_domain_suggestion_tlds();
    if (!$tlds) {
        return [];
    }
    $spotlight = [];
    foreach (ixir_domain_spotlight_tlds() as $spot) {
        $spotlight[strtolower(ltrim((string) ($spot['tld'] ?? ''), '.'))] = true;
    }
    $rows = [];
    $seen = [];
    $add = function ($label, $tld) use (&$rows, &$seen) {
        $label = ixir_domain_suggestion_label($label);
        $tld = strtolower(ltrim((string) $tld, '.'));
        if ($label === '' || $tld === '') {
            return;
        }
        $full = $label . '.' . $tld;
        if (isset($seen[$full])) {
            return;
        }
        $seen[$full] = true;
        $rows[] = ['sld' => $label, 'tld' => $tld, 'full' => $full];
    };
    foreach ($tlds as $tld) {
        if ($tld === $searchedTld || !empty($spotlight[$tld])) {
            continue;
        }
        $add($sld, $tld);
    }
    $creativeTlds = [];
    foreach (['xyz', 'online', 'com', 'net', 'site', 'tech', 'store', 'io', 'org'] as $tld) {
        if (in_array($tld, $tlds, true)) {
            $creativeTlds[] = $tld;
        }
    }
    if (!$creativeTlds) {
        $creativeTlds = array_slice($tlds, 0, 6);
    }
    $creativeCount = count($creativeTlds);
    foreach (ixir_domain_suggestion_labels($sld) as $index => $label) {
        $add($label, $creativeTlds[$index % $creativeCount]);
    }
    return $rows;
}

function ixir_domain_suggestion_pick(array $parsed, $limit = 14)
{
    $candidates = ixir_domain_suggestion_candidates($parsed);
    $sld = ixir_domain_suggestion_label($parsed['sld'] ?? '');
    $availableSame = [];
    $availableAlt = [];
    $seenAlt = [];
    $offset = 0;
    $batches = 0;
    while ($offset < count($candidates) && $batches < 8 && count($availableSame) < $limit) {
        $batch = array_slice($candidates, $offset, 32);
        $offset += 32;
        $batches++;
        if (!$batch) {
            break;
        }
        $map = ixir_domain_availability_map(array_column($batch, 'full'), 5, false);
        foreach ($batch as $row) {
            if (($map[$row['full']] ?? null) !== true) {
                continue;
            }
            if ($row['sld'] === $sld) {
                $availableSame[] = $row;
                continue;
            }
            if (isset($seenAlt[$row['sld']])) {
                continue;
            }
            $seenAlt[$row['sld']] = true;
            $availableAlt[] = $row;
        }
        if (count($availableSame) >= $limit) {
            break;
        }
    }
    $available = array_merge($availableSame, $availableAlt);
    if (!$available) {
        return [];
    }

    $picked = [];
    $rejected = [];
    $checked = 0;
    $deadline = microtime(true) + 8;
    $registrarReady = ixir_domain_lookup_provider() || ixir_domain_lookup_registrar() !== '';
    if ($registrarReady) {
        $slice = array_slice($available, 0, $limit + 6);
        $checked = count($slice);
        $confirmed = ixir_domain_registrar_map(array_column($slice, 'full'));
        if ($confirmed) {
            foreach ($slice as $row) {
                if (($confirmed[$row['full']] ?? null) === 'reserved') {
                    $rejected[$row['full']] = true;
                }
            }
            if (count($rejected) && microtime(true) < $deadline) {
                $more = array_slice($available, $checked, $limit);
                $confirmedMore = $more ? ixir_domain_registrar_map(array_column($more, 'full')) : [];
                foreach ($more as $row) {
                    if (($confirmedMore[$row['full']] ?? null) === 'reserved') {
                        $rejected[$row['full']] = true;
                    }
                }
            }
        }
    }
    if (count($picked) < $limit) {
        foreach ($available as $row) {
            if (isset($rejected[$row['full']])) {
                continue;
            }
            $exists = false;
            foreach ($picked as $chosen) {
                if ($chosen['full'] === $row['full']) {
                    $exists = true;
                    break;
                }
            }
            if ($exists) {
                continue;
            }
            $picked[] = $row;
            if (count($picked) >= $limit) {
                break;
            }
        }
    }
    return array_slice($picked, 0, $limit);
}

function ixir_domain_emit_check()
{
    $type = (string) ($_POST['type'] ?? $_GET['type'] ?? '');
    if (!in_array($type, ['domain', 'spotlight', 'suggestions'], true)) {
        return false;
    }
    $term = ixir_domain_search_posted_term();
    if ($term === '') {
        return false;
    }
    $parsed = ixir_domain_split($term);
    $result = [];
    if ($type === 'domain') {
        $item = ixir_domain_lookup_item($parsed['sld'], $parsed['tld']);
        if ($item === null) {
            while (ob_get_level() > 0) {
                ob_end_clean();
            }
            header('Content-Type: application/json; charset=utf-8');
            echo json_encode(['result' => ['error' => 'Sorgulanamadı, lütfen tekrar deneyin.']]);
            exit;
        }
        $result = [$item];
    } elseif ($type === 'spotlight') {
        $rows = [];
        $fulls = [];
        foreach (ixir_domain_spotlight_tlds() as $spot) {
            $tld = ltrim((string) $spot['tld'], '.');
            $full = $parsed['sld'] . '.' . $tld;
            $fulls[] = $full;
            $rows[] = ['spot' => $spot, 'tld' => $tld, 'full' => $full];
        }
        $availability = ixir_domain_availability_map($fulls);
        foreach ($rows as $row) {
            $available = $availability[$row['full']] ?? null;
            $pricing = ixir_domain_price_for_tld($row['tld']);
            $result[] = [
                'domainName' => $row['full'],
                'idnDomainName' => $row['full'],
                'sld' => $parsed['sld'],
                'tld' => $row['tld'],
                'tldNoDots' => str_replace('.', '', $row['tld']),
                'isValidDomain' => (bool) preg_match('/^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$/i', $parsed['sld']),
                'isAvailable' => $available,
                'pricing' => $pricing,
            ];
        }
        if (!$result) {
            return false;
        }
    } else {
        foreach (ixir_domain_suggestion_pick($parsed, 14) as $row) {
            $pricing = ixir_domain_price_for_tld($row['tld']);
            if (($pricing['1']['register'] ?? '-') === '-') {
                continue;
            }
            $result[] = [
                'domainName' => $row['full'],
                'idnDomainName' => $row['full'],
                'sld' => $row['sld'],
                'tld' => $row['tld'],
                'tldNoDots' => str_replace('.', '', $row['tld']),
                'isValidDomain' => true,
                'isAvailable' => true,
                'pricing' => $pricing,
            ];
        }
    }

    while (ob_get_level() > 0) {
        ob_end_clean();
    }
    header('Content-Type: application/json; charset=utf-8');
    header('Cache-Control: no-store');
    echo json_encode(['result' => $result]);
    exit;
}

function ixir_domain_search_redirect($term, $code = 303)
{
    $term = trim((string) $term);
    if ($term !== '') {
        $_SESSION['ixirDomainSearchTerm'] = $term;
    }
    $root = ixir_domain_search_root();
    $target = ($root === '' ? '' : $root) . '/domain-sorgu';
    header('Location: ' . $target, true, (int) $code);
    exit;
}

function ixir_domain_add_to_cart_respond()
{
    $domain = trim((string) ($_POST['domain'] ?? ''));
    $added = function_exists('ixir_cart_add_domain')
        ? ixir_cart_add_domain($domain)
        : ['ok' => false, 'domain' => $domain];
    $items = function_exists('ixir_cart_items') ? ixir_cart_items() : [];
    $savedDomain = strtolower((string) ($added['domain'] ?? $domain));
    $listed = false;
    foreach ($items as $item) {
        if (strtolower((string) ($item['name'] ?? '')) === $savedDomain) {
            $listed = true;
            break;
        }
        if (!empty($item['addons']) && is_array($item['addons'])) {
            foreach ($item['addons'] as $addon) {
                if (!is_array($addon)) {
                    continue;
                }
                $addonDomain = strtolower(trim((string) ($addon['meta'] ?? '')));
                if (
                    (($addon['type'] ?? '') === 'domain' || ($addon['name'] ?? '') === 'Domain Kaydı')
                    && $addonDomain === $savedDomain
                ) {
                    $listed = true;
                    break 2;
                }
            }
        }
    }
    if (!empty($added['ok']) && $savedDomain !== '' && !$listed) {
        $items[] = [
            'type' => 'domain',
            'name' => $savedDomain,
            'meta' => 'Domain',
            'qty' => 1,
            'removeType' => 'd',
            'removeIndex' => count($items),
        ];
    }
    while (ob_get_level() > 0) {
        ob_end_clean();
    }
    header('Content-Type: application/json; charset=utf-8');
    header('Cache-Control: no-store');
    echo json_encode([
        'result' => !empty($added['ok']) ? 'added' : 'unavailable',
        'period' => 1,
        'cartCount' => count($items),
        'domain' => $savedDomain,
        'items' => $items,
    ]);
    exit;
}

function ixir_domain_is_add_to_cart()
{
    $action = (string) ($_POST['a'] ?? $_GET['a'] ?? '');
    $type = (string) ($_POST['type'] ?? '');
    if ($action !== 'addToCart' && $type !== 'addToCart') {
        return false;
    }
    $domain = trim((string) ($_POST['domain'] ?? ''));
    if ($domain === '' || in_array(strtolower($domain), ['register', 'transfer'], true)) {
        return false;
    }
    return true;
}

add_hook('ClientAreaInit', -800, function () {
    if (ixir_domain_is_add_to_cart() && ixir_domain_search_is_ajax()) {
        ixir_domain_add_to_cart_respond();
    }
});

add_hook('ClientAreaInit', -500, function () {
    $method = strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET'));
    if ($method === 'GET' && ixir_domain_search_is_page()) {
        $incoming = trim((string) ($_GET['query'] ?? $_GET['sld'] ?? ''));
        if ($incoming !== '' && !in_array(strtolower($incoming), ['register', 'transfer'], true)) {
            ixir_domain_search_redirect($incoming, 302);
        }
    }
    $term = ixir_domain_search_posted_term();
    $action = (string) ($_POST['a'] ?? $_GET['a'] ?? '');

    if ($method === 'POST' && $term !== '' && !ixir_domain_search_is_ajax()) {
        if ($action === 'checkDomain' && empty($_POST['type'])) {
            ixir_domain_search_redirect($term);
        }
        if (ixir_domain_search_is_page() && !in_array($action, ['checkDomain', 'validateCaptcha', 'addToCart'], true)) {
            ixir_domain_search_redirect($term);
        }
    }

    if (ixir_domain_search_is_page() || ixir_domain_search_is_lookup()) {
        ixir_domain_search_satisfy_captcha();
    }
    if (ixir_domain_search_is_lookup() && ixir_domain_search_is_ajax()) {
        ixir_domain_emit_check();
    }
});

add_hook('ClientAreaInit', 1000, function () {
    if (ixir_domain_search_is_lookup() && ixir_domain_search_is_ajax()) {
        ixir_domain_search_satisfy_captcha();
        ixir_domain_emit_check();
    }
});

function ixir_domain_price_format($amount)
{
    return number_format((float) $amount, 2, '.', '') . '₺';
}

function ixir_domain_price_number($amount)
{
    $amount = round((float) $amount, 2);
    if (abs($amount - round($amount)) < 0.001) {
        return (int) round($amount);
    }
    return $amount;
}

function ixir_domain_currency_id()
{
    if (!class_exists('\WHMCS\Database\Capsule')) {
        return 0;
    }
    try {
        $id = \WHMCS\Database\Capsule::table('tblcurrencies')->where('code', 'TRY')->value('id');
        if (!$id) {
            $id = \WHMCS\Database\Capsule::table('tblcurrencies')->where('code', 'TL')->value('id');
        }
        if ($id) {
            return (int) $id;
        }
        return (int) \WHMCS\Database\Capsule::table('tblcurrencies')->orderBy('id')->value('id');
    } catch (\Throwable $e) {
        return 0;
    }
}

function ixir_domain_term_price($row)
{
    if (!$row || !isset($row->msetupfee)) {
        return null;
    }
    $amount = (float) $row->msetupfee;
    if ($amount < 0) {
        return null;
    }
    return $amount;
}

function ixir_domain_register_offers()
{
    static $cache = null;
    if ($cache !== null) {
        return $cache;
    }
    $cache = [];
    if (!class_exists('\WHMCS\Database\Capsule')) {
        return $cache;
    }
    $fields = [
        1 => 'msetupfee',
        2 => 'qsetupfee',
        3 => 'ssetupfee',
        4 => 'asetupfee',
        5 => 'bsetupfee',
        6 => 'monthly',
        7 => 'quarterly',
        8 => 'semiannually',
        9 => 'annually',
        10 => 'biennially',
    ];
    try {
        $currencyId = ixir_domain_currency_id();
        if ($currencyId < 1) {
            return $cache;
        }
        $tlds = \WHMCS\Database\Capsule::table('tbldomainpricing')->get(['id', 'extension']);
        $extById = [];
        $ids = [];
        foreach ($tlds as $tld) {
            $id = (int) $tld->id;
            $key = strtolower(ltrim((string) $tld->extension, '.'));
            if ($id < 1 || $key === '') {
                continue;
            }
            $ids[] = $id;
            $extById[$id] = $key;
        }
        if (!$ids) {
            return $cache;
        }
        $rows = \WHMCS\Database\Capsule::table('tblpricing')
            ->where('type', 'domainregister')
            ->where('currency', $currencyId)
            ->whereIn('relid', $ids)
            ->get();
        foreach ($rows as $row) {
            $key = $extById[(int) $row->relid] ?? '';
            if ($key === '' || isset($cache[$key])) {
                continue;
            }
            foreach ($fields as $years => $field) {
                if (!isset($row->{$field})) {
                    continue;
                }
                $amount = (float) $row->{$field};
                if ($amount < 0) {
                    continue;
                }
                $cache[$key] = [
                    'years' => $years,
                    'register' => ixir_domain_price_format($amount),
                ];
                break;
            }
        }
    } catch (\Throwable $e) {
        $cache = [];
    }
    return $cache;
}

function ixir_domain_all_extensions()
{
    if (!class_exists('\WHMCS\Database\Capsule')) {
        return [];
    }
    try {
        $rows = \WHMCS\Database\Capsule::table('tbldomainpricing')
            ->orderBy('order')
            ->orderBy('extension')
            ->get(['extension']);
        $tlds = [];
        foreach ($rows as $row) {
            $extension = trim((string) $row->extension);
            if ($extension === '') {
                continue;
            }
            if ($extension[0] !== '.') {
                $extension = '.' . $extension;
            }
            $tlds[] = $extension;
        }
        return $tlds;
    } catch (\Throwable $e) {
        return [];
    }
}

function ixir_domain_catalog_amounts()
{
    return [
        'com' => [615, 615, 615],
        'net' => [655, 655, 855],
        'org' => [555, 700, 855],
        'biz' => [1100, 1100, 1350],
        'info' => [220, 1390, 1690],
        'tv' => [1750, 1750, 2050],
        'in' => [800, 800, 800],
        'com.tr' => [150, 150, 150],
        'gen.tr' => [150, 150, 150],
        'biz.tr' => [150, 150, 150],
        'net.tr' => [150, 150, 150],
        'info.tr' => [150, 150, 150],
        'org.tr' => [150, 150, 150],
        'web.tr' => [150, 150, 150],
        'av.tr' => [150, 150, 150],
        'dr.tr' => [150, 150, 150],
        'k12.tr' => [150, 150, 150],
        'name.tr' => [150, 150, 150],
        'bel.tr' => [150, 150, 150],
        'gov.tr' => [150, 150, 150],
        'co' => [2080, 2080, 2080],
        'eu' => [600, 600, 600],
        'me' => [1150, 1150, 1150],
        'nl' => [650, 650, 650],
        'pw' => [260, 1230, 1470],
        'kim' => [1205, 1205, 1205],
        'xyz' => [125, 775, 960],
        'pro' => [200, 1700, 1990],
        'club' => [1400, 1400, 1400],
        'tech' => [550, 3900, 3900],
        'market' => [2450, 2450, 2450],
        'work' => [150, 950, 950],
        'ru' => [300, 300, 300],
        'co.uk' => [550, 550, 550],
        'site' => [1960, 1960, 1960],
        'online' => [350, 1860, 1860],
        'blog' => [1600, 1600, 1600],
        'studio' => [1810, 1810, 1810],
        'live' => [169, 1610, 1610],
        'io' => [1760, 3490, 3490],
        'tr' => [200, 200, 200],
        'app' => [1150, 1150, 1150],
    ];
}

function ixir_domain_apply_catalog_prices(array $rows)
{
    $byTld = [];
    foreach ($rows as $row) {
        $key = strtolower(ltrim((string) ($row['tld'] ?? ''), '.'));
        if ($key !== '') {
            $byTld[$key] = $row;
        }
    }
    $amounts = ixir_domain_catalog_amounts();
    $merged = [];
    foreach (ixir_domain_catalog_tlds() as $tld) {
        $key = strtolower(ltrim((string) $tld, '.'));
        if (isset($byTld[$key])) {
            $merged[] = $byTld[$key];
            continue;
        }
        if (!isset($amounts[$key])) {
            continue;
        }
        [$register, $transfer, $renew] = $amounts[$key];
        $merged[] = [
            'tld' => '.' . $key,
            'period' => 1,
            'register' => ixir_domain_price_format($register),
            'transfer' => ixir_domain_price_format($transfer),
            'renew' => ixir_domain_price_format($renew),
            'registerNum' => ixir_domain_price_number($register),
            'transferNum' => ixir_domain_price_number($transfer),
            'renewNum' => ixir_domain_price_number($renew),
        ];
    }
    return $merged;
}

function ixir_domain_price_list()
{
    static $cache = null;
    if ($cache !== null) {
        return $cache;
    }
    $cache = [];
    if (class_exists('\WHMCS\Database\Capsule')) {
        try {
            $currencyId = ixir_domain_currency_id();
            if ($currencyId > 0) {
                $tlds = \WHMCS\Database\Capsule::table('tbldomainpricing')
                    ->orderBy('order')
                    ->orderBy('id')
                    ->get(['id', 'extension']);
                $ids = [];
                foreach ($tlds as $tld) {
                    $ids[] = (int) $tld->id;
                }
                if ($ids) {
                    $pricing = \WHMCS\Database\Capsule::table('tblpricing')
                        ->whereIn('type', ['domainregister', 'domaintransfer', 'domainrenew'])
                        ->where('currency', $currencyId)
                        ->whereIn('relid', $ids)
                        ->get();
                    $byType = [];
                    foreach ($pricing as $row) {
                        $byType[(string) $row->type][(int) $row->relid] = $row;
                    }
                    foreach ($tlds as $tld) {
                        $id = (int) $tld->id;
                        $register = ixir_domain_term_price($byType['domainregister'][$id] ?? null);
                        $transfer = ixir_domain_term_price($byType['domaintransfer'][$id] ?? null);
                        $renew = ixir_domain_term_price($byType['domainrenew'][$id] ?? null);
                        if ($register === null && $transfer === null && $renew === null) {
                            continue;
                        }
                        $extension = '.' . ltrim((string) $tld->extension, '.');
                        $cache[] = [
                            'tld' => $extension,
                            'period' => 1,
                            'register' => $register === null ? '-' : ixir_domain_price_format($register),
                            'transfer' => $transfer === null ? '-' : ixir_domain_price_format($transfer),
                            'renew' => $renew === null ? '-' : ixir_domain_price_format($renew),
                            'registerNum' => $register === null ? '' : ixir_domain_price_number($register),
                            'transferNum' => $transfer === null ? '' : ixir_domain_price_number($transfer),
                            'renewNum' => $renew === null ? '' : ixir_domain_price_number($renew),
                        ];
                    }
                }
            }
        } catch (\Throwable $e) {
            $cache = [];
        }
    }
    $cache = ixir_domain_apply_catalog_prices($cache);
    return $cache;
}

function ixir_domain_money($amount)
{
    $amount = round((float) $amount, 2);
    if (abs($amount - round($amount)) < 0.001) {
        return (string) ((int) round($amount)) . '₺';
    }
    return number_format($amount, 2, '.', '') . '₺';
}

function ixir_domain_ticker()
{
    $items = [];
    $lowest = null;
    $index = 0;
    foreach (ixir_domain_price_list() as $row) {
        if (!isset($row['registerNum']) || $row['registerNum'] === '' || !is_numeric($row['registerNum'])) {
            continue;
        }
        $tld = (string) ($row['tld'] ?? '');
        if ($tld === '') {
            continue;
        }
        $register = (float) $row['registerNum'];
        $compare = null;
        foreach (['transferNum', 'renewNum'] as $key) {
            if (!isset($row[$key]) || $row[$key] === '' || !is_numeric($row[$key])) {
                continue;
            }
            $amount = (float) $row[$key];
            if ($amount > $register && ($compare === null || $amount > $compare)) {
                $compare = $amount;
            }
        }
        $off = ($compare !== null && $compare > 0) ? (int) round((($compare - $register) / $compare) * 100) : 0;
        if ($off < 1) {
            $compare = null;
            $off = 0;
        }
        $items[] = [
            'tld' => $tld,
            'register' => ixir_domain_money($register),
            'compare' => $compare === null ? '' : ixir_domain_money($compare),
            'off' => $off,
            'order' => $index,
        ];
        $index++;
        if ($lowest === null || $register < $lowest) {
            $lowest = $register;
        }
    }
    usort($items, function ($a, $b) {
        $aSale = $a['off'] > 0 ? 0 : 1;
        $bSale = $b['off'] > 0 ? 0 : 1;
        if ($aSale !== $bSale) {
            return $aSale - $bSale;
        }
        if ($a['off'] !== $b['off']) {
            return $b['off'] - $a['off'];
        }
        return $a['order'] - $b['order'];
    });
    foreach ($items as &$item) {
        unset($item['order']);
    }
    unset($item);
    return [
        'items' => $items,
        'from' => $lowest === null ? '' : ixir_domain_money($lowest),
    ];
}

function ixir_domain_ticker_vars()
{
    $ticker = ixir_domain_ticker();
    return [
        'ixirDomainTicker' => $ticker['items'],
        'ixirDomainFromPrice' => $ticker['from'],
    ];
}

function ixir_domain_search_saved_term()
{
    static $ready = false;
    static $term = '';
    if ($ready) {
        return $term;
    }
    $ready = true;
    $term = trim((string) ($_GET['query'] ?? $_GET['sld'] ?? ''));
    if ($term === '' && !empty($_SESSION['ixirDomainSearchTerm'])) {
        $term = trim((string) $_SESSION['ixirDomainSearchTerm']);
    }
    unset($_SESSION['ixirDomainSearchTerm']);
    return $term;
}

function ixir_domain_search_page_vars($vars)
{
    $query = ixir_domain_search_saved_term();
    $data = [
        'ixirDomainSearchPage' => true,
        'ixirDomainCaptchaCode' => ixir_domain_search_satisfy_captcha(),
        'ixirDomainPrices' => ixir_domain_price_list(),
        'ixirDomainPriceJson' => json_encode(ixir_domain_price_list(), JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT),
        'ixirSpotlightTlds' => ixir_domain_spotlight_tlds(),
        'showSuggestionsContainer' => true,
        'skipMainBodyContainer' => true,
    ];
    if ($query !== '' && empty($vars['lookupTerm'])) {
        $data['lookupTerm'] = $query;
    }
    return array_merge($data, ixir_domain_ticker_vars());
}

function ixir_domain_transfer_page_vars()
{
    $domain = strtolower(trim((string) ($_GET['query'] ?? '')));
    $domain = preg_replace('/[^a-z0-9.-]/', '', $domain);
    $data = [
        'ixirDomainTransferPage' => true,
        'skipMainBodyContainer' => true,
        'ixirDomainPrices' => ixir_domain_price_list(),
    ];
    if ($domain !== '' && $domain !== 'transfer') {
        $data['lookupTerm'] = $domain;
    }
    return array_merge($data, ixir_domain_ticker_vars());
}

add_hook('ClientAreaPage', -100, function ($vars) {
    $file = (string) ($vars['templatefile'] ?? '');
    if ($file === 'whois-sorgulama') {
        return ixir_domain_ticker_vars();
    }
    if (ixir_domain_transfer_is_page()) {
        return ixir_domain_transfer_page_vars();
    }
    if (!ixir_domain_search_is_page()) {
        return [];
    }
    return ixir_domain_search_page_vars($vars);
});

function ixir_linux_configure_prices()
{
    return [
        'starter' => [
            'annually' => ['was' => '111.24', 'now' => '85.57', 'total' => '1026.80', 'save' => '30'],
            'biennially' => ['was' => '108.69', 'now' => '77.21', 'total' => '1853.00', 'save' => '40'],
            'triennially' => ['was' => '105.71', 'now' => '70.47', 'total' => '2537.00', 'save' => '50'],
        ],
        'essential' => [
            'annually' => ['was' => '191.21', 'now' => '147.17', 'total' => '1765.00', 'save' => '30'],
            'biennially' => ['was' => '191.21', 'now' => '132.99', 'total' => '3192.00', 'save' => '40'],
            'triennially' => ['was' => '191.21', 'now' => '122.00', 'total' => '4392.00', 'save' => '50'],
        ],
        'advanced' => [
            'annually' => ['was' => '268.45', 'now' => '206.58', 'total' => '2478.00', 'save' => '30'],
            'biennially' => ['was' => '268.45', 'now' => '188.86', 'total' => '4531.00', 'save' => '40'],
            'triennially' => ['was' => '268.45', 'now' => '173.42', 'total' => '6244.00', 'save' => '50'],
        ],
        'premium' => [
            'annually' => ['was' => '389.24', 'now' => '299.40', 'total' => '3593.00', 'save' => '30'],
            'biennially' => ['was' => '389.24', 'now' => '273.33', 'total' => '6560.00', 'save' => '40'],
            'triennially' => ['was' => '389.24', 'now' => '250.33', 'total' => '9012.00', 'save' => '50'],
        ],
    ];
}

function ixir_linux_configure_plan_key($vars)
{
    $info = is_array($vars['productinfo'] ?? null) ? $vars['productinfo'] : [];
    $pid = (int) ($info['pid'] ?? $vars['pid'] ?? 0);
    $byPid = [
        1 => 'starter',
        2 => 'essential',
        3 => 'advanced',
        4 => 'premium',
        211 => 'starter',
        212 => 'essential',
        213 => 'advanced',
        324 => 'premium',
    ];
    if (isset($byPid[$pid])) {
        return $byPid[$pid];
    }
    $name = strtolower(trim((string) ($info['name'] ?? '')));
    $name = preg_replace('/[^a-z0-9]/', '', $name);
    $byName = [
        'starter' => 'starter',
        'budgetlin' => 'starter',
        'essential' => 'essential',
        'economylin' => 'essential',
        'advanced' => 'advanced',
        'prolin' => 'advanced',
        'premium' => 'premium',
        'extremelin' => 'premium',
    ];
    return $byName[$name] ?? '';
}

function ixir_linux_configure_money($amount)
{
    $amount = (float) $amount;
    if ($amount < 0) {
        return '';
    }
    return number_format($amount, 2, '.', '');
}

function ixir_linux_configure_product_id($vars)
{
    $info = is_array($vars['productinfo'] ?? null) ? $vars['productinfo'] : [];
    foreach ([$info['pid'] ?? null, $info['id'] ?? null, $vars['pid'] ?? null] as $candidate) {
        $pid = (int) $candidate;
        if ($pid > 0) {
            return $pid;
        }
    }
    $cart = function_exists('ixir_cart_session') ? ixir_cart_session() : [];
    if (!$cart && isset($_SESSION['cart']) && is_array($_SESSION['cart'])) {
        $cart = $_SESSION['cart'];
    }
    $index = isset($vars['i']) ? (int) $vars['i'] : -1;
    $products = (isset($cart['products']) && is_array($cart['products'])) ? $cart['products'] : [];
    if ($index >= 0 && !empty($products[$index]['pid'])) {
        return (int) $products[$index]['pid'];
    }
    if ($products) {
        $last = end($products);
        if (is_array($last) && !empty($last['pid'])) {
            return (int) $last['pid'];
        }
    }
    return 0;
}

function ixir_linux_configure_currency_id()
{
    $currency = null;
    if (class_exists('\WHMCS\Session')) {
        try {
            $currency = \WHMCS\Session::get('currency');
        } catch (\Throwable $e) {
            $currency = null;
        }
    }
    if (!$currency && isset($_SESSION['currency'])) {
        $currency = $_SESSION['currency'];
    }
    if (is_object($currency)) {
        $currency = $currency->id ?? 0;
    }
    if (is_array($currency)) {
        $currency = $currency['id'] ?? 0;
    }
    $currencyId = (int) $currency;
    if ($currencyId < 1 && class_exists('\WHMCS\Database\Capsule')) {
        try {
            $currencyId = (int) \WHMCS\Database\Capsule::table('tblcurrencies')->where('code', 'TRY')->value('id');
        } catch (\Throwable $e) {
            $currencyId = 0;
        }
    }
    return $currencyId;
}

function ixir_linux_addon_package_ids($packages)
{
    $parts = preg_split('/[^0-9]+/', (string) $packages, -1, PREG_SPLIT_NO_EMPTY);
    $ids = [];
    if (is_array($parts)) {
        foreach ($parts as $part) {
            $id = (int) $part;
            if ($id > 0) {
                $ids[$id] = $id;
            }
        }
    }
    return $ids;
}

function ixir_linux_configure_addons($vars)
{
    if (!class_exists('\WHMCS\Database\Capsule')) {
        return [];
    }
    $info = is_array($vars['productinfo'] ?? null) ? $vars['productinfo'] : [];
    $pid = ixir_linux_configure_product_id($vars);
    try {
        $currencyId = ixir_linux_configure_currency_id();
        $groupIds = [];
        if ($pid > 0) {
            $groupIds[$pid] = $pid;
            $gid = (int) ($info['gid'] ?? 0);
            if ($gid < 1) {
                $gid = (int) \WHMCS\Database\Capsule::table('tblproducts')->where('id', $pid)->value('gid');
            }
            if ($gid > 0) {
                $siblings = \WHMCS\Database\Capsule::table('tblproducts')->where('gid', $gid)->pluck('id');
                foreach ($siblings as $siblingId) {
                    $siblingId = (int) $siblingId;
                    if ($siblingId > 0) {
                        $groupIds[$siblingId] = $siblingId;
                    }
                }
            }
        }

        $rows = \WHMCS\Database\Capsule::table('tbladdons')
            ->orderBy('name')
            ->get();

        $cycleLabels = [
            'monthly' => '1 Aylık',
            'quarterly' => '3 Aylık',
            'semiannually' => '6 Aylık',
            'annually' => '1 Yıllık',
            'biennially' => '2 Yıllık',
            'triennially' => '3 Yıllık',
            'onetime' => 'Tek sefer',
        ];
        $productCycle = strtolower((string) ($vars['billingcycle'] ?? ''));
        $productCycle = str_replace([' ', '-', '_'], '', $productCycle);
        $grouped = ['exact' => [], 'group' => []];
        foreach ($rows as $row) {
            $hidden = strtolower(trim((string) ($row->hidden ?? '0')));
            if (in_array($hidden, ['1', 'on', 'true', 'yes'], true)) {
                continue;
            }
            $retired = strtolower(trim((string) ($row->retired ?? '0')));
            if (in_array($retired, ['1', 'on', 'true', 'yes'], true)) {
                continue;
            }
            $name = trim((string) ($row->name ?? ''));
            if ($name === '') {
                continue;
            }
            $packages = ixir_linux_addon_package_ids($row->packages ?? '');
            if ($pid > 0 && isset($packages[$pid])) {
                $bucket = 'exact';
            } elseif ($packages && array_intersect_key($packages, $groupIds)) {
                $bucket = 'group';
            } else {
                continue;
            }
            try {
                $grouped[$bucket][] = ixir_linux_configure_addon_row($row, $currencyId, $productCycle, $cycleLabels);
            } catch (\Throwable $e) {
                continue;
            }
        }
        if ($grouped['exact']) {
            return $grouped['exact'];
        }
        return $grouped['group'];
    } catch (\Throwable $e) {
        if (function_exists('logActivity')) {
            logActivity('İxir eklenti listesi okunamadı: ' . $e->getMessage());
        }
        return [];
    }
}

function ixir_linux_addon_price_columns()
{
    return ['monthly', 'quarterly', 'semiannually', 'annually', 'biennially', 'triennially'];
}

function ixir_linux_addon_pick_amount($price, $preferredCycle)
{
    if (!$price) {
        return ['', -1];
    }
    $columns = ixir_linux_addon_price_columns();
    $preferredCycle = strtolower(str_replace([' ', '-', '_'], '', (string) $preferredCycle));
    if ($preferredCycle === 'onetime') {
        $preferredCycle = 'monthly';
    }

    $available = [];
    $positive = [];
    foreach ($columns as $column) {
        if (!isset($price->{$column})) {
            continue;
        }
        $amount = (float) $price->{$column};
        if ($amount < 0) {
            continue;
        }
        $available[$column] = $amount;
        if ($amount > 0) {
            $positive[$column] = $amount;
        }
    }

    if ($preferredCycle !== '' && isset($positive[$preferredCycle])) {
        return [$preferredCycle, $positive[$preferredCycle]];
    }
    if ($positive) {
        foreach (['annually', 'monthly', 'biennially', 'triennially', 'semiannually', 'quarterly'] as $column) {
            if (isset($positive[$column])) {
                return [$column, $positive[$column]];
            }
        }
        $column = (string) array_key_first($positive);
        return [$column, $positive[$column]];
    }
    if ($preferredCycle !== '' && isset($available[$preferredCycle])) {
        return [$preferredCycle, $available[$preferredCycle]];
    }
    if ($available) {
        $column = (string) array_key_first($available);
        return [$column, $available[$column]];
    }
    return ['', -1];
}

function ixir_linux_addon_positive_prices($price)
{
    $out = [];
    if (!$price) {
        return $out;
    }
    foreach (ixir_linux_addon_price_columns() as $column) {
        if (!isset($price->{$column})) {
            continue;
        }
        $amount = (float) $price->{$column};
        if ($amount > 0) {
            $out[$column] = $amount;
        }
    }
    return $out;
}

function ixir_linux_cycle_months($cycle)
{
    $cycle = strtolower(str_replace([' ', '-', '_'], '', (string) $cycle));
    $map = [
        'monthly' => 1,
        'quarterly' => 3,
        'semiannually' => 6,
        'annually' => 12,
        'biennially' => 24,
        'triennially' => 36,
    ];
    return $map[$cycle] ?? 0;
}

function ixir_linux_addon_kind($addonName)
{
    $name = function_exists('mb_strtolower')
        ? mb_strtolower((string) $addonName, 'UTF-8')
        : strtolower((string) $addonName);
    if (preg_match('/ssl|certificate|\bcert\b/u', $name)) {
        return 'ssl';
    }
    if (preg_match('/ddos|koruma/u', $name)) {
        return 'ddos';
    }
    if (preg_match('/statik\s*ip|static\s*ip|(^| )ip($| )/u', $name)) {
        return 'ip';
    }
    return 'other';
}

function ixir_linux_addon_base_unit(array $positive, $kind)
{
    $order = $kind === 'ip'
        ? ['monthly', 'quarterly', 'semiannually', 'annually', 'biennially', 'triennially']
        : ['annually', 'biennially', 'triennially', 'semiannually', 'quarterly', 'monthly'];
    foreach ($order as $column) {
        if (!isset($positive[$column])) {
            continue;
        }
        $cycle = $column;
        if (($kind === 'ssl' || $kind === 'ddos') && $column === 'monthly' && !isset($positive['annually'])) {
            $cycle = 'annually';
        }
        return [$cycle, (float) $positive[$column]];
    }
    return ['', -1.0];
}

function ixir_linux_addon_display_price($price, $productCycle, $addonName = '')
{
    $positive = ixir_linux_addon_positive_prices($price);
    if (!$positive) {
        return ['', -1.0, -1.0, false];
    }
    $productCycle = strtolower(str_replace([' ', '-', '_'], '', (string) $productCycle));
    $productMonths = ixir_linux_cycle_months($productCycle);
    $kind = ixir_linux_addon_kind($addonName);

    list($baseCycle, $baseAmount) = ixir_linux_addon_base_unit($positive, $kind);
    if ($baseCycle === '' || $baseAmount < 0) {
        return ['', -1.0, -1.0, false];
    }

    if ($kind === 'ssl') {
        return ['annually', $baseAmount, $baseAmount, true];
    }
    if ($kind === 'ddos') {
        $period = $baseAmount;
        if ($productCycle !== '' && isset($positive[$productCycle])) {
            $period = round((float) $positive[$productCycle], 2);
        } elseif ($productMonths > 12) {
            $period = round($baseAmount * ($productMonths / 12), 2);
        }
        return ['annually', $baseAmount, $period, false];
    }
    if ($kind === 'ip') {
        $period = $baseAmount;
        if ($productCycle !== '' && isset($positive[$productCycle])) {
            $period = round((float) $positive[$productCycle], 2);
        } elseif ($productMonths > 1) {
            $period = round($baseAmount * $productMonths, 2);
        }
        return ['monthly', $baseAmount, $period, false];
    }

    $baseMonths = ixir_linux_cycle_months($baseCycle) ?: 1;
    $period = $baseAmount;
    if ($productMonths > 0 && $baseMonths > 0 && $baseMonths < $productMonths) {
        $period = round($baseAmount * ($productMonths / $baseMonths), 2);
    } elseif ($productCycle !== '' && isset($positive[$productCycle])) {
        $period = (float) $positive[$productCycle];
    }

    return [$baseCycle, $baseAmount, $period, false];
}

function ixir_linux_configure_addon_row($row, $currencyId, $productCycle, array $cycleLabels)
{
    $cycle = strtolower((string) ($row->billingcycle ?? ''));
    $cycle = str_replace([' ', '-', '_'], '', $cycle);
    if ($cycle === 'freeaccount') {
        $cycle = 'free';
    }
    $addonName = trim((string) ($row->name ?? ''));
    $priceText = '';
    $amountText = '';
    $periodText = '';
    $cycleLabel = '';
    $column = '';
    $noScale = false;
    if ($cycle === 'free') {
        $priceText = 'Ücretsiz';
        $amountText = '0.00';
        $periodText = '0.00';
    } else {
        $priceQuery = \WHMCS\Database\Capsule::table('tblpricing')
            ->where('type', 'addon')
            ->where('relid', (int) $row->id);
        $price = null;
        if ($currencyId > 0) {
            $price = (clone $priceQuery)->where('currency', $currencyId)->first();
        }
        if (!$price) {
            $tryId = (int) \WHMCS\Database\Capsule::table('tblcurrencies')->where('code', 'TRY')->value('id');
            if ($tryId > 0) {
                $price = (clone $priceQuery)->where('currency', $tryId)->first();
            }
        }
        if (!$price) {
            $price = $priceQuery->orderBy('currency')->first();
        }

        $picked = ixir_linux_addon_display_price($price, $productCycle, $addonName);
        $column = $picked[0] ?? '';
        $unitAmount = isset($picked[1]) ? (float) $picked[1] : -1.0;
        $periodAmount = isset($picked[2]) ? (float) $picked[2] : $unitAmount;
        $noScale = !empty($picked[3]);
        if ($column !== '' && $unitAmount >= 0) {
            $amountText = number_format($unitAmount, 2, '.', '');
            $periodText = number_format($periodAmount >= 0 ? $periodAmount : $unitAmount, 2, '.', '');
            $cycleLabel = $cycleLabels[$column] ?? '';
            $priceText = $amountText . ' ₺' . ($cycleLabel !== '' ? ' ' . $cycleLabel : '');
        }
    }
    $description = preg_replace('/<\s*br\s*\/?\s*>/i', ' ', (string) ($row->description ?? ''));
    $description = trim(preg_replace('/\s+/u', ' ', strip_tags((string) $description)));
    $addon = [
        'id' => (int) $row->id,
        'name' => $addonName,
        'description' => $description,
        'pricing' => $priceText,
        'status' => false,
    ];
    if ($priceText === 'Ücretsiz') {
        $addon['priceLabel'] = 'Ücretsiz';
    } elseif ($amountText !== '') {
        $addon['priceLabel'] = number_format((float) $amountText, 2, '.', '') . ' ₺';
        if (!empty($cycleLabel)) {
            $addon['cycleLabel'] = $cycleLabel;
        }
    }
    if (!empty($periodText)) {
        $addon['amount'] = $periodText;
    } elseif ($amountText !== '') {
        $addon['amount'] = $amountText;
    }
    if ($amountText !== '') {
        $addon['unitAmount'] = $amountText;
        $kind = ixir_linux_addon_kind($addonName);
        if ($kind === 'ssl' || $kind === 'ddos') {
            $addon['unitMonths'] = 12;
        } elseif ($kind === 'ip') {
            $addon['unitMonths'] = 1;
        } else {
            $addon['unitMonths'] = (int) (ixir_linux_cycle_months($column) ?: 1);
        }
        if (!empty($noScale) || $kind === 'ssl') {
            $addon['noScale'] = 1;
            $addon['amount'] = $amountText;
        }
    }
    return $addon;
}

function ixir_configure_bound_domain_summary($domainName, array $cart = [])
{
    $domainName = strtolower(trim((string) $domainName));
    if ($domainName === '' || strpos($domainName, '.') === false) {
        return null;
    }

    $type = 'register';
    $regperiod = 1;
    if (!empty($cart['domains']) && is_array($cart['domains'])) {
        foreach ($cart['domains'] as $row) {
            if (!is_array($row)) {
                continue;
            }
            if (strtolower(trim((string) ($row['domain'] ?? ''))) !== $domainName) {
                continue;
            }
            $type = strtolower(trim((string) ($row['type'] ?? 'register')));
            $regperiod = (int) ($row['regperiod'] ?? 1);
            if ($regperiod < 1) {
                $regperiod = 1;
            }
            break;
        }
    }

    if (in_array($type, ['owndomain', 'own', 'subdomain'], true)) {
        return [
            'name' => $domainName,
            'amount' => 0.0,
            'amountText' => '0.00',
            'type' => $type,
            'regperiod' => $regperiod,
            'billable' => false,
        ];
    }
    if ($type === 'incart') {
        $type = 'register';
    }

    $parts = explode('.', $domainName, 2);
    $tld = isset($parts[1]) ? strtolower(ltrim($parts[1], '.')) : '';
    if ($tld === '') {
        return null;
    }

    $field = $type === 'transfer' ? 'transfer' : 'register';
    $amount = null;

    if ($field === 'register' && function_exists('ixir_domain_register_offers')) {
        $offers = ixir_domain_register_offers();
        $offer = $offers[$tld] ?? null;
        if ($offer && (int) ($offer['years'] ?? 0) === $regperiod && isset($offer['register'])) {
            $raw = preg_replace('/[^\d.,-]/', '', (string) $offer['register']);
            $raw = str_replace(',', '.', $raw);
            if ($raw !== '' && is_numeric($raw)) {
                $amount = round((float) $raw, 2);
            }
        }
    }

    if ($amount === null && function_exists('ixir_domain_price_for_tld')) {
        $pricing = ixir_domain_price_for_tld($tld);
        $bucket = $pricing[(string) $regperiod] ?? $pricing['1'] ?? null;
        if (is_array($bucket) && isset($bucket[$field]) && $bucket[$field] !== '-' && $bucket[$field] !== '') {
            $raw = preg_replace('/[^\d.,-]/', '', (string) $bucket[$field]);
            $raw = str_replace(',', '.', $raw);
            if ($raw !== '' && is_numeric($raw)) {
                $amount = round((float) $raw, 2);
            }
        }
    }

    if ($amount === null) {
        foreach (ixir_domain_price_list() as $row) {
            if (strcasecmp((string) ($row['tld'] ?? ''), '.' . $tld) !== 0) {
                continue;
            }
            $numKey = $field . 'Num';
            if (isset($row[$numKey]) && $row[$numKey] !== '' && is_numeric($row[$numKey])) {
                $amount = round((float) $row[$numKey], 2);
            }
            break;
        }
    }

    if ($amount === null) {
        return [
            'name' => $domainName,
            'amount' => 0.0,
            'amountText' => '0.00',
            'type' => $type,
            'regperiod' => $regperiod,
            'billable' => false,
        ];
    }

    return [
        'name' => $domainName,
        'amount' => $amount,
        'amountText' => number_format($amount, 2, '.', ''),
        'type' => $type,
        'regperiod' => $regperiod,
        'billable' => $amount > 0,
    ];
}

add_hook('ClientAreaPageCart', 50, function ($vars) {
    if (ixir_domain_transfer_is_page()) {
        return ixir_domain_transfer_page_vars();
    }
    if (ixir_domain_search_is_page()) {
        return ixir_domain_search_page_vars($vars);
    }
    $file = (string) ($vars['templatefile'] ?? '');
    if ($file === 'domainregister') {
        return [
            'ixirDomainPrices' => ixir_domain_price_list(),
            'ixirDomainPriceJson' => json_encode(ixir_domain_price_list(), JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT),
        ];
    }
    if ($file === 'configureproductdomain') {
        $tlds = [];
        foreach (ixir_domain_catalog_tlds() as $tld) {
            $tld = strtolower(ltrim((string) $tld, '.'));
            if ($tld !== '') {
                $tlds[] = '.' . $tld;
            }
        }
        $result = [
            'ixirSpotlightTlds' => ixir_domain_spotlight_tlds(),
            'registertlds' => $tlds,
            'transfertlds' => $tlds,
        ];
        $cart = function_exists('ixir_cart_session') ? ixir_cart_session() : [];
        $edit = (isset($_SESSION['ixirEditDomain']) && is_array($_SESSION['ixirEditDomain']))
            ? $_SESSION['ixirEditDomain']
            : [];
        $editing = !empty($edit);
        $preferred = $editing ? strtolower(trim((string) ($edit['domain'] ?? ''))) : '';
        $editIndex = ($editing && array_key_exists('i', $edit) && is_numeric($edit['i']))
            ? (int) $edit['i']
            : -1;

        $known = function_exists('ixir_cart_domain_names') ? ixir_cart_domain_names($cart) : [];
        $claimed = [];
        if (!empty($cart['products']) && is_array($cart['products'])) {
            foreach ($cart['products'] as $pi => $product) {
                if (!is_array($product)) {
                    continue;
                }
                if ($editIndex >= 0 && (int) $pi === $editIndex) {
                    continue;
                }
                $bound = strtolower(trim((string) ($product['domain'] ?? '')));
                if ($bound !== '' && strpos($bound, '.') !== false) {
                    $claimed[$bound] = true;
                }
            }
        }
        $available = [];
        foreach (array_keys($known) as $name) {
            $name = strtolower(trim((string) $name));
            if ($name === '' || !empty($claimed[$name])) {
                continue;
            }
            $available[$name] = $name;
        }
        $incartdomains = [];
        if (!empty($vars['incartdomains']) && is_array($vars['incartdomains'])) {
            foreach ($vars['incartdomains'] as $row) {
                $name = strtolower(trim((string) $row));
                if ($name !== '' && isset($available[$name])) {
                    $incartdomains[$name] = $name;
                }
            }
        }
        foreach ($available as $name) {
            $incartdomains[$name] = $name;
        }
        if ($preferred !== '' && isset($available[$preferred])) {
            $incartdomains[$preferred] = $preferred;
            $result['ixirPreferredIncart'] = $preferred;
            $result['domainoption'] = 'incart';
            $parts = explode('.', $preferred, 2);
            if (count($parts) === 2) {
                $result['sld'] = $parts[0];
                $result['tld'] = '.' . $parts[1];
            }
        }
        if ($incartdomains) {
            $ordered = [];
            if ($preferred !== '' && isset($incartdomains[$preferred])) {
                $ordered[] = $preferred;
                unset($incartdomains[$preferred]);
            }
            foreach ($incartdomains as $name) {
                $ordered[] = $name;
            }
            $result['incartdomains'] = $ordered;
        } else {
            $result['incartdomains'] = [];
        }
        return $result;
    }
    if ($file === 'configureproduct') {
        unset($_SESSION['ixirForceConf']);
        $planKey = ixir_linux_configure_plan_key($vars);
        $plans = ixir_linux_configure_prices();
        $result = [
            'ixirLinuxPlanKey' => $planKey,
            'ixirLinuxCycles' => $planKey !== '' ? $plans[$planKey] : [],
        ];
        $addons = ixir_linux_configure_addons($vars);
        if ($addons) {
            $selected = [];
            if (!empty($vars['addons']) && is_array($vars['addons'])) {
                foreach ($vars['addons'] as $existing) {
                    if (!is_array($existing) || empty($existing['status'])) {
                        continue;
                    }
                    $existingId = (int) ($existing['id'] ?? 0);
                    if ($existingId) {
                        $selected[$existingId] = true;
                    }
                }
            }
            foreach ($addons as $index => $addon) {
                if (!empty($selected[(int) ($addon['id'] ?? 0)])) {
                    $addons[$index]['status'] = true;
                }
            }
            $result['addons'] = $addons;
        }
        $cart = function_exists('ixir_cart_session') ? ixir_cart_session() : [];
        if (function_exists('ixir_cart_restore_held_edit_product')) {
            $cart = ixir_cart_restore_held_edit_product($cart);
        }
        $productIndex = isset($vars['i']) ? (int) $vars['i'] : -1;
        if ($productIndex < 0 && isset($_REQUEST['i'])) {
            $productIndex = (int) $_REQUEST['i'];
        }
        if (
            $productIndex < 0
            && isset($_SESSION['ixirEditDomain']['i'])
            && is_numeric($_SESSION['ixirEditDomain']['i'])
        ) {
            $productIndex = (int) $_SESSION['ixirEditDomain']['i'];
        }
        $editing = isset($_SESSION['ixirEditDomain']) && is_array($_SESSION['ixirEditDomain']);
        $editIndex = $editing && array_key_exists('i', $_SESSION['ixirEditDomain'])
            ? (int) $_SESSION['ixirEditDomain']['i']
            : -1;
        $productDomain = ($productIndex >= 0 && !empty($cart['products'][$productIndex]['domain']))
            ? strtolower(trim((string) $cart['products'][$productIndex]['domain']))
            : '';
        if ($productDomain === '' && !empty($vars['domain'])) {
            $productDomain = strtolower(trim((string) $vars['domain']));
        }
        if ($productDomain === '' && !empty($vars['productinfo']['domain'])) {
            $productDomain = strtolower(trim((string) $vars['productinfo']['domain']));
        }

        $latestDomain = $productDomain;
        if ($latestDomain === '' && $editing && !empty($_SESSION['ixirEditDomain']['domain'])) {
            $latestDomain = strtolower(trim((string) $_SESSION['ixirEditDomain']['domain']));
        }
        if ($latestDomain === '' && function_exists('ixir_cart_last_domain')) {
            $latestDomain = (string) ixir_cart_last_domain($cart);
        }
        if ($latestDomain === '') {
            $latestDomain = strtolower(trim((string) ($_SESSION['ixirLastAddedDomain'] ?? '')));
        }
        if ($latestDomain !== '') {
            $_SESSION['ixirLastAddedDomain'] = $latestDomain;
            $result['domain'] = $latestDomain;
            $info = is_array($vars['productinfo'] ?? null) ? $vars['productinfo'] : [];
            $info['domain'] = $latestDomain;
            $result['productinfo'] = $info;
            if (function_exists('ixir_cart_bind_latest_domain') && function_exists('ixir_cart_save')) {
                $bindIndex = $productIndex >= 0 ? $productIndex : null;
                $cart = ixir_cart_bind_latest_domain($cart ?: ixir_cart_session(), $latestDomain, $bindIndex);
                if ($editing && function_exists('ixir_cart_drop_replaced_edit_domain')) {
                    $cart = ixir_cart_drop_replaced_edit_domain($cart, $latestDomain);
                }
                ixir_cart_save($cart);
            }
            $domainSummary = ixir_configure_bound_domain_summary($latestDomain, is_array($cart) ? $cart : []);
            if ($domainSummary) {
                $result['ixirBoundDomain'] = $domainSummary;
            }
        }
        if ($editing && $productDomain !== '' && empty($_SESSION['ixirEditDomain']['heldProduct'])) {
            if (function_exists('ixir_cart_drop_replaced_edit_domain')) {
                $cart = ixir_cart_drop_replaced_edit_domain($cart ?: ixir_cart_session(), $productDomain);
                if (function_exists('ixir_cart_save')) {
                    ixir_cart_save($cart);
                }
            }
            unset($_SESSION['ixirEditDomain']);
            $editing = false;
        }
        if (!empty($result['addons']) && is_array($result['addons']) && $productIndex >= 0) {
            $restored = (isset($cart['products'][$productIndex]) && is_array($cart['products'][$productIndex]))
                ? $cart['products'][$productIndex]
                : [];
            $heldAddons = [];
            if (!empty($restored['addons']) && is_array($restored['addons'])) {
                foreach ($restored['addons'] as $addon) {
                    $addonId = is_array($addon)
                        ? (int) ($addon['addonid'] ?? $addon['id'] ?? 0)
                        : (int) $addon;
                    if ($addonId > 0) {
                        $heldAddons[$addonId] = true;
                    }
                }
            }
            if ($heldAddons) {
                foreach ($result['addons'] as $index => $addon) {
                    if (!empty($heldAddons[(int) ($addon['id'] ?? 0)])) {
                        $result['addons'][$index]['status'] = true;
                    }
                }
            }
        }
        return $result;
    }
    if ($file === 'viewcart' && function_exists('ixir_cart_session')) {
        try {
            $catalogFile = dirname(__DIR__) . '/ixir-product-catalog.php';
            if (is_file($catalogFile)) {
                require_once $catalogFile;
            }
            if (function_exists('ixir_cart_abandon_domain_edit')) {
                ixir_cart_abandon_domain_edit();
            } else {
                unset($_SESSION['ixirEditDomain']);
            }
            $cart = function_exists('ixir_cart_sync_bound_domains')
                ? ixir_cart_sync_bound_domains()
                : ixir_cart_session();
            $result = [
                'ixirCartConfigureUrls' => function_exists('ixir_cart_configure_urls')
                    ? ixir_cart_configure_urls($cart)
                    : [],
            ];
            $sessionProducts = (isset($cart['products']) && is_array($cart['products'])) ? $cart['products'] : [];
            $shown = (isset($vars['products']) && is_array($vars['products'])) ? $vars['products'] : [];
            if (!$sessionProducts) {
                if (function_exists('ixir_viewcart_ssr_vars')) {
                    $result = array_merge($result, ixir_viewcart_ssr_vars(array_merge($vars, $result)));
                }
                return $result;
            }
            $productsPatched = false;
            foreach ($shown as $num => $row) {
                if (!is_array($row) || !isset($sessionProducts[$num]) || !is_array($sessionProducts[$num])) {
                    continue;
                }
                $sessionDomain = strtolower(trim((string) ($sessionProducts[$num]['domain'] ?? '')));
                $shownDomain = strtolower(trim((string) ($row['domain'] ?? '')));
                if ($sessionDomain !== '' && $sessionDomain !== $shownDomain) {
                    $shown[$num]['domain'] = $sessionDomain;
                    $productsPatched = true;
                }
            }
            if ($productsPatched) {
                $result['products'] = $shown;
            }
            $shownPids = [];
            foreach ($shown as $row) {
                if (!is_array($row)) {
                    continue;
                }
                $info = is_array($row['productinfo'] ?? null) ? $row['productinfo'] : [];
                $pid = (int) ($row['pid'] ?? $info['pid'] ?? 0);
                $domain = strtolower(trim((string) ($row['domain'] ?? '')));
                $shownPids[$pid . '|' . $domain] = true;
                if ($pid > 0) {
                    $shownPids[$pid . '|'] = true;
                }
            }
            $cycleLabels = [
                'monthly' => '1 Aylık',
                'quarterly' => '3 Aylık',
                'semiannually' => '6 Aylık',
                'annually' => '1 Yıllık',
                'biennially' => '2 Yıllık',
                'triennially' => '3 Yıllık',
            ];
            $missing = [];
            foreach ($sessionProducts as $index => $product) {
                if (!is_array($product) || empty($product['pid'])) {
                    continue;
                }
                $pid = (int) $product['pid'];
                $domain = strtolower(trim((string) ($product['domain'] ?? '')));
                if (!empty($shownPids[$pid . '|' . $domain]) || !empty($shownPids[$pid . '|'])) {
                    continue;
                }
                $dbName = '';
                $groupName = '';
                if (class_exists('\WHMCS\Database\Capsule')) {
                    try {
                        $row = \WHMCS\Database\Capsule::table('tblproducts')
                            ->where('id', $pid)
                            ->first(['name', 'gid']);
                        if ($row) {
                            $dbName = (string) ($row->name ?? '');
                            $gid = (int) ($row->gid ?? 0);
                            if ($gid > 0) {
                                $groupName = (string) \WHMCS\Database\Capsule::table('tblproductgroups')
                                    ->where('id', $gid)
                                    ->value('name');
                            }
                        }
                    } catch (\Throwable $e) {
                        $dbName = '';
                    }
                }
                $publicName = function_exists('ixir_product_public_name')
                    ? ixir_product_public_name($pid, $dbName, $product)
                    : ($dbName !== '' ? $dbName : 'Hosting');
                $cycle = strtolower((string) ($product['billingcycle'] ?? ''));
                $price = trim((string) ($product['ixirprice'] ?? '0,00'));
                if ($price === '') {
                    $price = '0,00';
                }
                $missing[$index] = [
                    'pid' => $pid,
                    'domain' => $domain,
                    'billingcycle' => $cycle,
                    'billingcyclefriendly' => $cycleLabels[$cycle] ?? $cycle,
                    'qty' => max(1, (int) ($product['qty'] ?? 1)),
                    'allowqty' => 0,
                    'addons' => [],
                    'configoptions' => [],
                    'productinfo' => [
                        'pid' => $pid,
                        'name' => $publicName,
                        'groupname' => $groupName,
                    ],
                    'pricing' => [
                        'totalTodayExcludingTaxSetup' => $price,
                    ],
                ];
            }
            if ($missing) {
                $products = $shown;
                foreach ($missing as $index => $row) {
                    $products[$index] = $row;
                }
                ksort($products, SORT_NUMERIC);
                $result['products'] = $products;
                $result['cartitems'] = (int) ($vars['cartitems'] ?? 0) + count($missing);
            }
            if (function_exists('ixir_viewcart_ssr_vars')) {
                $result = array_merge($result, ixir_viewcart_ssr_vars(array_merge($vars, $result)));
            }
            return $result;
        } catch (\Throwable $e) {
            return [];
        }
    }
    return [];
});