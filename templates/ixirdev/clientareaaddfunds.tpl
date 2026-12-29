{assign var="ixirFundsSelected" value=$smarty.post.paymentmethod|default:''}
{assign var="ixirFundsMatch" value=false}
{foreach $gateways as $gateway}
 {if $gateway.sysname == $ixirFundsSelected}{assign var="ixirFundsMatch" value=true}{/if}
{/foreach}

<div class="ixp" id="bakiye-ekle">
 {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="billing"}

 <div class="ixp-main">
  {if $addfundsdisabled}
   <p class="ixp-aff-note is-amber">{$LANG.clientareaaddfundsdisabled}</p>
  {elseif $notallowed}
   <p class="ixp-aff-note is-amber">{$LANG.clientareaaddfundsnotallowed}</p>
  {else}
   {if $errormessage}
    <div class="ixp-aff-note is-rose" role="alert">
     <strong>{$LANG.clientareaerrors}</strong>
     <ul>{$errormessage}</ul>
    </div>
   {/if}

   <form method="post" action="{$WEB_ROOT}/clientarea.php?action=addfunds" class="ixp-funds" id="ixirFundsForm">
    <section class="ixp-card" aria-labelledby="ixirFundsTitle">
     <header class="ixp-card-head">
      <h2 id="ixirFundsTitle"><i class="fas fa-wallet" aria-hidden="true"></i> {$LANG.addfundsintro}</h2>
     </header>

     {assign var="ixirFundsSymbol" value="`$minimumamount`"|regex_replace:'/[0-9A-Za-z.,\s]+/':''}
     {if !$ixirFundsSymbol}{assign var="ixirFundsSymbol" value="`$minimumamount`"|regex_replace:'/[0-9.,\s]+/':''}{/if}
     <dl class="ixp-funds-limits">
      <div>
       <dt>{$LANG.addfundsminimum}{if $ixirFundsSymbol} ({$ixirFundsSymbol}){/if}</dt>
       <dd id="ixirFundsMin" data-sample="{$minimumamount}">{"`$minimumamount`"|regex_replace:'/[.,]00(?!\d)/':''|regex_replace:'/[^0-9.,]+/':''}</dd>
      </div>
      <div>
       <dt>{$LANG.addfundsmaximum}{if $ixirFundsSymbol} ({$ixirFundsSymbol}){/if}</dt>
       <dd id="ixirFundsMax">{"`$maximumamount`"|regex_replace:'/[.,]00(?!\d)/':''|regex_replace:'/[^0-9.,]+/':''}</dd>
      </div>
      <div>
       <dt>En Fazla Bakiye{if $ixirFundsSymbol} ({$ixirFundsSymbol}){/if}</dt>
       <dd id="ixirFundsMaxBalance">{"`$maximumbalance`"|regex_replace:'/[.,]00(?!\d)/':''|regex_replace:'/[^0-9.,]+/':''}</dd>
      </div>
     </dl>

     <div class="ixp-funds-body">
      <div class="ixp-field">
       <label for="amount">Eklenecek kredi tutarı{if $ixirFundsSymbol} ({$ixirFundsSymbol}){/if}</label>
       <div class="ixp-funds-box">
        <input type="text" inputmode="decimal" name="amount" id="amount" value="{$amount}"
         class="ixp-input ixp-funds-amount" autocomplete="off" aria-describedby="ixirFundsLimit" required>
        <p class="ixp-funds-limit" id="ixirFundsLimit" role="status" hidden></p>
       </div>
      </div>

      <fieldset class="ixp-funds-methods">
       <legend>Ödeme yöntemi</legend>
       <div class="ixp-funds-grid">
        {foreach $gateways as $gateway}
         <label class="ixp-funds-method">
          <input type="radio" name="paymentmethod" value="{$gateway.sysname}" data-name="{$gateway.name|escape}"
           required {if $gateway.sysname == $ixirFundsSelected || (!$ixirFundsMatch && $gateway@first)} checked{/if}>
          <span class="ixp-funds-option">
           {if $gateway.sysname == 'banktransfer' || $gateway.sysname == 'mailin'}
            <i class="fas fa-university" aria-hidden="true"></i>
            <span><strong>{$gateway.name}</strong><small>Banka havalesi ile ödeme</small></span>
           {else}
            <i class="fas fa-credit-card" aria-hidden="true"></i>
            <span><strong>{$gateway.name}</strong><small>Online ödeme</small></span>
           {/if}
          </span>
         </label>
        {foreachelse}
         <p class="ixp-aff-note is-amber">Şu anda kullanılabilir ödeme yöntemi bulunmuyor.</p>
        {/foreach}
       </div>
      </fieldset>
     </div>
    </section>

    <aside class="ixp-card ixp-funds-summary" aria-labelledby="ixirFundsSummary">
     <header class="ixp-card-head">
      <h2 id="ixirFundsSummary"><i class="fas fa-receipt" aria-hidden="true"></i> Özet</h2>
     </header>
     <div class="ixp-funds-body">
      <div class="ixp-funds-total">
       <span>Eklenecek Kredi</span>
       <strong id="ixirFundsTotal" aria-live="polite">{$amount}</strong>
      </div>
      {if isset($ixirFundsCredit)}
       <div class="ixp-funds-row">
        <span>Mevcut Bakiye{if $ixirFundsSymbol} ({$ixirFundsSymbol}){/if}</span>
        <strong id="ixirFundsCredit" data-credit="{$ixirFundsCredit}">{$ixirFundsCredit}</strong>
       </div>
       <div class="ixp-funds-row">
        <span>Yükleme Sonrası Bakiye{if $ixirFundsSymbol} ({$ixirFundsSymbol}){/if}</span>
        <strong id="ixirFundsAfter">-</strong>
       </div>
      {/if}
      <div class="ixp-funds-row">
       <span>Ödeme Yöntemi</span>
       <strong id="ixirFundsMethod">-</strong>
      </div>
      <button type="submit" class="ixp-btn ixp-btn--green" id="ixirFundsSubmit" {if !$gateways} disabled{/if}>
       <i class="fas fa-plus-circle" aria-hidden="true"></i> {$LANG.addfunds}
      </button>
      <p class="ixp-funds-hint">{$LANG.addfundsnonrefundable}</p>
     </div>
    </aside>
   </form>
  {/if}
 </div>
 </div>
 </div>
