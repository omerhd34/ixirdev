 <section class="ixir-wh-compare ixir-wh-compare--dark bg-dark-blue ixir-slide ixir-slide--left is-slide-on"
  id="ixir-wh-compare" aria-labelledby="ixir-wh-compare-title">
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
    <div class="ixir-badge-pill ixir-ssl-badge-pill"><i class="fas fa-balance-scale" aria-hidden="true"></i> WINDOWS
     KARŞILAŞTIRMA</div>
    {include file="$template/components/Heading.tpl" title="Özellik Karşılaştırma Tablosu" id="ixir-wh-compare-title"}
    <p>Windows Hosting paketlerimiz arasından size en uygun olan seçimi yapın</p>
   </header>
   <div class="ixir-wh-table-scroll">
    <div class="ixir-wh-table">
     <div class="ixir-wh-table-plans">
      <div></div>
      <div>Starter</div>
      <div>Essential</div>
      <div class="is-best"><span class="ixir-wh-table-ribbon"><span>En İyi Tercih</span></span>Advanced</div>
      <div>Premium</div>
     </div>
     <div class="ixir-wh-table-prices">
      <div></div>
      <div>{if $ixirPlans[5].best.save}<s>{$ixirPlans[5].best.was} TL</s>{/if}<b>{$ixirPlans[5].best.monthly|default:'—'} TL</b><small>/ay</small></div>
      <div>{if $ixirPlans[6].best.save}<s>{$ixirPlans[6].best.was} TL</s>{/if}<b>{$ixirPlans[6].best.monthly|default:'—'} TL</b><small>/ay</small></div>
      <div class="is-best">{if $ixirPlans[7].best.save}<s>{$ixirPlans[7].best.was} TL</s>{/if}<b>{$ixirPlans[7].best.monthly|default:'—'} TL</b><small>/ay</small></div>
      <div>{if $ixirPlans[8].best.save}<s>{$ixirPlans[8].best.was} TL</s>{/if}<b>{$ixirPlans[8].best.monthly|default:'—'} TL</b><small>/ay</small></div>
     </div>
     <div class="ixir-wh-table-group is-open">
      <button type="button" class="ixir-wh-table-toggle" aria-expanded="true" aria-controls="ixir-cmp-genel">
       <span>Genel Özellikler</span><i class="fas fa-chevron-up" aria-hidden="true"></i>
      </button>
      <div class="ixir-wh-table-rows" id="ixir-cmp-genel">
       <div class="ixir-wh-table-row">
        <div>Web sitesi adeti</div>
        <div>1</div>
        <div>3</div>
        <div class="is-best">10</div>
        <div>Limitsiz</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Subdomain adeti</div>
        <div>1</div>
        <div>3</div>
        <div class="is-best">5</div>
        <div>Limitsiz</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>İşlemci</div>
        <div>1 Core Intel Gold CPU</div>
        <div>1 Core Intel Gold CPU</div>
        <div class="is-best">2 Core Intel Gold CPU</div>
        <div>2 Core Intel Gold CPU</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>RAM(MB)</div>
        <div>512</div>
        <div>1024</div>
        <div class="is-best">2048</div>
        <div>4096</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Disk Alanı</div>
        <div>1 GB NVMe SSD</div>
        <div>Limitsiz NVMe SSD</div>
        <div class="is-best">Limitsiz NVMe SSD</div>
        <div>Limitsiz NVMe SSD</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>IO Limiti (MB/Sn)</div>
        <div>20</div>
        <div>30</div>
        <div class="is-best">40</div>
        <div>50</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Aylık Trafik</div>
        <div>10 GB Trafik</div>
        <div>Limitsiz Trafik</div>
        <div class="is-best">Limitsiz Trafik</div>
        <div>Limitsiz Trafik</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Ücretsiz SSL</div>
        <div>Let's Encrypt</div>
        <div>Let's Encrypt</div>
        <div class="is-best">Let's Encrypt</div>
        <div>Let's Encrypt</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>JetBackup Yedekleme</div>
        <div>Yok</div>
        <div>Haftalık</div>
        <div class="is-best">Haftalık</div>
        <div>Haftalık</div>
       </div>
      </div>
     </div>
     <div class="ixir-wh-table-group">
      <button type="button" class="ixir-wh-table-toggle" aria-expanded="false" aria-controls="ixir-cmp-web">
       <span>Windows Hosting Özellikleri</span><i class="fas fa-chevron-down" aria-hidden="true"></i>
      </button>
      <div class="ixir-wh-table-rows" id="ixir-cmp-web" hidden>
       <div class="ixir-wh-table-row">
        <div>IIS 10</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Klasik ASP</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Persits Bileşenleri</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>.net Core 10</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>.net v4.8</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>PHP Sürümleri</div>
        <div>5.x - 8.x</div>
        <div>5.x - 8.x</div>
        <div class="is-best">5.x - 8.x</div>
        <div>5.x - 8.x</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>PHP Sürüm Değiştirme</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>MultiPHP INI Düzenleyicisi</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Cron Jobs</div>
        <div>10 Dakikada 1</div>
        <div>10 Dakikada 1</div>
        <div class="is-best">10 Dakikada 1</div>
        <div>10 Dakikada 1</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Şifre Korumalı Klasörler</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>PHP Ioncube Loader (v10)</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
      </div>
     </div>
     <div class="ixir-wh-table-group">
      <button type="button" class="ixir-wh-table-toggle" aria-expanded="false" aria-controls="ixir-cmp-sql">
       <span>Veritabanı Özellikleri(SQL)</span><i class="fas fa-chevron-down" aria-hidden="true"></i>
      </button>
      <div class="ixir-wh-table-rows" id="ixir-cmp-sql" hidden>
       <div class="ixir-wh-table-row">
        <div>MySQL / MsSQL Sayısı</div>
        <div>1</div>
        <div>3</div>
        <div class="is-best">10</div>
        <div>20</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>MySQL / MsSQL Başına Boyut</div>
        <div>1G</div>
        <div>1G</div>
        <div class="is-best">1G</div>
        <div>1G</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>MySQL Uzak Erişim</div>
        <div><i class="fas fa-times" aria-label="Yok"></i></div>
        <div><i class="fas fa-times" aria-label="Yok"></i></div>
        <div class="is-best"><i class="fas fa-times" aria-label="Yok"></i></div>
        <div><i class="fas fa-times" aria-label="Yok"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>MsSQL Uzak Erişim</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>MySQL Sürümü</div>
        <div>MariaDB 10</div>
        <div>MariaDB 10</div>
        <div class="is-best">MariaDB 10</div>
        <div>MariaDB 10</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>MsSQL Sürümü</div>
        <div>MsSQL 2022</div>
        <div>MsSQL 2022</div>
        <div class="is-best">MsSQL 2022</div>
        <div>MsSQL 2022</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>PHPMyAdmin</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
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
        <div>10 Adet</div>
        <div>Limitsiz</div>
        <div class="is-best">Limitsiz</div>
        <div>Limitsiz</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Mail Kutusu Başına Kota(MB)</div>
        <div>256</div>
        <div>512</div>
        <div class="is-best">1024</div>
        <div>2048</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Hesap Başına Saatlik Gönderim Sayısı</div>
        <div>50</div>
        <div>100</div>
        <div class="is-best">200</div>
        <div>400</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>SMTP Desteği</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>POP3 Desteği</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>IMAP Desteği</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Webmail Desteği</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Temel Antispam Filtresi</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Giden Mail Saygınlığı</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Yüksek Senderscore &amp; IP Reputation</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Catch-All</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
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
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Dosya Yöneticisi</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>DNS Zone Yönetimi</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>E-posta Yönetimi</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Domain Değiştirme</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Hosting Sıfırlama</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Webalizer İstatistik</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Özel Hata Sayfaları</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Haftalık Yedekleme</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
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
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Cluster Yedekli Mimari</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Depolama Birimi</div>
        <div>Enterprise NVMe Storage</div>
        <div>Enterprise NVMe Storage</div>
        <div class="is-best">Enterprise NVMe Storage</div>
        <div>Enterprise NVMe Storage</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>INODES</div>
        <div>100.000</div>
        <div>150.000</div>
        <div class="is-best">200.000</div>
        <div>250.000</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>I/O Limitleri(MB/Sn)</div>
        <div>20</div>
        <div>30</div>
        <div class="is-best">40</div>
        <div>50</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>ISO 9001 Kalite Yönetim Sertifikası</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>ISO 27001 Bilgi Güvenliği Sertifikası</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>ISO 10002 Müşteri Memnuniyet Sertifikası</div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
        <div class="is-best"><i class="fas fa-check" aria-label="Var"></i></div>
        <div><i class="fas fa-check" aria-label="Var"></i></div>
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
        <div><i class="fas fa-check" aria-label="Var"></i></div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Canlı Satış Desteği</div>
        <div>08.30 - 03.00</div>
        <div>08.30 - 03.00</div>
        <div class="is-best">08.30 - 03.00</div>
        <div>08.30 - 03.00</div>
       </div>
       <div class="ixir-wh-table-row">
        <div>Telefon Desteği</div>
        <div>08.30 - 18.00</div>
        <div>08.30 - 18.00</div>
        <div class="is-best">08.30 - 18.00</div>
        <div>08.30 - 18.00</div>
       </div>
      </div>
     </div>
     <div class="ixir-wh-table-foot">
      <div></div>
      <div>
       <a class="ixir-wh-buy" data-pid="5" data-name="Starter" data-product="Windows Hosting"
        data-billingcycle="{$ixirPlans[5].best.cycle|default:'annually'}" href="#">Satın Al</a>
      </div>
      <div>
       <a class="ixir-wh-buy" data-pid="6" data-name="Essential" data-product="Windows Hosting"
        data-billingcycle="{$ixirPlans[6].best.cycle|default:'annually'}" href="#">Satın Al</a>
      </div>
      <div class="is-best">
       <a class="ixir-wh-buy" data-pid="7" data-name="Advanced" data-product="Windows Hosting"
        data-billingcycle="{$ixirPlans[7].best.cycle|default:'annually'}" href="#">Satın Al</a>
      </div>
      <div>
       <a class="ixir-wh-buy" data-pid="8" data-name="Premium" data-product="Windows Hosting"
        data-billingcycle="{$ixirPlans[8].best.cycle|default:'annually'}" href="#">Satın Al</a>
      </div>
     </div>
    </div>
   </div>
  </div>
</section>