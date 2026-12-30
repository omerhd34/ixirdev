<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

add_hook('CartItemsTax', 1, function ($vars) {
    $cartItems = (isset($vars['cartData']) && is_array($vars['cartData'])) ? $vars['cartData'] : [];
    if (!$cartItems) {
        return [];
    }
    foreach ($cartItems as $item) {
        if (is_object($item) && method_exists($item, 'setTaxed')) {
            $item->setTaxed(true);
        }
    }
    return ['cartData' => $cartItems];
});

function ixir_cart_tax_rate_fraction($vars)
{
    $rate = 0.0;
    if (isset($vars['taxrate']) && is_numeric($vars['taxrate'])) {
        $rate = (float) $vars['taxrate'];
    }
    if ($rate <= 0 && isset($vars['taxrate2']) && is_numeric($vars['taxrate2'])) {
        $rate = (float) $vars['taxrate2'];
    }
    if ($rate > 1) {
        $rate = $rate / 100;
    }
    return $rate > 0 ? $rate : 0.20;
}
function ixir_cart_tax_inclusive()
{
    try {
        if (class_exists('\WHMCS\Config\Setting')) {
            return strtolower(trim((string) \WHMCS\Config\Setting::getValue('TaxType'))) === 'inclusive';
        }
    } catch (\Throwable $e) {
    }
    return false;
}

function ixir_cart_inclusive_price($amount, $pid, $cycle, $qty, $currencyId, $rate)
{
    $column = strtolower(str_replace([' ', '-', '_'], '', (string) $cycle));
    if (!ixir_cart_cycle_months($column) || $pid < 1 || $currencyId < 1 || !class_exists('\WHMCS\Database\Capsule')) {
        return $amount;
    }
    try {
        $list = (float) \WHMCS\Database\Capsule::table('tblpricing')
            ->where('type', 'product')
            ->where('relid', $pid)
            ->where('currency', $currencyId)
            ->value($column) * max(1, (int) $qty);
    } catch (\Throwable $e) {
        return $amount;
    }
    return $list > 0 && abs($amount * (1 + $rate) - $list) <= 0.05 ? round($list, 2) : $amount;
}

add_hook('ClientAreaPageCart', 79, function () {
    return ['ixirTaxInclusive' => ixir_cart_tax_inclusive()];
});

function ixir_cart_money_format($amount, $sample = '')
{
    $amount = round((float) $amount, 2);
    $sample = (string) $sample;
    $comma = strrpos($sample, ',');
    $dot = strrpos($sample, '.');
    $commaDecimal = $sample === '' || ($comma !== false && ($dot === false || $comma > $dot));
    $fixed = number_format($amount, 2, '.', '');
    return $commaDecimal ? str_replace('.', ',', $fixed) : $fixed;
}

function ixir_cart_parse_money($text)
{
    if (is_object($text) && method_exists($text, '__toString')) {
        $text = (string) $text;
    }
    $cleaned = preg_replace('/[^\d,.\-]/', '', (string) $text);
    if ($cleaned === '' || $cleaned === null) {
        return null;
    }
    $comma = strrpos($cleaned, ',');
    $dot = strrpos($cleaned, '.');
    if ($comma !== false && $dot !== false) {
        $cleaned = $comma > $dot
            ? str_replace(',', '.', str_replace('.', '', $cleaned))
            : str_replace(',', '', $cleaned);
    } elseif ($comma !== false) {
        $bits = explode(',', $cleaned);
        $last = end($bits);
        $cleaned = strlen((string) $last) === 2
            ? str_replace(',', '.', $cleaned)
            : str_replace(',', '', $cleaned);
    }
    return is_numeric($cleaned) ? round((float) $cleaned, 2) : null;
}

function ixir_cart_cycle_months($cycle)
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

function ixir_cart_cycle_label($cycle)
{
    $labels = [
        'monthly' => '1 Aylık',
        'quarterly' => '3 Aylık',
        'semiannually' => '6 Aylık',
        'annually' => '1 Yıllık',
        'biennially' => '2 Yıllık',
        'triennially' => '3 Yıllık',
    ];
    $cycle = strtolower(str_replace([' ', '-', '_'], '', (string) $cycle));
    return $labels[$cycle] ?? $cycle;
}

function ixir_cart_addon_pricing_row($addonId, $currencyId = 0)
{
    if (!class_exists('\WHMCS\Database\Capsule')) {
        return null;
    }
    $addonId = (int) $addonId;
    if ($addonId < 1) {
        return null;
    }
    try {
        $query = \WHMCS\Database\Capsule::table('tblpricing')
            ->where('type', 'addon')
            ->where('relid', $addonId);
        if ($currencyId > 0) {
            $price = (clone $query)->where('currency', $currencyId)->first();
            if ($price) {
                return $price;
            }
        }
        $tryId = (int) \WHMCS\Database\Capsule::table('tblcurrencies')->where('code', 'TRY')->value('id');
        if ($tryId > 0) {
            $price = (clone $query)->where('currency', $tryId)->first();
            if ($price) {
                return $price;
            }
        }
        return $query->orderBy('currency')->first();
    } catch (\Throwable $e) {
        return null;
    }
}

