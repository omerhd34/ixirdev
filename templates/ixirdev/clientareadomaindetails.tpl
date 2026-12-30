{include file="$template/components/clientarea/domain-open.tpl" ixirDomTab="tabOverview"}

{if $registrarcustombuttonresult == "success"}
 {include file="$template/includes/alert.tpl" type="success" msg=$LANG.moduleactionsuccess}
{elseif $registrarcustombuttonresult}
 {include file="$template/includes/alert.tpl" type="error" msg=$LANG.moduleactionfailed}
{/if}

{if $unpaidInvoice || $systemStatus != 'Active'}
 <div class="ixp-dd-notices">
  {if $unpaidInvoice}
   <div class="alert alert-{if $unpaidInvoiceOverdue}danger{else}warning{/if} ixp-dd-invoice" id="alert{if $unpaidInvoiceOverdue}Overdue{else}Unpaid{/if}Invoice">
    <span>{$unpaidInvoiceMessage}</span>
    <a href="{$WEB_ROOT}/viewinvoice.php?id={$unpaidInvoice}" class="ixp-btn ixp-btn--blue"><i class="fas fa-credit-card" aria-hidden="true"></i> Faturayı Öde</a>
   </div>
  {/if}
  {if $systemStatus != 'Active'}
   <div class="alert alert-warning ixp-dd-inactive" role="alert">{$LANG.domainCannotBeManagedUnlessActive}</div>
  {/if}
 </div>
{/if}

