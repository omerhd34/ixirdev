<?php

use WHMCS\Database\Capsule;

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

require_once dirname(__DIR__) . '/ixir-product-catalog.php';

function ixir_cart_score(array $cart)
{
    $score = 0;
    foreach (['products', 'domains', 'addons', 'renewals', 'domainrenewals'] as $key) {
        if (!empty($cart[$key]) && is_array($cart[$key])) {
            $score += count($cart[$key]);
        }
    }
    return $score;
}

function ixir_cart_merge_domains($left, $right)
{
    $out = [];
    $seen = [];
    foreach ([$left, $right] as $list) {
        if (!is_array($list)) {
            continue;
        }
        foreach ($list as $row) {
            if (!is_array($row)) {
                continue;
            }
            $name = strtolower(trim((string) ($row['domain'] ?? '')));
            if ($name === '' || isset($seen[$name])) {
                continue;
            }
            $seen[$name] = true;
            $out[] = $row;
        }
    }
    return $out;
}

function ixir_cart_merge_products($left, $right)
{
    $out = [];
    if (is_array($left)) {
        foreach ($left as $row) {
            if (is_array($row)) {
                $out[] = $row;
            }
        }
    }
    if (!is_array($right)) {
        return $out;
    }
    foreach ($right as $product) {
        if (!is_array($product)) {
            continue;
        }
        $pid = (int) ($product['pid'] ?? 0);
        $domain = strtolower(trim((string) ($product['domain'] ?? '')));
        $cycle = (string) ($product['billingcycle'] ?? '');
        $matched = false;
        foreach ($out as $index => $existing) {
            $existingPid = (int) ($existing['pid'] ?? 0);
            $existingDomain = strtolower(trim((string) ($existing['domain'] ?? '')));
            $existingCycle = (string) ($existing['billingcycle'] ?? '');
            if ($pid > 0 && $existingPid === $pid && $existingCycle === $cycle && $existingDomain === $domain) {
                $matched = true;
                break;
            }
            if ($pid > 0 && $existingPid === $pid && $existingDomain === '' && $domain !== '') {
                $out[$index] = array_merge($existing, $product);
                $matched = true;
                break;
            }
        }
        if (!$matched) {
            $out[] = $product;
        }
    }
    return array_values($out);
}

function ixir_cart_merge(array $base, array $extra)
{
    if (!$base) {
        return $extra;
    }
    if (!$extra) {
        return $base;
    }
    $cart = $base;
    $cart['domains'] = ixir_cart_merge_domains($base['domains'] ?? [], $extra['domains'] ?? []);
    $cart['products'] = ixir_cart_merge_products($base['products'] ?? [], $extra['products'] ?? []);
    foreach (['renewals', 'domainrenewals', 'serviceRenewals', 'addonRenewals'] as $key) {
        $left = (isset($base[$key]) && is_array($base[$key])) ? $base[$key] : [];
        $right = (isset($extra[$key]) && is_array($extra[$key])) ? $extra[$key] : [];
        if ($left || $right) {
            $cart[$key] = $left + $right;
        }
    }
    if (empty($cart['addons']) && !empty($extra['addons']) && is_array($extra['addons'])) {
        $cart['addons'] = $extra['addons'];
    }
    return $cart;
}

function ixir_cart_session()
{
    $phpCart = (isset($_SESSION['cart']) && is_array($_SESSION['cart'])) ? $_SESSION['cart'] : [];
    $storedCart = [];
    if (class_exists('\WHMCS\Session')) {
        try {
            $stored = \WHMCS\Session::get('cart');
            if (is_array($stored)) {
                $storedCart = $stored;
            }
        } catch (\Throwable $e) {
            $storedCart = [];
        }
    }
    return ixir_cart_merge($storedCart, $phpCart);
}

function ixir_cart_empty_payload()
{
    return [
        'products' => [],
        'domains' => [],
        'addons' => [],
        'renewals' => [],
        'domainrenewals' => [],
        'serviceRenewals' => [],
        'addonRenewals' => [],
    ];
}