function ixir_cart_resolve_addon_id(array $addon)
{
    $addonId = (int) ($addon['addonid'] ?? $addon['id'] ?? 0);
    if ($addonId > 0) {
        return $addonId;
    }
    $name = trim((string) ($addon['name'] ?? ''));
    if ($name === '' || !class_exists('\WHMCS\Database\Capsule')) {
        return 0;
    }
    try {
        return (int) \WHMCS\Database\Capsule::table('tbladdons')->where('name', $name)->value('id');
    } catch (\Throwable $e) {
        return 0;
    }
}

function ixir_cart_addon_cycle_price($addonId, $productCycle, $currencyId = 0, $addonName = '')
{
    $price = ixir_cart_addon_pricing_row($addonId, $currencyId);
    if (!$price) {
        return null;
    }

    $kind = function_exists('ixir_linux_addon_kind') ? ixir_linux_addon_kind($addonName) : 'other';
    $positive = [];
    foreach (['monthly', 'quarterly', 'semiannually', 'annually', 'biennially', 'triennially'] as $column) {
        if (isset($price->{$column}) && (float) $price->{$column} > 0) {
            $positive[$column] = (float) $price->{$column};
        }
    }
    if (!$positive) {
        return null;
    }

    $unit = null;
    $unitCycle = '';
    if (function_exists('ixir_linux_addon_base_unit')) {
        list($unitCycle, $unitAmount) = ixir_linux_addon_base_unit($positive, $kind);
        if ($unitCycle !== '' && $unitAmount >= 0) {
            $unit = round((float) $unitAmount, 2);
        }
    }
    if ($unit === null || $unitCycle === '') {
        return null;
    }

    $productMonths = ixir_cart_cycle_months($productCycle);
    if ($kind === 'ssl') {
        $unitMonths = 12;
        $unitCycle = 'annually';
    } elseif ($kind === 'ddos') {
        $unitMonths = 12;
        $unitCycle = 'annually';
    } elseif ($kind === 'ip') {
        $unitMonths = 1;
        $unitCycle = 'monthly';
    } else {
        $unitMonths = ixir_cart_cycle_months($unitCycle) ?: 1;
    }
    $noScale = ($kind === 'ssl');
    $period = $unit;
    $productCycleKey = strtolower(str_replace([' ', '-', '_'], '', (string) $productCycle));
    if (!$noScale && $productCycleKey !== '' && isset($positive[$productCycleKey])) {
        $period = round((float) $positive[$productCycleKey], 2);
    } elseif (!$noScale && $productMonths > 0 && $unitMonths > 0 && $unitMonths < $productMonths) {
        $period = round($unit * ($productMonths / $unitMonths), 2);
    }

    return [
        'unit' => $unit,
        'unitMonths' => $unitMonths,
        'unitLabel' => ixir_cart_cycle_label($unitCycle),
        'period' => $period,
        'noScale' => $noScale,
    ];
}

function ixir_cart_has_renewals($vars)
{
    $types = (isset($vars['renewalsByType']) && is_array($vars['renewalsByType'])) ? $vars['renewalsByType'] : [];
    foreach (['services', 'addons', 'domains'] as $type) {
        if (!empty($types[$type])) {
            return true;
        }
    }
    return !empty($vars['renewals']);
}

function ixir_cart_money_total($amount, $sample = '')
{
    $plain = ixir_cart_money_format($amount, $sample);
    if (!preg_match('/^([^\d\-]*)-?[\d.,]*\d(.*)$/us', trim((string) $sample), $match)) {
        return $plain;
    }
    return $match[1] . $plain . $match[2];
}

