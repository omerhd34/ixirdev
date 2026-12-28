<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_kb_slug($name)
{
    if (function_exists('getModRewriteFriendlyString')) {
        $slug = trim((string) getModRewriteFriendlyString($name), '-/ ');
        if ($slug !== '') {
            return $slug;
        }
    }
    $slug = strtr((string) $name, [
        'ç' => 'c', 'Ç' => 'c', 'ğ' => 'g', 'Ğ' => 'g', 'ı' => 'i', 'İ' => 'i',
        'ö' => 'o', 'Ö' => 'o', 'ş' => 's', 'Ş' => 's', 'ü' => 'u', 'Ü' => 'u',
    ]);
    $slug = trim((string) preg_replace('/[^a-z0-9]+/', '-', strtolower($slug)), '-');
    return $slug !== '' ? $slug : 'kategori';
}

function ixir_kb_is_on($value)
{
    return !in_array(strtolower(trim((string) $value)), ['', '0', 'off', 'no'], true);
}

function ixir_kb_visible_categories()
{
    $rows = \WHMCS\Database\Capsule::table('tblknowledgebasecats')
        ->where('catid', 0)
        ->orderBy('name')
        ->get(['id', 'parentid', 'name', 'hidden']);

    $cats = [];
    foreach ($rows as $row) {
        if (ixir_kb_is_on($row->hidden)) {
            continue;
        }
        $cats[(int) $row->id] = [
            'parent' => (int) $row->parentid,
            'name' => html_entity_decode((string) $row->name, ENT_QUOTES, 'UTF-8'),
        ];
    }
    return $cats;
}

function ixir_kb_root($id, array $cats)
{
    $seen = [];
    while (isset($cats[$id]) && !isset($seen[$id])) {
        if ($cats[$id]['parent'] === 0) {
            return $id;
        }
        $seen[$id] = true;
        $id = $cats[$id]['parent'];
    }
    return 0;
}

function ixir_kb_category_articles($loggedIn)
{
    $links = \WHMCS\Database\Capsule::table('tblknowledgebaselinks')
        ->join('tblknowledgebase', 'tblknowledgebase.id', '=', 'tblknowledgebaselinks.articleid')
        ->where('tblknowledgebase.parentid', 0)
        ->get(['tblknowledgebaselinks.categoryid', 'tblknowledgebaselinks.articleid', 'tblknowledgebase.private']);

    $articles = [];
    foreach ($links as $link) {
        if ($loggedIn || !ixir_kb_is_on($link->private)) {
            $articles[(int) $link->categoryid][(int) $link->articleid] = true;
        }
    }
    return $articles;
}

function ixir_kb_tree_articles($id, array $cats, array $articles)
{
    $out = $articles[$id] ?? [];
    foreach ($cats as $child => $cat) {
        if ($cat['parent'] === $id && $child !== $id) {
            $out += ixir_kb_tree_articles($child, $cats, $articles);
        }
    }
    return $out;
}

function ixir_kb_menu(array $cats, $parent, $activeId, array $articles)
{
    $menu = [];
    foreach ($cats as $id => $cat) {
        if ($cat['parent'] !== $parent) {
            continue;
        }
        $menu[] = [
            'id' => $id,
            'name' => $cat['name'],
            'urlfriendlyname' => ixir_kb_slug($cat['name']),
            'numarticles' => count(ixir_kb_tree_articles($id, $cats, $articles)),
            'active' => $id === $activeId,
        ];
    }
    return $menu;
}