function ixir_cart_clear_session()
{
    $GLOBALS['ixir_cart_cleared'] = true;
    $GLOBALS['ixir_cart_saved'] = ixir_cart_empty_payload();
    unset($_SESSION['ixirLastAddedDomain'], $_SESSION['ixirCartProducts'], $_SESSION['ixirHeldProducts'], $_SESSION['ixirHeldDomains']);
    ixir_cart_save(ixir_cart_empty_payload(), true);
}

function ixir_cart_save(array $cart, $final = false)
{
    if (!isset($cart['domains']) || !is_array($cart['domains'])) {
        $cart['domains'] = [];
    }
    $cart['domains'] = array_values($cart['domains']);
    if (!isset($cart['products']) || !is_array($cart['products'])) {
        $cart['products'] = [];
    }
    if (!empty($GLOBALS['ixir_cart_cleared']) && ixir_cart_score($cart) > 0) {
        $cart = ixir_cart_empty_payload();
    }
    $GLOBALS['ixir_cart_saved'] = $cart;
    if (class_exists('\WHMCS\Session')) {
        try {
            \WHMCS\Session::set('cart', $cart);
        } catch (\Throwable $e) {
            // $_SESSION below still keeps the cart for this request.
        }
    }
    $_SESSION['cart'] = $cart;
    if ($final || !empty($GLOBALS['ixir_cart_shutdown'])) {
        return;
    }
    $GLOBALS['ixir_cart_shutdown'] = true;
    register_shutdown_function(static function () {
        if (!empty($GLOBALS['ixir_cart_cleared'])) {
            ixir_cart_save(ixir_cart_empty_payload(), true);
            if (function_exists('session_write_close') && session_status() === PHP_SESSION_ACTIVE) {
                session_write_close();
            }
            return;
        }
        $saved = (isset($GLOBALS['ixir_cart_saved']) && is_array($GLOBALS['ixir_cart_saved']))
            ? $GLOBALS['ixir_cart_saved']
            : [];
        if (session_status() !== PHP_SESSION_ACTIVE) {
            @session_start();
        }
        $current = (isset($_SESSION['cart']) && is_array($_SESSION['cart'])) ? $_SESSION['cart'] : [];
        $stored = [];
        if (class_exists('\WHMCS\Session')) {
            try {
                $value = \WHMCS\Session::get('cart');
                if (is_array($value)) {
                    $stored = $value;
                }
            } catch (\Throwable $e) {
                $stored = [];
            }
        }
        $merged = ixir_cart_merge(ixir_cart_merge($stored, $current), $saved);
        ixir_cart_save($merged, true);
        if (function_exists('session_write_close') && session_status() === PHP_SESSION_ACTIVE) {
            session_write_close();
        }
    });
}

function ixir_cart_add_domain($domain)
{
    $domain = strtolower(trim((string) $domain));
    $domain = preg_replace('#^https?://#', '', $domain);
    $domain = preg_replace('#^www\.#', '', $domain);
    $domain = explode('/', explode('?', $domain)[0])[0];
    $domain = preg_replace('/[^a-z0-9.-]/', '', $domain);

    if ($domain === '' || strpos($domain, '.') === false || in_array($domain, ['register', 'transfer'], true)) {
        return ['ok' => false, 'domain' => $domain];
    }

    $cart = ixir_cart_session();
    if (!isset($cart['domains']) || !is_array($cart['domains'])) {
        $cart['domains'] = [];
    }

    foreach ($cart['domains'] as $existing) {
        if (isset($existing['domain']) && strtolower((string) $existing['domain']) === $domain) {
            $cart = ixir_cart_bind_latest_domain($cart, $domain);
            ixir_cart_save($cart);
            return ['ok' => true, 'already' => true, 'domain' => $domain];
        }
    }

    $sideOrder = (string) ($_POST['sideorder'] ?? '');
    $whoisFlag = (string) ($_POST['whois'] ?? '');
    $skipWhois = $sideOrder === '1' || $whoisFlag === '0';
    if (!$skipWhois && function_exists('ixir_domain_whois_available') && ixir_domain_whois_available($domain) === false) {
        return ['ok' => false, 'domain' => $domain];
    }

    $idnLanguage = trim((string) ($_POST['idnlanguage'] ?? $_POST['idnLanguage'] ?? ''));
    $cart['domains'][] = [
        'type' => 'register',
        'domain' => $domain,
        'regperiod' => 1,
        'isPremium' => '',
        'dnsmanagement' => '',
        'emailforwarding' => '',
        'idprotection' => '',
        'eppcode' => '',
        'fields' => [],
        'idnLanguage' => $idnLanguage,
    ];
    $cart = ixir_cart_bind_latest_domain($cart, $domain);
    ixir_cart_save($cart);

    return ['ok' => true, 'already' => false, 'domain' => $domain];
}

