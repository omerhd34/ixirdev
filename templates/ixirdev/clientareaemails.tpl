<link rel="stylesheet" type="text/css" href="{$BASE_PATH_CSS}/dataTables.bootstrap.css">
<script src="{$BASE_PATH_JS}/jquery.dataTables.min.js"></script>
<script src="{$BASE_PATH_JS}/dataTables.bootstrap.min.js"></script>

<div class="ixp" id="eposta-gecmisi">
 {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="support"}

 <div class="ixp-main ixp-services">
  <section class="ixp-card" aria-labelledby="ixirEmailsTitle">
   <header class="ixp-card-head">
    <h2 id="ixirEmailsTitle"><i class="fas fa-envelope-open-text" aria-hidden="true"></i> Gönderilen E-Postalar</h2>
   </header>
   <div class="ixp-svc-table-wrap">
    <table id="ixirEmailsTable" class="ixp-svc-table ixp-tkt-table">
     <thead>
      <tr>
       <th><i class="far fa-calendar-alt" aria-hidden="true"></i> Gönderildiği Tarih</th>
       <th><i class="far fa-clock" aria-hidden="true"></i> Saat</th>
       <th><i class="far fa-envelope" aria-hidden="true"></i> Mesaj Başlığı</th>
       <th><i class="far fa-eye" aria-hidden="true"></i> Detay</th>
      </tr>
     </thead>
     <tbody>
      {foreach $emails as $email}
       {assign var="ixirTitle" value=$ixirEmailTitles[$email.id]|default:$email.subject}
       {assign var="ixirDate" value=$email.date|regex_replace:'/[ ]*[(]?[0-9]+:[0-9:]+[)]?[ ]*$/':''}
       {assign var="ixirTime" value=$email.date|replace:$ixirDate:''|regex_replace:'/[^0-9:]/':''}
       <tr>
        <td data-label="Tarih" data-order="{$email.normalisedDate|escape}">
         <span class="ixp-svc-date">{$ixirDate}</span>
        </td>
        <td data-label="Saat">
         <span class="ixp-svc-date">{$ixirTime|default:'-'}</span>
        </td>
        <td data-label="Başlık">
         <span class="ixp-svc-copy">
          <span class="ixp-tkt-subject">{$ixirTitle}</span>
         </span>
        </td>
        <td data-label="Detay">
         <a class="ixp-btn ixp-btn--soft-blue ixp-svc-manage" href="{$WEB_ROOT}/viewemail.php?id={$email.id}"
          target="_blank" aria-label="{$ixirTitle|strip_tags|escape:'html':'UTF-8':false}: Görüntüle">
          <i class="fas fa-eye" aria-hidden="true"></i> Görüntüle
         </a>
        </td>
       </tr>
      {/foreach}
     </tbody>
    </table>
   </div>
  </section>
 </div>
 </div>
 </div>
</div>

<script>
 {literal}
  jQuery(function() {
   var table = jQuery('#ixirEmailsTable');
   if (!table.length || !jQuery.fn.DataTable || jQuery.fn.DataTable.isDataTable(table)) return;
   table.DataTable({
    dom: '<"ixp-svc-tools"lf>t<"ixp-svc-foot"ip>',
    responsive: false,
    autoWidth: false,
    stateSave: false,
    pageLength: 10,
    order: [[0, 'desc']],
    columnDefs: [{ orderable: false, targets: [1, 3] }],
    language: {
     emptyTable: 'Size gönderilmiş e-posta bulunmamaktadır.',
     info: 'Toplam _TOTAL_ kayıt',
     infoEmpty: 'Toplam 0 kayıt',
     infoFiltered: '(_MAX_ kayıt içinden)',
     lengthMenu: '_MENU_ kayıt göster',
     search: 'Ara:',
     zeroRecords: 'Eşleşen e-posta bulunamadı.',
     paginate: { previous: 'Geri', next: 'İleri' }
    }
   });
  });
 {/literal}
</script>
