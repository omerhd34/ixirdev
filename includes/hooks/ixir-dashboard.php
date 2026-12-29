<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_dashboard_can($permission)
{
    if (!function_exists('checkContactPermission')) {
        return false;
    }
    try {
        return (bool) checkContactPermission($permission, true);
    } catch (\Throwable $e) {
        return false;
    }
}

function ixir_dashboard_text($value)
{
    return html_entity_decode((string) $value, ENT_QUOTES, 'UTF-8');
}

function ixir_dashboard_date($value, $withTime = false)
{
    $value = (string) $value;
    if ($value === '' || strpos($value, '0000-00-00') === 0) {
        return '';
    }
    if (function_exists('fromMySQLDate')) {
        return (string) fromMySQLDate($value, $withTime, true);
    }
    $time = strtotime($value);
    return $time ? date($withTime ? 'd.m.Y H:i' : 'd.m.Y', $time) : '';
}

function ixir_dashboard_money($amount, $currencyId)
{
    if (function_exists('formatCurrency')) {
        return (string) formatCurrency($amount, $currencyId);
    }
    return number_format((float) $amount, 2, ',', '.') . ' TL';
}

function ixir_dashboard_tickets($clientId, $limit = 5)
{
    $statuses = \WHMCS\Database\Capsule::table('tblticketstatuses')
        ->where('showactive', 1)
        ->pluck('title')
        ->all();
    if (!$statuses) {
        return [];
    }

    $rows = \WHMCS\Database\Capsule::table('tbltickets')
        ->leftJoin('tblticketdepartments', 'tblticketdepartments.id', '=', 'tbltickets.did')
        ->where('tbltickets.userid', $clientId)
        ->where('tbltickets.merged_ticket_id', 0)
        ->whereIn('tbltickets.status', $statuses)
        ->orderBy('tbltickets.lastreply', 'desc')
        ->limit($limit)
        ->get([
            'tbltickets.tid',
            'tbltickets.c',
            'tbltickets.title',
            'tbltickets.date',
            'tbltickets.status',
            'tbltickets.lastreply',
            'tblticketdepartments.name as department',
        ]);

    $labels = [
        'Open' => 'Açık',
        'Answered' => 'Yanıtlandı',
        'Customer-Reply' => 'Müşteri Yanıtı',
        'In Progress' => 'İşlemde',
        'On Hold' => 'Beklemede',
    ];

    $out = [];
    foreach ($rows as $row) {
        $status = (string) $row->status;
        $out[] = [
            'tid' => (string) $row->tid,
            'title' => ixir_dashboard_text($row->title),
            'date' => ixir_dashboard_date($row->date),
            'department' => ixir_dashboard_text($row->department ?? ''),
            'status' => $labels[$status] ?? $status,
            'lastreply' => ixir_dashboard_date($row->lastreply, true),
            'url' => '/viewticket.php?tid=' . rawurlencode((string) $row->tid) . '&c=' . rawurlencode((string) $row->c),
        ];
    }
    return $out;
}

function ixir_dashboard_paid(array $invoiceIds)
{
    if (!$invoiceIds) {
        return [];
    }
    return \WHMCS\Database\Capsule::table('tblaccounts')
        ->whereIn('invoiceid', $invoiceIds)
        ->groupBy('invoiceid')
        ->selectRaw('invoiceid, SUM(amountin) - SUM(amountout) as net')
        ->pluck('net', 'invoiceid')
        ->all();
}

function ixir_dashboard_overdue_invoices($clientId, $limit = 50)
{
    $currencyId = (int) \WHMCS\Database\Capsule::table('tblclients')
        ->where('id', $clientId)
        ->value('currency');

    $rows = \WHMCS\Database\Capsule::table('tblinvoices')
        ->where('userid', $clientId)
        ->where('status', 'Unpaid')
        ->where('duedate', '<', date('Y-m-d'))
        ->orderBy('duedate')
        ->limit($limit)
        ->get(['id', 'invoicenum', 'date', 'duedate', 'total']);
    $paid = ixir_dashboard_paid($rows->pluck('id')->all());

    $out = [];
    foreach ($rows as $row) {
        $balance = (float) $row->total - (float) ($paid[$row->id] ?? 0);
        $number = trim((string) $row->invoicenum);
        $out[] = [
            'id' => (int) $row->id,
            'number' => $number !== '' ? $number : '#' . (int) $row->id,
            'date' => ixir_dashboard_date($row->date),
            'duedate' => ixir_dashboard_date($row->duedate),
            'total' => ixir_dashboard_money($row->total, $currencyId),
            'balance' => ixir_dashboard_money($balance, $currencyId),
            'sortDate' => (int) str_replace('-', '', substr((string) $row->date, 0, 10)),
            'sortDue' => (int) str_replace('-', '', substr((string) $row->duedate, 0, 10)),
            'sortTotal' => number_format((float) $row->total, 2, '.', ''),
            'sortBalance' => number_format($balance, 2, '.', ''),
        ];
    }
    return $out;
}