function ixir_cart_last_domain(?array $cart = null)
{
    if ($cart === null) {
        $cart = function_exists('ixir_cart_session') ? ixir_cart_session() : [];
    }
    if (!empty($cart['domains']) && is_array($cart['domains'])) {
        for ($i = count($cart['domains']) - 1; $i >= 0; $i--) {
            $row = $cart['domains'][$i];
            if (!is_array($row)) {
                continue;
            }
            $name = strtolower(trim((string) ($row['domain'] ?? '')));
            if ($name !== '' && strpos($name, '.') !== false) {
                return $name;
            }
        }
    }
    return strtolower(trim((string) ($_SESSION['ixirLastAddedDomain'] ?? '')));
}

function ixir_cart_domain_names(array $cart)
{
    $names = [];
    if (empty($cart['domains']) || !is_array($cart['domains'])) {
        return $names;
    }
    foreach ($cart['domains'] as $row) {
        if (!is_array($row)) {
            continue;
        }
        $name = strtolower(trim((string) ($row['domain'] ?? '')));
        if ($name !== '' && strpos($name, '.') !== false) {
            $names[$name] = true;
        }
    }
    return $names;
}

function ixir_cart_prepare_product(array $product, $domain = '')
{
    $domain = strtolower(trim((string) $domain));
    if ($domain !== '') {
        $product['domain'] = $domain;
        if (empty($product['domainoption'])) {
            $product['domainoption'] = 'register';
        }
    }
    if (!empty($product['billingcycle']) && !empty($product['domain'])) {
        unset($product['noconfig']);
    }
    return $product;
}

function ixir_cart_bind_latest_domain(array $cart, $domain, $productIndex = null)
{
    $domain = strtolower(trim((string) $domain));
    if ($domain === '') {
        return $cart;
    }
    $known = ixir_cart_domain_names($cart);
    if ($known && empty($known[$domain])) {
        $domain = ixir_cart_last_domain($cart);
        if ($domain === '' || empty($known[$domain])) {
            return $cart;
        }
    }
    $_SESSION['ixirLastAddedDomain'] = $domain;
    if (empty($cart['products']) || !is_array($cart['products'])) {
        return $cart;
    }
    $index = null;
    if ($productIndex !== null && $productIndex !== '' && isset($cart['products'][(int) $productIndex]) && is_array($cart['products'][(int) $productIndex])) {
        $index = (int) $productIndex;
    } else {
        foreach ($cart['products'] as $i => $product) {
            if (is_array($product)) {
                $index = $i;
            }
        }
    }
    if ($index === null) {
        return $cart;
    }
    $cart['products'][$index] = ixir_cart_prepare_product($cart['products'][$index], $domain);
    return $cart;
}

function ixir_cart_sync_bound_domains(?array $cart = null)
{
    $cart = is_array($cart) ? $cart : ixir_cart_session();
    if (empty($cart['products']) || !is_array($cart['products'])) {
        return $cart;
    }
    $known = ixir_cart_domain_names($cart);
    $latest = ixir_cart_last_domain($cart);
    $changed = false;
    foreach ($cart['products'] as $index => $product) {
        if (!is_array($product) || empty($product['pid'])) {
            continue;
        }
        $current = strtolower(trim((string) ($product['domain'] ?? '')));
        $next = $current;
        if ($known && ($current === '' || empty($known[$current]))) {
            $next = $latest;
        }
        $updated = $product;
        if ($next !== '' && $next !== $current) {
            $updated = ixir_cart_prepare_product($updated, $next);
        } elseif ($next !== '') {
            $updated = ixir_cart_prepare_product($updated, $next);
        } elseif ($known && $current !== '' && empty($known[$current])) {
            $updated['domain'] = '';
            unset($updated['domainoption']);
        }
        if (!empty($updated['billingcycle']) && !empty($updated['domain'])) {
            unset($updated['noconfig']);
        }
        if ($updated != $product) {
            $cart['products'][$index] = $updated;
            $changed = true;
        }
    }
    if ($changed) {
        ixir_cart_save($cart);
    }
    return $cart;
}

