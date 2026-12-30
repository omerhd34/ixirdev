{if $checkout}

 {include file="orderforms/$carttpl/checkout.tpl"}

{else}

 <script>
  var statesTab = 10;
  var stateNotRequired = true;
 </script>
 {include file="orderforms/standard_cart/common.tpl"}
 <script type="text/javascript" src="{$BASE_PATH_JS}/StatesDropdown.js"></script>

 <div id="order-standard_cart"{if !empty($ixirTaxInclusive)} data-ixir-tax-inclusive="1"{/if}>

  <div class="row">
   <div class="cart-sidebar">

    {include file="orderforms/standard_cart/sidebar-categories.tpl"}

   </div>
   <div class="cart-body">
    <div class="header-lined">
     <h1 class="font-size-36" data-count="{if $ixirCartTopCount}{$ixirCartTopCount} ürün{elseif $cartitems}{$cartitems} ürün{/if}">Sepet</h1>
    </div>

    {include file="orderforms/standard_cart/sidebar-categories-collapsed.tpl"}

    <div class="row">
     <div class="secondary-cart-body">

      {if $promoerrormessage}
       <div class="alert alert-warning text-center" role="alert">
        {$promoerrormessage}
       </div>
      {elseif $errormessage}
       <div class="alert alert-danger" role="alert">
        <p>{$LANG.orderForm.correctErrors}:</p>
        <ul>
         {$errormessage}
        </ul>
       </div>
      {elseif $promotioncode && $rawdiscount eq "0.00"}
       <div class="alert alert-info text-center" role="alert">
        {$LANG.promoappliedbutnodiscount}
       </div>
      {elseif $promoaddedsuccess}
       <div class="alert alert-success text-center" role="alert">
        {$LANG.orderForm.promotionAccepted}
       </div>
      {/if}

      {if $bundlewarnings}
       <div class="alert alert-warning" role="alert">
        <strong>{$LANG.bundlereqsnotmet}</strong><br />
        <ul>
         {foreach from=$bundlewarnings item=warning}
          <li>{$warning}</li>
         {/foreach}
        </ul>
       </div>
      {/if}

      <div class="ixir-cart-layout">
      <div class="ixir-cart-list">
      <form method="post" action="{$smarty.server.PHP_SELF}?a=view">

       {include file="orderforms/standard_cart/ixir-viewcart-items.tpl"}

     </form>

     {foreach $hookOutput as $output}
      <div>
       {$output}
      </div>
     {/foreach}

     {foreach $gatewaysoutput as $gatewayoutput}
      <div class="view-cart-gateway-checkout">
       {$gatewayoutput}
      </div>
     {/foreach}

     <div class="ixir-cart-below">
     <div class="view-cart-tabs">
      <ul class="nav nav-tabs" role="tablist">
       <li role="presentation" class="nav-item active">
        <a href="#applyPromo" class="nav-link active" aria-controls="applyPromo" role="tab" data-toggle="tab"
         {if $template == 'twenty-one'} aria-selected="true" {else} aria-expanded="true" {/if}>
         {$LANG.orderForm.applyPromoCode}
        </a>
       </li>
       {if $taxenabled && !$loggedin}
        <li role="presentation" class="nav-item">
         <a href="#calcTaxes" class="nav-link" aria-controls="calcTaxes" role="tab" data-toggle="tab"
          {if $template == 'twenty-one'} aria-selected="false" {else} aria-expanded="false" {/if}>
          {$LANG.orderForm.estimateTaxes}
         </a>
        </li>
       {/if}
      </ul>
      <div class="tab-content">
       <div role="tabpanel" class="tab-pane active promo" id="applyPromo">
        {if $promotioncode}
         <div class="view-cart-promotion-code">
          {$promotioncode} - {$promotiondescription}
         </div>
         <div class="text-center">
          <a href="{$WEB_ROOT}/cart.php?a=removepromo" class="btn btn-default btn-xs">
           {$LANG.orderForm.removePromotionCode}
          </a>
         </div>
        {else}
         <form method="post" action="{$WEB_ROOT}/cart.php?a=view" id="ixirPromoForm" novalidate>
          <div class="form-group prepend-icon">
           <label for="inputPromotionCode" class="field-icon">
            <i class="fas fa-ticket-alt"></i>
           </label>
           <input type="text" name="promocode" id="inputPromotionCode" class="field form-control"
            placeholder="Promosyon kodunuz varsa lütfen giriniz." autocomplete="off" aria-describedby="ixirPromoError">
           <p id="ixirPromoError" class="ixir-promo-error" role="alert" hidden>
            <i class="fas fa-exclamation-circle" aria-hidden="true"></i>
            <span>Promosyon kodunu girin.</span>
           </p>
          </div>
          <button type="submit" name="validatepromo" class="btn btn-block btn-default"
           value="{$LANG.orderpromovalidatebutton}">
           <span>Kodu onayla</span>
           <i class="fas fa-arrow-right" aria-hidden="true"></i>
          </button>
         </form>
         <script>
          {literal}
           (function () {
            var form = document.getElementById("ixirPromoForm");
            if (!form) return;
            var input = form.querySelector("#inputPromotionCode");
            var error = form.querySelector(".ixir-promo-error");
            var box = form.closest(".view-cart-tabs");
            if (!input || !error) return;

            function setInvalid(on) {
             form.classList.toggle("is-invalid", on);
             if (box) box.classList.toggle("is-invalid", on);
             error.hidden = !on;
             if (on) input.setAttribute("aria-invalid", "true");
             else input.removeAttribute("aria-invalid");
            }

            form.addEventListener("submit", function (event) {
             if (input.value.trim() !== "") {
              setInvalid(false);
              return;
             }
             event.preventDefault();
             setInvalid(true);
             input.focus();
            });

            input.addEventListener("input", function () {
             if (input.value.trim() !== "") setInvalid(false);
            });
           })();
          {/literal}
         </script>
        {/if}
       </div>
       <div role="tabpanel" class="tab-pane" id="calcTaxes">

        <form method="post" action="{$WEB_ROOT}/cart.php?a=setstateandcountry">
         <div class="form-group row">
          <label for="inputState" class="pt-sm-2 col-sm-4 control-label text-sm-right">{$LANG.orderForm.state}</label>
          <div class="col-sm-7">
           <input type="text" name="state" id="inputState" value="{$clientsdetails.state}" class="form-control"
            {if $loggedin} disabled="disabled" {/if} />
          </div>
         </div>
         <div class="form-group row">
          <label for="inputCountry"
           class="pt-sm-2 col-sm-4 control-label text-sm-right">{$LANG.orderForm.country}</label>
          <div class="col-sm-7">
           <select name="country" id="inputCountry" class="form-control">
            {foreach $countries as $countrycode => $countrylabel}
             <option value="{$countrycode}"
              {if (!$country && $countrycode == $defaultcountry) || $countrycode eq $country} selected{/if}>
              {$countrylabel}
             </option>
            {/foreach}
           </select>
          </div>
         </div>
         <div class="form-group text-center">
          <button type="submit" class="btn btn-default">
           {$LANG.orderForm.updateTotals}
          </button>
         </div>
        </form>

       </div>
      </div>
     </div>
      {if $cartitems > 0}
       <div class="empty-cart">
        <button type="button" class="btn btn-link btn-xs" id="btnEmptyCart">
         <i class="fas fa-trash-alt"></i>
         <span>{$LANG.emptycart}</span>
        </button>
       </div>
      {/if}
     </div>

     </div>
     {if $cartitems > 0}
      <div class="ixir-cart-checkout">
       <div class="ixir-cart-totals">
        <div class="ixir-cart-total-row">
         <span>Ara Toplam</span>
         <span class="ixir-cart-total-sep">:</span>
         <span id="ixirSubtotal">{$subtotal}</span>
        </div>
        {if $promotioncode}
         <div class="ixir-cart-total-row">
          <span>İndirim</span>
          <span class="ixir-cart-total-sep">:</span>
          <span id="ixirDiscount">{$discount}</span>
         </div>
        {/if}
        {if $taxrate}
         <div class="ixir-cart-total-row">
          <span>{$taxname} (%{$taxrate+0})</span>
          <span class="ixir-cart-total-sep">:</span>
          <span id="ixirTax">{$taxtotal}</span>
         </div>
        {/if}
        {if $taxrate2}
         <div class="ixir-cart-total-row">
          <span>{$taxname2} (%{$taxrate2+0})</span>
          <span class="ixir-cart-total-sep">:</span>
          <span id="ixirTax2">{$taxtotal2}</span>
         </div>
        {/if}
        <div class="ixir-cart-total-row is-grand">
         <span>Toplam Tutar</span>
         <span class="ixir-cart-total-sep">:</span>
         <span id="ixirGrand">{$total}</span>
        </div>
       </div>
       <a class="ixir-cart-pay ixir-cart-pay-all" href="{$WEB_ROOT}/sepet/odeme" title="Sepetteki tüm ürünleri öde"><span>Ödeme Yap</span><i class="fas fa-arrow-right" aria-hidden="true"></i></a>
      </div>
     {/if}
     </div>

    </div>
    <div class="secondary-cart-sidebar" id="scrollingPanelContainer">

     <div class="order-summary" id="orderSummary">
      <div class="loader w-hidden" id="orderSummaryLoader">
       <i class="fas fa-fw fa-sync fa-spin"></i>
      </div>
      <h2 class="font-size-30">{$LANG.ordersummary}</h2>
      <div class="summary-container">

       <div class="subtotal clearfix">
        <span class="pull-left float-left">{$LANG.ordersubtotal}</span>
        <span id="subtotal" class="pull-right float-right">{$subtotal}</span>
       </div>
       {if $promotioncode || $taxrate || $taxrate2}
        <div class="bordered-totals">
         {if $promotioncode}
          <div class="clearfix">
           <span class="pull-left float-left">{$promotiondescription}</span>
           <span id="discount" class="pull-right float-right">{$discount}</span>
          </div>
         {/if}
         {if $taxrate}
          <div class="clearfix">
           <span class="pull-left float-left">{$taxname} (%{$taxrate+0})</span>
           <span id="taxTotal1" class="pull-right float-right">{$taxtotal}</span>
          </div>
         {/if}
         {if $taxrate2}
          <div class="clearfix">
           <span class="pull-left float-left">{$taxname2} (%{$taxrate2+0})</span>
           <span id="taxTotal2" class="pull-right float-right">{$taxtotal2}</span>
          </div>
         {/if}
        </div>
       {/if}
       <div class="recurring-totals clearfix">
        <span class="pull-left float-left">{$LANG.orderForm.totals}</span>
        <span id="recurring" class="pull-right float-right recurring-charges">
         <span id="recurringMonthly" {if !$totalrecurringmonthly}style="display:none;" {/if}>
          <span class="cost">{$totalrecurringmonthly}</span> {$LANG.orderpaymenttermmonthly}<br />
         </span>
         <span id="recurringQuarterly" {if !$totalrecurringquarterly}style="display:none;" {/if}>
          <span class="cost">{$totalrecurringquarterly}</span> {$LANG.orderpaymenttermquarterly}<br />
         </span>
         <span id="recurringSemiAnnually" {if !$totalrecurringsemiannually}style="display:none;" {/if}>
          <span class="cost">{$totalrecurringsemiannually}</span> {$LANG.orderpaymenttermsemiannually}<br />
         </span>
         <span id="recurringAnnually" {if !$totalrecurringannually}style="display:none;" {/if}>
          <span class="cost">{$totalrecurringannually}</span> {$LANG.orderpaymenttermannually}<br />
         </span>
         <span id="recurringBiennially" {if !$totalrecurringbiennially}style="display:none;" {/if}>
          <span class="cost">{$totalrecurringbiennially}</span> {$LANG.orderpaymenttermbiennially}<br />
         </span>
         <span id="recurringTriennially" {if !$totalrecurringtriennially}style="display:none;" {/if}>
          <span class="cost">{$totalrecurringtriennially}</span> {$LANG.orderpaymenttermtriennially}<br />
         </span>
        </span>
       </div>

       <div class="total-due-today total-due-today-padded">
        <span id="totalDueToday" class="amt">{$total}</span>
        <span>{$LANG.ordertotalduetoday}</span>
       </div>

       <div class="express-checkout-buttons">
        {foreach $expressCheckoutButtons as $checkoutButton}
         {$checkoutButton}
         <div class="separator">
          - {$LANG.or|strtoupper} -
         </div>
        {/foreach}
       </div>

       <div class="text-right">
        <a href="{$WEB_ROOT}/sepet/odeme"
         class="btn btn-success btn-lg btn-checkout{if $cartitems == 0} disabled{/if}" id="checkout">
         {$LANG.orderForm.checkout}
         <i class="fas fa-arrow-right"></i>
        </a><br />
        <a href="{$WEB_ROOT}/cart.php" class="btn btn-link btn-continue-shopping" id="continueShopping">
         {$LANG.orderForm.continueShopping}
        </a>
       </div>

      </div>
     </div>
    </div>
   </div>
  </div>
 </div>

 <form method="post" action="{$WEB_ROOT}/cart.php">
  <input type="hidden" name="a" value="remove" />
  <input type="hidden" name="r" value="" id="inputRemoveItemType" />
  <input type="hidden" name="i" value="" id="inputRemoveItemRef" />
  <input type="hidden" name="rt" value="" id="inputRemoveItemRenewalType">
  <div class="modal fade modal-remove-item" id="modalRemoveItem" tabindex="-1" role="dialog">
   <div class="modal-dialog" role="document">
    <div class="modal-content">
     <div class="modal-body">
      <button type="button" class="close" data-dismiss="modal" aria-label="Kapat">
       <span aria-hidden="true">&times;</span>
      </button>
      <span class="ixir-remove-icon" aria-hidden="true"><i class="fas fa-trash-alt"></i></span>
      <h4 class="modal-title">Emin misiniz?</h4>
      <p class="ixir-remove-copy">Seçtiğiniz ürün / hizmet sepetinizden tamamen silinecek. Devam etmek istiyor musunuz?
      </p>
     </div>
     <div class="modal-footer justify-content-center">
      <button type="button" class="btn btn-default" data-dismiss="modal">İptal Et</button>
      <button type="submit" class="btn btn-primary">Evet, Sil</button>
     </div>
    </div>
   </div>
  </div>
 </form>

 <form method="post" action="{$WEB_ROOT}/cart.php">
  <input type="hidden" name="a" value="empty" />
  <div class="modal fade modal-remove-item" id="modalEmptyCart" tabindex="-1" role="dialog">
   <div class="modal-dialog" role="document">
    <div class="modal-content">
     <div class="modal-body">
      <button type="button" class="close" data-dismiss="modal" aria-label="Kapat">
       <span aria-hidden="true">&times;</span>
      </button>
      <span class="ixir-remove-icon" aria-hidden="true"><i class="fas fa-trash-alt"></i></span>
      <h4 class="modal-title">Emin misiniz?</h4>
      <p class="ixir-remove-copy">Sepetinizdeki tüm ürün ve hizmetler tamamen silinecek. Devam etmek istiyor musunuz?</p>
     </div>
     <div class="modal-footer justify-content-center">
      <button type="button" class="btn btn-default" data-dismiss="modal">İptal Et</button>
      <button type="submit" class="btn btn-primary">Evet, Sil</button>
     </div>
    </div>
   </div>
  </div>
 </form>
</div>
{include file="orderforms/standard_cart/recommendations-modal.tpl"}
{/if}