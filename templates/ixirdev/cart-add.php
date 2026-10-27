<?php

define('CLIENTAREA', true);

$init = dirname(__DIR__, 2) . DIRECTORY_SEPARATOR . 'init.php';
if (!is_file($init)) {
    http_response_code(500);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(['ok' => false, 'error' => 'init']);
    exit;
}

ob_start();
require $init;
while (ob_get_level() > 0) {
    ob_end_clean();
}

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');

if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
    http_response_code(405);
    echo json_encode(['ok' => false, 'error' => 'method']);
    exit;
}

require_once dirname(__DIR__, 2) . '/includes/ixir-product-catalog.php';
$catalog = ixir_product_catalog();
$cycles = [
    'monthly' => '1 Aylık',
    'annually' => '1 Yıllık',
    'biennially' => '2 Yıllık',
    'triennially' => '3 Yıllık',
];

$postedToken = (string) ($_POST['token'] ?? '');
$sessionToken = '';
if (isset($_SESSION['token']) && is_string($_SESSION['token'])) {
    $sessionToken = $_SESSION['token'];
}
if ($sessionToken !== '' && !hash_equals($sessionToken, $postedToken)) {
    http_response_code(403);
    echo json_encode(['ok' => false, 'error' => 'token']);
    exit;
}

$action = strtolower((string) ($_POST['action'] ?? 'add'));
if ($action === 'clear') {
    try {
        if (function_exists('ixir_cart_clear_session')) {
            ixir_cart_clear_session();
        } else {
            $cart = [
                'products' => [],
                'domains' => [],
                'addons' => [],
                'renewals' => [],
                'domainrenewals' => [],
            ];
            if (class_exists('\\WHMCS\\Session')) {
                \WHMCS\Session::set('cart', $cart);
            }
            $_SESSION['cart'] = $cart;
            unset($_SESSION['ixirLastAddedDomain'], $_SESSION['ixirCartProducts'], $_SESSION['ixirHeldProducts'], $_SESSION['ixirHeldDomains']);
        }
        echo json_encode([
            'ok' => true,
            'result' => 'cleared',
            'cartCount' => 0,
            'items' => [],
        ], JSON_UNESCAPED_UNICODE);
    } catch (\Throwable $e) {
        http_response_code(500);
        echo json_encode(['ok' => false, 'error' => 'cart']);
    }
    exit;
}

$cycleLabels = [
    'monthly' => '1 Aylık',
    'quarterly' => '3 Aylık',
    'semiannually' => '6 Aylık',
    'annually' => '1 Yıllık',
    'biennially' => '2 Yıllık',
    'triennially' => '3 Yıllık',
];

$loadCart = static function (): array {
    $cart = [];
    if (class_exists('\\WHMCS\\Session')) {
        $stored = \WHMCS\Session::get('cart');
        if (is_array($stored)) {
            $cart = $stored;
        }
    }
    if (!$cart && isset($_SESSION['cart']) && is_array($_SESSION['cart'])) {
        $cart = $_SESSION['cart'];
    }
    if (!isset($cart['products']) || !is_array($cart['products'])) {
        $cart['products'] = [];
    }
    return $cart;
};

$saveCart = static function (array $cart): void {
    if (class_exists('\\WHMCS\\Session')) {
        \WHMCS\Session::set('cart', $cart);
    }
    $_SESSION['cart'] = $cart;
    $_SESSION['ixirCartProducts'] = $cart['products'];
};

