{include file="orderforms/standard_cart/common.tpl"}

{if $invoiceid}
 <script>
  window.location.replace('{$WEB_ROOT}/fatura/{$invoiceid|escape:'javascript'}');
 </script>
 <noscript>
  <meta http-equiv="refresh" content="0;url={$WEB_ROOT}/fatura/{$invoiceid}">
 </noscript>
{/if}

<div id="order-standard_cart" class="ixir-checkout-complete">
 <div class="ixir-checkout-complete-card">
  <h1>{$LANG.orderconfirmation}</h1>
  <p>{$LANG.orderreceived}</p>

  {if $ordernumber}
   <p class="ixir-checkout-complete-order">{$LANG.ordernumberis} <strong>{$ordernumber}</strong></p>
  {/if}

  {if $invoiceid}
   <p>{$LANG.orderfinalinstructions}</p>
   <a class="ixir-checkout-complete-cta" href="{$WEB_ROOT}/fatura/{$invoiceid}">
    Faturaya Git · #{$invoiceid}
   </a>
  {else}
   <a class="ixir-checkout-complete-cta" href="{$WEB_ROOT}/clientarea.php">
    {$LANG.orderForm.continueToClientArea}
   </a>
  {/if}
 </div>
</div>
