<?php

require_once __DIR__ . '/includes/ixir-inbound-route.php';

$ixirRoute = (string) ($_GET['ixir_rp'] ?? '');
$ixirSuffix = strtolower(trim((string) ($_GET['ixir_suffix'] ?? ''), '/'));
$ixirPlanCookie = (string) ($_COOKIE['ixir_plan_conf'] ?? '');
if ($ixirRoute === 'store-plan' && preg_match('#^([a-z0-9-]+/[a-z0-9-]+):(\d+)$#', $ixirPlanCookie, $ixirPlanMatch) && $ixirPlanMatch[1] === $ixirSuffix) {
    $ixirPlanIndex = (int) $ixirPlanMatch[2];
    $friendlyUri = (string) ($_SERVER['REQUEST_URI'] ?? ('/sepet/' . $ixirSuffix));
    if (stripos($friendlyUri, 'ixir-route.php') !== false) {
        $friendlyUri = '/sepet/' . $ixirSuffix;
    }
    $_SERVER['IXIR_FRIENDLY_URI'] = $friendlyUri;
    $_SERVER['IXIR_INTERNAL_RP'] = '/cart.php';
    $_GET['a'] = 'confproduct';
    $_GET['i'] = (string) $ixirPlanIndex;
    $_REQUEST['a'] = 'confproduct';
    $_REQUEST['i'] = (string) $ixirPlanIndex;
    unset($_GET['ixir_rp'], $_GET['ixir_suffix'], $_GET['rp'], $_REQUEST['ixir_rp'], $_REQUEST['ixir_suffix'], $_REQUEST['rp']);
    $_SERVER['QUERY_STRING'] = 'a=confproduct&i=' . $ixirPlanIndex;
    $scriptBase = str_replace('\\', '/', (string) ($_SERVER['SCRIPT_NAME'] ?? '/ixir-route.php'));
    $scriptDir = rtrim(dirname($scriptBase), '/');
    if ($scriptDir === '/' || $scriptDir === '.') {
        $scriptDir = '';
    }
    $_SERVER['SCRIPT_NAME'] = $scriptDir . '/cart.php';
    $_SERVER['PHP_SELF'] = $_SERVER['SCRIPT_NAME'];
    $_SERVER['SCRIPT_FILENAME'] = __DIR__ . DIRECTORY_SEPARATOR . 'cart.php';
    $_SERVER['REQUEST_URI'] = $_SERVER['SCRIPT_NAME'] . '?' . $_SERVER['QUERY_STRING'];
    require __DIR__ . '/cart.php';
    exit;
}

ixir_apply_inbound_route();

$scriptName = str_replace('\\', '/', (string) ($_SERVER['SCRIPT_NAME'] ?? '/index.php'));
if (basename($scriptName) !== 'index.php') {
    $base = rtrim(dirname($scriptName), '/');
    $_SERVER['SCRIPT_NAME'] = ($base === '' ? '' : $base) . '/index.php';
    $_SERVER['PHP_SELF'] = $_SERVER['SCRIPT_NAME'];
    $_SERVER['SCRIPT_FILENAME'] = __DIR__ . DIRECTORY_SEPARATOR . 'index.php';
}

require __DIR__ . '/index.php';