function ixir_dashboard_debt($clientId)
{
    static $cache = [];
    if (isset($cache[$clientId])) {
        return $cache[$clientId];
    }

    $currencyId = (int) \WHMCS\Database\Capsule::table('tblclients')
        ->where('id', $clientId)
        ->value('currency');

    $invoices = \WHMCS\Database\Capsule::table('tblinvoices')
        ->where('userid', $clientId)
        ->where('status', 'Unpaid')
        ->whereNotExists(function ($sub) {
            $sub->select('tblinvoiceitems.id')
                ->from('tblinvoiceitems')
                ->whereColumn('tblinvoiceitems.invoiceid', 'tblinvoices.id')
                ->where('tblinvoiceitems.type', 'Invoice');
        })
        ->get(['id', 'duedate', 'total']);

    $paid = ixir_dashboard_paid($invoices->pluck('id')->all());

    $today = date('Y-m-d');
    $total = 0.0;
    $overdue = 0.0;
    $count = 0;
    foreach ($invoices as $invoice) {
        $balance = round((float) $invoice->total - (float) ($paid[$invoice->id] ?? 0), 2);
        if ($balance <= 0) {
            continue;
        }
        $count++;
        $total += $balance;
        if ((string) $invoice->duedate < $today) {
            $overdue += $balance;
        }
    }

    $massPay = \WHMCS\Database\Capsule::table('tblconfiguration')
        ->where('setting', 'EnableMassPay')
        ->value('value');

    return $cache[$clientId] = [
        'count' => $count,
        'total' => ixir_dashboard_money($total, $currencyId),
        'overdue' => $overdue > 0 ? ixir_dashboard_money($overdue, $currencyId) : '',
        'partial' => $overdue > 0 && round($total - $overdue, 2) > 0,
        'masspay' => $count > 1 && in_array((string) $massPay, ['on', '1'], true),
    ];
}

function ixir_dashboard_unpaid_items($clientId, $type, array $ids)
{
    if (!$ids) {
        return [];
    }
    return \WHMCS\Database\Capsule::table('tblinvoiceitems')
        ->join('tblinvoices', 'tblinvoices.id', '=', 'tblinvoiceitems.invoiceid')
        ->where('tblinvoices.userid', $clientId)
        ->where('tblinvoices.status', 'Unpaid')
        ->where('tblinvoiceitems.type', $type)
        ->whereIn('tblinvoiceitems.relid', $ids)
        ->orderBy('tblinvoices.id', 'desc')
        ->pluck('tblinvoices.id', 'tblinvoiceitems.relid')
        ->all();
}

function ixir_dashboard_expiring_domains($clientId, $days = 30)
{
    return \WHMCS\Database\Capsule::table('tbldomains')
        ->where('userid', $clientId)
        ->where('status', 'Active')
        ->whereRaw("IF(expirydate > '1000-01-01', expirydate, nextduedate)" . ' BETWEEN ? AND ?', [
            date('Y-m-d'),
            date('Y-m-d', strtotime('+' . (int) $days . ' days')),
        ]);
}

