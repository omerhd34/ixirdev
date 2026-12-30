<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_checkout_is_checkout_request(array $vars)
{
    if (!empty($vars['checkout'])) {
        return true;
    }
    $a = (string) ($_GET['a'] ?? $_REQUEST['a'] ?? '');
    if ($a === 'checkout') {
        return true;
    }
    $uri = (string) ($_SERVER['REQUEST_URI'] ?? '');
    if (preg_match('#/(?:sepet/odeme|cart\.php\?a=checkout)#i', $uri)) {
        return true;
    }
    $file = strtolower((string) ($vars['templatefile'] ?? ''));
    if ($file === 'viewcart' && (!empty($vars['checkout']) || $a === 'checkout')) {
        return true;
    }
    return false;
}

function ixir_checkout_gateway_is_bank($sysname, $type = '', $paymentType = '', $name = '')
{
    $sys = strtolower((string) $sysname);
    $type = strtolower((string) $type);
    $paymentType = strtolower((string) $paymentType);
    $name = strtolower((string) $name);

    if (in_array($sys, ['banktransfer', 'mailin'], true)) {
        return true;
    }
    if (in_array($paymentType, ['invoicing', 'mailin'], true)) {
        return true;
    }
    if (strpos($name, 'havale') !== false || strpos($name, 'eft') !== false || strpos($name, 'transfer') !== false) {
        return true;
    }

    return false;
}

function ixir_checkout_gateway_is_cc($sysname, $type = '', $paymentType = '', $name = '')
{
    if (ixir_checkout_gateway_is_bank($sysname, $type, $paymentType, $name)) {
        return false;
    }

    $sys = strtolower((string) $sysname);
    $type = strtolower((string) $type);
    $paymentType = strtolower((string) $paymentType);
    $name = strtolower((string) $name);

    if ($type === 'cc' || in_array($paymentType, ['creditcard', 'remotecreditcard', 'cc'], true)) {
        return true;
    }
    if (preg_match('/garanti|finans|stripe|offlinecc|acceptjs|authorize|paypal|paytr|tiko|iyzico/', $sys)) {
        return true;
    }
    if (strpos($name, 'kart') !== false || strpos($name, 'credit') !== false || strpos($name, 'card') !== false) {
        return true;
    }

    return false;
}

function ixir_checkout_normalize_gateway_row($sysname, array $row = [])
{
    $sys = (string) $sysname;
    $name = (string) ($row['name'] ?? $sys);
    $type = (string) ($row['type'] ?? '');
    $paymentType = (string) ($row['payment_type'] ?? '');
    $isBank = ixir_checkout_gateway_is_bank($sys, $type, $paymentType, $name);
    $isCc = ixir_checkout_gateway_is_cc($sys, $type, $paymentType, $name);

    return [
        'sysname' => $sys,
        'name' => $name !== '' ? $name : $sys,
        'type' => $isCc ? 'CC' : $type,
        'payment_type' => $isBank ? 'Invoicing' : ($isCc ? ($paymentType !== '' ? $paymentType : 'CreditCard') : $paymentType),
        'show_local_cards' => $row['show_local_cards'] ?? 0,
        'uses_remote_inputs' => $row['uses_remote_inputs'] ?? ($isCc ? 1 : 0),
        'ixir_kind' => $isCc ? 'cc' : ($isBank ? 'bank' : 'other'),
    ];
}

function ixir_checkout_module_exists($sysname)
{
    $sys = preg_replace('/[^a-z0-9_-]/i', '', (string) $sysname);
    if ($sys === '') {
        return false;
    }
    $root = defined('ROOTDIR') ? ROOTDIR : dirname(__DIR__, 2);
    $path = $root . DIRECTORY_SEPARATOR . 'modules' . DIRECTORY_SEPARATOR . 'gateways' . DIRECTORY_SEPARATOR . $sys . '.php';
    return is_file($path);
}

