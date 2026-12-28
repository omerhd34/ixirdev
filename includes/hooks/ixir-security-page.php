<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

add_hook('ClientAreaPage', 1, function ($vars) {
    if (($vars['templatefile'] ?? '') !== 'user-security') {
        return [];
    }

    $out = [];

    if (function_exists('ixir_ensure_security_questions')) {
        $out['ixirSecurityQuestions'] = ixir_ensure_security_questions();
    }

    // Oturumdaki seçili müşteri hesabı; kullanıcı kimliğiyle karıştırılmamalı.
    $clientId = (int) ($_SESSION['uid'] ?? 0);
    if ($clientId <= 0) {
        return $out;
    }

    if (function_exists('ixir_dashboard_can') && ixir_dashboard_can('profile')) {
        try {
            $allowSso = \WHMCS\Database\Capsule::table('tblclients')->where('id', $clientId)->value('allow_sso');
            if ($allowSso !== null) {
                $out['ixirSsoAvailable'] = true;
                $out['ixirSsoEnabled'] = (bool) $allowSso;
            }
        } catch (\Throwable $e) {
        }
    }

    if (empty($vars['clientsstats']) && function_exists('getClientsStats')) {
        try {
            $out['clientsstats'] = getClientsStats($clientId);
        } catch (\Throwable $e) {
        }
    }

    return $out;
});
