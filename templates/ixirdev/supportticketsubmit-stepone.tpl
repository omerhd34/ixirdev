{assign var="ixirPlansUrl" value="{$WEB_ROOT}/server-servisleri#ixir-ss-plans"}

{assign var="ixirTkCards" value=$departments}
{if $departments && count($departments) == 1}
 {foreach $departments as $department}{assign var="ixirOnlyDept" value=$department.id}{/foreach}
 {assign var="ixirTkCards" value=[
  ['id' => $ixirOnlyDept, 'birim' => 'hosting', 'name' => 'Hosting, Domain, Mail, SSL Destek'],
  ['id' => $ixirOnlyDept, 'birim' => 'yonetimsiz', 'name' => 'Self / Yönetimsiz Sunucu Destek'],
  ['id' => $ixirOnlyDept, 'birim' => 'yonetim', 'name' => 'Yönetim Desteği / Managed Sunucu Destek'],
  ['id' => $ixirOnlyDept, 'birim' => 'muhasebe', 'name' => 'Muhasebe / Finans'],
  ['id' => $ixirOnlyDept, 'birim' => 'satis', 'name' => 'Satış Destek']
 ]}
{/if}

<div class="ixp" id="yeni-destek-talebi">
 {if $loggedin}
  {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="support"}
 {else}
  <div class="ixp-sheet ixp-tk-guest">
  <div class="ixp-wrap">
 {/if}

 <div class="ixp-main">
  <p class="ixp-tk-notice is-info">
   <i class="fas fa-life-ring" aria-hidden="true"></i>
   <span><a href="{$WEB_ROOT}/knowledgebase.php">Hosting Çözüm Merkezi</a> sayfamızdan, akıllı arama özelliği ile yeni
    bir ticket oluşturmadan sorunuza hızlı bir yanıt bulabilirsiniz.</span>
  </p>
  <p class="ixp-tk-notice is-warn">
   <i class="fas fa-exclamation-triangle" aria-hidden="true"></i>
   <strong>Sunucu yönetim desteği paketi olmayan; Self / Yönetimsiz sunucunuzla ilgili destek talebiniz olduğunda,
    talebiniz bizim tarafımızdan yapılacaksa işleme alındığında işlem bedeli ayrıca faturanıza yansıtılacaktır.</strong>
  </p>

  <section class="ixp-card ixp-tk-stats" aria-label="Destek istatistikleri">
   <div class="ixp-tk-stat">
    <span class="ixp-sec-icon is-blue"><i class="fas fa-ticket-alt" aria-hidden="true"></i></span>
    <div><strong>4,500+</strong><span>Aylık Çözülen Ticket</span></div>
   </div>
   <div class="ixp-tk-stat">
    <span class="ixp-sec-icon is-blue"><i class="fas fa-bolt" aria-hidden="true"></i></span>
    <div><strong>15 dk</strong><span>Ortalama İlk Yanıt Süresi</span></div>
   </div>
   <div class="ixp-tk-stat">
    <span class="ixp-sec-icon is-blue"><i class="fas fa-star" aria-hidden="true"></i></span>
    <div><strong>4.9/5</strong><span>Müşteri Memnuniyet Puanı</span></div>
   </div>
   <div class="ixp-tk-stat">
    <span class="ixp-sec-icon is-blue"><i class="fas fa-check-circle" aria-hidden="true"></i></span>
    <div><strong>97%</strong><span>İlk Seferde Çözüm</span></div>
   </div>
  </section>

  <section class="ixp-tk-depts" aria-label="Destek departmanları">
   {foreach $ixirTkCards as $department}
    {* Açıklama, WHMCS'deki departman adına göre seçilir. "Yönetimsiz" önce denenmeli; "yönetim" onu da kapsar. *}
    {assign var="ixirDept" value=$department.name|lower}
    <article class="ixp-card ixp-tk-dept">
     <header class="ixp-card-head">
      <h2>{$department.name}</h2>
      <a class="ixp-btn ixp-btn--blue" href="{$WEB_ROOT}/submitticket.php?step=2&amp;deptid={$department.id}{if $department.birim|default:''}&amp;birim={$department.birim}{/if}"
       aria-label="{$department.name|strip_tags|escape}: Ticket Oluştur">
       <i class="fas fa-plus" aria-hidden="true"></i> Ticket Oluştur
      </a>
     </header>
     <div class="ixp-tk-text">
      {if $ixirDept|regex_replace:'/^.*(self|yönetimsiz|unmanaged).*$/us':'1' == '1'}
       <p><strong>Yönetim desteği almayan</strong> Dedicated / Co-Location Sunucu ve Cloud müşterilerimiz, bu birime
        destek talebi oluşturabilir, bu birimde talebinize istinaden yapılan işlemler için <strong>ek işlem bedeli
         doğacaktır.</strong> Yanıt süresi mesai günlerinde 30 dakika ile 1 saat arasında, resmi tatil ve iş günleri
        dışında 7/24 destek kapsamında 1 ile 3 saat arasında değişebilir ve <strong>yoğunluğa göre bu süreler
         uzayabilir.</strong></p>
      {elseif $ixirDept|regex_replace:'/^.*(managed|yönetim|yönetilen).*$/us':'1' == '1'}
       <p><strong>Yönetim desteği alan</strong> müşterilerimiz bu departmana talep oluşturabilir, yönetim paketinin
        kapsamına göre <strong>öncelikli destek</strong> alacaklardır. <strong>Yönetim desteği olmayan müşterilerimiz
         ise</strong> Self / Yönetimsiz Sunucu Destek kısmından destek talebi oluşturmalıdır, bu durumda ekstra
        ücretlendirme yapılacaktır.</p>
      {elseif $ixirDept|regex_replace:'/^.*(muhasebe|finans).*$/us':'1' == '1'}
       <p>Hafta içi mesai günlerinde kısa süre içerisinde, <strong>hafta sonları ve resmi tatillerde ertesi iş gününde
         yanıt verilmektedir.</strong></p>
      {elseif $ixirDept|regex_replace:'/^.*(satış|satis).*$/us':'1' == '1'}
       <p><strong>Yeni Hizmet Alımı, Yenileme, Fiyat Teklifleri, İptal Talepleri</strong> gibi destek taleplerinizi
        iletebilirsiniz, <strong>hafta sonları ve resmi tatillerde ertesi iş gününde yanıt verilmektedir.</strong></p>
      {elseif $ixirDept|regex_replace:'/^.*(hosting|domain|ssl).*$/us':'1' == '1'}
       <p>Hosting ve alan adı, SSL, kurumsal mail hizmetlerimiz için destek sağlıyoruz. <strong>Yazılım/Script desteği
         sunmuyoruz.</strong> 7/24 esasına göre destek sağlanmaktadır. Hafta içi mesai saatleri içerisinde <strong>5
         dakika ile 30 dakika</strong> arasında, akşam, resmi tatil ve hafta sonları yanıt süresi yoğunluğa bağlı
        olarak 1 ile 3 saat arasında olup, <strong>yoğunluğa göre bu süreler uzayabilir.</strong></p>
      {elseif $department.description}
       <p>{$department.description}</p>
      {else}
       <p>Bu departmana destek talebi oluşturabilirsiniz.</p>
      {/if}
     </div>
    </article>
   {foreachelse}
    <p class="ixp-aff-note is-amber">{$LANG.nosupportdepartments}</p>
   {/foreach}
   <article class="ixp-card ixp-tk-prio" aria-labelledby="ixirTkPriority">
    <h2 id="ixirTkPriority"><i class="fas fa-rocket" aria-hidden="true"></i> Daha Hızlı Yanıt, Daha Öncelikli Destek!</h2>
    <p>Sunucu Yönetim paketlerimiz ve Acil Destek hizmetlerimizle, destek talepleriniz daha hızlı yanıtlanır ve yüksek
     öncelikle işleme alınır. Destek taleplerinde öncelik sıralaması:</p>
    <ol class="ixp-tk-order">
     <li class="is-rose">Acil Destek</li>
     <li class="is-green">Yönetilen Sunucu</li>
     <li class="is-amber">Premium Destek</li>
     <li>Standart</li>
    </ol>
   </article>
  </section>

  <section class="ixp-tk-offers" aria-labelledby="ixirTkOffers">
   <header>
    <h2 id="ixirTkOffers">Uzman Destek ve Yönetim Çözümlerimiz</h2>
    <p>Daha hızlı destek yanıtları ve profesyonel sunucu yönetimi için özel çözümlerimizi keşfedin.</p>
   </header>

   <article class="ixp-card ixp-tk-offer">
    <div class="ixp-tk-offer-head">
     <span class="ixp-sec-icon is-green"><i class="fas fa-server" aria-hidden="true"></i></span>
     <h3>Yönetilen Sunucu Hizmeti</h3>
     {if $ixirPlans[55]}<p class="ixp-tk-price is-green"><strong>{$ixirPlans[55].best.monthly}₺</strong>/aylık</p>{/if}
    </div>
    <p>Sunucunuzun tüm yönetimini profesyonel ekibimize bırakın. Sistem yönetimi, güvenlik, yedekleme planları ve
     <strong class="ixp-tk-mark">öncelikli destek</strong> ile işinize odaklanın.</p>
    <a class="ixp-btn ixp-btn--green" href="{$ixirPlansUrl}">Hizmeti İncele</a>
   </article>

   <article class="ixp-card ixp-tk-offer">
    <div class="ixp-tk-offer-head">
     <span class="ixp-sec-icon is-rose"><i class="fas fa-bolt" aria-hidden="true"></i></span>
     <h3>Acil Durum Desteği</h3>
     {if $ixirServicePrices.urgent}<p class="ixp-tk-price is-rose"><strong>{$ixirServicePrices.urgent.whole}{if $ixirServicePrices.urgent.fraction != '00'},{$ixirServicePrices.urgent.fraction}{/if}₺</strong>/saatlik</p>{/if}
    </div>
    <p>Kritik sunucu sorunlarda 15 dakika içinde yanıt garantisiyle acil müdahale hizmeti.</p>
    <a class="ixp-btn ixp-btn--red"
     href="{if $ixirServicePrices.urgent.pid}{$WEB_ROOT}/cart.php?a=add&amp;pid={$ixirServicePrices.urgent.pid}{else}{$ixirPlansUrl}{/if}">Hemen Al</a>
   </article>

   <article class="ixp-card ixp-tk-offer">
    <div class="ixp-tk-offer-head">
     <span class="ixp-sec-icon is-blue"><i class="fas fa-headset" aria-hidden="true"></i></span>
     <h3>Advanced Yönetim Paketi</h3>
     {if $ixirPlans[57]}<p class="ixp-tk-price"><strong>{$ixirPlans[57].best.monthly}₺</strong>/aylık</p>{/if}
    </div>
    <p>2 saat içinde yanıt garantisi ve öncelikli destek hattı erişimi.</p>
    <a class="ixp-btn ixp-btn--blue" href="{$ixirPlansUrl}">Paketi İncele</a>
   </article>
  </section>
 </div>
 </div>
 </div>
</div>
