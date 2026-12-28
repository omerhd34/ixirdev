<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

use WHMCS\Database\Capsule;

function ixir_mail_login_notice($user)
{
    if (!empty($_SESSION['adminid']) || empty($user->id)) {
        return;
    }

    $enabled = Capsule::table('tbladdonmodules')->where('module', 'ixir_mail')->where('setting', 'giris')->value('value');
    if ($enabled !== null && $enabled !== 'on') {
        return;
    }

    $clientId = (int) Capsule::table('tblusers_clients')
        ->where('auth_user_id', (int) $user->id)
        ->where('owner', 1)
        ->orderBy('client_id')
        ->value('client_id');
    if ($clientId <= 0) {
        return;
    }

    $ip = class_exists('\WHMCS\Utility\Environment\CurrentRequest')
        ? (string) \WHMCS\Utility\Environment\CurrentRequest::getIP()
        : (string) ($_SERVER['REMOTE_ADDR'] ?? '');
    if (!filter_var($ip, FILTER_VALIDATE_IP)) {
        return;
    }

    $message = '<p>Sayın {$client_name},</p>'
        . '<p>Hesabınıza giriş yapıldı.</p>'
        . '<p><strong>Tarih:</strong> ' . date('d/m/Y H:i') . '<br /><strong>IP Adresi:</strong> ' . $ip . '</p>'
        . '<p>Bu girişi siz yapmadıysanız hemen şifrenizi değiştirin ve bizimle iletişime geçin.</p>'
        . '<p>{$signature}</p>';

    localAPI('SendEmail', [
        'id' => $clientId,
        'customtype' => 'general',
        'customsubject' => 'Hesabınıza Giriş Yapıldı ' . $ip,
        'custommessage' => $message,
    ]);
}

add_hook('UserLogin', 1, function ($vars) {
    try {
        ixir_mail_login_notice($vars['user'] ?? null);
    } catch (\Throwable $e) {
        logActivity('Giriş bildirimi gönderilemedi: ' . $e->getMessage());
    }
});
