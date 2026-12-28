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
     <i class="fab fa-windows" aria-hidden="true"></i> WINDOWS PAKETLERİ
    </div>
    {include file="$template/components/Heading.tpl" title="Windows Hosting Paketleri" id="ixir-wh-plans-title" align="center"}
    <p>İhtiyacınıza uygun paketi seçin, sitenizi hemen yayına alın.</p>
   </header>
   <div class="ixir-wh-grid">
    <article class="ixir-wh-plan">
     <header class="ixir-wh-plan-head">
      <h3>Budget</h3>
      <p>Web dünyasında yeni olan ve yeni başlayanlar için</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[5].best.save}<s>{$ixirPlans[5].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[5].best.whole|default:'—'}</b>{if $ixirPlans[5].best}<span>,{$ixirPlans[5].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[5].best.save}<span class="ixir-wh-save">%{$ixirPlans[5].best.save} tasarruf</span>{/if}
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
         {foreach $ixirPlans[5].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="5" data-name="Starter" data-product="Windows Hosting"
      data-billingcycle="{$ixirPlans[5].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-wh-specs">
      <li><span>Web sitesi adeti</span><b>1<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">Starter planında yalnızca 1 domain
          barındırabilirsiniz.</span></span></b></li>
      <li><span>NVMe disk boyutu(GB)</span><b>1<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="NVMe açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">Enterprise NVMe ile geleneksel depolama birimlerine göre 40 kat daha
          fazla hız, daha fazla I/O sağlıyoruz.</span></span></b></li>
      <li><span>Trafik boyutu(GB)</span><b>10</b></li>
      <li><span>E-posta adeti</span><b>10</b></li>
      <li><span>İşlemci</span><b>1 Core Intel Gold CPU<span class="ixir-wh-tip"><button type="button"
          class="ixir-wh-tip-btn" aria-label="İşlemci açıklaması"><i class="fas fa-info-circle"
           aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">En yeni nesil Intel Xeon Gold
          işlemcilerle 5 kata kadar daha fazla
          performans.</span></span></b></li>
      <li><span>RAM boyutu(MB)</span><b>512</b></li>
     </ul>
     <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
       aria-hidden="true"></i></a>
    </article>
    <article class="ixir-wh-plan">
     <header class="ixir-wh-plan-head">
      <h3>Economy</h3>
      <p>Çoklu web sitesi barındırmak isteyenler için</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[6].best.save}<s>{$ixirPlans[6].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[6].best.whole|default:'—'}</b>{if $ixirPlans[6].best}<span>,{$ixirPlans[6].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[6].best.save}<span class="ixir-wh-save">%{$ixirPlans[6].best.save} tasarruf</span>{/if}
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
         {foreach $ixirPlans[6].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="6" data-name="Essential" data-product="Windows Hosting"
      data-billingcycle="{$ixirPlans[6].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-wh-specs">
      <li><span>Web sitesi adeti</span><b>3<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">3 adet web sitesi, hosting planınızda ana domain ile birlikte toplamda
          3
          adet domain barındırabilmenizi sağlar.</span></span></b></li>
      <li><span>NVMe disk boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button"
          class="ixir-wh-tip-btn" aria-label="NVMe açıklaması"><i class="fas fa-info-circle"
           aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Enterprise NVMe ile geleneksel
          depolama birimlerine göre 40 kat daha
          fazla hız, daha fazla I/O sağlıyoruz. Hosting planınızda limitlendirilmemiş depolama alanı sunuyoruz. Ancak
          adil kullanım politikaları geçerlidir.</span></span></b></li>
      <li><span>Trafik boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Trafik açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">Limitsiz trafik, hosting planınızda limitlendirilmemiş trafik sağlar.
          Ancak adil kullanım politikaları geçerlidir.</span></span></b></li>
      <li><span>E-posta adeti</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="E-posta açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">Limitsiz e-posta, hosting planınızda limitlendirilmemiş posta kutusu
          sayısını ifade eder. Ancak adil kullanım politikaları geçerlidir.</span></span></b></li>
      <li><span>İşlemci</span><b>1 Core Intel Gold CPU<span class="ixir-wh-tip"><button type="button"
          class="ixir-wh-tip-btn" aria-label="İşlemci açıklaması"><i class="fas fa-info-circle"
           aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">En yeni nesil Intel Xeon Gold
          işlemcilerle 5 kata kadar daha fazla
          performans.</span></span></b></li>
      <li><span>RAM boyutu(MB)</span><b>1024</b></li>
     </ul>
     <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
       aria-hidden="true"></i></a>
    </article>
    <article class="ixir-wh-plan ixir-wh-plan--best">
     <span class="ixir-wh-badge">En İyi Tercih</span>
     <header class="ixir-wh-plan-head">
      <h3>Professional</h3>
      <p>Çoklu web sitesi ve yüksek performans isteyenler için</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[7].best.save}<s>{$ixirPlans[7].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[7].best.whole|default:'—'}</b>{if $ixirPlans[7].best}<span>,{$ixirPlans[7].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[7].best.save}<span class="ixir-wh-save">%{$ixirPlans[7].best.save} tasarruf</span>{/if}
     </div>
     <div class="ixir-wh-billing">
      <button type="button" class="ixir-wh-billing-btn" aria-expanded="false"
       aria-controls="ixir-wh-bill-advanced">Ödeme Planları</button>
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
         {foreach $ixirPlans[7].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="7" data-name="Advanced" data-product="Windows Hosting"
      data-billingcycle="{$ixirPlans[7].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-wh-specs">
      <li><span>Web sitesi adeti</span><b>10<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">10 adet web sitesi, hosting planınızda ana domain ile birlikte toplamda
          10 adet alt domain barındırabilmenizi sağlar.</span></span></b></li>
      <li><span>NVMe disk boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button"
          class="ixir-wh-tip-btn" aria-label="NVMe açıklaması"><i class="fas fa-info-circle"
           aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Enterprise NVMe ile geleneksel
          depolama birimlerine göre 40 kat daha
          fazla hız, daha fazla I/O sağlıyoruz. Hosting planınızda limitlendirilmemiş depolama alanı sunuyoruz. Ancak
          adil kullanım politikaları geçerlidir.</span></span></b></li>
      <li><span>Trafik boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Trafik açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">Limitsiz trafik, hosting planınızda limitlendirilmemiş trafik sağlar.
          Ancak adil kullanım politikaları geçerlidir.</span></span></b></li>
      <li><span>E-posta adeti</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="E-posta açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">Limitsiz e-posta, hosting planınızda limitlendirilmemiş posta kutusu
          sayısını ifade eder. Ancak adil kullanım politikaları geçerlidir.</span></span></b></li>
      <li><span>İşlemci</span><b>2 Core Intel Gold CPU<span class="ixir-wh-tip"><button type="button"
          class="ixir-wh-tip-btn" aria-label="İşlemci açıklaması"><i class="fas fa-info-circle"
           aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">En yeni nesil Intel Xeon Gold
          işlemcilerle 5 kata kadar daha fazla
          performans.</span></span></b></li>
      <li><span>RAM boyutu(MB)</span><b>2048</b></li>
     </ul>
     <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
       aria-hidden="true"></i></a>
    </article>
    <article class="ixir-wh-plan">
     <header class="ixir-wh-plan-head">
      <h3>Extreme</h3>
      <p>Sınırsız web sitesi ve yüksek performans isteyenler için</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[8].best.save}<s>{$ixirPlans[8].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[8].best.whole|default:'—'}</b>{if $ixirPlans[8].best}<span>,{$ixirPlans[8].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[8].best.save}<span class="ixir-wh-save">%{$ixirPlans[8].best.save} tasarruf</span>{/if}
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
         {foreach $ixirPlans[8].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="8" data-name="Premium" data-product="Windows Hosting"
      data-billingcycle="{$ixirPlans[8].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-wh-specs">
      <li><span>Web sitesi adeti</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button"
          class="ixir-wh-tip-btn" aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle"
           aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Limitsiz web sitesi, hosting
          planınızda limitlendirilmemiş
          barındırabileceğiniz alt domain sayısını ifade eder. Ancak adil kullanım politikaları
          geçerlidir.</span></span></b></li>
      <li><span>NVMe disk boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button"
          class="ixir-wh-tip-btn" aria-label="NVMe açıklaması"><i class="fas fa-info-circle"
           aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Enterprise NVMe ile geleneksel
          depolama birimlerine göre 40 kat daha
          fazla hız, daha fazla I/O sağlıyoruz. Hosting planınızda limitlendirilmemiş depolama alanı sunuyoruz. Ancak
          adil kullanım politikaları geçerlidir.</span></span></b></li>
      <li><span>Trafik boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Trafik açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">Limitsiz trafik, hosting planınızda limitlendirilmemiş trafik sağlar.
          Ancak adil kullanım politikaları geçerlidir.</span></span></b></li>
      <li><span>E-posta adeti</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="E-posta açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">Limitsiz e-posta, hosting planınızda limitlendirilmemiş posta kutusu
          sayısını ifade eder. Ancak adil kullanım politikaları geçerlidir.</span></span></b></li>
      <li><span>İşlemci</span><b>2 Core Intel Gold CPU<span class="ixir-wh-tip"><button type="button"
          class="ixir-wh-tip-btn" aria-label="İşlemci açıklaması"><i class="fas fa-info-circle"
           aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">En yeni nesil Intel Xeon Gold
          işlemcilerle 5 kata kadar daha fazla
          performans.</span></span></b></li>
      <li><span>RAM boyutu(MB)</span><b>4096</b></li>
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
    <ul class="ixir-wh-shared ixir-wh-shared--click" data-visible="10">
     <li><i class="fas fa-globe" aria-hidden="true"></i>Ücretsiz COM.TR domain<span class="ixir-wh-tip"><button
        type="button" class="ixir-wh-tip-btn" aria-label="COM.TR domain açıklaması"><i class="fas fa-info-circle"
         aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Yalnızca yeni siparişte ve 1 yıl
        geçerlidir, yeni sipariş verirken sepete ekleyebilirsiniz, sonradan bu hak kullanılamaz.</span></span></li>
     <li><i class="fas fa-lock" aria-hidden="true"></i>Ücretsiz SSL<span class="ixir-wh-tip"><button type="button"
        class="ixir-wh-tip-btn" aria-label="SSL açıklaması"><i class="fas fa-info-circle"
         aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Let's Encrypt SSL sertifikanız
        otomatik kurulur ve ömür boyu ücretsizdir.
       </span></span></li>

     <li><i class="fab fa-windows" aria-hidden="true"></i>Windows Server 2022</li>
     <li><i class="fas fa-database" aria-hidden="true"></i>MSSQL Server 2022</li>
     <li><i class="fas fa-code" aria-hidden="true"></i>ASP.Net Core 10</li>
     <li><i class="fab fa-microsoft" aria-hidden="true"></i>ASP.Net 4.8</li>
     <li><i class="fas fa-server" aria-hidden="true"></i>IIS 10</li>
    </ul>
   </div>
  </div>
</section>