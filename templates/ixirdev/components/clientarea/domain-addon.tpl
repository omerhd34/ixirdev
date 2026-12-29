<div class="ixp-sec-block is-row">
 <span class="ixp-sec-icon is-{$ixirAddonColor}"><i class="fas {$ixirAddonIcon}" aria-hidden="true"></i></span>
 <div class="ixp-sec-body">
  <div class="ixp-sec-title">
   <h3>{$ixirAddonTitle}</h3>
   {if $ixirAddonOn}
    <span class="ixp-sec-badge is-on"><i class="fas fa-check-circle" aria-hidden="true"></i> {$LANG.domainsautorenewenabled}</span>
   {/if}
  </div>
  <p class="ixp-sec-text">{$ixirAddonText}</p>
 </div>
 <form action="{$WEB_ROOT}/clientarea.php?action=domainaddons" method="post" class="ixp-sec-actions">
  <input type="hidden" name="id" value="{$domainid}">
  {if $ixirAddonOn}
   <input type="hidden" name="disable" value="{$ixirAddonKey}">
   {if $ixirAddonManage}
    <a class="ixp-btn ixp-btn--blue" href="{$WEB_ROOT}/clientarea.php?action={$ixirAddonManage}&amp;domainid={$domainid}"><i class="fas fa-cog" aria-hidden="true"></i> {$LANG.manage}</a>
   {/if}
   <button type="submit" class="ixp-btn ixp-btn--pink"><i class="fas fa-times" aria-hidden="true"></i> {$LANG.disable}</button>
  {else}
   <input type="hidden" name="buy" value="{$ixirAddonKey}">
   <button type="submit" class="ixp-btn ixp-btn--green"><i class="fas fa-plus" aria-hidden="true"></i> Etkinleştir{if $ixirAddonPrice} · {$ixirAddonPrice}{/if}</button>
  {/if}
 </form>
</div>
