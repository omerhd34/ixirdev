{include file="$template/components/clientarea/domain-open.tpl" ixirDomTab="action=domaingetepp"}

<section class="ixp-card" aria-labelledby="ixpDdEpp">
 <header class="ixp-card-head">
  <h2 id="ixpDdEpp"><i class="fas fa-key" aria-hidden="true"></i> {$LANG.domaingeteppcode}</h2>
 </header>
 <div class="ixp-dd-body">
  <p class="ixp-dd-lead">{$LANG.domaingeteppcodeexplanation}</p>
  {if $error}
   {include file="$template/includes/alert.tpl" type="error" msg=$LANG.domaingeteppcodefailure|cat:" $error"}
  {elseif $eppcode}
   <div class="ixp-dd-epp">
    <span>{$LANG.domaingeteppcodeis}</span>
    <code id="ixpEppCode">{$eppcode}</code>
    <button type="button" class="ixp-btn ixp-btn--blue" id="ixpEppCopy"><i class="fas fa-copy" aria-hidden="true"></i> <span aria-live="polite">Kopyala</span></button>
   </div>
   <p class="ixp-sec-hint">Bu kod alan adınızın taşınmasını sağlar, güvenmediğiniz kişilerle paylaşmayın.</p>
  {else}
   {include file="$template/includes/alert.tpl" type="success" msg=$LANG.domaingeteppcodeemailconfirmation}
  {/if}
 </div>
</section>

{include file="$template/components/clientarea/domain-close.tpl"}

{if $eppcode}
<script>
 {literal}
 (function() {
  var button = document.getElementById('ixpEppCopy');
  var code = document.getElementById('ixpEppCode');
  if (!button || !code) return;
  var label = button.querySelector('span');

  function done(text) {
   label.textContent = text;
   setTimeout(function() { label.textContent = 'Kopyala'; }, 2000);
  }

  function select() {
   var range = document.createRange();
   range.selectNodeContents(code);
   var selection = window.getSelection();
   selection.removeAllRanges();
   selection.addRange(range);
   done('Kod seçildi');
  }

  button.addEventListener('click', function() {
   if (!navigator.clipboard) return select();
   navigator.clipboard.writeText(code.textContent.trim()).then(function() { done('Kopyalandı'); }, select);
  });
 })();
 {/literal}
</script>
{/if}
