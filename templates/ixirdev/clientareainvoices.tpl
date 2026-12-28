{assign var="ixirInvToday" value=$smarty.now|date_format:"%Y%m%d"}
{assign var="ixirInvAll" value=0}
{assign var="ixirInvPaid" value=0}
{assign var="ixirInvUnpaid" value=0}
{assign var="ixirInvOverdue" value=0}
{assign var="ixirInvCancelled" value=0}
{assign var="ixirInvFirstUnpaid" value=0}
{capture assign="ixirInvRows"}
 {foreach $invoices as $invoice}
  {assign var="ixirInvClass" value=$invoice.statusClass|lower|replace:'-':''}
  {assign var="ixirInvGroup" value="other"}
  {assign var="ixirInvLate" value=false}
  {assign var="ixirInvAll" value=$ixirInvAll+1}
  {if $ixirInvClass == 'paid'}
   {assign var="ixirInvGroup" value="paid"}
   {assign var="ixirInvPaid" value=$ixirInvPaid+1}
  {elseif $ixirInvClass == 'cancelled'}
   {assign var="ixirInvGroup" value="cancelled"}
   {assign var="ixirInvCancelled" value=$ixirInvCancelled+1}
  {elseif $ixirInvClass == 'unpaid'}
   {assign var="ixirInvGroup" value="unpaid"}
   {assign var="ixirInvUnpaid" value=$ixirInvUnpaid+1}
   {assign var="ixirInvFirstUnpaid" value=$invoice.id}
   {assign var="ixirInvDue" value=$invoice.normalisedDateDue|date_format:"%Y%m%d"}
   {if $ixirInvDue > 19700101 && $ixirInvDue < $ixirInvToday}
    {assign var="ixirInvLate" value=true}
    {assign var="ixirInvOverdue" value=$ixirInvOverdue+1}
   {/if}
  {/if}
  <tr class="is-{if $ixirInvLate}overdue{else}{$ixirInvClass|escape}{/if}" data-group="{$ixirInvGroup}">
   <td data-label="Fatura No" data-order="{$invoice.id}">
    <a class="ixp-inv-number" href="{$WEB_ROOT}/viewinvoice.php?id={$invoice.id}">#{if $invoice.invoicenum}{$invoice.invoicenum|escape}{else}{$invoice.id}{/if}</a>
   </td>
   <td data-label="Oluşturma Tarihi" data-order="{$invoice.normalisedDateCreated|escape}">
    <span class="ixp-svc-date"><i class="far fa-calendar-alt" aria-hidden="true"></i> {$invoice.datecreated}</span>
   </td>
   <td data-label="Son Ödeme" data-order="{$invoice.normalisedDateDue|escape}">
    <span class="ixp-svc-date is-due"><i class="far fa-clock" aria-hidden="true"></i> {$invoice.datedue}</span>
   </td>
   <td data-label="Tutar" data-order="{$invoice.totalnum}"><span class="ixp-svc-amount">{$invoice.total}</span></td>
   <td data-label="Durum">
    {if $ixirInvLate}
     <span class="ixp-inv-status is-overdue"><i class="fas fa-exclamation-circle" aria-hidden="true"></i> Gecikmiş</span>
    {else}
     <span class="ixp-inv-status is-{$ixirInvClass|escape}">{if $ixirInvClass == 'paid'}<i class="fas fa-check" aria-hidden="true"></i> {/if}{$invoice.status|strip_tags}</span>
    {/if}
   </td>
   <td data-label="İşlemler">
    {if $ixirInvGroup == 'unpaid'}
     <a class="ixp-btn ixp-btn--blue ixp-svc-manage" href="{$WEB_ROOT}/viewinvoice.php?id={$invoice.id}"
      aria-label="{$invoice.invoicenum|default:$invoice.id|escape} numaralı faturayı öde">
      <i class="fas fa-credit-card" aria-hidden="true"></i> Öde
     </a>
    {else}
     <a class="ixp-btn ixp-btn--ghost ixp-svc-manage" href="{$WEB_ROOT}/viewinvoice.php?id={$invoice.id}"
      aria-label="{$invoice.invoicenum|default:$invoice.id|escape} numaralı faturayı görüntüle">
      <i class="far fa-eye" aria-hidden="true"></i> Görüntüle
     </a>
    {/if}
   </td>
  </tr>
 {/foreach}
{/capture}
{assign var="ixirInvPayUrl" value="{$WEB_ROOT}/clientarea.php?action=addfunds"}
{if $ixirInvoicesDebt.masspay}
 {assign var="ixirInvPayUrl" value="{$WEB_ROOT}/clientarea.php?action=masspay&amp;all=true"}
{elseif $ixirInvUnpaid > 0}
 {assign var="ixirInvPayUrl" value="{$WEB_ROOT}/viewinvoice.php?id={$ixirInvFirstUnpaid}"}
{/if}
<link rel="stylesheet" type="text/css" href="{$BASE_PATH_CSS}/dataTables.bootstrap.css">
<script src="{$BASE_PATH_JS}/jquery.dataTables.min.js"></script>
<script src="{$BASE_PATH_JS}/dataTables.bootstrap.min.js"></script>