$enabledCycles = static function (int $pid) use ($cycleLabels): array {
    if ($pid < 1 || !class_exists('\\WHMCS\\Database\\Capsule')) {
        return [];
    }
    $currency = null;
    if (class_exists('\\WHMCS\\Session')) {
        $currency = \WHMCS\Session::get('currency');
    }
    if (!$currency && isset($_SESSION['currency'])) {
        $currency = $_SESSION['currency'];
    }
    if (is_array($currency)) {
        $currency = $currency['id'] ?? 0;
    }
    $currencyId = (int) $currency;
    $query = \WHMCS\Database\Capsule::table('tblpricing')
        ->where('type', 'product')
        ->where('relid', $pid);
    $row = $currencyId > 0 ? (clone $query)->where('currency', $currencyId)->first() : null;
    if (!$row) {
        $try = \WHMCS\Database\Capsule::table('tblcurrencies')->where('code', 'TRY')->value('id');
        if ($try) {
            $row = (clone $query)->where('currency', (int) $try)->first();
        }
    }
    if (!$row) {
        $row = $query->orderBy('currency')->first();
    }
    if (!$row) {
        return [];
    }
    $enabled = [];
    foreach ($cycleLabels as $key => $label) {
        if (!isset($row->{$key}) || (float) $row->{$key} < 0) {
            continue;
        }
        $enabled[] = ['id' => $key, 'label' => $label];
    }
    return $enabled;
};

if ($action === 'cycles' || $action === 'cycle') {
    try {
        $cart = $loadCart();
        $products = $cart['products'];
        if ($action === 'cycle') {
            $index = (int) ($_POST['i'] ?? -1);
            $next = strtolower((string) ($_POST['billingcycle'] ?? ''));
            $product = $products[$index] ?? null;
            $pid = (int) (is_array($product) ? ($product['pid'] ?? 0) : 0);
            $allowed = [];
            foreach ($enabledCycles($pid) as $choice) {
                $allowed[$choice['id']] = $choice['label'];
            }
            if (!is_array($product) || !isset($allowed[$next])) {
                http_response_code(422);
                echo json_encode(['ok' => false, 'error' => 'cycle']);
                exit;
            }
            $products[$index]['billingcycle'] = $next;
            $products[$index]['ixirmeta'] = $allowed[$next];
            $cart['products'] = $products;
            $saveCart($cart);
            echo json_encode(['ok' => true, 'result' => 'updated', 'billingcycle' => $next], JSON_UNESCAPED_UNICODE);
            exit;
        }
        $items = [];
        foreach ($products as $index => $product) {
            if (!is_array($product)) {
                continue;
            }
            $current = strtolower((string) ($product['billingcycle'] ?? ''));
            $choices = $enabledCycles((int) ($product['pid'] ?? 0));
            if ($current !== '' && !in_array($current, array_column($choices, 'id'), true) && isset($cycleLabels[$current])) {
                $choices[] = ['id' => $current, 'label' => $cycleLabels[$current]];
            }
            $items[] = [
                'index' => (int) $index,
                'current' => $current,
                'cycles' => $choices,
            ];
        }
        echo json_encode(['ok' => true, 'items' => $items], JSON_UNESCAPED_UNICODE);
    } catch (\Throwable $e) {
        http_response_code(500);
        echo json_encode(['ok' => false, 'error' => 'cart']);
    }
    exit;
}

