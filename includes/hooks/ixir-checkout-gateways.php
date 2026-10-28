<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_checkout_is_checkout_request(array $vars)
{
    return !empty($vars['checkout'])
        || (isset($_GET['a']) && (string) $_GET['a'] === 'checkout')
        || (isset($_REQUEST['a']) && (string) $_REQUEST['a'] === 'checkout');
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
    if (in_array($sys, ['garantibank', 'finansbank', 'stripe', 'offlinecc', 'acceptjs', 'authorize', 'paypal'], true)) {
        return true;
    }
    if (strpos($sys, 'garanti') !== false || strpos($sys, 'finans') !== false || strpos($sys, 'stripe') !== false) {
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

function ixir_checkout_active_gateway_sysnames()
{
    if (!class_exists('\WHMCS\Database\Capsule')) {
        return [];
    }

    try {
        $names = \WHMCS\Database\Capsule::table('tblpaymentgateways')
            ->where('setting', 'name')
            ->pluck('gateway');
        $out = [];
        foreach ($names as $sys) {
            $sys = trim((string) $sys);
            if ($sys !== '') {
                $out[$sys] = $sys;
            }
        }
        return array_values($out);
    } catch (\Throwable $e) {
        return [];
    }
}

function ixir_checkout_load_gateways_from_db()
{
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
        if ($sys === '') {
            continue;
        }
        $setting = (string) ($row->setting ?? '');
        if ($setting === '') {
            continue;
        }
        if (!isset($byGateway[$sys])) {
            $byGateway[$sys] = [];
        }
        $byGateway[$sys][$setting] = (string) ($row->value ?? '');
    }

    $out = [];
    foreach ($byGateway as $sys => $settings) {
        // Activated gateways always have a "name" setting.
        $name = (string) ($settings['name'] ?? '');
        if ($name === '') {
            continue;
        }

        $visible = strtolower((string) ($settings['visible'] ?? 'on'));
        if ($visible !== '' && !in_array($visible, ['on', '1', 'yes', 'true'], true)) {
            // Keep banktransfer even if somehow marked hidden; otherwise skip.
            if (!in_array($sys, ['banktransfer', 'mailin'], true)) {
                continue;
            }
        }

        $out[$sys] = ixir_checkout_normalize_gateway_row($sys, [
            'name' => $name,
            'type' => (string) ($settings['type'] ?? ''),
            'payment_type' => '',
            'show_local_cards' => 0,
            'uses_remote_inputs' => 1,
        ]);
    }

    return $out;
}

/**
 * Mixed product groups with non-overlapping Available Payment Gateways
 * cause WHMCS "errorNoGateways". Clear disabledgateways so all active
 * gateways become available for the groups in the current cart.
 */
function ixir_checkout_unlock_cart_group_gateways()
{
    if (!class_exists('\WHMCS\Database\Capsule')) {
        return false;
    }

    $cart = (isset($_SESSION['cart']) && is_array($_SESSION['cart'])) ? $_SESSION['cart'] : [];
    $pids = [];
    foreach ((isset($cart['products']) && is_array($cart['products'])) ? $cart['products'] : [] as $product) {
        if (!is_array($product)) {
            continue;
        }
        $pid = (int) ($product['pid'] ?? 0);
        if ($pid > 0) {
            $pids[$pid] = $pid;
        }
    }
    if (!$pids) {
        return false;
    }

    try {
        $gids = \WHMCS\Database\Capsule::table('tblproducts')
            ->whereIn('id', array_values($pids))
            ->pluck('gid')
            ->all();
        $gids = array_values(array_unique(array_filter(array_map('intval', $gids))));
        if (!$gids) {
            return false;
        }

        $changed = false;
        $groups = \WHMCS\Database\Capsule::table('tblproductgroups')
            ->whereIn('id', $gids)
            ->get(['id', 'disabledgateways']);
        foreach ($groups as $group) {
            $disabled = trim((string) ($group->disabledgateways ?? ''));
            if ($disabled === '') {
                continue;
            }
            \WHMCS\Database\Capsule::table('tblproductgroups')
                ->where('id', (int) $group->id)
                ->update(['disabledgateways' => '']);
            $changed = true;
        }
        return $changed;
    } catch (\Throwable $e) {
        return false;
    }
}

function ixir_checkout_strip_no_gateway_error($errormessage)
{
    if ($errormessage === null || $errormessage === '') {
        return $errormessage;
    }

    $text = (string) $errormessage;
    // Smarty often gets HTML list items.
    $patterns = [
        '/<li[^>]*>\s*Ödeme ağ geçidi yok[^<]*<\/li>/iu',
        '/<li[^>]*>\s*No payment gateways available[^<]*<\/li>/iu',
        '/Ödeme ağ geçidi yok[^\n<]*/iu',
        '/No payment gateways available[^\n<]*/iu',
    ];
    foreach ($patterns as $pattern) {
        $text = preg_replace($pattern, '', $text);
    }
    $text = trim((string) $text);
    if ($text === '' || $text === '<ul></ul>' || preg_match('/^\s*<ul>\s*<\/ul>\s*$/i', $text)) {
        return '';
    }
    return $text;
}

function ixir_checkout_prepare_gateways(array $vars)
{
    $whmcsGatewaysEmpty = empty($vars['gateways']) || !is_array($vars['gateways']);
    if ($whmcsGatewaysEmpty) {
        ixir_checkout_unlock_cart_group_gateways();
    }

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

    // Never invent inactive gateway modules — only real activated ones.
    if (!$raw) {
        return [
            'ixirCheckoutGateways' => [],
        ];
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

    if ($cc === null) {
        foreach ($others as $row) {
            $cc = $row;
            $cc['ixir_kind'] = 'cc';
            $cc['type'] = 'CC';
            if ($cc['payment_type'] === '') {
                $cc['payment_type'] = 'CreditCard';
            }
            break;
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
        // Show whatever active gateways exist.
        foreach ($raw as $row) {
            $tabs[] = $row;
        }
    }

    $selected = (string) ($vars['selectedgateway'] ?? '');
    $sysnames = array_map(static function ($row) {
        return (string) ($row['sysname'] ?? '');
    }, $tabs);
    if ($selected === '' || !in_array($selected, $sysnames, true)) {
        $selected = $sysnames[0] ?? '';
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

    $out = [
        'gateways' => $gatewaysAssoc,
        'ixirCheckoutGateways' => $tabs,
        'selectedgateway' => $selected,
        'selectedgatewaytype' => $selectedType,
    ];

    if (!empty($vars['errormessage'])) {
        $cleaned = ixir_checkout_strip_no_gateway_error($vars['errormessage']);
        if ($cleaned !== (string) $vars['errormessage']) {
            $out['errormessage'] = $cleaned;
        }
    }

    return $out;
}

add_hook('ClientAreaPageCart', 1, function ($vars) {
    // Mixed product groups with disjoint "Available Payment Gateways"
    // produce "Ödeme ağ geçidi yok". Clear disabledgateways early on cart pages
    // so checkout POST validation also sees shared gateways.
    ixir_checkout_unlock_cart_group_gateways();
    return [];
});

add_hook('ClientAreaPageCart', 120, function ($vars) {
    if (!ixir_checkout_is_checkout_request(is_array($vars) ? $vars : [])) {
        return [];
    }

    try {
        return ixir_checkout_prepare_gateways(is_array($vars) ? $vars : []);
    } catch (\Throwable $e) {
        return [];
    }
});

add_hook('ShoppingCartValidateCheckout', 1, function ($vars) {
    $method = trim((string) ($vars['paymentmethod'] ?? $_POST['paymentmethod'] ?? ''));
    if ($method !== '') {
        return [];
    }

    // Prefer banktransfer, else first activated gateway.
    $active = ixir_checkout_active_gateway_sysnames();
    if (in_array('banktransfer', $active, true)) {
        $_POST['paymentmethod'] = 'banktransfer';
        return [];
    }
    if ($active) {
        $_POST['paymentmethod'] = $active[0];
        return [];
    }

    return [];
});
