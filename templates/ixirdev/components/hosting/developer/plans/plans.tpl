<section class="ixir-wh-plans ixir-slide ixir-slide--right is-slide-on" id="ixir-wh-plans"
 aria-labelledby="ixir-wh-plans-title" data-cart-add="{$WEB_ROOT}/templates/{$template}/cart-add.php">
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
    <i class="fas fa-code" aria-hidden="true"></i> DEVELOPER PAKETLERİ
   </div>
   {include file="$template/components/Heading.tpl" title="Developer Hosting Paketleri" id="ixir-wh-plans-title" align="center"}
   <p>İhtiyacınıza uygun paketi seçin, sitenizi hemen yayına alın.</p>
  </header>
  <div class="ixir-wh-grid">
   <article class="ixir-wh-plan">
    <header class="ixir-wh-plan-head">
     <h3>Starter</h3>
     <p>Uygulama geliştirmeye yeni başlayanlar için</p>
    </header>
    <div class="ixir-wh-price">
     <s>222,47 TL</s>
     <div class="ixir-wh-amount"><b>140</b><span>,97</span><small>TL<small>/ay</small></small></div>
     <span class="ixir-wh-save">%50 tasarruf</span>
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
        <tr>
         <td>1 Yıllık</td>
         <td>171,13 TL</td>
         <td>2053,59 TL</td>
        </tr>
        <tr>
         <td>2 Yıllık</td>
         <td>154,36 TL</td>
         <td>3704,59 TL</td>
        </tr>
        <tr class="is-best">
         <td>3 Yıllık</td>
         <td>140,97 TL</td>
         <td>5074,90 TL</td>
        </tr>
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-product="Developer Hosting" data-pid="363" data-name="Starter" data-billingcycle="triennially"
     href="#ixir-wh-plans">Satın Al</a>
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
     <li><span>Process Limiti</span><b>200<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="İşlemci açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Hesabınızın aynı anda çalıştırabileceği
         maksimum işlem sayısıdır. Daha
         fazla eş zamanlı istek, worker ve arka plan görevi çalıştırmanıza olanak
         tanır.</span></span></b></li>
     <li><span>RAM boyutu(MB)</span><b>512</b></li>
    </ul>
    <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
      aria-hidden="true"></i></a>
   </article>
   <article class="ixir-wh-plan">
    <header class="ixir-wh-plan-head">
     <h3>Essential</h3>
     <p>Çoklu web sitesi barındırmak isteyenler için</p>
    </header>
    <div class="ixir-wh-price">
     <s>382,97 TL</s>
     <div class="ixir-wh-amount"><b>243</b><span>,99</span><small>TL<small>/ay</small></small></div>
     <span class="ixir-wh-save">%50 tasarruf</span>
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
        <tr>
         <td>1 Yıllık</td>
         <td>294,59 TL</td>
         <td>3534,41 TL</td>
        </tr>
        <tr>
         <td>2 Yıllık</td>
         <td>266,12 TL</td>
         <td>6385,56 TL</td>
        </tr>
        <tr class="is-best">
         <td>3 Yıllık</td>
         <td>243,99 TL</td>
         <td>8783,50 TL</td>
        </tr>
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-product="Developer Hosting" data-pid="364" data-name="Essential" data-billingcycle="triennially"
     href="#ixir-wh-plans">Satın Al</a>
    <ul class="ixir-wh-specs">
     <li><span>Web sitesi adeti</span><b>3<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">3 adet web sitesi, hosting planınızda ana
         domain ile birlikte toplamda
         3
         adet domain barındırabilmenizi sağlar.</span></span></b></li>
     <li><span>NVMe disk boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="NVMe açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Enterprise NVMe ile geleneksel
         depolama birimlerine göre 40 kat daha
         fazla hız, daha fazla I/O sağlıyoruz. Hosting planınızda limitlendirilmemiş depolama
         alanı sunuyoruz. Ancak
         adil kullanım politikaları geçerlidir.</span></span></b></li>
     <li><span>Trafik boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="Trafik açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Limitsiz trafik, hosting planınızda limitlendirilmemiş trafik sağlar.
         Ancak adil kullanım politikaları geçerlidir.</span></span></b></li>
     <li><span>E-posta adeti</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="E-posta açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Limitsiz e-posta, hosting planınızda
         limitlendirilmemiş posta kutusu
         sayısını ifade eder. Ancak adil kullanım politikaları geçerlidir.</span></span></b>
     </li>
     <li><span>İşlemci</span><b>1 Core Intel Gold CPU<span class="ixir-wh-tip"><button type="button"
         class="ixir-wh-tip-btn" aria-label="İşlemci açıklaması"><i class="fas fa-info-circle"
          aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">En yeni nesil Intel Xeon Gold
         işlemcilerle 5 kata kadar daha fazla
         performans.</span></span></b></li>
     <li><span>Process Limiti</span><b>250<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="İşlemci açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Hesabınızın aynı anda çalıştırabileceği
         maksimum işlem sayısıdır. Daha
         fazla eş zamanlı istek, worker ve arka plan görevi çalıştırmanıza olanak
         tanır.</span></span></b></li>
     <li><span>RAM boyutu(MB)</span><b>1024</b></li>
    </ul>
    <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
      aria-hidden="true"></i></a>
   </article>
   <article class="ixir-wh-plan ixir-wh-plan--best">
    <span class="ixir-wh-badge">En İyi Tercih</span>
    <header class="ixir-wh-plan-head">
     <h3>Advanced</h3>
     <p>Çoklu web sitesi ve yüksek performans isteyenler için</p>
    </header>
    <div class="ixir-wh-price">
     <s>537,43 TL</s>
     <div class="ixir-wh-amount"><b>346</b><span>,99</span><small>TL<small>/ay</small></small></div>
     <span class="ixir-wh-save">%50 tasarruf</span>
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
        <tr>
         <td>1 Yıllık</td>
         <td>413,41 TL</td>
         <td>4960,62 TL</td>
        </tr>
        <tr>
         <td>2 Yıllık</td>
         <td>377,84 TL</td>
         <td>9067,80 TL</td>
        </tr>
        <tr class="is-best">
         <td>3 Yıllık</td>
         <td>346,33 TL</td>
         <td>12491,70 TL</td>
        </tr>
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-product="Developer Hosting" data-pid="365" data-name="Advanced" data-billingcycle="triennially"
     href="#ixir-wh-plans">Satın Al</a>
    <ul class="ixir-wh-specs">
     <li><span>Web sitesi adeti</span><b>10<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">10 adet web sitesi, hosting planınızda ana
         domain ile birlikte toplamda
         10 adet alt domain barındırabilmenizi sağlar.</span></span></b></li>
     <li><span>NVMe disk boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="NVMe açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Enterprise NVMe ile geleneksel
         depolama birimlerine göre 40 kat daha
         fazla hız, daha fazla I/O sağlıyoruz. Hosting planınızda limitlendirilmemiş depolama
         alanı sunuyoruz. Ancak
         adil kullanım politikaları geçerlidir.</span></span></b></li>
     <li><span>Trafik boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="Trafik açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Limitsiz trafik, hosting planınızda limitlendirilmemiş trafik sağlar.
         Ancak adil kullanım politikaları geçerlidir.</span></span></b></li>
     <li><span>E-posta adeti</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="E-posta açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Limitsiz e-posta, hosting planınızda
         limitlendirilmemiş posta kutusu
         sayısını ifade eder. Ancak adil kullanım politikaları geçerlidir.</span></span></b>
     </li>
     <li><span>İşlemci</span><b>2 Core Intel Gold CPU<span class="ixir-wh-tip"><button type="button"
         class="ixir-wh-tip-btn" aria-label="İşlemci açıklaması"><i class="fas fa-info-circle"
          aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">En yeni nesil Intel Xeon Gold
         işlemcilerle 5 kata kadar daha fazla
         performans.</span></span></b></li>
     <li><span>Process Limiti</span><b>300<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="İşlemci açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Hesabınızın aynı anda çalıştırabileceği
         maksimum işlem sayısıdır. Daha
         fazla eş zamanlı istek, worker ve arka plan görevi çalıştırmanıza olanak
         tanır.</span></span></b></li>
     <li><span>RAM boyutu(MB)</span><b>2048</b></li>
    </ul>
    <a class="ixir-wh-more" href="#ixir-wh-compare">Diğer Özellikleri Gör <i class="fas fa-chevron-down"
      aria-hidden="true"></i></a>
   </article>
   <article class="ixir-wh-plan">
    <header class="ixir-wh-plan-head">
     <h3>Premium</h3>
     <p>Yüksek performans isteyenler için</p>
    </header>
    <div class="ixir-wh-price">
     <s>778,66 TL</s>
     <div class="ixir-wh-amount"><b>500</b><span>,69</span><small>TL<small>/ay</small></small></div>
     <span class="ixir-wh-save">%50 tasarruf</span>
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
        <tr>
         <td>1 Yıllık</td>
         <td>598,97 TL</td>
         <td>7187,60 TL</td>
        </tr>
        <tr>
         <td>2 Yıllık</td>
         <td>546,65 TL</td>
         <td>13119,50 TL</td>
        </tr>
        <tr class="is-best">
         <td>3 Yıllık</td>
         <td>500,68 TL</td>
         <td>18024,70 TL</td>
        </tr>
       </tbody>
      </table>
      <p>* En avantajlı fiyat</p>
     </div>
    </div>
    <a class="ixir-wh-buy" data-product="Developer Hosting" data-pid="366" data-name="Premium" data-billingcycle="triennially"
     href="#ixir-wh-plans">Satın Al</a>
    <ul class="ixir-wh-specs">
     <li><span>Web sitesi adeti</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="Web sitesi açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Limitsiz web sitesi, hosting
         planınızda limitlendirilmemiş
         barındırabileceğiniz alt domain sayısını ifade eder. Ancak adil kullanım
         politikaları
         geçerlidir.</span></span></b></li>
     <li><span>NVMe disk boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="NVMe açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Enterprise NVMe ile geleneksel
         depolama birimlerine göre 40 kat daha
         fazla hız, daha fazla I/O sağlıyoruz. Hosting planınızda limitlendirilmemiş depolama
         alanı sunuyoruz. Ancak
         adil kullanım politikaları geçerlidir.</span></span></b></li>
     <li><span>Trafik boyutu</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="Trafik açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Limitsiz trafik, hosting planınızda limitlendirilmemiş trafik sağlar.
         Ancak adil kullanım politikaları geçerlidir.</span></span></b></li>
     <li><span>E-posta adeti</span><b>Limitsiz<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="E-posta açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Limitsiz e-posta, hosting planınızda
         limitlendirilmemiş posta kutusu
         sayısını ifade eder. Ancak adil kullanım politikaları geçerlidir.</span></span></b>
     </li>
     <li><span>İşlemci</span><b>2 Core Intel Gold CPU<span class="ixir-wh-tip"><button type="button"
         class="ixir-wh-tip-btn" aria-label="İşlemci açıklaması"><i class="fas fa-info-circle"
          aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">En yeni nesil Intel Xeon Gold
         işlemcilerle 5 kata kadar daha fazla
         performans.</span></span></b></li>
     <li><span>Process Limiti</span><b>350<span class="ixir-wh-tip"><button type="button" class="ixir-wh-tip-btn"
         aria-label="İşlemci açıklaması"><i class="fas fa-info-circle" aria-hidden="true"></i></button><span
         class="ixir-wh-tip-box" role="tooltip">Hesabınızın aynı anda çalıştırabileceği
         maksimum işlem sayısıdır. Daha
         fazla eş zamanlı istek, worker ve arka plan görevi çalıştırmanıza olanak
         tanır.</span></span></b></li>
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
   <ul class="ixir-wh-shared ixir-wh-shared--click ixir-wh-shared--5" id="ixir-wh-shared-list" data-visible="10">
    <li><i class="fab fa-node-js" aria-hidden="true"></i>Node.Js / Nest.js vb.<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="COM.TR domain açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">v16,v18,v20,v22,v24
       sürümleri desteklenmektedir. cPanel Node.js Selector aracıyla her uygulama için bağımsız
       versiyon
       seçebilirsiniz.</span></span></li>
    <li><i class="fab fa-python" aria-hidden="true"></i>Python / Django vb.<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="COM.TR domain açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">v3.9, v3.10, v3.11, v3.12 ve v3.13
       sürümleri desteklenmektedir. cPanel Python Selector aracıyla her uygulama için
       bağımsız versiyon
       seçebilirsiniz.</span></span></li>
    <li><i class="fas fa-rocket" aria-hidden="true"></i>Litespeed Web Server<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="COM.TR domain açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Geleneksel
       Apache web server'una
       göre 10 kat daha fazla performans sağlar.
      </span></span></li>
    <li><i class="fas fa-bolt" aria-hidden="true"></i>Litespeed Cache<span class="ixir-wh-tip"><button type="button"
       class="ixir-wh-tip-btn" aria-label="COM.TR domain açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Litespeed Cache önbellekleme ile
       web sitenizin performansını arttırabilirsiniz, özellikle wordpress siteler ile uyumludur.
      </span></span></li>
    <li><i class="fas fa-history" aria-hidden="true"></i>JetBackup Yedekleme<span class="ixir-wh-tip"><button
       type="button" class="ixir-wh-tip-btn" aria-label="COM.TR domain açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Adil
       kullanım politikasına uygun
       hesabınız haftalık olarak ücretsiz yedeklenir ve ücretsiz olarak panelinizden isterseniz tüm
       yedek, isterseniz
       dosya, mail, veritabanı bazlı yedeklerden geri dönebilirsiniz.</span></span></li>
    <li><i class="fas fa-lock" aria-hidden="true"></i>Ücretsiz SSL<span class="ixir-wh-tip"><button type="button"
       class="ixir-wh-tip-btn" aria-label="COM.TR domain açıklaması"><i class="fas fa-info-circle"
        aria-hidden="true"></i></button><span class="ixir-wh-tip-box" role="tooltip">Let's Encrypt SSL sertifikanız
       otomatik kurulur ve ömür boyu ücretsizdir.</span></span></li>
    <li><i class="fab fa-laravel" aria-hidden="true"></i>PHP Laravel / Symfony vb.</li>
    <li><i class="fas fa-gem" aria-hidden="true"></i>Ruby on Rails</li>
    <li><i class="fab fa-git-alt" aria-hidden="true"></i>Git</li>
    <li><i class="fas fa-terminal" aria-hidden="true"></i>SSH / Terminal</li>
    <li><i class="fab fa-linux" aria-hidden="true"></i>Cloud Linux OS</li>
    <li><i class="fas fa-th-large" aria-hidden="true"></i>cPanel Kontrol Paneli</li>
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