if ($action === 'checkout' || $action === 'restore') {
    try {
        $cart = $loadCart();
        $products = isset($cart['products']) && is_array($cart['products']) ? $cart['products'] : [];
        $domains = isset($cart['domains']) && is_array($cart['domains']) ? $cart['domains'] : [];
        $heldProducts = $_SESSION['ixirHeldProducts'] ?? [];
        $heldDomains = $_SESSION['ixirHeldDomains'] ?? [];
        if (!is_array($heldProducts)) {
            $heldProducts = [];
        }
        if (!is_array($heldDomains)) {
            $heldDomains = [];
        }
        if ($action === 'restore') {
            $restored = $heldProducts || $heldDomains;
            if ($heldProducts) {
                foreach ($heldProducts as $product) {
                    if (is_array($product)) {
                        $products[] = $product;
                    }
                }
                $cart['products'] = $products;
                $_SESSION['ixirHeldProducts'] = [];
            }
            if ($heldDomains) {
                foreach ($heldDomains as $domain) {
                    if (is_array($domain)) {
                        $domains[] = $domain;
                    }
                }
                $cart['domains'] = array_values($domains);
                $_SESSION['ixirHeldDomains'] = [];
            }
            if ($restored) {
                $saveCart($cart);
            }
            echo json_encode(['ok' => true, 'restored' => (bool) $restored], JSON_UNESCAPED_UNICODE);
            exit;
        }
        $index = (int) ($_POST['i'] ?? -1);
        $kind = (string) ($_POST['kind'] ?? 'product');
        if ($kind === 'domain') {
            $chosen = $domains[$index] ?? $domains[(string) $index] ?? null;
            if (!is_array($chosen)) {
                http_response_code(422);
                echo json_encode(['ok' => false, 'error' => 'domain']);
                exit;
            }
            foreach ($products as $product) {
                if (is_array($product)) {
                    $heldProducts[] = $product;
                }
            }
            foreach ($domains as $domainIndex => $domain) {
                if ((int) $domainIndex === $index || !is_array($domain)) {
                    continue;
                }
                $heldDomains[] = $domain;
            }
            $_SESSION['ixirHeldProducts'] = array_values($heldProducts);
            $_SESSION['ixirHeldDomains'] = array_values($heldDomains);
            $cart['products'] = [];
            $cart['domains'] = [$chosen];
            $saveCart($cart);
            echo json_encode(['ok' => true, 'result' => 'checkout'], JSON_UNESCAPED_UNICODE);
            exit;
        }
        $products = array_values($products);
        $chosen = $products[$index] ?? null;
        if (!is_array($chosen)) {
            http_response_code(422);
            echo json_encode(['ok' => false, 'error' => 'product']);
            exit;
        }
        foreach ($products as $productIndex => $product) {
            if ($productIndex === $index || !is_array($product)) {
                continue;
            }
            $heldProducts[] = $product;
        }
        foreach ($domains as $domain) {
            if (is_array($domain)) {
                $heldDomains[] = $domain;
            }
        }
        $_SESSION['ixirHeldProducts'] = array_values($heldProducts);
        $_SESSION['ixirHeldDomains'] = array_values($heldDomains);
        $cart['products'] = [$chosen];
        $cart['domains'] = [];
        $saveCart($cart);
        echo json_encode(['ok' => true, 'result' => 'checkout'], JSON_UNESCAPED_UNICODE);
    } catch (\Throwable $e) {
        http_response_code(500);
        echo json_encode(['ok' => false, 'error' => 'cart']);
    }
    exit;
}

$pid = (int) ($_POST['pid'] ?? 0);
$cycle = strtolower((string) ($_POST['billingcycle'] ?? 'triennially'));
if (!isset($catalog[$pid]) || !isset($cycles[$cycle])) {
    http_response_code(422);
    echo json_encode(['ok' => false, 'error' => 'product']);
    exit;
}

