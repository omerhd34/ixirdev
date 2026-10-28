<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_product_catalog()
{
    return [
        363 => ['name' => 'Starter', 'product' => 'Developer Hosting', 'aliases' => ['BudgetDev', 'Budget Dev']],
        364 => ['name' => 'Essential', 'product' => 'Developer Hosting', 'aliases' => ['EconomyDev', 'Economy Dev']],
        365 => ['name' => 'Advanced', 'product' => 'Developer Hosting', 'aliases' => ['ProDev', 'Professional Dev']],
        366 => ['name' => 'Premium', 'product' => 'Developer Hosting', 'aliases' => ['ExtremeDev', 'Extreme Dev']],
        1 => ['name' => 'Starter', 'product' => 'Linux Hosting', 'aliases' => ['BudgetLin']],
        2 => ['name' => 'Essential', 'product' => 'Linux Hosting', 'aliases' => ['EconomyLin']],
        3 => ['name' => 'Advanced', 'product' => 'Linux Hosting', 'aliases' => ['ProLin']],
        4 => ['name' => 'Premium', 'product' => 'Linux Hosting', 'aliases' => ['ExtremeLin']],
        211 => ['name' => 'Starter', 'product' => 'Linux Hosting', 'aliases' => ['BudgetLin']],
        212 => ['name' => 'Essential', 'product' => 'Linux Hosting', 'aliases' => ['EconomyLin']],
        213 => ['name' => 'Advanced', 'product' => 'Linux Hosting', 'aliases' => ['ProLin']],
        324 => ['name' => 'Premium', 'product' => 'Linux Hosting', 'aliases' => ['ExtremeLin']],
        208 => ['name' => 'Starter', 'product' => 'Windows Hosting', 'aliases' => ['BudgetWin']],
        209 => ['name' => 'Essential', 'product' => 'Windows Hosting', 'aliases' => ['EconomyWin']],
        210 => ['name' => 'Advanced', 'product' => 'Windows Hosting', 'aliases' => ['ProWin']],
        325 => ['name' => 'Premium', 'product' => 'Windows Hosting', 'aliases' => ['ExtremeWin']],
        287 => ['name' => 'Starter', 'product' => 'WordPress Hosting', 'aliases' => ['BudgetWP']],
        288 => ['name' => 'Growth', 'product' => 'WordPress Hosting', 'aliases' => ['EcoWP']],
        289 => ['name' => 'Advanced', 'product' => 'WordPress Hosting', 'aliases' => ['ProWP']],
        428 => ['name' => 'Starter', 'product' => 'Linux Reseller Hosting', 'aliases' => ['CoreLin']],
        217 => ['name' => 'Essential', 'product' => 'Linux Reseller Hosting', 'aliases' => ['StarterLin']],
        218 => ['name' => 'Advanced', 'product' => 'Linux Reseller Hosting', 'aliases' => ['PremiumResellerLin']],
        219 => ['name' => 'Premium', 'product' => 'Linux Reseller Hosting', 'aliases' => ['ExpertResellerLin']],
        427 => ['name' => 'Starter', 'product' => 'Windows Reseller Hosting', 'aliases' => ['CoreWin']],
        214 => ['name' => 'Essential', 'product' => 'Windows Reseller Hosting', 'aliases' => ['StarterWin']],
        215 => ['name' => 'Advanced', 'product' => 'Windows Reseller Hosting', 'aliases' => ['PremiumResellerWin']],
        216 => ['name' => 'Premium', 'product' => 'Windows Reseller Hosting', 'aliases' => ['ExpertResellerWin']],
        373 => ['name' => 'Starter', 'product' => 'Kurumsal Mail Hosting', 'aliases' => ['BudgetMail']],
        410 => ['name' => 'Essential', 'product' => 'Kurumsal Mail Hosting', 'aliases' => ['EssentialMail']],
        374 => ['name' => 'Advanced', 'product' => 'Kurumsal Mail Hosting', 'aliases' => ['EconomyMail']],
        375 => ['name' => 'Premium', 'product' => 'Kurumsal Mail Hosting', 'aliases' => ['ProfessionalMail']],
        284 => ['name' => 'Starter', 'product' => 'Kurumsal Mail Server', 'aliases' => ['BudgetMailServer']],
        285 => ['name' => 'Essential', 'product' => 'Kurumsal Mail Server', 'aliases' => ['EconomyMailServer']],
        286 => ['name' => 'Advanced', 'product' => 'Kurumsal Mail Server', 'aliases' => ['ProfessionalMailServer']],
        420 => ['name' => 'Premium', 'product' => 'Kurumsal Mail Server', 'aliases' => ['ExpertMailServer']],
        244 => ['name' => 'Starter', 'product' => 'Cloud Server', 'aliases' => ['BudgetCloud']],
        250 => ['name' => 'Essential', 'product' => 'Cloud Server', 'aliases' => ['EconomyCloud']],
        254 => ['name' => 'Advanced', 'product' => 'Cloud Server', 'aliases' => ['PremiumCloud']],
        255 => ['name' => 'Premium', 'product' => 'Cloud Server', 'aliases' => ['ExpertCloud']],
        268 => ['name' => 'Starter', 'product' => 'Pro Cloud Server', 'aliases' => ['BudgetCloudPRO']],
        269 => ['name' => 'Essential', 'product' => 'Pro Cloud Server', 'aliases' => ['EconomyCloudPRO']],
        270 => ['name' => 'Advanced', 'product' => 'Pro Cloud Server', 'aliases' => ['PremiumCloudPRO']],
        271 => ['name' => 'Premium', 'product' => 'Pro Cloud Server', 'aliases' => ['ExpertCloudPRO']],
        232 => ['name' => 'Starter', 'product' => 'Cloud Drive', 'aliases' => ['Cloud Drive Sprinkle']],
        233 => ['name' => 'Growth', 'product' => 'Cloud Drive', 'aliases' => ['Cloud Drive Thunderstrom']],
        234 => ['name' => 'Advanced', 'product' => 'Cloud Drive', 'aliases' => ['Cloud Drive Typhoon']],
        278 => ['name' => 'Starter', 'product' => 'AntiSpam', 'aliases' => ['BudgetAntispam']],
        409 => ['name' => 'Essential', 'product' => 'AntiSpam', 'aliases' => ['EssentialAntispam']],
        279 => ['name' => 'Advanced', 'product' => 'AntiSpam', 'aliases' => ['EconomyAntispam']],
        280 => ['name' => 'Premium', 'product' => 'AntiSpam', 'aliases' => ['ProfessionalAntispam']],
        281 => ['name' => 'Starter', 'product' => 'Outbound Mail Gateway', 'aliases' => ['BudgetOutbound']],
        282 => ['name' => 'Growth', 'product' => 'Outbound Mail Gateway', 'aliases' => ['EconomyOutbound']],
        283 => ['name' => 'Advanced', 'product' => 'Outbound Mail Gateway', 'aliases' => ['ProfessionalOutbound']],
        291 => ['name' => 'Starter', 'product' => 'Site Pratik', 'aliases' => ['SitePratikStarter']],
        292 => ['name' => 'Growth', 'product' => 'Site Pratik', 'aliases' => ['SitePratikGrowth']],
        293 => ['name' => 'Advanced', 'product' => 'Site Pratik', 'aliases' => ['SitePratikAdvanced']],
        326 => ['name' => 'Starter', 'product' => 'Server Servisleri', 'aliases' => ['BudgetManagement']],
        327 => ['name' => 'Growth', 'product' => 'Server Servisleri', 'aliases' => ['EconomyManagement']],
        328 => ['name' => 'Advanced', 'product' => 'Server Servisleri', 'aliases' => ['AdvancedManagement']],
    ];
}

