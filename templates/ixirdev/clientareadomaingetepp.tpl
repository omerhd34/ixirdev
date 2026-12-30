{include file="$template/components/clientarea/domain-open.tpl" ixirDomTab="action=domaingetepp"}

{include file="$template/components/clientarea/domain-epp.tpl" ixirEppLocked=false}

{include file="$template/components/clientarea/domain-close.tpl"}

{if $eppcode && !$error}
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