<div class="ixp" id="faturalarim">
 {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="billing"}

 <div class="ixp-main ixp-services">
  {if $ixirInvUnpaid > 0}
   <section class="ixp-card ixp-inv-summary {if $ixirInvOverdue > 0}is-overdue{else}is-unpaid{/if}" aria-labelledby="ixirInvSummary">
    <span class="ixp-inv-summary-icon"><i class="fas {if $ixirInvOverdue > 0}fa-exclamation-triangle{else}fa-file-invoice{/if}" aria-hidden="true"></i></span>
    <div class="ixp-inv-summary-copy">
     <h2 id="ixirInvSummary">{$ixirInvUnpaid} ödenmemiş faturanız var</h2>
     <p>{if $ixirInvOverdue > 0}{$ixirInvOverdue} faturanın son ödeme tarihi geçti. Hizmetlerinizin kesintiye uğramaması için ödemenizi tamamlayın.{else}Hizmetlerinizin kesintisiz devam etmesi için faturalarınızı son ödeme tarihinden önce ödeyin.{/if}</p>
    </div>
    {if $ixirInvoicesDebt.count > 0}
     <div class="ixp-inv-debt">
      <span>Toplam borç</span>
      <strong>{$ixirInvoicesDebt.total}</strong>
     </div>
    {/if}
    {if $ixirInvoicesDebt.masspay || $ixirInvUnpaid == 1}
     <a class="ixp-btn ixp-btn--green" href="{$ixirInvPayUrl}">
      <i class="fas fa-credit-card" aria-hidden="true"></i> {if $ixirInvoicesDebt.masspay}Hepsini Öde{else}Şimdi Öde{/if}
     </a>
    {/if}
   </section>
  {else}
   <section class="ixp-card ixp-inv-summary" aria-labelledby="ixirInvSummary">
    <span class="ixp-inv-summary-icon"><i class="fas fa-check" aria-hidden="true"></i></span>
    <div class="ixp-inv-summary-copy">
     <h2 id="ixirInvSummary">Harika! Hiç ödenmemiş faturanız bulunmuyor.</h2>
     <p>Tüm ödemeleriniz güncel durumda. İhtiyaç duyduğunuzda yeni hizmetler satın alabilirsiniz.</p>
    </div>
   </section>
  {/if}

  <section class="ixp-card" aria-labelledby="ixirInvoicesTitle">
   <header class="ixp-card-head">
    <h2 id="ixirInvoicesTitle"><i class="fas fa-file-invoice" aria-hidden="true"></i> Faturalarım</h2>
    <div class="ixp-inv-filters" role="group" aria-label="Duruma göre filtrele">
     <button type="button" class="ixp-inv-filter" data-filter="" aria-pressed="true">Tümü <span>{$ixirInvAll}</span></button>
     <button type="button" class="ixp-inv-filter is-paid" data-filter="paid" aria-pressed="false">Ödenenler <span>{$ixirInvPaid}</span></button>
     <button type="button" class="ixp-inv-filter is-unpaid" data-filter="unpaid" aria-pressed="false">Ödenmeyenler <span>{$ixirInvUnpaid}</span></button>
     <button type="button" class="ixp-inv-filter is-cancelled" data-filter="cancelled" aria-pressed="false">İptal Edilenler <span>{$ixirInvCancelled}</span></button>
    </div>
   </header>
   <div class="ixp-svc-table-wrap">
    <table id="ixirInvoicesTable" class="ixp-svc-table ixp-tkt-table ixp-inv-table">
     <thead>
      <tr>
       <th>Fatura No</th>
       <th>Oluşturma Tarihi</th>
       <th>Son Ödeme</th>
       <th>Tutar</th>
       <th>Durum</th>
       <th>İşlemler</th>
      </tr>
     </thead>
     <tbody>{$ixirInvRows}</tbody>
    </table>
   </div>
   {if $ixirInvAll > 0}
    <footer class="ixp-inv-note">
     <p>Son ödeme tarihi geçmiş faturalar kırmızı ile işaretlenmiştir.</p>
     {if $ixirInvAll > 10}
      <button type="button" class="ixp-inv-all" id="ixirInvoicesAll">Tüm Faturaları Görüntüle</button>
     {/if}
    </footer>
   {/if}
  </section>

  <section class="ixp-continuity ixp-inv-support">
   <i class="fas fa-headset" aria-hidden="true"></i>
   <div>
    <h2>7/24 Teknik Destek</h2>
    <p>Fatura ve yenileme işlemlerinizde yardıma mı ihtiyacınız var? Teknik destek ekibimiz size yardımcı olmaktan memnuniyet duyar.</p>
   </div>
   <a class="ixp-btn ixp-btn--light" href="{$WEB_ROOT}/submitticket.php">
    <i class="fas fa-ticket-alt" aria-hidden="true"></i> Destek Talebi Oluştur
   </a>
  </section>

  <section class="ixp-card" aria-labelledby="ixirInvMethods">
   <header class="ixp-card-head">
    <h2 id="ixirInvMethods"><i class="fas fa-credit-card" aria-hidden="true"></i> Ödeme Yöntemleri</h2>
   </header>
   <div class="ixp-inv-methods">
    <a class="ixp-inv-method" href="{$ixirInvPayUrl}">
     <span class="ixp-inv-method-icon"><i class="fas fa-credit-card" aria-hidden="true"></i></span>
     <span><strong>Kredi Kartı ile Öde</strong><small>Kredi kartınızla hızlı ve güvenli ödeme yapın.</small></span>
    </a>
    <a class="ixp-inv-method" href="{$WEB_ROOT}/clientarea.php?action=addfunds">
     <span class="ixp-inv-method-icon is-green"><i class="fas fa-wallet" aria-hidden="true"></i></span>
     <span><strong>Bakiye Ekle</strong><small>Hesabınıza bakiye ekleyerek otomatik ödeme yapın.</small></span>
    </a>
    <a class="ixp-inv-method" href="{$WEB_ROOT}/bankahesaplari">
     <span class="ixp-inv-method-icon is-teal"><i class="fas fa-university" aria-hidden="true"></i></span>
     <span><strong>Banka Hesaplarımız</strong><small>Banka havalesi ile ödeme yapabilirsiniz.</small></span>
    </a>
   </div>
  </section>
 </div>
 </div>
 </div>