function ixir_kb_missing_articles($categoryId, array $cats, array $articles, array $listed)
{
    $ids = ixir_kb_tree_articles($categoryId, $cats, $articles);
    foreach ($listed as $article) {
        unset($ids[(int) ($article['id'] ?? 0)]);
    }
    if (!$ids) {
        return [];
    }
    $out = [];
    $rows = \WHMCS\Database\Capsule::table('tblknowledgebase')
        ->whereIn('id', array_keys($ids))
        ->orderBy('title')
        ->get(['id', 'title', 'article']);
    foreach ($rows as $row) {
        $title = html_entity_decode((string) $row->title, ENT_QUOTES, 'UTF-8');
        $out[] = [
            'id' => (int) $row->id,
            'title' => htmlspecialchars($title, ENT_QUOTES, 'UTF-8'),
            'urlfriendlytitle' => ixir_kb_slug($title),
            'article' => (string) $row->article,
        ];
    }
    return $out;
}

function ixir_kb_add_edit_links(array $list, array $samples)
{
    $parts = null;
    foreach ($samples as $sample) {
        $id = (int) ($sample['id'] ?? 0);
        $link = (string) ($sample['editLink'] ?? '');
        if ($id > 0 && $link !== '' && preg_match('/^(.*)(?<!\d)' . $id . '(?!\d)(.*)$/s', $link, $match)) {
            $parts = $match;
            break;
        }
    }
    if ($parts === null) {
        return $list;
    }
    foreach ($list as $key => $article) {
        if (empty($article['editLink'])) {
            $list[$key]['editLink'] = $parts[1] . (int) $article['id'] . $parts[2];
        }
    }
    return $list;
}

function ixir_kb_referer_category()
{
    $referer = rawurldecode((string) ($_SERVER['HTTP_REFERER'] ?? ''));
    if (strpos($referer, '.html') === false
        && preg_match('#/(?:knowledgebase|bilgi-bankasi)/(\d+)(?:/|$)#', $referer, $match)) {
        return (int) $match[1];
    }
    return 0;
}

function ixir_kb_pick_category(array $linked, array $cats, $from)
{
    if (in_array($from, $linked, true) && $cats[$from]['parent'] !== 0) {
        return $from;
    }
    $subs = array_values(array_filter($linked, function ($id) use ($cats) {
        return $cats[$id]['parent'] !== 0;
    }));
    foreach ($subs as $id) {
        if ($from > 0 && ixir_kb_root($id, $cats) === $from) {
            return $id;
        }
    }
    if (in_array($from, $linked, true)) {
        return $from;
    }
    return $subs[0] ?? $linked[0] ?? 0;
}

function ixir_kb_related($articleId, $categoryId, array $cats, array $articles, $limit = 6)
{
    foreach (array_unique([$categoryId, ixir_kb_root($categoryId, $cats)]) as $id) {
        $before = $after = [];
        $passed = false;
        foreach (ixir_kb_missing_articles($id, $cats, $articles, []) as $article) {
            if ($article['id'] === $articleId) {
                $passed = true;
            } elseif ($passed) {
                $after[] = $article;
            } else {
                $before[] = $article;
            }
        }
        if ($before || $after) {
            return array_slice(array_merge($after, $before), 0, $limit);
        }
    }
    return [];
}

function ixir_kb_current_category(array $vars, array $cats)
{
    $template = (string) ($vars['templatefile'] ?? '');

    if ($template === 'knowledgebasearticle') {
        $articleId = (int) ($vars['kbarticle']['id'] ?? 0);
        if ($articleId <= 0) {
            return 0;
        }
        $ids = \WHMCS\Database\Capsule::table('tblknowledgebaselinks')
            ->where('articleid', $articleId)
            ->orderBy('id')
            ->pluck('categoryid');
        $linked = [];
        foreach ($ids as $id) {
            if (ixir_kb_root((int) $id, $cats) > 0) {
                $linked[] = (int) $id;
            }
        }
        return ixir_kb_pick_category($linked, $cats, ixir_kb_referer_category());
    }

    if ($template === 'knowledgebasecat') {
        $id = (int) ($vars['kbcurrentcat']['id'] ?? $_GET['catid'] ?? 0);
        if ($id <= 0) {
            $path = (string) ($_SERVER['IXIR_INTERNAL_RP'] ?? $_GET['rp'] ?? $_SERVER['REQUEST_URI'] ?? '');
            if (preg_match('#/(?:knowledgebase|bilgi-bankasi)/(\d+)(?:/|$)#', $path, $match)) {
                $id = (int) $match[1];
            }
        }
        return ixir_kb_root($id, $cats) > 0 ? $id : 0;
    }

    return 0;
}