function ixir_product_catalog_key($value)
{
    $value = strtolower(trim((string) $value));
    return preg_replace('/[^a-z0-9]+/', '', $value);
}

function ixir_product_catalog_alias_map()
{
    static $map = null;
    if ($map !== null) {
        return $map;
    }
    $map = [];
    foreach (ixir_product_catalog() as $row) {
        foreach ($row['aliases'] as $alias) {
            $key = ixir_product_catalog_key($alias);
            if ($key !== '') {
                $map[$key] = $row;
            }
        }
    }
    return $map;
}

function ixir_product_catalog_label(array $row)
{
    $product = trim((string) ($row['product'] ?? ''));
    $plan = trim((string) ($row['name'] ?? ''));
    if ($product !== '' && $plan !== '') {
        return $product . ' - ' . $plan;
    }
    return $plan !== '' ? $plan : $product;
}

function ixir_product_public_name($pid, $dbName = '', array $stored = [])
{
    $product = trim((string) ($stored['ixirproduct'] ?? ''));
    $plan = trim((string) ($stored['ixirname'] ?? ''));
    if ($product !== '' && $plan !== '' && $plan !== 'Ürün') {
        return $product . ' - ' . $plan;
    }

    $catalog = ixir_product_catalog();
    $pid = (int) $pid;
    if ($pid > 0 && isset($catalog[$pid])) {
        return ixir_product_catalog_label($catalog[$pid]);
    }

    $key = ixir_product_catalog_key($dbName);
    if ($key !== '' && isset(ixir_product_catalog_alias_map()[$key])) {
        return ixir_product_catalog_label(ixir_product_catalog_alias_map()[$key]);
    }

    $dbName = trim((string) $dbName);
    return $dbName !== '' ? $dbName : 'Ürün';
}