function ixir_cart_drop_domains_by_name(array &$cart, $domainName)
{
    $domainName = strtolower(trim((string) $domainName));
    if ($domainName === '' || empty($cart['domains']) || !is_array($cart['domains'])) {
        return false;
    }
    $changed = false;
    foreach ($cart['domains'] as $key => $row) {
        if (!is_array($row)) {
            continue;
        }
        $name = strtolower(trim((string) ($row['domain'] ?? '')));
        if ($name === $domainName) {
            unset($cart['domains'][$key]);
            $changed = true;
        }
    }
    if ($changed) {
        $cart['domains'] = array_values($cart['domains']);
        $nextDomain = ixir_cart_last_domain($cart);
        if ($nextDomain !== '') {
            $_SESSION['ixirLastAddedDomain'] = $nextDomain;
        } else {
            unset($_SESSION['ixirLastAddedDomain']);
        }
    }
    return $changed;
}

function ixir_cart_remove_item($type, $index, $renewalType = '')
{
    $cart = ixir_cart_session();
    $removedName = '';
    $type = (string) $type;
    $renewalType = (string) $renewalType;

    $pick = function (array $arr, $key) {
        if (array_key_exists($key, $arr)) {
            return $arr[$key];
        }
        if (is_numeric($key) && array_key_exists((int) $key, $arr)) {
            return $arr[(int) $key];
        }
        return null;
    };
    $drop = function (array &$arr, $key) {
        if (array_key_exists($key, $arr)) {
            unset($arr[$key]);
            return true;
        }
        if (is_numeric($key) && array_key_exists((int) $key, $arr)) {
            unset($arr[(int) $key]);
            return true;
        }
        return false;
    };

    if ($type === 'p' && !empty($cart['products']) && is_array($cart['products'])) {
        $item = $pick($cart['products'], $index);
        if (is_array($item)) {
            $removedName = (string) ($item['domain'] ?? '');
        }
        $drop($cart['products'], $index);
        // Hosting silinince bağlı domain kaydı da çıksın
        if ($removedName !== '') {
            ixir_cart_drop_domains_by_name($cart, $removedName);
        }
    } elseif ($type === 'd' && !empty($cart['domains']) && is_array($cart['domains'])) {
        $item = $pick($cart['domains'], $index);
        if (is_array($item)) {
            $removedName = (string) ($item['domain'] ?? '');
        }
        $drop($cart['domains'], $index);
        $nextDomain = ixir_cart_last_domain($cart);
        if ($nextDomain !== '') {
            $_SESSION['ixirLastAddedDomain'] = $nextDomain;
        } else {
            unset($_SESSION['ixirLastAddedDomain']);
        }
    } elseif ($type === 'a' && !empty($cart['addons']) && is_array($cart['addons'])) {
        $drop($cart['addons'], $index);
    } elseif ($type === 'r') {
        $id = is_numeric($index) ? (int) $index : $index;
        if ($renewalType === '' || $renewalType === 'domain') {
            if (!empty($cart['renewals']) && is_array($cart['renewals'])) {
                $drop($cart['renewals'], $id);
            }
            if (!empty($cart['domainrenewals']) && is_array($cart['domainrenewals'])) {
                $drop($cart['domainrenewals'], $id);
            }
        } elseif ($renewalType === 'service' && !empty($cart['serviceRenewals']) && is_array($cart['serviceRenewals'])) {
            $drop($cart['serviceRenewals'], $id);
        } elseif ($renewalType === 'addon' && !empty($cart['addonRenewals']) && is_array($cart['addonRenewals'])) {
            $drop($cart['addonRenewals'], $id);
        }
    }

    ixir_cart_save($cart);
    $items = ixir_cart_items();

    return [
        'ok' => true,
        'count' => count($items),
        'removedName' => $removedName,
    ];
}

