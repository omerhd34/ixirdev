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
     <i class="fab fa-wordpress" aria-hidden="true"></i> WORDPRESS PAKETLERİ
    </div>
    {include file="$template/components/Heading.tpl" title="WordPress Hosting Paketleri" id="ixir-wh-plans-title" align="center"}
    <p>İhtiyacınıza uygun paketi seçin, sitenizi hemen yayına alın.</p>
   </header>
   <div class="ixir-wh-grid ixir-wh-grid--3">
    <article class="ixir-wh-plan">
     <header class="ixir-wh-plan-head">
      <h3>Budget</h3>
      <p>WordPress dünyasına yeni adım atanlar için ideal seçim</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[21].best.save}<s>{$ixirPlans[21].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[21].best.whole|default:'—'}</b>{if $ixirPlans[21].best}<span>,{$ixirPlans[21].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[21].best.save}<span class="ixir-wh-save">%{$ixirPlans[21].best.save} tasarruf</span>{/if}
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
         {foreach $ixirPlans[21].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="21" data-name="Starter" data-product="WordPress Hosting"
      data-billingcycle="{$ixirPlans[21].best.cycle|default:'annually'}" href="#">Satın Al</a>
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
      <li><span>RAM boyutu(MB)</span><b>1024</b></li>
     </ul>
     <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
       aria-hidden="true"></i></a>
    </article>

    <article class="ixir-wh-plan ixir-wh-plan--best">
     <span class="ixir-wh-badge">En İyi Tercih</span>
     <header class="ixir-wh-plan-head">
      <h3>Growth</h3>
      <p>Çoklu WordPress web sitesi barındırmak isteyenler için</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[22].best.save}<s>{$ixirPlans[22].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[22].best.whole|default:'—'}</b>{if $ixirPlans[22].best}<span>,{$ixirPlans[22].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[22].best.save}<span class="ixir-wh-save">%{$ixirPlans[22].best.save} tasarruf</span>{/if}
     </div>
     <div class="ixir-wh-billing">
      <button type="button" class="ixir-wh-billing-btn" aria-expanded="false" aria-controls="ixir-wh-bill-growth">Ödeme
       Planları</button>
      <div class="ixir-wh-billing-pop" id="ixir-wh-bill-growth" role="dialog" aria-label="Growth ödeme planı">
       <div class="ixir-wh-billing-top">
        <strong>Growth Planı</strong>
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
         {foreach $ixirPlans[22].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="22" data-name="Growth" data-product="WordPress Hosting"
      data-billingcycle="{$ixirPlans[22].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-wh-specs">
      <li><span>Web sitesi adeti</span><b>3<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">3 adet WordPress web sitesi, hosting planınızda ana domain ile birlikte
          toplamda
          3
          adet domain barındırabilmenizi sağlar.</span></span></b></li>

      <li><span>NVMe disk boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button"
          class="ixir-wh-tip-btn" aria-label="NVMe açıklaması"><i class="fas fa-info-circle"
           aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Enterprise NVMe ile geleneksel
          depolama birimlerine göre 40 kat daha fazla hız, daha fazla I/O sağlıyoruz, hosting planınızda
          limitlendirilmemiş depolama alanı sunuyoruz. Ancak adil kullanım politikaları geçerlidir.</span></span></b>
      </li>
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
      <h3>Professional</h3>
      <p>WordPress web sitesini yüksek performansla barındırmak isteyenler için</p>
     </header>
     <div class="ixir-wh-price">
      {if $ixirPlans[23].best.save}<s>{$ixirPlans[23].best.was} TL</s>{/if}
      <div class="ixir-wh-amount"><b>{$ixirPlans[23].best.whole|default:'—'}</b>{if $ixirPlans[23].best}<span>,{$ixirPlans[23].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
      {if $ixirPlans[23].best.save}<span class="ixir-wh-save">%{$ixirPlans[23].best.save} tasarruf</span>{/if}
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
         {foreach $ixirPlans[23].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
          <td>{$ixirCycle.label}</td>
          <td>{$ixirCycle.monthly} TL</td>
          <td>{$ixirCycle.total} TL</td>
         </tr>{/foreach}
        </tbody>
       </table>
       <p>* En avantajlı fiyat</p>
      </div>
     </div>
     <a class="ixir-wh-buy" data-pid="23" data-name="Advanced" data-product="WordPress Hosting"
      data-billingcycle="{$ixirPlans[23].best.cycle|default:'annually'}" href="#">Satın Al</a>
     <ul class="ixir-wh-specs">
      <li><span>Web sitesi adeti</span><b>5<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
          aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
          class="ixir-wh-tip-box" role="tooltip">5 adet web sitesi, hosting planınızda ana domain ile birlikte toplamda
          5 adet alt domain barındırabilmenizi sağlar.</span></span></b></li>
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
    <ul class="ixir-wh-shared ixir-wh-shared--click ixir-wh-shared--5" id="ixir-wh-wordpress-shared" data-visible="10">
     <li><i class="fas fa-rocket" aria-hidden="true"></i>Litespeed Web Server<span class="ixir-wh-tip"><button
        type="button" class="ixir-wh-tip-btn" aria-label="Litespeed Web Server açıklaması"><i class="fas fa-info-circle"
         aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Geleneksel Apache web server'ına
        göre 10 kat daha fazla performans sağlar.</span></span></li>

     <li><i class="fas fa-bolt" aria-hidden="true"></i>Litespeed Cache
      <span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn" aria-label="Litespeed Cache açıklaması"><i
         class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box"
        role="tooltip">Geleneksel Apache web server'ına
        göre 10 kat daha fazla performans sağlar.</span></span>
     </li>

     <li><i class="fas fa-search" aria-hidden="true"></i>PHP X-RAY
      <span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn" aria-label="PHP X-RAY açıklaması"><i
         class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">PHP
        X-Ray ile web sitenizin hız ve performansını analiz edebilir ve iyileştirmeler yapabilirsiniz.
       </span></span>
     </li>
     <li><i class="fas fa-tachometer-alt" aria-hidden="true"></i>Accelerate WP
      <span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn" aria-label="Accelerate WP açıklaması"><i
         class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box"
        role="tooltip">AccelerateWP LitespeedCache yerine kullanabileceğiniz wordpress hızlandırma platformudur, sayfa
        yükleme sürelerini optimize eder.</span></span>
     </li>
     <li><i class="fas fa-shield-alt" aria-hidden="true"></i>Imunify360 WAF
      <span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn" aria-label="Imunify360 WAF açıklaması"><i
         class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Web
        sitelerinizi malware, virüs, dos saldırılarından koruyan gelişmiş bir çözümdür.
       </span></span>
     </li>
     <li><i class="fas fa-shield-alt" aria-hidden="true"></i>CageFS</li>
     <li><i class="fas fa-compress-alt" aria-hidden="true"></i>Gzip / Brotli İçerik Sıkıştırma</li>
     <li><i class="fas fa-history" aria-hidden="true"></i>JetBackup Yedekleme
      <span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
        aria-label="JetBackup Yedekleme açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
        class="ixir-wh-tip-box" role="tooltip">Adil kullanım politikasına uygun hesabınız haftalık olarak ücretsiz
        yedeklenir ve ücretsiz olarak panelinizden isterseniz tüm yedek, isterseniz dosya, mail, veritabanı bazlı
        yedeklerden geri dönebilirsiniz.</span></span>
     </li>
     <li><i class="fas fa-lock" aria-hidden="true"></i>Ücretsiz SSL
      <span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn" aria-label="Ücretsiz SSL açıklaması"><i
         class="fas fa-info-circle" aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Let's
        Encrypt SSL sertifikanız otomatik kurulur ve ömür boyu ücretsizdir.
       </span></span>
     </li>
     <li><i class="fab fa-linux" aria-hidden="true"></i>Cloud Linux OS</li>
     <li><i class="fas fa-th-large" aria-hidden="true"></i>cPanel Kontrol Paneli</li>
    </ul>
    <div class="ixir-wh-shared-more">
     <button type="button" class="ixir-wh-shared-more-btn" aria-controls="ixir-wh-wordpress-shared"
      aria-expanded="false">
      <span class="ixir-wh-shared-more-text">Diğer Özellikler</span>
      <span class="ixir-wh-shared-more-count">+1</span>
      <i class="fas fa-chevron-down" aria-hidden="true"></i>
     </button>
    </div>
   </div>
  </div>
</section>