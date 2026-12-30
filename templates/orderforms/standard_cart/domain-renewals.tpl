{include file="orderforms/standard_cart/common.tpl"}

{assign var="ixirMonths" value=["1"=>"Oca","2"=>"Şub","3"=>"Mar","4"=>"Nis","5"=>"May","6"=>"Haz","7"=>"Tem","8"=>"Ağu","9"=>"Eyl","10"=>"Eki","11"=>"Kas","12"=>"Ara"]}

<div id="order-standard_cart" class="ixir-renew">
 <header class="ixir-renew-head">
  <div>
   <p class="ixir-renew-kicker"><i class="fas fa-globe" aria-hidden="true"></i> Alan Adları</p>
   <h1>Alan Adı Yenileme</h1>
   <p>Süresi yaklaşan alan adlarını seçin, yenileme yılını belirleyin ve sepete ekleyin.</p>
  </div>
  {if $totalDomainCount > 0}
   <div class="ixir-renew-tools">
    {if $totalResults > 5}
     <label class="ixir-renew-search">
      <i class="fas fa-search" aria-hidden="true"></i>
      <input id="domainRenewalFilter" type="search" placeholder="Alan adı ara" aria-label="Alan adı ara">
     </label>
    {/if}
    <a class="ixir-renew-back" href="{$WEB_ROOT}/musteri-paneli/alan-adlari"><i class="fas fa-arrow-left" aria-hidden="true"></i> Alan Adlarıma Dön</a>
   </div>
  {/if}
 </header>

 {if $totalDomainCount == 0}
  <div id="no-domains" class="ixir-renew-empty">
   <span class="ixir-renew-empty-icon" aria-hidden="true"><i class="fas fa-globe"></i></span>
   <h2>Yenilenecek alan adı yok</h2>
   <p>Hesabınızda yenilemeye açık bir alan adı bulunmuyor.</p>
   <a href="{$WEB_ROOT}/musteri-paneli/alan-adlari"><i class="fas fa-arrow-left" aria-hidden="true"></i> Alan Adlarıma Dön</a>
  </div>
 {else}
  {if $totalResults < $totalDomainCount}
   <p class="ixir-renew-showing">
    {$totalResults} / {$totalDomainCount} alan adı gösteriliyor.
    <a id="linkShowAll" href="{routePath('cart-domain-renewals')}">Tümünü göster</a>
   </p>
  {/if}

  <div class="ixir-renew-layout">
   <div id="domainRenewals" class="domain-renewals ixir-renew-list">
    {foreach $renewalsData as $renewalData}
     {assign var="ixirRenewDays" value=$renewalData.daysUntilExpiry}
     {if $ixirRenewDays < 0}
      {math equation="x * -1" x=$ixirRenewDays assign="ixirRenewAbs"}
     {else}
      {assign var="ixirRenewAbs" value=$ixirRenewDays}
     {/if}
     {assign var="ixirRenewMonth" value=$renewalData.expiryDate->format('n')}
     {if !$renewalData.eligibleForRenewal || ($renewalData.pastGracePeriod && $renewalData.pastRedemptionGracePeriod)}
      {assign var="ixirRenewTone" value="gone"}
     {elseif $renewalData.beforeRenewLimit || $ixirRenewDays == 0 || ($ixirRenewDays > 0 && $ixirRenewDays <= 30)}
      {assign var="ixirRenewTone" value="soon"}
     {elseif $ixirRenewDays < 0}
      {assign var="ixirRenewTone" value="late"}
     {else}
      {assign var="ixirRenewTone" value="ok"}
     {/if}
     <div class="domain-renewal ixir-renew-card is-{$ixirRenewTone}" data-domain="{$renewalData.domain|escape}">
      <span class="ixir-renew-icon" aria-hidden="true"><i class="fas fa-globe"></i></span>
      <div class="ixir-renew-identity">
       <h3>{$renewalData.domain|escape}</h3>
       <p>
        Alan adı süresi bitiş tarihi:
        <strong>{$renewalData.expiryDate->format('j')} {$ixirMonths.$ixirRenewMonth}
         {$renewalData.expiryDate->format('Y')}</strong>
       </p>
       {if $renewalData.freeDomainRenewal}
        <p class="domain-renewal-desc">Bu alan adı bağlı hizmetle birlikte ücretsiz yenilenir.</p>
       {/if}
      </div>

      <div class="ixir-renew-badges">
      <div class="ixir-renew-badge is-{$ixirRenewTone}">
       {if !$renewalData.eligibleForRenewal}
        {if $renewalData.freeDomainRenewal}Hizmetle ücretsiz{else}Yenileme süresi geçmiş{/if}
       {elseif $renewalData.pastGracePeriod && $renewalData.pastRedemptionGracePeriod}
        Yenileme süresi geçmiş
       {elseif $renewalData.beforeRenewLimit}
        En erken {$renewalData.beforeRenewLimitDays} gün kala
       {elseif $ixirRenewDays > 0}
        {$ixirRenewDays} gün kaldı
       {elseif $ixirRenewDays == 0}
        Bugün bitiyor
       {else}
        {$ixirRenewAbs} gün önce doldu
       {/if}
      </div>
      </div>

      {if ($renewalData.pastGracePeriod && $renewalData.pastRedemptionGracePeriod) || !count($renewalData.renewalOptions)}
      {else}
       <div class="ixir-renew-actions">
        <label class="ixir-renew-period" for="renewalPricing{$renewalData.id}">
         <span>Yenileme Süresi{if $renewalData.inGracePeriod || $renewalData.inRedemptionGracePeriod} *{/if}</span>
         <select class="select-renewal-pricing" id="renewalPricing{$renewalData.id}" data-domain-id="{$renewalData.id}">
          {foreach $renewalData.renewalOptions as $renewalOption}
           <option value="{$renewalOption.period}">
            <span class="ixir-renew-year">{$renewalOption.period} Yıl</span><span class="ixir-renew-slash"> / </span><span class="ixir-renew-price">{$renewalOption.rawRenewalPrice}
            {if $renewalOption.gracePeriodFee && $renewalOption.gracePeriodFee->toNumeric() != 0.00}
             + {$renewalOption.gracePeriodFee} ek süre
            {/if}
            {if $renewalOption.redemptionGracePeriodFee && $renewalOption.redemptionGracePeriodFee->toNumeric() != 0.00}
             + {$renewalOption.redemptionGracePeriodFee} kurtarma
            {/if}</span>
           </option>
          {/foreach}
         </select>
        </label>
        {if !$renewalData.eligibleForRenewal || $renewalData.beforeRenewLimit}
        {else}
         <button type="button" id="renewDomain{$renewalData.id}" class="ixir-renew-add btn-add-renewal-to-cart"
          data-domain-id="{$renewalData.id}">
          <span class="to-add"><i class="fas fa-fw fa-spinner fa-spin"></i><i class="fas fa-cart-plus ixir-renew-cart" aria-hidden="true"></i> <b>Sepete Ekle</b></span>
          <span class="added"><b class="ixir-renew-tick" aria-hidden="true">&#10003;</b> Sepete Eklendi</span>
         </button>
        {/if}
       </div>
      {/if}
     </div>
    {/foreach}
    <ul class="ixir-renew-info">
     <li><i class="fas fa-calendar-plus" aria-hidden="true"></i><div><strong>Kalan süreniz yanmaz</strong><span>Seçtiğiniz süre, mevcut bitiş tarihinin üzerine eklenir.</span></div></li>
     <li><i class="fas fa-sync-alt" aria-hidden="true"></i><div><strong>Süreyi değiştirebilirsiniz</strong><span>Başka bir yıl seçip sepetinizi güncellemeniz yeterli.</span></div></li>
    </ul>
   </div>

   <aside id="orderSummary" class="ixir-renew-summary">
    <div class="order-summary ixir-renew-summary-card">
     <h2><i class="fas fa-shopping-basket" aria-hidden="true"></i> Sipariş Özeti</h2>
     <div class="loader" id="orderSummaryLoader" aria-hidden="true">
      <i class="fas fa-fw fa-sync fa-spin"></i>
     </div>
     <div class="summary-container" id="producttotal"></div>
     <p class="ixir-renew-summary-empty" id="ixirRenewEmpty">Henüz yenileme eklenmedi.</p>
     <a id="btnGoToCart" class="ixir-renew-checkout" href="{$WEB_ROOT}/sepet">
      Sepeti Görüntüle
      <i class="fas fa-arrow-right" aria-hidden="true"></i>
     </a>
    </div>
   </aside>
  </div>

  {if $hasDomainsInGracePeriod}
   <p class="ixir-renew-note">* Ek süreye girmiş alan adlarında yenileme bedeline gecikme ücreti eklenebilir.</p>
  {/if}
 {/if}

 <form id="removeRenewalForm" method="post" action="{$WEB_ROOT}/cart.php">
  <input type="hidden" name="a" value="remove" />
  <input type="hidden" name="r" value="" id="inputRemoveItemType" />
  <input type="hidden" name="i" value="" id="inputRemoveItemRef" />
  <input type="hidden" name="rt" value="" id="inputRemoveItemRenewalType" />
  <div class="modal fade modal-remove-item" id="modalRemoveItem" tabindex="-1" role="dialog" aria-labelledby="modalRemoveItemTitle">
   <div class="modal-dialog" role="document">
    <div class="modal-content">
     <div class="modal-body">
      <button type="button" class="close" data-dismiss="modal" aria-label="Kapat">
       <span aria-hidden="true">&times;</span>
      </button>
      <span class="ixir-remove-icon" aria-hidden="true"><i class="fas fa-trash-alt"></i></span>
      <h4 class="modal-title" id="modalRemoveItemTitle">Emin misiniz?</h4>
      <p class="ixir-remove-copy">Seçtiğiniz ürün / hizmet sepetinizden tamamen silinecek. Devam etmek istiyor musunuz?</p>
     </div>
     <div class="modal-footer justify-content-center">
      <button type="button" class="btn btn-default" data-dismiss="modal">İptal Et</button>
      <button type="submit" class="btn btn-primary">Evet, Sil</button>
     </div>
    </div>
   </div>
  </div>
 </form>