function ixir_kb_views(array $vars)
{
    $ids = [];
    foreach (['kbmostviews', 'kbarticles'] as $key) {
        foreach ((array) ($vars[$key] ?? []) as $article) {
            $ids[] = (int) ($article['id'] ?? 0);
        }
    }
    $ids[] = (int) ($vars['kbarticle']['id'] ?? 0);
    $ids = array_values(array_unique(array_filter($ids)));
    if (!$ids) {
        return [];
    }

    $views = [];
    $rows = \WHMCS\Database\Capsule::table('tblknowledgebase')->whereIn('id', $ids)->get(['id', 'views']);
    foreach ($rows as $row) {
        $views[(int) $row->id] = (int) $row->views;
    }
    return $views;
}

function ixir_kb_install_once()
{
    $flag = 'IxirBilgiKuruldu3';
    $done = function ($flag) {
        return \WHMCS\Database\Capsule::table('tblconfiguration')->where('setting', $flag)->count() > 0;
    };
    if ($done($flag)) {
        return false;
    }

    $file = dirname(__DIR__, 2) . '/modules/addons/ixir_bilgi/ixir_bilgi.php';
    $archive = dirname($file) . '/archive.php';
    if (!is_file($file) || !is_file($archive)
        || strpos((string) file_get_contents($file), 'function ixir_bilgi_repair') === false
        || substr(rtrim((string) file_get_contents($archive)), -1) !== '}') {
        return false;
    }

    $db = \WHMCS\Database\Capsule::connection();
    $lock = $db->selectOne('SELECT GET_LOCK(?, 5) AS ok', [$flag]);
    if (!$lock || (int) $lock->ok !== 1) {
        return false;
    }
    try {
        if ($done($flag)) {
            return false;
        }
        require_once $file;
        // Önceki sürümlerin eklediği makaleler yeniden eklenmez.
        if ($done('IxirBilgiKuruldu2')) {
            $articles = [];
        } else {
            $articles = $done('IxirBilgiKuruldu') ? ixir_bilgi_archive() : ixir_bilgi_all();
        }
        $added = $db->transaction(function () use ($flag, $articles) {
            $result = $articles ? ixir_bilgi_install($articles) : ['categories' => 0, 'articles' => 0];
            $result['fixed'] = ixir_bilgi_repair();
            \WHMCS\Database\Capsule::table('tblconfiguration')->insert(['setting' => $flag, 'value' => date('Y-m-d H:i:s')]);
            return $result;
        });
        return array_sum($added) > 0;
    } finally {
        $db->selectOne('SELECT RELEASE_LOCK(?) AS ok', [$flag]);
    }
}

