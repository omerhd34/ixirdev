<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_email_labels()
{
    return [
        'Order Number' => 'Sipariş No',
        'Order Date' => 'Sipariş Tarihi',
        'Invoice' => 'Fatura No',
        'Invoice No' => 'Fatura No',
        'Invoice Date' => 'Fatura Tarihi',
        'Invoice Items' => 'Fatura Kalemleri',
        'Amount' => 'Tutar',
        'Amount Due' => 'Ödenecek Tutar',
        'Balance Due' => 'Kalan Tutar',
        'Remaining Balance' => 'Kalan Tutar',
        'Total Paid' => 'Toplam Ödenen',
        'Amount Refunded' => 'İade Edilen Tutar',
        'Amount Withdrawn' => 'Çekilen Tutar',
        'Transaction #' => 'İşlem No',
        'Due Date' => 'Son Ödeme Tarihi',
        'Next Due Date' => 'Sonraki Ödeme Tarihi',
        'Payment Method' => 'Ödeme Yöntemi',
        'Pay Method' => 'Ödeme Yöntemi',
        'Your payment method is' => 'Ödeme yönteminiz',
        'Status' => 'Durum',
        'Hosting Package' => 'Hosting Paketi',
        'Product/Service' => 'Ürün / Hizmet',
        'Certificate Product' => 'Sertifika',
        'Domain' => 'Alan Adı',
        'Domain Name' => 'Alan Adı',
        'First Payment Amount' => 'İlk Ödeme Tutarı',
        'Recurring Amount' => 'Yinelenen Tutar',
        'Billing Cycle' => 'Fatura Dönemi',
        'Username' => 'Kullanıcı Adı',
        'Password' => 'Şifre',
        'Root pass' => 'Root Şifresi',
        'Root Password' => 'Root Şifresi',
        'Control Panel' => 'Kontrol Paneli',
        'Control Panel URL' => 'Kontrol Paneli Adresi',
        'Temporary Control Panel' => 'Geçici Kontrol Paneli',
        'Web Host Manager' => 'Web Host Manager',
        'Server Name' => 'Sunucu Adı',
        'ServerName' => 'Sunucu Adı',
        'Server IP' => 'Sunucu IP Adresi',
        'Main IP' => 'Ana IP Adresi',
        'Main IP Address' => 'Ana IP Adresi',
        'IP address allocation' => 'Tanımlı IP Adresleri',
        'Nameserver 1' => 'Ad Sunucusu 1',
        'Nameserver 2' => 'Ad Sunucusu 2',
        'Nameserver 3' => 'Ad Sunucusu 3',
        'Nameserver 4' => 'Ad Sunucusu 4',
        'Primary DNS' => 'Birincil DNS',
        'Secondary DNS' => 'İkincil DNS',
        'Temporary FTP Hostname' => 'Geçici FTP Adresi',
        'Temporary Webpage URL' => 'Geçici Web Adresi',
        'FTP Hostname' => 'FTP Adresi',
        'Webpage URL' => 'Web Adresi',
        'POP3 Host Address' => 'POP3 Sunucusu',
        'SMTP Host Address' => 'SMTP Sunucusu',
        'Registration Date' => 'Kayıt Tarihi',
        'Registration Period' => 'Kayıt Süresi',
        'Registration Length' => 'Kayıt Süresi',
        'Renewal Length' => 'Yenileme Süresi',
        'Transfer Price' => 'Transfer Ücreti',
        'Renewal Price' => 'Yenileme Ücreti',
        'Failure Reason' => 'Başarısızlık Nedeni',
        'Suspension Reason' => 'Askıya Alınma Nedeni',
        'Subject' => 'Konu',
        'Priority' => 'Öncelik',
        'Department' => 'Departman',
        'Ticket ID' => 'Talep No',
        'Ticket URL' => 'Talep Adresi',
        'Total Visitors Referred' => 'Yönlendirilen Ziyaretçi Sayısı',
        'Current Earnings' => 'Güncel Kazanç',
        'Validation Method' => 'Doğrulama Yöntemi',
        'Filepath/Filename' => 'Dosya Yolu / Adı',
        'File Contents' => 'Dosya İçeriği',
        'Record Type' => 'Kayıt Türü',
        'Record Contents' => 'Kayıt İçeriği',
        'Re' => 'Konu',
        'Alan Adı Kaydı' => 'Alan Adı Kaydı',
        'Fatura Kesim Döngüsü' => 'Fatura Kesim Döngüsü',
    ];
}

function ixir_email_values()
{
    return [
        'banktransfer' => 'Banka Havalesi / EFT',
        'Bank Transfer' => 'Banka Havalesi / EFT',
        'Credit Card' => 'Kredi Kartı',
        'Register' => 'Yeni Kayıt',
        'Paid' => 'Ödendi',
        'Unpaid' => 'Ödenmedi',
        'Overdue' => 'Gecikmiş',
        'Cancelled' => 'İptal Edildi',
        'Refunded' => 'İade Edildi',
        'Payment Pending' => 'Ödeme Bekleniyor',
        'Pending' => 'Beklemede',
        'Active' => 'Aktif',
        'Suspended' => 'Askıda',
        'Expired' => 'Süresi Doldu',
        'Open' => 'Açık',
        'Answered' => 'Yanıtlandı',
        'Customer-Reply' => 'Müşteri Yanıtı',
        'Closed' => 'Kapalı',
        'Low' => 'Düşük',
        'Medium' => 'Orta',
        'High' => 'Yüksek',
        'One Time' => 'Tek Seferlik',
        'Free Account' => 'Ücretsiz',
        'Monthly' => 'Aylık',
        'Quarterly' => '3 Aylık',
        'Semi-Annually' => '6 Aylık',
        'Annually' => 'Yıllık',
        'Biennially' => '2 Yıllık',
        'Triennially' => '3 Yıllık',
        'The email address you are checking email for' => 'Kontrol ettiğiniz e-posta adresi',
        'The FULL email address that you are picking up from (e.g. info@example.com).' => 'E-posta adresinizin tamamı (örneğin info@example.com).',
        'As specified in your control panel' => 'Kontrol panelinizde belirlediğiniz şifre',
        'HTTP File' => 'HTTP Dosyası',
    ];
}

