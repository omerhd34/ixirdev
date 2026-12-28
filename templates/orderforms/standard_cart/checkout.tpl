<script>
 var statesTab = 10;
 var stateNotRequired = true;
</script>
{include file="orderforms/standard_cart/common.tpl"}
<script type="text/javascript" src="{$BASE_PATH_JS}/StatesDropdown.js"></script>
<script type="text/javascript" src="{$BASE_PATH_JS}/PasswordStrength.js"></script>
<script>
 window.langPasswordStrength = "{$LANG.pwstrength}";
 window.langPasswordWeak = "{$LANG.pwstrengthweak}";
 window.langPasswordModerate = "{$LANG.pwstrengthmoderate}";
 window.langPasswordStrong = "{$LANG.pwstrengthstrong}";
</script>

<div id="order-standard_cart" class="ixir-checkout">

 {if $errormessage|strip_tags|trim}
  <div class="alert alert-danger checkout-error-feedback ixir-checkout-alert" role="alert">
   <p>{$LANG.orderForm.correctErrors}:</p>
   <ul>{$errormessage}</ul>
  </div>
 {/if}

 <form method="post" action="{$WEB_ROOT}/cart.php?a=checkout" name="orderfrm" id="frmCheckout" class="ixir-checkout-form">
  <input type="hidden" name="checkout" value="true" />
  <input type="hidden" name="submit" value="true" />
  {if $csrfToken}<input type="hidden" name="token" value="{$csrfToken}" />{elseif $token}<input type="hidden" name="token" value="{$token}" />{/if}
  <input type="hidden" name="custtype" id="inputCustType" value="{if $loggedin}existing{else}{$custtype}{/if}" />

  <div class="ixir-checkout-layout">
   <div class="ixir-checkout-main">

    {if $loggedin && $selectedAccountId}
     <input type="hidden" name="account_id" value="{$selectedAccountId}" />
    {/if}

    <div id="containerExistingUserSignin" class="w-hidden"></div>
    <div id="containerNewUserSignup" class="w-hidden">
     <input type="hidden" name="firstname" id="inputFirstName" value="{$clientsdetails.firstname}">
     <input type="hidden" name="lastname" id="inputLastName" value="{$clientsdetails.lastname}">
     <input type="hidden" name="email" id="inputEmail" value="{$clientsdetails.email}">
     <input type="hidden" name="phonenumber" id="inputPhone" value="{$clientsdetails.phonenumber}">
     <input type="hidden" name="companyname" id="inputCompanyName" value="{$clientsdetails.companyname}">
     <input type="hidden" name="address1" id="inputAddress1" value="{$clientsdetails.address1}">
     <input type="hidden" name="address2" id="inputAddress2" value="{$clientsdetails.address2}">
     <input type="hidden" name="city" id="inputCity" value="{$clientsdetails.city}">
     <input type="hidden" name="state" id="inputState" value="{$clientsdetails.state}">
     <input type="hidden" name="postcode" id="inputPostcode" value="{$clientsdetails.postcode}">
     <input type="hidden" name="country" id="inputCountry" value="{if $country}{$country}{else}{$defaultcountry}{/if}">
     {if $showTaxIdField}
      <input type="hidden" name="tax_id" id="inputTaxId" value="{$clientsdetails.tax_id}">
     {/if}
    </div>

    {if $domainsinorder}
     <input type="hidden" name="contact" id="inputDomainContact" value="" />
    {/if}

    {if $hookOutput}
     {foreach $hookOutput as $output}
      <div class="ixir-checkout-hook">{$output}</div>
     {/foreach}
    {/if}

    {if $captcha && $captcha->isEnabled() && $captcha->isEnabledForForm($captchaForm)}
     <section class="ixir-checkout-card">
      {if !$captcha->isInvisible()}
       <h2 class="ixir-checkout-card-title">{$LANG.captchatitle}</h2>
      {/if}
      <div class="ixir-checkout-captcha">
       {include file="$template/includes/captcha.tpl"}
      </div>
     </section>
    {/if}

    <section class="ixir-checkout-card ixir-checkout-pay">
     <header class="ixir-checkout-pay-head">
      <h1>Ödeme Detayları</h1>
      <p>Tercih ettiğiniz ödeme yöntemini seçin.</p>
     </header>

     {if $canUseCreditOnCheckout}
      <div id="applyCreditContainer" class="apply-credit-container ixir-checkout-credit" data-apply-credit="{$applyCredit}">
       <p>{lang key='cart.availableCreditBalance' amount=$creditBalance}</p>
       <label class="radio">
        <input id="useCreditOnCheckout" type="radio" name="applycredit" value="1"{if $applyCredit} checked{/if} class="no-icheck">
        <span id="spanFullCredit">
         {lang key='cart.applyCreditAmountNoFurtherPayment' amount=$total}
        </span>
        <span id="spanUseCredit" class="w-hidden">
         {lang key='cart.applyCreditAmount' amount=$creditBalance}
        </span>
       </label>
       <label class="radio">
        <input id="skipCreditOnCheckout" type="radio" name="applycredit" value="0"{if !$applyCredit} checked{/if} class="no-icheck">
        {lang key='cart.applyCreditSkip' amount=$creditBalance}
       </label>
      </div>
     {else}
      <div id="applyCreditContainer" class="apply-credit-container w-hidden" data-apply-credit="0"></div>
     {/if}

     {if !$inExpressCheckout}
      {if $ixirCheckoutGateways}{assign var=ixirPayGateways value=$ixirCheckoutGateways}{elseif $gateways}{assign var=ixirPayGateways value=$gateways}{else}{assign var=ixirPayGateways value=[]}{/if}
      {assign var=ixirPayIsCc value=false}
      {if $selectedgatewaytype eq 'CC'}{assign var=ixirPayIsCc value=true}{/if}

      <div class="ixir-checkout-paybox">
       <div id="paymentGatewaysContainer" class="ixir-checkout-gateways form-group">
        <div class="ixir-checkout-tabs" role="tablist">
         {foreach $ixirPayGateways as $gateway}
          {assign var=ixirKind value=$gateway.ixir_kind|default:''}
          {if $ixirKind eq ''}
           {if $gateway.sysname eq 'banktransfer' || $gateway.sysname eq 'mailin' || $gateway.payment_type eq 'Invoicing' || $gateway.payment_type eq 'MailIn'}
            {assign var=ixirKind value='bank'}
           {elseif $gateway.type eq 'CC' || $gateway.payment_type eq 'CreditCard' || $gateway.payment_type eq 'RemoteCreditCard' || $gateway.sysname eq 'garantibank' || $gateway.sysname eq 'finansbank' || $gateway.sysname eq 'stripe' || $gateway.sysname eq 'offlinecc' || $gateway.sysname eq 'acceptjs'}
            {assign var=ixirKind value='cc'}
           {else}
            {assign var=ixirKind value='other'}
           {/if}
          {/if}
          {if $ixirKind eq 'bank'}
           {assign var=ixirTabLabel value='Banka Havalesi / EFT'}
          {elseif $ixirKind eq 'cc'}
           {assign var=ixirTabLabel value='Kredi Kartı'}
          {else}
           {assign var=ixirTabLabel value=$gateway.name}
          {/if}
          <label class="ixir-checkout-tab{if $selectedgateway eq $gateway.sysname} is-active{/if}{if $ixirKind eq 'cc'} is-cc{elseif $ixirKind eq 'bank'} is-bank{/if}" data-gateway="{$gateway.sysname}" data-payment-type="{$gateway.payment_type}" data-ixir-kind="{$ixirKind}">
           <input type="radio"
            name="paymentmethod"
            value="{$gateway.sysname}"
            data-payment-type="{$gateway.payment_type}"
            data-show-local="{$gateway.show_local_cards}"
            data-remote-inputs="{$gateway.uses_remote_inputs}"
            data-ixir-kind="{$ixirKind}"
            class="payment-methods no-icheck{if $ixirKind eq 'cc' || $gateway.type eq 'CC'} is-credit-card{/if}"
            {if $selectedgateway eq $gateway.sysname} checked{/if}
           />
           <span class="ixir-checkout-tab-icon" aria-hidden="true">
            {if $ixirKind eq 'cc'}<i class="fas fa-credit-card"></i>{else}<i class="fas fa-university"></i>{/if}
           </span>
           <span class="ixir-checkout-tab-text">{$ixirTabLabel}</span>
          </label>
         {foreachelse}
          <label class="ixir-checkout-tab is-active is-bank" data-gateway="banktransfer" data-payment-type="Invoicing" data-ixir-kind="bank">
           <input type="radio" name="paymentmethod" value="banktransfer" data-payment-type="Invoicing" data-ixir-kind="bank" class="payment-methods no-icheck" checked />
           <span class="ixir-checkout-tab-icon" aria-hidden="true"><i class="fas fa-university"></i></span>
           <span class="ixir-checkout-tab-text">Banka Havalesi / EFT</span>
          </label>
          <label class="ixir-checkout-tab is-cc" data-gateway="garantibank" data-payment-type="CreditCard" data-ixir-kind="cc">
           <input type="radio" name="paymentmethod" value="garantibank" data-payment-type="CreditCard" data-ixir-kind="cc" class="payment-methods no-icheck is-credit-card" />
           <span class="ixir-checkout-tab-icon" aria-hidden="true"><i class="fas fa-credit-card"></i></span>
           <span class="ixir-checkout-tab-text">Kredi Kartı</span>
          </label>
         {/foreach}
        </div>
       </div>

       <div class="ixir-checkout-paybody">
        <div class="alert alert-danger text-center gateway-errors w-hidden"></div>

        <div class="ixir-checkout-panel ixir-checkout-bank" id="ixirBankPanel"{if $ixirPayIsCc} hidden{/if}>
         <div class="ixir-checkout-bank-holder">
          <span class="ixir-checkout-bank-label">Hesap Sahibi</span>
          <strong>Eurota Internet Services Ltd.</strong>
         </div>

         <article class="ixir-checkout-bank-card is-selected">
          <div class="ixir-checkout-bank-card-top">
           <span class="ixir-checkout-bank-radio" aria-hidden="true"></span>
           <div class="ixir-checkout-bank-brand">
            <img src="{$WEB_ROOT}/templates/{$template}/img/garanti.png" alt="Garanti BBVA" width="96" height="24">
           </div>
           <span class="ixir-checkout-bank-currency">TL</span>
          </div>
          <div class="ixir-checkout-iban" data-iban="TR64 0006 2001 4450 0006 2989 93">
           <div class="ixir-checkout-iban-meta">
            <span class="ixir-checkout-iban-label">IBAN</span>
            <span class="ixir-checkout-iban-value">TR64 0006 2001 4450 0006 2989 93</span>
           </div>
           <button type="button" class="ixir-checkout-copy" aria-label="IBAN kopyala" title="Kopyala">
            <i class="far fa-copy" aria-hidden="true"></i>
            <span>Kopyala</span>
           </button>
          </div>
         </article>
        </div>

        <div class="ixir-checkout-panel ixir-checkout-cc-shell" id="ixirCcPanel"{if !$ixirPayIsCc} hidden{/if}>
         <div class="ixir-checkout-cc-hero">
          <div class="ixir-checkout-cc-visual" aria-hidden="true">
           <img src="{$WEB_ROOT}/templates/{$template}/img/credit-card.png" alt="" width="360" height="228">
          </div>
          <div class="ixir-checkout-cc-copy">
           <span class="ixir-checkout-cc-badge"><i class="fas fa-shield-alt" aria-hidden="true"></i> 3D Secure</span>
           <h3>Kredi kartı ile güvenli ödeme</h3>
           <p>Siparişinizi tamamlamak ve kredi kartınızla <strong>güvenli ödeme</strong> yapmak için bu bölümden devam edebilirsiniz.</p>
          </div>
         </div>

         <div id="paymentGatewayInput"></div>

         <div class="cc-input-container ixir-checkout-cc-fields" id="creditCardInputFields">
          {if $client}
           <div id="existingCardsContainer" class="existing-cc-grid">
            {include file="orderforms/standard_cart/includes/existing-paymethods.tpl"}
           </div>
          {/if}
          <div class="row cvv-input" id="existingCardInfo">
           <div class="col-lg-3 col-sm-4">
            <div class="form-group prepend-icon">
             <label for="inputCardCVV2" class="field-icon">
              <i class="fas fa-barcode"></i>
             </label>
             <div class="input-group">
              <input type="tel" name="cccvv" id="inputCardCVV2" class="field form-control" placeholder="{$LANG.creditcardcvvnumbershort}" autocomplete="cc-cvc">
              <span class="input-group-btn input-group-append">
               <button type="button" class="btn btn-default" data-toggle="popover" data-placement="bottom" data-content="<img src='{$BASE_PATH_IMG}/ccv.gif' width='210' />">?</button>
              </span>
             </div>
             <span class="field-error-msg">{lang key="paymentMethodsManage.cvcNumberNotValid"}</span>
            </div>
           </div>
          </div>

          <ul class="ixir-checkout-cc-new">
           <li>
            <label class="radio-inline">
             <input type="radio" name="ccinfo" value="new" id="new" checked="checked" />
             {lang key='creditcardenternewcard'}
            </label>
           </li>
          </ul>

          <div class="row" id="newCardInfo">
           <div id="cardNumberContainer" class="col-sm-6 new-card-container">
            <div class="form-group prepend-icon">
             <label for="inputCardNumber" class="field-icon"><i class="fas fa-credit-card"></i></label>
             <input type="tel" name="ccnumber" id="inputCardNumber" class="field form-control cc-number-field" placeholder="{$LANG.orderForm.cardNumber}" autocomplete="cc-number" data-message-unsupported="{lang key='paymentMethodsManage.unsupportedCardType'}" data-message-invalid="{lang key='paymentMethodsManage.cardNumberNotValid'}" data-supported-cards="{$supportedCardTypes}" />
             <span class="field-error-msg"></span>
            </div>
           </div>
           <div class="col-sm-3 new-card-container">
            <div class="form-group prepend-icon">
             <label for="inputCardExpiry" class="field-icon"><i class="fas fa-calendar-alt"></i></label>
             <input type="tel" name="ccexpirydate" id="inputCardExpiry" class="field form-control" placeholder="MM / YY{if $showccissuestart} ({$LANG.creditcardcardexpires}){/if}" autocomplete="cc-exp">
             <span class="field-error-msg">{lang key="paymentMethodsManage.expiryDateNotValid"}</span>
            </div>
           </div>
           <div class="col-sm-3" id="cvv-field-container">
            <div class="form-group prepend-icon">
             <label for="inputCardCVV" class="field-icon"><i class="fas fa-barcode"></i></label>
             <div class="input-group">
              <input type="tel" name="cccvv" id="inputCardCVV" class="field form-control" placeholder="{$LANG.creditcardcvvnumbershort}" autocomplete="cc-cvc">
              <span class="input-group-btn input-group-append">
               <button type="button" class="btn btn-default" data-toggle="popover" data-placement="bottom" data-content="<img src='{$BASE_PATH_IMG}/ccv.gif' width='210' />">?</button>
              </span>
             </div>
             <span class="field-error-msg">{lang key="paymentMethodsManage.cvcNumberNotValid"}</span>
            </div>
           </div>
           {if $showccissuestart}
            <div class="col-sm-3 col-sm-offset-6 new-card-container offset-sm-6">
             <div class="form-group prepend-icon">
              <label for="inputCardStart" class="field-icon"><i class="far fa-calendar-check"></i></label>
              <input type="tel" name="ccstartdate" id="inputCardStart" class="field form-control" placeholder="MM / YY ({$LANG.creditcardcardstart})" autocomplete="cc-exp">
             </div>
            </div>
            <div class="col-sm-3 new-card-container">
             <div class="form-group prepend-icon">
              <label for="inputCardIssue" class="field-icon"><i class="fas fa-asterisk"></i></label>
              <input type="tel" name="ccissuenum" id="inputCardIssue" class="field form-control" placeholder="{$LANG.creditcardcardissuenum}">
             </div>
            </div>
           {/if}
          </div>
          <div id="newCardSaveSettings">
           <div class="row form-group new-card-container">
            <div id="inputDescriptionContainer" class="col-md-6">
             <div class="prepend-icon">
              <label for="inputDescription" class="field-icon"><i class="fas fa-pencil"></i></label>
              <input type="text" class="field form-control" id="inputDescription" name="ccdescription" autocomplete="off" value="" placeholder="{$LANG.paymentMethods.descriptionInput} {$LANG.paymentMethodsManage.optional}" />
             </div>
            </div>
            {if $allowClientsToRemoveCards}
             <div id="inputNoStoreContainer" class="col-md-6" style="line-height: 32px;">
              <input type="hidden" name="nostore" value="1">
              <input type="checkbox" class="toggle-switch-success no-icheck" data-size="mini" checked="checked" name="nostore" id="inputNoStore" value="0" data-on-text="{lang key='yes'}" data-off-text="{lang key='no'}">
              <label for="inputNoStore" class="checkbox-inline no-padding">&nbsp;&nbsp;{$LANG.creditCardStore}</label>
             </div>
            {/if}
           </div>
          </div>
         </div>
        </div>
       </div>
      </div>
     {else}
      {if $expressCheckoutOutput}
       {$expressCheckoutOutput}
      {else}
       <p class="ixir-checkout-express">{lang key='paymentPreApproved' gateway=$expressCheckoutGateway}</p>
      {/if}
     {/if}


     {if $showMarketingEmailOptIn}
      <div class="marketing-email-optin ixir-checkout-marketing">
       <h4 class="font-size-18">{lang key='emailMarketing.joinOurMailingList'}</h4>
       <p>{$marketingEmailOptInMessage}</p>
       <input type="checkbox" name="marketingoptin" value="1"{if $marketingEmailOptIn} checked{/if} class="no-icheck toggle-switch-success" data-size="small" data-on-text="{lang key='yes'}" data-off-text="{lang key='no'}">
      </div>
     {/if}

     {if $accepttos}
      <label class="ixir-checkout-tos">
       <input type="checkbox" name="accepttos" id="accepttos" />
       <span>{$LANG.ordertosagreement} <a href="{$tosurl}" target="_blank" rel="noopener">{$LANG.ordertos}</a></span>
      </label>
     {/if}
    </section>
   </div>

   <aside class="ixir-checkout-aside" aria-label="Sipariş özeti">
    <div class="ixir-checkout-summary">
     <h2>Sipariş Özeti</h2>
     {assign var=ixirDomainHosts value=$ixirDomainHosts|default:[]}
     <ul class="ixir-checkout-lines">
      {foreach $products as $num => $product}
       {if $product.ixirPlanLabel && $product.ixirProductLabel}
        {assign var="ixirCheckoutProductName" value="`$product.ixirPlanLabel` `$product.ixirProductLabel`"}
       {elseif $product.ixirPlanLabel}
        {assign var="ixirCheckoutProductName" value=$product.ixirPlanLabel}
       {else}
        {assign var="ixirCheckoutProductName" value=$product.productinfo.name}
       {/if}

       {assign var="ixirHasExtras" value=false}
       {if $product.addons}{assign var="ixirHasExtras" value=true}{/if}
       {foreach $domains as $dnum => $domain}
        {if isset($ixirDomainHosts[$dnum]) && $ixirDomainHosts[$dnum] == $num}
         {assign var="ixirHasExtras" value=true}
        {/if}
       {/foreach}

       <li class="ixir-checkout-product-block{if $ixirHasExtras} is-collapsed{/if}">
        {if $ixirHasExtras}
         <button type="button" class="ixir-checkout-product-toggle" aria-expanded="false" aria-controls="ixirCheckoutExtras{$num}">
          <i class="fas fa-chevron-right ixir-checkout-product-chevron" aria-hidden="true"></i>
          <span class="ixir-checkout-line-main">
           <strong>{$ixirCheckoutProductName}</strong>
           {if $product.productinfo.groupname && !$product.ixirProductLabel}
            <small>{$product.productinfo.groupname}</small>
           {elseif $product.ixirProductLabel && !($product.ixirPlanLabel && $product.ixirProductLabel)}
            <small>{$product.ixirProductLabel}</small>
           {/if}
          </span>
          <span class="ixir-checkout-line-price">{$product.pricing.totalTodayExcludingTaxSetup}</span>
         </button>
         <div class="ixir-checkout-extras" id="ixirCheckoutExtras{$num}" hidden>
          <div class="ixir-checkout-addons-head">Domain &amp; Eklentiler</div>
          <ul class="ixir-checkout-addons">
           {foreach $domains as $dnum => $domain}
            {if isset($ixirDomainHosts[$dnum]) && $ixirDomainHosts[$dnum] == $num}
             <li>
              <span class="ixir-checkout-addon-name">{$domain.domain}{if $domain.type eq "transfer"} <em>(Transfer)</em>{/if}</span>
              <span class="ixir-checkout-line-price">{$domain.price}</span>
             </li>
            {/if}
           {/foreach}
           {foreach $product.addons as $addon}
            <li>
             <span class="ixir-checkout-addon-name">{$addon.name}</span>
             <span class="ixir-checkout-line-price">{$addon.totaltoday}</span>
            </li>
           {/foreach}
          </ul>
         </div>
        {else}
         <div class="ixir-checkout-product-row">
          <div class="ixir-checkout-line-main">
           <strong>{$ixirCheckoutProductName}</strong>
           {if $product.productinfo.groupname && !$product.ixirProductLabel}
            <small>{$product.productinfo.groupname}</small>
           {elseif $product.ixirProductLabel && !($product.ixirPlanLabel && $product.ixirProductLabel)}
            <small>{$product.ixirProductLabel}</small>
           {/if}
          </div>
          <span class="ixir-checkout-line-price">{$product.pricing.totalTodayExcludingTaxSetup}</span>
         </div>
        {/if}
       </li>
      {/foreach}

      {assign var="ixirHasStandaloneDomains" value=false}
      {foreach $domains as $dnum => $domain}
       {if !isset($ixirDomainHosts[$dnum])}{assign var="ixirHasStandaloneDomains" value=true}{/if}
      {/foreach}
      {if $ixirHasStandaloneDomains || $addons || (isset($renewalsByType.domains) && $renewalsByType.domains)}
       <li class="is-addons-group is-collapsed">
        <button type="button" class="ixir-checkout-product-toggle is-standalone" aria-expanded="false" aria-controls="ixirCheckoutExtrasStandalone">
         <i class="fas fa-chevron-right ixir-checkout-product-chevron" aria-hidden="true"></i>
         <span class="ixir-checkout-line-main">
          <strong>Domain &amp; Eklentiler</strong>
         </span>
        </button>
        <div class="ixir-checkout-extras" id="ixirCheckoutExtrasStandalone" hidden>
         <ul class="ixir-checkout-addons">
          {foreach $domains as $dnum => $domain}
           {if !isset($ixirDomainHosts[$dnum])}
            <li>
             <span class="ixir-checkout-addon-name">{$domain.domain}{if $domain.type eq "transfer"} <em>(Transfer)</em>{/if}</span>
             <span class="ixir-checkout-line-price">{$domain.price}</span>
            </li>
           {/if}
          {/foreach}
          {if isset($renewalsByType.domains) && $renewalsByType.domains}
           {foreach $renewalsByType.domains as $domainId => $renewal}
            <li>
             <span class="ixir-checkout-addon-name">{$renewal.domain} <em>(Yenileme)</em></span>
             <span class="ixir-checkout-line-price">{$renewal.price}</span>
            </li>
           {/foreach}
          {/if}
          {foreach $addons as $anum => $addon}
           <li>
            <span class="ixir-checkout-addon-name">{$addon.name}{if $addon.domainname} — {$addon.domainname}{/if}</span>
            <span class="ixir-checkout-line-price">{$addon.totaltoday}</span>
           </li>
          {/foreach}
         </ul>
        </div>
       </li>
      {/if}
     </ul>

     <div class="ixir-checkout-summary-rows">
      <div><span>Ara Toplam</span><span>{$subtotal}</span></div>
      {if $promotioncode}
       <div><span>İndirim</span><span>{$discount}</span></div>
      {/if}
      {if $taxrate || $taxtotal}
       <div><span>Vergi</span><span>{$taxtotal}</span></div>
      {/if}
      {if $taxrate2}
       <div><span>Vergi</span><span>{$taxtotal2}</span></div>
      {/if}
      <div class="is-grand"><span>Toplam Tutar</span><span id="totalCartPrice">{$total}</span></div>
     </div>

     <button type="submit" class="ixir-checkout-summary-cta disable-on-click spinner-on-click{if $captcha}{$captcha->getButtonClass($captchaForm)}{/if}" {if $cartitems==0}disabled="disabled"{/if}>
      <span>Siparişi Tamamla</span>
      <i class="fas fa-arrow-right" aria-hidden="true"></i>
     </button>

     <a class="ixir-checkout-back" href="{$WEB_ROOT}/sepet">
      <i class="fas fa-arrow-left" aria-hidden="true"></i>
      <span>Sepete dön</span>
     </a>
    </div>
   </aside>
  </div>
 </form>
