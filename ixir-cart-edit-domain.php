<?php

define('CLIENTAREA', true);

require __DIR__ . '/init.php';

$index = isset($_GET['i']) ? (int) $_GET['i'] : -1;
if ($index < 0 || !function_exists('ixir_cart_begin_domain_edit')) {
    header('Location: ' . (function_exists('ixir_build_url') ? ixir_build_url('/sepet') : '/sepet'), true, 302);
    exit;
}

$result = ixir_cart_begin_domain_edit($index);
$pid = (int) ($result['pid'] ?? 0);
$cycle = strtolower(trim((string) ($result['billingcycle'] ?? 'triennially')));
if ($cycle === '') {
    $cycle = 'triennially';
}

if (function_exists('ixir_plan_conf_cookie')) {
    ixir_plan_conf_cookie('', true);
}

if ($pid < 1 || empty($result['ok'])) {
    header('Location: ' . (function_exists('ixir_build_url') ? ixir_build_url('/sepet') : '/sepet'), true, 302);
    exit;
}

$query = 'a=add&pid=' . $pid . '&billingcycle=' . rawurlencode($cycle);
$target = function_exists('ixir_build_url')
    ? ixir_build_url('/cart.php?' . $query)
    : ('/cart.php?' . $query);

header('Location: ' . $target, true, 302);
exit;
