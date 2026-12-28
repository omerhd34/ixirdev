<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_email_title_map()
{
    return [
        'Order Confirmation' => 'Sipariş Onayı',
        'Customer Invoice' => 'Müşteri Faturası',
        'Invoice Generated' => 'Ön Faturanız Oluşturulmuştur',
        'Invoice Payment Confirmation' => 'Fatura Ödeme Bilgileriniz',
        'Invoice Payment Reminder' => 'Fatura Ödeme Hatırlatması',
        'Invoice Payment Due' => 'Fatura Ödeme Zamanı',
        'Invoice Payment Failed' => 'Fatura Ödemesi Başarısız',
        'Invoice Payment Pending' => 'Fatura Ödemesi Beklemede',
        'Invoice Refund Confirmation' => 'Fatura İade Onayı',
        'First Invoice Overdue Notice' => 'Gecikmiş Fatura - 1. Hatırlatma',
        'Second Invoice Overdue Notice' => 'Gecikmiş Fatura - 2. Hatırlatma',
        'Third Invoice Overdue Notice' => 'Gecikmiş Fatura - 3. Hatırlatma',
        'Credit Card Payment Confirmation' => 'Fatura Ödeme Bilgileriniz',
        'Credit Card Expiring Soon' => 'Kredi Kartınızın Süresi Dolmak Üzere',
        'Direct Debit Payment Failed' => 'Otomatik Ödeme Başarısız',
        'Direct Debit Payment Confirmation' => 'Otomatik Ödeme Onayı',
        'Direct Debit Payment Pending' => 'Otomatik Ödeme Beklemede',
        'New Account Information' => 'Hosting Hesap Bilgileriniz',
        'Reseller Account Information' => 'Reseller Hesap Bilgileriniz',
        'New Dedicated Server Information' => 'Yeni Sunucu Bilgileriniz',
        'New Product Information' => 'Yeni Hizmet Bilgileriniz',
        'SHOUTcast New Account Information' => 'SHOUTcast Hesap Bilgileriniz',
        'Service Suspension Notification' => 'Hizmetiniz Askıya Alındı',
        'Service Unsuspension Notification' => 'Hizmetiniz Yeniden Aktif Edildi',
        'Cancellation Request Confirmation' => 'İptal Talebi Onayı',
        'Pending Upgrade Order Cancelled' => 'Bekleyen Yükseltme Siparişi İptal Edildi',
        'Domain Registration Confirmation' => 'Alan Adınız Tescil Edilmiştir!',
        'Domain Transfer Initiated' => 'Alan Adı Transferi Başlatıldı',
        'Domain Renewal Confirmation' => 'Alan Adı Yenileme Onayı',
        'Upcoming Domain Renewal Notice' => 'Alan Adınızın Süresi Dolmak Üzere',
        'Expired Domain Notice' => 'Alan Adınızın Süresi Doldu',
        'New Support Ticket Opened' => 'Yeni Destek Talebi Açıldı',
        'Support Ticket Response' => 'Destek Talebiniz Yanıtlandı',
        'Support Ticket Not Opened' => 'Destek Talebi Açılamadı',
        'Support Ticket Resolved' => 'Destek Talebiniz Çözüldü',
        'Closed Ticket Bounce Message' => 'Destek Talebi Kapalı',
        'Online Submission Required' => 'Talebinizi Site Üzerinden Oluşturun',
        'Affiliate Monthly Referrals Report' => 'Aylık Satış Ortaklığı Raporu',
        'Welcome' => 'Hoş Geldiniz',
        'Unsubscribe Confirmation' => 'Abonelik İptal Onayı',
        'Email Address Verification' => 'E-Posta Adresi Doğrulama',
        'Confirm Your Registration' => 'Kaydınızı Onaylayın',
        'Password Reset Validation' => 'Şifre Sıfırlama Talebi',
        'Your password has been reset' => 'Şifreniz Sıfırlandı',
        'Identity Verification Required' => 'Kimlik Doğrulama Gerekli',
        'Notification Message' => 'Bildirim',
        'SSL Certificate Configuration Required' => 'SSL Sertifikası Yapılandırması Gerekli',
        '[Action Required] Your SSL certificate is due for reissuance' => '[İşlem Gerekli] SSL Sertifikanızın Yeniden Düzenlenmesi Gerekiyor',
        '[Action Required] SSL Certificate Validation' => '[İşlem Gerekli] SSL Sertifikası Doğrulama',
        'Your website is now secured with SSL!' => 'Web Siteniz Artık SSL ile Korunuyor',
        'Your SSL certificate is now ready for installation!' => 'SSL Sertifikanız Kuruluma Hazır',
        'Your new professional email' => 'Yeni Kurumsal E-Postanız',
        'Welcome to Spam Free Email' => 'Spam Korumalı E-Postaya Hoş Geldiniz',
        'Welcome to Your New Website Builder' => 'Yeni Web Sitesi Oluşturucunuza Hoş Geldiniz',
        'Welcome to WordPress' => 'WordPress\'e Hoş Geldiniz',
    ];
}

function ixir_email_title($subject)
{
    static $map = null;
    if ($map === null) {
        $map = array_change_key_case(ixir_email_title_map(), CASE_LOWER);
    }

    $subject = trim((string) $subject);
    $key = strtolower($subject);
    if (isset($map[$key])) {
        return $map[$key];
    }

    if (preg_match('/^\[Ticket ID: ([^\]]+)\]\s*(.*)$/isu', $subject, $match)) {
        return '[Talep No: ' . $match[1] . '] ' . ixir_email_title($match[2]);
    }

    $patterns = [
        '/^Quote #(\S+) Accepted - (.+)$/isu' => 'Teklif #$1 Kabul Edildi - $2',
        '/^Quote #(\S+) - (.+)$/isu' => 'Teklif #$1 - $2',
        '/^Invoice #(\S+) Updated$/iu' => 'Fatura #$1 Güncellendi',
        '/^Domain Transfer Failed: (.+)$/iu' => 'Alan Adı Transferi Başarısız: $1',
        '/^Transfer Completed for (.+)$/iu' => 'Alan Adı Transferi Tamamlandı: $1',
        '/^Your Feedback is Requested for Ticket #(.+)$/iu' => 'Destek Talebi #$1 İçin Görüşünüzü Bekliyoruz',
        '/^(.+) has invited you to their account$/iu' => '$1 sizi hesabına davet etti',
    ];
    foreach ($patterns as $pattern => $title) {
        $result = preg_replace($pattern, $title, $subject, 1, $count);
        if ($count) {
            return $result;
        }
    }

    return $subject;
}

add_hook('ClientAreaPage', 1, function ($vars) {
    $template = (string) ($vars['templatefile'] ?? '');

    if ($template === 'clientareaemails') {
        $titles = [];
        foreach ((array) ($vars['emails'] ?? []) as $email) {
            if (is_array($email) && isset($email['id'], $email['subject'])) {
                $titles[$email['id']] = ixir_email_title($email['subject']);
            }
        }
        return ['ixirEmailTitles' => $titles];
    }

    if ($template === 'viewemail' && !empty($vars['subject'])) {
        return ['ixirEmailTitle' => ixir_email_title($vars['subject'])];
    }

    return [];
});
