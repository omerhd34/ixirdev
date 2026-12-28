{include file="orderforms/standard_cart/common.tpl"}
<link href="{$WEB_ROOT}/templates/{$template}/css/configure-product.css?v=17" rel="stylesheet">

<script>
var _localLang = {
    'addToCart': '{$LANG.orderForm.addToCart|escape}',
    'addedToCartRemove': '{$LANG.orderForm.addedToCartRemove|escape}'
}
</script>

<div id="order-standard_cart" class="ixir-configure"{if !empty($ixirTaxInclusive)} data-ixir-tax-inclusive="1"{/if}>
 <div class="row">
  <div class="cart-sidebar">
   {include file="orderforms/standard_cart/sidebar-categories.tpl"}
  </div>
  <div class="cart-body">
   {include file="orderforms/standard_cart/sidebar-categories-collapsed.tpl"}

   {assign var="ixirHostDomain" value=""}
   {if $domain}{assign var="ixirHostDomain" value=$domain}{/if}
   {if !$ixirHostDomain && $productinfo.domain}{assign var="ixirHostDomain" value=$productinfo.domain}{/if}

   {assign var="ixirPlanLabel" value=$ixirPlanName|default:""}
   {assign var="ixirGroupLabel" value=$ixirPlanGroup|default:$productinfo.groupname}
   {assign var="ixirProductTitle" value=$productinfo.name}
   {if $ixirPlanLabel && $ixirGroupLabel}
    {assign var="ixirProductTitle" value="`$ixirGroupLabel` - `$ixirPlanLabel`"}
   {/if}

   <div class="header-lined">
    {if $productinfo.groupname && !$ixirPlanLabel}
     <div class="ixir-cfg-kicker">{$productinfo.groupname|escape}</div>
    {/if}
    <h1>{$ixirProductTitle|escape}</h1>
    <p class="ixir-cfg-lead">Hizmetinizin süresini ve eklentilerini seçin, ardından ödemeye geçin.</p>
   </div>

   <form id="frmConfigureProduct">
    <input type="hidden" name="configure" value="true" />
    <input type="hidden" name="i" value="{$i}" />

    <div class="row ixir-cfg-layout">
     <div class="secondary-cart-body">
      <div class="alert alert-danger w-hidden" role="alert" id="containerProductValidationErrors">
       <p>{$LANG.orderForm.correctErrors}:</p>
       <ul id="containerProductValidationErrorsList"></ul>
      </div>

      {if $pricing.type eq "recurring"}
       {assign var="ixirCycleOrder" value=["annually","biennially","triennially","semiannually","quarterly","monthly"]}
       {assign var="ixirCycleNames" value=[
         "monthly" => "Aylık",
         "quarterly" => "3 Aylık",
         "semiannually" => "6 Aylık",
         "annually" => "1 Yıllık",
         "biennially" => "2 Yıllık",
         "triennially" => "3 Yıllık"
       ]}
       {assign var="ixirCycleMonths" value=[
         "monthly" => "1 ay",
         "quarterly" => "3 ay",
         "semiannually" => "6 ay",
         "annually" => "12 ay",
         "biennially" => "24 ay",
         "triennially" => "36 ay"
       ]}
       {assign var="ixirSetupKeys" value=[
         "monthly" => "msetupfee",
         "quarterly" => "qsetupfee",
         "semiannually" => "ssetupfee",
         "annually" => "asetupfee",
         "biennially" => "bsetupfee",
         "triennially" => "tsetupfee"
       ]}
       {assign var="ixirHasSelected" value=false}
       {foreach $ixirCycleOrder as $cycle}
        {if $pricing.$cycle && $billingcycle eq $cycle}{assign var="ixirHasSelected" value=true}{/if}
       {/foreach}
       {assign var="ixirMarked" value=false}
       <section class="ixir-cfg-card">
        <h2><i class="fas fa-calendar-alt" aria-hidden="true"></i> Ödeme Dönemi</h2>
        <p>Lütfen hizmetinizle ilgili seçenekleri yapılandırın ve ödeme işlemine devam edin.</p>
        <div class="ixir-cfg-cycles" role="radiogroup" aria-label="Ödeme Dönemi">
         {foreach $ixirCycleOrder as $cycle}
          {if $pricing.$cycle}
           {assign var="ixirCheck" value=false}
           {if $ixirHasSelected && $billingcycle eq $cycle}
            {assign var="ixirCheck" value=true}
           {elseif !$ixirHasSelected && !$ixirMarked}
            {assign var="ixirCheck" value=true}
            {assign var="ixirMarked" value=true}
           {/if}
           {assign var="ixirOfferWas" value=""}
           {assign var="ixirOfferNow" value=""}
           {assign var="ixirOfferTotal" value=""}
           {assign var="ixirOfferSave" value=""}
           {if $ixirLinuxCycles && $ixirLinuxCycles.$cycle}
            {assign var="ixirOfferWas" value=$ixirLinuxCycles.$cycle.was}
            {assign var="ixirOfferNow" value=$ixirLinuxCycles.$cycle.now}
            {assign var="ixirOfferTotal" value=$ixirLinuxCycles.$cycle.total}
            {assign var="ixirOfferSave" value=$ixirLinuxCycles.$cycle.save}
           {/if}
           <label class="ixir-cfg-cycle{if $ixirLinuxCycles.$cycle.best|default:false} is-best{/if}">
            <input type="radio" class="no-icheck" name="billingcycle" value="{$cycle}" {if $ixirCheck}checked{/if}{if isset($pricing.rawpricing.$cycle)} data-ixir-amount="{$pricing.rawpricing.$cycle|escape}"{elseif $ixirOfferTotal} data-ixir-amount="{$ixirOfferTotal|escape}"{/if}{assign var="ixirSetupKey" value=$ixirSetupKeys.$cycle}{if isset($pricing.rawpricing.$ixirSetupKey)} data-ixir-setup="{$pricing.rawpricing.$ixirSetupKey|escape}"{/if}
             onchange="updateConfigurableOptions({$i}, this.value)" />
            <span class="ixir-cfg-radio" aria-hidden="true"></span>
            <span class="ixir-cfg-cycle-copy">
             <span class="ixir-cfg-cycle-name">{$ixirCycleNames.$cycle}</span>
             <span class="ixir-cfg-cycle-meta">
              {$ixirCycleMonths.$cycle}
              {if $ixirOfferSave}<span class="ixir-cfg-save">%{$ixirOfferSave} indirim</span>{/if}
             </span>
            </span>
            {if $ixirOfferNow}
             <span class="ixir-cfg-cycle-rate">
              {if $ixirOfferWas}<s>{$ixirOfferWas}</s>{/if}
              <strong>{$ixirOfferNow} <small>₺/ay</small></strong>
             </span>
            {else}
             <span class="ixir-cfg-cycle-due ixir-cfg-cycle-due-only">
              <strong>{$pricing.$cycle}</strong>
             </span>
            {/if}
           </label>
          {/if}
         {/foreach}
        </div>
       </section>
      {else}
       <input type="hidden" name="billingcycle" value="{if $billingcycle}{$billingcycle|escape}{else}{$pricing.type|escape}{/if}" />
      {/if}

      <div id="productAddonsContainer">
       {if $addons || $addonsPromoOutput}
        <section class="ixir-cfg-card ixir-cfg-addons-panel">
         <h2><i class="fas fa-puzzle-piece" aria-hidden="true"></i> Kullanabileceğiniz Eklentiler</h2>
         <p>İhtiyacınız olan eklentileri işaretleyin. Ücret sipariş özetine eklenir.</p>
         {if $addons}
          <div class="ixir-cfg-addons">
           {foreach $addons as $addon}
            <label class="ixir-cfg-addon{if $addon.status} is-on{/if}">
             <input type="checkbox" class="no-icheck addon-selector" name="addons[{$addon.id}]" value="1"{if $addon.status} checked{/if} data-name="{$addon.name|escape}"{if isset($addon.amount) && $addon.amount != ''} data-amount="{$addon.amount|escape}" data-ixir-period="{$addon.amount|escape}"{/if}{if isset($addon.unitAmount) && $addon.unitAmount != ''} data-ixir-unit="{$addon.unitAmount|escape}"{/if}{if isset($addon.unitMonths) && $addon.unitMonths} data-ixir-months="{$addon.unitMonths|escape}"{/if}{if !empty($addon.cycleLabel)} data-ixir-cycle-label="{$addon.cycleLabel|escape}"{/if}{if !empty($addon.noScale)} data-ixir-once="1"{/if} />
             <span class="ixir-cfg-check" aria-hidden="true"></span>
             <span class="ixir-cfg-addon-copy">
              <strong>{$addon.name|escape}</strong>
              {if $addon.description}<span>{$addon.description|strip_tags|escape}</span>{/if}
             </span>
             {if $addon.priceLabel || $addon.pricing}
              <span class="ixir-cfg-addon-price" data-ixir-locked="1">
               <strong>{if $addon.priceLabel}{$addon.priceLabel|escape}{else}{$addon.pricing|strip_tags|escape}{/if}</strong>
               {if $addon.cycleLabel}<span>{$addon.cycleLabel|escape}</span>{/if}
              </span>
             {/if}
            </label>
           {/foreach}
          </div>
         {/if}
         {if $addonsPromoOutput}
          {foreach $addonsPromoOutput as $output}
           {if $output}<div class="ixir-cfg-promo">{$output}</div>{/if}
          {/foreach}
         {/if}
        </section>
       {/if}
      </div>

      {if $productinfo.allowqty}
       <section class="ixir-cfg-card">
        <h2><i class="fas fa-layer-group" aria-hidden="true"></i> Adet</h2>
        <div class="ixir-cfg-field">
         <label for="inputQty">Adet</label>
         <input type="number" name="qty" id="inputQty" min="1" value="{$qty}" class="form-control"
          {if $quantitymaximum}max="{$quantitymaximum}"{/if} onchange="recalctotals()" />
        </div>
       </section>
      {/if}

      {if $productinfo.type eq "server"}
       <section class="ixir-cfg-card">
        <h2><i class="fas fa-server" aria-hidden="true"></i> Sunucu bilgileri</h2>
        <div class="ixir-cfg-fields">
         <div class="ixir-cfg-field">
          <label for="inputHostname">{$LANG.serverhostname}</label>
          <input type="text" name="hostname" class="form-control" id="inputHostname" value="{$server.hostname}" placeholder="servername.example.com">
         </div>
         <div class="ixir-cfg-fields ixir-cfg-fields-2">
          <div class="ixir-cfg-field">
           <label for="inputRootpw">{$LANG.serverrootpw}</label>
           <input type="password" name="rootpw" class="form-control" id="inputRootpw" value="{$server.rootpw}" autocomplete="new-password">
          </div>
          <div class="ixir-cfg-field">
           <label for="inputNs1prefix">{$LANG.serverns1prefix}</label>
           <input type="text" name="ns1prefix" class="form-control" id="inputNs1prefix" value="{$server.ns1prefix}" placeholder="ns1">
          </div>
         </div>
         <div class="ixir-cfg-field">
          <label for="inputNs2prefix">{$LANG.serverns2prefix}</label>
          <input type="text" name="ns2prefix" class="form-control" id="inputNs2prefix" value="{$server.ns2prefix}" placeholder="ns2">
         </div>
        </div>
       </section>
      {/if}

      <div id="productConfigurableOptions">
       {if $configurableoptions}
        <section class="ixir-cfg-card">
         <h2><i class="fas fa-sliders-h" aria-hidden="true"></i> Ek seçenekler</h2>
         {foreach $configurableoptions as $configoption}
          <div class="ixir-cfg-option">
           <label class="ixir-cfg-option-label" for="inputConfigOption{$configoption.id}">{$configoption.optionname}</label>
           {if $configoption.optiontype eq 1}
            <select name="configoption[{$configoption.id}]" id="inputConfigOption{$configoption.id}" class="form-control">
             {foreach key=num2 item=options from=$configoption.options}
              <option value="{$options.id}" {if $configoption.selectedvalue eq $options.id}selected="selected"{/if}>{$options.name}</option>
             {/foreach}
            </select>
           {elseif $configoption.optiontype eq 2}
            <div class="ixir-cfg-choices">
             {foreach key=num2 item=options from=$configoption.options}
              <label>
               <input type="radio" name="configoption[{$configoption.id}]" value="{$options.id}" {if $configoption.selectedvalue eq $options.id}checked="checked"{/if} />
               {if $options.name}{$options.name}{else}{$LANG.enable}{/if}
              </label>
             {/foreach}
            </div>
           {elseif $configoption.optiontype eq 3}
            <label>
             <input type="checkbox" name="configoption[{$configoption.id}]" id="inputConfigOption{$configoption.id}" value="1" {if $configoption.selectedqty}checked{/if} />
             {if $configoption.options.0.name}{$configoption.options.0.name}{else}{$LANG.enable}{/if}
            </label>
           {elseif $configoption.optiontype eq 4}
            {if $configoption.qtymaximum}
             {if !$rangesliderincluded}
              <script type="text/javascript" src="{$BASE_PATH_JS}/ion.rangeSlider.min.js"></script>
              <link href="{$BASE_PATH_CSS}/ion.rangeSlider.css" rel="stylesheet">
              <link href="{$BASE_PATH_CSS}/ion.rangeSlider.skinModern.css" rel="stylesheet">
              {assign var='rangesliderincluded' value=true}
             {/if}
             <input type="text" name="configoption[{$configoption.id}]" value="{if $configoption.selectedqty}{$configoption.selectedqty}{else}{$configoption.qtyminimum}{/if}" id="inputConfigOption{$configoption.id}" class="form-control" />
             <script>
              var sliderTimeoutId = null;
              var sliderRangeDifference = {$configoption.qtymaximum} - {$configoption.qtyminimum};
              jQuery("#inputConfigOption{$configoption.id}").ionRangeSlider({
               min: {$configoption.qtyminimum},
               max: {$configoption.qtymaximum},
               grid: true,
               grid_snap: sliderRangeDifference <= 25 ? true : false,
               onChange: function() {
                if (sliderTimeoutId) clearTimeout(sliderTimeoutId);
                sliderTimeoutId = setTimeout(function() {
                 sliderTimeoutId = null;
                 recalctotals();
                }, 250);
               }
              });
             </script>
            {else}
             <div>
              <input type="number" name="configoption[{$configoption.id}]" value="{if $configoption.selectedqty}{$configoption.selectedqty}{else}{$configoption.qtyminimum}{/if}" id="inputConfigOption{$configoption.id}" min="{$configoption.qtyminimum}" onchange="recalctotals()" onkeyup="recalctotals()" class="form-control form-control-qty" />
              <span class="form-control-static form-control-static-inline">x {$configoption.options.0.name}</span>
             </div>
            {/if}
           {/if}
          </div>
         {/foreach}
        </section>
       {/if}
      </div>

      {if $customfields}
       <section class="ixir-cfg-card">
        <h2><i class="fas fa-clipboard-list" aria-hidden="true"></i> Ek bilgiler</h2>
        <div class="ixir-cfg-fields">
         {foreach $customfields as $customfield}
          <div class="ixir-cfg-field">
           <label for="customfield{$customfield.id}">{$customfield.name} {if $customfield.required}*{/if}</label>
           {$customfield.input}
           {if $customfield.description}<span class="field-help-text">{$customfield.description}</span>{/if}
          </div>
         {/foreach}
        </div>
       </section>
      {/if}

      {if $metrics}
       <section class="ixir-cfg-card">
        <h2><i class="fas fa-chart-bar" aria-hidden="true"></i> {$LANG.metrics.title}</h2>
        <p>{$LANG.metrics.explanation}</p>
        <ul>
         {foreach $metrics as $metric}
          <li>
           {$metric.displayName}
           {if $metric.lowestPrice} — {$metric.lowestPrice}{if $metric.unitName} / {$metric.unitName}{/if}{/if}
          </li>
         {/foreach}
        </ul>
       </section>
      {/if}

      <p class="ixir-cfg-note">
       Eklenti tutarları WHMCS dönemine göre listelenir. Tahsil edilecek tutar sipariş özetindedir.
       Sorunuz varsa <a href="{$WEB_ROOT}/iletisim">satış ekibimizle iletişime geçin</a>.
      </p>
     </div>

     <div class="secondary-cart-sidebar" id="scrollingPanelContainer">
      <div id="orderSummary">
       <div class="loader" id="orderSummaryLoader" aria-hidden="true">
        <i class="fas fa-fw fa-sync fa-spin"></i>
       </div>
       <h2><i class="fas fa-shopping-basket" aria-hidden="true"></i> Sipariş Özeti</h2>
       <div class="summary-container" id="producttotal" data-product-title="{$ixirProductTitle|escape}" data-plan-label="{$ixirPlanLabel|escape}" data-raw-name="{$productinfo.name|escape}"{if $billingcycle == 'monthly'} data-ixir-host-months="1"{elseif $billingcycle == 'quarterly'} data-ixir-host-months="3"{elseif $billingcycle == 'semiannually'} data-ixir-host-months="6"{elseif $billingcycle == 'annually'} data-ixir-host-months="12"{elseif $billingcycle == 'biennially'} data-ixir-host-months="24"{elseif $billingcycle == 'triennially'} data-ixir-host-months="36"{else} data-ixir-host-months="36"{/if}{if isset($ixirBoundDomain.name) && $ixirBoundDomain.name} data-ixir-domain="{$ixirBoundDomain.name|escape}"{/if}{if isset($ixirBoundDomain.amountText) && $ixirBoundDomain.amountText !== ''} data-ixir-domain-price="{$ixirBoundDomain.amountText|escape}"{/if}{if isset($ixirBoundDomain.billable)} data-ixir-domain-billable="{if $ixirBoundDomain.billable}1{else}0{/if}"{/if}{if isset($ixirBoundDomain.type) && $ixirBoundDomain.type} data-ixir-domain-type="{$ixirBoundDomain.type|escape}"{/if}{if !empty($ixirBoundDomain.freeCycles)} data-ixir-domain-free="{$ixirBoundDomain.freeCycles|escape}"{/if}></div>
       <button type="submit" id="btnCompleteProductConfig">
        Devam Et <i class="fas fa-arrow-circle-right" aria-hidden="true"></i>
       </button>
      </div>
     </div>
    </div>
   </form>
  </div>
 </div>