function ixir_cart_catalog_row($name, $pid = 0, array $row = [])
{
    $pid = (int) $pid;
    if ($pid <= 0) {
        $info = is_array($row['productinfo'] ?? null) ? $row['productinfo'] : [];
        $pid = (int) ($row['pid'] ?? $info['pid'] ?? 0);
    }
    if ($pid > 0) {
        $catalog = ixir_product_catalog();
        if (!empty($catalog[$pid]) && is_array($catalog[$pid])) {
            return $catalog[$pid];
        }
    }
    $name = trim((string) $name);
    if ($name !== '') {
        $key = ixir_product_catalog_key($name);
        $map = ixir_product_catalog_alias_map();
        if ($key !== '' && !empty($map[$key]) && is_array($map[$key])) {
            return $map[$key];
        }
    }
    return null;
}

function ixir_cart_plan_label($name, $pid = 0, array $row = [])
{
    $catalogRow = ixir_cart_catalog_row($name, $pid, $row);
    if (!empty($catalogRow['name'])) {
        return (string) $catalogRow['name'];
    }
    $storedPlan = trim((string) ($row['ixirname'] ?? ''));
    if ($storedPlan !== '' && $storedPlan !== 'Ürün') {
        return $storedPlan;
    }
    return trim((string) $name);
}

function ixir_cart_product_label($name, $pid = 0, array $row = [])
{
    $catalogRow = ixir_cart_catalog_row($name, $pid, $row);
    if (!empty($catalogRow['product'])) {
        return (string) $catalogRow['product'];
    }
    $storedProduct = trim((string) ($row['ixirproduct'] ?? ''));
    if ($storedProduct !== '') {
        return $storedProduct;
    }
    $info = is_array($row['productinfo'] ?? null) ? $row['productinfo'] : [];
    $group = trim((string) ($info['groupname'] ?? ''));
    if ($group !== '') {
        return $group;
    }
    return 'Hosting';
}

function ixir_cart_plain_amount($text)
{
    if (is_object($text) && method_exists($text, '__toString')) {
        $text = (string) $text;
    }
    $text = html_entity_decode(strip_tags((string) $text), ENT_QUOTES | ENT_HTML5, 'UTF-8');
    $text = preg_replace('/\s+/u', ' ', $text);
    $text = preg_replace('/^\s*(?:₺|TL|TRY|USD|EUR|GBP|\$|€|£)\s*/iu', '', (string) $text);
    $text = preg_replace('/\s*(?:₺|TL|TRY|USD|EUR|GBP|\$|€|£)\s*$/iu', '', (string) $text);
    return trim((string) $text);
}

function ixir_cart_normalize_cycle($text)
{
    $text = trim(preg_replace('/\s+/u', ' ', (string) $text));
    if ($text === '') {
        return '';
    }
    if (preg_match('/^(\d+)\s*[Yy][ıiİI]l(?:l[ıiİI]k)?$/u', $text, $match)) {
        return $match[1] . ' Yıllık';
    }
    if (preg_match('/^[Yy][ıiİI]ll[ıiİI]k$/u', $text)) {
        return '1 Yıllık';
    }
    return $text;
}