function ixir_email_phrases()
{
    return [
        'Dear {a},' => 'Sayın {a},',
        'Hi {a},' => 'Sayın {a},',
        'visit our website' => 'web sitemiz',
        'log in to your account' => 'müşteri girişi',
        'get support' => 'destek alın',
        'Copyright © {a}, All rights reserved.' => 'Copyright © {a}. Tüm hakları saklıdır.',

        'We have received your order and will be processing it shortly. The details of the order are below:' => 'Siparişinizi aldık, en kısa sürede işleme alacağız. Sipariş bilgileriniz aşağıdadır:',
        'You will receive an email from us shortly once your account has been setup. Please quote your order reference number if you wish to contact us about this order.' => 'Hesabınız hazır olduğunda size ayrıca e-posta göndereceğiz. Bu siparişle ilgili bize ulaşırken lütfen sipariş numaranızı belirtin.',

        'This is a notice that an invoice has been generated on {a}.' => '{a} tarihinde adınıza bir fatura oluşturuldu.',
        'We generated an invoice for you on {a}:' => '{a} tarihinde adınıza bir fatura oluşturuldu:',
        'Invoice #{a}' => 'Fatura No: {a}',
        'Invoice #' => 'Fatura No:',
        'Invoice Items' => 'Fatura Kalemleri',
        'You can login to your client area to view and pay the invoice at {u}' => 'Faturanızı müşteri panelinizden görüntülemek ve ödemek için: {u}',
        'You can login to our client area to view and pay the invoice at {u}' => 'Faturanızı müşteri panelinizden görüntülemek ve ödemek için: {u}',
        'This is a notice that invoice #{a} which was originally generated on {b} has been updated.' => '{b} tarihli {a} numaralı faturanız güncellendi.',
        'This is a payment receipt for Invoice {a} sent on {b}' => '{b} tarihli {a} numaralı faturanızın ödemesini aldık.',
        'This is a payment receipt for Invoice {a} generated on {b}. The payment has been taken automatically via direct debit.' => '{b} tarihli {a} numaralı faturanızın ödemesi otomatik ödemeyle alındı.',
        'You may review your invoice history at any time by logging in to your client area.' => 'Fatura geçmişinizi dilediğiniz zaman müşteri panelinizden görebilirsiniz.',
        'Note: This email will serve as an official receipt for this payment.' => 'Not: Bu e-posta, ödemeniz için resmi makbuz yerine geçer.',
        'Note: This email will serve as an official notification for this payment.' => 'Not: Bu e-posta, bu ödeme için resmi bildirim yerine geçer.',
        'This is a billing reminder that your invoice no. {a} which was generated on {b} is due on {c}.' => '{b} tarihli {a} numaralı faturanızın son ödeme tarihi {c}.',
        'This is a billing notice that your invoice no. {a} which was generated on {b} is now overdue.' => '{b} tarihli {a} numaralı faturanızın ödemesi gecikti.',
        'This is the second billing notice that your invoice no. {a} which was generated on {b} is now overdue.' => 'İkinci hatırlatma: {b} tarihli {a} numaralı faturanızın ödemesi gecikti.',
        'This is the third and final billing notice that your invoice no. {a} which was generated on {b} is now overdue. Failure to make payment will result in account suspension.' => 'Üçüncü ve son hatırlatma: {b} tarihli {a} numaralı faturanızın ödemesi gecikti. Ödeme yapılmazsa hesabınız askıya alınacaktır.',
        'We attempted to process payment for invoice #{a} but your selected payment method failed.' => '{a} numaralı faturanızın ödemesi, seçtiğiniz ödeme yönteminden alınamadı.',
        'You must log in at {u}' => 'Faturanızı ödemek için şu adresten giriş yapın: {u}',
        'and pay your invoice manually. During the payment process, you can also update your account\'s preferred payment method.' => '. Ödeme sırasında kayıtlı ödeme yönteminizi de güncelleyebilirsiniz.',
        'We will process payment using your selected payment method ({a}) on {b}. To pay with a different payment method, log in at {u}' => 'Ödemeniz {b} tarihinde seçtiğiniz ödeme yönteminden ({a}) alınacaktır. Farklı bir yöntemle ödemek için {u}',
        'We will process payment using your selected payment method ({a}).' => 'Ödemeniz, seçtiğiniz ödeme yönteminden ({a}) alınacaktır.',
        'To pay your invoice, log in at {u}' => 'Faturanızı ödemek için {u}',
        '. Click' => ' adresinden giriş yapın, ardından',
        'Pay Now' => 'Öde',
        'and follow the displayed instructions.' => 'butonuna basıp adımları izleyin.',
        'Payment for invoice #{a} is due on {b}.' => '{a} numaralı faturanızın son ödeme tarihi {b}.',
        'We cannot automatically process payment because you do not have a payment method on file. To add a payment method to your account or pay manually, log in at {u}' => 'Kayıtlı ödeme yönteminiz olmadığı için ödemeyi otomatik alamıyoruz. Ödeme yöntemi eklemek veya faturayı kendiniz ödemek için: {u}',
        'Payment is currently pending for invoice #{a}.' => '{a} numaralı faturanızın ödemesi beklemede.',
        'Log in to your account with us to review your current invoices and payment history.' => 'Faturalarınızı ve ödeme geçmişinizi görmek için hesabınıza giriş yapın.',
        'This is a notice that a recent direct debit payment for you failed.' => 'Son otomatik ödemeniz alınamadı.',
        'You now need to login to your client area to pay the invoice manually.' => 'Faturanızı ödemek için müşteri panelinize giriş yapmanız gerekiyor.',
        'This is a notification that a payment has been requested for Invoice {a}. The payment has been taken automatically via direct debit on or around {b}.' => '{a} numaralı faturanız için ödeme talep edildi. Ödeme {b} tarihinde veya o tarihe yakın bir günde otomatik ödemeyle alınır.',
        'This is confirmation that a full refund has been processed for Invoice #{a}' => '{a} numaralı faturanızın tamamı iade edildi.',
        'This is confirmation that a partial refund has been processed for Invoice #{a}' => '{a} numaralı faturanızın bir kısmı iade edildi.',
        'The refund has been credited to your account balance with us.' => 'İade tutarı hesap bakiyenize eklendi.',
        'The refund has been returned via the payment method you originally paid with.' => 'İade, ödemeyi yaptığınız yönteme yapıldı.',
        'This is a notice to inform you that your {a} credit card ending with {b} will be expiring next month on {c}. Please login to update your credit card information as soon as possible and prevent any interruptions in service at {u}' => 'Sonu {b} ile biten {a} kartınızın süresi gelecek ay ({c}) doluyor. Hizmetinizin kesilmemesi için kart bilgilerinizi en kısa sürede güncelleyin: {u}',
        'If you have any questions regarding your account, please open a support ticket from the client area.' => 'Hesabınızla ilgili sorularınız için müşteri panelinden destek talebi oluşturabilirsiniz.',

        'PLEASE READ THIS EMAIL IN FULL AND PRINT IT FOR YOUR RECORDS' => 'LÜTFEN BU E-POSTANIN TAMAMINI OKUYUN VE SAKLAYIN',
        'PLEASE PRINT THIS MESSAGE FOR YOUR RECORDS - PLEASE READ THIS EMAIL IN FULL.' => 'LÜTFEN BU E-POSTANIN TAMAMINI OKUYUN VE SAKLAYIN.',
        'Thank you for your order from us! Your hosting account has now been setup and this email contains all the information you will need in order to begin using your account.' => 'Siparişiniz için teşekkür ederiz! Hosting hesabınız hazır. Hesabınızı kullanmaya başlamak için gereken tüm bilgiler bu e-postadadır.',
        'If you have requested a domain name during sign up, please keep in mind that your domain name will not be visible on the internet instantly. This process is called propagation and can take up to 48 hours. Until your domain has propagated, your website and email will not function, we have provided a temporary url which you may use to view your website and upload files in the meantime.' => 'Kayıt sırasında alan adı aldıysanız, alan adınız internette hemen görünmez. Yayılma denilen bu süreç 48 saate kadar sürebilir. Bu sürede web siteniz ve e-postanız çalışmaz; sitenizi görüntülemek ve dosya yüklemek için aşağıdaki geçici adresi kullanabilirsiniz.',
        'If you have requested a domain name during sign up then this will not be visible on the internet for between 24 and 72 hours. This process is called Propagation. Until your domain has Propagated your website and email will not function, we have provided a temporary url which you may use to view your website and upload files in the meantime.' => 'Kayıt sırasında alan adı aldıysanız, alan adınız 24 ile 72 saat arasında internette görünmez. Bu sürece yayılma denir. Bu sürede web siteniz ve e-postanız çalışmaz; sitenizi görüntülemek ve dosya yüklemek için aşağıdaki geçici adresi kullanabilirsiniz.',
        'New Account Information' => 'Yeni Hesap Bilgileri',
        'New Account Info' => 'Yeni Hesap Bilgileri',
        'Login Details' => 'Giriş Bilgileri',
        'Once your domain has propagated, you may also use {u}' => 'Alan adınız yayıldıktan sonra şu adresi de kullanabilirsiniz: {u}',
        'Once your domain has Propagated' => 'Alan adınız yayıldıktan sonra',
        'Server Information' => 'Sunucu Bilgileri',
        'Server Details' => 'Sunucu Bilgileri',
        'If you are using an existing domain with your new hosting account, you will need to update the nameservers to point to the nameservers listed below.' => 'Yeni hosting hesabınızda mevcut bir alan adı kullanıyorsanız, ad sunucularını aşağıdakilerle değiştirmeniz gerekir.',
        'Uploading Your Website' => 'Web Sitenizi Yükleme',
        'Temporarily you may use one of the addresses given below to manage your web site:' => 'Geçici olarak sitenizi aşağıdaki adreslerden yönetebilirsiniz:',
        'Temporarily you may use one of the addresses given below manage your web site' => 'Geçici olarak sitenizi aşağıdaki adreslerden yönetebilirsiniz',
        'And once your domain has propagated you may use the details below:' => 'Alan adınız yayıldıktan sonra aşağıdaki bilgileri kullanabilirsiniz:',
        'Email Settings' => 'E-Posta Ayarları',
        'Mail settings' => 'E-Posta Ayarları',
        'For email accounts that you setup, you should use the following connection details in your email program:' => 'Oluşturduğunuz e-posta hesapları için e-posta programınızda aşağıdaki bağlantı bilgilerini kullanın:',
        'Thank you for choosing us.' => 'Bizi tercih ettiğiniz için teşekkür ederiz.',
        'The reseller hosting account for {a} has been set up. The username and password below are for both cPanel to manage the website at {b} and WebHostManager to manage your Reseller Account.' => '{a} için reseller hosting hesabınız hazır. Aşağıdaki kullanıcı adı ve şifre hem {b} sitesini yöneteceğiniz cPanel hem de reseller hesabınızı yöneteceğiniz WebHostManager için geçerlidir.',
        'Web Host Manager Quick Start' => 'Web Host Manager Hızlı Başlangıç',
        'To access your Web Host Manager, use the following address:' => 'Web Host Manager\'a girmek için şu adresi kullanın:',
        'must be in the address line to connect to port :2086' => 'ön eki, 2086 portuna bağlanmak için adres satırında bulunmalıdır',
        'Please use the username/password given above.' => 'Lütfen yukarıdaki kullanıcı adı ve şifreyi kullanın.',
        'To Create a New Account' => 'Yeni Hesap Oluşturma',
        'The first thing you need to do is scroll down on the left and click on \'Add Package\' so that you can create your own hosting packages. You cannot install a domain onto your account without first creating packages.' => 'Önce sol menüden "Add Package" seçeneğine tıklayıp kendi hosting paketlerinizi oluşturun. Paket oluşturmadan hesabınıza alan adı ekleyemezsiniz.',
        '1. Click on \'Create a New Account\' from the left hand side menu' => '1. Sol menüden "Create a New Account" seçeneğine tıklayın',
        '2. Put the domain in the \'Domain\' box (no www or http or spaces ? just domainname.com). After putting in the domain, hit TAB and it will automatically create a username. Also, enter a password for the account.' => '2. "Domain" kutusuna alan adını yazın (www, http veya boşluk olmadan, örneğin alanadi.com). Ardından TAB tuşuna basın, kullanıcı adı otomatik oluşur. Hesap için bir şifre de girin.',
        '3. Your package selection should be one that you created earlier' => '3. Daha önce oluşturduğunuz paketlerden birini seçin',
        '4. Then press the create button' => '4. Ardından oluştur butonuna basın',
        'This will give you a confirmation page (you should print this for your records)' => 'Karşınıza bir onay sayfası gelir (bu sayfayı saklamanızı öneririz)',
        'Please do not click on anything that you are not sure what it does. Please do not try to alter the WHM Theme from the selection box - fatal errors may occur.' => 'Ne işe yaradığından emin olmadığınız seçeneklere tıklamayın. WHM temasını değiştirmeyin, ciddi hatalar oluşabilir.',
        'Catch all email with your default email account' => 'Varsayılan e-posta hesabınız',
        'Additional mail accounts that you add' => 'Eklediğiniz diğer e-posta hesapları',
        'If your email client cannot accept a @ symbol, then you may replace this with a backslash .' => 'E-posta programınız @ işaretini kabul etmiyorsa yerine ters eğik çizgi kullanabilirsiniz.',
        'We are pleased to tell you that the server you ordered has now been set up and is operational.' => 'Sipariş ettiğiniz sunucu kuruldu ve kullanıma hazır.',
        'WHM Access' => 'WHM Erişimi',
        'Custom DNS Server Addresses' => 'Özel DNS Sunucusu Adresleri',
        'The custom DNS addresses you should set for your domain to use are:' => 'Alan adınız için ayarlamanız gereken DNS adresleri:',
        'You will have to login to your registrar and find the area where you can specify both of your custom name server addresses.' => 'Alan adınızı aldığınız firmanın paneline girip ad sunucusu adreslerini belirleyebileceğiniz bölümü bulmanız gerekir.',
        'After adding these custom nameservers to your domain registrar control panel, it will take 24 to 48 hours for your domain to delegate authority to your DNS server. Once this has taken effect, your DNS server has control over the DNS records for the domains which use your custom name server addresses.' => 'Ad sunucularını ekledikten sonra alan adınızın DNS sunucunuza yönlenmesi 24 ile 48 saat sürer. Ardından bu ad sunucularını kullanan alan adlarının DNS kayıtlarını kendi sunucunuzdan yönetirsiniz.',
        'SSH Access Information' => 'SSH Erişim Bilgileri',
        'You can access your server using a free simple SSH client program called Putty located at:' => 'Sunucunuza ücretsiz SSH programı Putty ile bağlanabilirsiniz:',
        'Support' => 'Destek',
        'For any support needs, please open a ticket at {u}' => 'Destek için şu adresten talep oluşturabilirsiniz: {u}',
        'Please include any necessary information to provide you with faster service, such as root password, domain names, and a description of the problem / or assistance needed. This will speed up the support time by allowing our administrators to immediately begin diagnosing the problem.' => 'Daha hızlı yardım alabilmek için alan adı ve sorunun açıklaması gibi gerekli bilgileri talebinize ekleyin.',
        'The manual for cPanel can be found here: {u}' => 'cPanel kılavuzu: {u}',
        'For documentation on using WHM please see the following link: {u}' => 'WHM kullanım kılavuzu: {u}',
        'If you need to move accounts to the server use: Transfers Copy an account from another server with account password' => 'Sunucuya hesap taşımak için: Transfers > Copy an account from another server with account password',
        'Note the other server must use cpanel to move it.' => 'Not: Taşıma için diğer sunucuda da cPanel olmalıdır.',
        'Your order for {a} has now been activated. Please keep this message for your records.' => '{a} siparişiniz aktif edildi. Lütfen bu mesajı saklayın.',

        'This is a notification that your service has now been suspended. The details of this suspension are below:' => 'Hizmetiniz askıya alındı. Ayrıntılar aşağıdadır:',
        'Please contact us as soon as possible to get your service reactivated.' => 'Hizmetinizin yeniden açılması için lütfen en kısa sürede bizimle iletişime geçin.',
        'This is a notification that your service has now been unsuspended. The details of this unsuspension are below:' => 'Hizmetiniz yeniden aktif edildi. Ayrıntılar aşağıdadır:',
        'This email is to confirm that we have received your cancellation request for the service listed below.' => 'Aşağıdaki hizmet için iptal talebinizi aldık.',
        'The service will be terminated within the next 24 hours.' => 'Hizmet 24 saat içinde sonlandırılacaktır.',
        'The service will be cancelled at the end of your current billing period on {a}.' => 'Hizmet, mevcut döneminizin sonunda ({a}) iptal edilecektir.',
        'Thank you for using {a} and we hope to see you again in the future.' => '{a} hizmetlerini kullandığınız için teşekkür ederiz. Sizi yeniden aramızda görmek isteriz.',
        'Recently you placed an upgrade order with us.' => 'Yakın zamanda bir yükseltme siparişi verdiniz.',
        'Today your automated renewal invoice has been generated for the product/service listed above which has invalidated the upgrade quote and invoice.' => 'Bugün yukarıdaki hizmet için yenileme faturanız oluştu. Bu nedenle yükseltme teklifi ve faturası geçersiz oldu.',
        'As a result, your upgrade order has now been cancelled.' => 'Bu yüzden yükseltme siparişiniz iptal edildi.',
        'Should you wish to continue with the upgrade, we ask that you please first pay the renewal invoice, after which you will be able to order the upgrade again and simply pay the difference.' => 'Yükseltmeye devam etmek isterseniz önce yenileme faturasını ödeyin. Ardından yeniden yükseltme siparişi verip yalnızca farkı ödeyebilirsiniz.',
        'We thank you for your business.' => 'Bizi tercih ettiğiniz için teşekkür ederiz.',
        'Thank you for your business.' => 'Bizi tercih ettiğiniz için teşekkür ederiz.',

        'This message is to confirm that your domain purchase has been successful. The details of the domain purchase are below:' => 'Alan adınız başarıyla tescil edildi. Bilgiler aşağıdadır:',
        'You may login to your client area at {u}' => 'Alan adınızı müşteri panelinizden yönetebilirsiniz: {u}',
        'You may now login to your client area at {u}' => 'Alan adınızı müşteri panelinizden yönetebilirsiniz: {u}',
        'to manage your new domain.' => '',
        'to manage your domain.' => '',
        'Thank you for your domain transfer order. Your order has been received and we have now initiated the transfer process. The details of the domain purchase are below:' => 'Alan adı transfer siparişiniz için teşekkür ederiz. Transfer işlemini başlattık. Bilgiler aşağıdadır:',
        'Thank you for your domain renewal order. Your domain renewal request for the domain listed below has now been completed.' => 'Alan adı yenileme siparişiniz için teşekkür ederiz. Aşağıdaki alan adı yenilendi.',
        'This is a reminder that the domain listed below is scheduled to expire soon.' => 'Aşağıdaki alan adının süresi yakında doluyor.',
        'Domain Name - Expiry Date - Description' => 'Alan Adı - Bitiş Tarihi - Açıklama',
        '{a} - {b} - Expires in {c} Days' => '{a} - {b} - {c} gün kaldı',
        'Please be aware that if your domain name expires, any web site or email services associated with it will stop working.' => 'Alan adınızın süresi dolarsa ona bağlı web sitesi ve e-posta hizmetleri çalışmaz.',
        'Please be aware that if your domain name expires, any website or email services associated with it will stop working.' => 'Alan adınızın süresi dolarsa ona bağlı web sitesi ve e-posta hizmetleri çalışmaz.',
        'Renew it now to avoid interruption in service.' => 'Kesinti yaşamamak için şimdi yenileyin.',
        'To renew your domain,' => 'Alan adınızı yenilemek için',
        'click here' => 'buraya tıklayın',
        'To view and manage your domains, you can login to our client area here:' => 'Alan adlarınızı görmek ve yönetmek için müşteri paneliniz:',
        'To view and manage your domains, you can log in to our client area here:' => 'Alan adlarınızı görmek ve yönetmek için müşteri paneliniz:',
        'Client Area' => 'Müşteri Paneli',
        'client area' => 'müşteri paneli',
        'If you have any questions, please reply to this email. Thank you for using our domain name services.' => 'Sorularınız için bu e-postayı yanıtlayabilirsiniz. Bizi tercih ettiğiniz için teşekkür ederiz.',
        'Renew your domain now' => 'Alan adınızı şimdi yenileyin',
        'to avoid an interruption in service.' => 've kesinti yaşamayın.',
        'This is an informational notice' => 'Bu bir bilgilendirme mesajıdır',
        '. Because this domain name is associated with a service including a free domain renewal, no action is needed to renew this domain automatically.' => '. Bu alan adı, ücretsiz yenileme içeren bir hizmete bağlı olduğu için otomatik yenilenir; bir işlem yapmanız gerekmez.',
        '. This domain will automatically renew and you do not need to take any further action.' => '. Bu alan adı otomatik yenilenir; bir işlem yapmanız gerekmez.',
        'The domain name listed below expired {a} days ago.' => 'Aşağıdaki alan adının süresi {a} gün önce doldu.',
        'To ensure that the domain isn\'t registered by someone else, you should renew it now. To renew the domain, please visit the following page and follow the steps shown: {u}' => 'Alan adının başkası tarafından alınmaması için şimdi yenileyin. Yenilemek için şu sayfadaki adımları izleyin: {u}',
        'Due to the domain expiring, the domain will not be accessible so any web site or email services associated with it will stop working. You may be able to renew it for up to 30 days after the renewal date.' => 'Süresi dolduğu için alan adına ve ona bağlı web sitesi ile e-posta hizmetlerine erişilemez. Yenileme tarihinden sonra 30 güne kadar yenileyebilirsiniz.',
        'Recently you placed a domain transfer order with us but unfortunately it has failed. The reason for the failure if available is shown below so once this has been resolved, please contact us to re-attempt the transfer.' => 'Alan adı transfer siparişiniz tamamlanamadı. Biliniyorsa nedeni aşağıdadır. Sorun çözülünce transferi yeniden denemek için bizimle iletişime geçin.',
        'If you have any questions, please open a support ticket from our client area @ {u}' => 'Sorularınız için müşteri panelinden destek talebi oluşturabilirsiniz: {u}',
        'We are pleased to confirm that your recent domain transfer has now been completed.' => 'Alan adı transferiniz tamamlandı.',

        'Thank you for contacting our support team. A support ticket has now been opened for your request. You will be notified when a response is made by email. The details of your ticket are shown below.' => 'Destek ekibimize ulaştığınız için teşekkür ederiz. Talebiniz açıldı, yanıtlandığında e-postayla haber vereceğiz. Talep bilgileriniz aşağıdadır.',
        'You can view the ticket at any time at {u}' => 'Talebinizi dilediğiniz zaman görüntüleyebilirsiniz: {u}',
        'Your email to our support system could not be accepted because it was not recognized as coming from an email address belonging to one of our customers. If you need assistance, please email from the address you registered with us that you use to login to our client area.' => 'E-postanız kayıtlı bir müşteri adresinden gelmediği için kabul edilemedi. Destek için müşteri paneline giriş yaptığınız e-posta adresinden yazın.',
        'Your email to our support system could not be accepted because we require you to submit all tickets via our online client support portal. You can do this at the URL below.' => 'E-postanız kabul edilemedi, çünkü destek talepleri yalnızca müşteri panelinden oluşturulabiliyor. Talebinizi aşağıdaki adresten açabilirsiniz.',
        'Your email to our ticket system could not be accepted because the ticket being responded to has already been closed.' => 'Yanıtladığınız destek talebi kapandığı için e-postanız kabul edilemedi.',
        'If you wish to reopen this ticket, you can do so from our client area: {u}' => 'Talebi müşteri panelinden yeniden açabilirsiniz: {u}',
        'To open a new ticket, please visit: {u}' => 'Yeni destek talebi açmak için: {u}',
        'This is an automated response from our support system.' => 'Bu, destek sistemimizin otomatik yanıtıdır.',
        'This is a notification to let you know that we are changing the status of your ticket #{a} to Closed as we have not received a response from you in over {b} hours.' => '{b} saattir yanıt alamadığımız için #{a} numaralı destek talebinizi kapatıyoruz.',
        'If you have any further questions then please just reply to re-open the ticket.' => 'Başka sorunuz olursa yanıt yazarak talebi yeniden açabilirsiniz.',
        'This support request has been marked as completed.' => 'Bu destek talebi tamamlandı olarak işaretlendi.',
        'We would really appreciate it if you would just take a moment to let us know about the quality of your experience.' => 'Aldığınız hizmeti kısaca değerlendirirseniz çok seviniriz.',
        'Your feedback is very important to us.' => 'Görüşünüz bizim için çok önemli.',

        'Thank you for creating a {a} account. Please review this email in its entirety as it contains important information.' => '{a} hesabı oluşturduğunuz için teşekkür ederiz. Bu e-posta önemli bilgiler içerir, lütfen tamamını okuyun.',
        'Logging In' => 'Giriş Yapma',
        'You can access our client area at {u}' => 'Müşteri panelinize buradan girebilirsiniz: {u}',
        'You will need your email address and the password you chose during signup to login.' => 'Giriş için e-posta adresinizi ve kayıt sırasında belirlediğiniz şifreyi kullanın.',
        'If you created an account as part of placing a new order with us, you will shortly receive an order confirmation email.' => 'Hesabınızı sipariş verirken oluşturduysanız, kısa süre içinde sipariş onayı e-postası alacaksınız.',
        'Getting Support' => 'Destek Alma',
        'If you need any help or assistance, you can access our support resources below.' => 'Yardıma ihtiyacınız olursa aşağıdaki destek kaynaklarını kullanabilirsiniz.',
        'Knowledgebase' => 'Bilgi Bankası',
        'Submit a Ticket' => 'Destek Talebi Oluştur',
        'You are receiving this email because you recently created an account. If you did not do this, please contact us.' => 'Bu e-postayı yakın zamanda hesap oluşturduğunuz için aldınız. Hesabı siz oluşturmadıysanız lütfen bizimle iletişime geçin.',
        'We have now removed your email address from our mailing list.' => 'E-posta adresinizi gönderim listemizden çıkardık.',
        'If this was a mistake or you change your mind, you can re-subscribe at any time from the My Details section of our client area.' => 'Yanlışlıkla olduysa veya fikriniz değişirse, müşteri panelindeki bilgilerim bölümünden yeniden abone olabilirsiniz.',
        'Welcome to {a}' => '{a} ailesine hoş geldiniz',
        'Please click on the link below to verify your email address. This is required to confirm ownership of the email address.' => 'E-posta adresinizi doğrulamak için aşağıdaki bağlantıya tıklayın. Bu adım, adresin size ait olduğunu onaylamak için gereklidir.',
        'Verify your email address' => 'E-posta adresinizi doğrulayın',
        'If you\'re having trouble, try copying and pasting the following URL into your browser:' => 'Sorun yaşarsanız şu adresi kopyalayıp tarayıcınıza yapıştırın:',
        'This link is valid for 60 minutes only. If it has expired, login to our' => 'Bu bağlantı yalnızca 60 dakika geçerlidir. Süresi dolduysa',
        'to request a new link.' => 'üzerinden yeni bağlantı isteyin.',
        'To reset your password, please click on the link below.' => 'Şifrenizi sıfırlamak için aşağıdaki bağlantıya tıklayın.',
        'Reset your password' => 'Şifrenizi sıfırlayın',
        'If you did not request this reset, you can ignore this email. It will expire in 2 hours time.' => 'Bu isteği siz yapmadıysanız e-postayı dikkate almayın. Bağlantının süresi 2 saat sonra dolar.',
        'Your password has been reset.' => 'Şifreniz sıfırlandı.',
        'If you did not request this reset, please' => 'Bu isteği siz yapmadıysanız lütfen',
        'contact us' => 'bizimle iletişime geçin',
        'You\'ve been given access to {a}.' => '{a} hesabına erişim izni aldınız.',
        '{a} has given you access to the {b} account with {c}.' => '{a}, size {c} üzerindeki {b} hesabı için erişim izni verdi.',
        'To accept the invite, please click on the link below.' => 'Daveti kabul etmek için aşağıdaki bağlantıya tıklayın.',
        'Accept invitation' => 'Daveti kabul et',
        'Invitations are valid for 7 days from the time of issue. After that time, you will need to request a new invite from the account administrator.' => 'Davetler 7 gün geçerlidir. Bu süreden sonra hesap yöneticisinden yeni davet istemeniz gerekir.',
        'You have been requested to provide additional verification for your user account {a} at {b}.' => '{b} üzerindeki {a} hesabınız için ek doğrulama yapmanız gerekiyor.',
        'Log in to your account, and then locate and click the Submit Documents button to follow the steps for the secure submission process.' => 'Hesabınıza giriş yapın, belge gönderme butonuna basın ve güvenli gönderim adımlarını izleyin.',
        'Please complete this verification process to avoid possible interruptions with your account.' => 'Hesabınızda kesinti yaşamamak için lütfen doğrulamayı tamamlayın.',
        'Click on the link below to be taken to the Client Area:' => 'Müşteri paneline gitmek için aşağıdaki bağlantıya tıklayın:',

        'This is your monthly affiliate referrals report. You can view your referral statistics at any time by logging in to the client area.' => 'Aylık satış ortaklığı raporunuz aşağıdadır. İstatistiklerinizi dilediğiniz zaman müşteri panelinden görebilirsiniz.',
        'Your New Signups this Month' => 'Bu Ayki Yeni Kayıtlarınız',
        'Remember, you can refer new customers using your unique affiliate link: {u}' => 'Yeni müşterileri size özel satış ortaklığı bağlantınızla yönlendirebilirsiniz: {u}',
        'Here is the quote you requested for {a}. The quote is valid until {b}. You may view the quote at any time at {u}' => '{a} için istediğiniz teklif hazır. Teklif {b} tarihine kadar geçerlidir. Teklifi görüntülemek için: {u}',
        'and simply reply to this email with any further questions or requirement.' => '. Sorularınız için bu e-postayı yanıtlayabilirsiniz.',
        'Here is the quote you requested for {a}. The quote is valid until {b}. You may simply reply to this email with any further questions or requirement.' => '{a} için istediğiniz teklif hazır. Teklif {b} tarihine kadar geçerlidir. Sorularınız için bu e-postayı yanıtlayabilirsiniz.',
        'This is a confirmation that you have accepted the generated quote from {a}.' => '{a} tarihli teklifi kabul ettiniz.',

        'Thank you for your order for an SSL Certificate. Before you can use your certificate, it requires configuration which can be done at the URL below.' => 'SSL sertifikası siparişiniz için teşekkür ederiz. Sertifikanızı kullanmadan önce aşağıdaki adresten yapılandırmanız gerekiyor.',
        'Instructions are provided throughout the process but if you experience any problems or have any questions, please open a ticket for assistance.' => 'Adımlar işlem sırasında gösterilir. Sorun yaşarsanız destek talebi oluşturabilirsiniz.',
        'Your multi-year SSL certificate is nearing the end of its current term.' => 'Çok yıllık SSL sertifikanızın mevcut dönemi bitmek üzere.',
        'Due to the limits from the Certification Authority Browser Forum, you must reissue multi-year SSL certificates during their term.' => 'Sertifika kuralları gereği, çok yıllık SSL sertifikalarının süresi içinde yeniden düzenlenmesi gerekir.',
        'Unfortunately, we cannot automatically reissue your certificate because it does not currently support automatic reissuance.' => 'Sertifikanız otomatik yeniden düzenlemeyi desteklemiyor.',
        'Unfortunately, we cannot automatically reissue your certificate because the reissuance request failed.' => 'Otomatik yeniden düzenleme isteği başarısız oldu.',
        'You must initiate reissuance manually.' => 'İşlemi sizin başlatmanız gerekiyor.',
        'To manage your certificate, visit our Client Area using the link below. You can initiate reissuance by selecting "Reissue Certificate" and following the displayed steps.' => 'Sertifikanızı aşağıdaki bağlantıdan yönetebilirsiniz. Sertifikayı yeniden düzenleme seçeneğini seçip adımları izleyin.',
        'To manage your certificate, visit our Client Area using the link below.' => 'Sertifikanızı aşağıdaki bağlantıdan yönetebilirsiniz.',
        'For assistance regarding your SSL certificate, contact our' => 'SSL sertifikanızla ilgili yardım için iletişim:',
        'support team' => 'destek ekibimiz',
        'Your recent SSL certificate order requires validation that we cannot complete automatically.' => 'SSL sertifikası siparişiniz için otomatik tamamlayamadığımız bir doğrulama gerekiyor.',
        'To complete validation successfully, you must create a file with the details below in the root directory of your hosting account.' => 'Doğrulamayı tamamlamak için hosting hesabınızın kök dizininde aşağıdaki bilgilerle bir dosya oluşturun.',
        'To complete validation successfully, you must create the following DNS record with your domain registrar or DNS provider.' => 'Doğrulamayı tamamlamak için alan adı veya DNS sağlayıcınızda aşağıdaki DNS kaydını oluşturun.',
        'When you complete the above steps, our systems will detect this automatically and continue processing your order. No further action is required.' => 'Bu adımları tamamladığınızda sistemimiz otomatik algılar ve siparişinize devam eder. Başka bir işlem gerekmez.',
        'Your recent SSL certificate order is complete and you have secured your website with SSL. No further action is required.' => 'SSL sertifikası siparişiniz tamamlandı, web siteniz artık SSL ile korunuyor. Başka bir işlem gerekmez.',
        'Your recent SSL certificate order is complete and is now ready for installation.' => 'SSL sertifikası siparişiniz tamamlandı, sertifikanız kuruluma hazır.',
        'You are receiving this email because we cannot automatically install certificate. You must install it manually.' => 'Sertifikayı otomatik kuramadığımız için bu e-postayı aldınız. Kurulumu sizin yapmanız gerekiyor.',
    ];
}

