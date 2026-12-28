<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_mail_body(array $parts, $greeting = 'Sayın {$client_name},')
{
    $html = $greeting === '' ? '' : '<p>' . $greeting . '</p>' . "\n";
    foreach ($parts as $part) {
        if (is_array($part)) {
            $lines = [];
            foreach ($part as $label => $value) {
                $lines[] = is_int($label) ? $value : '<strong>' . $label . ':</strong> ' . $value . '<br />';
            }
            $html .= '<p>' . implode("\n", $lines) . '</p>' . "\n";
        } elseif ($part !== '' && ($part[0] === '<' || $part[0] === '{')) {
            $html .= $part . "\n";
        } else {
            $html .= '<p>' . $part . '</p>' . "\n";
        }
    }
    return $html . '<p>{$signature}</p>';
}

function ixir_mail_templates()
{
    $link = function ($url, $text) {
        return '<a href="' . $url . '">' . $text . '</a>';
    };
    $panel = 'Müşteri panelinize buradan giriş yapabilirsiniz: {$whmcs_link}';
    $invoiceLink = 'Faturanızı görüntülemek ve ödemek için: {$invoice_link}';
    $sslHelp = 'SSL sertifikanızla ilgili yardım için destek talebi oluşturabilirsiniz.';
    $invoice = [
        'Fatura No' => '{$invoice_num}',
        'Fatura Tarihi' => '{$invoice_date_created}',
        'Son Ödeme Tarihi' => '{$invoice_date_due}',
        'Tutar' => '{$invoice_total}',
    ];
    $overdue = [
        'Fatura No' => '{$invoice_num}',
        'Fatura Tarihi' => '{$invoice_date_created}',
        'Son Ödeme Tarihi' => '{$invoice_date_due}',
        'Kalan Tutar' => '{$invoice_balance}',
        'Ödeme Yöntemi' => '{$invoice_payment_method}',
    ];
    $receipt = [
        'Ödenen Tutar' => '{$invoice_last_payment_amount}',
        'İşlem No' => '{$invoice_last_payment_transid}',
        'Toplam Ödenen' => '{$invoice_amount_paid}',
        'Kalan Tutar' => '{$invoice_balance}',
    ];
    $ssl = [
        'Sertifika' => '{$service_product_name}',
        'Alan Adı' => '{$service_domain}',
        'Kayıt Tarihi' => '{$service_reg_date}',
        'Sonraki Ödeme Tarihi' => '{$service_next_due_date}',
    ];

    return [
        'Order Confirmation' => ['Order Confirmation', 'Sipariş Onayı', ixir_mail_body([
            'Siparişinizi aldık, en kısa sürede işleme alacağız. Sipariş bilgileriniz aşağıdadır.',
            ['Sipariş No' => '{if isset($order_number)}{$order_number}{/if}'],
            '<p>{if isset($order_details)}{$order_details}{/if}</p>',
            'Hizmetiniz hazır olduğunda size ayrıca e-posta göndereceğiz. Bu siparişle ilgili bize ulaşırken lütfen sipariş numaranızı belirtin.',
        ])],
        'Invoice Created' => ['Customer Invoice', 'Müşteri Faturası', ixir_mail_body([
            '{$invoice_date_created} tarihinde adınıza yeni bir fatura oluşturuldu.',
            $invoice + ['Ödeme Yöntemi' => '{$invoice_payment_method}'],
            '<p><strong>Fatura Kalemleri</strong></p>',
            '<p>{$invoice_html_contents}</p>',
            $invoiceLink,
        ])],
        'Credit Card Invoice Created' => ['Invoice Generated', 'Ön Faturanız Oluşturulmuştur', ixir_mail_body([
            '{$invoice_date_created} tarihinde adınıza yeni bir ön fatura oluşturuldu.',
            $invoice,
            '<p><strong>Fatura Kalemleri</strong></p>',
            '<p>{$invoice_html_contents}</p>',
            '<p>{if $invoice_auto_capture_available}Ödemeniz {$invoice_next_payment_attempt_date} tarihinde kayıtlı ödeme yönteminizden ({$invoice_pay_method_display_name}) alınacaktır. Farklı bir yöntemle ödemek için: {$invoice_link}{else}Faturanızı ödemek için: {$invoice_link}{/if}</p>',
        ])],
        'Invoice Modified' => ['Invoice #{$invoice_num} Updated', 'Fatura #{$invoice_num} Güncellendi', ixir_mail_body([
            '{$invoice_date_created} tarihli {$invoice_num} numaralı faturanız güncellendi.',
            $overdue,
            '<p><strong>Fatura Kalemleri</strong></p>',
            '<p>{$invoice_html_contents}</p>',
            $invoiceLink,
        ])],
        'Invoice Payment Confirmation' => ['Invoice Payment Confirmation', 'Fatura Ödeme Bilgileriniz', ixir_mail_body([
            '{$invoice_date_created} tarihli {$invoice_num} numaralı faturanızın ödemesini aldık. Teşekkür ederiz.',
            '<p>{$invoice_html_contents}</p>',
            $receipt,
            'Fatura geçmişinizi müşteri panelinizden görebilirsiniz.',
        ])],
        'Credit Card Payment Confirmation' => ['Credit Card Payment Confirmation', 'Fatura Ödeme Bilgileriniz', ixir_mail_body([
            '{$invoice_date_created} tarihli {$invoice_num} numaralı faturanızın ödemesini aldık. Teşekkür ederiz.',
            '<p>{$invoice_html_contents}</p>',
            $receipt + ['Ödeme Yöntemi' => '{$invoice_payment_method} ({$invoice_pay_method_display_name})'],
            'Fatura geçmişinizi müşteri panelinizden görebilirsiniz.',
        ])],
        'Invoice Payment Reminder' => ['Invoice Payment Reminder', 'Fatura Ödeme Hatırlatması', ixir_mail_body([
            '{$invoice_num} numaralı faturanızın son ödeme tarihi {$invoice_date_due}. Hizmetlerinizin kesintiye uğramaması için ödemenizi zamanında yapmanızı rica ederiz.',
            $overdue,
            $invoiceLink,
        ])],
        'Credit Card Payment Due' => ['Invoice Payment Due', 'Fatura Ödeme Hatırlatması', ixir_mail_body([
            '{$invoice_num} numaralı faturanızın ödemesi {$invoice_next_payment_attempt_date} tarihinde yapılmalıdır.',
            $invoice,
            'Hesabınızda kayıtlı bir ödeme yöntemi olmadığı için ödemeyi otomatik alamıyoruz. Ödeme yöntemi eklemek veya faturanızı ödemek için: {$invoice_link}',
        ])],
        'Credit Card Payment Failed' => ['Invoice Payment Failed', 'Fatura Ödemeniz Alınamadı', ixir_mail_body([
            '{$invoice_num} numaralı faturanızın ödemesini almayı denedik, ancak seçili ödeme yönteminizle işlem tamamlanamadı.',
            $invoice,
            'Faturanızı farklı bir yöntemle ödemek için: {$invoice_link}',
        ])],
        'Credit Card Payment Pending' => ['Invoice Payment Pending', 'Fatura Ödemeniz Beklemede', ixir_mail_body([
            '{$invoice_num} numaralı faturanızın ödemesi şu anda beklemede. Ödeme, seçili yönteminizle ({$invoice_pay_method_display_name}) işlenecektir.',
            $invoice,
            'Faturalarınızı müşteri panelinizden takip edebilirsiniz.',
        ])],
        'First Invoice Overdue Notice' => ['First Invoice Overdue Notice', 'Gecikmiş Fatura - 1. Hatırlatma', ixir_mail_body([
            '{$invoice_num} numaralı faturanızın son ödeme tarihi geçti.',
            $overdue,
            $invoiceLink,
            'Ödemenizi yaptıysanız bu e-postayı dikkate almayın.',
        ])],
        'Second Invoice Overdue Notice' => ['Second Invoice Overdue Notice', 'Gecikmiş Fatura - 2. Hatırlatma', ixir_mail_body([
            '{$invoice_num} numaralı faturanız hâlâ ödenmedi. Bu ikinci hatırlatmamızdır.',
            $overdue,
            $invoiceLink,
            'Ödemenizi yaptıysanız bu e-postayı dikkate almayın.',
        ])],
        'Third Invoice Overdue Notice' => ['Third Invoice Overdue Notice', 'Gecikmiş Fatura - Son Hatırlatma', ixir_mail_body([
            '{$invoice_num} numaralı faturanız hâlâ ödenmedi. Bu üçüncü ve son hatırlatmamızdır. Ödeme yapılmazsa hizmetiniz askıya alınacaktır.',
            $overdue,
            $invoiceLink,
            'Ödemenizi yaptıysanız bu e-postayı dikkate almayın.',
        ])],
        'Invoice Refund Confirmation' => ['Invoice Refund Confirmation', 'Fatura İade Onayı', ixir_mail_body([
            '{$invoice_num} numaralı faturanız için {if $invoice_status eq "Refunded"}tam{else}kısmi{/if} iade yapıldı.',
            'İade tutarı {if $invoice_refund_type eq "credit"}hesap bakiyenize eklendi{else}ödeme yaptığınız yönteme gönderildi{/if}.',
            '<p>{$invoice_html_contents}</p>',
            '<p><strong>İade Edilen Tutar:</strong> {$invoice_last_payment_amount}{if $invoice_last_payment_transid}<br /><strong>İşlem No:</strong> {$invoice_last_payment_transid}{/if}</p>',
        ])],
        'Direct Debit Payment Failed' => ['Direct Debit Payment Failed', 'Otomatik Ödemeniz Alınamadı', ixir_mail_body([
            '{$invoice_num} numaralı faturanızın otomatik ödemesi alınamadı.',
            $invoice,
            'Faturanızı elle ödemek için: {$invoice_link}',
        ])],
        'Direct Debit Payment Confirmation' => ['Direct Debit Payment Confirmation', 'Fatura Ödeme Bilgileriniz', ixir_mail_body([
            '{$invoice_num} numaralı faturanızın ödemesi otomatik ödeme ile alındı. Teşekkür ederiz.',
            $invoice,
            'Faturanızı görüntülemek için: {$invoice_link}',
        ])],
        'Direct Debit Payment Pending' => ['Direct Debit Payment Pending', 'Otomatik Ödemeniz Beklemede', ixir_mail_body([
            '{$invoice_num} numaralı faturanız için otomatik ödeme talebi oluşturuldu. Ödeme {$invoice_date_due} tarihinde veya bu tarihe yakın bir günde alınacaktır.',
            $invoice,
            'Faturanızı görüntülemek için: {$invoice_link}',
        ])],
        'Credit Card Expiring Soon' => ['Credit Card Expiring Soon', 'Kredi Kartınızın Süresi Dolmak Üzere', ixir_mail_body([
            'Sonu {$client_cc_number} ile biten {$client_cc_type} kartınızın süresi {$client_cc_expiry} tarihinde doluyor.',
            'Hizmetlerinizin kesintiye uğramaması için kart bilgilerinizi müşteri panelinizden güncelleyin.',
            $panel,
        ])],
        'Domain Registration Confirmation' => ['Domain Registration Confirmation', '{$domain_name} Alan Adınız Tescil Edilmiştir!', ixir_mail_body([
            '{$domain_name} alan adınız başarıyla tescil edildi.',
            [
                'Alan Adı' => '{$domain_name}',
                'Kayıt Tarihi' => '{$domain_reg_date}',
                'Kayıt Süresi (Yıl)' => '{$domain_reg_period}',
                'Tutar' => '{$domain_first_payment_amount}',
                'Sonraki Ödeme Tarihi' => '{$domain_next_due_date}',
            ],
            'Alan adınızı müşteri panelinizden yönetebilirsiniz: {$whmcs_link}',
        ])],
        'Domain Renewal Confirmation' => ['Domain Renewal Confirmation', '{$domain_name} Alan Adınız Yenilenmiştir', ixir_mail_body([
            '{$domain_name} alan adınızın yenileme işlemi tamamlandı.',
            [
                'Alan Adı' => '{$domain_name}',
                'Yenileme Süresi (Yıl)' => '{$domain_reg_period}',
                'Yenileme Ücreti' => '{$domain_recurring_amount}',
                'Sonraki Ödeme Tarihi' => '{$domain_next_due_date}',
            ],
            'Alan adınızı müşteri panelinizden yönetebilirsiniz: {$whmcs_link}',
        ])],
        'Upcoming Domain Renewal Notice' => ['Upcoming Domain Renewal Notice', '{$domain_name} Alan Adınızın Süresi Dolmak Üzere', ixir_mail_body([
            '{$domain_name} alan adınızın süresi dolmak üzere.',
            [
                'Alan Adı' => '{$domain_name}',
                'Bitiş Tarihi' => '{$domain_next_due_date}',
                'Kalan Süre' => '{$domain_days_until_nextdue} gün',
            ],
            'Süresi dolan alan adına bağlı web sitesi ve e-posta hizmetleri çalışmaz. Kesinti yaşamamak için alan adınızı şimdi yenileyin.',
            '<p>' . $link('{$domain_renewal_url}', 'Alan adımı yenile') . ' | ' . $link('{$domains_manage_url}', 'Alan adlarımı yönet') . '</p>',
        ])],
        'Upcoming Free Domain Renewal Notice' => ['Upcoming Domain Renewal Notice', '{$domain_name} Alan Adınızın Süresi Dolmak Üzere', ixir_mail_body([
            '{$domain_name} alan adınızın yenileme tarihi yaklaşıyor.',
            [
                'Alan Adı' => '{$domain_name}',
                'Bitiş Tarihi' => '{$domain_next_due_date}',
                'Kalan Süre' => '{$domain_days_until_nextdue} gün',
            ],
            '{if $autoRenewalDisabled || (!$freeDomainWithService && $freeDomainAutoRenewRequiresProduct)}<p>Süresi dolan alan adına bağlı web sitesi ve e-posta hizmetleri çalışmaz. ' . $link('{$domain_renewal_url}', 'Alan adınızı şimdi yenileyin') . '.</p>{elseif $freeDomainWithService}<p>Bu alan adının yenilemesi hizmetinize dahildir ve otomatik yapılır. Bir işlem yapmanız gerekmez.</p>{else}<p>Bu alan adı otomatik yenilenecektir. Bir işlem yapmanız gerekmez.</p>{/if}',
            '<p>' . $link('{$domains_manage_url}', 'Alan adlarımı yönet') . '</p>',
        ])],
        'Expired Domain Notice' => ['Expired Domain Notice', '{$domain_name} Alan Adınızın Süresi Doldu', ixir_mail_body([
            '{$domain_name} alan adınızın süresi {$domain_days_after_expiry} gün önce doldu.',
            'Bu alan adına bağlı web sitesi ve e-posta hizmetleri çalışmaz. Alan adınızın başkası tarafından alınmaması için en kısa sürede yenileyin.',
            '<p>' . $link('{$whmcs_url}/cart.php?gid=renewals', 'Alan adımı yenile') . '</p>',
        ])],
        'Domain Transfer Initiated' => ['Domain Transfer Initiated', '{$domain_name} Alan Adı Transferiniz Başlatıldı', ixir_mail_body([
            'Alan adı transfer siparişinizi aldık ve transfer işlemini başlattık.',
            [
                'Alan Adı' => '{$domain_name}',
                'Kayıt Süresi (Yıl)' => '{$domain_reg_period}',
                'Transfer Ücreti' => '{$domain_first_payment_amount}',
                'Yenileme Ücreti' => '{$domain_recurring_amount}',
                'Sonraki Ödeme Tarihi' => '{$domain_next_due_date}',
            ],
            $panel,
        ])],
        'Domain Transfer Completed' => ['Transfer Completed for {$domain_name}', '{$domain_name} Alan Adı Transferiniz Tamamlandı', ixir_mail_body([
            '{$domain_name} alan adınızın transferi başarıyla tamamlandı.',
            ['Alan Adı' => '{$domain_name}', 'Sipariş Tarihi' => '{$domain_reg_date}'],
            $panel,
        ])],
        'Domain Transfer Failed' => ['Domain Transfer Failed: {$domain_name}', '{$domain_name} Alan Adı Transferiniz Tamamlanamadı', ixir_mail_body([
            '{$domain_name} alan adınızın transferi tamamlanamadı. Aşağıdaki sorunu giderdikten sonra transferi yeniden başlatmamız için bize ulaşın.',
            ['Alan Adı' => '{$domain_name}', 'Neden' => '{$domain_transfer_failure_reason}'],
            $panel,
        ])],
        'Hosting Account Welcome Email' => ['New Account Information', '{$service_domain} Hosting Hesap Bilgileriniz', ixir_mail_body([
            'Hosting hesabınız hazır. Bu e-postada hesabınızı kullanmak için gereken bilgiler yer alıyor, lütfen saklayın ve kimseyle paylaşmayın.',
            [
                'Hosting Paketi' => '{$service_product_name}',
                'Alan Adı' => '{$service_domain}',
                'İlk Ödeme' => '{$service_first_payment_amount}',
                'Yenileme Ücreti' => '{$service_recurring_amount}',
                'Ödeme Dönemi' => '{$service_billing_cycle}',
                'Sonraki Ödeme Tarihi' => '{$service_next_due_date}',
            ],
            '<p><strong>Giriş Bilgileri</strong></p>',
            [
                'Kullanıcı Adı' => '{$service_username}',
                'Şifre' => '{$service_password}',
                'Kontrol Paneli' => $link('http://{$service_server_ip}:2082/', 'http://{$service_server_ip}:2082/'),
            ],
            '<p><strong>Sunucu Bilgileri</strong></p>',
            ['Sunucu Adı' => '{$service_server_name}', 'Sunucu IP' => '{$service_server_ip}'],
            'Alan adınızı daha önce aldıysanız ad sunucularını (nameserver) aşağıdakilerle değiştirin. Değişikliğin her yerde geçerli olması 48 saati bulabilir.',
            '<p>1. {$service_ns1} ({$service_ns1_ip})<br />2. {$service_ns2} ({$service_ns2_ip}){if $service_ns3}<br />3. {$service_ns3} ({$service_ns3_ip}){/if}{if $service_ns4}<br />4. {$service_ns4} ({$service_ns4_ip}){/if}</p>',
            '<p><strong>Dosya Yükleme (FTP)</strong></p>',
            ['Geçici FTP Adresi' => '{$service_server_ip}', 'FTP Adresi' => '{$service_domain}'],
            '<p><strong>E-Posta Ayarları</strong></p>',
            [
                'Gelen Sunucu (POP3)' => 'mail.{$service_domain}',
                'Giden Sunucu (SMTP)' => 'mail.{$service_domain}',
                'Kullanıcı Adı' => 'E-posta adresinizin tamamı',
                'Şifre' => 'Kontrol panelinde belirlediğiniz şifre',
            ],
            'Bizi tercih ettiğiniz için teşekkür ederiz.',
        ])],
        'Reseller Account Welcome Email' => ['Reseller Account Information', '{$service_domain} Reseller Hesap Bilgileriniz', ixir_mail_body([
            'Reseller hosting hesabınız hazır. Aşağıdaki kullanıcı adı ve şifre hem cPanel hem de WHM için geçerlidir. Lütfen saklayın ve kimseyle paylaşmayın.',
            [
                'Paket' => '{$service_product_name}',
                'Alan Adı' => '{$service_domain}',
                'Kullanıcı Adı' => '{$service_username}',
                'Şifre' => '{$service_password}',
                'Kontrol Paneli (cPanel)' => $link('http://{$service_server_ip}:2082/', 'http://{$service_server_ip}:2082/'),
                'Hesap Yönetimi (WHM)' => $link('http://{$service_server_ip}:2086/', 'http://{$service_server_ip}:2086/'),
            ],
            'Müşteri hesabı açmadan önce WHM içinde "Add a Package" ile paket oluşturun, ardından "Create a New Account" ile hesabı açın.',
            'Bizi tercih ettiğiniz için teşekkür ederiz.',
        ])],
        'Dedicated/VPS Server Welcome Email' => ['New Dedicated Server Information', 'Yeni Sunucu Bilgileriniz', ixir_mail_body([
            'Sipariş ettiğiniz sunucu kuruldu ve kullanıma hazır. Lütfen bu bilgileri saklayın ve kimseyle paylaşmayın.',
            [
                'Sunucu' => '{$service_product_name}',
                'Sunucu Adı' => '{$service_domain}',
                'Ana IP' => '{$service_dedicated_ip}',
                'Diğer IP Adresleri' => '{$service_assigned_ips}',
                'Şifre' => '{$service_password}',
                'Birincil DNS' => '{$service_ns1}',
                'İkincil DNS' => '{$service_ns2}',
            ],
            'Güvenliğiniz için ilk girişten sonra şifrenizi değiştirin.',
            $panel,
        ])],
        'Other Product/Service Welcome Email' => ['New Product Information', '{$service_product_name} Hizmetiniz Aktif Edildi', ixir_mail_body([
            '{$service_product_name} siparişiniz aktif edildi.',
            [
                'Hizmet' => '{$service_product_name}',
                'Ödeme Yöntemi' => '{$service_payment_method}',
                'Tutar' => '{$service_recurring_amount}',
                'Ödeme Dönemi' => '{$service_billing_cycle}',
                'Sonraki Ödeme Tarihi' => '{$service_next_due_date}',
            ],
            'Bizi tercih ettiğiniz için teşekkür ederiz.',
        ])],
        'Service Suspension Notification' => ['Service Suspension Notification', 'Hizmetiniz Askıya Alındı', ixir_mail_body([
            'Hizmetiniz askıya alındı.',
            '<p><strong>Hizmet:</strong> {$service_product_name}<br />{if $service_domain}<strong>Alan Adı:</strong> {$service_domain}<br />{/if}<strong>Tutar:</strong> {$service_recurring_amount}<br /><strong>Son Ödeme Tarihi:</strong> {$service_next_due_date}<br /><strong>Neden:</strong> {$service_suspension_reason}</p>',
            'Hizmetinizin yeniden açılması için lütfen en kısa sürede bizimle iletişime geçin.',
        ])],
        'Service Unsuspension Notification' => ['Service Unsuspension Notification', 'Hizmetiniz Yeniden Aktif Edildi', ixir_mail_body([
            'Hizmetiniz yeniden aktif edildi.',
            '<p><strong>Hizmet:</strong> {$service_product_name}<br />{if $service_domain}<strong>Alan Adı:</strong> {$service_domain}<br />{/if}<strong>Tutar:</strong> {$service_recurring_amount}<br /><strong>Sonraki Ödeme Tarihi:</strong> {$service_next_due_date}</p>',
        ])],
        'Cancellation Request Confirmation' => ['Cancellation Request Confirmation', 'İptal Talebiniz Alındı', ixir_mail_body([
            'Aşağıdaki hizmet için iptal talebinizi aldık.',
            ['Hizmet' => '{$service_product_name}', 'Alan Adı' => '{$service_domain}'],
            '<p>{if $service_is_immediate_cancellation}Hizmetiniz 24 saat içinde sonlandırılacaktır.{else}Hizmetiniz mevcut ödeme döneminin sonunda, {$service_next_due_date} tarihinde iptal edilecektir.{/if}</p>',
            'Bizi tercih ettiğiniz için teşekkür ederiz.',
        ])],
        'Upgrade Order Cancelled' => ['Pending Upgrade Order Cancelled', 'Bekleyen Yükseltme Siparişiniz İptal Edildi', ixir_mail_body([
            '<p>{$service_product_name}{if $service_domain} ({$service_domain}){/if} hizmetiniz için bugün yenileme faturası oluşturuldu. Bu nedenle bekleyen yükseltme siparişiniz iptal edildi.</p>',
            'Yükseltmeye devam etmek isterseniz önce yenileme faturanızı ödeyin, ardından yükseltmeyi yeniden sipariş edip yalnızca aradaki farkı ödeyin.',
        ])],
        'SSL Certificate Configuration Required' => ['SSL Certificate Configuration Required', 'SSL Sertifikanızı Yapılandırın', ixir_mail_body([
            'SSL sertifikası siparişiniz için teşekkür ederiz. Sertifikanızı kullanmadan önce aşağıdaki adresten yapılandırmanız gerekir.',
            '<p>{$ssl_configuration_link}</p>',
            $sslHelp,
        ])],
        'SSL Certificate Issued' => ['Your SSL certificate is now ready for installation!', 'SSL Sertifikanız Kuruluma Hazır', ixir_mail_body([
            'SSL sertifikanız hazır. Sertifikayı otomatik kuramadığımız için kurulumu sizin yapmanız gerekiyor.',
            $ssl,
            'Sertifikanızı yönetmek için: {$certificate_manage_link}',
            $sslHelp,
        ])],
        'SSL Certificate Installed' => ['Your website is now secured with SSL!', 'Web Siteniz Artık SSL ile Korunuyor', ixir_mail_body([
            'SSL sertifikanız kuruldu ve web siteniz artık güvenli. Bir işlem yapmanız gerekmez.',
            $ssl,
            'Sertifikanızı yönetmek için: {$certificate_manage_link}',
            $sslHelp,
        ])],
        'SSL Certificate Multi-Year Reissue Due' => ['[Action Required] Your SSL certificate is due for reissuance', '[İşlem Gerekli] SSL Sertifikanız Yeniden Düzenlenmeli', ixir_mail_body([
            'Çok yıllık SSL sertifikanızın mevcut dönemi bitmek üzere.',
            $ssl,
            '<p>Çok yıllık sertifikaların belirli aralıklarla yeniden düzenlenmesi gerekir. {if $noSupport}Sertifikanız otomatik yeniden düzenlemeyi desteklemiyor{else}Otomatik yeniden düzenleme isteği başarısız oldu{/if}, bu yüzden işlemi sizin başlatmanız gerekiyor.</p>',
            'Sertifikanızı yönetmek için: {$certificate_manage_link}',
            $sslHelp,
        ])],
        'SSL Certificate Validation Manual Intervention' => ['[Action Required] SSL Certificate Validation', '[İşlem Gerekli] SSL Sertifikası Doğrulama', ixir_mail_body([
            'SSL sertifikası siparişinizin doğrulamasını otomatik tamamlayamadık. Aşağıdaki adımı sizin yapmanız gerekiyor.',
            $ssl,
            '{if $file_validation}<p><strong>Doğrulama Yöntemi: HTTP Dosyası</strong></p><p>Hosting hesabınızın ana dizininde şu dosyayı oluşturun:</p><p><strong>Dosya Yolu/Adı:</strong> {$file_name}<br /><strong>Dosya İçeriği:</strong> {$validation_contents}</p>{elseif $dns_validation}<p><strong>Doğrulama Yöntemi: DNS</strong></p><p>Alan adınızın DNS ayarlarına şu kaydı ekleyin:</p><p><strong>Kayıt Türü:</strong> TXT<br /><strong>Kayıt İçeriği:</strong> {$validation_contents}</p>{/if}',
            'Bu adımı tamamladığınızda sistemimiz bunu algılar ve siparişinizi işlemeye devam eder.',
            $sslHelp,
        ])],
        'Support Ticket Opened' => ['New Support Ticket Opened', 'Yeni Destek Talebi Açıldı', ixir_mail_body([
            'Destek talebinizi aldık. Yanıt verdiğimizde size e-posta ile haber vereceğiz.',
            ['Konu' => '{$ticket_subject}', 'Öncelik' => '{$ticket_priority}', 'Durum' => '{$ticket_status}'],
            'Talebinizi görüntülemek için: {$ticket_link}',
        ])],
        'Support Ticket Reply' => ['Support Ticket Response', 'Destek Talebiniz Yanıtlandı', '<p>{$ticket_message}</p>' . "\n" . '<p>----------------------------------------------<br /><strong>Talep No:</strong> #{$ticket_id}<br /><strong>Konu:</strong> {$ticket_subject}<br /><strong>Durum:</strong> {$ticket_status}<br /><strong>Talebi Görüntüle:</strong> {$ticket_link}<br />----------------------------------------------</p>'],
        'Support Ticket Auto Close Notification' => ['Support Ticket Resolved', 'Destek Talebiniz Kapatıldı', ixir_mail_body([
            '{$ticket_auto_close_time} saatten uzun süredir yanıt alamadığımız için #{$ticket_id} numaralı destek talebinizi kapattık.',
            ['Konu' => '{$ticket_subject}', 'Departman' => '{$ticket_department}'],
            'Başka bir sorunuz varsa bu e-postayı yanıtlayarak talebinizi yeniden açabilirsiniz.',
        ])],
        'Support Ticket Feedback Request' => ['Your Feedback is Requested for Ticket #{$ticket_id}', 'Destek Talebi #{$ticket_id} İçin Görüşünüzü Bekliyoruz', ixir_mail_body([
            'Destek talebiniz tamamlandı. Aldığınız hizmeti değerlendirmek için bir dakikanızı ayırırsanız seviniriz.',
            '<p>' . $link('{$ticket_url}&feedback=1', 'Destek hizmetini değerlendir') . '</p>',
        ], 'Merhaba,')],
        'Clients Only Bounce Message' => ['Support Ticket Not Opened', 'Destek Talebiniz Açılamadı', ixir_mail_body([
            'E-postanız kayıtlı bir müşteri adresinden gelmediği için destek talebi açılamadı. Lütfen müşteri panelinize giriş yaptığınız e-posta adresinden yazın.',
        ])],
        'Replies Only Bounce Message' => ['Online Submission Required', 'Destek Talebinizi Site Üzerinden Oluşturun', ixir_mail_body([
            'Yeni destek talepleri e-posta ile açılamıyor. Lütfen talebinizi site üzerinden oluşturun.',
            '<p>' . $link('{$whmcs_url}/submitticket.php', 'Destek talebi oluştur') . '</p>',
        ])],
        'Closed Ticket Bounce Message' => ['Closed Ticket Bounce Message', 'Destek Talebi Kapalı', ixir_mail_body([
            'Yanıt verdiğiniz destek talebi kapatıldığı için e-postanız işleme alınamadı.',
            '<p>{if $client_id}Talebi müşteri panelinizden yeniden açabilirsiniz: {$ticket_link}{else}' . $link('{$whmcs_url}/submitticket.php', 'Yeni destek talebi oluştur') . '{/if}</p>',
        ])],
        'Client Signup Email' => ['Welcome', 'Hoş Geldiniz', ixir_mail_body([
            '{$companyname} hesabınız oluşturuldu, aramıza hoş geldiniz.',
            'Müşteri panelinize üye olurken kullandığınız e-posta adresi ve şifreyle giriş yapabilirsiniz: {$whmcs_link}',
            '<p>Yardıma ihtiyacınız olursa ' . $link('{$whmcs_url}/submitticket.php', 'destek talebi oluşturabilirsiniz') . '.</p>',
            '<p><small>Bu hesabı siz oluşturmadıysanız lütfen bizimle iletişime geçin.</small></p>',
        ], 'Sayın {$client_first_name},')],
        'Unsubscribe Confirmation' => ['Unsubscribe Confirmation', 'Abonelik İptal Onayı', ixir_mail_body([
            'E-posta adresinizi bülten listemizden çıkardık. Fikriniz değişirse müşteri panelinizdeki bilgilerim sayfasından yeniden abone olabilirsiniz.',
            '<p>' . $link('{$whmcs_url}/clientarea.php?action=details', 'Bilgilerim') . '</p>',
        ])],
        'Quote Delivery with PDF' => ['Quote #{$quote_number} - {$quote_subject}', 'Teklif #{$quote_number} - {$quote_subject}', ixir_mail_body([
            '{$quote_subject} için istediğiniz teklif hazır. Teklif {$quote_valid_until} tarihine kadar geçerlidir.',
            '<p>{if $client_id}Teklifi görüntülemek için: {$quote_link}<br />{/if}Sorularınız için bu e-postayı yanıtlayabilirsiniz.</p>',
        ])],
        'Quote Accepted' => ['Quote #{$quote_number} Accepted - {$quote_subject}', 'Teklif #{$quote_number} Kabul Edildi - {$quote_subject}', ixir_mail_body([
            '{$quote_date_created} tarihli teklifi kabul ettiğinizi onaylıyoruz. Teşekkür ederiz.',
        ])],
        'Affiliate Monthly Referrals Report' => ['Affiliate Monthly Referrals Report', 'Aylık Satış Ortaklığı Raporunuz', ixir_mail_body([
            'Bu ayki satış ortaklığı raporunuz aşağıdadır.',
            [
                'Toplam Ziyaretçi' => '{$affiliate_total_visits}',
                'Mevcut Kazanç' => '{$affiliate_balance}',
                'Çekilen Tutar' => '{$affiliate_withdrawn}',
            ],
            '<p><strong>Bu Ayki Yeni Kayıtlar</strong></p>',
            '<p>{$affiliate_referrals_table}</p>',
            'Ortaklık bağlantınız: {$affiliate_referral_url}',
        ])],
        'Email Address Verification' => ['Email Address Verification', 'E-Posta Adresinizi Doğrulayın', ixir_mail_body([
            '{$company_name} ailesine hoş geldiniz. E-posta adresinizi doğrulamak için aşağıdaki bağlantıya tıklayın.',
            '<p>' . $link('{if isset($verification_url)}{$verification_url}{/if}', 'E-posta adresimi doğrula') . '</p>',
            'Bağlantı çalışmazsa şu adresi tarayıcınıza yapıştırın:<br />{if isset($verification_url)}{$verification_url}{/if}',
            'Bağlantı 60 dakika geçerlidir. Süresi dolduysa müşteri panelinizden yenisini isteyebilirsiniz.',
        ], 'Merhaba,')],
        'Password Reset Validation' => ['Password Reset Validation', 'Şifre Sıfırlama Talebiniz', ixir_mail_body([
            'Şifrenizi sıfırlamak için aşağıdaki bağlantıya tıklayın.',
            '<p>' . $link('{if isset($reset_password_url)}{$reset_password_url}{/if}', 'Şifremi sıfırla') . '</p>',
            'Bağlantı çalışmazsa şu adresi tarayıcınıza yapıştırın:<br />{if isset($reset_password_url)}{$reset_password_url}{/if}',
            'Bu talebi siz yapmadıysanız e-postayı dikkate almayın. Bağlantı 2 saat geçerlidir.',
        ], 'Merhaba,')],
        'Password Reset Confirmation' => ['Your password has been reset', 'Şifreniz Sıfırlandı', ixir_mail_body([
            'Şifreniz başarıyla sıfırlandı.',
            '<p>Bu işlemi siz yapmadıysanız lütfen hemen ' . $link('{$whmcs_url}', 'bizimle iletişime geçin') . '.</p>',
        ], 'Merhaba,')],
        'User Identity Verification' => ['Identity Verification Required', 'Kimlik Doğrulaması Gerekli', ixir_mail_body([
            '{$company_name} üzerindeki {$user_email} hesabınız için ek kimlik doğrulaması gerekiyor.',
            'Müşteri panelinize giriş yapıp belge gönderme butonuna tıklayın ve adımları izleyin. Hesabınızda aksama yaşamamak için lütfen bu işlemi tamamlayın.',
            '<p>' . $link('{$whmcs_url}', 'Müşteri paneline git') . '</p>',
        ], 'Sayın {$user_first_name},')],
        'Account Access Invitation' => ['{if $invite_sent_by_admin}An agent of {$company_name} has sent you an invite{else}{$invite_sender_name} has invited you to their account{/if}', '{if $invite_sent_by_admin}{$company_name} size bir davet gönderdi{else}{$invite_sender_name} sizi hesabına davet etti{/if}', ixir_mail_body([
            '<p>{if $invite_sent_by_admin}{$company_name} yetkilisi{else}{$invite_sender_name}{/if}, {$company_name} üzerindeki {$invite_account_name} hesabı için size erişim verdi.</p>',
            '<p>' . $link('{$invite_accept_url}', 'Daveti kabul et') . '</p>',
            'Davet 7 gün geçerlidir. Süresi dolarsa hesap yöneticisinden yeni davet isteyebilirsiniz.',
        ], 'Merhaba,')],
    ];
}