add_hook('ClientAreaPageCart', 80, function ($vars) {
    $file = strtolower((string) ($vars['templatefile'] ?? ''));
    if ($file !== '' && $file !== 'viewcart' && strpos($file, 'viewcart') === false) {
        return [];
    }

    $products = (isset($vars['products']) && is_array($vars['products'])) ? $vars['products'] : [];
    if (!$products && empty($vars['domains']) && empty($vars['addons']) && !ixir_cart_has_renewals($vars)) {
        return [];
    }

    $isCheckout = !empty($vars['checkout']);
    $currencyId = function_exists('ixir_linux_configure_currency_id')
        ? (int) ixir_linux_configure_currency_id()
        : 0;
    $sample = (string) ($vars['subtotal'] ?? $vars['total'] ?? '0,00');
    $whmcsSubtotal = ixir_cart_parse_money($vars['subtotal'] ?? '') ?? 0.0;
    $addonDelta = 0.0;
    $changedProducts = false;

    foreach ($products as $num => $product) {
        if (!is_array($product) || empty($product['addons']) || !is_array($product['addons'])) {
            continue;
        }
        $cycle = strtolower((string) ($product['billingcycle'] ?? ''));
        $productMonths = ixir_cart_cycle_months($cycle) ?: 36;
        foreach ($product['addons'] as $addonNum => $addon) {
            if (!is_array($addon)) {
                continue;
            }
            $addonId = ixir_cart_resolve_addon_id($addon);
            $addonName = (string) ($addon['name'] ?? '');
            $picked = $addonId ? ixir_cart_addon_cycle_price($addonId, $cycle, $currencyId, $addonName) : null;
            if (!$picked) {
                continue;
            }
            $current = ixir_cart_parse_money($addon['totaltoday'] ?? $addon['recurring'] ?? 0) ?? 0.0;
            $unit = (float) $picked['unit'];
            $period = (float) $picked['period'];

            $products[$num]['addons'][$addonNum]['totaltoday'] = ixir_cart_money_format(
                $isCheckout ? $period : $unit,
                $sample
            );
            $products[$num]['addons'][$addonNum]['billingcyclefriendly'] = $picked['unitLabel'];
            $products[$num]['addons'][$addonNum]['ixirUnitMonths'] = (int) $picked['unitMonths'];
            $products[$num]['addons'][$addonNum]['ixirPeriodPrice'] = ixir_cart_money_format($period, $sample);
            $products[$num]['addons'][$addonNum]['ixirHostMonths'] = (int) $productMonths;
            if (!empty($picked['noScale'])) {
                $products[$num]['addons'][$addonNum]['ixirNoScale'] = 1;
            }
            $changedProducts = true;

            if (abs($current - $period) > 0.009) {
                $addonDelta += ($period - $current);
            }
        }
    }

    $discount = abs(ixir_cart_parse_money($vars['discount'] ?? 0) ?? 0);
    $rate = ixir_cart_tax_rate_fraction($vars);
    $whmcsTotal = ixir_cart_parse_money($vars['total'] ?? '');
    if (ixir_cart_tax_inclusive() && $whmcsTotal !== null) {
        $total = max(0, round($whmcsTotal + $addonDelta, 2));
        $tax = round($total - $total / (1 + $rate), 2);
        $subtotal = round($total - $tax + $discount, 2);
        foreach ($products as $num => $product) {
            if (!is_array($product) || !isset($product['pricing']['totalTodayExcludingTaxSetup'])) {
                continue;
            }
            $info = is_array($product['productinfo'] ?? null) ? $product['productinfo'] : [];
            $shown = ixir_cart_parse_money($product['pricing']['totalTodayExcludingTaxSetup']);
            if ($shown === null) {
                continue;
            }
            $gross = ixir_cart_inclusive_price(
                $shown,
                (int) ($product['pid'] ?? $info['pid'] ?? 0),
                (string) ($product['billingcycle'] ?? ''),
                (int) ($product['qty'] ?? 1),
                $currencyId,
                $rate
            );
            if (abs($gross - $shown) > 0.009) {
                $products[$num]['pricing']['totalTodayExcludingTaxSetup'] = ixir_cart_money_format($gross, $sample);
                $products[$num]['ixirPlainPrice'] = ixir_cart_money_format($gross, $sample);
                $changedProducts = true;
            }
        }
    } else {
        $subtotal = round($whmcsSubtotal + $addonDelta, 2);
        $taxable = max(0, $subtotal - $discount);
        $tax = round($taxable * $rate, 2);
        $total = round($taxable + $tax, 2);
    }

    $out = [
        'subtotal' => ixir_cart_money_total($subtotal, $sample),
        'taxtotal' => ixir_cart_money_total($tax, $sample),
        'total' => ixir_cart_money_total($total, $sample),
    ];
    if ($tax > 0 && (empty($vars['taxrate']) || !is_numeric($vars['taxrate']) || (float) $vars['taxrate'] <= 0)) {
        $out['taxrate'] = round($rate * 100, 2);
    }
    if ($changedProducts) {
        $catalogFile = dirname(__DIR__) . '/ixir-product-catalog.php';
        if (is_file($catalogFile)) {
            require_once $catalogFile;
        }
        if (function_exists('ixir_cart_plan_label') && function_exists('ixir_cart_product_label')) {
            foreach ($products as $num => $row) {
                if (!is_array($row)) {
                    continue;
                }
                $info = is_array($row['productinfo'] ?? null) ? $row['productinfo'] : [];
                $pid = (int) ($row['pid'] ?? $info['pid'] ?? 0);
                $dbName = (string) ($info['name'] ?? '');
                if (empty($row['ixirPlanLabel'])) {
                    $products[$num]['ixirPlanLabel'] = ixir_cart_plan_label($dbName, $pid, $row);
                }
                if (empty($row['ixirProductLabel'])) {
                    $products[$num]['ixirProductLabel'] = ixir_cart_product_label($dbName, $pid, $row);
                }
            }
        }
        $out['products'] = $products;
    }
    return $out;
});