function ixir_email_translate_text($text, $company)
{
    static $exact = null, $patterns = [], $labels, $values;
    if ($exact === null) {
        $exact = [];
        $labels = ixir_email_labels();
        $values = ixir_email_values();
        foreach (ixir_email_phrases() as $english => $turkish) {
            if (strpos($english, '{') === false) {
                $exact[$english] = $turkish;
                continue;
            }
            $regex = preg_quote($english, '/');
            $regex = str_replace(' \{u\}', '(?:\s+(?<u>\S+))?', $regex);
            $regex = preg_replace('/\\\\\{([a-c])\\\\\}/', '(?<$1>.+?)', $regex);
            $patterns['/^' . $regex . '$/su'] = $turkish;
        }
    }

    if ($text === 'Signature goes here...') {
        return 'Saygılarımızla, ' . $company;
    }
    if (isset($exact[$text])) {
        return $exact[$text];
    }
    foreach ($patterns as $regex => $turkish) {
        if (preg_match($regex, $text, $match)) {
            return rtrim(strtr($turkish, [
                '{a}' => $match['a'] ?? '',
                '{b}' => $match['b'] ?? '',
                '{c}' => $match['c'] ?? '',
                '{u}' => $match['u'] ?? '',
            ]));
        }
    }
    if (preg_match('/^([^:]{2,40}?)\s*:(?:\s+(.*))?$/su', $text, $match) && isset($labels[$match[1]])) {
        $value = $match[2] ?? '';
        return rtrim($labels[$match[1]] . ': ' . ($values[$value] ?? $value));
    }

    return null;
}