function ixir_viewcart_ssr_vars(array $vars)
{
    $products = (isset($vars['products']) && is_array($vars['products'])) ? $vars['products'] : [];
    $domains = (isset($vars['domains']) && is_array($vars['domains'])) ? $vars['domains'] : [];
    $addons = (isset($vars['addons']) && is_array($vars['addons'])) ? $vars['addons'] : [];
    $renewalsByType = (isset($vars['renewalsByType']) && is_array($vars['renewalsByType'])) ? $vars['renewalsByType'] : [];
    $upgrades = (isset($vars['upgrades']) && is_array($vars['upgrades'])) ? $vars['upgrades'] : [];

    foreach ($products as $num => $row) {
        if (!is_array($row)) {
            continue;
        }
        $info = is_array($row['productinfo'] ?? null) ? $row['productinfo'] : [];
        $pid = (int) ($row['pid'] ?? $info['pid'] ?? 0);
        $dbName = (string) ($info['name'] ?? '');
        $products[$num]['ixirPlanLabel'] = ixir_cart_plan_label($dbName, $pid, $row);
        $products[$num]['ixirProductLabel'] = ixir_cart_product_label($dbName, $pid, $row);
        $price = $row['pricing']['totalTodayExcludingTaxSetup'] ?? '';
        $products[$num]['ixirPlainPrice'] = ixir_cart_plain_amount($price);
        $products[$num]['ixirCycleLabel'] = ixir_cart_normalize_cycle((string) ($row['billingcyclefriendly'] ?? ''));
        if (!empty($row['addons']) && is_array($row['addons'])) {
            foreach ($row['addons'] as $addonNum => $addon) {
                if (!is_array($addon)) {
                    continue;
                }
                $products[$num]['addons'][$addonNum]['ixirPlainPrice'] = ixir_cart_plain_amount($addon['totaltoday'] ?? '');
                $products[$num]['addons'][$addonNum]['ixirCycleLabel'] = ixir_cart_normalize_cycle((string) ($addon['billingcyclefriendly'] ?? ''));
            }
        }
    }

    foreach ($domains as $num => $domain) {
        if (!is_array($domain)) {
            continue;
        }
        $domains[$num]['ixirPlainPrice'] = ixir_cart_plain_amount($domain['price'] ?? '');
        $years = (string) ($domain['regperiod'] ?? '');
        $domains[$num]['ixirCycleLabel'] = ixir_cart_normalize_cycle($years !== '' ? ($years . ' Yıllık') : '');
        $domains[$num]['ixirKind'] = (($domain['type'] ?? '') === 'transfer') ? 'transfer' : 'register';
        $domains[$num]['ixirKindLabel'] = (($domain['type'] ?? '') === 'transfer') ? 'Transfer' : 'Kayıt';
    }

    foreach ($addons as $num => $addon) {
        if (!is_array($addon)) {
            continue;
        }
        $addons[$num]['ixirPlainPrice'] = ixir_cart_plain_amount($addon['totaltoday'] ?? '');
        $addons[$num]['ixirCycleLabel'] = ixir_cart_normalize_cycle((string) ($addon['billingcyclefriendly'] ?? ''));
    }

    $domainHosts = [];
    $claimedProducts = [];
    foreach ($domains as $dNum => $domain) {
        if (!is_array($domain)) {
            continue;
        }
        $dName = strtolower(trim((string) ($domain['domain'] ?? '')));
        if ($dName === '') {
            continue;
        }
        foreach ($products as $pNum => $product) {
            if (!is_array($product) || isset($claimedProducts[$pNum])) {
                continue;
            }
            $pDomain = strtolower(trim((string) ($product['domain'] ?? '')));
            if ($pDomain === $dName) {
                $domainHosts[$dNum] = $pNum;
                $claimedProducts[$pNum] = $dNum;
                break;
            }
        }
    }
    foreach ($domains as $dNum => $domain) {
        if (!is_array($domain) || isset($domainHosts[$dNum])) {
            continue;
        }
        $dName = strtolower(trim((string) ($domain['domain'] ?? '')));
        if ($dName === '') {
            continue;
        }
        foreach ($products as $pNum => $product) {
            if (!is_array($product) || isset($claimedProducts[$pNum])) {
                continue;
            }
            $domainHosts[$dNum] = $pNum;
            $claimedProducts[$pNum] = $dNum;
            break;
        }
    }

    $standaloneDomains = 0;
    foreach ($domains as $dNum => $domain) {
        if (!isset($domainHosts[$dNum])) {
            $standaloneDomains++;
        }
    }
    $renewalCount = 0;
    foreach (['services', 'addons', 'domains'] as $renewKey) {
        if (!empty($renewalsByType[$renewKey]) && is_array($renewalsByType[$renewKey])) {
            $renewalCount += count($renewalsByType[$renewKey]);
        }
    }
    $topCount = count($products) + count($addons) + $standaloneDomains + $renewalCount + count($upgrades);

    return [
        'products' => $products,
        'domains' => $domains,
        'addons' => $addons,
        'ixirDomainHosts' => $domainHosts,
        'ixirCartTopCount' => $topCount,
        'ixirCartSsr' => 1,
    ];
}
