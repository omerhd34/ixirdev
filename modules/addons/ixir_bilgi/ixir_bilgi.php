<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

use WHMCS\Database\Capsule;

require_once __DIR__ . '/articles.php';
require_once __DIR__ . '/archive.php';

function ixir_bilgi_config()
{
    return [
        'name' => 'İxir Bilgi Bankası İçerikleri',
        'description' => 'Bilgi bankası kategorilerini ve hazır makaleleri ekler. Var olan kategori ve makalelere dokunmaz, kapatınca içerikler silinmez.',
        'version' => '1.1',
        'author' => 'ixirdev',
        'language' => 'turkish',
    ];
}

function ixir_bilgi_activate()
{
    try {
        $result = ixir_bilgi_install(ixir_bilgi_all());
        return [
            'status' => 'success',
            'description' => $result['categories'] . ' kategori ve ' . $result['articles'] . ' makale eklendi.',
        ];
    } catch (\Throwable $e) {
        return ['status' => 'error', 'description' => 'İşlem tamamlanamadı: ' . $e->getMessage()];
    }
}

function ixir_bilgi_deactivate()
{
    return ['status' => 'success', 'description' => 'Eklenti kapatıldı. Kategoriler ve makaleler yerinde duruyor.'];
}

function ixir_bilgi_key($text)
{
    return trim(html_entity_decode((string) $text, ENT_QUOTES, 'UTF-8'));
}

function ixir_bilgi_all()
{
    return array_merge(ixir_bilgi_articles(), ixir_bilgi_archive());
}

function ixir_bilgi_install(array $articles)
{
    return Capsule::connection()->transaction(function () use ($articles) {
        $added = ['categories' => 0, 'articles' => 0];

        $categories = [];
        foreach (Capsule::table('tblknowledgebasecats')->where('parentid', 0)->where('catid', 0)->get(['id', 'name']) as $row) {
            $categories[ixir_bilgi_key($row->name)] = (int) $row->id;
        }
        foreach (ixir_bilgi_categories() as $name) {
            if (isset($categories[$name])) {
                continue;
            }
            $categories[$name] = (int) Capsule::table('tblknowledgebasecats')->insertGetId([
                'parentid' => 0,
                'name' => $name,
                'description' => '',
                'hidden' => '',
                'catid' => 0,
                'language' => '',
            ]);
            $added['categories']++;
        }

        $titles = [];
        foreach (Capsule::table('tblknowledgebase')->where('parentid', 0)->get(['id', 'title']) as $row) {
            $titles[ixir_bilgi_key($row->title)] = true;
        }
        foreach ($articles as $index => $article) {
            if (isset($titles[$article['title']])) {
                continue;
            }
            $id = (int) Capsule::table('tblknowledgebase')->insertGetId([
                'title' => $article['title'],
                'article' => $article['article'],
                'views' => $article['views'] ?? 0,
                'useful' => 0,
                'votes' => 0,
                'private' => '',
                'order' => $index + 1,
                'parentid' => 0,
                'language' => '',
            ]);
            foreach ($article['categories'] as $category) {
                Capsule::table('tblknowledgebaselinks')->insert([
                    'categoryid' => $categories[$category],
                    'articleid' => $id,
                ]);
            }
            foreach ($article['tags'] as $tag) {
                Capsule::table('tblknowledgebasetags')->insert(['articleid' => $id, 'tag' => $tag]);
            }
            $added['articles']++;
        }

        return $added;
    });
}

function ixir_bilgi_text($html)
{
    return (string) preg_replace('/[\s\x{00A0}]+/u', '', html_entity_decode(strip_tags((string) $html), ENT_QUOTES, 'UTF-8'));
}

function ixir_bilgi_repair()
{
    $articles = [];
    foreach (ixir_bilgi_archive() as $article) {
        $articles[$article['title']] = $article['article'];
    }

    $fixed = 0;
    foreach (Capsule::table('tblknowledgebase')->where('parentid', 0)->get(['id', 'title', 'article']) as $row) {
        $new = $articles[ixir_bilgi_key($row->title)] ?? null;
        if ($new === null || $row->article === $new) {
            continue;
        }
        $old = ixir_bilgi_text($row->article);
        $text = ixir_bilgi_text($new);
        $extra = strlen($old) - strlen($text);
        $repeated = $extra > 0 && substr($old, $extra) === $text
            && preg_match('#^\s*<h3>(.*?)</h3>#s', $row->article, $match)
            && ixir_bilgi_text($match[1]) === substr($old, 0, $extra);
        if ($old === $text || $repeated) {
            Capsule::table('tblknowledgebase')->where('id', $row->id)->update(['article' => $new]);
            $fixed++;
        }
    }
    return $fixed;
}

function ixir_bilgi_output($vars)
{
    $titles = [];
    foreach (Capsule::table('tblknowledgebase')->where('parentid', 0)->get(['id', 'title']) as $row) {
        $titles[ixir_bilgi_key($row->title)] = true;
    }

    echo '<p>Makaleleri <strong>Support &gt; Knowledgebase</strong> bölümünden değiştirebilirsiniz.</p>';
    echo '<table class="table table-striped"><thead><tr><th>Kategori</th><th>Makale</th><th>Durum</th></tr></thead><tbody>';
    foreach (ixir_bilgi_all() as $article) {
        echo '<tr><td>' . htmlspecialchars(implode(', ', $article['categories']), ENT_QUOTES, 'UTF-8') . '</td><td>'
            . htmlspecialchars($article['title'], ENT_QUOTES, 'UTF-8') . '</td><td>'
            . (isset($titles[$article['title']]) ? 'Ekli' : 'Yok') . '</td></tr>';
    }
    echo '</tbody></table>';
}
