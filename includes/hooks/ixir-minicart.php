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

function ixir_cart_valid_products($products)
{
    if (!is_array($products)) {
        return [];
    }
    $valid = array_filter($products, static function ($row) {
        return is_array($row) && (int) ($row['pid'] ?? 0) > 0;
    });
    return count($valid) === count($products) ? $products : array_values($valid);
}

function ixir_cart_merge_products($left, $right)
{
    $left = ixir_cart_valid_products($left);
    $right = ixir_cart_valid_products($right);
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
            if ($pid > 0 && $existingPid === $pid && $existingDomain === $domain && ($existingCycle === $cycle || $domain !== '')) {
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
    $cart = ixir_cart_merge($storedCart, $phpCart);
    if (isset($cart['products'])) {
        $cart['products'] = ixir_cart_valid_products($cart['products']);
    }
    return $cart;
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
    unset(
        $_SESSION['ixirLastAddedDomain'],
        $_SESSION['ixirEditDomain'],
        $_SESSION['ixirCartProducts'],
        $_SESSION['ixirHeldProducts'],
        $_SESSION['ixirHeldDomains']
    );
    ixir_cart_save(ixir_cart_empty_payload(), true);
}

function ixir_cart_prune_orphan_domains(array $cart)
{
    return $cart;
}

function ixir_cart_save(array $cart, $final = false)
{
    if (!isset($cart['domains']) || !is_array($cart['domains'])) {
        $cart['domains'] = [];
    }
    $cart['domains'] = array_values($cart['domains']);
    $cart['products'] = ixir_cart_valid_products($cart['products'] ?? []);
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

function ixir_cart_begin_domain_edit($index)
{
    $index = (int) $index;
    $cart = function_exists('ixir_cart_session') ? ixir_cart_session() : [];
    if ($index < 0 || empty($cart['products'][$index]) || !is_array($cart['products'][$index])) {
        return ['ok' => false, 'domain' => '', 'index' => $index, 'pid' => 0, 'billingcycle' => ''];
    }
    $product = $cart['products'][$index];
    $pid = (int) ($product['pid'] ?? 0);
    $billingcycle = strtolower(trim((string) ($product['billingcycle'] ?? 'triennially')));
    if ($billingcycle === '') {
        $billingcycle = 'triennially';
    }
    $domain = strtolower(trim((string) ($product['domain'] ?? '')));
    if ($domain === '' && !empty($_SESSION['ixirEditDomain']['domain'])) {
        $domain = strtolower(trim((string) $_SESSION['ixirEditDomain']['domain']));
    }
    if ($domain === '' && function_exists('ixir_cart_last_domain')) {
        $domain = (string) ixir_cart_last_domain($cart);
    }

    if ($domain !== '') {
        if (!isset($cart['domains']) || !is_array($cart['domains'])) {
            $cart['domains'] = [];
        }
        $known = function_exists('ixir_cart_domain_names') ? ixir_cart_domain_names($cart) : [];
        if (empty($known[$domain])) {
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
                'idnLanguage' => '',
            ];
        }
        $_SESSION['ixirLastAddedDomain'] = $domain;
    }

    $held = $product;
    unset($held['domain'], $held['domainoption'], $held['noconfig']);
    $_SESSION['ixirEditDomain'] = [
        'i' => $index,
        'domain' => $domain,
        'previousDomain' => $domain,
        'pid' => $pid,
        'billingcycle' => $billingcycle,
        'heldProduct' => $held,
    ];
    unset($cart['products'][$index]);
    $cart['products'] = array_values($cart['products']);
    if (function_exists('ixir_cart_save')) {
        ixir_cart_save($cart);
    }

    return [
        'ok' => true,
        'domain' => $domain,
        'index' => $index,
        'pid' => $pid,
        'billingcycle' => $billingcycle,
    ];
}

function ixir_cart_drop_replaced_edit_domain(array $cart, $newDomain = '')
{
    $edit = (isset($_SESSION['ixirEditDomain']) && is_array($_SESSION['ixirEditDomain']))
        ? $_SESSION['ixirEditDomain']
        : [];
    $old = strtolower(trim((string) ($edit['previousDomain'] ?? $edit['domain'] ?? '')));
    $new = strtolower(trim((string) $newDomain));
    if ($old === '' || $old === $new) {
        return $cart;
    }
    $stillUsed = false;
    if (!empty($cart['products']) && is_array($cart['products'])) {
        foreach ($cart['products'] as $product) {
            if (!is_array($product)) {
                continue;
            }
            if (strtolower(trim((string) ($product['domain'] ?? ''))) === $old) {
                $stillUsed = true;
                break;
            }
        }
    }
    if (!$stillUsed) {
        ixir_cart_drop_domains_by_name($cart, $old);
    }
    return $cart;
}

function ixir_cart_restore_held_edit_product(?array $cart = null)
{
    $edit = (isset($_SESSION['ixirEditDomain']) && is_array($_SESSION['ixirEditDomain']))
        ? $_SESSION['ixirEditDomain']
        : [];
    $held = (isset($edit['heldProduct']) && is_array($edit['heldProduct'])) ? $edit['heldProduct'] : null;
    if (!$held || empty($held['pid'])) {
        return is_array($cart) ? $cart : (function_exists('ixir_cart_session') ? ixir_cart_session() : []);
    }
    $cart = is_array($cart) ? $cart : (function_exists('ixir_cart_session') ? ixir_cart_session() : []);
    if (!isset($cart['products']) || !is_array($cart['products'])) {
        $cart['products'] = [];
    }
    $pid = (int) $held['pid'];
    $target = null;
    foreach ($cart['products'] as $index => $product) {
        if (!is_array($product) || (int) ($product['pid'] ?? 0) !== $pid) {
            continue;
        }
        $target = (int) $index;
    }
    if ($target === null) {
        return $cart;
    }
    $current = $cart['products'][$target];
    $merged = array_merge($held, $current);
    foreach (['addons', 'configoptions', 'customfields', 'server'] as $key) {
        if (empty($current[$key]) && !empty($held[$key])) {
            $merged[$key] = $held[$key];
        }
    }
    foreach (['ixirmeta', 'ixirprice', 'ixirname', 'ixirproduct', 'billingcycle'] as $key) {
        if ((empty($current[$key]) || $current[$key] === '') && !empty($held[$key])) {
            $merged[$key] = $held[$key];
        }
    }
    if (!empty($merged['billingcycle']) && !empty($merged['domain'])) {
        unset($merged['noconfig']);
    }
    $cart['products'][$target] = $merged;
    $_SESSION['ixirEditDomain']['i'] = $target;
    unset($_SESSION['ixirEditDomain']['heldProduct']);
    $newDomain = strtolower(trim((string) ($merged['domain'] ?? '')));
    if ($newDomain !== '') {
        $cart = ixir_cart_drop_replaced_edit_domain($cart, $newDomain);
    }
    if (function_exists('ixir_cart_save')) {
        ixir_cart_save($cart);
    }
    return $cart;
}

function ixir_cart_abandon_domain_edit(?array $cart = null)
{
    $edit = (isset($_SESSION['ixirEditDomain']) && is_array($_SESSION['ixirEditDomain']))
        ? $_SESSION['ixirEditDomain']
        : [];
    $held = (isset($edit['heldProduct']) && is_array($edit['heldProduct'])) ? $edit['heldProduct'] : null;
    $cart = is_array($cart) ? $cart : (function_exists('ixir_cart_session') ? ixir_cart_session() : []);
    if ($held && !empty($held['pid'])) {
        if (!isset($cart['products']) || !is_array($cart['products'])) {
            $cart['products'] = [];
        }
        $domain = strtolower(trim((string) ($edit['domain'] ?? '')));
        if ($domain !== '') {
            $held['domain'] = $domain;
            if (empty($held['domainoption'])) {
                $held['domainoption'] = 'register';
            }
        }
        unset($held['noconfig']);
        $cart['products'][] = $held;
        if (function_exists('ixir_cart_save')) {
            ixir_cart_save($cart);
        }
    }
    unset($_SESSION['ixirEditDomain']);
    return $cart;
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
    $current = strtolower(trim((string) ($cart['products'][$index]['domain'] ?? '')));
    if ($current !== '' && !empty($known[$current]) && $current !== $domain) {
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
    $editIndex = null;
    if (isset($_SESSION['ixirEditDomain']) && is_array($_SESSION['ixirEditDomain']) && array_key_exists('i', $_SESSION['ixirEditDomain'])) {
        $editIndex = (int) $_SESSION['ixirEditDomain']['i'];
    }
    $known = ixir_cart_domain_names($cart);
    $latest = ixir_cart_last_domain($cart);
    $changed = false;
    foreach ($cart['products'] as $index => $product) {
        if (!is_array($product) || empty($product['pid'])) {
            continue;
        }
        if ($editIndex !== null && (int) $index === $editIndex) {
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
    $nested = [];
    $products = (isset($cart['products']) && is_array($cart['products'])) ? $cart['products'] : [];

    foreach ($items as $index => &$item) {
        if (($item['type'] ?? '') !== 'product') {
            continue;
        }
        if (!empty($item['addons']) && is_array($item['addons'])) {
            $item['addons'] = array_values(array_filter($item['addons'], static function ($addon) {
                return !is_array($addon) || (($addon['type'] ?? '') !== 'domain' && ($addon['name'] ?? '') !== 'Domain Kaydı');
            }));
        } else {
            $item['addons'] = [];
        }

        $bound = '';
        $removeIndex = $item['removeIndex'] ?? null;
        if ($removeIndex !== null && isset($products[$removeIndex]) && is_array($products[$removeIndex])) {
            $bound = strtolower(trim((string) ($products[$removeIndex]['domain'] ?? '')));
        }
        if ($bound === '') {
            $bound = strtolower(trim((string) ($item['meta'] ?? '')));
        }
        if (($bound === '' || empty($known[$bound]) || isset($nested[$bound])) && $known) {
            foreach ($known as $candidate => $_) {
                $candidate = strtolower(trim((string) $candidate));
                if ($candidate === '' || isset($nested[$candidate])) {
                    continue;
                }
                $claimed = false;
                foreach ($products as $pi => $pp) {
                    if (!is_array($pp)) {
                        continue;
                    }
                    if ($removeIndex !== null && (int) $pi === (int) $removeIndex) {
                        continue;
                    }
                    $other = strtolower(trim((string) ($pp['domain'] ?? '')));
                    if ($other === $candidate) {
                        $claimed = true;
                        break;
                    }
                }
                if ($claimed) {
                    continue;
                }
                $bound = $candidate;
                break;
            }
        }
        if ($bound === '' || empty($known[$bound]) || isset($nested[$bound])) {
            if ($item['addons']) {
                $item['addonsLabel'] = ixir_cart_extras_label($item['addons']);
            } else {
                unset($item['addonsLabel']);
            }
            if ($bound !== '' && !empty($known[$bound])) {
                $item['meta'] = '';
            }
            continue;
        }

        array_unshift($item['addons'], [
            'type' => 'domain',
            'name' => 'Domain Kaydı',
            'meta' => $bound,
            'qty' => 0,
        ]);
        $item['addonsLabel'] = ixir_cart_extras_label($item['addons']);
        $item['meta'] = '';
        $nested[$bound] = true;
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
                $configurePath = function_exists('ixir_plan_path_for_index')
                    ? (string) ixir_plan_path_for_index($index)
                    : '';
                if ($configurePath === '' && function_exists('ixir_plan_public_path')) {
                    $configurePath = (string) ixir_plan_public_path($pid, '');
                }
                if ($configurePath !== '') {
                    $row['configureUrl'] = '/ixir-cart-edit-domain.php?i=' . (int) $index;
                }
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

function ixir_cart_continue_product_with_domain()
{
    $pid = (int) ($_REQUEST['pid'] ?? 0);
    $domain = strtolower(trim((string) (
        $_REQUEST['incartdomain']
        ?? $_REQUEST['domain']
        ?? ''
    )));
    if ($domain === '' && !empty($_REQUEST['domains']) && is_array($_REQUEST['domains'])) {
        foreach ($_REQUEST['domains'] as $row) {
            $row = strtolower(trim((string) $row));
            if ($row !== '' && strpos($row, '.') !== false) {
                $domain = $row;
                break;
            }
        }
    }
    if ($domain === '' && !empty($_REQUEST['sld']) && !empty($_REQUEST['tld'])) {
        $sld = strtolower(trim((string) $_REQUEST['sld']));
        $tld = strtolower(trim((string) $_REQUEST['tld']));
        if ($tld !== '' && $tld[0] !== '.') {
            $tld = '.' . $tld;
        }
        $domain = $sld . $tld;
    }
    $domain = preg_replace('/[^a-z0-9.-]/', '', (string) $domain);
    if ($pid < 1 || $domain === '' || strpos($domain, '.') === false) {
        return false;
    }

    $cycle = strtolower(trim((string) ($_REQUEST['billingcycle'] ?? '')));
    if ($cycle === '' && !empty($_SESSION['cart']['passedvariables']['billingcycle'])) {
        $cycle = strtolower(trim((string) $_SESSION['cart']['passedvariables']['billingcycle']));
    }
    if ($cycle === '' && !empty($_SESSION['ixirEditDomain']['billingcycle'])) {
        $cycle = strtolower(trim((string) $_SESSION['ixirEditDomain']['billingcycle']));
    }
    if ($cycle === '') {
        $cycle = 'triennially';
    }

    $cart = ixir_cart_session();
    if (!isset($cart['domains']) || !is_array($cart['domains'])) {
        $cart['domains'] = [];
    }
    if (!isset($cart['products']) || !is_array($cart['products'])) {
        $cart['products'] = [];
    }

    $known = ixir_cart_domain_names($cart);
    if (empty($known[$domain])) {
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
            'idnLanguage' => '',
        ];
    }

    $held = (isset($_SESSION['ixirEditDomain']['heldProduct']) && is_array($_SESSION['ixirEditDomain']['heldProduct']))
        ? $_SESSION['ixirEditDomain']['heldProduct']
        : null;
    $previous = strtolower(trim((string) (
        $_SESSION['ixirEditDomain']['previousDomain']
        ?? $_SESSION['ixirEditDomain']['domain']
        ?? ''
    )));

    $product = is_array($held) ? $held : [];
    $product['pid'] = $pid;
    $product['domain'] = $domain;
    $product['domainoption'] = 'register';
    $product['billingcycle'] = $cycle;
    $product['noconfig'] = true;
    if (!isset($product['configoptions']) || !is_array($product['configoptions'])) {
        $product['configoptions'] = [];
    }
    if (!isset($product['customfields']) || !is_array($product['customfields'])) {
        $product['customfields'] = [];
    }
    if (!isset($product['addons']) || !is_array($product['addons'])) {
        $product['addons'] = [];
    }
    if (!isset($product['server'])) {
        $product['server'] = '';
    }
    if (!isset($product['qty'])) {
        $product['qty'] = 1;
    }

    $cart['products'][] = $product;
    $cart['products'] = array_values($cart['products']);
    $index = count($cart['products']) - 1;

    if ($previous !== '' && $previous !== $domain) {
        if (!isset($_SESSION['ixirEditDomain']) || !is_array($_SESSION['ixirEditDomain'])) {
            $_SESSION['ixirEditDomain'] = [];
        }
        $_SESSION['ixirEditDomain']['previousDomain'] = $previous;
        $cart = ixir_cart_drop_replaced_edit_domain($cart, $domain);
    }
    unset($_SESSION['ixirEditDomain']);
    $_SESSION['ixirLastAddedDomain'] = $domain;
    $_SESSION['ixirForceConf'] = $index;
    unset($cart['passedvariables']);

    ixir_cart_save($cart);

    $plan = function_exists('ixir_plan_path_for_index') ? (string) ixir_plan_path_for_index($index) : '';
    if ($plan !== '' && function_exists('ixir_plan_conf_cookie')) {
        ixir_plan_conf_cookie($plan . ':' . $index);
        $target = function_exists('ixir_build_url')
            ? ixir_build_url('/sepet/' . $plan)
            : ('/sepet/' . $plan);
    } else {
        $target = function_exists('ixir_build_url')
            ? ixir_build_url('/cart.php?a=confproduct&i=' . $index)
            : ('/cart.php?a=confproduct&i=' . $index);
    }
    header('Location: ' . $target, true, 302);
    exit;
}

add_hook('ClientAreaInit', -960, function () {
    $script = strtolower(basename((string) ($_SERVER['SCRIPT_NAME'] ?? '')));
    if ($script !== 'cart.php') {
        return;
    }
    $action = (string) ($_REQUEST['a'] ?? '');
    $continue = (string) ($_REQUEST['ixir_continue'] ?? '');
    $domainSelect = (string) ($_REQUEST['domainselect'] ?? '');
    $method = strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET'));
    if ($method !== 'POST' || $action !== 'add') {
        return;
    }
    if ($continue !== '1' && $domainSelect === '') {
        return;
    }
    if ((int) ($_REQUEST['pid'] ?? 0) < 1) {
        return;
    }
    $hasDomain = trim((string) ($_REQUEST['incartdomain'] ?? $_REQUEST['domain'] ?? '')) !== ''
        || (!empty($_REQUEST['domains']) && is_array($_REQUEST['domains']))
        || (trim((string) ($_REQUEST['sld'] ?? '')) !== '' && trim((string) ($_REQUEST['tld'] ?? '')) !== '');
    if (!$hasDomain) {
        return;
    }
    ixir_cart_continue_product_with_domain();
});

add_hook('ClientAreaInit', -950, function () {
    $script = strtolower(basename((string) ($_SERVER['SCRIPT_NAME'] ?? '')));
    if ($script !== 'cart.php') {
        return;
    }
    $action = strtolower((string) ($_REQUEST['a'] ?? ''));
    $isContinue = !empty($_REQUEST['ixir_continue']) || !empty($_REQUEST['domainselect']);
    if ($action === 'add' && (int) ($_REQUEST['pid'] ?? 0) > 0 && !$isContinue && function_exists('ixir_plan_conf_cookie')) {
        ixir_plan_conf_cookie('', true);
    }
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
    if ($action !== 'remove' && empty($_SESSION['ixirEditDomain'])) {
        try {
            $merged = ixir_cart_sync_bound_domains();
            $merged = ixir_cart_prune_orphan_domains($merged);
            ixir_cart_save($merged);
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
    if ($action !== 'addToCart') {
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