try {
    $cart = [];
    if (class_exists('\\WHMCS\\Session')) {
        $stored = \WHMCS\Session::get('cart');
        if (is_array($stored)) {
            $cart = $stored;
        }
    }
    if (!$cart && isset($_SESSION['cart']) && is_array($_SESSION['cart'])) {
        $cart = $_SESSION['cart'];
    }
    if (!isset($cart['products']) || !is_array($cart['products'])) {
        $cart['products'] = [];
    }

    $realPid = $pid;
    if (class_exists('\\WHMCS\\Database\\Capsule')) {
        $row = \WHMCS\Database\Capsule::table('tblproducts')->where('id', $pid)->first();
        if (!$row) {
            $aliasNames = $catalog[$pid]['aliases'];
            $found = $aliasNames ? \WHMCS\Database\Capsule::table('tblproducts')->whereIn('name', $aliasNames)->first() : null;
            if ($found) {
                $realPid = (int) $found->id;
            }
        }
    }

    $cart['products'][] = [
        'pid' => $realPid,
        'domain' => '',
        'billingcycle' => $cycle,
        'configoptions' => [],
        'customfields' => [],
        'addons' => [],
        'server' => '',
        'qty' => 1,
        'ixirname' => $catalog[$pid]['name'],
        'ixirproduct' => $catalog[$pid]['product'],
        'ixirmeta' => $cycles[$cycle],
        'ixirprice' => mb_substr(trim((string) ($_POST['price'] ?? '')), 0, 48),
    ];

    if (class_exists('\\WHMCS\\Session')) {
        \WHMCS\Session::set('cart', $cart);
    }
    $_SESSION['cart'] = $cart;
    $_SESSION['ixirCartProducts'] = $cart['products'];

    $dbNames = [];
    $nameIds = [];
    foreach ($cart['products'] as $product) {
        if (is_array($product) && !empty($product['pid'])) {
            $nameIds[] = (int) $product['pid'];
        }
    }
    if ($nameIds && class_exists('\\WHMCS\\Database\\Capsule')) {
        $nameRows = \WHMCS\Database\Capsule::table('tblproducts')
            ->whereIn('id', array_unique($nameIds))
            ->get(['id', 'name']);
        foreach ($nameRows as $nameRow) {
            $dbNames[(int) $nameRow->id] = (string) $nameRow->name;
        }
    }

    $grouped = [];
    foreach ($cart['products'] as $index => $product) {
        if (!is_array($product)) {
            continue;
        }
        $itemCycle = strtolower((string) ($product['billingcycle'] ?? ''));
        $meta = !empty($product['ixirmeta']) ? $product['ixirmeta'] : ($cycles[$itemCycle] ?? '');
        $linePid = (int) ($product['pid'] ?? 0);
        $name = ixir_product_public_name($linePid, $dbNames[$linePid] ?? '', $product);
        $lineQty = (int) ($product['qty'] ?? 1);
        if ($lineQty < 1) {
            $lineQty = 1;
        }
        $key = 'p|' . $name . '|' . $meta;
        if (!isset($grouped[$key])) {
            $grouped[$key] = [
                'type' => 'product',
                'name' => $name,
                'product' => '',
                'meta' => $meta,
                'qty' => 0,
                'removeType' => 'p',
                'removeIndexes' => [],
            ];
        }
        $grouped[$key]['qty'] += $lineQty;
        $grouped[$key]['removeIndexes'][] = $index;
    }

    if (!empty($cart['domains']) && is_array($cart['domains'])) {
        foreach ($cart['domains'] as $index => $domain) {
            if (!is_array($domain)) {
                continue;
            }
            $type = $domain['type'] ?? '';
            $meta = 'Domain';
            if ($type === 'register') {
                $meta = 'Tescil';
            } elseif ($type === 'transfer') {
                $meta = 'Transfer';
            }
            $name = !empty($domain['domain']) ? $domain['domain'] : 'Domain';
            $key = 'd|' . $name . '|' . $meta;
            if (!isset($grouped[$key])) {
                $grouped[$key] = [
                    'type' => 'domain',
                    'name' => $name,
                    'meta' => $meta,
                    'qty' => 0,
                    'removeType' => 'd',
                    'removeIndexes' => [],
                ];
            }
            $grouped[$key]['qty']++;
            $grouped[$key]['removeIndexes'][] = $index;
        }
    }

    $items = [];
    $cartCount = 0;
    foreach ($grouped as $item) {
        $item['removeIndex'] = $item['removeIndexes'][0];
        if (($item['type'] ?? '') === 'product' && function_exists('ixir_plan_path_for_index')) {
            $configurePath = (string) ixir_plan_path_for_index($item['removeIndex']);
            if ($configurePath !== '') {
                $item['configureUrl'] = '/ixir-cart-edit-domain.php?i=' . (int) $item['removeIndex'];
            }
        }
        $cartCount += (int) $item['qty'];
        $items[] = $item;
    }

    echo json_encode([
        'ok' => true,
        'result' => 'added',
        'cartCount' => $cartCount,
        'items' => $items,
    ], JSON_UNESCAPED_UNICODE);
} catch (\Throwable $e) {
    http_response_code(500);
    echo json_encode(['ok' => false, 'error' => 'cart']);
}

exit;
