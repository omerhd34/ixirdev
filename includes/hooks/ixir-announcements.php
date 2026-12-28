<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_important_ids()
{
    $value = \WHMCS\Database\Capsule::table('tblconfiguration')
        ->where('setting', 'IxirOnemliDuyurular')
        ->value('value');
    $ids = json_decode((string) $value, true);
    return is_array($ids) ? array_values(array_unique(array_filter(array_map('intval', $ids)))) : [];
}

function ixir_set_important($id, $on)
{
    $exists = \WHMCS\Database\Capsule::table('tblannouncements')->where('id', $id)->where('parentid', 0)->count() > 0;
    if (!$exists) {
        return false;
    }
    $ids = array_diff(ixir_important_ids(), [$id]);
    if ($on) {
        $ids[] = $id;
    }
    $value = json_encode(array_values($ids));
    $setting = 'IxirOnemliDuyurular';
    $row = \WHMCS\Database\Capsule::table('tblconfiguration')->where('setting', $setting);
    if ($row->count() > 0) {
        \WHMCS\Database\Capsule::table('tblconfiguration')->where('setting', $setting)->update(['value' => $value]);
    } else {
        \WHMCS\Database\Capsule::table('tblconfiguration')->insert(['setting' => $setting, 'value' => $value]);
    }
    return true;
}

function ixir_announcement_list($query, $limit)
{
    $months = ['', 'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran', 'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'];
    $rows = $query
        ->where('published', 1)
        ->where('parentid', 0)
        ->where('date', '<=', date('Y-m-d H:i:s'))
        ->orderBy('date', 'desc')
        ->limit($limit)
        ->get(['id', 'title', 'date']);

    $out = [];
    foreach ($rows as $row) {
        $title = trim(strip_tags(html_entity_decode((string) $row->title, ENT_QUOTES, 'UTF-8')));
        $slug = function_exists('ixir_kb_slug') ? ltrim(ixir_kb_slug($title), '.') : '';
        $time = (int) strtotime((string) $row->date);
        $out[] = [
            'id' => (int) $row->id,
            'title' => $title,
            'urlfriendlytitle' => $slug !== '' ? $slug : 'duyuru',
            'timestamp' => $time,
            'date' => date('j', $time) . ' ' . $months[(int) date('n', $time)] . ' ' . date('Y', $time),
        ];
    }
    return $out;
}

function ixir_announcement_excerpt($html, $limit = 280)
{
    $text = preg_replace('#<(?:br|/p|/div|/li|/h[1-6]|/tr)\b[^>]*>#i', ' $0', (string) $html);
    $text = html_entity_decode(strip_tags((string) $text), ENT_QUOTES, 'UTF-8');
    $text = trim((string) preg_replace('/\s+/u', ' ', str_replace("\xC2\xA0", ' ', $text)));
    if (mb_strlen($text, 'UTF-8') > $limit) {
        $text = mb_substr($text, 0, $limit, 'UTF-8');
        $text = rtrim((string) preg_replace('/\s+\S*$/u', '', $text), ' ,;:') . ' ...';
    }
    return htmlspecialchars($text, ENT_QUOTES, 'UTF-8');
}

function ixir_all_announcements(array $listed)
{
    $rows = \WHMCS\Database\Capsule::table('tblannouncements')
        ->where('published', 1)
        ->where('parentid', 0)
        ->where('date', '<=', date('Y-m-d H:i:s'))
        ->orderBy('date', 'desc')
        ->orderBy('id', 'desc')
        ->get(['id', 'title', 'announcement', 'date']);

    $out = [];
    foreach ($rows as $row) {
        $title = trim(strip_tags(html_entity_decode((string) $row->title, ENT_QUOTES, 'UTF-8')));
        $slug = function_exists('ixir_kb_slug') ? ltrim(ixir_kb_slug($title), '.') : '';
        $excerpt = ixir_announcement_excerpt($row->announcement);
        $out[] = [
            'id' => (int) $row->id,
            'title' => htmlspecialchars($title, ENT_QUOTES, 'UTF-8'),
            'urlfriendlytitle' => $slug !== '' ? $slug : 'duyuru',
            'timestamp' => (int) strtotime((string) $row->date),
            'text' => $excerpt,
            'summary' => $excerpt,
        ];
    }
    return function_exists('ixir_kb_add_edit_links') ? ixir_kb_add_edit_links($out, $listed) : $out;
}

