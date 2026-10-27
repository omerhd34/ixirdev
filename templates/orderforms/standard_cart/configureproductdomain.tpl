{include file="orderforms/standard_cart/common.tpl"}
<link href="{$WEB_ROOT}/templates/{$template}/css/product-domain.css?v=34" rel="stylesheet">

<div id="order-standard_cart" class="ixir-product-domain">

 <div class="row">
  <div class="cart-sidebar">
   {include file="orderforms/standard_cart/sidebar-categories.tpl"}
  </div>

  <div class="cart-body">
   <div class="header-lined">
    <h1 class="font-size-36">Web Siteniz İçin Bir Domain Belirleyiniz</h1>
   </div>
   {include file="orderforms/standard_cart/sidebar-categories-collapsed.tpl"}
   <form id="frmProductDomain">
    <input type="hidden" id="frmProductDomainPid" value="{$pid}" />
    <div class="domain-selection-options">
     <div class="option">
      <label class="ixir-dom-tab">
       <input type="radio" name="domainoption" value="incart" id="selincart" class="no-icheck" {if $incartdomains && ($domainoption eq "incart" || $ixirPreferredIncart)}
        checked{/if} />
       <i class="fas fa-shopping-basket" aria-hidden="true"></i>
       <span>Sepetteki Domain</span>
      </label>
      <div class="domain-input-group clearfix" id="domainincart">
       <p class="ixir-dom-hint">Sepetimde bulunan domain'i kullanmak istiyorum.</p>
       {if $incartdomains}
        <div class="ixir-dom-row">
         <div class="ixir-dom-field ixir-dom-field-select">
          <span class="ixir-dom-field-icon" aria-hidden="true"><i class="fas fa-globe"></i></span>
          <select id="incartsld" name="incartdomain" class="form-control">
           {foreach key=num item=incartdomain from=$incartdomains}
            <option value="{$incartdomain}"{if $ixirPreferredIncart && $incartdomain eq $ixirPreferredIncart} selected="selected"{/if}>{$incartdomain}</option>
           {/foreach}
          </select>
          <i class="fas fa-chevron-down ixir-dom-select-caret" aria-hidden="true"></i>
          <label for="incartsld">Domain (Alan Adı)</label>
         </div>
         <button type="submit" class="btn btn-primary"><i class="fas fa-check" aria-hidden="true"></i> {$LANG.orderForm.use}</button>
        </div>
       {else}
        <div class="ixir-dom-empty" role="status">
         <i class="fas fa-shopping-basket" aria-hidden="true"></i>
         <span>Sepetinizde kullanılabilecek bir domain bulunmuyor.</span>
        </div>
       {/if}
      </div>
     </div>
     {if $registerdomainenabled}
      <div class="option">
       <label class="ixir-dom-tab">
        <input type="radio" name="domainoption" value="register" id="selregister" class="no-icheck" {if !$ixirPreferredIncart && ($domainoption eq "register" || (!$incartdomains && $domainoption eq "incart"))}
         checked{/if} />
        <i class="fas fa-shopping-cart" aria-hidden="true"></i>
        <span>Yeni Domain Tescil</span>
       </label>
       <div class="domain-input-group clearfix" id="domainregister">
        <p class="ixir-dom-hint">Yeni bir domain kaydetmek istiyorum.</p>
        <div class="ixir-dom-alert" hidden role="alert">
         <i class="fas fa-exclamation-circle" aria-hidden="true"></i>
         <span>Lütfen domain(alan adı) bilginizi girin.</span>
        </div>
        <div class="ixir-dom-row">
         <div class="ixir-dom-field">
          <span class="ixir-dom-field-icon" aria-hidden="true"><i class="fas fa-globe"></i></span>
          <input type="text" id="registersld" value="{$sld}" class="form-control" placeholder=" "
           autocapitalize="none" data-placement="top" data-trigger="manual"
           data-original-title="Lütfen domain(alan adı) bilginizi girin." />
          <label for="registersld">Domain (Alan Adı)</label>
         </div>
         <select id="registertld" class="form-control">
          {foreach from=$registertlds item=listtld}
           <option value="{$listtld}" {if $listtld eq $tld} selected="selected" {/if}>{$listtld}</option>
          {/foreach}
         </select>
         <button type="submit" class="btn btn-primary"><i class="fas fa-search" aria-hidden="true"></i> {$LANG.orderForm.check}</button>
        </div>
       </div>
      </div>
     {/if}
     {if $transferdomainenabled}
      <div class="option">
       <label class="ixir-dom-tab">
        <input type="radio" name="domainoption" value="transfer" id="seltransfer" class="no-icheck" {if $domainoption eq "transfer"}
         checked{/if} />
        <i class="fas fa-exchange-alt" aria-hidden="true"></i>
        <span>Domain Transfer</span>
       </label>
       <div class="domain-input-group clearfix" id="domaintransfer">
        <p class="ixir-dom-hint">Başka bir firmada kayıtlı olan domain'imi size transfer etmek istiyorum.</p>
        <div class="ixir-dom-alert" hidden role="alert">
         <i class="fas fa-exclamation-circle" aria-hidden="true"></i>
         <span>Lütfen domain(alan adı) bilginizi girin.</span>
        </div>
        <div class="ixir-dom-row">
         <div class="ixir-dom-field">
          <span class="ixir-dom-field-icon" aria-hidden="true"><i class="fas fa-globe"></i></span>
          <input type="text" id="transfersld" value="{$sld}" class="form-control" placeholder=" "
           autocapitalize="none" data-placement="top" data-trigger="manual"
           data-original-title="Lütfen domain(alan adı) bilginizi girin." />
          <label for="transfersld">Domain (Alan Adı)</label>
         </div>
         <select id="transfertld" class="form-control">
          {foreach from=$transfertlds item=listtld}
           <option value="{$listtld}" {if $listtld eq $tld} selected="selected" {/if}>{$listtld}</option>
          {/foreach}
         </select>
         <button type="submit" class="btn btn-primary"><i class="fas fa-exchange-alt" aria-hidden="true"></i> {$LANG.orderForm.transfer}</button>
        </div>
       </div>
      </div>
     {/if}
     {if $owndomainenabled}
      <div class="option">
       <label class="ixir-dom-tab">
        <input type="radio" name="domainoption" value="owndomain" id="selowndomain" class="no-icheck" {if $domainoption eq "owndomain"}
         checked{/if} />
        <i class="fas fa-globe" aria-hidden="true"></i>
        <span>Mevcut Domain</span>
       </label>
       <div class="domain-input-group clearfix" id="domainowndomain">
        <p class="ixir-dom-hint">Mevcut bir domain'im var, sadece isim sunucularını(nameserver) güncellemek istiyorum.</p>
        <div class="ixir-dom-alert" hidden role="alert">
         <i class="fas fa-exclamation-circle" aria-hidden="true"></i>
         <span>Lütfen domain(alan adı) bilginizi girin.</span>
        </div>
        <div class="ixir-dom-row">
         <div class="ixir-dom-field">
          <span class="ixir-dom-field-icon" aria-hidden="true"><i class="fas fa-globe"></i></span>
          <input type="text" id="owndomainsld" value="{$sld}" placeholder=" " class="form-control"
           autocapitalize="none" data-placement="top" data-trigger="manual"
           data-original-title="Lütfen domain(alan adı) bilginizi girin." />
          <label for="owndomainsld">Domain (Alan Adı)</label>
         </div>
         <select id="owndomaintld" class="form-control">
          {foreach from=$registertlds item=listtld}
           <option value="{$listtld}" {if $listtld eq $tld} selected="selected" {/if}>{$listtld}</option>
          {/foreach}
         </select>
         <button type="submit" class="btn btn-primary" id="useOwnDomain"><i class="fas fa-check" aria-hidden="true"></i> {$LANG.orderForm.use}</button>
        </div>
       </div>
      </div>
     {/if}
     {if $subdomains}
      <div class="option">
       <label>
        <input type="radio" name="domainoption" value="subdomain" id="selsubdomain" class="no-icheck" {if $domainoption eq "subdomain"}
         checked{/if} />{$LANG.cartsubdomainchoice|sprintf2:$companyname}
       </label>
       <div class="domain-input-group clearfix" id="domainsubdomain">
        <div class="ixir-dom-alert" hidden role="alert">
         <i class="fas fa-exclamation-circle" aria-hidden="true"></i>
         <span>Lütfen domain(alan adı) bilginizi girin.</span>
        </div>
        <div class="row">
         <div class="col-sm-9">
          <div class="row domains-row">
           <div class="col-xs-2 col-2 text-right">
            <p class="form-control-static">http://</p>
           </div>
           <div class="col-xs-5 col-5">
            <input type="text" id="subdomainsld" value="{$sld}" placeholder="yourname" class="form-control"
             autocapitalize="none" data-placement="top" data-trigger="manual"
             data-original-title="Lütfen domain(alan adı) bilginizi girin." />
           </div>
           <div class="col-xs-5 col-5">
            <select id="subdomaintld" class="form-control">
             {foreach $subdomains as $subid => $subdomain}
              <option value="{$subid}">{$subdomain}</option>
             {/foreach}
            </select>
           </div>
          </div>
         </div>
         <div class="col-sm-2">
          <button type="submit" class="btn btn-primary btn-block">
           {$LANG.orderForm.check}
          </button>
         </div>
        </div>
       </div>
      </div>
     {/if}
    </div>

    {if $freedomaintlds}
     <p>* <em>{$LANG.orderfreedomainregistration} {$LANG.orderfreedomainappliesto}: {$freedomaintlds}</em></p>
    {/if}

   </form>

   <div class="clearfix"></div>
   <form method="post" action="{$WEB_ROOT}/cart.php?a=add&pid={$pid}&domainselect=1" id="frmProductDomainSelections">

    <div id="DomainSearchResults" class="ixir-domain-results w-hidden">

     <div id="searchDomainInfo" class="ixir-domain-headline">
      <p id="primaryLookupSearching"
       class="domain-lookup-loader domain-lookup-primary-loader domain-searching ixir-domain-status is-searching">
       <span class="ixir-status-card">
        <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-spinner fa-spin"></i></span>
        <span class="ixir-status-text">
         <span class="domain-lookup-register-loader">{lang key='orderForm.checkingAvailability'}...</span>
         <span class="domain-lookup-transfer-loader">{lang key='orderForm.verifyingTransferEligibility'}...</span>
         <span class="domain-lookup-other-loader">{lang key='orderForm.verifyingDomain'}...</span>
        </span>
       </span>
      </p>
      <div id="primaryLookupResult" class="domain-lookup-result domain-lookup-primary-results w-hidden">
       <div class="domain-unavailable domain-checker-unavailable ixir-domain-status is-taken">
        <span class="ixir-status-card">
         <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-times"></i></span>
         <span class="ixir-status-line">
          <strong class="ixir-status-domain"></strong>
          <span class="ixir-status-note">satın almaya uygun değildir.</span>
         </span>
        </span>
       </div>
       <div class="domain-available domain-checker-available ixir-domain-status is-free">
        <span class="ixir-status-card">
         <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-check"></i></span>
         <span class="ixir-status-line">
          <strong class="ixir-status-domain"></strong>
          <span class="ixir-status-note">satın almaya uygundur.</span>
         </span>
         <span class="domain-price">
          <span class="register-price-label">{lang key='orderForm.domainPriceRegisterLabel'}</span>
          <span class="transfer-price-label w-hidden">{lang key='orderForm.domainPriceTransferLabel'}</span>
          <span class="price"></span>
          <button type="button" class="btn btn-add-to-cart product-domain" data-whois="0" data-domain="">
           <span class="to-add"><i class="fas fa-shopping-cart" aria-hidden="true"></i> Sepete Ekle</span>
           <span class="loading"><i class="fas fa-spinner fa-spin"></i> {lang key='loading'}</span>
           <span class="added"><i class="far fa-shopping-cart"></i> {lang key='domaincheckeradded'}</span>
           <span class="unavailable">{$LANG.domaincheckertaken}</span>
          </button>
         </span>
        </span>
       </div>
       <a class="btn btn-primary domain-contact-support">{$LANG.domainContactUs}</a>
       <div class="transfer-eligible ixir-domain-status is-free">
        <span class="ixir-status-card">
         <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-check"></i></span>
         <span class="ixir-status-copy">
          <strong>{lang key='orderForm.transferEligible'}</strong>
          <span>{lang key='orderForm.transferUnlockBeforeContinuing'}</span>
         </span>
        </span>
       </div>
       <div class="transfer-not-eligible ixir-domain-status is-taken">
        <span class="ixir-status-card">
         <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-times"></i></span>
         <span class="ixir-status-copy">
          <strong>{lang key='orderForm.transferNotEligible'}</strong>
          <span>{lang key='orderForm.transferNotRegistered'}</span>
          <span>{lang key='orderForm.trasnferRecentlyRegistered'}</span>
          <span>{lang key='orderForm.transferAlternativelyRegister'}</span>
         </span>
        </span>
       </div>
       <div class="domain-invalid domain-checker-invalid ixir-domain-status is-invalid"
        data-ixir-message="{lang key='orderForm.domainLetterOrNumber'|escape:'html'}">
        <span class="ixir-status-card">
         <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-exclamation"></i></span>
         <span class="ixir-status-text">{lang key='orderForm.domainLetterOrNumber'}</span>
        </span>
       </div>
       <div id="idnLanguageSelector" class="margin-10 idn-language-selector idn-language w-hidden">
        <div class="row">
         <div class="col-sm-10 col-sm-offset-1 col-lg-8 col-lg-offset-2 offset-sm-1 offset-lg-2">
          <div class="margin-10 text-center">
           {lang key='cart.idnLanguageDescription'}
          </div>
         </div>
        </div>
        <div class="row">
         <div class="col-sm-8 col-lg-6 col-sm-offset-2 col-lg-offset-3 offset-sm-2 offset-lg-3">
          <div class="form-group">
           <select name="idnlanguage" class="form-control">
            <option value="">{lang key='cart.idnLanguage'}</option>
            {foreach $idnLanguages as $idnLanguageKey => $idnLanguage}
             <option value="{$idnLanguageKey}">{lang key='idnLanguage.'|cat:$idnLanguageKey}</option>
            {/foreach}
           </select>
           <div class="field-error-msg">
            {lang key='cart.selectIdnLanguageForRegister'}
           </div>
          </div>
         </div>
        </div>
       </div>
       <p class="domain-error domain-checker-unavailable ixir-domain-status is-invalid"></p>
       <input type="hidden" id="resultDomainOption" name="domainoption" />
       <input type="hidden" id="resultDomain" name="domains[]" />
       <input type="hidden" id="resultDomainPricingTerm" />
      </div>
     </div>

     {if $registerdomainenabled}
      {assign var="ixirSpotList" value=$ixirSpotlightTlds|default:$spotlightTlds}
      {if $ixirSpotList}
       <div id="spotlightTlds" class="ixir-spotlights spotlight-tlds clearfix w-hidden">
        <div class="spotlight-tlds-container">
         {foreach $ixirSpotList as $key => $data}
          <div class="spotlight-tld-container spotlight-tld-container-{$ixirSpotList|count}">
           <div id="spotlight{$data.tldNoDots}" class="spotlight-tld">
            {if $data.group}
             <div class="spotlight-tld-{$data.group}">{$data.groupDisplayName}</div>
            {/if}
            <span class="ixir-spot-tld">{$data.tld}</span>
            <span class="domain-lookup-loader domain-lookup-spotlight-loader">
             <i class="fas fa-spinner fa-spin"></i>
            </span>
            <div class="domain-lookup-result">
             <span class="available price">{$data.register}</span>
             <div class="ixir-spot-action">
              <button type="button" class="btn unavailable w-hidden" disabled="disabled">
               <i class="fas fa-times" aria-hidden="true"></i> Uygun değil
              </button>
              <button type="button" class="btn invalid w-hidden" disabled="disabled">
               <i class="fas fa-times" aria-hidden="true"></i> Uygun değil
              </button>
              <button type="button" class="btn btn-add-to-cart product-domain w-hidden" data-whois="0" data-domain="">
               <span class="to-add"><i class="fas fa-shopping-cart" aria-hidden="true"></i> Sepete Ekle</span>
               <span class="loading"><i class="fas fa-spinner fa-spin"></i> {lang key='loading'}</span>
               <span class="added"><i class="far fa-shopping-cart"></i> {lang key='domaincheckeradded'}</span>
               <span class="unavailable">{$LANG.domaincheckertaken}</span>
              </button>
              <button type="button" class="btn btn-primary domain-contact-support w-hidden">
               {lang key='domainChecker.contactSupport'}
              </button>
             </div>
            </div>
           </div>
          </div>
         {/foreach}
        </div>
        <div class="ixir-spot-controls">
         <button type="button" class="ixir-spot-nav ixir-spot-prev" aria-label="Önceki uzantılar">
          <i class="fas fa-chevron-left" aria-hidden="true"></i>
         </button>
         <div class="ixir-spot-dots" role="tablist" aria-label="Uzantı sayfaları"></div>
         <button type="button" class="ixir-spot-nav ixir-spot-next" aria-label="Sonraki uzantılar">
          <i class="fas fa-chevron-right" aria-hidden="true"></i>
         </button>
        </div>
       </div>
      {/if}
     {/if}
    </div>

    <div class="text-center">
     <p id="ixirDomainContinueNote" class="ixir-continue-note" hidden>
      <i class="fas fa-info-circle" aria-hidden="true"></i>
      <span><strong class="ixir-continue-domain"></strong> sepete eklendi. Başka domain de ekleyebilirsiniz. Hazır olunca <strong>Devam Et</strong> ile siparişe geçin.</span>
     </p>
     <button id="btnDomainContinue" type="submit" class="btn btn-primary btn-lg w-hidden" disabled="disabled">
      {$LANG.continue}
      &nbsp;<i class="fas fa-arrow-circle-right"></i>
     </button>
    </div>
   </form>
  </div>
 </div>
