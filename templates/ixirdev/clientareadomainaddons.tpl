{include file="$template/components/clientarea/domain-open.tpl" ixirDomTab="tabAddons"}
{assign var="ixirAddonTitle" value=$LANG.domainaddons}
{assign var="ixirAddonText" value=""}
{assign var="ixirAddonPrice" value=""}
{if $addon eq "dnsmanagement"}
 {assign var="ixirAddonTitle" value=$LANG.domainaddonsdnsmanagement}
 {assign var="ixirAddonText" value=$LANG.domainaddonsdnsmanagementinfo}
 {assign var="ixirAddonPrice" value=$addonspricing.dnsmanagement}
{elseif $addon eq "emailfwd"}
 {assign var="ixirAddonTitle" value=$LANG.domainemailforwarding}
 {assign var="ixirAddonText" value=$LANG.domainaddonsemailforwardinginfo}
 {assign var="ixirAddonPrice" value=$addonspricing.emailforwarding}
{elseif $addon eq "idprotect"}
 {assign var="ixirAddonTitle" value=$LANG.domainidprotection}
 {assign var="ixirAddonText" value=$LANG.domainaddonsidprotectioninfo}
 {assign var="ixirAddonPrice" value=$addonspricing.idprotection}
{/if}

<section class="ixp-card" aria-labelledby="ixpDdAddon">
 <header class="ixp-card-head">
  <h2 id="ixpDdAddon"><i class="fas fa-puzzle-piece" aria-hidden="true"></i> {$ixirAddonTitle}</h2>
 </header>
 <form method="post" action="{$smarty.server.PHP_SELF}?action=domainaddons" class="ixp-dd-body">
  <input type="hidden" name="{$action}" value="{$addon}">
  <input type="hidden" name="id" value="{$domainid}">
  <input type="hidden" name="confirm" value="1">
  <input type="hidden" name="token" value="{$token}">
  {if $action eq "disable" && $success}
   {include file="$template/includes/alert.tpl" type="success" msg=$LANG.domainaddonscancelsuccess}
  {elseif $action eq "disable" && $error}
   {include file="$template/includes/alert.tpl" type="error" msg=$LANG.domainaddonscancelfailed}
  {else}
   <p class="ixp-dd-lead">{if $action eq "disable"}{$LANG.domainaddonscancelareyousure}{else}{$ixirAddonText}{/if}</p>
  {/if}
  <div class="ixp-sec-actions">
   {if $action eq "buy"}
    <button type="submit" name="enable" value="1" class="ixp-btn ixp-btn--green"><i class="fas fa-check" aria-hidden="true"></i> Etkinleştir{if $ixirAddonPrice} · {$ixirAddonPrice}{$LANG.domainaddonsperyear}{/if}</button>
   {elseif $action eq "disable" && !$success && !$error}
    <button type="submit" name="enable" value="1" class="ixp-btn ixp-btn--red"><i class="fas fa-times" aria-hidden="true"></i> {$LANG.domainaddonsconfirm}</button>
   {/if}
   <a href="{$WEB_ROOT}/clientarea.php?action=domaindetails&amp;id={$domainid}#eklentiler" class="ixp-btn ixp-btn--ghost"><i class="fas fa-chevron-left" aria-hidden="true"></i> Geri Dön</a>
  </div>
 </form>
</section>

{include file="$template/components/clientarea/domain-close.tpl"}