</div>

<script type="text/javascript" src="{$BASE_PATH_JS}/jquery.payment.js"></script>
<script>
 var hideCvcOnCheckoutForExistingCard = '{if $canUseCreditOnCheckout && $applyCredit}1{else}0{/if}';
</script>
{include file="orderforms/standard_cart/recommendations-modal.tpl"}

<script>
{literal}
(function () {
  function selectedGateway() {
    return document.querySelector('#paymentGatewaysContainer input.payment-methods:checked');
  }

  function gatewayKind(input) {
    if (!input) return 'bank';
    var kind = (input.getAttribute('data-ixir-kind') || '').toLowerCase();
    if (kind === 'cc' || kind === 'bank') return kind;
    var sys = (input.value || '').toLowerCase();
    var type = (input.getAttribute('data-payment-type') || '').toLowerCase();
    if (sys === 'banktransfer' || sys === 'mailin' || type === 'invoicing' || type === 'mailin') {
      return 'bank';
    }
    if (
      input.classList.contains('is-credit-card') ||
      type === 'creditcard' ||
      type === 'remotecreditcard' ||
      type === 'cc' ||
      sys.indexOf('garanti') !== -1 ||
      sys.indexOf('finans') !== -1 ||
      sys.indexOf('stripe') !== -1 ||
      sys === 'offlinecc' ||
      sys === 'acceptjs'
    ) {
      return 'cc';
    }
    return 'bank';
  }

  function setCcFieldsEnabled(enabled) {
    var root = document.getElementById('ixirCcPanel');
    if (!root) return;
    root.querySelectorAll('input, select, textarea').forEach(function (el) {
      if (enabled) {
        el.removeAttribute('disabled');
      } else {
        el.setAttribute('disabled', 'disabled');
      }
    });
  }

  function syncPanels() {
    var gateways = document.getElementById('paymentGatewaysContainer');
    if (gateways) {
      gateways.style.display = '';
      gateways.classList.remove('w-hidden');
      gateways.style.visibility = 'visible';
      gateways.style.height = 'auto';
      gateways.style.opacity = '1';
    }
    var input = selectedGateway();
    if (!input) {
      input = document.querySelector('#paymentGatewaysContainer input.payment-methods');
      if (input && !input.checked) {
        input.checked = true;
      }
    }
    var kind = gatewayKind(input);
    var showBank = kind !== 'cc';
    var bank = document.getElementById('ixirBankPanel');
    var cc = document.getElementById('ixirCcPanel');
    var fields = document.getElementById('creditCardInputFields');
    var pay = document.querySelector('.ixir-checkout-pay');
    document.querySelectorAll('.ixir-checkout-tab').forEach(function (tab) {
      var radio = tab.querySelector('input.payment-methods');
      tab.classList.toggle('is-active', !!(radio && radio.checked));
    });
    if (bank) {
      bank.hidden = !showBank;
      bank.style.display = showBank ? '' : 'none';
    }
    if (cc) {
      cc.hidden = showBank;
      cc.style.display = showBank ? 'none' : '';
    }
    if (fields) {
      if (showBank) {
        fields.classList.add('w-hidden');
      } else {
        fields.classList.remove('w-hidden');
      }
    }
    setCcFieldsEnabled(!showBank);
    if (pay) {
      pay.classList.toggle('is-bank', showBank);
      pay.classList.toggle('is-cc', !showBank);
      pay.classList.toggle('is-remote-cc', !showBank);
    }
  }

  document.addEventListener('submit', function (e) {
    var form = e.target;
    if (!form || form.id !== 'frmCheckout') return;
    var input = selectedGateway();
    if (!input) {
      input = document.querySelector('#paymentGatewaysContainer input.payment-methods');
      if (input) input.checked = true;
    }
    if (gatewayKind(input) !== 'cc') {
      setCcFieldsEnabled(false);
    }
  }, true);

  document.addEventListener('change', function (e) {
    if (e.target && e.target.matches('#paymentGatewaysContainer input.payment-methods')) {
      syncPanels();
      if (window.jQuery) {
        jQuery(e.target).trigger('ifChecked');
      }
    }
  });

  document.addEventListener('click', function (e) {
    var toggle = e.target.closest('.ixir-checkout-product-toggle');
    if (toggle) {
      e.preventDefault();
      var block = toggle.closest('.ixir-checkout-product-block, .is-addons-group');
      var extras = block ? block.querySelector('.ixir-checkout-extras') : null;
      if (!extras) return;
      var open = toggle.getAttribute('aria-expanded') === 'true';
      toggle.setAttribute('aria-expanded', open ? 'false' : 'true');
      if (block) {
        block.classList.toggle('is-collapsed', open);
        block.classList.toggle('is-open', !open);
      }
      extras.hidden = open;
      return;
    }
    var tab = e.target.closest('.ixir-checkout-tab');
    if (tab) {
      var radio = tab.querySelector('input.payment-methods');
      if (radio && !radio.checked) {
        radio.checked = true;
        radio.dispatchEvent(new Event('change', { bubbles: true }));
      }
      syncPanels();
      return;
    }
    var btn = e.target.closest('.ixir-checkout-copy');
    if (!btn) return;
    e.preventDefault();
    var wrap = btn.closest('[data-iban]');
    var iban = wrap ? (wrap.getAttribute('data-iban') || '').replace(/\s+/g, '') : '';
    if (!iban || !navigator.clipboard) return;
    navigator.clipboard.writeText(iban).then(function () {
      btn.classList.add('is-copied');
      setTimeout(function () { btn.classList.remove('is-copied'); }, 1600);
    }).catch(function () {});
  });

  function boot() {
    syncPanels();
    window.setTimeout(syncPanels, 50);
    window.setTimeout(syncPanels, 400);
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', boot);
  } else {
    boot();
  }
  window.addEventListener('load', syncPanels);
})();
{/literal}
</script>