function ixir_kb_link_once()
{
    $flag = 'IxirBilgiBaglandi';
    $table = function ($name) {
        return \WHMCS\Database\Capsule::table($name);
    };
    if ($table('tblconfiguration')->where('setting', $flag)->count() > 0
        || $table('tblconfiguration')->where('setting', 'IxirBilgiKuruldu3')->count() === 0) {
        return false;
    }

    $db = \WHMCS\Database\Capsule::connection();
    $lock = $db->selectOne('SELECT GET_LOCK(?, 5) AS ok', [$flag]);
    if (!$lock || (int) $lock->ok !== 1) {
        return false;
    }
    try {
        if ($table('tblconfiguration')->where('setting', $flag)->count() > 0) {
            return false;
        }
        return $db->transaction(function () use ($table, $flag) {
            $added = 0;
            $pairs = [
                'Linux Server Antivirus' => 'Linux',
                'Undelivered Mail Returned to Sender - This domain is suspended by nic.tr' => 'Alan Adı',
            ];
            foreach ($pairs as $title => $category) {
                $article = $table('tblknowledgebase')->where('parentid', 0)->where('title', $title)->get(['id']);
                $cat = $table('tblknowledgebasecats')->where('parentid', 0)->where('catid', 0)->where('name', $category)->get(['id']);
                if (count($article) === 0 || count($cat) === 0) {
                    continue;
                }
                $link = ['categoryid' => (int) $cat[0]->id, 'articleid' => (int) $article[0]->id];
                if ($table('tblknowledgebaselinks')->where('categoryid', $link['categoryid'])->where('articleid', $link['articleid'])->count() === 0) {
                    $table('tblknowledgebaselinks')->insert($link);
                    $added++;
                }
            }
            $table('tblconfiguration')->insert(['setting' => $flag, 'value' => date('Y-m-d H:i:s')]);
            return $added > 0;
        });
    } finally {
        $db->selectOne('SELECT RELEASE_LOCK(?) AS ok', [$flag]);
    }
}

function ixir_kb_rename_once()
{
    $flag = 'IxirBilgiKontrolPanelleri';
    $config = function () {
        return \WHMCS\Database\Capsule::table('tblconfiguration');
    };
    if ($config()->where('setting', $flag)->count() > 0
        || $config()->where('setting', 'IxirBilgiAltKategori')->count() === 0) {
        return false;
    }
    $renamed = \WHMCS\Database\Capsule::table('tblknowledgebasecats')
        ->where('parentid', 0)
        ->where('catid', 0)
        ->where('name', 'Kontrol Paneller')
        ->update(['name' => 'Kontrol Panelleri']);
    $config()->insert(['setting' => $flag, 'value' => date('Y-m-d H:i:s')]);
    return $renamed > 0;
}

function ixir_kb_reset_views_once()
{
    $flag = 'IxirBilgiSayacSifirlandi';
    $config = function () {
        return \WHMCS\Database\Capsule::table('tblconfiguration');
    };
    if ($config()->where('setting', $flag)->count() > 0
        || $config()->where('setting', 'IxirBilgiKuruldu3')->count() === 0) {
        return false;
    }
    $db = \WHMCS\Database\Capsule::connection();
    $lock = $db->selectOne('SELECT GET_LOCK(?, 5) AS ok', [$flag]);
    if (!$lock || (int) $lock->ok !== 1) {
        return false;
    }
    try {
        if ($config()->where('setting', $flag)->count() > 0) {
            return false;
        }
        return $db->transaction(function () use ($config, $flag) {
            $old = [];
            $rows = \WHMCS\Database\Capsule::table('tblknowledgebase')->where('views', '>', 0)->get(['id', 'views']);
            foreach ($rows as $row) {
                $old[(int) $row->id] = (int) $row->views;
            }
            $config()->insert(['setting' => $flag, 'value' => json_encode($old)]);
            \WHMCS\Database\Capsule::table('tblknowledgebase')->where('views', '>', 0)->update(['views' => 0]);
            return count($old) > 0;
        });
    } finally {
        $db->selectOne('SELECT RELEASE_LOCK(?) AS ok', [$flag]);
    }
}

function ixir_kb_redirect_before_count()
{
    $rp = $_GET['rp'] ?? '';
    if (PHP_SAPI === 'cli' || headers_sent() || !is_string($rp)
        || !preg_match('#^/knowledgebase/\d+/[^/]+\.html$#', $rp)
        || !function_exists('ixir_should_redirect_request')
        || !ixir_should_redirect_request()) {
        return;
    }
    $uri = ixir_current_request_url();
    $target = str_replace('&amp;', '&', html_entity_decode((string) ixir_make_friendly($uri), ENT_QUOTES, 'UTF-8'));
    $target = (string) preg_replace('#(/bilgi-bankasi/\d+/)(?:\.|%2E)+#i', '$1', $target);
    if ($target === '' || $target === $uri || strpos($target, '/bilgi-bankasi/') === false) {
        return;
    }
    header('Location: ' . $target, true, 301);
    exit;
}

