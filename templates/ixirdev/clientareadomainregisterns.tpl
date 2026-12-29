{include file="$template/components/clientarea/domain-open.tpl" ixirDomTab="action=domainregisterns"}

{if $result}
 {include file="$template/includes/alert.tpl" type="warning" msg=$result}
{/if}
<div class="alert alert-info">{$LANG.domainregisternsexplanation}</div>

<section class="ixp-card" aria-labelledby="ixpDdNsReg">
 <header class="ixp-card-head">
  <h2 id="ixpDdNsReg"><i class="fas fa-plus-circle" aria-hidden="true"></i> Nameserver Oluştur</h2>
 </header>
 <form class="ixp-dd-body" method="post" action="{$smarty.server.PHP_SELF}?action=domainregisterns">
  <input type="hidden" name="sub" value="register">
  <input type="hidden" name="domainid" value="{$domainid}">
  <div class="ixp-dd-fields">
   <div class="ixp-field">
    <label for="inputNs1">{$LANG.domainregisternsns}</label>
    <div class="ixp-dd-suffix"><input type="text" class="ixp-input" id="inputNs1" name="ns" placeholder="ns1" autocomplete="off"><span>.{$domain}</span></div>
   </div>
   <div class="ixp-field">
    <label for="inputIp1">{$LANG.domainregisternsip}</label>
    <input type="text" class="ixp-input" id="inputIp1" name="ipaddress" autocomplete="off">
   </div>
  </div>
  <div class="ixp-sec-actions">
   <button type="submit" class="ixp-btn ixp-btn--blue"><i class="fas fa-plus" aria-hidden="true"></i> Oluştur</button>
  </div>
 </form>
</section>

<section class="ixp-card" aria-labelledby="ixpDdNsMod">
 <header class="ixp-card-head">
  <h2 id="ixpDdNsMod"><i class="fas fa-pencil-alt" aria-hidden="true"></i> Nameserver IP Adresini Değiştir</h2>
 </header>
 <form class="ixp-dd-body" method="post" action="{$smarty.server.PHP_SELF}?action=domainregisterns">
  <input type="hidden" name="sub" value="modify">
  <input type="hidden" name="domainid" value="{$domainid}">
  <div class="ixp-dd-fields">
   <div class="ixp-field is-wide">
    <label for="inputNs2">{$LANG.domainregisternsns}</label>
    <div class="ixp-dd-suffix"><input type="text" class="ixp-input" id="inputNs2" name="ns" placeholder="ns1" autocomplete="off"><span>.{$domain}</span></div>
   </div>
   <div class="ixp-field">
    <label for="inputIp2">{$LANG.domainregisternscurrentip}</label>
    <input type="text" class="ixp-input" id="inputIp2" name="currentipaddress" autocomplete="off">
   </div>
   <div class="ixp-field">
    <label for="inputIp3">{$LANG.domainregisternsnewip}</label>
    <input type="text" class="ixp-input" id="inputIp3" name="newipaddress" autocomplete="off">
   </div>
  </div>
  <div class="ixp-sec-actions">
   <button type="submit" class="ixp-btn ixp-btn--blue"><i class="fas fa-save" aria-hidden="true"></i> {$LANG.clientareasavechanges}</button>
  </div>
 </form>
</section>

<section class="ixp-card" aria-labelledby="ixpDdNsDel">
 <header class="ixp-card-head">
  <h2 id="ixpDdNsDel"><i class="fas fa-trash-alt" aria-hidden="true"></i> Nameserver Sil</h2>
 </header>
 <form class="ixp-dd-body" method="post" action="{$smarty.server.PHP_SELF}?action=domainregisterns">
  <input type="hidden" name="sub" value="delete">
  <input type="hidden" name="domainid" value="{$domainid}">
  <div class="ixp-dd-fields">
   <div class="ixp-field is-wide">
    <label for="inputNs3">{$LANG.domainregisternsns}</label>
    <div class="ixp-dd-suffix"><input type="text" class="ixp-input" id="inputNs3" name="ns" placeholder="ns1" autocomplete="off"><span>.{$domain}</span></div>
   </div>
  </div>
  <div class="ixp-sec-actions">
   <button type="submit" class="ixp-btn ixp-btn--pink"><i class="fas fa-trash-alt" aria-hidden="true"></i> Sil</button>
  </div>
 </form>
</section>

{include file="$template/components/clientarea/domain-close.tpl"}
