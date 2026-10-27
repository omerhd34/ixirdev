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
