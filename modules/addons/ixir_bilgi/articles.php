<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_bilgi_categories()
{
    return [
        'Alan Adı',
        'CMS',
        'Diğer Sorular',
        'Güvenlik',
        'Hosting',
        'Kontrol Paneller',
        'Linux',
        'Mail Hataları',
        'Müşteri Paneli',
        'Nasıl Yapabilirim?',
        'SSL',
        'Sunucu Yönetimi',
    ];
}

function ixir_bilgi_articles()
{
    return [
        [
            'categories' => ['CMS'],
            'title' => 'Wordpress Mail SMTP Kurulumu ve Kullanımı',
            'tags' => ['wordpress', 'wp mail smtp', 'mail gönderme', 'smtp kurulumu', 'eklenti ayarları'],
            'article' => <<<'HTML'
<p>WordPress sitelerinde iletişim formları ya da sistem bildirimleri gönderirken, maillerin spam klasörüne düşmesi veya hiç ulaşmaması sık karşılaşılan bir sorundur. Bu tür sorunların önüne geçmek için <strong>SMTP (Simple Mail Transfer Protocol)</strong> kullanmak gerekir. SMTP ile mail gönderimi daha güvenli, doğrulanabilir ve sunucu uyumlu hale gelir.</p>
<h3>SMTP Kurulumu Nasıl Yapılır?</h3>
<ol>
<li><strong>SMTP Eklentisini Yükleyin</strong><br />WordPress yönetim paneline girin, "Eklentiler &gt; Yeni Ekle" kısmından <strong>WP Mail SMTP by WPForms</strong> eklentisini aratın ve yükleyip etkinleştirin.</li>
<li><strong>Eklenti Ayarlarını Yapılandırın</strong><ul>
<li>"Ayarlar &gt; WP Mail SMTP" sekmesine girin.</li>
<li>Gönderen e-posta ve adını girin.</li>
<li>Mailer olarak SMTP seçin.</li>
<li>SMTP sunucu bilgilerinizi girin (örnek: smtp.gmail.com).</li>
<li>SMTP port (genelde 465 ya da 587), şifreleme (SSL/TLS), kullanıcı adı ve şifrenizi girin.</li>
</ul>
</li>
<li><strong>Test Mail Gönderin</strong><br />Ayarları kaydettikten sonra sayfanın altındaki “Test Email” bölümünden bir test maili gönderin. Eğer her şey doğruysa mail başarıyla ulaşır.</li>
</ol>
<h3>SMTP Kullanmanın Avantajları</h3>
<ul>
<li>Mailler spam klasörüne düşmez.</li>
<li>Sunucu kaynaklı mail gönderim sorunları azalır.</li>
<li>Kimlik doğrulama sayesinde güvenlik artar.</li>
</ul>
HTML,
        ],
        [
            'categories' => ['CMS'],
            'title' => 'Joomla Bileşeni SQL Hatası',
            'tags' => ['joomla', 'sql çözümü', 'phpmyadmin', 'auto_increment', 'bileşen hatası'],
            'article' => <<<'HTML'
<p>Joomla’da yeni bir bileşen kurmaya çalışırken <code>"Duplicate entry '0' for key 1 SQL=INSERT INTO jos_components"</code> şeklinde bir hata alıyorsanız, sistem <code>jos_components</code> tablosunda aynı ID’ye sahip birden fazla kayıt olduğunu düşünür. Bu sorun genellikle tablonun <strong>auto_increment</strong> ayarlarının bozulmasından kaynaklanır.</p>
<h3>Bu hatayı düzeltmek için aşağıdaki adımları izleyin:</h3>
<ol>
<li>Joomla yönetim panelinizden <strong>phpMyAdmin</strong>’e giriş yapın.</li>
<li>Sol menüden <strong>jos_components</strong> tablosunu seçin.</li>
<li>Sağ kısımda açılan listede <code>id</code> sütununu bulun ve yanındaki <strong>kalem ikonuna</strong> tıklayın (düzenle).</li>
<li>Açılan sayfada, <strong>"Ekstra"</strong> kısmındaki açılır menüden <strong>auto_increment</strong> seçeneğini seçin.</li>
<li>Değişiklikleri <strong>kaydedin</strong>.</li>
</ol>
<p>Bu işlem, <code>id</code> alanının otomatik artan bir yapıya kavuşmasını sağlar ve yeni bileşenlerin çakışmadan eklenmesine izin verir.</p>
HTML,
        ],
        [
            'categories' => ['CMS'],
            'title' => 'Joomla\'da Bileşen Karakter Sorunlar',
            'tags' => ['joomla', 'utf-8', 'dil dosyası', 'notepad++', 'türkçe karakter sorunu'],
            'article' => <<<'HTML'
<p>Joomla kullanıcılarının sıkça karşılaştığı problemlerden biri, bazı bileşenlerin (örneğin: Fireboard, Virtuemart) kurulumunda yaşanan <strong>Türkçe karakter bozulmalarıdır</strong>. Bu durum, bileşenin dil dosyalarının yanlış karakter kodlamasıyla kaydedilmesinden kaynaklanır.</p>
<h3>Bu Sorunu Nasıl Giderirsiniz?</h3>
<ol>
<li>İlgili bileşenin <strong>dil dosyasını</strong> bulun (genellikle <code>.ini</code> uzantılıdır).</li>
<li>Bu dosyayı <strong>WordPad, Notepad, veya Notepad++</strong> gibi bir metin düzenleyici ile açın.</li>
<li>Menüden <strong>"Farklı Kaydet"</strong> seçeneğine tıklayın.</li>
<li>Kodlama (encoding) kısmından <strong>"UTF-8"</strong> formatını seçin ve dosyayı kaydedin.</li>
<li>Eğer içerik daha önce <strong>Batı Avrupa (Windows-1254)</strong> gibi farklı bir karakter setiyle kaydedildiyse, dosyada bazı karakterler bozulmuş olabilir. Bu karakterleri elle düzeltmeniz gerekebilir.</li>
</ol>
<p>Bu işlemler sonunda Joomla bileşeniniz Türkçe karakterleri doğru şekilde gösterecek ve dil uyumsuzluğu sorunu ortadan kalkacaktır.</p>
HTML,
        ],
        [
            'categories' => ['CMS'],
            'title' => 'WordPress Beyaz Sayfa Hatası',
            'tags' => ['wordpress', 'tema hatası', 'php', 'ftp', 'yeniden kurulum', 'beyaz sayfa hatası', 'error_log', 'wp-config', 'sistem dosyaları', 'plugin sorunu'],
            'article' => <<<'HTML'
<p>Merhaba,<br />Bu yazımızda sizlere "WordPress beyaz sayfa" hatasının nedenlerini ve çözüm yollarını anlatacağız.</p>
<p>PHP tabanlı sistemlerde beyaz sayfa hatası genellikle yazılımsal bir soruna işaret eder. Bu hataların kaydı FTP'deki <code>error_log</code> dosyasına düşer. Bu log dosyasını kontrol ederek soruna yol açan dosyayı hızlıca tespit edebilirsiniz.</p>
<p><strong>Beyaz Sayfa Hatasının Olası Nedenleri:</strong></p>
<ul>
<li>Hatalı tema kullanımı</li>
<li>Bozuk ya da uyumsuz eklentiler</li>
<li>Hosting RAM sınırının aşılması</li>
</ul>
<h3>Hata Görüntüleme Nasıl Yapılır?</h3>
<p><code>wp-config.php</code> dosyasının en üstüne aşağıdaki satırı ekleyerek detaylı hata mesajlarını görebilirsiniz:</p>
<pre><code>&lt;?php ini_set("display_errors", "On"); ?&gt;</code></pre>
<h3>Eklentileri Kontrol Etme</h3>
<p>Eğer eklenti kurduktan sonra hata aldıysanız, FTP üzerinden <code>wp-content/plugins</code> klasörüne girerek son kurduğunuz eklentinin klasör adını değiştirmeyi deneyin. Hata devam ediyorsa, <code>plugins</code> klasörünün adını değiştirip test edin.</p>
<h3>Tema Kontrolü</h3>
<p>Eklentilerden kaynaklanmıyorsa, kullandığınız temayı varsayılan bir WordPress temasıyla değiştirin. Eğer site açılırsa, önceki tema sorunlu demektir.</p>
<h3>Sistem Dosyalarını Yeniden Yükleme</h3>
<p>Eğer sorun hâlâ çözülmediyse, WordPress çekirdek dosyaları bozulmuş olabilir. WordPress’in resmi sitesinden aynı sürümü indirip sadece <code>wp-admin</code> ve <code>wp-includes</code> klasörlerini FTP’ye yükleyin.</p>
<h3>Son Çare: Yeniden Kurulum</h3>
<p>Tüm çözümler işe yaramadıysa, WordPress’i silip yeniden kurmanız gerekebilir. Bu durumda veri kaybı yaşanabilir, bu yüzden eklenti ve tema seçiminde dikkatli olun.</p>
<p>Bir başka makalemizde görüşmek üzere. Beyaz sayfalardan uzak günler dileriz!</p>
HTML,
        ],
        [
            'categories' => ['CMS'],
            'title' => 'Wordpress admin şifresini değiştirme (phpmyadmin)',
            'tags' => ['wordpress', 'admin şifresi', 'phpmyadmin', 'şifre sıfırlama', 'hosting paneli', 'veritabanı', 'site güvenliği'],
            'article' => <<<'HTML'
<p>Merhaba,<br />Bu yazımızda WordPress admin şifresini unutan kullanıcılar için <strong>PhpMyAdmin üzerinden şifre sıfırlama</strong> işlemini adım adım anlatacağız.</p>
<p>Eğer WordPress üzerinden şifre sıfırlama maili göndermek istediğinizde “<code>mail() fonksiyonu engellenmiş olabilir</code>” şeklinde bir uyarı alıyorsanız, bu yöntemle şifrenizi manuel olarak değiştirebilirsiniz.</p>
<h3>Adım 1: Hosting Panelinize Giriş Yapın</h3>
<p>İlk olarak, sitenizin kurulu olduğu <strong>hosting kontrol paneline</strong> giriş yapın. Ardından <strong>PhpMyAdmin</strong> aracına erişin.</p>
<h3>Adım 2: Veritabanınızı Açın</h3>
<p>PhpMyAdmin’e girdikten sonra sol menüden sitenizin kurulu olduğu veritabanını seçin. Ardından <strong><code>wp_users</code></strong> tablosuna tıklayın.</p>
<h3>Adım 3: Kullanıcıyı Bulun</h3>
<p>Kullanıcı sayınız fazlaysa, üst menüde yer alan <strong>“SQL”</strong> sekmesine tıklayıp aşağıdaki sorguyu çalıştırabilirsiniz:</p>
<pre><code>SELECT * FROM `wp_users` WHERE user_login='admin';</code></pre>
<blockquote>
<p>Eğer kullanıcı adınız farklıysa, <code>'admin'</code> yerine kendi kullanıcı adınızı yazın. Örnek: <code>'ixirhost'</code></p>
</blockquote>
<h3>Adım 4: Şifreyi Değiştirin</h3>
<p>Gelen sonuçlarda <strong><code>user_pass</code></strong> alanı, WordPress’in şifreleme algoritması ile şifrelenmiştir. Bu nedenle okunamaz. Şifreyi değiştirmek için, yeni şifrenizi <strong>MD5</strong> formatında bu alana yazmalısınız.</p>
<p>Örneğin “123456” şifresinin MD5 karşılığı:<br /><code>e10adc3949ba59abbe56e057f20f883e</code></p>
<p>Bu değeri <code>user_pass</code> alanına yapıştırın ve kaydedin.</p>
<h3>Giriş Yapın</h3>
<p>İşlem tamamlandıktan sonra WordPress admin paneline <code>admin</code> kullanıcı adınız ve belirlediğiniz yeni şifre ile giriş yapabilirsiniz.</p>
<p><strong>Dikkat:</strong> Giriş yaptıktan sonra güçlü bir şifreyle güncelleme yapmayı unutmayın. Güvenlik her şeyden önce gelir.</p>
HTML,
        ],
        [
            'categories' => ['CMS'],
            'title' => 'Wordpress temalarında güvenlik açığı',
            'tags' => ['wordpress', 'orijinal tema', 'base64', 'hosting güvenliği', 'phishing', 'warez', 'spam mail', 'tema güvenliği', 'wordpress teması', 'güvenlik açığı'],
            'article' => <<<'HTML'
<p>Merhaba,<br />Bugün sizlere WordPress orijinal temaları ve bu temalarda karşılaşabileceğiniz güvenlik açıkları hakkında bilgi vereceğiz.</p>
<p>WordPress kurulumu sırasında ücretsiz olarak sunulan “twentyfourteen”, “twentythirteen” ve “twentytwelve” temaları, bazı durumlarda siteniz için güvenlik riski oluşturabilir. Bu temalardaki açıklardan faydalanan kötü niyetli kişiler, sitenize sızarak toplu mail gönderimi yapabilir veya phishing (kimlik avı) amaçlı kopyalanmış sahte sayfaları FTP'nize yükleyebilir.</p>
<p>Spam mail gönderimi durumunda, hosting sağlayıcınız hesabınızı askıya alabilir veya hizmetinizi tamamen sonlandırabilir. Ayrıca, phishing içerikli sayfalar Google ve benzeri arama motorları tarafından sitenize erişim sırasında ziyaretçiye uyarı verilmesine sebep olur. Bu da ziyaretçi kaybına yol açar.</p>
<p>Bu yüzden, kullanılmayan ve risk taşıyan bu varsayılan temaları sitenizden kaldırmanız önemli bir adımdır. Ayrıca lisanssız tema ve eklenti kullanmaktan kaçının. Güncel WordPress sürümü kullanmak, temalarınızın warez (korsan) olmamasına dikkat etmek gereklidir. Korsan temalar veya eklentiler içine yerleştirilen base64 gibi şifrelenmiş kodlar, sitenizin uzaktan yönetilmesine, spam mail veya phishing saldırılarına maruz kalmasına neden olabilir. Bu da hem hosting firmanız hem de siteniz için büyük problemler yaratır.</p>
<p>Güvenliğiniz için her zaman orijinal ve güncel temalar kullanmayı ihmal etmeyin.</p>
HTML,
        ],
        [
            'categories' => ['Diğer Sorular'],
            'title' => 'Siparişler ne kadar süre içerisinde açılmaktadır?',
            'tags' => [],
            'article' => <<<'HTML'
<p>Siparişinizin ödemesini kredi kartı ile gerçekleştirmiş iseniz hizmetiniz anında aktif olmaktadır. Bilgileri müşteri hesabınızda kayıtlı olan eposta adresine gönderilmektedir. Banka havalesi/ EFT ile gerçekleştirdiyseniz eğer, havaleniz mesai saatlerimiz içerisinde 30 dakika içerisinde onaylanacaktır. Bu süre mesai saatleri dışında 1 ile 2 saat sürebilir. EFT ile yaptığınız ödemelerde ödemeniz hafta içi mesai saatleri içerisinde onaylanmaktadır.</p>
HTML,
        ],
    ];
}
