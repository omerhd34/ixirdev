<section class="ixir-wh-plans ixir-sp-plans ixir-slide ixir-slide--right is-slide-on" id="sitepratik-paketleri"
 aria-labelledby="sitepratik-paketleri-title">
 <script>
  {literal}
   (function() {
    var root = document.getElementById('sitepratik-paketleri') || document.getElementById('ixir-wh-plans');
    if (!root || !window.IntersectionObserver) return;
    if (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
    if (window.matchMedia && window.matchMedia('(max-width: 1024px)').matches) return;
    root.classList.add('is-armed');
   })();
  {/literal}
 </script>
 <div class="container">
  <header class="ixir-wh-plans-head ixir-sp-plans-head">
   <div class="ixir-badge-pill ixir-ssl-badge-pill">
    <i class="fas fa-magic" aria-hidden="true"></i> SİTEPRATİK PAKETLERİ
   </div>
   {include file="$template/components/Heading.tpl" title="SitePratik Paketleri" id="sitepratik-paketleri-title" align="center"}
   <p>İhtiyacınıza uygun paketi seçin, sitenizi dakikalar içinde hemen yayına alın.</p>
  </header>
  <div class="ixir-wh-grid ixir-sp-grid ixir-wh-grid--3 ixir-sp-grid--3">
   <article class="ixir-wh-plan ixir-sp-plan">
    <header class="ixir-sp-plan-head ixir-wh-plan-head">
     <h3>Budget</h3>
     <p>En iyi başlangıcı yapın.</p>
    </header>
    <div class="ixir-sp-price ixir-wh-price">
     {if $ixirPlans[52].best.save}<s>{$ixirPlans[52].best.was} TL</s>{/if}
     <div class="ixir-sp-amount ixir-wh-amount"><b>{$ixirPlans[52].best.whole|default:'—'}</b>{if $ixirPlans[52].best}<span>,{$ixirPlans[52].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[52].best.save}<span class="ixir-sp-save ixir-wh-save">%{$ixirPlans[52].best.save} tasarruf</span>{/if}
    </div>
    <div class="ixir-sp-billing ixir-wh-billing">
     <button type="button" class="ixir-sp-billing-btn ixir-wh-billing-btn" aria-expanded="false"
      aria-controls="ixir-wh-bill-starter">Ödeme
      Planları</button>
     <div class="ixir-sp-billing-pop ixir-wh-billing-pop" id="ixir-wh-bill-starter" role="dialog"
      aria-label="Starter ödeme planı">
      <div class="ixir-wh-billing-top">
       <strong>Starter Planı</strong>
       <button type="button" class="ixir-sp-billing-close ixir-wh-billing-close" aria-label="Kapat">&times;</button>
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
        {foreach $ixirPlans[52].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
         <td>{$ixirCycle.label}</td>
         <td>{$ixirCycle.monthly} TL</td>
         <td>{$ixirCycle.total} TL</td>
        </tr>{/foreach}
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-pid="52" data-name="Starter" data-product="Site Pratik" data-billingcycle="{$ixirPlans[52].best.cycle|default:'annually'}"
     href="#">Satın Al</a>
    <ul class="ixir-sp-specs ixir-wh-specs">
     <li><span>Web Alanı(GB)</span><b>1</b></li>
     <li><span>E-Posta Sayısı</span><b>5</b></li>
     <li><span>Aylık Trafik(GB)</span><b>10</b></li>
     <li><span>Günlük AI İçerik Üretim Sayısı</span><b>5</b></li>
    </ul>
   </article>
   <article class="ixir-wh-plan ixir-sp-plan ixir-wh-plan--best ixir-sp-plan--best">
    <span class="ixir-sp-badge ixir-wh-badge">En İyi Tercih</span>
    <header class="ixir-sp-plan-head ixir-wh-plan-head">
     <h3>Growth</h3>
     <p>Profesyonel bir site açın.</p>
    </header>
    <div class="ixir-sp-price ixir-wh-price">
     {if $ixirPlans[53].best.save}<s>{$ixirPlans[53].best.was} TL</s>{/if}
     <div class="ixir-sp-amount ixir-wh-amount"><b>{$ixirPlans[53].best.whole|default:'—'}</b>{if $ixirPlans[53].best}<span>,{$ixirPlans[53].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[53].best.save}<span class="ixir-sp-save ixir-wh-save">%{$ixirPlans[53].best.save} tasarruf</span>{/if}
    </div>
    <div class="ixir-sp-billing ixir-wh-billing">
     <button type="button" class="ixir-sp-billing-btn ixir-wh-billing-btn" aria-expanded="false"
      aria-controls="ixir-wh-bill-growth">Ödeme
      Planları</button>
     <div class="ixir-sp-billing-pop ixir-wh-billing-pop" id="ixir-wh-bill-growth" role="dialog"
      aria-label="Growth ödeme planı">
      <div class="ixir-wh-billing-top">
       <strong>Growth Planı</strong>
       <button type="button" class="ixir-sp-billing-close ixir-wh-billing-close" aria-label="Kapat">&times;</button>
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
        {foreach $ixirPlans[53].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
         <td>{$ixirCycle.label}</td>
         <td>{$ixirCycle.monthly} TL</td>
         <td>{$ixirCycle.total} TL</td>
        </tr>{/foreach}
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-pid="53" data-name="Growth" data-product="Site Pratik" data-billingcycle="{$ixirPlans[53].best.cycle|default:'annually'}"
     href="#">Satın Al</a>
    <ul class="ixir-sp-specs ixir-wh-specs">
     <li><span>Web Alanı(GB)</span><b>3</b></li>
     <li><span>E-Posta Sayısı</span><b>10</b></li>
     <li><span>Aylık Trafik(GB)</span><b>100</b></li>
     <li><span>Günlük AI İçerik Üretim Sayısı</span><b>10</b></li>
    </ul>
   </article>
   <article class="ixir-wh-plan ixir-sp-plan">
    <header class="ixir-sp-plan-head ixir-wh-plan-head">
     <h3>Professional</h3>
     <p>İşinizi internete taşıyın.</p>
    </header>
    <div class="ixir-sp-price ixir-wh-price">
     {if $ixirPlans[54].best.save}<s>{$ixirPlans[54].best.was} TL</s>{/if}
     <div class="ixir-sp-amount ixir-wh-amount"><b>{$ixirPlans[54].best.whole|default:'—'}</b>{if $ixirPlans[54].best}<span>,{$ixirPlans[54].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
     {if $ixirPlans[54].best.save}<span class="ixir-sp-save ixir-wh-save">%{$ixirPlans[54].best.save} tasarruf</span>{/if}
    </div>
    <div class="ixir-sp-billing ixir-wh-billing">
     <button type="button" class="ixir-sp-billing-btn ixir-wh-billing-btn" aria-expanded="false"
      aria-controls="ixir-wh-bill-advanced">Ödeme Planları</button>
     <div class="ixir-sp-billing-pop ixir-wh-billing-pop" id="ixir-wh-bill-advanced" role="dialog"
      aria-label="Advanced ödeme planı">
      <div class="ixir-wh-billing-top">
       <strong>Advanced Planı</strong>
       <button type="button" class="ixir-sp-billing-close ixir-wh-billing-close" aria-label="Kapat">&times;</button>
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
        {foreach $ixirPlans[54].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
         <td>{$ixirCycle.label}</td>
         <td>{$ixirCycle.monthly} TL</td>
         <td>{$ixirCycle.total} TL</td>
        </tr>{/foreach}
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-pid="54" data-name="Advanced" data-product="Site Pratik"
     data-billingcycle="{$ixirPlans[54].best.cycle|default:'annually'}" href="#">Satın Al</a>
    <ul class="ixir-sp-specs ixir-wh-specs">
     <li><span>Web Alanı(GB)</span><b>Limitsiz</b></li>
     <li><span>E-Posta Sayısı</span><b>Limitsiz</b></li>
     <li><span>Aylık Trafik(GB)</span><b>Limitsiz</b></li>
     <li><span>Günlük AI İçerik Üretim Sayısı</span><b>15</b></li>
    </ul>
   </article>
  </div>
  <div class="ixir-wh-shared-box ixir-sp-shared-box">
   <div class="ixir-wh-shared-head ixir-sp-shared-head">
    <p class="ixir-wh-shared-label ixir-sp-shared-label">Tüm paketlerde ortak bulunan özellikler</p>
    <span>Hangi paketi seçerseniz seçin, aşağıdaki özelliklerin tamamı dahildir.</span>
   </div>
   <ul class="ixir-wh-shared ixir-sp-shared ixir-wh-shared--click ixir-sp-shared--click">
    <li><i class="fas fa-globe" aria-hidden="true"></i>1 Adet Web Sitesi</li>
    <li><i class="fas fa-robot" aria-hidden="true"></i>Yapay Zeka ile Web Sitesi Oluşturma</li>
    <li><i class="fas fa-palette" aria-hidden="true"></i>220+ Hazır Şablon</li>
    <li><i class="fas fa-lock" aria-hidden="true"></i>Ücretsiz SSL Sertifikası</li>
    <li><i class="fas fa-layer-group" aria-hidden="true"></i>Limitsiz Altsayfa Oluşturma</li>
    <li><i class="fas fa-images" aria-hidden="true"></i>Resim Galerisi</li>
    <li><i class="fas fa-language" aria-hidden="true"></i>Birçok Dil Desteği</li>
    <li><i class="fas fa-mobile-alt" aria-hidden="true"></i>Mobil Uyumlu Tasarımlar(Responsive)</li>
   </ul>
  </div>
 </div>
</section>