function ixir_cart_extras_label(array $addons)
{
    $hasDomain = false;
    $addonCount = 0;
    foreach ($addons as $addon) {
        if (!is_array($addon)) {
            continue;
        }
        if (($addon['type'] ?? '') === 'domain') {
            $hasDomain = true;
            continue;
        }
        $addonCount++;
    }
    if ($hasDomain && $addonCount) {
        return 'Domain & Eklenti';
    }
    if ($hasDomain) {
        return 'Domain';
    }
    if ($addonCount === 1) {
        return '1 eklenti';
    }
    if ($addonCount > 1) {
        return $addonCount . ' eklenti';
    }
    return 'Domain & Eklenti';
}

function ixir_cart_nest_domains(array $cart, array $items)
{
    $known = ixir_cart_domain_names($cart);
    if (!$known) {
        return [$items, []];
    }
    $nested = [];
    $products = [];
    foreach ($items as $index => $item) {
        if (($item['type'] ?? '') === 'product') {
            $products[] = $index;
        }
    }
    foreach ($items as $index => &$item) {
        if (($item['type'] ?? '') !== 'product') {
            continue;
        }
        $domain = strtolower(trim((string) ($item['meta'] ?? '')));
        if ($domain === '' || empty($known[$domain]) || isset($nested[$domain])) {
            continue;
        }
        if (!isset($item['addons']) || !is_array($item['addons'])) {
            $item['addons'] = [];
        }
        $exists = false;
        foreach ($item['addons'] as $addon) {
            if (($addon['type'] ?? '') === 'domain' && strtolower(trim((string) ($addon['meta'] ?? ''))) === $domain) {
                $exists = true;
                break;
            }
        }
        if (!$exists) {
            array_unshift($item['addons'], [
                'type' => 'domain',
                'name' => 'Domain Kaydı',
                'meta' => $domain,
                'qty' => 0,
            ]);
        }
        $item['addonsLabel'] = ixir_cart_extras_label($item['addons']);
        $item['meta'] = '';
        $nested[$domain] = true;
    }
    unset($item);

    foreach ($items as &$item) {
        if (($item['type'] ?? '') !== 'product') {
            continue;
        }
        if (!empty($item['addons']) && empty($item['addonsLabel'])) {
            $item['addonsLabel'] = ixir_cart_extras_label($item['addons']);
        }
        if (!empty($item['addons']) && !empty($item['meta'])) {
            foreach ($item['addons'] as $addon) {
                if (($addon['type'] ?? '') === 'domain') {
                    $item['meta'] = '';
                    break;
                }
            }
        }
    }
    unset($item);

    return [$items, $nested];
}

function ixir_cart_domain_lines(array $cart, array $items = [], array $nestedNames = [])
{
    if (empty($cart['domains']) || !is_array($cart['domains'])) {
        return $items;
    }
    $listed = $nestedNames;
    foreach ($items as $item) {
        if (($item['type'] ?? '') === 'domain') {
            $listed[strtolower((string) ($item['name'] ?? ''))] = true;
        }
    }
    foreach ($cart['domains'] as $index => $domain) {
        if (!is_array($domain)) {
            continue;
        }
        $name = strtolower((string) ($domain['domain'] ?? ''));
        if ($name === '' || isset($listed[$name])) {
            continue;
        }
        $type = isset($domain['type']) ? $domain['type'] : '';
        $meta = 'Domain';
        if ($type === 'transfer') {
            $meta = 'Transfer';
        }
        $items[] = [
            'type' => 'domain',
            'name' => $name,
            'meta' => $meta,
            'qty' => 1,
            'removeType' => 'd',
            'removeIndex' => $index,
        ];
        $listed[$name] = true;
    }
    return $items;
}