</div>

{include file="orderforms/standard_cart/recommendations-modal.tpl"}
<script>
{literal}
 if (window.history && window.history.replaceState) {
  var clean = new URL(window.location.href);
  if (clean.searchParams.has('billingcycle')) {
   clean.searchParams.delete('billingcycle');
   var query = clean.searchParams.toString();
   window.history.replaceState(null, '', clean.pathname + (query ? '?' + query : '') + clean.hash);
  }
 }

 function ixirNormalizeTld(raw) {
  var value = String(raw || '').trim().toLowerCase().replace(/\s+/g, '');
  value = value.replace(/[^a-z0-9.-]/g, '').replace(/^\.+/, '').replace(/\.+$/, '');
  while (value.indexOf('..') !== -1) {
   value = value.replace('..', '.');
  }
  return value ? '.' + value : '';
 }

 function ixirTldPick(select) {
  if (!select || select.getAttribute('data-ixir-tld')) {
   return;
  }
  select.setAttribute('data-ixir-tld', '1');
  select.setAttribute('aria-hidden', 'true');
  select.tabIndex = -1;
  var wrap = document.createElement('div');
  wrap.className = 'ixir-tld-pick';
  select.parentNode.insertBefore(wrap, select);
  wrap.appendChild(select);

  var field = document.createElement('div');
  field.className = 'ixir-tld-btn';
  var input = document.createElement('input');
  input.type = 'text';
  input.className = 'ixir-tld-input';
  input.setAttribute('autocomplete', 'off');
  input.setAttribute('autocapitalize', 'none');
  input.setAttribute('autocorrect', 'off');
  input.setAttribute('spellcheck', 'false');
  input.setAttribute('aria-label', 'Uzantı');
  input.setAttribute('aria-autocomplete', 'list');
  input.setAttribute('aria-expanded', 'false');
  input.setAttribute('role', 'combobox');
  var toggle = document.createElement('button');
  toggle.type = 'button';
  toggle.className = 'ixir-tld-caret';
  toggle.setAttribute('tabindex', '-1');
  toggle.setAttribute('aria-label', 'Uzantı listesi');
  var caret = document.createElement('i');
  caret.className = 'fas fa-chevron-down';
  caret.setAttribute('aria-hidden', 'true');
  toggle.appendChild(caret);
  field.appendChild(input);
  field.appendChild(toggle);

  var menu = document.createElement('div');
  menu.className = 'ixir-tld-menu';
  menu.id = select.id + '-list';
  menu.setAttribute('role', 'listbox');
  input.setAttribute('aria-controls', menu.id);

  var lastValue = select.value;
  var suppressFocusOpen = false;
  var closeTimer = null;

  function paint() {
   var current = select.value;
   var items = menu.children;
   for (var i = 0; i < items.length; i++) {
    items[i].classList.toggle('is-on', items[i].getAttribute('data-value') === current);
    items[i].setAttribute('aria-selected', items[i].classList.contains('is-on') ? 'true' : 'false');
   }
  }

  function clearActive() {
   var active = menu.querySelectorAll('.is-active');
   for (var i = 0; i < active.length; i++) {
    active[i].classList.remove('is-active');
   }
  }

  function showAll() {
   var items = menu.children;
   for (var i = 0; i < items.length; i++) {
    items[i].hidden = false;
   }
  }

  function visibleItems() {
   var items = [];
   for (var i = 0; i < menu.children.length; i++) {
    if (!menu.children[i].hidden) items.push(menu.children[i]);
   }
   return items;
  }

  function closeOthers() {
   var list = window.ixirTldPickers || [];
   for (var i = 0; i < list.length; i++) {
    if (list[i].wrap !== wrap) list[i].close();
   }
  }

  function cancelClose() {
   if (!closeTimer) return;
   clearTimeout(closeTimer);
   closeTimer = null;
  }

  function setOpen(open) {
   var wasOpen = wrap.classList.contains('is-open');
   wrap.classList.toggle('is-open', !!open);
   input.setAttribute('aria-expanded', open ? 'true' : 'false');
   if (open && !wasOpen) {
    var current = menu.querySelector('.is-on:not([hidden])');
    if (current) menu.scrollTop = Math.max(0, current.offsetTop - 8);
   } else if (!open) {
    clearActive();
   }
  }

  function syncSelect(raw) {
   var value = ixirNormalizeTld(raw);
   if (!value) return false;
   var matched = null;
   for (var i = 0; i < select.options.length; i++) {
    var option = select.options[i];
    if (option.getAttribute('data-ixir-custom')) continue;
    if (ixirNormalizeTld(option.value) === value) {
     matched = option;
     break;
    }
   }
   var custom = select.querySelector('option[data-ixir-custom]');
   if (matched) {
    if (custom) custom.remove();
    select.value = matched.value;
   } else {
    if (!custom) {
     custom = document.createElement('option');
     custom.setAttribute('data-ixir-custom', '1');
     select.appendChild(custom);
    }
    custom.value = value;
    custom.textContent = value;
    select.value = value;
   }
   lastValue = select.value;
   paint();
   return true;
  }

  function selectedText() {
   var option = select.selectedIndex >= 0 ? select.options[select.selectedIndex] : null;
   return option ? option.text : '';
  }

  function commitInput() {
   if (!syncSelect(input.value) && lastValue) {
    select.value = lastValue;
    paint();
   }
   input.value = selectedText();
  }

  function chooseListed(value, text) {
   cancelClose();
   var custom = select.querySelector('option[data-ixir-custom]');
   if (custom) custom.remove();
   select.value = value;
   lastValue = select.value;
   input.value = text || value;
   paint();
   showAll();
   setOpen(false);
   if (window.jQuery) window.jQuery(select).trigger('change');
  }

  function filterMenu(raw) {
   var query = String(raw || '').trim().toLowerCase().replace(/^\.+/, '');
   var any = false;
   clearActive();
   for (var i = 0; i < menu.children.length; i++) {
    var text = menu.children[i].textContent.toLowerCase().replace(/^\.+/, '');
    var match = !query || text.indexOf(query) !== -1;
    menu.children[i].hidden = !match;
    if (match) any = true;
   }
   setOpen(any);
   if (!any) return;
   var first = menu.querySelector('.ixir-tld-item:not([hidden])');
   if (first) menu.scrollTop = Math.max(0, first.offsetTop - 8);
  }

  function moveActive(step) {
   if (!wrap.classList.contains('is-open')) {
    closeOthers();
    showAll();
    setOpen(true);
   }
   var items = visibleItems();
   if (!items.length) return;
   var current = menu.querySelector('.ixir-tld-item.is-active');
   var index = items.indexOf(current);
   if (index === -1) {
    index = items.indexOf(menu.querySelector('.ixir-tld-item.is-on:not([hidden])'));
   }
   if (index === -1) index = step > 0 ? -1 : 0;
   index += step;
   if (index < 0) index = items.length - 1;
   if (index >= items.length) index = 0;
   clearActive();
   items[index].classList.add('is-active');
   var top = items[index].offsetTop;
   var bottom = top + items[index].offsetHeight;
   if (top < menu.scrollTop) menu.scrollTop = Math.max(0, top - 8);
   else if (bottom > menu.scrollTop + menu.clientHeight) menu.scrollTop = bottom - menu.clientHeight + 8;
  }

  for (var n = 0; n < select.options.length; n++) {
   (function (option) {
    var item = document.createElement('button');
    item.type = 'button';
    item.className = 'ixir-tld-item';
    item.setAttribute('role', 'option');
    item.setAttribute('data-value', option.value);
    item.textContent = option.text;
    item.addEventListener('mousedown', function (event) {
     event.preventDefault();
     cancelClose();
    });
    item.addEventListener('click', function (event) {
     event.preventDefault();
     cancelClose();
     chooseListed(item.getAttribute('data-value'), item.textContent);
    });
    menu.appendChild(item);
   })(select.options[n]);
  }

  input.value = selectedText();
  paint();

  field.addEventListener('mousedown', function (event) {
   if (event.target === input || toggle.contains(event.target)) return;
   event.preventDefault();
   input.focus();
  });

  toggle.addEventListener('mousedown', function (event) {
   event.preventDefault();
   event.stopPropagation();
  });

  toggle.addEventListener('click', function (event) {
   event.preventDefault();
   event.stopPropagation();
   var willOpen = !wrap.classList.contains('is-open');
   if (!willOpen) {
    setOpen(false);
    return;
   }
   closeOthers();
   showAll();
   setOpen(true);
   suppressFocusOpen = true;
   input.focus();
   suppressFocusOpen = false;
  });

  input.addEventListener('focus', function () {
   cancelClose();
   if (suppressFocusOpen) return;
   closeOthers();
   showAll();
   setOpen(true);
   setTimeout(function () {
    if (document.activeElement === input) input.select();
   }, 0);
  });

  input.addEventListener('input', function () {
   if (!String(input.value || '').trim()) {
    showAll();
    clearActive();
    setOpen(true);
    return;
   }
   syncSelect(input.value);
   filterMenu(input.value);
  });

  input.addEventListener('blur', function () {
   cancelClose();
   closeTimer = setTimeout(function () {
    closeTimer = null;
    commitInput();
    setOpen(false);
   }, 180);
  });

  input.addEventListener('keydown', function (event) {
   if (event.key === 'ArrowDown') {
    event.preventDefault();
    moveActive(1);
   } else if (event.key === 'ArrowUp') {
    event.preventDefault();
    moveActive(-1);
   } else if (event.key === 'Escape') {
    event.preventDefault();
    setOpen(false);
   } else if (event.key === 'Enter') {
    var active = menu.querySelector('.ixir-tld-item.is-active');
    if (wrap.classList.contains('is-open') && active) {
     chooseListed(active.getAttribute('data-value'), active.textContent);
    } else {
     commitInput();
    }
   }
  });

  document.addEventListener('click', function (event) {
   if (!wrap.contains(event.target)) setOpen(false);
  });

  var form = select.closest('form');
  if (form) {
   form.addEventListener('submit', function () {
    commitInput();
   }, true);
  }

  if (!window.ixirTldPickers) window.ixirTldPickers = [];
  window.ixirTldPickers.push({
   wrap: wrap,
   close: function () { setOpen(false); }
  });

  wrap.appendChild(field);
  wrap.appendChild(menu);
 }

 ixirTldPick(document.getElementById('registertld'));
 ixirTldPick(document.getElementById('transfertld'));
 ixirTldPick(document.getElementById('owndomaintld'));

 function ixirCartDomainPick(select) {
  if (!select || select.getAttribute('data-ixir-cart')) return;
  var field = select.closest('.ixir-dom-field');
  if (!field) return;
  select.setAttribute('data-ixir-cart', '1');
  select.setAttribute('aria-hidden', 'true');
  select.tabIndex = -1;

  var value = document.createElement('span');
  value.className = 'ixir-cart-value';
  select.insertAdjacentElement('afterend', value);

  var caret = field.querySelector('.ixir-dom-select-caret');
  var menu = document.createElement('div');
  menu.className = 'ixir-cart-menu';
  menu.id = select.id + '-menu';
  menu.setAttribute('role', 'listbox');

  function paint() {
   var option = select.selectedIndex >= 0 ? select.options[select.selectedIndex] : null;
   value.textContent = option ? option.text : '';
   for (var i = 0; i < menu.children.length; i++) {
    var on = menu.children[i].getAttribute('data-value') === select.value;
    menu.children[i].classList.toggle('is-on', on);
    menu.children[i].setAttribute('aria-selected', on ? 'true' : 'false');
   }
  }

  function setOpen(open) {
   field.classList.toggle('is-open', !!open);
   field.setAttribute('aria-expanded', open ? 'true' : 'false');
   if (!open) {
    var active = menu.querySelectorAll('.is-active');
    for (var i = 0; i < active.length; i++) active[i].classList.remove('is-active');
   }
  }

  function choose(optionValue) {
   select.value = optionValue;
   paint();
   setOpen(false);
   if (window.jQuery) window.jQuery(select).trigger('change');
  }

  for (var n = 0; n < select.options.length; n++) {
   (function (option) {
    var item = document.createElement('button');
    item.type = 'button';
    item.className = 'ixir-cart-item';
    item.setAttribute('role', 'option');
    item.setAttribute('data-value', option.value);
    item.innerHTML = '<span class="ixir-cart-item-icon" aria-hidden="true"><i class="fas fa-globe"></i></span><span class="ixir-cart-item-name"></span><i class="fas fa-check ixir-cart-item-check" aria-hidden="true"></i>';
    item.querySelector('.ixir-cart-item-name').textContent = option.text;
    item.addEventListener('click', function (event) {
     event.preventDefault();
     event.stopPropagation();
     choose(option.value);
    });
    menu.appendChild(item);
   })(select.options[n]);
  }

  paint();
  field.classList.add('is-ready');
  field.setAttribute('role', 'combobox');
  field.setAttribute('aria-haspopup', 'listbox');
  field.setAttribute('aria-expanded', 'false');
  field.setAttribute('aria-controls', menu.id);
  field.tabIndex = 0;
  field.appendChild(menu);

  if (select.options.length < 2) {
   if (caret) caret.hidden = true;
   return;
  }

  field.addEventListener('click', function (event) {
   if (menu.contains(event.target)) return;
   setOpen(!field.classList.contains('is-open'));
  });

  field.addEventListener('keydown', function (event) {
   var items = [];
   for (var i = 0; i < menu.children.length; i++) items.push(menu.children[i]);
   var current = menu.querySelector('.is-active') || menu.querySelector('.is-on');
   var index = items.indexOf(current);
   if (event.key === 'ArrowDown' || event.key === 'ArrowUp') {
    event.preventDefault();
    if (!field.classList.contains('is-open')) {
     setOpen(true);
     if (current) current.classList.add('is-active');
     return;
    }
    if (!items.length) return;
    for (var c = 0; c < items.length; c++) items[c].classList.remove('is-active');
    index += event.key === 'ArrowDown' ? 1 : -1;
    if (index < 0) index = items.length - 1;
    if (index >= items.length) index = 0;
    items[index].classList.add('is-active');
    if (items[index].scrollIntoView) items[index].scrollIntoView({ block: 'nearest' });
   } else if (event.key === 'Escape') {
    setOpen(false);
   } else if (event.key === 'Enter' || event.key === ' ') {
    var picked = menu.querySelector('.is-active');
    if (field.classList.contains('is-open') && picked) {
     event.preventDefault();
     choose(picked.getAttribute('data-value'));
    } else if (event.key === ' ') {
     event.preventDefault();
     setOpen(!field.classList.contains('is-open'));
    }
   }
  });

  document.addEventListener('click', function (event) {
   if (!field.contains(event.target)) setOpen(false);
  });
 }

 ixirCartDomainPick(document.getElementById('incartsld'));

 (function () {
  var incart = document.getElementById('selincart');
  var list = document.getElementById('incartsld');
  if (!incart || !incart.checked || (list && list.options.length)) return;
  incart.checked = false;
  var next = document.getElementById('selregister') || document.querySelector('#frmProductDomain input[name="domainoption"]:not(#selincart)');
  if (next) next.checked = true;
 })();

 if (window.jQuery) {
  var ixirShow = window.jQuery.fn.show;
  window.jQuery.fn.show = function () {
   this.removeClass('w-hidden');
   return ixirShow.apply(this, arguments);
  };

  var ixirDomainFields = '#registersld, #transfersld, #owndomainsld, #subdomainsld';

  function ixirDomainAlert(field, show) {
   var group = field.closest('.domain-input-group');
   var alert = group ? group.querySelector('.ixir-dom-alert') : null;
   if (alert) {
    alert.hidden = true;
   }
   if (!field.dataset.ixirPlaceholder) {
    field.dataset.ixirPlaceholder = field.getAttribute('placeholder') || ' ';
   }
   field.classList.toggle('is-invalid', !!show);
   if (show) {
    var message = alert ? alert.querySelector('span') : null;
    field.setAttribute('placeholder', message ? message.textContent.trim() : 'Lütfen domain(alan adı) bilginizi girin.');
    return;
   }
   field.setAttribute('placeholder', field.dataset.ixirPlaceholder);
  }

  document.querySelectorAll('.ixir-dom-alert').forEach(function (alert) {
   alert.hidden = true;
  });

  window.jQuery(document).on('show.bs.tooltip', ixirDomainFields, function (event) {
   event.preventDefault();
   ixirDomainAlert(this, true);
  });

  var ixirSuggestToken = 0;
  var ixirSuggestList = null;
  var ixirCheckUrl = '{/literal}{$WEB_ROOT|escape:'javascript'}{literal}/ixir-domain-check.php';

  function ixirSuggestionPrice(pricing) {
   if (!pricing || typeof pricing !== 'object') {
    return '';
   }
   var keys = Object.keys(pricing);
   var raw = keys.length && pricing[keys[0]] ? pricing[keys[0]].register : '';
   var text = String(raw || '').trim();
   if (!text || text === '-') {
    return '';
   }
   var cleaned = text.replace(/\s/g, '').replace(/₺/g, '').replace(/TL/gi, '');
   if (cleaned.indexOf(',') !== -1) {
    cleaned = cleaned.split('.').join('').replace(',', '.');
   }
   var amount = parseFloat(cleaned);
   if (!isFinite(amount)) {
    return text;
   }
   var parts = amount.toFixed(2).split('.');
   return '₺' + parts[0] + ',' + parts[1];
  }

  function ixirLoadMoreSuggestions() {
   var list = window.jQuery('#domainSuggestions');
   var hidden = list.find('div.domain-suggestion.clone:hidden');
   hidden.slice(0, 10).removeClass('w-hidden hidden').css('display', 'flex');
   furtherSuggestions = list.find('div.domain-suggestion.clone:hidden').length;
   if (!furtherSuggestions) {
    window.jQuery('div.more-suggestions').addClass('w-hidden').hide();
   }
  }

  function ixirRevealSuggestions() {
   var box = window.jQuery('.ixir-product-domain .suggested-domains');
   box.removeClass('w-hidden').stop(true, true).css({ display: 'block', opacity: 1, height: '', overflow: '' });
   window.jQuery('#domainSuggestions').removeClass('w-hidden').css('display', 'grid');
   window.jQuery('.domain-lookup-suggestions-loader').hide();
  }

  function ixirRenderSuggestions(list) {
   var suggestions = window.jQuery('#domainSuggestions');
   suggestions.find('.clone').remove();
   var count = 0;
   window.jQuery.each(list || [], function (_, domain) {
    if (!domain) {
     return;
    }
    var available = domain.isAvailable;
    if (available === false || available === 0 || available === '0' || available === 'false') {
     return;
    }
    var tld = String(domain.tld || '').replace(/^\./, '');
    var sld = domain.sld || '';
    var price = ixirSuggestionPrice(domain.pricing);
    if (!tld || !sld || !price) {
     return;
    }
    if (count >= 14) {
     return;
    }
    var row = suggestions.find('div.domain-suggestion').first().clone(true, true).addClass('clone');
    row.find('span.domain').text(sld);
    row.find('span.extension').text('.' + tld);
    row.find('button.btn-add-to-cart').attr('data-domain', domain.domainName || (sld + '.' + tld));
    row.find('span.price').html(price);
    row.removeClass('w-hidden').css('display', 'flex');
    suggestions.append(row);
    count += 1;
   });
   var hidden = suggestions.find('div.domain-suggestion.clone').filter(function () {
    return window.jQuery(this).hasClass('w-hidden');
   }).length;
   furtherSuggestions = hidden;
   var more = window.jQuery('div.more-suggestions');
   if (hidden > 0) {
    more.removeClass('w-hidden').css('display', 'block').find('a').removeClass('hidden w-hidden').show();
   } else {
    more.addClass('w-hidden').hide();
   }
   if (count) {
    ixirRevealSuggestions();
   }
  }

  function ixirLoadSuggestions(sld, tld) {
   var token = ++ixirSuggestToken;
   ixirSuggestList = null;
   var extension = String(tld || '');
   if (extension && extension.charAt(0) !== '.') {
    extension = '.' + extension;
   }
   var box = window.jQuery('.ixir-product-domain .suggested-domains');
   box.removeClass('w-hidden').stop(true, true).css({ display: 'block', opacity: 1 });
   window.jQuery('#domainSuggestions').addClass('w-hidden');
   window.jQuery('#domainSuggestions .clone').remove();
   window.jQuery('div.more-suggestions').addClass('w-hidden').hide();
   window.jQuery('.domain-lookup-suggestions-loader').show();
   window.jQuery.post(ixirCheckUrl, {
    type: 'suggestions',
    domain: sld + extension,
    sld: sld,
    tld: extension
   }, null, 'json').done(function (data) {
    if (token !== ixirSuggestToken) {
     return;
    }
    var list = data && window.jQuery.isArray(data.result) ? data.result : [];
    ixirSuggestList = list;
    if (!list.length && window.jQuery('#domainSuggestions .clone').length) {
     ixirRevealSuggestions();
     return;
    }
    if (!list.length) {
     window.jQuery('.domain-lookup-suggestions-loader').hide();
     box.addClass('w-hidden').hide();
     return;
    }
    ixirRenderSuggestions(list);
   }).fail(function () {
    if (token !== ixirSuggestToken) {
     return;
    }
    window.jQuery('.domain-lookup-suggestions-loader').hide();
    if (!window.jQuery('#domainSuggestions .clone').length) {
     box.addClass('w-hidden').hide();
    }
   });
   function ixirAfterWhmcsSuggestions(_, __, settings) {
    var raw = typeof settings.data === 'string' ? settings.data : window.jQuery.param(settings.data || {});
    var url = String(settings.url || '');
    if (url.indexOf('ixir-domain-check') !== -1 || raw.indexOf('type=suggestions') === -1) {
     return;
    }
    window.jQuery(document).off('ajaxComplete', ixirAfterWhmcsSuggestions);
    if (token === ixirSuggestToken && ixirSuggestList && ixirSuggestList.length) {
     ixirRenderSuggestions(ixirSuggestList);
    }
   }
   window.jQuery(document).on('ajaxComplete', ixirAfterWhmcsSuggestions);
   var ticks = 0;
   var timer = window.setInterval(function () {
    ticks += 1;
    if (token === ixirSuggestToken && window.jQuery('#domainSuggestions .clone').length) {
     ixirRevealSuggestions();
    }
    if (ticks > 16 || token !== ixirSuggestToken) {
     window.clearInterval(timer);
    }
   }, 200);
  }

  var ixirSpotToken = 0;
  var ixirSpotList = null;
  var ixirPrimaryToken = 0;
  var ixirPrimaryDomain = null;

  function ixirSpotAvailable(domain) {
   var value = domain && domain.isAvailable;
   if (value === true || value === 1 || value === '1' || value === 'true') {
    return true;
   }
   if (value === false || value === 0 || value === '0' || value === 'false') {
    return false;
   }
   return null;
  }

  function ixirPaintSpotlight(domain) {
   if (!domain) {
    return;
   }
   var tldKey = String(domain.tldNoDots || String(domain.tld || '').replace(/\./g, ''));
   var box = window.jQuery('#spotlight' + tldKey);
   if (!box.length) {
    return;
   }
   var available = ixirSpotAvailable(domain);
   if (available === null) {
    return;
   }
   var result = box.find('.domain-lookup-result');
   var price = ixirSuggestionPrice(domain.pricing);
   box.find('.domain-lookup-spotlight-loader').hide();
   result.find('button').addClass('w-hidden').hide();
   if (price) {
    result.find('span.available').html(price).show();
   }
   if (available) {
    var btn = result.find('button.btn-add-to-cart');
    btn.attr('data-domain', String(domain.domainName || '').toLowerCase()).removeAttr('disabled');
    btn.removeClass('is-loading is-added is-unavailable checkout');
    btn.find('span').hide();
    btn.find('span.to-add').show();
    btn.removeClass('w-hidden').show();
   } else {
    result.find('button.unavailable').removeClass('w-hidden').show();
   }
   result.show();
  }

  function ixirSpotButtonShown(button) {
   if (!button || !button.length || button.hasClass('w-hidden')) {
    return false;
   }
   return button.css('display') !== 'none';
  }

  function ixirSpotRank(el) {
   var box = window.jQuery(el);
   var taken = box.find('button.unavailable, button.invalid').filter(function () {
    return ixirSpotButtonShown(window.jQuery(this));
   });
   if (taken.length) {
    return 2;
   }
   var add = box.find('button.btn-add-to-cart').filter(function () {
    return ixirSpotButtonShown(window.jQuery(this));
   });
   return add.length ? 0 : 1;
  }

  function ixirSortSpotlights() {
   var container = window.jQuery('.ixir-product-domain .spotlight-tlds-container');
   if (!container.length) {
    return;
   }
   container.children('.spotlight-tld-container').each(function (index) {
    if (this.getAttribute('data-ixir-order') === null) {
     this.setAttribute('data-ixir-order', String(index));
    }
   });
   var cards = container.children('.spotlight-tld-container').get();
   cards.sort(function (a, b) {
    var rank = ixirSpotRank(a) - ixirSpotRank(b);
    if (rank) {
     return rank;
    }
    return (parseInt(a.getAttribute('data-ixir-order'), 10) || 0) -
     (parseInt(b.getAttribute('data-ixir-order'), 10) || 0);
   });
   container.append(cards);
   ixirRenderSpotSlider();
  }

  var ixirSpotPageIndex = 0;
  var ixirSpotPerPage = 12;

  function ixirRenderSpotSlider(scope) {
   var root = scope ? window.jQuery(scope) : window.jQuery('#DomainSearchResults .ixir-spotlights');
   if (!root.length) {
    return;
   }
   if (!scope && ixirResultOwner && ixirResultOwner !== 'register') {
    root.addClass('w-hidden is-suppressed').hide();
    return;
   }
   var cards = root.find('.spotlight-tlds-container').children('.spotlight-tld-container');
   var pages = Math.max(1, Math.ceil(cards.length / ixirSpotPerPage));
   if (ixirSpotPageIndex >= pages) {
    ixirSpotPageIndex = pages - 1;
   }
   if (ixirSpotPageIndex < 0) {
    ixirSpotPageIndex = 0;
   }
   var start = ixirSpotPageIndex * ixirSpotPerPage;
   var end = start + ixirSpotPerPage;
   cards.each(function (index) {
    window.jQuery(this).toggleClass('is-spot-visible', index >= start && index < end);
   });
   root.toggleClass('is-spot-ready', cards.length > 0);
   if (cards.length) {
    root.removeClass('w-hidden');
   }
   root.find('.ixir-spot-prev').prop('disabled', ixirSpotPageIndex <= 0);
   root.find('.ixir-spot-next').prop('disabled', ixirSpotPageIndex >= pages - 1);
   root.toggleClass('has-spot-pages', pages > 1);
   var dots = root.find('.ixir-spot-dots');
   dots.empty();
   if (pages < 2) {
    return;
   }
   for (var i = 0; i < pages; i++) {
    var dot = window.jQuery('<span class="ixir-spot-dot"></span>');
    if (i === ixirSpotPageIndex) {
     dot.addClass('is-active');
    }
    dots.append(dot);
   }
  }

  function ixirBindSpotSlider() {
   var root = window.jQuery('.ixir-product-domain .ixir-spotlights');
   if (!root.length || root.data('ixirSpotBound')) {
    return;
   }
   root.data('ixirSpotBound', 1);
   root.on('click', '.ixir-spot-prev', function () {
    ixirSpotPageIndex -= 1;
    ixirRenderSpotSlider(window.jQuery(this).closest('.ixir-spotlights'));
   });
   root.on('click', '.ixir-spot-next', function () {
    ixirSpotPageIndex += 1;
    ixirRenderSpotSlider(window.jQuery(this).closest('.ixir-spotlights'));
   });
  }

  ixirBindSpotSlider();

  function ixirApplySpotlights() {
   window.jQuery.each(ixirSpotList || [], function (_, domain) {
    ixirPaintSpotlight(domain);
   });
   ixirSortSpotlights();
  }

  var ixirRejectLookup = false;
  var ixirRegisterAdded = false;
  var ixirRegisterSearch = 0;

  function ixirSelectedDomainOption() {
   var optionEl = document.querySelector('.domain-selection-options input:checked');
   return optionEl ? optionEl.value : '';
  }

  var ixirResultOwner = '';
  var ixirResultSnapshots = {};

  function ixirStoreResultSnapshot(option) {
   if (!option) {
    return;
   }
   var results = document.getElementById('DomainSearchResults');
   if (!results || results.getAttribute('data-ixir-used') !== '1') {
    return;
   }
   var copy = window.jQuery(results).clone(true, true);
   copy.removeClass('is-tab-hidden w-hidden').css('display', '');
   ixirResultSnapshots[option] = copy;
  }

  function ixirShowResultMirror(option) {
   var existing = document.getElementById('ixirResultMirror');
   if (existing && existing.getAttribute('data-ixir-option') === option) {
    return;
   }
   window.jQuery('#ixirResultMirror').remove();
   var snap = ixirResultSnapshots[option];
   if (!snap || !snap.length) {
    return;
   }
   var mirror = snap.clone(true, true);
   mirror.attr('id', 'ixirResultMirror');
   mirror.attr('data-ixir-option', option);
   mirror.removeClass('is-tab-hidden w-hidden').css('display', '');
   mirror.find('[id]').removeAttr('id');
   mirror.find('input, select, textarea').prop('disabled', true).removeAttr('name');
   if (option !== 'register') {
    mirror.find('.ixir-spotlights').addClass('w-hidden is-suppressed').hide();
   }
   window.jQuery('#DomainSearchResults').after(mirror);
  }

  function ixirClaimResults(option) {
   if (!option) {
    return;
   }
   if (ixirResultOwner && ixirResultOwner !== option) {
    ixirStoreResultSnapshot(ixirResultOwner);
   }
   ixirResultOwner = option;
   if (option !== 'register') {
    ixirPrimaryToken += 1;
    ixirSpotToken += 1;
    ixirSuggestToken += 1;
    ixirPrimaryDomain = null;
    ixirSpotList = null;
   }
   var results = document.getElementById('DomainSearchResults');
   if (results) {
    results.setAttribute('data-ixir-used', '1');
   }
   delete ixirResultSnapshots[option];
   window.jQuery('#ixirResultMirror').remove();
   window.jQuery('#DomainSearchResults').removeClass('is-tab-hidden');
  }

  function ixirGuardDomainResults(refreshMirror) {
   var results = window.jQuery('#DomainSearchResults');
   if (!results.length || !ixirResultOwner) {
    return;
   }
   var current = ixirSelectedDomainOption();
   if (current === ixirResultOwner) {
    window.jQuery('#ixirResultMirror').remove();
    results.removeClass('is-tab-hidden w-hidden').show();
    if (ixirResultOwner !== 'register') {
     results.find('#spotlightTlds').addClass('w-hidden is-suppressed').hide();
    }
    return;
   }
   results.addClass('is-tab-hidden').hide();
   if (refreshMirror) {
    window.jQuery('#ixirResultMirror').remove();
   }
   ixirShowResultMirror(current);
  }

  window.jQuery(document).on('change', '#frmProductDomain input[name="domainoption"]', function () {
   if (ixirResultOwner) {
    ixirStoreResultSnapshot(ixirResultOwner);
   }
   ixirGuardDomainResults(true);
  });

  function ixirLockRegisterContinue() {
   if (ixirSelectedDomainOption() !== 'register' || ixirRegisterAdded) {
    return;
   }
   var button = document.getElementById('btnDomainContinue');
   if (!button) {
    return;
   }
   button.disabled = true;
   button.setAttribute('disabled', 'disabled');
   button.setAttribute('aria-disabled', 'true');
  }

  function ixirSldInvalid(sld) {
   sld = String(sld || '').toLowerCase().trim();
   if (!sld || sld.length > 63) {
    return true;
   }
   if (!/^[a-z0-9]/.test(sld) || !/[a-z0-9]$/.test(sld)) {
    return true;
   }
   return /[^a-z0-9-]/.test(sld);
  }

  function ixirShowInvalid() {
   var result = window.jQuery('#primaryLookupResult');
   var box = result.find('.domain-invalid');
   var message = box.attr('data-ixir-message') || '';
   if (!box.find('.ixir-status-text').length) {
    box.html('<span class="ixir-status-card"><span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-exclamation"></i></span><span class="ixir-status-text"></span></span>');
   }
   if (message) {
    box.find('.ixir-status-text').text(message);
   }
   window.jQuery('.domain-lookup-primary-loader').hide();
   result.removeClass('w-hidden').show().children().hide();
   box.css('display', 'block');
   window.jQuery('#resultDomain').val('');
   window.jQuery('#btnDomainContinue').attr('disabled', 'disabled').addClass('w-hidden').hide();
   var continueNote = document.getElementById('ixirDomainContinueNote');
   if (continueNote) {
    continueNote.hidden = true;
   }
   window.jQuery('#spotlightTlds, .ixir-product-domain .suggested-domains').addClass('is-suppressed w-hidden').hide();
   window.jQuery('#DomainSearchResults').removeClass('w-hidden').show();
   ixirGuardDomainResults(false);
  }

  function ixirPaintPrimary(domain) {
   if (!domain || ixirRejectLookup) {
    return;
   }
   if (domain.isValidDomain === false || (domain.sld && ixirSldInvalid(domain.sld))) {
    ixirRejectLookup = true;
    ixirShowInvalid();
    return;
   }
   var available = ixirSpotAvailable(domain);
   if (available === null || !domain.domainName) {
    return;
   }
   var result = window.jQuery('#primaryLookupResult');
   var name = String(domain.domainName);
   var price = ixirSuggestionPrice(domain.pricing);
   window.jQuery('.domain-lookup-primary-loader').hide();
   result.removeClass('w-hidden').show().children().hide();
   result.find('.domain-contact-support').hide();
   if (available) {
    var box = result.find('.domain-available');
    box.show().find('strong').text(name);
    if (price) {
     box.find('span.price').html(price);
    }
    var btn = box.find('button.btn-add-to-cart');
    btn.attr('data-domain', name.toLowerCase()).removeAttr('disabled');
    btn.removeClass('is-loading is-added is-unavailable checkout');
    btn.find('span').hide();
    btn.find('span.to-add').show();
    window.jQuery('#resultDomain').val(name);
    var period = '1';
    if (domain.pricing && typeof domain.pricing === 'object') {
     var keys = Object.keys(domain.pricing);
     if (keys.length) {
      period = keys[0];
     }
    }
    window.jQuery('#resultDomainPricingTerm').val(period).attr('name', 'domainsregperiod[' + name + ']');
    window.jQuery('#btnDomainContinue').show();
    ixirLockRegisterContinue();
   } else {
    result.find('.domain-unavailable').show().find('strong').text(name);
    window.jQuery('#resultDomain').val('');
    window.jQuery('#btnDomainContinue').attr('disabled', 'disabled');
    ixirPaintSpotlight(domain);
   }
   ixirGuardDomainResults(false);
  }

  function ixirLoadPrimary(sld, tld) {
   var token = ++ixirPrimaryToken;
   ixirPrimaryDomain = null;
   var extension = String(tld || '');
   if (extension && extension.charAt(0) !== '.') {
    extension = '.' + extension;
   }
   window.jQuery.post(ixirCheckUrl, {
    type: 'domain',
    domain: sld + extension,
    sld: sld,
    tld: extension
   }, null, 'json').done(function (data) {
    if (token !== ixirPrimaryToken) {
     return;
    }
    var domain = data && window.jQuery.isArray(data.result) ? data.result[0] : null;
    if (!domain || domain.error) {
     return;
    }
    ixirPrimaryDomain = domain;
    ixirPaintPrimary(domain);
   });
  }

  function ixirLoadSpotlights(sld, tld) {
   var token = ++ixirSpotToken;
   ixirSpotList = null;
   var extension = String(tld || '');
   if (extension && extension.charAt(0) !== '.') {
    extension = '.' + extension;
   }
   window.jQuery.post(ixirCheckUrl, {
    type: 'spotlight',
    domain: sld + extension,
    sld: sld,
    tld: extension
   }, null, 'json').done(function (data) {
    if (token !== ixirSpotToken) {
     return;
    }
    ixirSpotList = data && window.jQuery.isArray(data.result) ? data.result : [];
    ixirApplySpotlights();
   });
  }

  function ixirFillOpenSpotlights() {
   if (ixirRejectLookup) {
    return;
   }
   window.jQuery('#DomainSearchResults .spotlight-tld').each(function () {
    var box = window.jQuery(this);
    var result = box.find('.domain-lookup-result');
    var resolved = result.find('button').filter(function () {
     return ixirSpotButtonShown(window.jQuery(this));
    });
    if (resolved.length) {
     return;
    }
    if (result.is(':visible') || !box.find('.domain-lookup-spotlight-loader').is(':visible')) {
     box.find('.domain-lookup-spotlight-loader').hide();
     result.find('button').addClass('w-hidden').hide();
     result.find('button.unavailable').removeClass('w-hidden').show();
     result.show();
    }
   });
   ixirSortSpotlights();
  }

  window.jQuery(document).ajaxComplete(function (_, __, settings) {
   var raw = typeof settings.data === 'string' ? settings.data : window.jQuery.param(settings.data || {});
   var url = String(settings.url || '');
   if (raw.indexOf('a=addToCart') === -1) {
    window.setTimeout(ixirLockRegisterContinue, 0);
   }
   if (ixirRejectLookup && (raw.indexOf('type=spotlight') !== -1 || raw.indexOf('type=domain') !== -1 || raw.indexOf('type=suggestions') !== -1)) {
    window.setTimeout(ixirShowInvalid, 0);
    return;
   }
   if (url.indexOf('ixir-domain-check') !== -1) {
    window.setTimeout(function () {
     ixirGuardDomainResults(false);
    }, 0);
    return;
   }
   if (raw.indexOf('type=spotlight') !== -1) {
    window.setTimeout(function () {
     ixirApplySpotlights();
     ixirFillOpenSpotlights();
     ixirGuardDomainResults(false);
    }, 0);
   }
   if (raw.indexOf('type=domain') !== -1 && ixirPrimaryDomain) {
    window.setTimeout(function () {
     ixirPaintPrimary(ixirPrimaryDomain);
     ixirGuardDomainResults(false);
    }, 0);
   }
   if (raw.indexOf('type=transfer') !== -1 || raw.indexOf('type=owndomain') !== -1 || raw.indexOf('type=subdomain') !== -1 || raw.indexOf('type=incart') !== -1) {
    window.setTimeout(function () {
     ixirGuardDomainResults(false);
    }, 0);
   }
  });

  var productDomainForm = document.getElementById('frmProductDomain');
  if (productDomainForm) {
   productDomainForm.addEventListener('submit', function (event) {
    var option = ixirSelectedDomainOption();
    var field = document.getElementById(option + 'sld');
    var sld = field ? String(field.value || '').trim() : '';
    if (option === 'register') {
     ixirRegisterSearch += 1;
     ixirRegisterAdded = false;
     ixirLockRegisterContinue();
    }
    var continueNote = document.getElementById('ixirDomainContinueNote');
    if (continueNote) {
     continueNote.hidden = true;
    }
    if (option === 'register' && sld && ixirSldInvalid(sld)) {
     event.preventDefault();
     event.stopImmediatePropagation();
     ixirClaimResults('register');
     ixirPrimaryToken += 1;
     ixirSpotToken += 1;
     ixirSuggestToken += 1;
     ixirPrimaryDomain = null;
     ixirSpotList = null;
     ixirRejectLookup = true;
     ixirShowInvalid();
     return;
    }
    ixirRejectLookup = false;
    ixirSpotPageIndex = 0;
    if (option === 'register') {
     window.jQuery('#spotlightTlds').removeClass('is-suppressed');
    }
   }, true);
  }

  window.jQuery('#frmProductDomain').on('submit', function () {
   var option = window.jQuery('.domain-selection-options input:checked').val();
   var field = document.getElementById(option + 'sld');
   if (option === 'incart' && (!field || !String(field.value || '').trim())) {
    return;
   }
   if (option === 'register' && field && ixirSldInvalid(field.value.trim())) {
    return;
   }
   if (!field || field.value.trim()) {
    if (field) {
     ixirDomainAlert(field, false);
    }
    var tldField = document.getElementById(option + 'tld');
    if (option !== 'incart' && tldField && !String(tldField.value || '').trim()) {
     return;
    }
    ixirClaimResults(option);
    if (option === 'register' && field && field.value.trim()) {
     var tldValue = tldField ? tldField.value : '.com';
     ixirSpotPageIndex = 0;
     ixirLoadSpotlights(field.value.trim(), tldValue);
     ixirLoadPrimary(field.value.trim(), tldValue);
    }
    return;
   }
   ixirDomainAlert(field, true);
  });

  function ixirShowContinueNote(domain) {
   ixirRegisterAdded = true;
   var optionField = document.getElementById('resultDomainOption');
   if (optionField) {
    optionField.value = 'register';
   }
   var button = document.getElementById('btnDomainContinue');
   if (button) {
    button.classList.remove('w-hidden');
    button.disabled = false;
    button.removeAttribute('disabled');
    button.setAttribute('aria-disabled', 'false');
   }
   var note = document.getElementById('ixirDomainContinueNote');
   if (!note) {
    return;
   }
   var name = note.querySelector('.ixir-continue-domain');
   if (name) {
    name.textContent = domain || 'Domain';
   }
   note.hidden = false;
  }

  function ixirContinueDomainValue() {
   var domainField = document.getElementById('resultDomain');
   var domain = domainField ? String(domainField.value || '').trim().toLowerCase() : '';
   if (domain) {
    return domain;
   }
   var form = document.getElementById('frmProductDomainSelections');
   if (form) {
    var fields = form.querySelectorAll('input[name="domains[]"]');
    for (var i = 0; i < fields.length; i++) {
     var value = String(fields[i].value || '').trim().toLowerCase();
     if (value) {
      return value;
     }
    }
   }
   var note = document.querySelector('#ixirDomainContinueNote .ixir-continue-domain');
   return note ? String(note.textContent || '').trim().toLowerCase() : '';
  }

  function ixirContinueBillingCycle() {
   try {
    var params = new URLSearchParams(window.location.search || '');
    var cycle = String(params.get('billingcycle') || '').toLowerCase();
    if (cycle) {
     return cycle;
    }
  } catch (error) {}
   var pidInput = document.getElementById('frmProductDomainPid');
   var fromData = pidInput ? String(pidInput.getAttribute('data-billingcycle') || '') : '';
   return fromData || 'triennially';
  }

  function ixirSubmitProductWithIncartDomain(domain) {
   var pidInput = document.getElementById('frmProductDomainPid');
   var pid = pidInput ? String(pidInput.value || '').trim() : '';
   if (!pid || !domain) {
    return false;
   }
   var base = (typeof whmcsBaseUrl === 'string' ? whmcsBaseUrl : '').replace(/\/$/, '');
   var cycle = ixirContinueBillingCycle();
   var parts = domain.split('.');
   if (parts.length < 2) {
    return false;
   }
   var sld = parts.shift();
   var tld = '.' + parts.join('.');
   var form = document.createElement('form');
   form.method = 'POST';
   form.action = base + '/cart.php?a=add&pid=' + encodeURIComponent(pid)
    + '&billingcycle=' + encodeURIComponent(cycle);
   function addField(name, value) {
    var input = document.createElement('input');
    input.type = 'hidden';
    input.name = name;
    input.value = value;
    form.appendChild(input);
   }
   addField('ixir_continue', '1');
   addField('domainoption', 'incart');
   addField('incartdomain', domain);
   addField('domain', domain);
   addField('sld', sld);
   addField('tld', tld);
   addField('token', typeof csrfToken !== 'undefined' ? csrfToken : '');
   document.body.appendChild(form);
   form.submit();
   return true;
  }

  var selectionForm = document.getElementById('frmProductDomainSelections');
  if (selectionForm) {
   selectionForm.addEventListener('submit', function (event) {
    var domain = ixirContinueDomainValue();
    if (ixirRegisterAdded || domain) {
     event.preventDefault();
     event.stopImmediatePropagation();
     if (!ixirSubmitProductWithIncartDomain(domain)) {
      ixirLockRegisterContinue();
     }
     return;
    }
    if (ixirSelectedDomainOption() !== 'register') {
     return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    ixirLockRegisterContinue();
   }, true);
  }

  window.jQuery(document).on('click', '.ixir-product-domain .btn-add-to-cart', function () {
   var domain = String(window.jQuery(this).attr('data-domain') || '').toLowerCase();
   if (!domain || window.jQuery(this).hasClass('checkout')) {
    return;
   }
   window.jQuery('.ixir-product-domain button.btn-add-to-cart[data-domain="' + domain + '"]')
    .removeClass('is-added is-unavailable')
    .addClass('is-loading');
  });

  window.jQuery(document).ajaxSend(function (_, xhr, settings) {
   var raw = typeof settings.data === 'string' ? settings.data : window.jQuery.param(settings.data || {});
   if (raw.indexOf('a=addToCart') !== -1) {
    xhr.ixirRegisterSearch = ixirRegisterSearch;
   }
  });

  window.jQuery(document).ajaxComplete(function (_, xhr, settings) {
   var raw = typeof settings.data === 'string' ? settings.data : window.jQuery.param(settings.data || {});
   if (raw.indexOf('a=addToCart') === -1) {
    return;
   }
   if (typeof xhr.ixirRegisterSearch === 'number' && xhr.ixirRegisterSearch !== ixirRegisterSearch) {
    return;
   }
   var data = xhr.responseJSON;
   if (!data && xhr.responseText) {
    try {
     data = JSON.parse(xhr.responseText);
    } catch (error) {
     data = null;
    }
   }
   var domain = String((data && data.domain) || '');
   if (!domain) {
    var match = raw.match(/(?:^|&)domain=([^&]*)/);
    if (match) {
     domain = decodeURIComponent(match[1].replace(/\+/g, ' '));
    }
   }
   var buttons = domain
    ? window.jQuery('.ixir-product-domain button.btn-add-to-cart[data-domain="' + String(domain).toLowerCase() + '"]')
    : window.jQuery();
   if (!data || data.result !== 'added') {
    buttons.removeClass('is-loading is-added').find('span').hide().end().find('span.to-add').show();
    return;
   }
   buttons.removeClass('is-loading is-unavailable').addClass('is-added');
   buttons.find('span').hide();
   buttons.find('span.added').show();
   if (window.ixirAbsorbCartAdd) {
    window.ixirAbsorbCartAdd(data, raw);
   }
   var form = document.getElementById('frmProductDomainSelections');
   if (form && domain) {
    function ixirFormHasDomain(value) {
     var key = String(value || '').toLowerCase();
     var fields = form.querySelectorAll('input[name="domains[]"]');
     for (var i = 0; i < fields.length; i++) {
      if (String(fields[i].value || '').toLowerCase() === key) return true;
     }
     return false;
    }
    function ixirRememberDomain(value) {
     if (!value || ixirFormHasDomain(value)) return;
     var domainInput = document.createElement('input');
     domainInput.type = 'hidden';
     domainInput.name = 'domains[]';
     domainInput.value = value;
     form.appendChild(domainInput);
     var periodInput = document.createElement('input');
     periodInput.type = 'hidden';
     periodInput.name = 'domainsregperiod[' + value + ']';
     periodInput.value = '1';
     form.appendChild(periodInput);
    }
    var primary = document.getElementById('resultDomain');
    var previous = primary ? String(primary.value || '').trim() : '';
    if (previous && previous.toLowerCase() !== domain.toLowerCase()) {
     ixirRememberDomain(previous);
    }
    if (primary) {
     primary.value = domain;
     var pricing = document.getElementById('resultDomainPricingTerm');
     if (pricing) {
      pricing.value = '1';
      pricing.setAttribute('name', 'domainsregperiod[' + domain + ']');
     }
    }
    ixirRememberDomain(domain);
   }
   ixirShowContinueNote(domain);
  });

  window.jQuery(document).on('input', ixirDomainFields, function () {
   if (this.value.trim()) {
    ixirDomainAlert(this, false);
   }
  });
 }
{/literal}
</script>