function ixir_checkout_load_gateways_from_db()
{
    $out = [];

    try {
        if (class_exists('\WHMCS\Module\GatewaySetting')
            && method_exists('\WHMCS\Module\GatewaySetting', 'getActiveGatewayFriendlyNames')
        ) {
            $names = \WHMCS\Module\GatewaySetting::getActiveGatewayFriendlyNames();
            if (is_array($names) || $names instanceof Traversable) {
                foreach ($names as $sys => $friendly) {
                    $sys = trim((string) $sys);
                    if ($sys === '' || !ixir_checkout_module_exists($sys)) {
                        continue;
                    }
                    $out[$sys] = ixir_checkout_normalize_gateway_row($sys, [
                        'name' => (string) $friendly,
                    ]);
                }
            }
        }
    } catch (\Throwable $e) {
    }

    if ($out) {
        return $out;
    }

    if (!class_exists('\WHMCS\Database\Capsule')) {
        return [];
    }

    try {
        $rows = \WHMCS\Database\Capsule::table('tblpaymentgateways')->get();
    } catch (\Throwable $e) {
        return [];
    }

    $byGateway = [];
    foreach ($rows as $row) {
        $sys = trim((string) ($row->gateway ?? ''));
        $setting = trim((string) ($row->setting ?? ''));
        if ($sys === '' || $setting === '') {
            continue;
        }
        if (!isset($byGateway[$sys])) {
            $byGateway[$sys] = [];
        }
        $byGateway[$sys][$setting] = (string) ($row->value ?? '');
    }

    foreach ($byGateway as $sys => $settings) {
        if (!ixir_checkout_module_exists($sys)) {
            continue;
        }
        $name = (string) ($settings['name'] ?? $settings['FriendlyName'] ?? $sys);
        $visible = strtolower(trim((string) ($settings['visible'] ?? 'on')));
        if ($visible !== '' && !in_array($visible, ['on', '1', 'yes', 'true', ''], true)) {
            if (!in_array($sys, ['banktransfer', 'mailin'], true)) {
                continue;
            }
        }
        $out[$sys] = ixir_checkout_normalize_gateway_row($sys, [
            'name' => $name !== '' ? $name : $sys,
            'type' => (string) ($settings['type'] ?? ''),
        ]);
    }

    return $out;
}

function ixir_checkout_fallback_gateways()
{
    $out = [];
    if (ixir_checkout_module_exists('banktransfer')) {
        $out['banktransfer'] = ixir_checkout_normalize_gateway_row('banktransfer', [
            'name' => 'Banka Havalesi / EFT',
            'payment_type' => 'Invoicing',
            'uses_remote_inputs' => 0,
        ]);
    }
    foreach (['garantibank', 'finansbank', 'stripe', 'offlinecc'] as $sys) {
        if (!ixir_checkout_module_exists($sys)) {
            continue;
        }
        $out[$sys] = ixir_checkout_normalize_gateway_row($sys, [
            'name' => 'Kredi Kartı',
            'type' => 'CC',
            'payment_type' => 'CreditCard',
            'uses_remote_inputs' => 1,
        ]);
        break;
    }
    return $out;
}

function ixir_checkout_gateway_setting_upsert($gateway, $setting, $value)
{
    $gateway = (string) $gateway;
    $setting = (string) $setting;
    if ($gateway === '' || $setting === '') {
        return;
    }

    $exists = \WHMCS\Database\Capsule::table('tblpaymentgateways')
        ->where('gateway', $gateway)
        ->where('setting', $setting)
        ->exists();
    if ($exists) {
        \WHMCS\Database\Capsule::table('tblpaymentgateways')
            ->where('gateway', $gateway)
            ->where('setting', $setting)
            ->update(['value' => (string) $value]);
        return;
    }

    $row = [
        'gateway' => $gateway,
        'setting' => $setting,
        'value' => (string) $value,
        'order' => 1,
    ];
    try {
        \WHMCS\Database\Capsule::table('tblpaymentgateways')->insert($row);
    } catch (\Throwable $e) {
        unset($row['order']);
        try {
            \WHMCS\Database\Capsule::table('tblpaymentgateways')->insert($row);
        } catch (\Throwable $e2) {
        }
    }
}

