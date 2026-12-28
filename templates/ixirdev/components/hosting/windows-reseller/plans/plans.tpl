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
     <i class="fab fa-windows" aria-hidden="true"></i> WINDOWS RESELLER PLANLARI
    </div>
    {include file="$template/components/Heading.tpl" title="Windows Reseller Hosting Paketleri" id="ixir-wh-plans-title" align="center"}
    <p>Windows Reseller Hosting paketlerimiz arasından size en uygun olan seçimi yapın.</p>
   </header>
   <div class="ixir-wh-grid">
    <article class="ixir-wh-plan">
     <header class="ixir-wh-plan-head">
      <h3>Budget</h3>
      <p>Freelancer & Küçük Ajanslar</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[17].best.save}<s>{$ixirPlans[17].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[17].best.whole|default:'—'}</b>{if $ixirPlans[17].best}<span>,{$ixirPlans[17].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[17].best.save}<span class="ixir-wh-save">%{$ixirPlans[17].best.save} tasarruf</span>{/if}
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
         {foreach $ixirPlans[17].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="17" data-name="Starter" data-product="Windows Reseller Hosting"
      data-billingcycle="{$ixirPlans[17].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-wh-specs">
      <li><span>Web sitesi adeti</span><b>10<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">10 Adet Web Sitesi, bayi hosting paketinizde 10 adet domain
          barındırabileceğinizi ifade eder.</span></span></b></li>
      <li><span>Site Başına I/O Limiti(MB)</span><b>10</b></li>
     </ul>
     <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
       aria-hidden="true"></i></a>
    </article>
    <article class="ixir-wh-plan">
     <header class="ixir-wh-plan-head">
      <h3>Economy</h3>
      <p>Büyüyen Dijital Ajanslar</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[18].best.save}<s>{$ixirPlans[18].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[18].best.whole|default:'—'}</b>{if $ixirPlans[18].best}<span>,{$ixirPlans[18].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[18].best.save}<span class="ixir-wh-save">%{$ixirPlans[18].best.save} tasarruf</span>{/if}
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
         {foreach $ixirPlans[18].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="18" data-name="Essential" data-product="Windows Reseller Hosting"
      data-billingcycle="{$ixirPlans[18].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-wh-specs">
      <li><span>Web sitesi adeti</span><b>20<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">20 Adet Web Sitesi, bayi hosting paketinizde 20 adet domain
          barındırabileceğinizi ifade eder.</span></span></b></li>
      <li><span>Site Başına I/O Limiti(MB)</span><b>10</b></li>
     </ul>
     <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
       aria-hidden="true"></i></a>
    </article>
    <article class="ixir-wh-plan ixir-wh-plan--best">
     <span class="ixir-wh-badge">En İyi Tercih</span>
     <header class="ixir-wh-plan-head">
      <h3>Professional</h3>
      <p>Profesyonel Web Ajansları</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[19].best.save}<s>{$ixirPlans[19].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[19].best.whole|default:'—'}</b>{if $ixirPlans[19].best}<span>,{$ixirPlans[19].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[19].best.save}<span class="ixir-wh-save">%{$ixirPlans[19].best.save} tasarruf</span>{/if}
     </div>
     <div class="ixir-wh-billing">
      <button type="button" class="ixir-wh-billing-btn" aria-expanded="false"
       aria-controls="ixir-wh-bill-advanced">Ödeme Planları</button>
      <div class="ixir-wh-billing-pop" id="ixir-wh-bill-advanced" role="dialog" aria-label="Premium ödeme planı">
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
         {foreach $ixirPlans[19].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="19" data-name="Advanced" data-product="Windows Reseller Hosting"
      data-billingcycle="{$ixirPlans[19].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-wh-specs">
      <li><span>Web sitesi adeti</span><b>50<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">50 Adet Web Sitesi, bayi hosting paketinizde 50 adet domain
          barındırabileceğinizi ifade eder.</span></span></b></li>
      <li><span>Site Başına I/O Limiti(MB)</span><b>20</b></li>
     </ul>
     <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
       aria-hidden="true"></i></a>
    </article>
    <article class="ixir-wh-plan ixir-wh-plan--best">
     <span class="ixir-wh-badge">Büyük Ölçekli</span>
     <header class="ixir-wh-plan-head">
      <h3>Extreme</h3>
      <p>Kurumsal & Geniş Portföylü Ajanslar</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[20].best.save}<s>{$ixirPlans[20].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[20].best.whole|default:'—'}</b>{if $ixirPlans[20].best}<span>,{$ixirPlans[20].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[20].best.save}<span class="ixir-wh-save">%{$ixirPlans[20].best.save} tasarruf</span>{/if}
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
         {foreach $ixirPlans[20].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="20" data-name="Premium" data-product="Windows Reseller Hosting"
      data-billingcycle="{$ixirPlans[20].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-wh-specs">
      <li><span>Web sitesi adeti</span><b>100<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">100 Adet Web Sitesi, bayi hosting paketinizde 100 adet domain
          barındırabileceğinizi ifade eder.</span></span></b></li>
      <li><span>Site Başına I/O Limiti(MB)</span><b>30</b></li>
     </ul>
     <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
       aria-hidden="true"></i></a>
    </article>
   </div>
   <div class="ixir-wh-shared-box">
    <div class="ixir-wh-shared-head">
     <p class="ixir-wh-shared-label">Tüm paketlerde ortak bulunan özellikler</p>
     <span>Hangi paketi seçerseniz seçin, aşağıdaki özelliklerin tamamı dahildir.</span>
    </div>
    <ul class="ixir-wh-shared ixir-wh-shared--click ixir-wh-shared--5" id="ixir-wh-shared-list" data-visible="10">
     <li><i class="fas fa-hdd" aria-hidden="true"></i>Limitsiz NVMe Disk Alanı<span class="ixir-wh-tip"><button
        type="button" class="ixir-wh-tip-btn" aria-label="Limitsiz NVMe Disk Alanı açıklaması"><i
         class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box"
        role="tooltip">Enterprise NVMe ile geleneksel
        depolama birimlerine göre 40 kat daha fazla hız, daha fazla I/O sağlıyoruz, hosting planınızda
        limitlendirilmemiş depolama alanı sunuyoruz. Ancak adil kullanım politikaları geçerlidir.</span></span></li>
     <li><i class="fas fa-exchange-alt" aria-hidden="true"></i>Limitsiz Trafik
      <span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn" aria-label="Limitsiz Trafik açıklaması"><i
         class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box"
        role="tooltip">Limitsiz Trafik, hosting planınızda limitlendirilmemiş trafik sağlar. Ancak adil kullanım
        politikaları geçerlidir.</span></span>
     </li>
     <li><i class="fas fa-envelope" aria-hidden="true"></i>Limitsiz E-posta<span class="ixir-wh-tip"><button
        type="button" class="ixir-wh-tip-btn" aria-label="Limitsiz E-posta açıklaması"><i class="fas fa-info-circle"
         aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Limitsiz E-Posta, hosting
        planınızda limitlendirilmemiş posta kutusu sayısını ifade eder. Ancak adil kullanım politikaları
        geçerlidir.</span></span></li>
     <li><i class="fas fa-microchip" aria-hidden="true"></i>Site Başına 1 Core CPU<span class="ixir-wh-tip"><button
        type="button" class="ixir-wh-tip-btn" aria-label="Site Başına 1 Core CPU açıklaması"><i
         class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">En yeni
        nesil Intel Xeon Gold
        İşlemcilerle 5 kata kadar daha fazla performans.</span></span></li>
     <li><i class="fas fa-lock" aria-hidden="true"></i>Ücretsiz SSL<span class="ixir-wh-tip"><button type="button"
        class="ixir-wh-tip-btn" aria-label="SSL açıklaması"><i class="fas fa-info-circle"
         aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Tüm siteleriniz için Let's Encrypt
        SSL sertifikanız otomatik kurulur ve ömür boyu ücretsizdir.</span></span></li>
     <li><i class="fas fa-memory" aria-hidden="true"></i>Site Başına 1 GB RAM</li>
     <li><i class="fab fa-windows" aria-hidden="true"></i>Windows Server 2022</li>
     <li><i class="fas fa-database" aria-hidden="true"></i>MSSQL Server 2022</li>
     <li><i class="fas fa-code" aria-hidden="true"></i>ASP.Net Core 10</li>
     <li><i class="fab fa-microsoft" aria-hidden="true"></i>ASP.Net 4.8</li>
     <li><i class="fas fa-server" aria-hidden="true"></i>IIS 10</li>
     <li><i class="fas fa-sliders-h" aria-hidden="true"></i>Plesk Kontrol Paneli</li>
    </ul>
    <div class="ixir-wh-shared-more">
     <button type="button" class="ixir-wh-shared-more-btn" aria-controls="ixir-wh-shared-list" aria-expanded="false">
      <span class="ixir-wh-shared-more-text">Diğer Özellikler</span>
      <span class="ixir-wh-shared-more-count">+2</span>
      <i class="fas fa-chevron-down" aria-hidden="true"></i>
     </button>
    </div>
   </div>
  </div>
</section>