function ixir_email_translate($html, $company)
{
    $parts = preg_split('/(<style\b.*?<\/style>|<!--.*?-->|<[^>]+>)/isu', (string) $html, -1, PREG_SPLIT_DELIM_CAPTURE);
    if ($parts === false) {
        return $html;
    }

    foreach ($parts as $index => $part) {
        if ($index % 2 || trim($part) === '') {
            continue;
        }
        $plain = html_entity_decode(preg_replace('/&#39(?!;)/', '&#39;', $part), ENT_QUOTES | ENT_HTML5, 'UTF-8');
        $plain = trim((string) preg_replace('/[\s\x{A0}]+/u', ' ', $plain));
        $turkish = $plain === '' ? null : ixir_email_translate_text($plain, $company);
        if ($turkish === null) {
            continue;
        }
        preg_match('/^\s*/', $part, $before);
        preg_match('/\s*$/', $part, $after);
        $parts[$index] = $before[0] . htmlspecialchars($turkish, ENT_NOQUOTES, 'UTF-8') . $after[0];
    }

    return implode('', $parts);
}

function ixir_email_known_labels()
{
    static $known = null;
    if ($known === null) {
        $known = array_fill_keys(array_merge(array_values(ixir_email_labels()), [
            'Ödeme yönteminiz',
            'Ödeme şekli',
            'Son Ödeme Tarihi',
            'Ödenen Tutar',
            'IP Adresi',
            'Tarih',
            'İlk ödeme miktarı',
            'Yinelenen miktar',
            'Ödenecek Toplam Tutar',
            'Ara Toplam',
            'Kredi',
            'Toplam',
            'Eklenti',
            'Adet',
        ]), true);
    }
    return $known;
}