function ixir_checkout_unlock_cart_group_gateways()
{
    if (!class_exists('\WHMCS\Database\Capsule')) {
        return false;
    }

    try {
        if (ixir_checkout_module_exists('banktransfer')) {
            ixir_checkout_gateway_setting_upsert('banktransfer', 'name', 'Banka Havalesi / EFT');
            ixir_checkout_gateway_setting_upsert('banktransfer', 'visible', 'on');
            ixir_checkout_gateway_setting_upsert('banktransfer', 'order', '1');
            $hasInstructions = \WHMCS\Database\Capsule::table('tblpaymentgateways')
                ->where('gateway', 'banktransfer')
                ->where('setting', 'instructions')
                ->exists();
            if (!$hasInstructions) {
                ixir_checkout_gateway_setting_upsert(
                    'banktransfer',
                    'instructions',
                    "Banka: Garanti BBVA\nHesap Sahibi: Eurota Internet Services Ltd.\nIBAN: TR64 0006 2001 4450 0006 2989 93"
                );
            }
        }

        foreach (['garantibank', 'finansbank', 'stripe', 'offlinecc'] as $ccSys) {
            if (!ixir_checkout_module_exists($ccSys)) {
                continue;
            }
            $exists = \WHMCS\Database\Capsule::table('tblpaymentgateways')
                ->where('gateway', $ccSys)
                ->exists();
            if (!$exists) {
                continue;
            }
            ixir_checkout_gateway_setting_upsert($ccSys, 'visible', 'on');
            $hasName = \WHMCS\Database\Capsule::table('tblpaymentgateways')
                ->where('gateway', $ccSys)
                ->where('setting', 'name')
                ->exists();
            if (!$hasName) {
                ixir_checkout_gateway_setting_upsert($ccSys, 'name', 'Kredi Kartı');
            }
            break;
        }

        \WHMCS\Database\Capsule::table('tblproductgroups')->update(['disabledgateways' => '']);

        return true;
    } catch (\Throwable $e) {
        return false;
    }
}

function ixir_checkout_strip_no_gateway_error($errormessage)
{
    if ($errormessage === null || $errormessage === '') {
        return '';
    }

    $text = (string) $errormessage;
    $patterns = [
        '/<li[^>]*>\s*Ödeme ağ geçidi yok[^<]*<\/li>/iu',
        '/<li[^>]*>\s*No payment gateways available[^<]*<\/li>/iu',
        '/Ödeme ağ geçidi yok[^\n<]*/iu',
        '/No payment gateways available[^\n<]*/iu',
    ];
    foreach ($patterns as $pattern) {
        $text = preg_replace($pattern, '', $text);
    }
    $text = trim(preg_replace('/<ul>\s*<\/ul>/i', '', (string) $text));
    return $text;
}