<div class="ixp-dd-pane" id="genel-bakis">
 {if $alerts}
  {foreach $alerts as $alert}
   {include file="$template/includes/alert.tpl" type=$alert.type msg="<strong>{$alert.title}</strong><br>{$alert.description}"}
  {/foreach}
 {/if}

 {if $lockstatus eq "unlocked"}
  <div class="alert alert-danger" role="alert"><strong>{$LANG.domaincurrentlyunlocked}</strong><br>{$LANG.domaincurrentlyunlockedexp}</div>
 {/if}

 <section class="ixp-card" aria-labelledby="ixpDdInfo">
  <header class="ixp-card-head">
   <h2 id="ixpDdInfo"><i class="fas fa-info-circle" aria-hidden="true"></i> Alan Adı Bilgileri</h2>
   {if $canDomainBeManaged && $renew}
    <a class="ixp-btn ixp-btn--green" href="{routePath('domain-renewal', $domain)}"><i class="fas fa-sync-alt" aria-hidden="true"></i> Alan Adını Yenile</a>
   {/if}
  </header>
  <dl class="ixp-dd-facts is-columns{if $lockstatus == "locked" || $lockstatus == "unlocked"} has-lock{/if}">
   <div><dt>{$LANG.clientareahostingdomain}</dt><dd>{$domain}</dd></div>
   <div><dt>{$LANG.clientareastatus}</dt><dd>{$status}</dd></div>
   <div><dt>Otomatik Yenileme</dt><dd><span class="ixp-dd-state is-{if $autorenew}on{else}off{/if}"><i class="fas {if $autorenew}fa-check-circle{else}fa-times-circle{/if}" aria-hidden="true"></i> {if $autorenew}{$LANG.domainsautorenewenabled}{else}{$LANG.domainsautorenewdisabled}{/if}</span></dd></div>
   {if $lockstatus == "locked" || $lockstatus == "unlocked"}
    <div><dt>Registrar Kilidi</dt><dd><span class="ixp-dd-state is-{if $lockstatus == "locked"}on{else}off{/if}"><i class="fas {if $lockstatus == "locked"}fa-lock{else}fa-lock-open{/if}" aria-hidden="true"></i> {if $lockstatus == "locked"}{$LANG.domainsautorenewenabled}{else}{$LANG.domainsautorenewdisabled}{/if}</span></dd></div>
   {/if}
   <div><dt>{$LANG.clientareahostingregdate}</dt><dd>{$registrationdate}</dd></div>
   <div><dt>{$LANG.clientareahostingnextduedate}</dt><dd>{$nextduedate}</dd></div>
   <div><dt>Alan Adı Süresi Bitiş Tarihi</dt><dd>{if $ixirDomainInfo.expiry}{$ixirDomainInfo.expiry}{elseif $ixirDomainInfo.id}Henüz belirlenmedi{else}—{/if}</dd></div>
  </dl>

  {if $canDomainBeManaged && $systemStatus == 'Active' && ($managementoptions.nameservers || $managementoptions.contacts || $managementoptions.locking)}
   <div class="ixp-dd-actions">
    {if $managementoptions.nameservers}
     <a class="ixp-btn ixp-btn--blue" href="#isim-sunuculari"><i class="fas fa-server" aria-hidden="true"></i> Nameserver Değiştir</a>
    {/if}
    {if $managementoptions.contacts}
     <a class="ixp-btn ixp-btn--ghost" href="{$WEB_ROOT}/clientarea.php?action=domaincontacts&amp;domainid={$domainid}"><i class="fas fa-address-card" aria-hidden="true"></i> İletişim Bilgilerini Güncelle</a>
    {/if}
    {if $managementoptions.locking}
     <a class="ixp-btn ixp-btn--ghost" href="#transfer-kilidi"><i class="fas fa-lock" aria-hidden="true"></i> Registrar Kilidi</a>
    {/if}
   </div>
  {/if}
 </section>

 <section class="ixp-card" aria-labelledby="ixpDdPay">
  <header class="ixp-card-head">
   <h2 id="ixpDdPay"><i class="fas fa-credit-card" aria-hidden="true"></i> Ödeme Bilgileri</h2>
   <a class="ixp-btn ixp-btn--ghost" href="{$WEB_ROOT}/clientarea.php?action=invoices"><i class="fas fa-file-invoice" aria-hidden="true"></i> Faturaları Görüntüle</a>
  </header>
  <dl class="ixp-dd-facts is-three">
   <div><dt>İlk Ödeme Tutarı</dt><dd>{$firstpaymentamount}</dd></div>
   <div><dt>Yenileme Tutarı</dt><dd>{$recurringamount} <small>/ {$registrationperiod} {$LANG.orderyears}</small></dd></div>
   <div><dt>Ödeme Yöntemi</dt><dd>{$paymentmethod}</dd></div>
  </dl>
 </section>

 {if $sslStatus}
  <section class="ixp-card" aria-labelledby="ixpDdSsl">
   <header class="ixp-card-head">
    <h2 id="ixpDdSsl"><i class="fas fa-shield-alt" aria-hidden="true"></i> {$LANG.sslState.sslStatus}</h2>
   </header>
   <div class="ixp-dd-table-wrap ixp-dd-ssl">
    <table class="ixp-dd-table is-ssl">
     <thead>
      <tr>
       <th scope="col">{$LANG.sslState.sslStatus}</th>
       <th scope="col">SSL Sağlayıcı</th>
       <th scope="col">{$LANG.sslState.startDate}</th>
       <th scope="col">SSL Bitiş Tarihi</th>
      </tr>
     </thead>
     <tbody>
      <tr>
       <td>
        <span class="ixp-dd-ssl-badge{if !$sslStatus->needsResync()}{if $sslStatus->isActive()} is-on{elseif $sslStatus->isInactive()} is-off{/if}{/if}" id="ixpDdSslBadge">
         {if $sslStatus->needsResync()}<img src="{$sslStatus->getImagePath()}" alt="" data-type="domain" data-domain="{$domain}" data-showlabel="1" class="{$sslStatus->getClass()}">{/if}
         <i class="fas {if !$sslStatus->needsResync() && $sslStatus->isInactive()}fa-lock-open{else}fa-lock{/if}" aria-hidden="true"></i>
         <span id="statusDisplayLabel" data-loading="{if $sslStatus->needsResync()}1{else}0{/if}" data-valid="Geçerli SSL Mevcut" data-unknown="{$LANG.sslState.sslUnknown|escape}">{if $sslStatus->needsResync()}{$LANG.loading}{elseif $sslStatus->isActive()}Geçerli SSL Mevcut{else}{$sslStatus->getStatusDisplayLabel()}{/if}</span>
        </span>
       </td>
       <td id="ssl-issuer">{if $sslStatus->needsResync()}{$LANG.loading}{elseif $sslStatus->isActive() && $sslStatus->issuerName}{$sslStatus->issuerName}{else}—{/if}</td>
       <td id="ssl-startdate">{if $sslStatus->needsResync()}{$LANG.loading}{elseif $sslStatus->isActive() && $sslStatus->startDate}{$sslStatus->startDate->toClientDateFormat()}{else}—{/if}</td>
       <td id="ssl-expirydate">{if $sslStatus->needsResync()}{$LANG.loading}{elseif $sslStatus->isActive() && $sslStatus->expiryDate}{$sslStatus->expiryDate->toClientDateFormat()}{else}—{/if}</td>
      </tr>
     </tbody>
    </table>
   </div>
  </section>
 {/if}

 {if $registrarclientarea}
  <section class="ixp-card ixp-dd-module moduleoutput">{$registrarclientarea|replace:'modulebutton':'btn'}</section>
 {/if}

 {foreach $hookOutput as $output}
  {if $output}
   <div class="ixp-card ixp-dd-module">{$output}</div>
  {/if}
 {/foreach}