</div>

<div class="w-hidden" id="divProductHasRecommendations" data-value="{$productinfo.hasRecommendations}"></div>
{include file="orderforms/standard_cart/recommendations-modal.tpl"}

<script>
 recalctotals();
 {literal}
  (function () {
   function unwrapCustomChecks() {
    jQuery('.ixir-cfg-cycle input.no-icheck, .ixir-cfg-addon input.no-icheck').each(function () {
     var input = this;
     var $input = jQuery(input);
     $input.off('.i').removeData('iCheck');
     var wrap = input.parentNode;
     if (!wrap || !wrap.classList) return;
     var label = wrap.classList.contains('iradio_square-blue') || wrap.classList.contains('icheckbox_square-blue')
      ? wrap.parentNode
      : (wrap.closest ? wrap.closest('.ixir-cfg-cycle, .ixir-cfg-addon') : wrap);
     if (label) jQuery(label).off('.i');
     if (!wrap.classList.contains('iradio_square-blue') && !wrap.classList.contains('icheckbox_square-blue')) return;
     var helpers = wrap.querySelectorAll('.iCheck-helper');
     for (var i = 0; i < helpers.length; i++) helpers[i].parentNode.removeChild(helpers[i]);
     wrap.parentNode.insertBefore(input, wrap);
     wrap.parentNode.removeChild(wrap);
    });
   }

   var keptAddonIds = [];
   var addonRecalcTimer = null;
   var ignoreSummaryMutations = false;

   function rememberAddons() {
    keptAddonIds = [];
    jQuery('.ixir-cfg-addon input:checked').each(function () {
     var match = String(this.name || '').match(/addons\[(\d+)\]/);
     if (match) keptAddonIds.push(match[1]);
    });
   }

   function restoreAddons() {
    var changed = false;
    keptAddonIds.forEach(function (id) {
     var input = document.querySelector('input[name="addons[' + id + ']"]');
     if (!input) return;
     if (!input.checked) {
      input.checked = true;
      changed = true;
     }
     var row = input.closest('.ixir-cfg-addon');
     if (row) row.classList.add('is-on');
    });
    return changed;
   }

   function scheduleRecalc() {
    if (addonRecalcTimer) window.clearTimeout(addonRecalcTimer);
    addonRecalcTimer = window.setTimeout(function () {
     addonRecalcTimer = null;
     if (typeof recalctotals === 'function') recalctotals();
    }, 30);
   }

   function onAddonToggle(input) {
    var row = input.closest('.ixir-cfg-addon');
    if (row) row.classList.toggle('is-on', input.checked);
    syncAddonPeriodAmounts();
    paintFreeRows();
    scheduleRecalc();
   }

   if (window.updateConfigurableOptions && !window.updateConfigurableOptions.__ixir) {
    var originalUpdate = window.updateConfigurableOptions;
    var wrapped = function (cartIndex, billingCycle) {
     rememberAddons();
     return originalUpdate(cartIndex, billingCycle);
    };
    wrapped.__ixir = true;
    window.updateConfigurableOptions = wrapped;
   }

   jQuery(document).ajaxComplete(function (event, xhr, settings) {
    var data = String((settings && settings.data) || '');
    if (data.indexOf('a=cyclechange') === -1) return;
    window.setTimeout(function () {
     unwrapCustomChecks();
     restoreAddons();
     syncAddonPeriodAmounts();
     paintFreeRows();
     scheduleRecalc();
    }, 0);
   });

   jQuery(document).on('change', '.ixir-cfg-cycle input[name="billingcycle"]', function () {
    syncAddonPeriodAmounts();
    paintFreeRows();
   });

   jQuery(document).on('change', '.ixir-cfg-addon input', function () {
    onAddonToggle(this);
   });
   jQuery(document).on('ifChecked ifUnchecked', '.ixir-cfg-addon input', function () {
    var input = this;
    window.setTimeout(function () { onAddonToggle(input); }, 0);
   });

   function parseSummaryMoney(text) {
    var raw = String(text || '').replace(/[^\d,.-]/g, '');
    if (!raw) return null;
    var lastComma = raw.lastIndexOf(',');
    var lastDot = raw.lastIndexOf('.');
    if (lastComma !== -1 && lastDot !== -1) {
     if (lastComma > lastDot) raw = raw.replace(/\./g, '').replace(',', '.');
     else raw = raw.replace(/,/g, '');
    } else if (lastComma !== -1) {
     raw = raw.replace(',', '.');
    }
    var value = parseFloat(raw);
    return isNaN(value) ? null : value;
   }

   function selectedHostMonths() {
    var input = document.querySelector('.ixir-cfg-cycle input[name="billingcycle"]:checked')
     || document.querySelector('input[name="billingcycle"]:checked')
     || document.querySelector('input[name="billingcycle"]');
    var cycle = input ? String(input.value || '').toLowerCase().replace(/[\s\-_]/g, '') : '';
    var map = { monthly: 1, quarterly: 3, semiannually: 6, annually: 12, biennially: 24, triennially: 36 };
    return map[cycle] || 36;
   }

   function selectedHostAmount() {
    var input = document.querySelector('.ixir-cfg-cycle input[name="billingcycle"]:checked');
    var amount = input ? parseFloat(input.getAttribute('data-ixir-amount') || '') : NaN;
    return amount >= 0 ? amount : null;
   }

   function cycleLabelMonths(label) {
    var text = String(label || '').toLocaleLowerCase('tr-TR').replace(/[:.]+\s*$/, '').trim();
    if (/^(3 yıllık|triennially|trıennıally)$/.test(text)) return 36;
    if (/^(2 yıllık|biennially|bıennıally)$/.test(text)) return 24;
    if (/^((1 )?yıllık|annually)$/.test(text)) return 12;
    if (/^(6 aylık|semi-?annually)$/.test(text)) return 6;
    if (/^(3 aylık|quarterly)$/.test(text)) return 3;
    if (/^((1 )?aylık|monthly)$/.test(text)) return 1;
    return 0;
   }

   var serverHostMonths = 0;
   var serverHostAmount = null;

   function lockAddonListPrices() {
    document.querySelectorAll('.ixir-cfg-addon input[type="checkbox"]').forEach(function (input) {
     var unitRaw = input.getAttribute('data-ixir-unit');
     if (unitRaw === null || unitRaw === '') return;
     var unit = parseFloat(unitRaw);
     if (isNaN(unit)) return;
     var row = input.closest('.ixir-cfg-addon');
     if (!row) return;
     var priceBox = row.querySelector('.ixir-cfg-addon-price');
     if (!priceBox) return;
     var strong = priceBox.querySelector('strong');
     var cycleEl = priceBox.querySelector('span');
     if (strong) strong.textContent = unit.toFixed(2) + ' ₺';
     var cycleLabel = (input.getAttribute('data-ixir-cycle-label') || '').trim();
     if (!cycleLabel) {
      var months = parseInt(input.getAttribute('data-ixir-months') || '0', 10) || 1;
      if (months >= 36) cycleLabel = '3 Yıllık';
      else if (months >= 24) cycleLabel = '2 Yıllık';
      else if (months >= 12) cycleLabel = '1 Yıllık';
      else if (months >= 6) cycleLabel = '6 Aylık';
      else if (months >= 3) cycleLabel = '3 Aylık';
      else cycleLabel = '1 Aylık';
     }
     if (cycleEl) cycleEl.textContent = cycleLabel;
     else {
      cycleEl = document.createElement('span');
      cycleEl.textContent = cycleLabel;
      priceBox.appendChild(cycleEl);
     }
    });
   }

   function addonScaleMeta(input, name) {
    var n = String(name || input.getAttribute('data-name') || '').toLocaleLowerCase('tr-TR');
    if (input.getAttribute('data-ixir-once') === '1' || /ssl|certificate|\bcert\b/.test(n)) {
     return { unitMonths: 12, noScale: true };
    }
    if (/ddos|koruma/.test(n)) {
     return { unitMonths: 12, noScale: false };
    }
    if (/statik\s*ip|static\s*ip|(^| )ip($| )/.test(n)) {
     return { unitMonths: 1, noScale: false };
    }
    return {
     unitMonths: parseInt(input.getAttribute('data-ixir-months') || '0', 10) || 1,
     noScale: false
    };
   }

   function syncAddonPeriodAmounts() {
    lockAddonListPrices();
    var hostMonths = selectedHostMonths();
    var totalRoot = document.getElementById('producttotal');
    var initialHost = totalRoot
     ? (parseInt(totalRoot.getAttribute('data-ixir-host-months') || '0', 10) || 0)
     : 0;
    document.querySelectorAll('.ixir-cfg-addon input[type="checkbox"]').forEach(function (input) {
     var unitRaw = input.getAttribute('data-ixir-unit');
     if (unitRaw === null || unitRaw === '') return;
     var unit = parseFloat(unitRaw);
     if (isNaN(unit)) return;
     var meta = addonScaleMeta(input);
     var period;
     var dbPeriod = parseFloat(input.getAttribute('data-ixir-period') || '');
     if (meta.noScale) {
      period = unit;
     } else if (!isNaN(dbPeriod) && initialHost > 0 && hostMonths === initialHost) {
      period = dbPeriod;
     } else {
      period = Math.round(unit * Math.max(1, hostMonths / meta.unitMonths) * 100) / 100;
     }
     input.setAttribute('data-amount', period.toFixed(2));
     if (meta.noScale) input.setAttribute('data-ixir-once', '1');
    });
   }

   function formatSummaryMoney(value) {
    var negative = value < 0;
    var fixed = Math.abs(Number(value) || 0).toFixed(2).split('.');
    var amount = fixed[0] + ',' + fixed[1];
    if (negative) amount = '-' + amount;
    return '₺' + amount;
   }

   function summarySide(row, side) {
    if (!row) return null;
    if (side === 'left') return row.querySelector('.pull-left, .float-left');
    return row.querySelector('.pull-right, .float-right');
   }

   function isCycleSummaryLabel(label) {
    var text = String(label || '').trim().replace(/[:.]+$/g, '');
    return /^(ayl[ıi]k|3 ayl[ıi]k|6 ayl[ıi]k|y[ıi]ll[ıi]k|2 y[ıi]ll[ıi]k|3 y[ıi]ll[ıi]k|quarterly|semi-?annually|biennially|triennially|annually|monthly|one time|tek sefer)$/i.test(text);
   }

   function selectedAddonItems() {
    var items = [];
    var seen = {};
    var hostMonths = selectedHostMonths();
    document.querySelectorAll('.ixir-cfg-addon input[type="checkbox"]').forEach(function (input) {
     if (!input.checked) return;
     var row = input.closest('.ixir-cfg-addon');
     var name = (input.getAttribute('data-name') || '').replace(/\s+/g, ' ').trim();
     if (!name && row) {
      var strong = row.querySelector('.ixir-cfg-addon-copy strong') || row.querySelector('strong');
      name = strong ? strong.textContent.replace(/\s+/g, ' ').trim() : '';
     }
     var key = name.toLocaleLowerCase('tr-TR');
     if (!name || seen[key]) return;
     seen[key] = true;
     var amount = parseSummaryMoney(input.getAttribute('data-amount'));
     if (amount === null) {
      var meta = addonScaleMeta(input, name);
      var unit = parseFloat(input.getAttribute('data-ixir-unit') || '');
      if (!isNaN(unit)) {
       amount = meta.noScale
        ? unit
        : Math.round(unit * Math.max(1, hostMonths / meta.unitMonths) * 100) / 100;
      }
     }
     if (amount === null && row) {
      var priceEl = row.querySelector('.ixir-cfg-addon-price');
      amount = parseSummaryMoney(priceEl ? priceEl.textContent : '');
     }
     if (amount === null) amount = 0;
     items.push({ name: name, key: key, amount: amount });
    });
    return items;
   }

   function boundDomainItem(root) {
    if (!root) return null;
    var name = (root.getAttribute('data-ixir-domain') || '').replace(/\s+/g, ' ').trim();
    if (!name) {
     var host = document.querySelector('.ixir-cfg-domain');
     name = host ? host.textContent.replace(/\s+/g, ' ').trim() : '';
    }
    if (!name) return null;
    var amount = parseSummaryMoney(root.getAttribute('data-ixir-domain-price'));
    if (amount === null) amount = 0;
    var billableAttr = root.getAttribute('data-ixir-domain-billable');
    var billable = billableAttr === null ? amount > 0 : billableAttr === '1';
    var cycleInput = document.querySelector('.ixir-cfg-cycle input[name="billingcycle"]:checked')
     || document.querySelector('input[type="hidden"][name="billingcycle"]');
    var freeCycles = (root.getAttribute('data-ixir-domain-free') || '').split(',');
    var free = !!(cycleInput && cycleInput.value && freeCycles.indexOf(cycleInput.value) !== -1);
    return {
     name: name,
     key: name.toLocaleLowerCase('tr-TR'),
     free: free,
     amount: billable && !free ? amount : 0
    };
   }

   // Sunucu özeti gelmediyse (boş, hatalı ya da başarısız cevap) satırları sayfadaki fiyatlardan kurar.
   function seedLocalSummary(root) {
    var usable = root.querySelector('.total-due-today .amt')
     && !root.querySelector('form, #producttotal, .ixir-summary-local');
    if (usable) return;
    var amount = selectedHostAmount();
    if (amount === null) return;
    var input = document.querySelector('.ixir-cfg-cycle input[name="billingcycle"]:checked');
    var setup = parseFloat(input.getAttribute('data-ixir-setup') || '');
    if (!(setup > 0)) setup = 0;
    var row = function (cls) {
     return '<div class="clearfix ' + cls + '"><span class="pull-left float-left"></span><span class="pull-right float-right"></span></div>';
    };
    root.innerHTML = row('ixir-summary-local') + '<div class="summary-totals">' + row('ixir-local-setup') + row('ixir-summary-tax') + '</div>'
     + '<div class="total-due-today"><span class="amt"></span><span>Ödenecek Toplam Tutar</span></div>';
    var fill = function (el, name, value) {
     summarySide(el, 'left').textContent = name;
     summarySide(el, 'right').textContent = formatSummaryMoney(value);
    };
    fill(root.querySelector('.ixir-summary-local'), root.getAttribute('data-product-title') || root.getAttribute('data-plan-label') || root.getAttribute('data-raw-name') || 'Hizmet', amount);
    fill(root.querySelector('.ixir-local-setup'), 'Kurulum Ücreti:', setup);
   }

   function paintFreeRows() {
    var root = document.getElementById('producttotal');
    if (!root || root.getAttribute('data-ixir-painting') === '1') return;
    root.setAttribute('data-ixir-painting', '1');
    ignoreSummaryMutations = true;
    try {
     syncAddonPeriodAmounts();
     seedLocalSummary(root);
     var title = root.getAttribute('data-product-title') || '';
     var planLabel = root.getAttribute('data-plan-label') || '';
     if (!planLabel && title.indexOf(' - ') !== -1) {
      planLabel = title.split(' - ').pop();
     }
     var rawName = (root.getAttribute('data-raw-name') || '').replace(/\s+/g, ' ').trim();
     var addons = selectedAddonItems();
     var domainItem = boundDomainItem(root);
     var addonKeys = {};
     addons.forEach(function (item) { addonKeys[item.key] = true; });
     if (domainItem) addonKeys[domainItem.key] = true;
     var rows = Array.prototype.slice.call(root.querySelectorAll('.clearfix'));
     var productRow = null;
     var cycleRow = null;
     var taxRow = null;
     var setupAmount = 0;
     var extras = 0;
     rows.forEach(function (row) {
      if (row.classList.contains('ixir-summary-addon') || row.classList.contains('ixir-summary-domain')) {
       if (row.parentNode) row.parentNode.removeChild(row);
       return;
      }
      var right = summarySide(row, 'right');
      var left = summarySide(row, 'left');
      if (!right || !left) return;
      var label = left.textContent.replace(/\s+/g, ' ').trim();
      var displayName = title || planLabel;
      if (displayName && rawName && (label === rawName || label === planLabel)) {
       left.textContent = displayName;
       label = displayName;
      }
      var labelKey = label.toLocaleLowerCase('tr-TR');
      var bareKey = labelKey.replace(/^\+\s*/, '');
      var amount = parseSummaryMoney(right.textContent);
      var isSetup = labelKey.indexOf('kurulum') !== -1 || labelKey.indexOf('setup') !== -1;
      var isTax = labelKey.indexOf('kdv') !== -1 || labelKey.indexOf('vergi') !== -1 || row.classList.contains('ixir-summary-tax');
      if (isSetup) {
       if (amount !== null && /^0([.,]00)?/.test(String(right.textContent).replace(/\s/g, ''))) {
        right.classList.add('is-free');
       }
       if (amount !== null) setupAmount += amount;
       return;
      }
      if (isTax) {
       taxRow = row;
       return;
      }
      if (addonKeys[bareKey] || addonKeys[labelKey]) {
       if (row.parentNode) row.parentNode.removeChild(row);
       return;
      }
      if (domainItem && (labelKey === domainItem.key || labelKey.indexOf(domainItem.key) !== -1)) {
       if (row.parentNode) row.parentNode.removeChild(row);
       return;
      }
      var isProduct = row.classList.contains('ixir-summary-local') || (displayName && label === displayName) || (planLabel && label === planLabel) || (rawName && label === rawName) || (title && label === title);
      if (isProduct && !productRow) {
       productRow = row;
       row.classList.add('ixir-summary-product');
       return;
      }
      var isCycle = isCycleSummaryLabel(labelKey) || labelKey.indexOf('sepet toplam') === 0;
      if (isCycle) {
       cycleRow = row;
       row.classList.remove('ixir-summary-skip');
       return;
      }
      if (amount !== null) extras += amount;
     });
     var baseRow = productRow || cycleRow;
     if (!baseRow) return;
     var baseRight = summarySide(baseRow, 'right');
     var productAmount = parseSummaryMoney(baseRight ? baseRight.textContent : '');
     if (productAmount === null) return;
     var hostMonths = selectedHostMonths();
     var taxInclusive = !!document.querySelector('#order-standard_cart[data-ixir-tax-inclusive="1"]');
     if (cycleRow) {
      var cycleLeft = summarySide(cycleRow, 'left');
      serverHostMonths = cycleLabelMonths(cycleLeft ? cycleLeft.textContent : '') || hostMonths;
      serverHostAmount = productAmount;
     }
     if (serverHostAmount !== null && serverHostMonths === hostMonths && !(taxInclusive && selectedHostAmount() !== null)) {
      productAmount = serverHostAmount;
     } else {
      var localAmount = selectedHostAmount();
      if (localAmount !== null) productAmount = localAmount;
     }
     if (baseRight) baseRight.textContent = formatSummaryMoney(productAmount);
     if (!productRow && cycleRow) extras = 0;
     var sample = baseRight.textContent;
     rows.forEach(function (row) {
      if (!row.parentNode || row === cycleRow || row === productRow || row === taxRow) return;
      var left = summarySide(row, 'left');
      if (!left) return;
      var labelKey = left.textContent.replace(/\s+/g, ' ').trim().toLocaleLowerCase('tr-TR');
      if (isCycleSummaryLabel(labelKey)) row.classList.add('ixir-summary-skip');
     });
     if (productRow) {
      productRow.classList.add('ixir-summary-product');
      productRow.style.borderBottom = '1px solid #eef2f7';
      productRow.style.paddingBottom = '12px';
      productRow.style.marginBottom = '4px';
     }
     var addonSum = 0;
     var after = productRow || null;
     addons.forEach(function (item) {
      addonSum += item.amount;
      var addonRow = document.createElement('div');
      addonRow.className = 'clearfix ixir-summary-addon';
      addonRow.innerHTML = '<span class="pull-left float-left"></span><span class="pull-right float-right"></span>';
      var addonLeft = summarySide(addonRow, 'left');
      var addonRight = summarySide(addonRow, 'right');
      if (addonLeft) addonLeft.textContent = item.name;
      if (addonRight) addonRight.textContent = formatSummaryMoney(item.amount, sample);
      var parent = after && after.parentNode ? after.parentNode : root;
      if (after && after.nextSibling) parent.insertBefore(addonRow, after.nextSibling);
      else parent.appendChild(addonRow);
      after = addonRow;
     });
     var domainSum = 0;
     if (domainItem) {
      domainSum = domainItem.amount;
      var domainRow = document.createElement('div');
      domainRow.className = 'clearfix ixir-summary-domain';
      domainRow.innerHTML = '<span class="pull-left float-left"></span><span class="pull-right float-right"></span>';
      domainRow.style.borderTop = '1px solid #eef2f7';
      domainRow.style.paddingTop = '12px';
      domainRow.style.marginTop = '4px';
      var domainLeft = summarySide(domainRow, 'left');
      var domainRight = summarySide(domainRow, 'right');
      if (domainLeft) domainLeft.textContent = domainItem.name;
      if (domainRight) domainRight.textContent = domainItem.free ? 'Ücretsiz' : formatSummaryMoney(domainItem.amount, sample);
      var domainParent = after && after.parentNode ? after.parentNode : root;
      if (after && after.nextSibling) domainParent.insertBefore(domainRow, after.nextSibling);
      else domainParent.appendChild(domainRow);
      after = domainRow;
     }
     var subtotal = Math.round((productAmount + extras + addonSum + domainSum) * 100) / 100;
     var taxBase = Math.round((subtotal + (setupAmount > 0 ? setupAmount : 0)) * 100) / 100;
     var tax = taxInclusive ? Math.round(taxBase * 2000 / 120) / 100 : Math.round(taxBase * 20) / 100;
     var due = taxInclusive ? taxBase : Math.round((taxBase + tax) * 100) / 100;
     if (cycleRow && cycleRow.parentNode) {
      cycleRow.parentNode.removeChild(cycleRow);
      cycleRow = null;
     }
     if (!taxRow) {
      taxRow = document.createElement('div');
      taxRow.className = 'clearfix ixir-summary-tax';
      taxRow.innerHTML = '<span class="pull-left float-left">Vergi</span><span class="pull-right float-right"></span>';
      root.appendChild(taxRow);
     }
     var taxLeft = summarySide(taxRow, 'left');
     var taxRight = summarySide(taxRow, 'right');
     if (taxLeft) taxLeft.textContent = taxInclusive ? 'Vergi (dahil)' : 'Vergi';
     if (taxRight) taxRight.textContent = formatSummaryMoney(tax, sample);
     var dueNode = root.querySelector('.total-due-today .amt');
     if (dueNode) dueNode.textContent = formatSummaryMoney(due, dueNode.textContent || sample);
    } finally {
     root.setAttribute('data-ixir-painting', '0');
     window.setTimeout(function () { ignoreSummaryMutations = false; }, 0);
    }
   }

   var box = document.getElementById('producttotal');
   if (box && window.MutationObserver) {
    new MutationObserver(function () {
     if (ignoreSummaryMutations) return;
     window.setTimeout(paintFreeRows, 0);
    }).observe(box, { childList: true });
   }
   paintFreeRows();
  })();

  jQuery(function () {
   jQuery(document).ajaxSuccess(function (event, xhr, settings) {
    var data = String((settings && settings.data) || '');
    if (data.indexOf('a=confproduct') === -1 || data.indexOf('calctotal') !== -1) return;
    var body = String(xhr && xhr.responseText || '').trim();
    if (body) return;
    window.setTimeout(function () {
     var base = (typeof whmcsBaseUrl === 'string' ? whmcsBaseUrl : '').replace(/\/$/, '');
     if (window.location.pathname.indexOf('/sepet/') === 0 || document.getElementById('frmConfigureProduct')) {
      window.location.assign(base + '/sepet');
     }
    }, 0);
   });
  });
 {/literal}
</script>