function ixir_checkout_prepare_gateways(array $vars)
{
    ixir_checkout_unlock_cart_group_gateways();

    $raw = [];
    if (!empty($vars['gateways']) && is_array($vars['gateways'])) {
        foreach ($vars['gateways'] as $key => $row) {
            if (!is_array($row)) {
                continue;
            }
            $sys = (string) ($row['sysname'] ?? $key);
            if ($sys === '') {
                continue;
            }
            $raw[$sys] = ixir_checkout_normalize_gateway_row($sys, $row);
        }
    }

    if (!$raw) {
        $raw = ixir_checkout_load_gateways_from_db();
    }
    if (!$raw) {
        $raw = ixir_checkout_fallback_gateways();
    }

    $bank = null;
    $cc = null;
    $others = [];
    foreach ($raw as $sys => $row) {
        $kind = $row['ixir_kind'] ?? 'other';
        if ($kind === 'bank' && $bank === null) {
            $bank = $row;
            continue;
        }
        if ($kind === 'cc' && $cc === null) {
            $cc = $row;
            continue;
        }
        $others[$sys] = $row;
    }

    if ($bank === null && isset($raw['banktransfer'])) {
        $bank = $raw['banktransfer'];
    }
    if ($bank === null && ixir_checkout_module_exists('banktransfer')) {
        $bank = ixir_checkout_fallback_gateways()['banktransfer'] ?? null;
    }

    if ($cc === null) {
        foreach ($others as $row) {
            $cc = $row;
            $cc['ixir_kind'] = 'cc';
            $cc['type'] = 'CC';
            if (($cc['payment_type'] ?? '') === '') {
                $cc['payment_type'] = 'CreditCard';
            }
            break;
        }
    }
    if ($cc === null) {
        $fb = ixir_checkout_fallback_gateways();
        foreach ($fb as $sys => $row) {
            if (($row['ixir_kind'] ?? '') === 'cc') {
                $cc = $row;
                break;
            }
        }
    }

    $tabs = [];
    if ($bank) {
        $bank['name'] = 'Banka Havalesi / EFT';
        $bank['ixir_kind'] = 'bank';
        $tabs[] = $bank;
    }
    if ($cc) {
        $cc['name'] = 'Kredi Kartı';
        $cc['ixir_kind'] = 'cc';
        $tabs[] = $cc;
    }
    if (!$tabs) {
        foreach ($raw as $row) {
            $tabs[] = $row;
        }
    }

    if (!$tabs && ixir_checkout_module_exists('banktransfer')) {
        $tabs[] = ixir_checkout_normalize_gateway_row('banktransfer', [
            'name' => 'Banka Havalesi / EFT',
            'payment_type' => 'Invoicing',
        ]);
    }

    $selected = (string) ($vars['selectedgateway'] ?? '');
    $sysnames = [];
    foreach ($tabs as $row) {
        $sysnames[] = (string) ($row['sysname'] ?? '');
    }
    if ($selected === '' || !in_array($selected, $sysnames, true)) {
        $selected = $sysnames[0] ?? 'banktransfer';
    }

    $selectedType = '';
    foreach ($tabs as $row) {
        if (($row['sysname'] ?? '') === $selected && ($row['ixir_kind'] ?? '') === 'cc') {
            $selectedType = 'CC';
            break;
        }
    }

    $gatewaysAssoc = [];
    foreach ($tabs as $row) {
        $gatewaysAssoc[$row['sysname']] = $row;
    }

    return [
        'gateways' => $gatewaysAssoc,
        'ixirCheckoutGateways' => array_values($tabs),
        'selectedgateway' => $selected,
        'selectedgatewaytype' => $selectedType,
        'checkout' => 1,
    ];
}

function ixir_checkout_admin_username()
{
    if (!class_exists('\WHMCS\Database\Capsule')) {
        return '';
    }
    try {
        return (string) \WHMCS\Database\Capsule::table('tbladmins')
            ->where('disabled', 0)
            ->orderBy('id')
            ->value('username');
    } catch (\Throwable $e) {
        return '';
    }
}

function ixir_checkout_native_gateways_available()
{
    try {
        if (class_exists('\WHMCS\Module\GatewaySetting')
            && method_exists('\WHMCS\Module\GatewaySetting', 'getActiveGatewayFriendlyNames')
        ) {
            $names = \WHMCS\Module\GatewaySetting::getActiveGatewayFriendlyNames();
            if ((is_array($names) || $names instanceof Traversable) && count($names)) {
                return true;
            }
        }
    } catch (\Throwable $e) {
    }

    if (!class_exists('\WHMCS\Database\Capsule')) {
        return false;
    }

    try {
        return (int) \WHMCS\Database\Capsule::table('tblpaymentgateways')
            ->where('setting', 'visible')
            ->whereIn('value', ['on', '1', 'yes', 'true'])
            ->count() > 0;
    } catch (\Throwable $e) {
        return false;
    }
}