function ixir_cart_items()
{
    $items = [];
    $cart = ixir_cart_session();

    try {

        $productIds = [];
        if (!empty($cart['products']) && is_array($cart['products'])) {
            foreach ($cart['products'] as $product) {
                if (!empty($product['pid'])) {
                    $productIds[] = (int) $product['pid'];
                }
            }
        }

        $productNames = [];
        if ($productIds) {
            $rows = Capsule::table('tblproducts')
                ->whereIn('id', array_unique($productIds))
                ->get(['id', 'name']);
            foreach ($rows as $row) {
                $productNames[(int) $row->id] = $row->name;
            }
        }

        $addonIds = [];
        if (!empty($cart['products']) && is_array($cart['products'])) {
            foreach ($cart['products'] as $product) {
                if (empty($product['addons']) || !is_array($product['addons'])) {
                    continue;
                }
                foreach ($product['addons'] as $addon) {
                    $addonId = is_array($addon)
                        ? (int) ($addon['addonid'] ?? $addon['id'] ?? 0)
                        : (int) $addon;
                    if ($addonId) {
                        $addonIds[] = $addonId;
                    }
                }
            }
        }
        if (!empty($cart['addons']) && is_array($cart['addons'])) {
            foreach ($cart['addons'] as $addon) {
                $addonId = is_array($addon)
                    ? (int) ($addon['id'] ?? $addon['addonid'] ?? 0)
                    : (int) $addon;
                if ($addonId) {
                    $addonIds[] = $addonId;
                }
            }
        }

        $addonNames = [];
        if ($addonIds) {
            $rows = Capsule::table('tbladdons')
                ->whereIn('id', array_unique($addonIds))
                ->get(['id', 'name']);
            foreach ($rows as $row) {
                $addonNames[(int) $row->id] = $row->name;
            }
        }

        if (!empty($cart['products']) && is_array($cart['products'])) {
            foreach ($cart['products'] as $index => $product) {
                $pid = isset($product['pid']) ? (int) $product['pid'] : 0;
                $qty = isset($product['qty']) ? (int) $product['qty'] : 1;
                $nestedAddons = [];
                if (!empty($product['addons']) && is_array($product['addons'])) {
                    foreach ($product['addons'] as $addon) {
                        $addonId = is_array($addon)
                            ? (int) ($addon['addonid'] ?? $addon['id'] ?? 0)
                            : (int) $addon;
                        if (!$addonId) {
                            continue;
                        }
                        $nestedAddons[] = [
                            'type' => 'addon',
                            'name' => $addonNames[$addonId] ?? 'Eklenti',
                            'meta' => 'Eklenti',
                            'qty' => 0,
                        ];
                    }
                }
                $row = [
                    'type' => 'product',
                    'name' => ixir_product_public_name($pid, (string) ($productNames[$pid] ?? ''), is_array($product) ? $product : []),
                    'meta' => !empty($product['domain']) ? $product['domain'] : '',
                    'qty' => $qty > 1 ? $qty : 0,
                    'removeType' => 'p',
                    'removeIndex' => $index,
                    'addons' => $nestedAddons,
                ];
                if ($nestedAddons) {
                    $row['addonsLabel'] = ixir_cart_extras_label($nestedAddons);
                }
                $items[] = $row;
            }
        }

        if (!empty($cart['addons']) && is_array($cart['addons'])) {
            foreach ($cart['addons'] as $index => $addon) {
                $addonId = is_array($addon)
                    ? (int) ($addon['id'] ?? $addon['addonid'] ?? 0)
                    : (int) $addon;
                if (!$addonId) {
                    continue;
                }
                $items[] = [
                    'type' => 'addon',
                    'name' => $addonNames[$addonId] ?? 'Eklenti',
                    'meta' => 'Eklenti',
                    'qty' => 0,
                    'removeType' => 'a',
                    'removeIndex' => $index,
                ];
            }
        }

        $renewals = [];
        if (!empty($cart['renewals']) && is_array($cart['renewals'])) {
            $renewals = $cart['renewals'];
        } elseif (!empty($cart['domainrenewals']) && is_array($cart['domainrenewals'])) {
            $renewals = $cart['domainrenewals'];
        }
        if ($renewals) {
            $domainIds = array_map('intval', array_keys($renewals));
            $domainNames = [];
            if ($domainIds) {
                $rows = Capsule::table('tbldomains')
                    ->whereIn('id', $domainIds)
                    ->get(['id', 'domain']);
                foreach ($rows as $row) {
                    $domainNames[(int) $row->id] = $row->domain;
                }
            }
            foreach ($renewals as $domainId => $years) {
                $domainId = (int) $domainId;
                $items[] = [
                    'type' => 'renewal',
                    'name' => $domainNames[$domainId] ?? 'Domain Yenileme',
                    'meta' => 'Yenileme',
                    'qty' => 0,
                    'removeType' => 'r',
                    'removeIndex' => $domainId,
                    'renewalType' => 'domain',
                ];
            }
        }
    } catch (\Throwable $e) {
        if (!$items && !empty($cart['products']) && is_array($cart['products'])) {
            foreach ($cart['products'] as $index => $product) {
                if (!is_array($product)) {
                    continue;
                }
                $qty = isset($product['qty']) ? (int) $product['qty'] : 1;
                $fallbackName = ixir_product_public_name((int) ($product['pid'] ?? 0), '', $product);
                $items[] = [
                    'type' => 'product',
                    'name' => $fallbackName !== 'Ürün' ? $fallbackName : 'Hosting',
                    'meta' => (string) ($product['domain'] ?? ''),
                    'qty' => $qty > 1 ? $qty : 0,
                    'removeType' => 'p',
                    'removeIndex' => $index,
                ];
            }
        }
    }

    list($items, $nestedDomains) = ixir_cart_nest_domains($cart, $items);
    return ixir_cart_domain_lines($cart, $items, $nestedDomains);
}

