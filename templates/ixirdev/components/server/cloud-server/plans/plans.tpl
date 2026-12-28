<section class="ixir-wh-plans ixir-cs-plans ixir-cs-plans-section ixir-slide ixir-slide--right is-slide-on"
 id="ixir-cs-plans" aria-labelledby="ixir-cs-plans-title">
 <script>
  {literal}
   (function() {
    var root = document.getElementById('ixir-cs-plans') || document.getElementById('ixir-wh-plans');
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
    <i class="fas fa-cloud" aria-hidden="true"></i> STANDART CLOUD PLANLARI
   </div>
   {include file="$template/components/Heading.tpl" title="Standart Cloud Server Paketleri" id="ixir-cs-plans-title" align="center"}
   <p>Standart Cloud Server planlarımızı inceleyin ve hemen kullanmaya başlayın.</p>
  </header>
  <div class="ixir-cs-grid ixir-wh-grid">
   <article class="ixir-cs-plan ixir-wh-plan">
    <header class="ixir-cs-plan-head ixir-wh-plan-head">
     <h3>Budget</h3>
     <p>Küçük projeler ve test ortamları için</p>
    </header>
    <div class="ixir-cs-price ixir-wh-price">
     {if $ixirPlans[35].best.save}<s>{$ixirPlans[35].best.was} TL</s>{/if}
     <div class="ixir-cs-amount ixir-wh-amount"><b>{$ixirPlans[35].best.whole|default:'—'}</b>{if $ixirPlans[35].best && $ixirPlans[35].best.fraction != '00'}<span>,{$ixirPlans[35].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[35].best.save}<span class="ixir-cs-save ixir-wh-save">%{$ixirPlans[35].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-cs-buy ixir-wh-buy" data-pid="35" data-name="Starter" data-product="Cloud Server"
     data-billingcycle="{$ixirPlans[35].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <ul class="ixir-cs-specs ixir-wh-specs">
     <li><span>İşlemci</span><b>1 Core CPU</b></li>
     <li><span>RAM boyutu</span><b>1 GB</b></li>
     <li><span>SSD disk boyutu</span><b>20 GB</b></li>
     <li><span>İşletim sistemi</span><b>Linux</b></li>
    </ul>
   </article>
   <article class="ixir-cs-plan ixir-wh-plan">
    <header class="ixir-cs-plan-head ixir-wh-plan-head">
     <h3>Economy</h3>
     <p>Büyüyen web siteleri ve uygulamalar için</p>
    </header>
    <div class="ixir-cs-price ixir-wh-price">
     {if $ixirPlans[36].best.save}<s>{$ixirPlans[36].best.was} TL</s>{/if}
     <div class="ixir-cs-amount ixir-wh-amount"><b>{$ixirPlans[36].best.whole|default:'—'}</b>{if $ixirPlans[36].best && $ixirPlans[36].best.fraction != '00'}<span>,{$ixirPlans[36].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[36].best.save}<span class="ixir-cs-save ixir-wh-save">%{$ixirPlans[36].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-cs-buy ixir-wh-buy" data-pid="36" data-name="Essential" data-product="Cloud Server"
     data-billingcycle="{$ixirPlans[36].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <ul class="ixir-cs-specs ixir-wh-specs">
     <li><span>İşlemci</span><b>1 Core CPU</b></li>
     <li><span>RAM boyutu</span><b>2 GB</b></li>
     <li><span>SSD disk boyutu</span><b>40 GB</b></li>
     <li><span>İşletim sistemi</span><b>Linux</b></li>
    </ul>
   </article>
   <article class="ixir-cs-plan ixir-wh-plan ixir-cs-plan--best ixir-wh-plan--best">
    <span class="ixir-cs-badge ixir-wh-badge">En Popüler</span>
    <header class="ixir-cs-plan-head ixir-wh-plan-head">
     <h3>Professional</h3>
     <p>Yüksek trafikli siteler ve e-ticaret için</p>
    </header>
    <div class="ixir-cs-price ixir-wh-price">
     {if $ixirPlans[37].best.save}<s>{$ixirPlans[37].best.was} TL</s>{/if}
     <div class="ixir-cs-amount ixir-wh-amount"><b>{$ixirPlans[37].best.whole|default:'—'}</b>{if $ixirPlans[37].best && $ixirPlans[37].best.fraction != '00'}<span>,{$ixirPlans[37].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[37].best.save}<span class="ixir-cs-save ixir-wh-save">%{$ixirPlans[37].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-cs-buy ixir-wh-buy" data-pid="37" data-name="Advanced" data-product="Cloud Server"
     data-billingcycle="{$ixirPlans[37].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <ul class="ixir-cs-specs ixir-wh-specs">
     <li><span>İşlemci</span><b>2 Core CPU</b></li>
     <li><span>RAM boyutu</span><b>4 GB</b></li>
     <li><span>SSD disk boyutu</span><b>60 GB</b></li>
     <li><span>İşletim sistemi</span><b>Linux</b></li>
    </ul>
   </article>
   <article class="ixir-cs-plan ixir-wh-plan">
    <header class="ixir-cs-plan-head ixir-wh-plan-head">
     <h3>Extreme</h3>
     <p>Kurumsal uygulamalar ve yoğun iş yükleri için</p>
    </header>
    <div class="ixir-cs-price ixir-wh-price">
     {if $ixirPlans[39].best.save}<s>{$ixirPlans[39].best.was} TL</s>{/if}
     <div class="ixir-cs-amount ixir-wh-amount"><b>{$ixirPlans[39].best.whole|default:'—'}</b>{if $ixirPlans[39].best && $ixirPlans[39].best.fraction != '00'}<span>,{$ixirPlans[39].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[39].best.save}<span class="ixir-cs-save ixir-wh-save">%{$ixirPlans[39].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-cs-buy ixir-wh-buy" data-pid="39" data-name="Premium" data-product="Cloud Server"
     data-billingcycle="{$ixirPlans[39].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <ul class="ixir-cs-specs ixir-wh-specs">
     <li><span>İşlemci</span><b>4 Core CPU</b></li>
     <li><span>RAM boyutu</span><b>4 GB</b></li>
     <li><span>SSD disk boyutu</span><b>80 GB</b></li>
     <li><span>İşletim sistemi</span><b>Linux / Windows</b></li>
    </ul>
   </article>
  </div>
  <div class="ixir-cs-shared-box ixir-wh-shared-box">
   <div class="ixir-cs-shared-head ixir-wh-shared-head">
    <p class="ixir-cs-shared-label ixir-wh-shared-label">Tüm paketlerde ortak bulunan özellikler</p>
    <span>Hangi paketi seçerseniz seçin, aşağıdaki özelliklerin tamamı dahildir.</span>
   </div>
   <ul class="ixir-cs-shared ixir-wh-shared">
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