function ixir_checkout_client_id()
{
    $clientId = (int) ($_SESSION['uid'] ?? 0);
    try {
        if (class_exists('\WHMCS\Authentication\CurrentUser')) {
            $current = new \WHMCS\Authentication\CurrentUser();
            if (method_exists($current, 'client') && $current->client()) {
                $clientId = (int) $current->client()->id;
            }
        }
    } catch (\Throwable $e) {
    }
    return $clientId;
}

function ixir_checkout_has_value($value)
{
    if (!is_array($value)) {
        return !empty($value);
    }
    foreach ($value as $item) {
        if (ixir_checkout_has_value($item)) {
            return true;
        }
    }
    return false;
}

function ixir_checkout_log_native($reason)
{
    if (!function_exists('logActivity')) {
        return;
    }
    $cart = (isset($_SESSION['cart']) && is_array($_SESSION['cart'])) ? $_SESSION['cart'] : [];
    $shape = [];
    foreach ($cart as $key => $value) {
        if (!ixir_checkout_has_value($value)) {
            continue;
        }
        if (!is_array($value) || stripos((string) $key, 'renewals') === false) {
            $shape[$key] = is_array($value) ? count($value) : gettype($value);
            continue;
        }
        foreach ($value as $id => $item) {
            $shape[$key][$id] = is_array($item) ? array_keys($item) : (is_scalar($item) ? $item : gettype($item));
        }
    }
    logActivity('İxir ödeme: havale siparişi WHMCS adımına bırakıldı (' . $reason . ') ' . json_encode($shape, JSON_UNESCAPED_UNICODE));
}

function ixir_checkout_domain_renewals($clientId)
{
    $cart = (isset($_SESSION['cart']) && is_array($_SESSION['cart'])) ? $_SESSION['cart'] : [];
    $lists = [];
    foreach ($cart as $key => $value) {
        $name = strtolower((string) $key);
        if (strpos($name, 'renewals') === false || !ixir_checkout_has_value($value)) {
            continue;
        }
        if (!is_array($value)) {
            return null;
        }
        if (array_intersect_key($value, ['domains' => 1, 'services' => 1, 'addons' => 1])) {
            $rest = $value;
            unset($rest['domains']);
            if (ixir_checkout_has_value($rest)) {
                return null;
            }
            $value = (array) ($value['domains'] ?? []);
        } elseif ($name !== 'renewals' && $name !== 'domainrenewals') {
            return null;
        }
        $lists[] = $value;
    }
    $years = [];
    foreach ($lists as $list) {
        foreach ($list as $domainId => $period) {
            if (is_array($period)) {
                $period = $period['period'] ?? $period['regperiod'] ?? null;
            }
            if ((int) $domainId <= 0 || !is_numeric($period) || (int) $period <= 0) {
                return null;
            }
            $years[(int) $domainId] = (int) $period;
        }
    }
    if (!$years) {
        return [];
    }

    try {
        $names = \WHMCS\Database\Capsule::table('tbldomains')
            ->where('userid', (int) $clientId)
            ->whereIn('id', array_keys($years))
            ->pluck('domain', 'id');
    } catch (\Throwable $e) {
        return null;
    }

    $renewals = [];
    foreach ($years as $domainId => $period) {
        $name = strtolower(trim((string) ($names[$domainId] ?? '')));
        if ($name === '' || isset($renewals[$name])) {
            return null;
        }
        $renewals[$name] = $period;
    }
    return $renewals;
}