function ixir_email_rows($html)
{
    if (preg_match('/<(?!\/?(?:br|strong|b|span|a)\b)/i', $html)) {
        return null;
    }

    $known = ixir_email_known_labels();
    $lines = preg_split('/<br\s*\/?>/i', $html);
    $groups = [];
    $rows = [];
    $hasKnown = false;
    $isItems = false;
    $count = 0;

    foreach ($lines as $line) {
        $text = trim((string) preg_replace('/(?:\s|&nbsp;)+/u', ' ', strip_tags($line)));
        if ($text === '' || preg_match('/^-{5,}$/', $text)) {
            if ($rows) {
                $groups[] = $rows;
                $rows = [];
            }
            $isItems = $isItems || $text !== '';
            continue;
        }

        if (preg_match('/^([^:]{2,40}?)\s*:\s*(\S.*)$/su', $text, $match) && !preg_match('/^https?$/i', $match[1])) {
            $label = $match[1];
            $value = preg_match('/<a\b[^>]*>.*?<\/a>/is', $line, $link) ? $link[0] : $match[2];
            $hasKnown = $hasKnown || isset($known[$label]) || preg_match('/KDV$/u', $label);
            $total = in_array($label, ['Toplam', 'Ödenecek Toplam Tutar', 'Ödenecek Tutar', 'Kalan Tutar'], true);
            $rows[] = '<div class="ixm-row' . ($total ? ' ixm-total' : '') . '"><span>' . $label . '</span><b>' . $value . '</b></div>';
        } elseif (preg_match('/^(.+?)\s+((?:₺|\$|€|£)\s?-?[\d.,]+(?:\s?[A-Z]{2,3})?|-?[\d.,]+\s?(?:₺|TL|TRY|USD|EUR))$/su', $text, $match)) {
            $name = $match[1];
            $note = '';
            if (preg_match('/^(.+?)\s*\((\d[\d.\/-]+\s*-\s*\d[\d.\/-]+)\)$/su', $name, $dates)) {
                $name = $dates[1];
                $note = '<small>' . $dates[2] . '</small>';
            }
            $rows[] = '<div class="ixm-row ixm-item"><span>' . $name . $note . '</span><b>' . $match[2] . '</b></div>';
            $isItems = true;
        } else {
            return null;
        }
        $count++;
    }

    if ($rows) {
        $groups[] = $rows;
    }
    if (!$count || (!$hasKnown && !$isItems)) {
        return null;
    }

    $output = '';
    foreach ($groups as $group) {
        $output .= '<div class="ixm-group">' . implode('', $group) . '</div>';
    }
    return '<div class="ixm-box">' . $output . '</div>';
}

