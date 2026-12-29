{if $ixirNsLocked}{assign var="ixirNsId" value="Locked"}{else}{assign var="ixirNsId" value=""}{/if}
{assign var="ixirNsDefault" value=(!$ixirNsLocked && $defaultns)}
{assign var="ixirNsRetry" value=(!$ixirNsLocked && $subaction == 'savens' && $error)}
<section class="ixp-card" aria-labelledby="ixpDdNs{$ixirNsId}">
 <header class="ixp-card-head">
  <h2 id="ixpDdNs{$ixirNsId}"><i class="fas fa-server" aria-hidden="true"></i> {$LANG.domainnameservers}</h2>
 </header>
 <div class="ixp-dd-body ixp-dd-ns">
  <div class="alert alert-info ixp-dd-renew-info">
   <i class="fas fa-info-circle" aria-hidden="true"></i>
   <span>{$LANG.domainnsexp}</span>
  </div>
  {if $ixirNsLocked}
   <div class="alert alert-warning ixp-dd-renew-info">
    <i class="fas fa-lock" aria-hidden="true"></i>
    <span>{if $systemStatus != 'Active'}Bu bölüm alan adınız aktif olunca açılacak. Alan adınızın şu anki durumu: {$status}.{else}Bu alan adının nameserver adresleri şu anda buradan değiştirilemiyor.{/if}</span>
   </div>
  {/if}
  <form method="post" action="{$smarty.server.PHP_SELF}?action=domaindetails#tabNameservers">
   <fieldset class="ixp-dd-ns-set"{if $ixirNsLocked} disabled{/if}>
    <legend class="sr-only">Nameserver seçimi</legend>
    <input type="hidden" name="id" value="{$domainid}">
    <input type="hidden" name="sub" value="savens">
    <div class="ixp-dd-ns-choices">
     <label class="ixp-sec-choice">
      <input type="radio" name="nschoice" value="default" onclick="disableFields('domnsinputs',true)"{if $ixirNsDefault} checked{/if}>
      <span><strong>{$LANG.nschoicedefault}</strong> - Varsayılan nameserver ayarlarını kullan</span>
     </label>
     <label class="ixp-sec-choice">
      <input type="radio" name="nschoice" value="custom" onclick="disableFields('domnsinputs',false)"{if !$ixirNsDefault} checked{/if}>
      <span><strong>{$LANG.nschoicecustom}</strong> - Özel nameserver ayarları belirle</span>
     </label>
    </div>
    {if !$ixirNsLocked && $nameservers[1].value}
     <p class="ixp-dd-ns-now">Şu an kullanılan: <strong>{for $num=1 to 5}{if $nameservers[$num].value}{if $num > 1}, {/if}{$nameservers[$num].value|escape:'html':'UTF-8':false}{/if}{/for}</strong></p>
    {/if}
    <div class="ixp-dd-ns-rows">
     {for $num=1 to 5}
      {assign var="ixirNsKey" value="ns`$num`"}
      <div>
       <label for="inputNs{$ixirNsId}{$num}">{$LANG.clientareanameserver} {$num}</label>
       <input type="text" name="ns{$num}" class="ixp-input{if !$ixirNsLocked} domnsinputs{/if}" id="inputNs{$ixirNsId}{$num}" value="{if $ixirNsRetry}{$smarty.post.$ixirNsKey|escape:'html':'UTF-8':false}{/if}" placeholder="ns{$num}.example.com" autocomplete="off" autocapitalize="none" spellcheck="false"{if $num < 3} required{/if}{if $ixirNsDefault} disabled{/if}>
      </div>
     {/for}
    </div>
    <div class="ixp-dd-ns-actions">
     <button type="submit" class="ixp-btn ixp-btn--blue"><i class="fas fa-save" aria-hidden="true"></i> {$LANG.changenameservers}</button>
    </div>
   </fieldset>
  </form>
 </div>
</section>
