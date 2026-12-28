{assign var="ixirAffPaged" value=false}
{if $referrals && count($referrals) > 10}
 {assign var="ixirAffPaged" value=true}
 <link rel="stylesheet" type="text/css" href="{$BASE_PATH_CSS}/dataTables.bootstrap.css">
 <script src="{$BASE_PATH_JS}/jquery.dataTables.min.js"></script>
 <script src="{$BASE_PATH_JS}/dataTables.bootstrap.min.js"></script>
{/if}
{capture assign="ixirAffFlash"}{include file="$template/includes/flashmessage.tpl"}{/capture}

<div class="ixp" id="satis-ortakligi">
 {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="affiliates"}

 <div class="ixp-main">
  {if $inactive}
   <p class="ixp-aff-note is-amber">Şu anda satış ortaklığı sistemi aktif değil.</p>
  {else}
   {if $ixirAffFlash|trim}
    <div class="ixp-flash">{$ixirAffFlash}</div>
   {/if}

   <section class="ixp-card" aria-labelledby="ixirAffSummary">
    <header class="ixp-card-head">
     <h2 id="ixirAffSummary"><i class="fas fa-chart-pie" aria-hidden="true"></i> Özetiniz</h2>
    </header>
    <div class="ixp-aff-stats">
     <div class="ixp-aff-stat is-amber">
      <i class="fas fa-users" aria-hidden="true"></i>
      <div><strong>{$visitors}</strong><span>{$LANG.affiliatesclicks}</span></div>
     </div>
     <div class="ixp-aff-stat is-blue">
      <i class="fas fa-shopping-cart" aria-hidden="true"></i>
      <div><strong>{$signups}</strong><span>{$LANG.affiliatessignups}</span></div>
     </div>
     <div class="ixp-aff-stat is-green">
      <i class="fas fa-chart-bar" aria-hidden="true"></i>
      <div><strong>{$conversionrate}%</strong><span>{$LANG.affiliatesconversionrate}</span></div>
     </div>
    </div>
   </section>

   <section class="ixp-card" aria-labelledby="ixirAffLinkTitle">
    <header class="ixp-card-head">
     <h2 id="ixirAffLinkTitle"><i class="fas fa-link" aria-hidden="true"></i> {$LANG.affiliatesreferallink}</h2>
    </header>
    <div class="ixp-aff-link">
     <input type="text" class="ixp-input" id="ixirAffLink" value="{$referrallink}" readonly
      aria-labelledby="ixirAffLinkTitle">
     <button type="button" class="ixp-btn ixp-btn--green" id="ixirAffCopy">
      <i class="fas fa-copy" aria-hidden="true"></i> <span aria-live="polite">Kopyala</span>
     </button>
    </div>
   </section>

   <section class="ixp-card ixp-services" aria-labelledby="ixirAffReferrals">
    <header class="ixp-card-head">
     <h2 id="ixirAffReferrals"><i class="fas fa-users" aria-hidden="true"></i> {$LANG.affiliatesreferals}</h2>
    </header>

    <div class="ixp-aff-balances">
     <div class="ixp-aff-balance">
      <span>{$LANG.affiliatescommissionspending}</span>
      <strong>{$pendingcommissions}</strong>
     </div>
     <div class="ixp-aff-balance">
      <span>{$LANG.affiliatescommissionsavailable}</span>
      <strong>{$balance}</strong>
     </div>
     <details class="ixp-aff-withdrawn">
      <summary><i class="fas fa-plus-circle" aria-hidden="true"></i><i class="fas fa-minus-circle"
        aria-hidden="true"></i> Çekilen tutarı göster</summary>
      <p>{$LANG.affiliateswithdrawn} <strong>{$withdrawn}</strong></p>
     </details>
    </div>

    <div class="ixp-table-wrap">
     <table class="ixp-table" id="ixirAffTable">
      <thead>
       <tr>
        <th>{$LANG.affiliatessignupdate}</th>
        <th>{$LANG.orderproduct}</th>
        <th>{$LANG.affiliatesamount}</th>
        <th>{$LANG.affiliatescommission}</th>
       </tr>
      </thead>
      <tbody>
       {foreach $referrals as $referral}
        <tr>
         <td data-order="{$referral.datets}">{$referral.date}</td>
         <td>{$referral.service} <span class="ixp-status">{$referral.status}</span></td>
         <td data-order="{$referral.amountnum}">{$referral.amountdesc}</td>
         <td data-order="{$referral.commissionnum}"><strong>{$referral.commission}</strong></td>
        </tr>
       {foreachelse}
        <tr>
         <td colspan="4" class="ixp-empty">Kayıt bulunamadı</td>
        </tr>
       {/foreach}
      </tbody>
     </table>
    </div>

    <div class="ixp-aff-withdraw">
     {if $withdrawrequestsent}
      <p class="ixp-aff-note is-green" role="status">{$LANG.affiliateswithdrawalrequestsuccessful}</p>
     {else}
      <form method="post" action="{$WEB_ROOT}/affiliates.php">
       <input type="hidden" name="action" value="withdrawrequest">
       <button type="submit" class="ixp-btn ixp-btn--blue" {if !$withdrawlevel} disabled{/if}>
        <i class="fas fa-university" aria-hidden="true"></i> Ödeme Talep Et
       </button>
      </form>
      {if !$withdrawlevel}
       <p class="ixp-aff-note is-amber">
        {lang key="affiliateWithdrawalSummary" amountForWithdrawal=$affiliatePayoutMinimum}</p>
      {/if}
     {/if}
    </div>
   </section>

   {if $affiliatelinkscode}
    <section class="ixp-card" aria-labelledby="ixirAffCodes">
     <header class="ixp-card-head">
      <h2 id="ixirAffCodes"><i class="fas fa-code" aria-hidden="true"></i> {$LANG.affiliateslinktous}</h2>
     </header>
     <div class="ixp-aff-codes">{$affiliatelinkscode}</div>
    </section>
   {/if}
  {/if}
 </div>
 </div>
 </div>