function ixir_cart_force_persist(array $cart)
{
    $GLOBALS['ixir_cart_saved'] = $cart;
    if (class_exists('\WHMCS\Session')) {
        try {
            \WHMCS\Session::set('cart', $cart);
        } catch (\Throwable $e) {
        }
    }
    $_SESSION['cart'] = $cart;
}

function ixir_cart_prune_removed_domain($domainName)
{
    $domainName = strtolower(trim((string) $domainName));
    if ($domainName === '') {
        return;
    }
    if (session_status() !== PHP_SESSION_ACTIVE) {
        @session_start();
    }
    $cart = (isset($_SESSION['cart']) && is_array($_SESSION['cart'])) ? $_SESSION['cart'] : [];
    if (class_exists('\WHMCS\Session')) {
        try {
            $stored = \WHMCS\Session::get('cart');
            if (is_array($stored)) {
                $cart = ixir_cart_merge($cart, $stored);
            }
        } catch (\Throwable $e) {
        }
    }
    ixir_cart_drop_domains_by_name($cart, $domainName);
    ixir_cart_force_persist($cart);
}

add_hook('ClientAreaInit', -950, function () {
    $script = strtolower(basename((string) ($_SERVER['SCRIPT_NAME'] ?? '')));
    if ($script !== 'cart.php') {
        return;
    }
    $action = strtolower((string) ($_REQUEST['a'] ?? ''));
    if ($action === 'empty') {
        ixir_cart_clear_session();
        return;
    }
    $dropNames = [];
    if ($action === 'remove') {
        $type = (string) ($_REQUEST['r'] ?? '');
        $index = $_REQUEST['i'] ?? '';
        $cart = ixir_cart_session();

        if ($type === 'p' && !empty($cart['products']) && is_array($cart['products'])) {
            $product = null;
            if (array_key_exists($index, $cart['products'])) {
                $product = $cart['products'][$index];
            } elseif (is_numeric($index) && array_key_exists((int) $index, $cart['products'])) {
                $product = $cart['products'][(int) $index];
            }
            $domain = is_array($product) ? strtolower(trim((string) ($product['domain'] ?? ''))) : '';
            if ($domain !== '') {
                $dropNames[] = $domain;
                ixir_cart_drop_domains_by_name($cart, $domain);
            }
        } elseif ($type === 'd' && !empty($cart['domains']) && is_array($cart['domains'])) {
            $domainRow = null;
            if (array_key_exists($index, $cart['domains'])) {
                $domainRow = $cart['domains'][$index];
            } elseif (is_numeric($index) && array_key_exists((int) $index, $cart['domains'])) {
                $domainRow = $cart['domains'][(int) $index];
            }
            $domain = is_array($domainRow) ? strtolower(trim((string) ($domainRow['domain'] ?? ''))) : '';
            if ($domain !== '') {
                $dropNames[] = $domain;
                ixir_cart_drop_domains_by_name($cart, $domain);
            }
        }

        if ($dropNames) {
            $GLOBALS['ixir_cart_drop_domains'] = $dropNames;
            ixir_cart_force_persist($cart);
        }
    }
    if ($action !== 'remove') {
        try {
            $merged = ixir_cart_sync_bound_domains();
            if (!empty($merged['products']) || !empty($merged['domains'])) {
                ixir_cart_save($merged);
            }
        } catch (\Throwable $e) {
        }
    }
    if ($dropNames) {
        register_shutdown_function(static function () use ($dropNames) {
            foreach ($dropNames as $domainName) {
                ixir_cart_prune_removed_domain($domainName);
            }
        });
    }
});

