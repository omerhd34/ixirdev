<section class="ixir-wh-plans ixir-slide ixir-slide--right is-slide-on" id="ixir-wh-plans"
 aria-labelledby="ixir-wh-plans-title">
 <script>
  {literal}
   (function() {
    var root = document.getElementById('ixir-wh-plans');
    if (!root || !window.IntersectionObserver) return;
    if (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
    if (window.matchMedia && window.matchMedia('(max-width: 1024px)').matches) return;
    root.classList.add('is-armed');
   })();
  {/literal}
 </script>
 <div class="container">
  <header class="ixir-wh-plans-head">
   <div class="ixir-badge-pill ixir-ssl-badge-pill">
    <i class="fas fa-envelope-open-text" aria-hidden="true"></i> E-POSTA PAKETLERİ
   </div>
   {include file="$template/components/Heading.tpl" title="Kurumsal Mail Hosting Paketleri" id="ixir-wh-plans-title" align="center"}
   <p>İhtiyacınıza uygun paketi seçin.</p>
  </header>
  <div class="ixir-wh-grid">
   <article class="ixir-wh-plan">
    <header class="ixir-wh-plan-head">
     <h3>Budget</h3>
    </header>
    <div class="ixir-wh-price">
     {if $ixirPlans[27].best.save}<s>{$ixirPlans[27].best.was} TL</s>{/if}
     <div class="ixir-wh-amount"><b>{$ixirPlans[27].best.whole|default:'—'}</b>{if $ixirPlans[27].best}<span>,{$ixirPlans[27].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[27].best.save}<span class="ixir-wh-save">%{$ixirPlans[27].best.save} tasarruf</span>{/if}
    </div>
    <div class="ixir-wh-billing">
     <button type="button" class="ixir-wh-billing-btn" aria-expanded="false" aria-controls="ixir-wh-bill-starter">Ödeme
      Planları</button>
     <div class="ixir-wh-billing-pop" id="ixir-wh-bill-starter" role="dialog" aria-label="Starter ödeme planı">
      <div class="ixir-wh-billing-top">
       <strong>Starter Planı</strong>
       <button type="button" class="ixir-wh-billing-close" aria-label="Kapat">&times;</button>
      </div>
      <table>
       <thead>
        <tr>
         <th>Periyot</th>
         <th>Aylık</th>
         <th>Toplam</th>
        </tr>
       </thead>
       <tbody>
        {foreach $ixirPlans[27].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
         <td>{$ixirCycle.label}</td>
         <td>{$ixirCycle.monthly} TL</td>
         <td>{$ixirCycle.total} TL</td>
        </tr>{/foreach}
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-pid="27" data-name="Starter" data-product="Kurumsal Mail Hosting"
     data-billingcycle="{$ixirPlans[27].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <div class="ixir-wh-quota">
     <div><i class="fas fa-hdd" aria-hidden="true"></i><span>Disk Alanı</span><b>100 GB</b></div>
     <div><i class="fas fa-envelope" aria-hidden="true"></i><span>E-posta Sayısı</span><b>10 Adet</b></div>
    </div>
   </article>
   <article class="ixir-wh-plan">
    <header class="ixir-wh-plan-head">
     <h3>Economy</h3>
    </header>
    <div class="ixir-wh-price">
     {if $ixirPlans[28].best.save}<s>{$ixirPlans[28].best.was} TL</s>{/if}
     <div class="ixir-wh-amount"><b>{$ixirPlans[28].best.whole|default:'—'}</b>{if $ixirPlans[28].best}<span>,{$ixirPlans[28].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[28].best.save}<span class="ixir-wh-save">%{$ixirPlans[28].best.save} tasarruf</span>{/if}
    </div>
    <div class="ixir-wh-billing">
     <button type="button" class="ixir-wh-billing-btn" aria-expanded="false"
      aria-controls="ixir-wh-bill-essential">Ödeme
      Planları</button>
     <div class="ixir-wh-billing-pop" id="ixir-wh-bill-essential" role="dialog" aria-label="Essential ödeme planı">
      <div class="ixir-wh-billing-top">
       <strong>Essential Planı</strong>
       <button type="button" class="ixir-wh-billing-close" aria-label="Kapat">&times;</button>
      </div>
      <table>
       <thead>
        <tr>
         <th>Periyot</th>
         <th>Aylık</th>
         <th>Toplam</th>
        </tr>
       </thead>
       <tbody>
        {foreach $ixirPlans[28].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
         <td>{$ixirCycle.label}</td>
         <td>{$ixirCycle.monthly} TL</td>
         <td>{$ixirCycle.total} TL</td>
        </tr>{/foreach}
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-pid="28" data-name="Essential" data-product="Kurumsal Mail Hosting"
     data-billingcycle="{$ixirPlans[28].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <div class="ixir-wh-quota">
     <div><i class="fas fa-hdd" aria-hidden="true"></i><span>Disk Alanı</span><b>200 GB</b></div>
     <div><i class="fas fa-envelope" aria-hidden="true"></i><span>E-posta Sayısı</span><b>30 Adet</b></div>
    </div>
   </article>
   <article class="ixir-wh-plan ixir-wh-plan--best">
    <span class="ixir-wh-badge">En İyi Tercih</span>
    <header class="ixir-wh-plan-head">
     <h3>Professional</h3>
    </header>
    <div class="ixir-wh-price">
     {if $ixirPlans[29].best.save}<s>{$ixirPlans[29].best.was} TL</s>{/if}
     <div class="ixir-wh-amount"><b>{$ixirPlans[29].best.whole|default:'—'}</b>{if $ixirPlans[29].best}<span>,{$ixirPlans[29].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[29].best.save}<span class="ixir-wh-save">%{$ixirPlans[29].best.save} tasarruf</span>{/if}
    </div>
    <div class="ixir-wh-billing">
     <button type="button" class="ixir-wh-billing-btn" aria-expanded="false" aria-controls="ixir-wh-bill-advanced">Ödeme
      Planları</button>
     <div class="ixir-wh-billing-pop" id="ixir-wh-bill-advanced" role="dialog" aria-label="Advanced ödeme planı">
      <div class="ixir-wh-billing-top">
       <strong>Advanced Planı</strong>
       <button type="button" class="ixir-wh-billing-close" aria-label="Kapat">&times;</button>
      </div>
      <table>
       <thead>
        <tr>
         <th>Periyot</th>
         <th>Aylık</th>
         <th>Toplam</th>
        </tr>
       </thead>
       <tbody>
        {foreach $ixirPlans[29].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
         <td>{$ixirCycle.label}</td>
         <td>{$ixirCycle.monthly} TL</td>
         <td>{$ixirCycle.total} TL</td>
        </tr>{/foreach}
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-pid="29" data-name="Advanced" data-product="Kurumsal Mail Hosting"
     data-billingcycle="{$ixirPlans[29].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <div class="ixir-wh-quota">
     <div><i class="fas fa-hdd" aria-hidden="true"></i><span>Disk Alanı</span><b>300 GB</b></div>
     <div><i class="fas fa-envelope" aria-hidden="true"></i><span>E-posta Sayısı</span><b>100 Adet</b></div>
    </div>
   </article>
   <article class="ixir-wh-plan">
    <header class="ixir-wh-plan-head">
     <h3>Extreme</h3>
    </header>
    <div class="ixir-wh-price">
     {if $ixirPlans[30].best.save}<s>{$ixirPlans[30].best.was} TL</s>{/if}
     <div class="ixir-wh-amount"><b>{$ixirPlans[30].best.whole|default:'—'}</b>{if $ixirPlans[30].best}<span>,{$ixirPlans[30].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[30].best.save}<span class="ixir-wh-save">%{$ixirPlans[30].best.save} tasarruf</span>{/if}
    </div>
    <div class="ixir-wh-billing">
     <button type="button" class="ixir-wh-billing-btn" aria-expanded="false" aria-controls="ixir-wh-bill-premium">Ödeme
      Planları</button>
     <div class="ixir-wh-billing-pop" id="ixir-wh-bill-premium" role="dialog" aria-label="Premium ödeme planı">
      <div class="ixir-wh-billing-top">
       <strong>Premium Planı</strong>
       <button type="button" class="ixir-wh-billing-close" aria-label="Kapat">&times;</button>
      </div>
      <table>
       <thead>
        <tr>
         <th>Periyot</th>
         <th>Aylık</th>
         <th>Toplam</th>
        </tr>
       </thead>
       <tbody>
        {foreach $ixirPlans[30].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
         <td>{$ixirCycle.label}</td>
         <td>{$ixirCycle.monthly} TL</td>
         <td>{$ixirCycle.total} TL</td>
        </tr>{/foreach}
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-pid="30" data-name="Premium" data-product="Kurumsal Mail Hosting"
     data-billingcycle="{$ixirPlans[30].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <div class="ixir-wh-quota">
     <div><i class="fas fa-hdd" aria-hidden="true"></i><span>Disk Alanı</span><b>500 GB</b></div>
     <div><i class="fas fa-envelope" aria-hidden="true"></i><span>E-posta Sayısı</span><b>300 Adet</b></div>
    </div>
   </article>
  </div>
  <div class="ixir-wh-shared-box">
   <div class="ixir-wh-shared-head">
    <p class="ixir-wh-shared-label">Tüm paketlerde ortak bulunan özellikler</p>
    <span>Hangi paketi seçerseniz seçin, aşağıdaki özelliklerin tamamı dahildir.</span>
   </div>
   <ul class="ixir-wh-shared ixir-wh-shared--5 ixir-wh-shared--click" id="ixir-km-shared" data-visible="10">
    <li><i class="fas fa-globe" aria-hidden="true"></i>1 Adet Alan Adı<span class="ixir-wh-tip"><button type="button"
       class="ixir-wh-tip-btn" aria-label="1 Adet Alan Adı açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Şirket alan adına özel
       e-posta</span></span></li>
    <li><i class="fas fa-star-and-crescent" aria-hidden="true"></i>%100 KVKK Uyumlu<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="%100 KVKK Uyumlu açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Tüm yasal mevzuata
       uygun
       olun.</span></span></li>
    <li><i class="fas fa-bug" aria-hidden="true"></i>AI Destekli Anti-Spam<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Yapay Zeka Destekli Anti-Spam açıklaması"><i
        class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Spam
       iletileri size ulaşmadan engelleyin.</span></span></li>
    <li><i class="fas fa-calendar-alt" aria-hidden="true"></i>Gelişmiş Paylaşımlı Takvim<span
      class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
       aria-label="Gelişmiş Paylaşımlı Takvim açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Önemli günleri,
       toplantı ve
       tarihleri not alın.</span></span></li>
    <li><i class="fas fa-users" aria-hidden="true"></i>Ekip Yönetim Uygulamaları<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Ekip Yönetim Uygulamaları açıklaması"><i
        class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">İş
       süreçlerinizi daha verimli hale getirin.</span></span></li>
    <li><i class="fas fa-comments" aria-hidden="true"></i>Ekip içi Mesajlaşma<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Ekip içi Mesajlaşma açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Tek noktadan iletişim
       sağlayın.</span></span></li>
    <li><i class="fas fa-shield-alt" aria-hidden="true"></i>Gelişmiş Antivirüs<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Gelişmiş Antivirüs açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Güvenli mail
       alışverişi</span></span></li>
    <li><i class="fas fa-laptop" aria-hidden="true"></i>%100 Exchange Uyumlu<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="%100 Exchange Uyumlu açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Tüm cihazlarla senkronize
       olun.</span></span></li>
    <li><i class="fas fa-folder-open" aria-hidden="true"></i>Dosya Paylaşımı<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Dosya Paylaşımı açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Büyük dosyaları e-posta eki yerine
       güvenli paylaşım bağlantısıyla gönderin, ekibinizle ortak klasörler oluşturun.</span></span></li>
    <li><i class="fas fa-sync-alt" aria-hidden="true"></i>Mobil & Desktop Sync<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Mobil & Desktop Sync açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">E-posta, takvim ve kişileriniz
       telefon, tablet ve bilgisayarınız arasında anlık olarak senkronize edilir.</span></span></li>
    <li><i class="fas fa-address-book" aria-hidden="true"></i>Gelişmiş Adres Defteri<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Gelişmiş Adres Defteri açıklaması"><i
        class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box"
       role="tooltip">Kişilerinizi
       gruplar hâlinde yönetin, şirket geneli ortak adres defterini tüm ekibinizle
       paylaşın.</span></span></li>
    <li><i class="fas fa-calendar-check" aria-hidden="true"></i>Kişisel Takvim ve Adres Defteri<span
      class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
       aria-label="Kişisel Takvim ve Adres Defteri açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Her kullanıcıya
       özel takvim ve kişi
       listesi ile toplantılarınızı ve iletişim bilgilerinizi tek yerden yönetin.</span></span></li>
    <li><i class="fas fa-user-friends" aria-hidden="true"></i>Gelişmiş Grup Özellikleri<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Gelişmiş Grup Özellikleri açıklaması"><i
        class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box"
       role="tooltip">Departmanlara özel
       dağıtım listeleri ve ortak posta kutuları oluşturun, tek adrese gelen
       e-postaları ekibe dağıtın.</span></span></li>
    <li><i class="fas fa-key" aria-hidden="true"></i>2FA Çift Faktörlü Doğrulama<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="2FA Çift Faktörlü Doğrulama açıklaması"><i
        class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box"
       role="tooltip">Şifrenize ek olarak
       telefonunuza gelen doğrulama koduyla giriş yapılır, şifre ele geçirilse bile
       hesabınız korunur.</span></span></li>
    <li><i class="fas fa-fire-alt" aria-hidden="true"></i>IDS & IPS Firewall<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="IDS & IPS Firewall açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Saldırı tespit (IDS) ve önleme
       (IPS) sistemleri, şüpheli bağlantıları sunucuya ulaşmadan tespit edip engeller.</span></span></li>
    <li><i class="fas fa-globe-americas" aria-hidden="true"></i>Her Yerden Erişim<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Her Yerden Erişim açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Web arayüzü,
       Outlook veya mobil
       uygulamalar üzerinden e-postalarınıza internet olan her yerden ulaşın.</span></span></li>
    <li><i class="fas fa-paper-plane" aria-hidden="true"></i>E-posta Gönderi Takibi<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="E-posta Gönderi Takibi açıklaması"><i
        class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box"
       role="tooltip">Gönderdiğiniz
       e-postaların karşı tarafa iletilip iletilmediğini teslim kayıtları üzerinden takip
       edin.</span></span></li>
    <li><i class="fas fa-user-slash" aria-hidden="true"></i>İzinli ve Kara Liste Yönetimi<span
      class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
       aria-label="İzinli ve Kara Liste Yönetimi açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Güvendiğiniz
       göndericileri izinli
       listeye ekleyin, istenmeyen adres ve alan adlarını kalıcı olarak engelleyin.</span></span></li>
    <li><i class="fas fa-video" aria-hidden="true"></i>Takım Sohbeti & Konferans<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Takım Sohbeti & Konferans açıklaması"><i
        class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box"
       role="tooltip">Ekibinizle anlık
       mesajlaşın, tek tıkla sesli ve görüntülü toplantılar başlatın.</span></span></li>
    <li><i class="fas fa-calendar-check" aria-hidden="true"></i>Kişisel Takvim ve Adres Defteri<span
      class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
       aria-label="Kişisel Takvim ve Adres Defteri açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Takviminizi ve
       kişilerinizi
       dilediğiniz ekip arkadaşlarınızla paylaşarak ortak planlama yapın.</span></span></li>
    <li><i class="fas fa-filter" aria-hidden="true"></i>Web Tabanlı Kural Yönetimi<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Web Tabanlı Kural Yönetimi açıklaması"><i
        class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Gelen
       e-postaları gönderene, konuya veya içeriğe göre otomatik olarak klasörlere taşıyan kuralları web
       arayüzünden
       oluşturun.</span></span></li>
    <li><i class="fas fa-reply-all" aria-hidden="true"></i>Otomatik Yanıtlama<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="Otomatik Yanıtlama açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">İzin veya tatil dönemlerinde gelen
       e-postalara belirlediğiniz mesajla otomatik yanıt verin.</span></span></li>
    <li><i class="fas fa-clock" aria-hidden="true"></i>%99 Uptime Garantisi<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="%99 Uptime Garantisi açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Yedekli altyapımız sayesinde
       e-posta hizmetiniz %99 çalışma süresi garantisiyle kesintisiz hizmet verir.</span></span></li>
   </ul>
   <div class="ixir-wh-shared-more">
    <button type="button" class="ixir-wh-shared-more-btn" aria-controls="ixir-km-shared" aria-expanded="false">
     <span class="ixir-wh-shared-more-text">Diğer Özellikler</span>
     <span class="ixir-wh-shared-more-count">+10</span>
     <i class="fas fa-chevron-down" aria-hidden="true"></i>
    </button>
   </div>
  </div>
 </div>
</section>