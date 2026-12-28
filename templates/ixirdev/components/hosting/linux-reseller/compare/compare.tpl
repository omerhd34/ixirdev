<section class="ixir-wh-compare ixir-wh-compare--dark bg-dark-blue ixir-slide ixir-slide--left is-slide-on" id="ixir-wh-compare"
 aria-labelledby="ixir-wh-compare-title">
 <script>
  {literal}
   (function() {
    var root = document.getElementById('ixir-wh-compare');
    if (!root || !window.IntersectionObserver) return;
    if (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
    if (window.matchMedia && window.matchMedia('(max-width: 1024px)').matches) return;
    root.classList.add('is-armed');
   })();
  {/literal}
 </script>
 <div class="container">
  <header class="ixir-wh-plans-head">
   <div class="ixir-badge-pill ixir-ssl-badge-pill"><i class="fas fa-chart-pie" aria-hidden="true"></i> BAYİ KARŞILAŞTIRMA</div>
   {include file="$template/components/Heading.tpl" title="Özellik Karşılaştırma Tablosu" id="ixir-wh-compare-title"}
   <p>Linux Reseller Hosting paketlerimiz arasından size en uygun olan seçimi yapın</p>
  </header>
  <div class="ixir-wh-table-scroll">
   <div class="ixir-wh-table">
    <div class="ixir-wh-table-plans">
     <div></div>
     <div>Starter</div>
     <div>Essential</div>
     <div class="is-best"><span class="ixir-wh-table-ribbon"><span>En İyi Tercih</span></span>Advanced</div>
     <div class="is-best"><span class="ixir-wh-table-ribbon"><span>Büyük Ölçekli</span></span>Premium</div>
    </div>
    <div class="ixir-wh-table-prices">
     <div></div>
     <div>{if $ixirPlans[13].best.save}<s>{$ixirPlans[13].best.was} TL</s>{/if}<b>{$ixirPlans[13].best.monthly|default:'—'} TL</b><small>/ay</small></div>
     <div>{if $ixirPlans[14].best.save}<s>{$ixirPlans[14].best.was} TL</s>{/if}<b>{$ixirPlans[14].best.monthly|default:'—'} TL</b><small>/ay</small></div>
     <div class="is-best">{if $ixirPlans[15].best.save}<s>{$ixirPlans[15].best.was} TL</s>{/if}<b>{$ixirPlans[15].best.monthly|default:'—'} TL</b><small>/ay</small></div>
     <div class="is-best">{if $ixirPlans[16].best.save}<s>{$ixirPlans[16].best.was} TL</s>{/if}<b>{$ixirPlans[16].best.monthly|default:'—'} TL</b><small>/ay</small></div>
    </div>
    <div class="ixir-wh-table-group is-open">
     <button type="button" class="ixir-wh-table-toggle" aria-expanded="true" aria-controls="ixir-cmp-genel">
      <span>Genel Özellikler</span><i class="fas fa-chevron-up" aria-hidden="true"></i>
     </button>
     <div class="ixir-wh-table-rows" id="ixir-cmp-genel">
      <div class="ixir-wh-table-row">
       <div>Web sitesi adeti</div>
       <div>10</div>
       <div>20</div>
       <div class="is-best">50</div>
       <div class="is-best">100</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Subdomain adeti</div>
       <div>Limitsiz</div>
       <div>Limitsiz</div>
       <div class="is-best">Limitsiz</div>
       <div class="is-best">Limitsiz</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>İşlemci</div>
       <div>1 Core Intel Gold CPU</div>
       <div>1 Core Intel Gold CPU</div>
       <div class="is-best">1 Core Intel Gold CPU</div>
       <div class="is-best">1 Core Intel Gold CPU</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>RAM(MB)</div>
       <div>1024</div>
       <div>1024</div>
       <div class="is-best">1024</div>
       <div class="is-best">1024</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>IO Limiti (MB/Sn)</div>
       <div>20</div>
       <div>20</div>
       <div class="is-best">20</div>
       <div class="is-best">20</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Disk Alanı</div>
       <div>Limitsiz NVMe SSD</div>
       <div>Limitsiz NVMe SSD</div>
       <div class="is-best">Limitsiz NVMe SSD</div>
       <div class="is-best">Limitsiz NVMe SSD</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Aylık Trafik</div>
       <div>Limitsiz</div>
       <div>Limitsiz</div>
       <div class="is-best">Limitsiz</div>
       <div class="is-best">Limitsiz</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Ücretsiz SSL</div>
       <div>Let's Encrypt</div>
       <div>Let's Encrypt</div>
       <div class="is-best">Let's Encrypt</div>
       <div class="is-best">Let's Encrypt</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>JetBackup Yedekleme</div>
       <div>Haftalık</div>
       <div>Haftalık</div>
       <div class="is-best">Haftalık</div>
       <div class="is-best">Haftalık</div>
      </div>
     </div>
    </div>
    <div class="ixir-wh-table-group">
     <button type="button" class="ixir-wh-table-toggle" aria-expanded="false" aria-controls="ixir-cmp-web">
      <span>Cloud Drive Özellikleri</span><i class="fas fa-chevron-down" aria-hidden="true"></i>
     </button>
     <div class="ixir-wh-table-rows" id="ixir-cmp-web" hidden>
      <div class="ixir-wh-table-row">
       <div>CageFS</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>LiteSpeed Web Sunucusu</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>LiteSpeed LSCache</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>PHP X-RAY</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Accelerate WP</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Gzip / Brotli İçerik Sıkıştırma</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Imunify360 WAF</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>PHP Sürümleri</div>
       <div>5.x - 8.x</div>
       <div>5.x - 8.x</div>
       <div class="is-best">5.x - 8.x</div>
       <div class="is-best">5.x - 8.x</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>PHP Sürüm Değiştirme</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>MultiPHP INI Düzenleyicisi</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Cron Jobs</div>
       <div>10 Dakikada 1</div>
       <div>10 Dakikada 1</div>
       <div class="is-best">10 Dakikada 1</div>
       <div class="is-best">10 Dakikada 1</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>URL Re-write ve .htaccess Desteği</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Şifre Korumalı Klasörler</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>PHP Ioncube Loader (v13)</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
     </div>
    </div>
    <div class="ixir-wh-table-group">
     <button type="button" class="ixir-wh-table-toggle" aria-expanded="false" aria-controls="ixir-cmp-sql">
      <span>Veritabanı Özellikleri(SQL)</span><i class="fas fa-chevron-down" aria-hidden="true"></i>
     </button>
     <div class="ixir-wh-table-rows" id="ixir-cmp-sql" hidden>
      <div class="ixir-wh-table-row">
       <div>MySQL Sayısı</div>
       <div>Limitsiz</div>
       <div>Limitsiz</div>
       <div class="is-best">Limitsiz</div>
       <div class="is-best">Limitsiz</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>MySQL Başına Boyut</div>
       <div>Limitsiz</div>
       <div>Limitsiz</div>
       <div class="is-best">Limitsiz</div>
       <div class="is-best">Limitsiz</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>MySQL Uzak Erişim</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>MySQL Sürümü</div>
       <div>MariaDB 10</div>
       <div>MariaDB 10</div>
       <div class="is-best">MariaDB 10</div>
       <div class="is-best">MariaDB 10</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>PHPMyAdmin</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
     </div>
    </div>
    <div class="ixir-wh-table-group">
     <button type="button" class="ixir-wh-table-toggle" aria-expanded="false" aria-controls="ixir-cmp-mail">
      <span>E-posta Özellikleri</span><i class="fas fa-chevron-down" aria-hidden="true"></i>
     </button>
     <div class="ixir-wh-table-rows" id="ixir-cmp-mail" hidden>
      <div class="ixir-wh-table-row">
       <div>Mail Kutusu Sayısı</div>
       <div>Limitsiz</div>
       <div>Limitsiz</div>
       <div class="is-best">Limitsiz</div>
       <div class="is-best">Limitsiz</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Mail Kutusu Başına Kota(MB)</div>
       <div>256</div>
       <div>512</div>
       <div class="is-best">1024</div>
       <div class="is-best">1024</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Hesap Başına Saatlik Gönderim Sayısı</div>
       <div>50</div>
       <div>100</div>
       <div class="is-best">200</div>
       <div class="is-best">200</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>SMTP Desteği</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>POP3 Desteği</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>IMAP Desteği</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Webmail Desteği</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Temel Antispam Filtresi</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Giden Mail Saygınlığı</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Yüksek Senderscore &amp; IP Reputation</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Catch-All</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
     </div>
    </div>
    <div class="ixir-wh-table-group">
     <button type="button" class="ixir-wh-table-toggle" aria-expanded="false" aria-controls="ixir-cmp-panel">
      <span>Yönetim Paneli Özellikleri</span><i class="fas fa-chevron-down" aria-hidden="true"></i>
     </button>
     <div class="ixir-wh-table-rows" id="ixir-cmp-panel" hidden>
      <div class="ixir-wh-table-row">
       <div>FTP Erişimi</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Dosya Yöneticisi</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>DNS Zone Yönetimi</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>E-posta Yönetimi</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Domain Değiştirme</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Hosting Sıfırlama</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Webalizer İstatistik</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Özel Hata Sayfaları</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Tek Tıkla Uygulama Kurulumu</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Otomatik 300+ Özel Uygulama Kurulumu</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Haftalık Yedekleme</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
     </div>
    </div>
    <div class="ixir-wh-table-group">
     <button type="button" class="ixir-wh-table-toggle" aria-expanded="false" aria-controls="ixir-cmp-platform">
      <span>Platform &amp; Yönetim Özellikleri</span><i class="fas fa-chevron-down" aria-hidden="true"></i>
     </button>
     <div class="ixir-wh-table-rows" id="ixir-cmp-platform" hidden>
      <div class="ixir-wh-table-row">
       <div>İstanbul Lokasyon Tier III+ Veri Merkezi</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Cluster Yedekli Mimari</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Depolama Birimi</div>
       <div>Enterprise NVMe Storage</div>
       <div>Enterprise NVMe Storage</div>
       <div class="is-best">Enterprise NVMe Storage</div>
       <div class="is-best">Enterprise NVMe Storage</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>INODES</div>
       <div>100.000</div>
       <div>150.000</div>
       <div class="is-best">200.000</div>
       <div class="is-best">200.000</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>I/O Limitleri(MB/Sn)</div>
       <div>20</div>
       <div>20</div>
       <div class="is-best">20</div>
       <div class="is-best">20</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>ISO 9001 Kalite Yönetim Sertifikası</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>ISO 27001 Bilgi Güvenliği Sertifikası</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>ISO 10002 Müşteri Memnuniyet Sertifikası</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
     </div>
    </div>
    <div class="ixir-wh-table-group">
     <button type="button" class="ixir-wh-table-toggle" aria-expanded="false" aria-controls="ixir-cmp-support">
      <span>Destek</span><i class="fas fa-chevron-down" aria-hidden="true"></i>
     </button>
     <div class="ixir-wh-table-rows" id="ixir-cmp-support" hidden>
      <div class="ixir-wh-table-row">
       <div>Ticket ile 7/24/365</div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
       <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Canlı Satış Desteği</div>
       <div>08.30 - 03.00</div>
       <div>08.30 - 03.00</div>
       <div class="is-best">08.30 - 03.00</div>
       <div class="is-best">08.30 - 03.00</div>
      </div>
      <div class="ixir-wh-table-row">
       <div>Telefon Desteği</div>
       <div>08.30 - 18.00</div>
       <div>08.30 - 18.00</div>
       <div class="is-best">08.30 - 18.00</div>
       <div class="is-best">08.30 - 18.00</div>
      </div>
     </div>
    </div>
    <div class="ixir-wh-table-foot">
     <div></div>
     <div>
      <a class="ixir-wh-buy" data-pid="13" data-name="Starter" data-product="Linux Reseller Hosting" data-billingcycle="{$ixirPlans[13].best.cycle|default:'annually'}" href="#">Satın Al</a>
     </div>
     <div>
      <a class="ixir-wh-buy" data-pid="14" data-name="Essential" data-product="Linux Reseller Hosting" data-billingcycle="{$ixirPlans[14].best.cycle|default:'annually'}" href="#">Satın Al</a>
     </div>
     <div class="is-best">
      <a class="ixir-wh-buy" data-pid="15" data-name="Advanced" data-product="Linux Reseller Hosting" data-billingcycle="{$ixirPlans[15].best.cycle|default:'annually'}" href="#">Satın Al</a>
     </div>
     <div class="is-best">
      <a class="ixir-wh-buy" data-pid="16" data-name="Premium" data-product="Linux Reseller Hosting" data-billingcycle="{$ixirPlans[16].best.cycle|default:'annually'}" href="#">Satın Al</a>
     </div>
    </div>
   </div>
  </div>
 </div>
</section>