add_hook('ClientAreaInit', -900, function () {
    $action = (string) ($_REQUEST['a'] ?? '');
    $domainSelect = (string) ($_REQUEST['domainselect'] ?? '');
    if ($action !== 'addToCart' && !($action === 'add' && $domainSelect !== '')) {
        return;
    }
    $snapshot = ixir_cart_session();
    register_shutdown_function(static function () use ($snapshot) {
        if (!is_array($snapshot)) {
            return;
        }
        if (session_status() !== PHP_SESSION_ACTIVE) {
            @session_start();
        }
        $current = (isset($_SESSION['cart']) && is_array($_SESSION['cart'])) ? $_SESSION['cart'] : [];
        $stored = [];
        if (class_exists('\WHMCS\Session')) {
            try {
                $value = \WHMCS\Session::get('cart');
                if (is_array($value)) {
                    $stored = $value;
                }
            } catch (\Throwable $e) {
                $stored = [];
            }
        }
        $merged = ixir_cart_merge(ixir_cart_merge($stored, $current), $snapshot);
        ixir_cart_save($merged, true);
    });
});

add_hook('ClientAreaPage', 1, function ($vars) {
    if (!empty($GLOBALS['ixir_cart_drop_domains']) && is_array($GLOBALS['ixir_cart_drop_domains'])) {
        foreach ($GLOBALS['ixir_cart_drop_domains'] as $domainName) {
            ixir_cart_prune_removed_domain($domainName);
        }
    }

    $script = strtolower(basename((string) ($_SERVER['SCRIPT_NAME'] ?? '')));
    $action = strtolower((string) ($_REQUEST['a'] ?? ''));
    if (
        $script === 'cart.php'
        && !in_array($action, ['add', 'addtocart', 'confproduct', 'confdomains'], true)
        && isset($_SESSION['cart'])
        && is_array($_SESSION['cart'])
    ) {
        ixir_cart_force_persist($_SESSION['cart']);
    }

    $items = ixir_cart_items();

    $result = [
        'ixirCartItems' => $items,
        'ixirCartCount' => count($items),
        'ixirFirstName' => '',
        'ixirLastName' => '',
    ];

    if (!isset($vars['optionalFields']) || !is_array($vars['optionalFields'])) {
        $result['optionalFields'] = [];
    }
    if (!array_key_exists('clientAlerts', $vars) || $vars['clientAlerts'] === null) {
        $result['clientAlerts'] = [];
    }
    if (!array_key_exists('locales', $vars) || $vars['locales'] === null) {
        $result['locales'] = [];
    }

    try {
        $firstName = '';
        $lastName = '';
        $user = $vars['loggedinuser'] ?? null;
        if (is_object($user)) {
            $firstName = (string) ($user->firstName ?? $user->first_name ?? '');
            $lastName = (string) ($user->lastName ?? $user->last_name ?? '');
        } elseif (is_array($user)) {
            $firstName = (string) ($user['firstName'] ?? $user['first_name'] ?? '');
            $lastName = (string) ($user['lastName'] ?? $user['last_name'] ?? '');
        }
        if ($firstName === '' && !empty($vars['clientsdetails']) && is_array($vars['clientsdetails'])) {
            $firstName = (string) ($vars['clientsdetails']['firstname'] ?? '');
            $lastName = (string) ($vars['clientsdetails']['lastname'] ?? '');
        }
        $result['ixirFirstName'] = $firstName;
        $result['ixirLastName'] = $lastName;
    } catch (\Throwable $e) {
        // Keep empty names rather than breaking the page after registration.
    }

    return $result;
});
