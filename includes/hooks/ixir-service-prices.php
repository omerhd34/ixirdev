<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_service_price_format($amount)
{
    $amount = (float) $amount;
    if ($amount <= 0) {
        return null;
    }
    [$whole, $fraction] = explode(',', number_format($amount, 2, ',', ''));
    return ['whole' => $whole, 'fraction' => $fraction];
}

function ixir_lira_currency_id()
{
    static $id = null;
    if ($id !== null) {
        return $id;
    }
    $id = 0;
    foreach (\WHMCS\Database\Capsule::table('tblcurrencies')->orderBy('id')->get(['id', 'code', 'prefix', 'suffix']) as $currency) {
        if (
            in_array(strtoupper(trim((string) $currency->code)), ['TRY', 'TL'], true)
            || preg_match('/₺|\bTL\b/u', $currency->prefix . ' ' . $currency->suffix)
        ) {
            $id = (int) $currency->id;
            break;
        }
    }
    return $id;
}

function ixir_plan_prices()
{
    static $out = null;
    if ($out !== null) {
        return $out;
    }
    $out = [];
    $cycles = ['monthly' => 1, 'quarterly' => 3, 'semiannually' => 6, 'annually' => 12, 'biennially' => 24, 'triennially' => 36];
    $campaign = ['annually' => 30, 'biennially' => 40, 'triennially' => 50];
    $amounts = [];
    try {
        $rows = \WHMCS\Database\Capsule::table('tblpricing')
            ->where('type', 'product')
            ->where('currency', ixir_lira_currency_id())
            ->get(array_merge(['relid'], array_keys($cycles)));
        foreach ($rows as $row) {
            $stored = array_filter(array_intersect_key((array) $row, $cycles), static function ($amount) {
                return (float) $amount > 0;
            });
            if ($stored) {
                $amounts[(int) $row->relid] = $stored;
            }
        }
    } catch (\Throwable $e) {
    }
    foreach ($amounts as $pid => $plan) {
        foreach ($cycles as $cycle => $months) {
            $amount = (float) ($plan[$cycle] ?? 0);
            $price = ixir_service_price_format($amount / $months);
            if (!$price) {
                continue;
            }
            $total = $months === 1 ? $amount * 12 : $amount;
            $out[(int) $pid][$cycle] = $price + [
                'monthly' => $price['whole'] . ',' . $price['fraction'],
                'label' => $months < 12 ? $months . ' Aylık' : intdiv($months, 12) . ' Yıllık',
                'total' => preg_replace('/,00$/', '', number_format($total, 2, ',', '')),
                'amount' => $amount,
                'months' => $months,
            ];
        }
        if (empty($out[(int) $pid])) {
            continue;
        }
        $rows = $out[(int) $pid];
        $rate = static function (array $row) {
            return $row['amount'] / $row['months'];
        };
        $best = key($rows);
        foreach ($rows as $cycle => $row) {
            $rows[$cycle]['cycle'] = $cycle;
            $rows[$cycle]['save'] = $campaign[$cycle] ?? 0;
            $rows[$cycle]['was'] = number_format($rate($row) * (1 + $rows[$cycle]['save'] / 100), 2, ',', '');
            if ($rate($row) < $rate($rows[$best])) {
                $best = $cycle;
            }
        }
        foreach ($rows as $cycle => $row) {
            $rows[$cycle]['best'] = $cycle === $best && count($rows) > 1;
        }
        $out[(int) $pid] = $rows + ['cycles' => $rows, 'best' => $rows[$best]];
    }
    return $out;
}

add_hook('ClientAreaPage', 1, function () {
    return [
        'ixirPlans' => ixir_plan_prices(),
        'ixirDomainFromPrice' => function_exists('ixir_domain_ticker') ? ixir_domain_ticker()['from'] : '',
    ];
});

function ixir_service_prices()
{
    try {
        $urgent = (int) \WHMCS\Database\Capsule::table('tblproducts')
            ->where('name', 'like', '%Acil%')
            ->where('hidden', 0)
            ->where('retired', 0)
            ->orderBy('id')
            ->value('id');
        $price = ixir_plan_prices()[$urgent]['monthly'] ?? null;
        return $price ? ['urgent' => $price + ['pid' => $urgent]] : [];
    } catch (\Throwable $e) {
        return [];
    }
}

add_hook('ClientAreaPage', 1, function ($vars) {
    $template = (string) ($vars['templatefile'] ?? '');
    if (!in_array($template, ['supportticketsubmit-stepone', 'supportticketsubmit-steptwo'], true)) {
        return [];
    }
    return ['ixirServicePrices' => ixir_service_prices()];
});
