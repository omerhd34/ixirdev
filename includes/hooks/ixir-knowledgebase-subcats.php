<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_kb_subcategory_map()
{
    return [
        'Alan Adı' => [
            'default' => 'Alan Adı',
            'items' => [
                'Alan Adı' => [
                ],
                '.tr uzantılı alan adları' => [
                    '".av.tr" için gerekli belgeler',
                    '".edu.tr" için gerekli belgeler',
                    '".gov.tr" için gerekli belgeler',
                    '".com.tr" için gerekli belgeler',
                    '.k12.tr Alan Adı İçin Gerekli Belgeler',
                    'Undelivered Mail Returned to Sender - This domain is suspended by nic.tr',
                ],
                'ICANN' => [
                    'ICANN Acredited Nedir?',
                    'ICANN nedir?',
                    'ICANN\'in rolü nedir?',
                ],
            ],
        ],
        'CMS' => [
            'default' => '',
            'items' => [
                'Wordpress' => [
                    'Wordpress Mail SMTP Kurulumu ve Kullanımı',
                    'WordPress Beyaz Sayfa Hatası',
                    'Wordpress admin şifresini değiştirme (phpmyadmin)',
                    'Wordpress temalarında güvenlik açığı',
                ],
                'Joomla' => [
                    'Joomla Bileşeni SQL Hatası',
                    'Joomla\'da Bileşen Karakter Sorunlar',
                ],
            ],
        ],
        'Hosting' => [
            'default' => 'Diğer',
            'items' => [
                'Windows Hosting' => [
                    'Aşırı CPU Kullanımı Nedir? Ne Yapılması Gerekir?',
                    'Persits bileşenleri destekleniyor mu?',
                    'Plesk Panel 12\'de site ip adresi öğrenmek',
                    'Resource Limit Is Reached hatası',
                    'SPAM e-Posta Gönderimi Nasıl Engellenir?',
                    'Web.Config ile 404 Sayfasına yönlendirme',
                    'Windows Hosting Nedir?',
                    'Windows Plesk\'de PHP SOAP Eklentisini Aktif Etme',
                ],
                'Linux Hosting' => [
                    '500 Internal Server Error Hatası',
                    'Aşırı CPU Kullanımı Nedir? Ne Yapılması Gerekir?',
                    'Cpanel Site İp Adresi öğrenmek',
                    'Linux Hosting Nedir?',
                    'Resource Limit Is Reached hatası',
                    'SPAM e-Posta Gönderimi Nasıl Engellenir?',
                    'SPF Kaydı Eklemek',
                    'WHM Site İp Adresi öğrenmek',
                    'Wordpress Hosting Nedir?',
                ],
                'Diğer' => [
                ],
            ],
        ],
        'Kontrol Paneller' => [
            'default' => 'Diğer',
            'items' => [
                'WHM Panel' => [
                    'WHM \'de SSL girişini kapatmak',
                    'WHM / cPanel sertifika güncelleme',
                    '"Bandwidth Limit Exceeded" hatası',
                    'Exim mail kuyruğunu temizleme',
                    'Filezilla ile ftp bağlantısı',
                ],
                'Plesk Panel' => [
                    'Error after SP2 for W2k3 - common_func.php3 on line 3072 Plesk Hatası',
                    'Plesk Admin Şifresi Unuttum',
                    'Plesk: Site Şifre Soruyorsa',
                    'Qmail bekleyen mail kuyruğunu temizleme',
                    'Windows Plesk\'de PHP SOAP Eklentisini Aktif Etme',
                    'Plesk Panel\'de Parent Paths İzni Nasıl Verilir?',
                    'Plesk Panel’de Dosya veya Klasör İzinleri Nasıl Düzenlenir?',
                ],
                'CPanel' => [
                    'CPanel Yedek alma ve Restore işlemi',
                    'CPanel\'de Hotlink koruması nasıl yapılır?',
                    'Cpanelde dizin şifreleme işlemi nasıl yapılır?',
                    'cPanel Softaculous ile WordPress Nasıl Kurulur?',
                ],
                'Centos Web Panel' => [
                    'Centos\'un geliştiricilerinden : Centos Web Panel',
                ],
                'Diğer' => [
                ],
            ],
        ],
        'Linux' => [
            'default' => 'Diğer',
            'items' => [
                'CentOS' => [
                    'CentOS VMware Tools Kurulumu',
                    'CentOS\'da belli bir boyutun üstündeki dosyaları bulma',
                    'Centos 6 Root Password Değiştirme',
                    'ConfigServer Securty & Firewall (CSF) Kurulumu',
                    'Qmail bekleyen mail kuyruğunu temizleme',
                    'SMTP Hatası (-1): Sunucu Bağlanılamadı Hatası Çözümü',
                    'WHM / cPanel \'de Mail Çıkış IP adresini değiştirme',
                    'cPanel kurulumu',
                    'VMware\'de Centos6 Clone yapıldığında “device eth0 does not seem to be present, delaying initialization” uyarısı.',
                ],
                'Ubuntu' => [
                    'Ubuntu ve Debian\'da VMware Tools kurulumu',
                ],
                'Diğer' => [
                ],
            ],
        ],
        'Sunucu Yönetimi' => [
            'default' => 'Diğer',
            'items' => [
                'Linux Server' => [
                    'Linux /tmp dizinini temizleme',
                    'Qmail bekleyen mail kuyruğunu temizleme',
                    'Ubuntu ve Debian\'da VMware Tools kurulumu',
                    'VMware\'de Centos6 Clone yapıldığında “device eth0 does not seem to be present, delaying initialization” uyarısı.',
                    'ConfigServer Securty & Firewall (CSF) Kurulumu',
                    'SMTP Hatası (-1): Sunucu Bağlanılamadı Hatası Çözümü',
                    'Ubuntu’ da Tarihi ve Saati Değiştirmek',
                ],
                'Windows Server' => [
                    'Plesk Windows sürümünde PHP güncellemesi',
                    'Windows Plesk\'de PHP SOAP Eklentisini Aktif Etme',
                ],
                'Diğer' => [
                ],
            ],
        ],
    ];
}