</div>

{if $ixirNavMap.tabAutorenew}
<div class="ixp-dd-pane" id="otomatik-yenileme" hidden>
 {if $changeAutoRenewStatusSuccessful}
  {include file="$template/includes/alert.tpl" type="success" msg=$LANG.changessavedsuccessfully}
 {/if}
 <section class="ixp-card" aria-labelledby="ixpDdRenew">
  <header class="ixp-card-head">
   <h2 id="ixpDdRenew"><i class="fas fa-sync-alt" aria-hidden="true"></i> Otomatik Yenileme</h2>
   <span class="ixp-sec-badge is-{if $autorenew}on{else}off{/if}"><i class="fas {if $autorenew}fa-check-circle{else}fa-times-circle{/if}" aria-hidden="true"></i> {if $autorenew}{$LANG.domainsautorenewenabled}{else}{$LANG.domainsautorenewdisabled}{/if}</span>
  </header>
  <div class="ixp-dd-body ixp-dd-renew">
   <div class="alert alert-info ixp-dd-renew-info">
    <i class="fas fa-info-circle" aria-hidden="true"></i>
    <span>{if $autorenew}Alan adınız süresi dolmadan önce otomatik olarak yenilenecek ve faturalandırılacaktır. Hesabınızda kredi bakiyesi varsa ücret bakiyenizden düşülür.{else}Alan adınızı süresi dolmadan önce kendiniz yenilemeniz gerekir. Otomatik yenilemeyi açarsanız ve hesabınızda kredi bakiyesi varsa ücret bakiyenizden düşülür.{/if}</span>
   </div>
   <form method="post" action="{$smarty.server.PHP_SELF}?action=domaindetails#otomatik-yenileme">
    <input type="hidden" name="id" value="{$domainid}">
    <input type="hidden" name="sub" value="autorenew">
    {if $autorenew}
     <input type="hidden" name="autorenew" value="disable">
     <button type="submit" class="ixp-btn ixp-btn--red"><i class="far fa-times-circle" aria-hidden="true"></i> Devre Dışı Bırak</button>
    {else}
     <input type="hidden" name="autorenew" value="enable">
     <button type="submit" class="ixp-btn ixp-btn--green"><i class="far fa-check-circle" aria-hidden="true"></i> {$LANG.domainsautorenewenable}</button>
    {/if}
   </form>
  </div>
 </section>
</div>
{/if}

{if $ixirNavMap.tabNameservers}
<div class="ixp-dd-pane" id="isim-sunuculari" hidden>
 {if $nameservererror}
  {include file="$template/includes/alert.tpl" type="error" msg=$nameservererror}
 {/if}
 {if $subaction eq "savens"}
  {if $updatesuccess}
   {include file="$template/includes/alert.tpl" type="success" msg=$LANG.changessavedsuccessfully}
  {elseif $error}
   {include file="$template/includes/alert.tpl" type="error" msg=$error}
  {/if}
 {/if}
 {include file="$template/components/clientarea/domain-nameservers.tpl" ixirNsLocked=false}