function ixir_checkout_build_addorder_payload($paymentMethod)
{
    $clientId = ixir_checkout_client_id();
    if ($clientId <= 0) {
        return null;
    }

    $cart = (isset($_SESSION['cart']) && is_array($_SESSION['cart'])) ? $_SESSION['cart'] : [];
    $products = (isset($cart['products']) && is_array($cart['products'])) ? $cart['products'] : [];
    $domains = (isset($cart['domains']) && is_array($cart['domains'])) ? $cart['domains'] : [];
    $renewals = ixir_checkout_domain_renewals($clientId);
    if ($renewals === null || (!$products && !$domains && !$renewals)) {
        return null;
    }

    $payload = [
        'clientid' => $clientId,
        'paymentmethod' => $paymentMethod,
    ];

    $pids = [];
    $cycles = [];
    $quantities = [];
    $configoptions = [];
    $customfields = [];
    $addons = [];
    $addonQuantities = [];
    $servers = ['hostname' => [], 'ns1prefix' => [], 'ns2prefix' => [], 'rootpw' => []];
    $domainNames = [];
    foreach ($products as $product) {
        if (!is_array($product) || (int) ($product['pid'] ?? 0) <= 0) {
            return null;
        }
        $pids[] = (int) $product['pid'];
        $cycles[] = (string) ($product['billingcycle'] ?? '');
        $quantities[] = max(1, (int) ($product['qty'] ?? 1));
        $domainNames[] = (string) ($product['domain'] ?? '');
        $configoptions[] = base64_encode(serialize($product['configoptions'] ?? []));
        $customfields[] = base64_encode(serialize($product['customfields'] ?? []));
        $addonIds = [];
        $addonQty = [];
        foreach ((array) ($product['addons'] ?? []) as $addon) {
            $addonId = (int) (is_array($addon) ? ($addon['addonid'] ?? 0) : $addon);
            if ($addonId > 0) {
                $addonIds[] = $addonId;
                $addonQty[] = max(1, (int) (is_array($addon) ? ($addon['qty'] ?? 1) : 1));
            }
        }
        $addons[] = implode(',', $addonIds);
        $addonQuantities[] = implode(',', $addonQty);
        $server = is_array($product['server'] ?? null) ? $product['server'] : [];
        foreach (array_keys($servers) as $field) {
            $servers[$field][] = (string) ($server[$field] ?? '');
        }
    }
    if ($pids) {
        $payload['pid'] = $pids;
        $payload['billingcycle'] = $cycles;
        $payload['qty'] = $quantities;
        $payload['configoptions'] = $configoptions;
        $payload['customfields'] = $customfields;
        $payload['addons'] = $addons;
        $payload['addonsqty'] = $addonQuantities;
        $payload += $servers;
    }

    if ($domains) {
        $rows = [];
        foreach ($domains as $domain) {
            $name = is_array($domain) ? trim((string) ($domain['domain'] ?? '')) : '';
            if ($name === '') {
                return null;
            }
            $index = null;
            foreach ($domainNames as $i => $existing) {
                if (!isset($rows[$i]) && strcasecmp($existing, $name) === 0) {
                    $index = $i;
                    break;
                }
            }
            if ($index === null) {
                $index = count($domainNames);
                $domainNames[] = $name;
            }
            $rows[$index] = $domain;
        }
        foreach (array_keys($domainNames) as $i) {
            $row = $rows[$i] ?? [];
            $type = strtolower((string) ($row['type'] ?? 'register'));
            $payload['domaintype'][$i] = $row ? ($type === 'transfer' ? 'transfer' : 'register') : '';
            $payload['regperiod'][$i] = $row ? max(1, (int) ($row['regperiod'] ?? 1)) : '';
            $payload['eppcode'][$i] = (string) ($row['eppcode'] ?? '');
            $payload['idnlanguage'][$i] = (string) ($row['idnLanguage'] ?? $row['idnlanguage'] ?? '');
            $payload['domainfields'][$i] = base64_encode(serialize($row['fields'] ?? []));
            foreach (['dnsmanagement', 'emailforwarding', 'idprotection'] as $option) {
                $payload[$option][$i] = !empty($row[$option]);
            }
        }
    }
    if ($domainNames) {
        $payload['domain'] = $domainNames;
    }
    if ($renewals) {
        $payload['domainrenewals'] = $renewals;
    }
    for ($i = 1; $i <= 5; $i++) {
        if (!empty($cart['ns' . $i])) {
            $payload['nameserver' . $i] = (string) $cart['ns' . $i];
        }
    }

    if (!empty($cart['promo'])) {
        $payload['promocode'] = (string) $cart['promo'];
    }

    return $payload;
}