</div>

<script>
 {literal}
  (function() {
   var form = document.getElementById('ixirFundsForm');
   if (!form) return;
   var input = document.getElementById('amount');
   var total = document.getElementById('ixirFundsTotal');
   var method = document.getElementById('ixirFundsMethod');
   var submit = document.getElementById('ixirFundsSubmit');
   var sample = document.getElementById('ixirFundsMin').getAttribute('data-sample').trim();
   var hasGateway = !submit.disabled;

   var parse = function(text) {
    var value = text.replace(/[\s₺]|TL|TRY/gi, '').replace(/[.,]$/, '');
    if (/^\d{1,3}(\.\d{3})+(,\d{1,2})?$/.test(value)) value = value.replace(/\./g, '').replace(',', '.');
    else if (/^\d{1,3}(,\d{3})+(\.\d{1,2})?$/.test(value)) value = value.replace(/,/g, '');
    else value = value.replace(',', '.');
    return /^\d+(\.\d{1,2})?$/.test(value) ? parseFloat(value) : NaN;
   };

   var plain = function(amount) {
    return amount.toLocaleString('tr-TR', {
     minimumFractionDigits: amount % 1 ? 2 : 0,
     maximumFractionDigits: 2
    });
   };

   var format = function(amount) {
    var number = plain(amount);
    return /\d/.test(sample) ? sample.replace(/\d[\d.,]*/, function() { return number; }) : number;
   };

   var limitNote = document.getElementById('ixirFundsLimit');
   var min = parse(document.getElementById('ixirFundsMin').textContent) || 0;
   var creditBox = document.getElementById('ixirFundsCredit');
   var afterBox = document.getElementById('ixirFundsAfter');
   var credit = creditBox ? parseFloat(creditBox.getAttribute('data-credit')) || 0 : 0;
   var limitOf = function(id) {
    return parse(document.getElementById(id).textContent) || Infinity;
   };
   var room = Math.round((limitOf('ixirFundsMaxBalance') - credit) * 100) / 100;
   var max = Math.max(0, Math.min(limitOf('ixirFundsMax'), room));
   if (creditBox) creditBox.textContent = plain(credit);

   var warn = function(show) {
    limitNote.hidden = !show;
    limitNote.textContent = show ? 'En fazla ' + format(max) + ' ekleyebilirsiniz.' : '';
   };

   var placeCaret = function(after) {
    var caret = input.value.length;
    while (after > 0 && caret > 0) {
     caret--;
     if (input.value.charAt(caret) !== '.') after--;
    }
    input.setSelectionRange(caret, caret);
   };

   var plainDot = /^\d+\.\d{0,2}$/;
   var last = '';

   var normalize = function() {
    var amount = parse(input.value);
    if (amount > 0) {
     input.value = amount.toLocaleString('tr-TR', {
      minimumFractionDigits: amount % 1 ? 2 : 0,
      maximumFractionDigits: 2
     });
    }
    last = input.value;
   };

   var group = function(event) {
    var type = event.inputType || '';
    var deleting = type.indexOf('delete') === 0;
    var after = input.value.slice(input.selectionStart).replace(/\./g, '').length;
    reshape(type, deleting, after);
    var over = parse(input.value) > max;
    if (over && !deleting) {
     input.value = String(max);
     normalize();
     placeCaret(0);
    }
    warn(over && !deleting);
   };

   var reshape = function(type, deleting, after) {
    if (type === 'insertFromPaste' || type === 'insertFromDrop') {
     normalize();
     return;
    }
    var text = input.value;
    if (!/^[\d.,]*$/.test(text) || (plainDot.test(text) && (!deleting || plainDot.test(last)))) {
     last = text;
     return;
    }
    var parts = text.replace(/\./g, '').split(',');
    var whole = parts[0].replace(/^0+(?=\d)/, '').replace(/\B(?=(\d{3})+$)/g, '.');
    var cents = parts.length > 1 ? ',' + parts.slice(1).join('') : '';
    if (cents.length > 3) {
     after = Math.max(0, after - (cents.length - 3));
     cents = cents.slice(0, 3);
    }
    input.value = last = whole + cents;
    placeCaret(after);
   };

   var update = function() {
    var amount = parse(input.value);
    var valid = amount > 0;
    var problem = '';
    if (input.value.trim() && !valid) problem = 'Geçerli bir tutar girin. Örnek: 150,00';
    else if (amount < min) problem = 'En az ' + format(min) + ' ekleyebilirsiniz.';
    else if (amount > max) problem = 'En fazla ' + format(max) + ' ekleyebilirsiniz.';
    input.setCustomValidity(problem);
    total.textContent = valid ? format(amount) : '-';
    if (afterBox) afterBox.textContent = plain(Math.round((credit + (valid ? amount : 0)) * 100) / 100);
    var checked = form.querySelector('input[name="paymentmethod"]:checked');
    method.textContent = checked ? checked.getAttribute('data-name') : '-';
   };

   input.addEventListener('input', group);
   input.addEventListener('change', normalize);
   form.addEventListener('input', update);
   form.addEventListener('change', update);
   form.addEventListener('submit', function() {
    // WHMCS ondalık ayırıcı olarak nokta bekler.
    input.value = parse(input.value).toFixed(2);
    submit.disabled = true;
   });
   window.addEventListener('pageshow', function() {
    submit.disabled = !hasGateway;
    normalize();
    update();
   });
   normalize();
   update();
  })();
 {/literal}
</script>
