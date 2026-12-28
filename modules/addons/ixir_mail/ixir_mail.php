<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

use WHMCS\Database\Capsule;

require_once __DIR__ . '/templates.php';

function ixir_mail_config()
{
    return [
        'name' => 'İxir Türkçe E-Postalar',
        'description' => 'Müşteriye giden hazır WHMCS e-postalarını Türkçe yapar ve giriş bildirimi gönderir. Kapatınca eski metinler geri gelir.',
        'version' => '1.1',
        'author' => 'ixirdev',
        'language' => 'turkish',
        'fields' => [
            'giris' => [
                'FriendlyName' => 'Giriş bildirimi',
                'Type' => 'yesno',
                'Default' => 'on',
                'Description' => 'Müşteri giriş yaptığında "Hesabınıza Giriş Yapıldı" e-postası gönder',
            ],
        ],
    ];
}

function ixir_mail_activate()
{
    try {
        if (!Capsule::schema()->hasTable('mod_ixir_mail')) {
            Capsule::schema()->create('mod_ixir_mail', function ($table) {
                $table->integer('template_id')->primary();
                $table->text('subject');
                $table->mediumText('message');
                $table->tinyInteger('plaintext')->default(0);
            });
        }
        $result = ixir_mail_install();
        ixir_mail_layout(true);
        return [
            'status' => 'success',
            'description' => $result['done'] . ' e-posta Türkçe yapıldı. ' . count($result['skipped']) . ' e-posta daha önce değiştirildiği için olduğu gibi bırakıldı.',
        ];
    } catch (\Throwable $e) {
        return ['status' => 'error', 'description' => 'İşlem tamamlanamadı: ' . $e->getMessage()];
    }
}

function ixir_mail_deactivate()
{
    try {
        $templates = ixir_mail_templates();
        $restored = 0;
        ixir_mail_layout(false);
        if (Capsule::schema()->hasTable('mod_ixir_mail')) {
            foreach (Capsule::table('mod_ixir_mail')->get() as $backup) {
                $row = Capsule::table('tblemailtemplates')->where('id', $backup->template_id)->first();
                $ours = $row ? ($templates[$row->name] ?? null) : null;
                if ($ours && $row->subject === $ours[1] && $row->message === $ours[2]) {
                    Capsule::table('tblemailtemplates')->where('id', $row->id)->update([
                        'subject' => $backup->subject,
                        'message' => $backup->message,
                        'plaintext' => $backup->plaintext,
                    ]);
                    Capsule::table('mod_ixir_mail')->where('template_id', $row->id)->delete();
                    $restored++;
                }
            }
        }
        return ['status' => 'success', 'description' => $restored . ' e-posta eski metnine döndürüldü.'];
    } catch (\Throwable $e) {
        return ['status' => 'error', 'description' => 'İşlem tamamlanamadı: ' . $e->getMessage()];
    }
}

function ixir_mail_upgrade($vars)
{
    try {
        ixir_mail_layout(true);
    } catch (\Throwable $e) {
        logActivity('E-posta alt bilgisi Türkçe yapılamadı: ' . $e->getMessage());
    }
}

function ixir_mail_layout($turkish)
{
    $settings = Capsule::table('tblconfiguration')
        ->whereIn('setting', ['EmailGlobalFooter', 'Signature', 'CompanyName'])
        ->pluck('value', 'setting');

    $words = [
        '>visit our website<' => '>web sitemiz<',
        '>log in to your account<' => '>müşteri girişi<',
        '>get support<' => '>destek alın<',
        ', All rights reserved.' => '. Tüm hakları saklıdır.',
    ];
    foreach ($words as $english => $translated) {
        $words[htmlspecialchars($english)] = htmlspecialchars($translated);
    }

    $footer = (string) ($settings['EmailGlobalFooter'] ?? '');
    $newFooter = strtr($footer, $turkish ? $words : array_flip($words));
    if ($newFooter !== $footer) {
        Capsule::table('tblconfiguration')->where('setting', 'EmailGlobalFooter')->update(['value' => $newFooter]);
    }

    $signature = trim((string) ($settings['Signature'] ?? ''));
    $english = 'Signature goes here...';
    $translated = "Saygılarımızla,\n" . ($settings['CompanyName'] ?? '');
    if ($signature === ($turkish ? $english : trim($translated))) {
        Capsule::table('tblconfiguration')->where('setting', 'Signature')->update(['value' => $turkish ? $translated : $english]);
    }
}

function ixir_mail_install()
{
    $done = 0;
    $skipped = [];
    foreach (ixir_mail_templates() as $name => $template) {
        [$original, $subject, $message] = $template;
        $rows = Capsule::table('tblemailtemplates')->where('name', $name)->whereIn('language', ['', 'turkish'])->get();
        foreach ($rows as $row) {
            if ($row->subject === $subject && $row->message === $message) {
                continue;
            }
            if (trim((string) $row->subject) !== $original) {
                $skipped[] = $name . ' (' . $row->subject . ')';
                continue;
            }
            Capsule::connection()->transaction(function () use ($row, $subject, $message) {
                Capsule::table('mod_ixir_mail')->updateOrInsert(['template_id' => $row->id], [
                    'subject' => $row->subject,
                    'message' => $row->message,
                    'plaintext' => (int) $row->plaintext,
                ]);
                Capsule::table('tblemailtemplates')->where('id', $row->id)->update([
                    'subject' => $subject,
                    'message' => $message,
                    'plaintext' => 0,
                ]);
            });
            $done++;
        }
    }
    return ['done' => $done, 'skipped' => $skipped];
}

function ixir_mail_output($vars)
{
    echo '<p>Türkçe yapılan e-postalar aşağıdadır. Metinleri <strong>System Settings &gt; Email Templates</strong> bölümünden değiştirebilirsiniz.</p>';
    echo '<table class="table table-striped"><thead><tr><th>Şablon</th><th>Şu anki başlık</th><th>Durum</th></tr></thead><tbody>';
    foreach (ixir_mail_templates() as $name => $template) {
        $rows = Capsule::table('tblemailtemplates')->where('name', $name)->whereIn('language', ['', 'turkish'])->get(['subject']);
        foreach ($rows as $row) {
            $state = $row->subject === $template[1] ? 'Türkçe' : ($row->subject === $template[0] ? 'İngilizce' : 'Sizin metniniz');
            echo '<tr><td>' . htmlspecialchars($name, ENT_QUOTES, 'UTF-8') . '</td><td>' . htmlspecialchars($row->subject, ENT_QUOTES, 'UTF-8') . '</td><td>' . $state . '</td></tr>';
        }
    }
    echo '</tbody></table>';
}
