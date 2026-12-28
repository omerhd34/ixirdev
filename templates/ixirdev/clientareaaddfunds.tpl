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

     <dl class="ixp-funds-limits">
      <div>
       <dt>{$LANG.addfundsminimum}</dt>
       <dd id="ixirFundsMin">{$minimumamount}</dd>
      </div>
      <div>
       <dt>{$LANG.addfundsmaximum}</dt>
       <dd>{$maximumamount}</dd>
      </div>
      <div>
       <dt>En Fazla Hesap Bakiyesi</dt>
       <dd>{$maximumbalance}</dd>
      </div>
     </dl>

     <div class="ixp-funds-body">
      <div class="ixp-field">
       <label for="amount">Eklenecek tutar</label>
       <input type="text" inputmode="decimal" name="amount" id="amount" value="{$amount}"
        class="ixp-input ixp-funds-amount" autocomplete="off" required>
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
       <span>Eklenecek Tutar</span>
       <strong id="ixirFundsTotal" aria-live="polite">{$amount}</strong>
      </div>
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
   var sample = document.getElementById('ixirFundsMin').textContent.trim();
   var hasGateway = !submit.disabled;

   var parse = function(text) {
    var value = text.replace(/[\s₺]|TL|TRY/gi, '');
    if (/^\d{1,3}(\.\d{3})+(,\d{1,2})?$/.test(value)) value = value.replace(/\./g, '').replace(',', '.');
    else if (/^\d{1,3}(,\d{3})+(\.\d{1,2})?$/.test(value)) value = value.replace(/,/g, '');
    else value = value.replace(',', '.');
    return /^\d+(\.\d{1,2})?$/.test(value) ? parseFloat(value) : NaN;
   };

   var format = function(amount) {
    var comma = /,\d{2}(?!\d)/.test(sample);
    var number = amount.toLocaleString(comma ? 'tr-TR' : 'en-US', {
     minimumFractionDigits: 2,
     maximumFractionDigits: 2
    });
    return /\d/.test(sample) ? sample.replace(/\d[\d.,]*/, function() { return number; }) : number;
   };

   var update = function() {
    var amount = parse(input.value);
    var valid = amount > 0;
    input.setCustomValidity(input.value.trim() && !valid ? 'Geçerli bir tutar girin. Örnek: 150,00' : '');
    total.textContent = valid ? format(amount) : '-';
    var checked = form.querySelector('input[name="paymentmethod"]:checked');
    method.textContent = checked ? checked.getAttribute('data-name') : '-';
   };

   form.addEventListener('input', update);
   form.addEventListener('change', update);
   form.addEventListener('submit', function() {
    // WHMCS ondalık ayırıcı olarak nokta bekler.
    input.value = parse(input.value).toFixed(2);
    submit.disabled = true;
   });
   window.addEventListener('pageshow', function() {
    submit.disabled = !hasGateway;
    update();
   });
   update();
  })();
 {/literal}
</script>