function ixir_kb_subcategories_install()
{
    $table = function ($name) {
        return \WHMCS\Database\Capsule::table($name);
    };
    $key = function ($text) {
        return trim(html_entity_decode((string) $text, ENT_QUOTES, 'UTF-8'));
    };

    $ids = [];
    foreach ($table('tblknowledgebase')->where('parentid', 0)->get(['id', 'title']) as $row) {
        $ids[$key($row->title)] = (int) $row->id;
    }
    $cats = [];
    foreach ($table('tblknowledgebasecats')->where('catid', 0)->orderBy('id')->get(['id', 'parentid', 'name']) as $row) {
        $cats[(int) $row->parentid][$key($row->name)] = (int) $row->id;
    }
    $links = [];
    foreach ($table('tblknowledgebaselinks')->where('categoryid', '>', 0)->get(['categoryid', 'articleid']) as $row) {
        $links[(int) $row->categoryid][(int) $row->articleid] = true;
    }

    $added = 0;
    foreach (ixir_kb_subcategory_map() as $rootName => $group) {
        $root = $cats[0][$rootName] ?? 0;
        if (!$root) {
            foreach ($cats[0] ?? [] as $name => $id) {
                if (strpos($name, $rootName) === 0) {
                    $root = $id;
                    break;
                }
            }
        }
        if (!$root) {
            continue;
        }

        $placed = [];
        $children = [];
        foreach ($group['items'] as $name => $titles) {
            $child = $cats[$root][$name] ?? 0;
            if (!$child) {
                $child = (int) $table('tblknowledgebasecats')->insertGetId([
                    'parentid' => $root,
                    'name' => $name,
                    'description' => '',
                    'hidden' => '',
                    'catid' => 0,
                    'language' => '',
                ]);
                $added++;
            }
            $children[$name] = $child;
            foreach ($titles as $title) {
                $article = $ids[$title] ?? 0;
                if ($article && isset($links[$root][$article])) {
                    $placed[$article][$child] = true;
                }
            }
        }
        foreach (array_keys($links[$root] ?? []) as $article) {
            if (!isset($placed[$article]) && $group['default'] !== '') {
                $placed[$article][$children[$group['default']]] = true;
            }
        }
        foreach ($placed as $article => $targets) {
            foreach (array_keys($targets) as $child) {
                if (!isset($links[$child][$article])) {
                    $table('tblknowledgebaselinks')->insert(['categoryid' => $child, 'articleid' => $article]);
                    $added++;
                }
            }
        }
    }
    return $added;
}

function ixir_kb_subcategories_once()
{
    $flag = 'IxirBilgiAltKategori';
    $done = function ($name) {
        return \WHMCS\Database\Capsule::table('tblconfiguration')->where('setting', $name)->count() > 0;
    };
    if ($done($flag) || !$done('IxirBilgiBaglandi')) {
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
        return $db->transaction(function () use ($flag) {
            $added = ixir_kb_subcategories_install();
            \WHMCS\Database\Capsule::table('tblconfiguration')->insert(['setting' => $flag, 'value' => date('Y-m-d H:i:s')]);
            return $added > 0;
        });
    } finally {
        $db->selectOne('SELECT RELEASE_LOCK(?) AS ok', [$flag]);
    }
}
