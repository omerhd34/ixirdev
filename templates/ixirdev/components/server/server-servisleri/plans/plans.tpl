 <section class="ixir-wh-plans ixir-ss-plans-section ixir-slide ixir-slide--right is-slide-on" id="ixir-ss-plans"
  aria-labelledby="ixir-ss-plans-title">
  <script>
   {literal}
    (function() {
     var root = document.getElementById('ixir-ss-plans') || document.getElementById('ixir-wh-plans');
     if (!root || !window.IntersectionObserver) return;
     if (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
     if (window.matchMedia && window.matchMedia('(max-width: 1024px)').matches) return;
     root.classList.add('is-armed');
    })();
   {/literal}
  </script>
  <div class="container">
   <header class="ixir-wh-plans-head ixir-ss-plans-head">
    <div class="ixir-badge-pill ixir-ssl-badge-pill">
     <i class="fas fa-headset" aria-hidden="true"></i> DESTEK PAKETLERİ
    </div>
    {include file="$template/components/Heading.tpl" title="Server Destek Paketleri" id="ixir-ss-plans-title" align="center"}
    <p>İhtiyacınıza en uygun destek paketine kolayca karar verin.</p>
   </header>
   <div class="ixir-wh-grid ixir-ss-grid ixir-wh-grid--3 ixir-ss-grid--3">
    <article class="ixir-wh-plan ixir-ss-plan">
     <header class="ixir-ss-plan-head ixir-wh-plan-head">
      <h3>Budget</h3>
     </header>
     <div class="ixir-ss-price ixir-wh-price">
      {if $ixirPlans[55].best.save}<s>{$ixirPlans[55].best.was} TL</s>{/if}
      <div class="ixir-ss-amount ixir-wh-amount"><b>{$ixirPlans[55].best.whole|default:'—'}</b>{if $ixirPlans[55]}<span>,{$ixirPlans[55].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     </div>
     <a class="ixir-ss-buy ixir-wh-buy" data-pid="55" data-name="Starter" data-product="Server Servisleri"
      data-billingcycle="{$ixirPlans[55].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-ss-specs ixir-wh-specs">
      <li><span>Genel Performans Optimizasyonu</span><b><i class="fas fa-times" aria-label="Yok"></i></b></li>
      <li><span>Zararlı Yazılım Taraması</span><b><i class="fas fa-times" aria-label="Yok"></i></b></li>
      <li><span>Ek Bileşen Kurulumu (Panel/OS Destekli)</span><b><i class="fas fa-times" aria-label="Yok"></i></b></li>
      <li><span>Sanallaştırma Desteği</span><b><i class="fas fa-times" aria-label="Yok"></i></b></li>
      <li><span>Ek Bileşen/Servis Ayarları</span><b><i class="fas fa-times" aria-label="Yok"></i></b></li>
      <li><span>7/24 Sunucu/Servis İzleme</span><b><i class="fas fa-times" aria-label="Yok"></i></b></li>
      <li><span>7/24 Sunucu/Servis Müdahale</span><b><i class="fas fa-times" aria-label="Yok"></i></b></li>
      <li><span>Destek Masası</span><b>Ticket</b></li>
      <li><span>Destek Saat Aralıkları</span><b>08:30 - 18:00</b></li>
      <li><span>Ortalama Yanıt Süresi</span><b>5 Saat</b></li>
     </ul>
    </article>

    <article class="ixir-wh-plan ixir-ss-plan ixir-wh-plan--best ixir-ss-plan--best">
     <span class="ixir-ss-badge ixir-wh-badge">En İyi Tercih</span>
     <header class="ixir-ss-plan-head ixir-wh-plan-head">
      <h3>Growth</h3>
     </header>
     <div class="ixir-ss-price ixir-wh-price">
      {if $ixirPlans[56].best.save}<s>{$ixirPlans[56].best.was} TL</s>{/if}
      <div class="ixir-ss-amount ixir-wh-amount"><b>{$ixirPlans[56].best.whole|default:'—'}</b>{if $ixirPlans[56]}<span>,{$ixirPlans[56].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     </div>
     <a class="ixir-ss-buy ixir-wh-buy" data-pid="56" data-name="Growth" data-product="Server Servisleri"
      data-billingcycle="{$ixirPlans[56].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-ss-specs ixir-wh-specs">
      <li><span>Genel Performans Optimizasyonu</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>Zararlı Yazılım Taraması</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>Ek Bileşen Kurulumu (Panel/OS Destekli)</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>Sanallaştırma Desteği</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>Ek Bileşen/Servis Ayarları</span><b><i class="fas fa-times" aria-label="Yok"></i></b></li>
      <li><span>7/24 Sunucu/Servis İzleme</span><b><i class="fas fa-times" aria-label="Yok"></i></b></li>
      <li><span>7/24 Sunucu/Servis Müdahale</span><b><i class="fas fa-times" aria-label="Yok"></i></b></li>
      <li><span>Destek Masası</span><b>Ticket / E-Posta</b></li>
      <li><span>Destek Saat Aralıkları</span><b>08:30 - 03:00</b></li>
      <li><span>Ortalama Yanıt Süresi</span><b>3 Saat</b></li>
     </ul>
    </article>

    <article class="ixir-wh-plan ixir-ss-plan">
     <header class="ixir-ss-plan-head ixir-wh-plan-head">
      <h3>Professional</h3>
     </header>
     <div class="ixir-ss-price ixir-wh-price">
      {if $ixirPlans[57].best.save}<s>{$ixirPlans[57].best.was} TL</s>{/if}
      <div class="ixir-ss-amount ixir-wh-amount"><b>{$ixirPlans[57].best.whole|default:'—'}</b>{if $ixirPlans[57]}<span>,{$ixirPlans[57].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     </div>
     <a class="ixir-ss-buy ixir-wh-buy" data-pid="57" data-name="Advanced" data-product="Server Servisleri"
      data-billingcycle="{$ixirPlans[57].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-ss-specs ixir-wh-specs">
      <li><span>Genel Performans Optimizasyonu</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>Zararlı Yazılım Taraması</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>Ek Bileşen Kurulumu (Panel/OS Destekli)</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>Sanallaştırma Desteği</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>Ek Bileşen/Servis Ayarları</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>7/24 Sunucu/Servis İzleme</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>7/24 Sunucu/Servis Müdahale</span><b><i class="fas fa-check" aria-label="Var"></i></b></li>
      <li><span>Destek Masası</span><b>Ticket / E-posta / Telefon</b></li>
      <li><span>Destek Saat Aralıkları</span><b>7/24</b></li>
      <li><span>Ortalama Yanıt Süresi</span><b>1 Saat</b></li>
     </ul>
    </article>

   </div>
   <div class="ixir-ss-shared-box ixir-wh-shared-box">
    <div class="ixir-ss-shared-head ixir-wh-shared-head">
     <p class="ixir-ss-shared-label ixir-wh-shared-label">Tüm paketlerde ortak bulunan özellikler</p>
     <span>Hangi paketi seçerseniz seçin, aşağıdaki özelliklerin tamamı dahildir.</span>
    </div>
    <ul class="ixir-ss-shared ixir-wh-shared ixir-ss-shared--click ixir-wh-shared--click ixir-wh-shared--5"
     id="ixir-wh-shared-list" data-visible="10">
     <li><i class="fas fa-server" aria-hidden="true"></i>İlk Kurulum</li>
     <li><i class="fas fa-power-off" aria-hidden="true"></i>Yeniden Kurulum</li>
     <li><i class="fas fa-sync-alt" aria-hidden="true"></i>İşletim Sistemi Güncelleme</li>
     <li><i class="fas fa-sliders-h" aria-hidden="true"></i>Kontrol Paneli Güncelleme</li>
     <li><i class="fas fa-truck" aria-hidden="true"></i>Sunucu Taşıma Desteği</li>
     <li><i class="fas fa-terminal" aria-hidden="true"></i>İşletim Sistemi Desteği</li>
     <li><i class="fas fa-columns" aria-hidden="true"></i>Kontrol Panel Desteği</li>
     <li><i class="fas fa-network-wired" aria-hidden="true"></i>Sunucu Servisleri Desteği</li>
     <li><i class="fas fa-tachometer-alt" aria-hidden="true"></i>Sunucu Servisleri Optimizasyonu</li>
     <li><i class="fas fa-fire-alt" aria-hidden="true"></i>Software Firewall Ayarları</li>
     <li><i class="fas fa-shield-alt" aria-hidden="true"></i>Spam / Anti-Spam Ayarları</li>
     <li><i class="fas fa-envelope" aria-hidden="true"></i>E-Posta Problemleri</li>
     <li><i class="fas fa-life-ring" aria-hidden="true"></i>7/24 Olağanüstü Durum Desteği</li>
    </ul>
    <div class="ixir-wh-shared-more">
     <button type="button" class="ixir-wh-shared-more-btn" aria-controls="ixir-wh-shared-list" aria-expanded="false">
      <span class="ixir-wh-shared-more-text">Diğer Özellikler</span>
      <span class="ixir-wh-shared-more-count">+3</span>
      <i class="fas fa-chevron-down" aria-hidden="true"></i>
     </button>
    </div>
   </div>
  </div>
</section>