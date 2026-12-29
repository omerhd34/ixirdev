{include file="$template/components/clientarea/domain-open.tpl" ixirDomTab="action=domaindns"}
{assign var="ixirDnsTypes" value=['A' => 'domainDns.a', 'AAAA' => 'domainDns.aaaa', 'MXE' => 'domainDns.mxe', 'MX' => 'domainDns.mx', 'CNAME' => 'domainDns.cname', 'TXT' => 'domainDns.txt', 'URL' => 'domainDns.url', 'FRAME' => 'domainDns.frame']}

{if $error}
 {include file="$template/includes/alert.tpl" type="error" msg=$error}
{/if}

<section class="ixp-card" aria-labelledby="ixpDdDns">
 <header class="ixp-card-head">
  <h2 id="ixpDdDns"><i class="fas fa-sitemap" aria-hidden="true"></i> {$LANG.domaindnsmanagement}</h2>
 </header>
 <div class="ixp-dd-body">
  <p class="ixp-dd-lead">{$LANG.domaindnsmanagementdesc}</p>
  {if $external}
   <div class="ixp-dd-external">{$code}</div>
  {else}
   <form method="post" action="{$smarty.server.PHP_SELF}?action=domaindns">
    <input type="hidden" name="sub" value="save">
    <input type="hidden" name="domainid" value="{$domainid}">
    <div class="ixp-dd-table-wrap">
     <table class="ixp-dd-table is-dns">
      <thead>
       <tr>
        <th scope="col">{$LANG.domaindnshostname}</th>
        <th scope="col">{$LANG.domaindnsrecordtype}</th>
        <th scope="col">{$LANG.domaindnsaddress}</th>
        <th scope="col">Öncelik *</th>
       </tr>
      </thead>
      <tbody>
       {foreach from=$dnsrecords item=dnsrecord}
        <tr>
         <td><input type="hidden" name="dnsrecid[]" value="{$dnsrecord.recid}"><input type="text" name="dnsrecordhost[]" value="{$dnsrecord.hostname|escape:'html':'UTF-8':false}" class="ixp-input" aria-label="{$LANG.domaindnshostname}"></td>
         <td>
          <select name="dnsrecordtype[]" class="ixp-input" aria-label="{$LANG.domaindnsrecordtype}">
           {foreach $ixirDnsTypes as $ixirDnsType => $ixirDnsLabel}
            <option value="{$ixirDnsType}"{if $dnsrecord.type eq $ixirDnsType} selected="selected"{/if}>{lang key=$ixirDnsLabel}</option>
           {/foreach}
          </select>
         </td>
         <td><input type="text" name="dnsrecordaddress[]" value="{$dnsrecord.address|escape:'html':'UTF-8':false}" class="ixp-input" aria-label="{$LANG.domaindnsaddress}"></td>
         <td>{if $dnsrecord.type eq "MX"}<input type="text" name="dnsrecordpriority[]" value="{$dnsrecord.priority}" class="ixp-input" aria-label="Öncelik">{else}<input type="hidden" name="dnsrecordpriority[]" value="N/A"><span class="ixp-dd-none">—</span>{/if}</td>
        </tr>
       {/foreach}
       <tr>
        <td><input type="text" name="dnsrecordhost[]" class="ixp-input" placeholder="Yeni kayıt" aria-label="Yeni {$LANG.domaindnshostname}"></td>
        <td>
         <select name="dnsrecordtype[]" class="ixp-input" aria-label="Yeni {$LANG.domaindnsrecordtype}">
          {foreach $ixirDnsTypes as $ixirDnsType => $ixirDnsLabel}
           <option value="{$ixirDnsType}">{lang key=$ixirDnsLabel}</option>
          {/foreach}
         </select>
        </td>
        <td><input type="text" name="dnsrecordaddress[]" class="ixp-input" aria-label="Yeni {$LANG.domaindnsaddress}"></td>
        <td><input type="text" name="dnsrecordpriority[]" class="ixp-input" aria-label="Yeni öncelik"></td>
       </tr>
      </tbody>
     </table>
    </div>
    <p class="ixp-sec-hint">* {$LANG.domaindnsmxonly}</p>
    <div class="ixp-sec-actions">
     <button type="submit" class="ixp-btn ixp-btn--blue"><i class="fas fa-save" aria-hidden="true"></i> {$LANG.clientareasavechanges}</button>
     <button type="reset" class="ixp-btn ixp-btn--ghost">{$LANG.clientareacancel}</button>
    </div>
   </form>
  {/if}
 </div>
</section>

{include file="$template/components/clientarea/domain-close.tpl"}
