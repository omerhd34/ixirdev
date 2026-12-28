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
    <i class="fas fa-cloud-upload-alt" aria-hidden="true"></i> DEPOLAMA PLANLARI
   </div>
   {include file="$template/components/Heading.tpl" title="Cloud Drive Paketleri" id="ixir-wh-plans-title" align="center"}
   <p>İhtiyacınıza uygun paketi seçin ve dosyalarınızı güvenle barındırın.</p>
  </header>
  <div class="ixir-wh-grid ixir-wh-grid--3">
   <article class="ixir-wh-plan">
    <header class="ixir-wh-plan-head">
     <h3>Budget</h3>
     <p>50 GB disk alanı ve sınırsız trafik.</p>
    </header>
    <div class="ixir-wh-price">
     {if $ixirPlans[24].best.save}<s>{$ixirPlans[24].best.was} TL</s>{/if}
     <div class="ixir-wh-amount"><b>{$ixirPlans[24].best.whole|default:'—'}</b>{if $ixirPlans[24].best}<span>,{$ixirPlans[24].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[24].best.save}<span class="ixir-wh-save">%{$ixirPlans[24].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-wh-buy" data-pid="24" data-name="Starter" data-product="Cloud Drive" data-billingcycle="{$ixirPlans[24].best.cycle|default:'annually'}"
     href="#">Satın Al</a>
    <ul class="ixir-wh-specs">
     <li><span>Disk Alanı(GB)</span><b>50</b></li>
     <li><span>Kullanıcı Sayısı</span><b>Tek</b></li>
     <li><span>Trafik</span><b>Sınırsız</b></li>
     <li><span>Mobil Senkronizasyon</span><b><i class="fas fa-check"></i></b></li>
     <li><span>Desktop Senkronizasyon</span><b><i class="fas fa-check"></i></b></li>
    </ul>
   </article>
   <article class="ixir-wh-plan ixir-wh-plan--best">
    <span class="ixir-wh-badge">En İyi Tercih</span>
    <header class="ixir-wh-plan-head">
     <h3>Growth</h3>
     <p>100 GB disk alanı ve sınırsız trafik.</p>
    </header>
    <div class="ixir-wh-price">
     {if $ixirPlans[25].best.save}<s>{$ixirPlans[25].best.was} TL</s>{/if}
     <div class="ixir-wh-amount"><b>{$ixirPlans[25].best.whole|default:'—'}</b>{if $ixirPlans[25].best}<span>,{$ixirPlans[25].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[25].best.save}<span class="ixir-wh-save">%{$ixirPlans[25].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-wh-buy" data-pid="25" data-name="Growth" data-product="Cloud Drive" data-billingcycle="{$ixirPlans[25].best.cycle|default:'annually'}"
     href="#">Satın Al</a>
    <ul class="ixir-wh-specs">
     <li><span>Disk Alanı(GB)</span><b>100</b></li>
     <li><span>Kullanıcı Sayısı</span><b>Tek</b></li>
     <li><span>Trafik</span><b>Sınırsız</b></li>
     <li><span>Mobil Senkronizasyon</span><b><i class="fas fa-check"></i></b></li>
     <li><span>Desktop Senkronizasyon</span><b><i class="fas fa-check"></i></b></li>
    </ul>
   </article>
   <article class="ixir-wh-plan">
    <header class="ixir-wh-plan-head">
     <h3>Professional</h3>
     <p>250 GB disk alanı ve sınırsız trafik.</p>
    </header>
    <div class="ixir-wh-price">
     {if $ixirPlans[26].best.save}<s>{$ixirPlans[26].best.was} TL</s>{/if}
     <div class="ixir-wh-amount"><b>{$ixirPlans[26].best.whole|default:'—'}</b>{if $ixirPlans[26].best}<span>,{$ixirPlans[26].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[26].best.save}<span class="ixir-wh-save">%{$ixirPlans[26].best.save} tasarruf</span>{/if}
    </div>
    <a class="ixir-wh-buy" data-pid="26" data-name="Advanced" data-product="Cloud Drive" data-billingcycle="{$ixirPlans[26].best.cycle|default:'annually'}"
     href="#">Satın Al</a>
    <ul class="ixir-wh-specs">
     <li><span>Disk Alanı(GB)</span><b>250</b></li>
     <li><span>Kullanıcı Sayısı</span><b>Tek</b></li>
     <li><span>Trafik</span><b>Sınırsız</b></li>
     <li><span>Mobil Senkronizasyon</span><b><i class="fas fa-check"></i></b></li>
     <li><span>Desktop Senkronizasyon</span><b><i class="fas fa-check"></i></b></li>
    </ul>
   </article>
  </div>
 </div>
</section>