function ixir_dashboard_renewals($clientId, $withServices, $withDomains, $withInvoices, $days = 30, $limit = 50)
{
    $today = date('Y-m-d');
    $until = date('Y-m-d', strtotime('+' . (int) $days . ' days'));
    $currencyId = (int) \WHMCS\Database\Capsule::table('tblclients')
        ->where('id', $clientId)
        ->value('currency');

    $total = 0;
    $items = [];

    if ($withServices) {
        $query = \WHMCS\Database\Capsule::table('tblhosting')
            ->leftJoin('tblproducts', 'tblproducts.id', '=', 'tblhosting.packageid')
            ->where('tblhosting.userid', $clientId)
            ->whereIn('tblhosting.domainstatus', ['Active', 'Suspended'])
            ->whereNotIn('tblhosting.billingcycle', ['Free', 'Free Account', 'One Time', 'onetime'])
            ->whereBetween('tblhosting.nextduedate', [$today, $until])
            // İptal talebi verilmiş hizmet yenilenmeyecek.
            ->whereNotIn('tblhosting.id', function ($sub) {
                $sub->select('relid')->from('tblcancelrequests')->whereNotNull('relid');
            });
        $total += (clone $query)->count();
        $rows = $query->orderBy('tblhosting.nextduedate')->limit($limit)->get([
            'tblhosting.id',
            'tblhosting.domain',
            'tblhosting.amount',
            'tblhosting.nextduedate as due',
            'tblproducts.name as product',
        ]);
        $unpaid = $withInvoices ? ixir_dashboard_unpaid_items($clientId, 'Hosting', $rows->pluck('id')->all()) : [];
        foreach ($rows as $row) {
            $product = ixir_dashboard_text($row->product ?? '');
            $domain = ixir_dashboard_text($row->domain);
            $items[] = [
                'type' => 'service',
                'id' => (int) $row->id,
                'name' => implode(' - ', array_filter([$product, $domain], 'strlen')) ?: 'Hizmet #' . (int) $row->id,
                'domain' => '',
                'due' => (string) $row->due,
                'amount' => (float) $row->amount,
                'invoice' => (int) ($unpaid[$row->id] ?? 0),
            ];
        }
    }

    if ($withDomains) {
        // Bitiş tarihi girilmemiş kayıtlarda sonraki ödeme tarihi esas alınır.
        $due = "IF(expirydate > '1000-01-01', expirydate, nextduedate)";
        $query = ixir_dashboard_expiring_domains($clientId, $days);
        $total += (clone $query)->count();
        $rows = $query->orderByRaw($due)->limit($limit)->get([
            'id',
            'domain',
            'recurringamount',
            \WHMCS\Database\Capsule::raw($due . ' as due'),
        ]);
        $unpaid = $withInvoices ? ixir_dashboard_unpaid_items($clientId, 'Domain', $rows->pluck('id')->all()) : [];
        foreach ($rows as $row) {
            $items[] = [
                'type' => 'domain',
                'id' => (int) $row->id,
                'name' => ixir_dashboard_text($row->domain),
                'domain' => (string) $row->domain,
                'due' => (string) $row->due,
                'amount' => (float) $row->recurringamount,
                'invoice' => (int) ($unpaid[$row->id] ?? 0),
            ];
        }
    }

    usort($items, function ($a, $b) {
        return strcmp($a['due'], $b['due']);
    });
    $items = array_slice($items, 0, $limit);

    $start = new \DateTime($today);
    foreach ($items as &$item) {
        $left = (int) $start->diff(new \DateTime(substr($item['due'], 0, 10)))->days;
        $item['left'] = $left === 0 ? 'Bugün' : ($left === 1 ? 'Yarın' : $left . ' gün kaldı');
        $item['urgent'] = $left <= 7;
        $item['date'] = ixir_dashboard_date($item['due']);
        $item['sortDue'] = (int) str_replace('-', '', substr($item['due'], 0, 10));
        $item['sortPrice'] = number_format($item['amount'], 2, '.', '');
        $item['price'] = $item['amount'] > 0 ? ixir_dashboard_money($item['amount'], $currencyId) : '';
    }
    unset($item);

    return ['total' => $total, 'items' => $items];
}

function ixir_dashboard_domain($clientId, $domainId)
{
    $row = \WHMCS\Database\Capsule::table('tbldomains')
        ->where('userid', $clientId)
        ->where('id', $domainId)
        ->first(['id', 'domain', 'status', 'expirydate']);
    if (!$row) {
        return [];
    }

    $labels = [
        'Active' => 'Aktif',
        'Pending' => 'Beklemede',
        'Pending Registration' => 'Kayıt Bekliyor',
        'Pending Transfer' => 'Transfer Bekliyor',
        'Grace' => 'Ek Süre',
        'Redemption' => 'Kurtarma Süreci',
        'Expired' => 'Süresi Dolmuş',
        'Transferred Away' => 'Transfer Edildi',
        'Cancelled' => 'İptal Edildi',
        'Fraud' => 'Şüpheli',
    ];
    $status = (string) $row->status;
    $expiry = substr((string) $row->expirydate, 0, 10);
    $left = '';
    $urgent = false;
    if ($status === 'Active' && $expiry > '1000-01-01') {
        $days = (int) (new \DateTime(date('Y-m-d')))->diff(new \DateTime($expiry))->format('%r%a');
        $urgent = $days <= 30;
        if ($days < 0) {
            $left = 'Süresi doldu';
        } else {
            $left = $days === 0 ? 'Bugün bitiyor' : $days . ' gün kaldı';
        }
    }

    return [
        'id' => (int) $row->id,
        'name' => ixir_dashboard_text($row->domain),
        'status' => $labels[$status] ?? $status,
        'statusKey' => preg_replace('/[^a-z]/', '', strtolower($status)),
        'expiry' => $expiry > '1000-01-01' ? ixir_dashboard_date($expiry) : '',
        'left' => $left,
        'urgent' => $urgent,
    ];
}