</div>
{/if}

{if $ixirNavMap.tabReglock}
<div class="ixp-dd-pane" id="transfer-kilidi" hidden>
 {if $subaction eq "savereglock"}
  {if $updatesuccess}
   {include file="$template/includes/alert.tpl" type="success" msg=$LANG.changessavedsuccessfully}
  {elseif $error}
   {include file="$template/includes/alert.tpl" type="error" msg=$error}
  {/if}
 {/if}
 {include file="$template/components/clientarea/domain-reglock.tpl" ixirRegLocked=false}
</div>
{/if}

{if $ixirNavMap.tabRelease}
<div class="ixp-dd-pane" id="alan-adi-tasima" hidden>
 {if $releaseDomainSuccessful}
  {include file="$template/includes/alert.tpl" type="success" msg=$LANG.changessavedsuccessfully}
 {elseif !empty($error)}
  {include file="$template/includes/alert.tpl" type="error" msg=$error}
 {/if}
 <section class="ixp-card" aria-labelledby="ixpDdRelease">
  <header class="ixp-card-head">
   <h2 id="ixpDdRelease"><i class="fas fa-share-square" aria-hidden="true"></i> {$LANG.domainrelease}</h2>
  </header>
  <div class="ixp-dd-body">
   <p class="ixp-dd-lead">{$LANG.domainreleasedescription}</p>
   <form method="post" action="{$smarty.server.PHP_SELF}?action=domaindetails#alan-adi-tasima">
    <input type="hidden" name="sub" value="releasedomain">
    <input type="hidden" name="id" value="{$domainid}">
    <div class="ixp-dd-fields">
     <div class="ixp-field">
      <label for="inputReleaseTag">{$LANG.domainreleasetag}</label>
      <input type="text" class="ixp-input" id="inputReleaseTag" name="transtag" autocomplete="off">
     </div>
    </div>
    <div class="ixp-sec-actions">
     <button type="submit" class="ixp-btn ixp-btn--blue"><i class="fas fa-share-square" aria-hidden="true"></i> {$LANG.domainrelease}</button>
    </div>
   </form>
  </div>
 </section>
</div>
{/if}

{if $ixirNavMap.tabAddons}
<div class="ixp-dd-pane" id="eklentiler" hidden>
 {include file="$template/components/clientarea/domain-addon.tpl" ixirAddonLocked=false}
</div>
{/if}

{foreach $ixirNavLocked as $ixirLock}
 <div class="ixp-dd-pane" id="{$ixirLock.id}" hidden>
  {if $ixirLock.key == 'tabNameservers'}
   {include file="$template/components/clientarea/domain-nameservers.tpl" ixirNsLocked=true}
  {elseif $ixirLock.key == 'tabReglock'}
   {include file="$template/components/clientarea/domain-reglock.tpl" ixirRegLocked=true}
  {elseif $ixirLock.key == 'tabAddons'}
   {include file="$template/components/clientarea/domain-addon.tpl" ixirAddonLocked=true}
  {elseif $ixirLock.key == 'action=domaincontacts'}
   {include file="$template/components/clientarea/domain-contacts.tpl" ixirContactLocked=true}
  {elseif $ixirLock.key == 'action=domainregisterns'}
   {include file="$template/components/clientarea/domain-hosts.tpl" ixirHostLocked=true}
  {elseif $ixirLock.key == 'action=domaingetepp'}
   {include file="$template/components/clientarea/domain-epp.tpl" ixirEppLocked=true}
  {else}
  <section class="ixp-card">
   <header class="ixp-card-head">
    <h2><i class="fas {$ixirLock.icon}" aria-hidden="true"></i> {$ixirLock.label}</h2>
   </header>
   <div class="ixp-dd-lockbox">
    <span class="ixp-sec-icon is-amber"><i class="fas fa-lock" aria-hidden="true"></i></span>
    <div>
     <h3>{if $systemStatus != 'Active'}Bu bölüm alan adınız aktif olunca açılacak{else}Bu bölüm bu alan adı için kullanılamıyor{/if}</h3>
     <p>{$ixirLock.text}{if $systemStatus != 'Active'} Alan adınızın şu anki durumu: <strong>{$status}</strong>.{/if}</p>
    </div>
   </div>
  </section>
  {/if}
 </div>
{/foreach}

