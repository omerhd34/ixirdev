<div class="ixp" id="sunucu-ag-durumu">
 {if $loggedin}
  {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="support"}
 {else}
  <div class="ixp-sheet ixp-tk-guest">
  <div class="ixp-wrap">
 {/if}

 <div class="ixp-main">
  <header class="ixp-card ixp-net-intro">
   <span class="ixp-sec-icon is-blue"><i class="fas fa-server" aria-hidden="true"></i></span>
   <div>
    <h1>Sunucu Durumu</h1>
    <p>{$LANG.serverstatusheadingtext}</p>
   </div>
  </header>

  <section class="ixp-card" aria-labelledby="ixirNetTitle">
   <div class="ixp-card-head">
    <h2 id="ixirNetTitle"><i class="fas fa-network-wired" aria-hidden="true"></i> Ağ Durumu ve Sorunlar</h2>
   </div>
   {foreach $issues as $issue}
    <article class="ixp-net-issue{if $issue.clientaffected} is-mine{/if}">
     <div class="ixp-net-issue-head">
      <h3>{$issue.title}</h3>
      <span class="ixp-status {if $issue.rawPriority == 'Critical'}is-overdue{elseif $issue.rawPriority == 'High'}is-unpaid{elseif $issue.rawPriority == 'Low'}is-paid{/if}">{$LANG.networkissuespriority}: {$issue.priority}</span>
      <span class="ixp-status">{$issue.status}</span>
     </div>
     <div class="ixp-net-text">{$issue.description}</div>
     <ul class="ixp-net-meta">
      {if $issue.server || $issue.affecting}
       <li><strong>{$LANG.networkissuesaffecting} {$issue.type}:</strong> {if $issue.type == $LANG.networkissuestypeserver}{$issue.server}{else}{$issue.affecting}{/if}</li>
      {/if}
      <li><strong>{$LANG.networkissuesdate}:</strong> {$issue.startdate}{if $issue.enddate} - {$issue.enddate}{/if}</li>
      <li><strong>{$LANG.networkissueslastupdated}:</strong> {$issue.lastupdate}</li>
     </ul>
    </article>
   {foreachelse}
    <div class="ixp-net-ok">
     <i class="fas fa-check-circle" aria-hidden="true"></i>
     <h3>Tüm Sistemler Çalışıyor</h3>
     <p>Şu an için bir ağ sorunu bulunmuyor.</p>
    </div>
   {/foreach}
  </section>

  {if $prevpage || $nextpage}
   <nav class="ixp-net-pager" aria-label="Sayfalar">
    {if $prevpage}
     <a class="ixp-btn ixp-btn--ghost" href="{$WEB_ROOT}/serverstatus.php?{if $view}view={$view|escape:'url'}&amp;{/if}page={$prevpage}">
      <i class="fas fa-chevron-left" aria-hidden="true"></i> {$LANG.previouspage}</a>
    {/if}
    {if $nextpage}
     <a class="ixp-btn ixp-btn--ghost" href="{$WEB_ROOT}/serverstatus.php?{if $view}view={$view|escape:'url'}&amp;{/if}page={$nextpage}">
      {$LANG.nextpage} <i class="fas fa-chevron-right" aria-hidden="true"></i></a>
    {/if}
   </nav>
  {/if}

  {if $servers}
   <section class="ixp-card" aria-labelledby="ixirNetServers">
    <div class="ixp-card-head">
     <h2 id="ixirNetServers"><i class="fas fa-server" aria-hidden="true"></i> Sunucular</h2>
    </div>
    <div class="ixp-table-wrap">
     <table class="ixp-table">
      <thead>
       <tr>
        <th scope="col">{$LANG.servername}</th>
        <th scope="col">HTTP</th>
        <th scope="col">FTP</th>
        <th scope="col">POP3</th>
        <th scope="col">{$LANG.serverstatusserverload}</th>
        <th scope="col">{$LANG.serverstatusuptime}</th>
       </tr>
      </thead>
      <tbody>
       {foreach $servers as $num => $server}
        <tr>
         <td class="ixp-cell-title">{$server.name}</td>
         <td id="port80_{$num}"><span class="fas fa-spinner fa-spin"></span></td>
         <td id="port21_{$num}"><span class="fas fa-spinner fa-spin"></span></td>
         <td id="port110_{$num}"><span class="fas fa-spinner fa-spin"></span></td>
         <td id="load{$num}"><span class="fas fa-spinner fa-spin"></span></td>
         <td id="uptime{$num}"><span class="fas fa-spinner fa-spin"></span></td>
        </tr>
       {/foreach}
      </tbody>
     </table>
    </div>
    <script>
     jQuery(document).ready(function() {
      {foreach $servers as $num => $server}
       checkPort({$num}, 80);
       checkPort({$num}, 21);
       checkPort({$num}, 110);
       getStats({$num});
      {/foreach}
     });
    </script>
   </section>
  {/if}
 </div>
 </div>
 </div>
</div>