</div>

<script>
 {literal}
  jQuery(function() {
   var table = jQuery('#ixirInvoicesTable');
   if (!table.length || !jQuery.fn.DataTable || jQuery.fn.DataTable.isDataTable(table)) return;
   var filters = jQuery('.ixp-inv-filter');
   var group = '';

   jQuery.fn.dataTable.ext.search.push(function(settings, data, index) {
    if (!group || settings.nTable !== table[0]) return true;
    return settings.aoData[index].nTr.getAttribute('data-group') === group;
   });

   var api = table.DataTable({
    dom: '<"ixp-svc-tools"lf>t<"ixp-svc-foot"ip>',
    responsive: false,
    autoWidth: false,
    stateSave: false,
    pageLength: 10,
    lengthMenu: [[10, 25, 50, -1], [10, 25, 50, 'Tüm']],
    order: [[1, 'desc']],
    columnDefs: [{ orderable: false, targets: 5 }, { orderData: [1, 0], targets: 1 }],
    language: {
     emptyTable: 'Henüz faturanız bulunmamaktadır.',
     info: 'Toplam _TOTAL_ kayıt',
     infoEmpty: 'Toplam 0 kayıt',
     infoFiltered: '(_MAX_ kayıt içinden)',
     lengthMenu: '_MENU_ kayıt göster',
     search: 'Ara:',
     zeroRecords: 'Eşleşen fatura bulunamadı.',
     paginate: { previous: 'Önceki', next: 'Sonraki' }
    }
   });

   var setGroup = function(value) {
    group = value;
    filters.each(function() {
     this.setAttribute('aria-pressed', String(this.getAttribute('data-filter') === value));
    });
   };

   filters.on('click', function() {
    setGroup(this.getAttribute('data-filter'));
    api.draw();
   });

   jQuery('#ixirInvoicesAll').on('click', function() {
    setGroup('');
    api.search('').page.len(-1).draw();
   });
  });
 {/literal}
</script>