{include file="$template/components/clientarea/domain-close.tpl"}

<script>
 {literal}
 (function() {
  var root = document.getElementById('ixpDomainPanel');
  if (!root) return;
  var panes = Array.prototype.slice.call(root.querySelectorAll('.ixp-dd-pane'));

  var renamed = {
   '#tabOverview': '#genel-bakis',
   '#tabAutorenew': '#otomatik-yenileme',
   '#tabNameservers': '#isim-sunuculari',
   '#tabReglock': '#transfer-kilidi',
   '#tabAddons': '#eklentiler',
   '#tabRelease': '#alan-adi-tasima'
  };

  function find(hash) {
   hash = renamed[hash] || hash;
   return panes.filter(function(pane) { return '#' + pane.id === hash; })[0];
  }

  function show(pane) {
   panes.forEach(function(item) { item.hidden = item !== pane; });
   root.querySelectorAll('.ixp-dd-nav a').forEach(function(link) {
    var current = link.hash === '#' + pane.id;
    link.classList.toggle('is-current', current);
    if (current) link.setAttribute('aria-current', 'page');
    else link.removeAttribute('aria-current');
   });
   root.querySelector('.ixp-dd-nav').dispatchEvent(new Event('ixp:current'));
  }

  function reveal() {
   if (root.getBoundingClientRect().top < 100 || root.getBoundingClientRect().top > window.innerHeight / 2) {
    root.scrollIntoView();
   }
  }

  root.addEventListener('click', function(e) {
   var link = e.target.closest('a');
   if (!link || !link.hash || link.target || e.ctrlKey || e.metaKey || e.shiftKey) return;
   var pane = find(link.hash);
   if (!pane) return;
   e.preventDefault();
   if (location.hash !== link.hash) history.pushState(null, '', location.pathname + location.search + link.hash);
   show(pane);
   reveal();
  });

  window.addEventListener('popstate', function() {
   show(find(location.hash) || panes[0]);
  });

  var ssl = document.getElementById('statusDisplayLabel');
  if (ssl && ssl.getAttribute('data-loading') === '1' && window.jQuery) {
   var loading = ssl.textContent;
   jQuery(document).ajaxComplete(function(event, xhr, settings) {
    if (settings.url.indexOf('ssl-check') === -1) return;
    var badge = document.getElementById('ixpDdSslBadge');
    var data = xhr.responseJSON;
    var known = data && !data.invalid && data.ssl && ssl.textContent !== loading;
    var active = known && data.ssl.status === 'active';
    var inactive = known && /\bssl-inactive\b/.test(data.class);
    badge.classList.toggle('is-on', !!active);
    badge.classList.toggle('is-off', !!inactive);
    badge.querySelector('i').className = 'fas ' + (inactive ? 'fa-lock-open' : 'fa-lock');
    if (active) ssl.textContent = ssl.getAttribute('data-valid');
    else if (!known) ssl.textContent = ssl.getAttribute('data-unknown');
    ['ssl-issuer', 'ssl-startdate', 'ssl-expirydate'].forEach(function(id) {
     var cell = document.getElementById(id);
     if (!active || !cell.textContent.trim()) cell.textContent = '—';
    });
   });
  }

  var first = find(location.hash);
  if (first) {
   if (renamed[location.hash]) history.replaceState(null, '', location.pathname + location.search + '#' + first.id);
   show(first);
   window.addEventListener('load', function() { setTimeout(reveal, 50); });
  }
 })();
 {/literal}
</script>