function ixir_email_format($html)
{
    $result = preg_replace_callback('/<p\b[^>]*>((?:(?!<p\b).)*?)<\/p>/isu', function ($match) {
        if (preg_match('/^\s*Faturanızı müşteri panelinizden görüntülemek ve ödemek için:\s*(?:<a\b[^>]*href="([^"]+)"[^>]*>.*?<\/a>)\s*\.?\s*$/isu', $match[1], $link)) {
            return '<p class="ixm-cta"><a class="ixm-button" href="' . $link[1] . '">Faturayı Görüntüle</a></p>';
        }
        return ixir_email_rows($match[1]) ?? $match[0];
    }, (string) $html);
    if ($result === null) {
        return $html;
    }

    $result = preg_replace('/(<\/div>)<\/div>\s*<div class="ixm-box">(?=<div class="ixm-group"><div class="ixm-row(?: ixm-total)?">)/u', '$1', $result) ?? $result;

    return preg_replace('/(<div class="ixm-box"><div class="ixm-group"><div class="ixm-row"><span>[^<]*<\/span><b>(?:(?!<\/b>).)*<\/b><\/div>)<\/div><div class="ixm-group">/su', '$1', $result) ?? $result;
}

add_hook('ClientAreaPage', 1, function ($vars) {
    $message = $vars['message'] ?? null;
    if (($vars['templatefile'] ?? '') !== 'viewemail' || (!is_string($message) && !(is_object($message) && method_exists($message, '__toString')))) {
        return [];
    }
    return ['ixirEmailMessage' => ixir_email_format(ixir_email_translate((string) $message, (string) ($vars['companyname'] ?? '')))];
});