function ixir_checkout_cart_needs_native()
{
    $cart = (isset($_SESSION['cart']) && is_array($_SESSION['cart'])) ? $_SESSION['cart'] : [];
    if (ixir_checkout_has_value($cart['addons'] ?? [])) {
        return true;
    }
    return ixir_checkout_domain_renewals(ixir_checkout_client_id()) === null;
}

function ixir_checkout_terms_missing()
{
    try {
        $required = class_exists('\WHMCS\Config\Setting')
            && (string) \WHMCS\Config\Setting::getValue('EnableTOSAccept') !== '';
    } catch (\Throwable $e) {
        $required = false;
    }
    return $required && empty($_POST['accepttos']);
}

function ixir_checkout_force_place_order($paymentMethod)
{
    $polyfill = dirname(__DIR__) . '/ixir-phpmailer-polyfill.php';
    if (is_file($polyfill)) {
        require_once $polyfill;
    }

    if (!function_exists('localAPI')) {
        return ['result' => 'error', 'message' => 'localAPI unavailable'];
    }

    $admin = ixir_checkout_admin_username();
    if ($admin === '') {
        return ['result' => 'error', 'message' => 'admin user missing'];
    }

    $payload = ixir_checkout_build_addorder_payload($paymentMethod);
    if ($payload === null) {
        return ['result' => 'error', 'message' => 'empty cart or not logged in'];
    }

    $prevDisable = $GLOBALS['disable_emails'] ?? null;
    $GLOBALS['disable_emails'] = true;

    try {
        $result = localAPI('AddOrder', $payload, $admin);
    } catch (\Throwable $e) {
        if ($prevDisable === null) {
            unset($GLOBALS['disable_emails']);
        } else {
            $GLOBALS['disable_emails'] = $prevDisable;
        }
        return ['result' => 'error', 'message' => $e->getMessage()];
    }

    if ($prevDisable === null) {
        unset($GLOBALS['disable_emails']);
    } else {
        $GLOBALS['disable_emails'] = $prevDisable;
    }

    if (!is_array($result)) {
        return ['result' => 'error', 'message' => 'invalid AddOrder response'];
    }

    if (($result['result'] ?? '') === 'success') {
        $_SESSION['cart'] = [
            'products' => [],
            'domains' => [],
            'addons' => [],
            'renewals' => [],
        ];
    }

    return $result;
}

function ixir_checkout_redirect_after_order(array $result)
{
    $invoiceId = (int) ($result['invoiceid'] ?? 0);
    $orderId = (int) ($result['orderid'] ?? 0);
    $root = function_exists('ixir_web_root') ? rtrim((string) ixir_web_root(), '/') : '';

    if ($invoiceId > 0) {
        $target = ($root !== '' ? $root : '') . '/fatura/' . $invoiceId;
    } elseif ($orderId > 0) {
        $target = ($root !== '' ? $root : '') . '/cart.php?a=complete';
    } else {
        return false;
    }

    if (!headers_sent()) {
        header('Location: ' . $target, true, 302);
        exit;
    }

    return false;
}

add_hook('ClientAreaInit', 1, function () {
    if (!ixir_checkout_is_checkout_request([])) {
        $methodHttp = strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET'));
        if (!($methodHttp === 'POST' && (!empty($_POST['checkout']) || !empty($_POST['submit'])))) {
            return;
        }
    }
    ixir_checkout_unlock_cart_group_gateways();
});
add_hook('ClientAreaPageCart', 1, function ($vars) {
    ixir_checkout_unlock_cart_group_gateways();
    return [];
});

