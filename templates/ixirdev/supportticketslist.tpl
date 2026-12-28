<link rel="stylesheet" type="text/css" href="{$BASE_PATH_CSS}/dataTables.bootstrap.css">
<script src="{$BASE_PATH_JS}/jquery.dataTables.min.js"></script>
<script src="{$BASE_PATH_JS}/dataTables.bootstrap.min.js"></script>
{capture assign="ixirTicketsFlash"}{include file="$template/includes/flashmessage.tpl"}{/capture}

<div class="ixp" id="destek-taleplerim">
 {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="support"}

 <div class="ixp-main ixp-services">
  {if $ixirTicketsFlash|trim}
   <div class="ixp-flash">{$ixirTicketsFlash}</div>
  {/if}

  <section class="ixp-card" aria-labelledby="ixirTicketsTitle">
   <header class="ixp-card-head">
    <h2 id="ixirTicketsTitle"><i class="fas fa-ticket-alt" aria-hidden="true"></i> Destek Taleplerim</h2>
    <a class="ixp-btn ixp-btn--blue" href="{$WEB_ROOT}/submitticket.php">
     <i class="fas fa-plus" aria-hidden="true"></i> Yeni Destek Talebi
    </a>
   </header>
   <div class="ixp-svc-table-wrap">
    <table id="ixirTicketsTable" class="ixp-svc-table ixp-tkt-table">
     <thead>
      <tr>
       <th>ID</th>
       <th>Başlık</th>
       <th>Son Güncelleme</th>
       <th>Durum</th>
       <th>Detay</th>
      </tr>
     </thead>
     <tbody>
      {foreach $tickets as $ticket}
       <tr>
        <td data-label="ID"><span class="ixp-tkt-id">#{$ticket.tid}</span></td>
        <td data-label="Başlık">
         <span class="ixp-svc-copy">
          <a class="ixp-tkt-subject{if $ticket.unread} is-unread{/if}"
           href="{$WEB_ROOT}/viewticket.php?tid={$ticket.tid}&amp;c={$ticket.c}">{$ticket.subject}{if $ticket.unread}
            <span class="ixp-tkt-new">Yeni yanıt</span>{/if}</a>
          <small>{$ticket.department}</small>
         </span>
        </td>
        <td data-label="Son Güncelleme" data-order="{$ticket.normalisedLastReply|escape}">
         <span class="ixp-svc-date"><i class="far fa-clock" aria-hidden="true"></i> {$ticket.lastreply}</span>
        </td>
        <td data-label="Durum">
         <span class="ixp-tkt-status"
          {if $ticket.statusColor} style="--ixp-tkt-color: {$ticket.statusColor|escape}" {/if}>{$ticket.status|strip_tags}</span>
        </td>
        <td data-label="Detay">
         <a class="ixp-btn ixp-btn--soft-blue ixp-svc-manage"
          href="{$WEB_ROOT}/viewticket.php?tid={$ticket.tid}&amp;c={$ticket.c}"
          aria-label="#{$ticket.tid} numaralı talebi görüntüle">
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
   var table = jQuery('#ixirTicketsTable');
   if (!table.length || !jQuery.fn.DataTable || jQuery.fn.DataTable.isDataTable(table)) return;
   table.DataTable({
    dom: '<"ixp-svc-tools"lf>t<"ixp-svc-foot"ip>',
    responsive: false,
    autoWidth: false,
    stateSave: false,
    pageLength: 10,
    order: [[2, 'desc']],
    columnDefs: [{ orderable: false, targets: 4 }],
    language: {
     emptyTable: 'Destek talebiniz bulunmamaktadır.',
     info: 'Toplam _TOTAL_ kayıt',
     infoEmpty: 'Toplam 0 kayıt',
     infoFiltered: '(_MAX_ kayıt içinden)',
     lengthMenu: '_MENU_ kayıt göster',
     search: 'Ara:',
     zeroRecords: 'Eşleşen destek talebi bulunamadı.',
     paginate: { previous: 'Geri', next: 'İleri' }
    }
   });
  });
 {/literal}
</script>
