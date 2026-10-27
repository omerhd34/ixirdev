<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

try {
    if (class_exists(\WHMCS\Database\Capsule::class)) {
        $pids = range(1, 23);
        if (function_exists('ixir_product_catalog')) {
            $pids = array_values(array_unique(array_merge($pids, array_map('intval', array_keys(ixir_product_catalog())))));
        } else {
            $catalogFile = dirname(__DIR__) . '/ixir-product-catalog.php';
            if (is_file($catalogFile)) {
                require_once $catalogFile;
                if (function_exists('ixir_product_catalog')) {
                    $pids = array_values(array_unique(array_merge($pids, array_map('intval', array_keys(ixir_product_catalog())))));
                }
            }
        }
        $pids = array_values(array_filter($pids));
        if ($pids) {
            \WHMCS\Database\Capsule::table('tblproducts')
                ->whereIn('id', $pids)
                ->where(function ($query) {
                    $query->where('showdomainoptions', 0)->orWhereNull('showdomainoptions');
                })
                ->update(['showdomainoptions' => 1]);
        }
    }
} catch (\Throwable $e) {
}