</div>

{if !$inactive}
 <script>
  {literal}
   (function() {
    var button = document.getElementById('ixirAffCopy');
    var input = document.getElementById('ixirAffLink');
    if (!button || !input) return;
    var label = button.querySelector('span');
    var timer = 0;
    var show = function(text) {
     label.textContent = text;
     window.clearTimeout(timer);
     timer = window.setTimeout(function() { label.textContent = 'Kopyala'; }, 2000);
    };
    // Pano izni yoksa bağlantı seçilir; eski yöntem denenir.
    var fallback = function() {
     input.focus();
     input.select();
     var ok = false;
     try { ok = document.execCommand('copy'); } catch (e) {}
     show(ok ? 'Kopyalandı' : 'Bağlantı seçildi');
    };
    button.addEventListener('click', function() {
     if (!navigator.clipboard) return fallback();
     navigator.clipboard.writeText(input.value).then(function() { show('Kopyalandı'); }, fallback);
    });
   })();
  {/literal}
 </script>
{/if}

{if !$inactive && $ixirAffPaged}
 <script>
  {literal}
   jQuery(function() {
    var table = jQuery('#ixirAffTable');
    if (!jQuery.fn.DataTable || jQuery.fn.DataTable.isDataTable(table)) return;
    table.DataTable({
     dom: '<"ixp-svc-tools"lf>t<"ixp-svc-foot"ip>',
     responsive: false,
     autoWidth: false,
     stateSave: false,
     pageLength: 10,
     order: [[0, 'desc']],
     language: {
      info: 'Toplam _TOTAL_ kayıt',
      infoEmpty: 'Toplam 0 kayıt',
      infoFiltered: '(_MAX_ kayıt içinden)',
      lengthMenu: '_MENU_ kayıt göster',
      search: 'Ara:',
      zeroRecords: 'Eşleşen kayıt bulunamadı.',
      paginate: { previous: 'Geri', next: 'İleri' }
     }
    });
   });
  {/literal}
 </script>
{/if}