add_hook('ClientAreaPageHome', 1, function ($vars) {
    // Oturumdaki seçili müşteri hesabı; kullanıcı kimliğiyle karıştırılmamalı.
    $clientId = (int) ($_SESSION['uid'] ?? 0);
    if ($clientId <= 0) {
        return [];
    }

    // Değişken atanmazsa şablon WHMCS panellerinden gelen veriye döner.
    $out = [];
    try {
        if (ixir_dashboard_can('tickets')) {
            $out['ixirDashTickets'] = ixir_dashboard_tickets($clientId);
            $out['ixirDashTicketsReady'] = true;
        }
    } catch (\Throwable $e) {
        unset($out['ixirDashTickets']);
    }
    try {
        if (ixir_dashboard_can('invoices')) {
            $out['ixirDashInvoices'] = ixir_dashboard_overdue_invoices($clientId);
            $out['ixirDashInvoicesReady'] = true;
        }
    } catch (\Throwable $e) {
        unset($out['ixirDashInvoices']);
    }
    try {
        if (ixir_dashboard_can('invoices')) {
            $out['ixirDashDebt'] = ixir_dashboard_debt($clientId);
        }
    } catch (\Throwable $e) {
        unset($out['ixirDashDebt']);
    }
    try {
        $withServices = ixir_dashboard_can('products');
        $withDomains = ixir_dashboard_can('domains');
        if ($withServices || $withDomains) {
            $renewals = ixir_dashboard_renewals($clientId, $withServices, $withDomains, ixir_dashboard_can('invoices'));
            $out['ixirDashRenewals'] = $renewals['items'];
            $out['ixirDashRenewalsTotal'] = $renewals['total'];
            $out['ixirDashRenewalsServices'] = $withServices;
            $out['ixirDashRenewalsDomains'] = $withDomains;
            // Ayar kapalıysa müşteri yenileme siparişi veremez.
            $out['ixirDashDomainRenew'] = \WHMCS\Database\Capsule::table('tblconfiguration')
                ->where('setting', 'EnableDomainRenewalOrders')
                ->value('value') !== '';
            $out['ixirDashRenewalsReady'] = true;
        }
    } catch (\Throwable $e) {
        unset($out['ixirDashRenewals']);
    }
    return $out;
});

add_hook('ClientAreaPage', 1, function ($vars) {
    $clientId = (int) ($_SESSION['uid'] ?? 0);
    if ($clientId <= 0) {
        return [];
    }
    try {
        return ixir_dashboard_can('invoices') ? ['ixirUnpaidCount' => ixir_dashboard_debt($clientId)['count']] : [];
    } catch (\Throwable $e) {
        return [];
    }
});

add_hook('ClientAreaPage', 1, function ($vars) {
    $clientId = (int) ($_SESSION['uid'] ?? 0);
    if ($clientId <= 0) {
        return [];
    }
    try {
        return ixir_dashboard_can('domains') ? ['ixirExpiringDomains' => ixir_dashboard_expiring_domains($clientId)->count()] : [];
    } catch (\Throwable $e) {
        return [];
    }
});

add_hook('ClientAreaPage', 1, function ($vars) {
    $template = (string) ($vars['templatefile'] ?? '');
    if (strpos($template, 'clientareadomain') !== 0 || $template === 'clientareadomains') {
        return [];
    }
    $clientId = (int) ($_SESSION['uid'] ?? 0);
    $domainId = (int) (($vars['domainid'] ?? 0) ?: ($_REQUEST['domainid'] ?? 0) ?: ($_REQUEST['id'] ?? 0));
    if ($clientId <= 0 || $domainId <= 0) {
        return [];
    }
    try {
        return ixir_dashboard_can('domains') ? ['ixirDomainInfo' => ixir_dashboard_domain($clientId, $domainId)] : [];
    } catch (\Throwable $e) {
        return [];
    }
});

add_hook('ClientAreaPage', 1, function ($vars) {
    if (($vars['templatefile'] ?? '') !== 'clientareainvoices') {
        return [];
    }
    $clientId = (int) ($_SESSION['uid'] ?? 0);
    if ($clientId <= 0) {
        return [];
    }
    try {
        return ixir_dashboard_can('invoices') ? ['ixirInvoicesDebt' => ixir_dashboard_debt($clientId)] : [];
    } catch (\Throwable $e) {
        return [];
    }
});

add_hook('ClientAreaPage', 1, function ($vars) {
    if (($vars['templatefile'] ?? '') !== 'clientareaaddfunds') {
        return [];
    }
    $clientId = (int) ($_SESSION['uid'] ?? 0);
    if ($clientId <= 0) {
        return [];
    }
    try {
        if (!ixir_dashboard_can('invoices')) {
            return [];
        }
        $credit = \WHMCS\Database\Capsule::table('tblclients')->where('id', $clientId)->value('credit');
        return $credit === null ? [] : ['ixirFundsCredit' => number_format((float) $credit, 2, '.', '')];
    } catch (\Throwable $e) {
        return [];
    }
});