</div>

<script>
 recalculateRenewalTotals();
 {literal}
  (function() {
   var box = document.getElementById('producttotal');
   var empty = document.getElementById('ixirRenewEmpty');
   if (!box || !empty) return;

   function refresh(select) {
    var id = select.getAttribute('data-domain-id');
    var row = document.getElementById('cartDomainRenewal' + id);
    var button = document.getElementById('renewDomain' + id);
    var name = row && row.querySelector('.float-left');
    var match = name && name.textContent.trim().match(/-\s*(\d+)\s+\S+$/);
    var period = match ? match[1] : '';

    if (!button) return;

    if (period && !select.hasAttribute('data-ready') && select.querySelector('option[value="' + period + '"]')) {
     select.value = period;
     select.dispatchEvent(new Event('change'));
    }
    if (row) select.setAttribute('data-ready', '');

    button.querySelector('.to-add b').textContent = row ? 'Sepeti Güncelle' : 'Sepete Ekle';
    if (period && period === select.value) {
     jQuery(button).attr('disabled', 'disabled').find('span.to-add').hide().end().find('span.added').show();
    }
   }

   document.querySelectorAll('.select-renewal-pricing').forEach(function(select) {
    select.addEventListener('change', function() {
     select.setAttribute('data-ready', '');
     setTimeout(function() {
      refresh(select);
     }, 0);
    });
   });

   function sync() {
    empty.hidden = box.textContent.replace(/\s+/g, '') !== '';
    document.querySelectorAll('.select-renewal-pricing').forEach(refresh);
   }
   if (window.MutationObserver) {
    new MutationObserver(sync).observe(box, { childList: true, subtree: true, characterData: true });
   }
   sync();
  })();
 {/literal}
</script>