try {
    ixir_kb_redirect_before_count();
} catch (\Throwable $e) {
}

add_hook('ClientAreaPage', 1, function ($vars) {
    if (!in_array($vars['templatefile'] ?? '', ['knowledgebase', 'knowledgebasecat', 'knowledgebasearticle'], true)) {
        return [];
    }

    try {
        $changed = ixir_kb_install_once();
        $changed = ixir_kb_link_once() || $changed;
        if (function_exists('ixir_kb_subcategories_once')) {
            $changed = ixir_kb_subcategories_once() || $changed;
        }
        $changed = ixir_kb_rename_once() || $changed;
        $changed = ixir_kb_reset_views_once() || $changed;
        if ($changed && ($_SERVER['REQUEST_METHOD'] ?? '') === 'GET' && !headers_sent()) {
            header('Cache-Control: no-store');
            header('Location: ' . ixir_web_root() . '/bilgi-bankasi', true, 302);
            exit;
        }
    } catch (\Throwable $e) {
        logActivity('Bilgi bankası makaleleri eklenemedi: ' . $e->getMessage());
    }

    $out = [];
    try {
        $cats = ixir_kb_visible_categories();
        $current = ixir_kb_current_category($vars, $cats);
        $root = ixir_kb_root($current, $cats);
        $articles = ixir_kb_category_articles(!empty($vars['loggedin']));
        $menu = ixir_kb_menu($cats, 0, $root, $articles);
        usort($menu, function ($a, $b) {
            return [$b['numarticles'], $a['name']] <=> [$a['numarticles'], $b['name']];
        });
        $out['ixirKbCats'] = $menu;
        $showAll = $vars['templatefile'] === 'knowledgebase' && !empty($_GET['tumu']);
        $out['ixirKbAll'] = [
            'numarticles' => count(ixir_kb_tree_articles(0, $cats, $articles)),
            'active' => $showAll,
        ];
        if ($showAll) {
            $out['ixirKbAllList'] = $vars['kbarticles'] = ixir_kb_add_edit_links(
                ixir_kb_missing_articles(0, $cats, $articles, []),
                (array) ($vars['kbmostviews'] ?? [])
            );
        }
        if ($current > 0) {
            $item = function ($id) use ($cats, $articles) {
                return [
                    'id' => $id,
                    'name' => $cats[$id]['name'],
                    'urlfriendlyname' => ixir_kb_slug($cats[$id]['name']),
                    'numarticles' => count(ixir_kb_tree_articles($id, $cats, $articles)),
                ];
            };
            $out['ixirKbCurrent'] = $item($current);
            if ($vars['templatefile'] === 'knowledgebasearticle') {
                $article = (array) ($vars['kbarticle'] ?? []);
                $out['kbarticles'] = $vars['kbarticles'] = ixir_kb_add_edit_links(
                    ixir_kb_related((int) ($article['id'] ?? 0), $current, $cats, $articles),
                    [$article]
                );
            }
            if ($vars['templatefile'] === 'knowledgebasecat') {
                $out['ixirKbRoot'] = $item($root);
                $subs = ixir_kb_menu($cats, $root, $current, $articles);
                usort($subs, function ($a, $b) {
                    return $a['id'] <=> $b['id'];
                });
                $out['ixirKbSubs'] = $subs;
                $listed = (array) ($vars['kbarticles'] ?? []);
                $missing = ixir_kb_missing_articles($current, $cats, $articles, $listed);
                if ($missing) {
                    $out['kbarticles'] = $vars['kbarticles'] = ixir_kb_add_edit_links(array_merge($listed, $missing), $listed);
                }
            }
        }
    } catch (\Throwable $e) {
    }
    try {
        $out['ixirKbViews'] = ixir_kb_views($vars);
    } catch (\Throwable $e) {
    }
    return $out;
});