add_hook('ClientAreaPageCart', 120, function ($vars) {
    $vars = is_array($vars) ? $vars : [];
    $isCheckout = ixir_checkout_is_checkout_request($vars)
        || (!empty($vars['templatefile']) && (string) $vars['templatefile'] === 'viewcart' && !empty($vars['checkout']));

    if (!$isCheckout) {
        $uri = (string) ($_SERVER['REQUEST_URI'] ?? '');
        if (!preg_match('#/sepet/odeme#i', $uri) && (string) ($_GET['a'] ?? '') !== 'checkout') {
            return [];
        }
    }

    try {
        $out = ixir_checkout_prepare_gateways($vars);
    } catch (\Throwable $e) {
        $fb = ixir_checkout_fallback_gateways();
        $tabs = array_values($fb);
        $out = [
            'gateways' => $fb,
            'ixirCheckoutGateways' => $tabs,
            'selectedgateway' => $tabs[0]['sysname'] ?? 'banktransfer',
            'selectedgatewaytype' => '',
            'checkout' => 1,
        ];
    }

    if (!empty($_SESSION['ixir_checkout_force_error'])) {
        $msg = (string) $_SESSION['ixir_checkout_force_error'];
        unset($_SESSION['ixir_checkout_force_error']);
        $out['errormessage'] = '<li>' . htmlspecialchars($msg, ENT_QUOTES, 'UTF-8') . '</li>';
    } elseif (!empty($vars['errormessage'])) {
        $whmcsGateways = (!empty($vars['gateways']) && is_array($vars['gateways'])) ? $vars['gateways'] : [];
        $out['errormessage'] = $whmcsGateways
            ? ixir_checkout_strip_no_gateway_error($vars['errormessage'])
            : $vars['errormessage'];
    }

    return $out;
});

add_hook('ShoppingCartValidateCheckout', 999, function ($vars) {
    ixir_checkout_unlock_cart_group_gateways();

    $method = trim((string) ($vars['paymentmethod'] ?? $_POST['paymentmethod'] ?? $_REQUEST['paymentmethod'] ?? ''));
    if ($method === '' || !ixir_checkout_module_exists($method)) {
        $raw = ixir_checkout_load_gateways_from_db();
        if (!$raw) {
            $raw = ixir_checkout_fallback_gateways();
        }
        if (isset($raw['banktransfer'])) {
            $method = 'banktransfer';
        } else {
            $first = array_key_first($raw);
            $method = $first ? (string) $first : 'banktransfer';
        }
    }

    $_POST['paymentmethod'] = $method;
    $_REQUEST['paymentmethod'] = $method;

    if (!ixir_checkout_gateway_is_bank($method)) {
        return [];
    }
    if (ixir_checkout_client_id() <= 0) {
        return 'Oturum bulunamadi. Lutfen tekrar giris yapin.';
    }

    if (ixir_checkout_cart_needs_native()) {
        ixir_checkout_log_native('sepet içeriği');
        return [];
    }
    if (ixir_checkout_terms_missing()) {
        ixir_checkout_log_native('sözleşme onayı yok');
        return [];
    }

    $result = ixir_checkout_force_place_order($method);
    if (($result['result'] ?? '') === 'success') {
        ixir_checkout_redirect_after_order($result);
        return 'Siparis olusturuldu, yonlendiriliyorsunuz...';
    }

    $msg = trim((string) ($result['message'] ?? ''));
    if ($msg === '') {
        $msg = 'Siparis olusturulamadi: ' . json_encode($result, JSON_UNESCAPED_UNICODE);
    }
    $_SESSION['ixir_checkout_force_error'] = $msg;
    return $msg;
});