add_hook('ClientAreaPage', 1, function ($vars) {
    $template = $vars['templatefile'] ?? '';
    try {
        if ($template === 'announcements') {
            $all = ixir_all_announcements((array) ($vars['announcements'] ?? []));
            return $all ? ['announcements' => $all, 'prevpage' => false, 'nextpage' => false] : [];
        }
        if ($template === 'viewannouncement') {
            $query = \WHMCS\Database\Capsule::table('tblannouncements')->where('id', '!=', (int) ($vars['id'] ?? 0));
            return ['ixirOtherNews' => ixir_announcement_list($query, 5)];
        }
        if ($template === 'clientareahome') {
            $ids = ixir_important_ids();
            $query = \WHMCS\Database\Capsule::table('tblannouncements')->whereIn('id', $ids);
            return ['ixirImportantNews' => $ids ? ixir_announcement_list($query, 5) : []];
        }
    } catch (\Throwable $e) {
    }
    return [];
});

function ixir_is_announcement_admin()
{
    return basename((string) ($_SERVER['SCRIPT_NAME'] ?? '')) === 'supportannouncements.php'
        && (int) ($_SESSION['adminid'] ?? 0) > 0;
}

add_hook('AdminAreaPage', 1, function ($vars) {
    if (!ixir_is_announcement_admin() || ($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST' || !isset($_POST['ixir_onemli'])) {
        return [];
    }
    check_token('WHMCS.admin.default');
    try {
        $ok = ixir_set_important((int) $_POST['ixir_onemli'], ($_POST['deger'] ?? '') === '1');
    } catch (\Throwable $e) {
        $ok = false;
    }
    while (ob_get_level() > 0) {
        ob_end_clean();
    }
    echo $ok ? 'IXIR_ONEMLI_TAMAM' : 'IXIR_ONEMLI_HATA';
    exit;
});

add_hook('AdminAreaFooterOutput', 1, function ($vars) {
    if (!ixir_is_announcement_admin()) {
        return '';
    }
    try {
        $ids = json_encode(ixir_important_ids());
    } catch (\Throwable $e) {
        return '';
    }
    return <<<HTML
<style>
.ixir-onemli { width: 34px; height: 30px; padding: 0; border: 0; border-radius: 6px; background: transparent; color: #a3adb8; font-size: 22px; line-height: 1; cursor: pointer; }
.ixir-onemli:hover { background: #eef2f7; }
.ixir-onemli[aria-pressed="true"] { color: #f0a20a; }
.ixir-onemli:disabled { opacity: .45; }
</style>
<script>
(function () {
    var important = $ids;
    var tables = [];
    function paint(button, on) {
        button.setAttribute('aria-pressed', on ? 'true' : 'false');
        button.textContent = on ? '\u2605' : '\u2606';
        button.title = on ? 'Önemli duyurulardan çıkar' : 'Önemli duyurularda göster';
        button.setAttribute('aria-label', button.title);
    }
    function save(button, id) {
        var on = button.getAttribute('aria-pressed') !== 'true';
        var body = new URLSearchParams();
        body.append('token', window.csrfToken || '');
        body.append('ixir_onemli', id);
        body.append('deger', on ? '1' : '0');
        button.disabled = true;
        fetch('supportannouncements.php', { method: 'POST', body: body, credentials: 'same-origin' })
            .then(function (response) { return response.text(); })
            .then(function (text) {
                if (text.indexOf('IXIR_ONEMLI_TAMAM') === -1) {
                    throw new Error();
                }
                paint(button, on);
            })
            .catch(function () {
                alert('Kaydedilemedi. Sayfayı yenileyip yeniden deneyin.');
            })
            .then(function () { button.disabled = false; });
    }
    document.querySelectorAll('table tr').forEach(function (row) {
        if (row.querySelector('table') || row.children.length < 5 || row.children[0].tagName !== 'TD') {
            return;
        }
        var match = row.innerHTML.match(/action=manage[^"']*?[&;]id=(\d+)/) || row.innerHTML.match(/doDelete\(\D{0,6}(\d+)/);
        if (!match) {
            return;
        }
        var table = row.closest('table');
        if (tables.indexOf(table) === -1) {
            tables.push(table);
            var head = table.querySelector('tr');
            if (head && head.children[0].tagName === 'TH') {
                var th = document.createElement('th');
                th.textContent = 'Önemli';
                th.style.width = '90px';
                head.insertBefore(th, head.children[2]);
            }
        }
        var cell = document.createElement('td');
        var button = document.createElement('button');
        cell.style.textAlign = 'center';
        button.type = 'button';
        button.className = 'ixir-onemli';
        paint(button, important.indexOf(Number(match[1])) !== -1);
        button.addEventListener('click', function () { save(button, match[1]); });
        cell.appendChild(button);
        row.insertBefore(cell, row.children[2]);
    });
})();
</script>
HTML;
});
