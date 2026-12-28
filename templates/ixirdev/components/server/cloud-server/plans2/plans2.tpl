<section class="ixir-cs-plans ixir-cs-pro ixir-wh-plans ixir-slide ixir-slide--left is-slide-on" id="ixir-cs-pro-plans"
 aria-labelledby="ixir-cs-pro-plans-title">
 <script>
  {literal}
   (function() {
    var root = document.getElementById('ixir-cs-pro-plans');
    if (!root || !window.IntersectionObserver) return;
    if (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
    if (window.matchMedia && window.matchMedia('(max-width: 1024px)').matches) return;
    root.classList.add('is-armed');
   })();
  {/literal}
 </script>
 <div class="container">
  <header class="ixir-cs-plans-head ixir-wh-plans-head">
   <div class="ixir-badge-pill ixir-ssl-badge-pill">
    <i class="fas fa-microchip" aria-hidden="true"></i> PRO CLOUD SERİSİ
   </div>
   <div class="ixir-cs-title">
    {include file="$template/components/Heading.tpl" title="Daha Güçlü Cloud Server mı Arıyorsunuz?" id="ixir-cs-pro-plans-title" align="center"}
   </div>
   <p>Kurumsal uygulamalar, yüksek trafik ve kritik sistemler için tasarlanan Pro Cloud Server paketlerini
    inceleyin.</p>
  </header>
  <div class="ixir-cs-grid ixir-wh-grid">
   <article class="ixir-cs-plan ixir-wh-plan">
    <header class="ixir-cs-plan-head ixir-wh-plan-head">
     <h3>Budget</h3>
     <p>Profesyonel projelere güçlü bir başlangıç için</p>
    </header>
    <div class="ixir-cs-price ixir-wh-price">
     {if $ixirPlans[40].best.save}<s>{$ixirPlans[40].best.was} TL</s>{/if}
     <div class="ixir-cs-amount ixir-wh-amount"><b>{$ixirPlans[40].best.whole|default:'—'}</b>{if $ixirPlans[40].best && $ixirPlans[40].best.fraction != '00'}<span>,{$ixirPlans[40].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[40].best.save}<span class="ixir-cs-save ixir-wh-save">%{$ixirPlans[40].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-cs-buy ixir-wh-buy" data-pid="40" data-name="Starter" data-product="Pro Cloud Server"
     data-billingcycle="{$ixirPlans[40].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <ul class="ixir-cs-specs ixir-wh-specs">
     <li><span>İşlemci</span><b>4 Core CPU</b></li>
     <li><span>RAM boyutu</span><b>8 GB</b></li>
     <li><span>SSD disk boyutu</span><b>140 GB</b></li>
    </ul>
   </article>
   <article class="ixir-cs-plan ixir-wh-plan ixir-cs-plan--best ixir-wh-plan--best">
    <span class="ixir-cs-badge ixir-wh-badge">En Popüler</span>
    <header class="ixir-cs-plan-head ixir-wh-plan-head">
     <h3>Economy</h3>
     <p>Yoğun trafikli siteler ve uygulamalar için</p>
    </header>
    <div class="ixir-cs-price ixir-wh-price">
     {if $ixirPlans[41].best.save}<s>{$ixirPlans[41].best.was} TL</s>{/if}
     <div class="ixir-cs-amount ixir-wh-amount"><b>{$ixirPlans[41].best.whole|default:'—'}</b>{if $ixirPlans[41].best && $ixirPlans[41].best.fraction != '00'}<span>,{$ixirPlans[41].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[41].best.save}<span class="ixir-cs-save ixir-wh-save">%{$ixirPlans[41].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-cs-buy ixir-wh-buy" data-pid="41" data-name="Essential" data-product="Pro Cloud Server"
     data-billingcycle="{$ixirPlans[41].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <ul class="ixir-cs-specs ixir-wh-specs">
     <li><span>İşlemci</span><b>4 Core CPU</b></li>
     <li><span>RAM boyutu</span><b>12 GB</b></li>
     <li><span>SSD disk boyutu</span><b>160 GB</b></li>
    </ul>
   </article>
   <article class="ixir-cs-plan ixir-wh-plan">
    <header class="ixir-cs-plan-head ixir-wh-plan-head">
     <h3>Professional</h3>
     <p>E-ticaret ve veritabanı ağırlıklı projeler için</p>
    </header>
    <div class="ixir-cs-price ixir-wh-price">
     {if $ixirPlans[42].best.save}<s>{$ixirPlans[42].best.was} TL</s>{/if}
     <div class="ixir-cs-amount ixir-wh-amount"><b>{$ixirPlans[42].best.whole|default:'—'}</b>{if $ixirPlans[42].best && $ixirPlans[42].best.fraction != '00'}<span>,{$ixirPlans[42].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[42].best.save}<span class="ixir-cs-save ixir-wh-save">%{$ixirPlans[42].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-cs-buy ixir-wh-buy" data-pid="42" data-name="Advanced" data-product="Pro Cloud Server"
     data-billingcycle="{$ixirPlans[42].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <ul class="ixir-cs-specs ixir-wh-specs">
     <li><span>İşlemci</span><b>6 Core CPU</b></li>
     <li><span>RAM boyutu</span><b>16 GB</b></li>
     <li><span>SSD disk boyutu</span><b>180 GB</b></li>
    </ul>
   </article>
   <article class="ixir-cs-plan ixir-wh-plan">
    <header class="ixir-cs-plan-head ixir-wh-plan-head">
     <h3>Extreme</h3>
     <p>Kurumsal ve kritik iş yükleri için</p>
    </header>
    <div class="ixir-cs-price ixir-wh-price">
     {if $ixirPlans[43].best.save}<s>{$ixirPlans[43].best.was} TL</s>{/if}
     <div class="ixir-cs-amount ixir-wh-amount"><b>{$ixirPlans[43].best.whole|default:'—'}</b>{if $ixirPlans[43].best && $ixirPlans[43].best.fraction != '00'}<span>,{$ixirPlans[43].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[43].best.save}<span class="ixir-cs-save ixir-wh-save">%{$ixirPlans[43].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-cs-buy ixir-wh-buy" data-pid="43" data-name="Premium" data-product="Pro Cloud Server"
     data-billingcycle="{$ixirPlans[43].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <ul class="ixir-cs-specs ixir-wh-specs">
     <li><span>İşlemci</span><b>8 Core CPU</b></li>
     <li><span>RAM boyutu</span><b>32 GB</b></li>
     <li><span>SSD disk boyutu</span><b>240 GB</b></li>
    </ul>
   </article>
  </div>
  <div class="ixir-cs-shared-box ixir-wh-shared-box">
   <div class="ixir-cs-shared-head ixir-wh-shared-head">
    <p class="ixir-cs-shared-label ixir-wh-shared-label">Tüm paketlerde ortak bulunan özellikler</p>
    <span>Hangi paketi seçerseniz seçin, aşağıdaki özelliklerin tamamı dahildir.</span>
   </div>
   <ul class="ixir-cs-shared ixir-wh-shared">
    <li><i class="fab fa-linux" aria-hidden="true"></i>Linux</li>
    <li><i class="fab fa-windows" aria-hidden="true"></i>Windows</li>
    <li><i class="fas fa-exchange-alt" aria-hidden="true"></i>Limitsiz Trafik</li>
    <li><i class="fas fa-network-wired" aria-hidden="true"></i>1 adet IP Adresi</li>
    <li><i class="fas fa-bolt" aria-hidden="true"></i>60 Saniyede Otomatik Kurulum</li>
    <li><i class="fas fa-history" aria-hidden="true"></i>Yedekleme Opsiyonel</li>
    <li><i class="fas fa-desktop" aria-hidden="true"></i>Ücretsiz Yönetim Paneli</li>
    <li><i class="fas fa-map-marker-alt" aria-hidden="true"></i>İstanbul Lokasyon</li>
    <li><i class="fas fa-server" aria-hidden="true"></i>Tier III+ Veri Merkezi</li>
    <li><i class="fas fa-award" aria-hidden="true"></i>ISO 27001 Sertifikalı</li>
   </ul>
  </div>
 </div>
</section>