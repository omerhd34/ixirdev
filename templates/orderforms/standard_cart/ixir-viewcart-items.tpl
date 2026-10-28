{assign var=ixirDomainHosts value=$ixirDomainHosts|default:[]}
{assign var=ixirConfigureUrls value=$ixirCartConfigureUrls|default:[]}
{assign var=ixirTopCount value=$ixirCartTopCount|default:$cartitems}

<div class="view-cart-items-header" style="display:none" aria-hidden="true"></div>
<div class="view-cart-items" data-ixir-table="1"{if $cartitems == 0} data-ixir-empty="1"{/if}>

 {if $cartitems == 0}
  <div class="view-cart-empty">
   <span class="ixir-empty-icon" aria-hidden="true"><i class="fas fa-shopping-cart"></i></span>
   {$LANG.cartempty}
  </div>
 {else}
  <div class="ixir-cart-head">
   <span>Ürün/Seçenek</span>
   <span>Açıklama</span>
   <span>Kayıt Periyodu</span>
   <span>Birim Fiyat (₺)</span>
   <span>Toplam Fiyat (₺)</span>
   <span></span>
  </div>

  {foreach $products as $num => $product}
   {assign var=ixirProductDomain value=$product.domain|default:''}
   {assign var=ixirHasExtras value=false}
   {if $product.addons}{assign var=ixirHasExtras value=true}{/if}
   {foreach $domains as $dnum => $domain}
    {if isset($ixirDomainHosts[$dnum]) && $ixirDomainHosts[$dnum] == $num}
     {assign var=ixirHasExtras value=true}
    {/if}
   {/foreach}
   {assign var=ixirExtrasLabel value='Domain & Eklenti'}
   {assign var=ixirAddonOnlyCount value=0}
   {if $product.addons}{assign var=ixirAddonOnlyCount value=$product.addons|@count}{/if}
   {assign var=ixirHasDomainExtra value=false}
   {foreach $domains as $dnum => $domain}
    {if isset($ixirDomainHosts[$dnum]) && $ixirDomainHosts[$dnum] == $num}
     {assign var=ixirHasDomainExtra value=true}
    {/if}
   {/foreach}
   {if $ixirHasDomainExtra && $ixirAddonOnlyCount}
    {assign var=ixirExtrasLabel value='Domain & Eklenti'}
   {elseif $ixirHasDomainExtra}
    {assign var=ixirExtrasLabel value='Domain'}
   {elseif $ixirAddonOnlyCount == 1}
    {assign var=ixirExtrasLabel value='1 eklenti'}
   {elseif $ixirAddonOnlyCount > 1}
    {assign var=ixirExtrasLabel value="`$ixirAddonOnlyCount` eklenti"}
   {/if}
   {assign var=ixirPlanName value=$product.ixirPlanLabel|default:$product.productinfo.name}
   {assign var=ixirProductDesc value=$product.ixirProductLabel|default:$product.productinfo.groupname|default:'Hosting'}
   {assign var=ixirPrice value=$product.ixirPlainPrice|default:$product.pricing.totalTodayExcludingTaxSetup}
   {assign var=ixirCycle value=$product.ixirCycleLabel|default:$product.billingcyclefriendly}
   {assign var=ixirConfigurePath value=''}
   {if isset($ixirConfigureUrls[$num])}
    {assign var=ixirConfigurePath value=$ixirConfigureUrls[$num]}
   {elseif isset($ixirConfigureUrls[$num|cat:''])}
    {assign var=ixirConfigurePath value=$ixirConfigureUrls[$num|cat:'']}
   {/if}

   <div class="item ixir-cart-row{if $ixirHasExtras} has-addons addons-collapsed{/if}"
    data-cart-index="{$num}"
    {if $ixirProductDomain} data-ixir-domain="{$ixirProductDomain|lower|escape}"{/if}>
    <div class="ixir-cart-main">
     <div class="ixir-cart-product">
      <div class="ixir-cart-product-copy">
       <div class="ixir-cart-name">
        <div>{$ixirPlanName|escape}</div>
        {if $showqtyoptions && $product.allowqty}
         <div class="item-qty">
          <input type="number" name="qty[{$num}]" value="{$product.qty}" class="form-control text-center" min="0" />
          <button type="submit" class="btn btn-xs">{$LANG.orderForm.update}</button>
         </div>
        {/if}
        {if $ixirHasExtras}
         <button type="button" class="ixir-cart-addons-toggle" aria-expanded="false" aria-label="Detayları göster" title="Detayları göster">
          <span class="ixir-cart-addons-count">{$ixirExtrasLabel|escape}</span>
          <i class="fas fa-chevron-down" aria-hidden="true"></i>
         </button>
        {/if}
       </div>
      </div>
     </div>
     <div class="ixir-cart-desc">
      {$ixirProductDesc|escape}{if $product.configoptions}{foreach $product.configoptions as $configoption} · {$configoption.name|escape}: {if $configoption.type eq 1 || $configoption.type eq 2}{$configoption.option|escape}{elseif $configoption.type eq 3}{if $configoption.qty}{$configoption.option|escape}{else}{$LANG.no}{/if}{elseif $configoption.type eq 4}{$configoption.qty} x {$configoption.option|escape}{/if}{/foreach}{/if}
     </div>
     <div class="ixir-cart-cycle">{$ixirCycle|escape}</div>
     <div class="ixir-cart-price">{$ixirPrice|escape}</div>
     <div class="ixir-cart-total">{$ixirPrice|escape}</div>
     <div class="ixir-cart-actions">
      <button type="button" class="ixir-cart-remove" onclick="removeItem('p','{$num}')" aria-label="Kaldır">
       <i class="fas fa-trash-alt" aria-hidden="true"></i>
      </button>
      {if $ixirConfigurePath}
       <a class="ixir-cart-pay" href="{if $ixirConfigurePath|substr:0:1 == '/'}{$WEB_ROOT}{$ixirConfigurePath}{else}{$WEB_ROOT}/{$ixirConfigurePath}{/if}" aria-label="Ürün yapılandırmasını düzenle" title="Yapılandırmayı düzenle">
        <i class="fas fa-pencil-alt" aria-hidden="true"></i>
       </a>
      {else}
       <button type="button" class="ixir-cart-pay" data-pay-kind="product" data-pay-index="{$num}" aria-label="Yalnızca bu ürünü öde" title="Yalnızca bu ürünü öde">
        <i class="fas fa-credit-card" aria-hidden="true"></i>
       </button>
      {/if}
     </div>
    </div>

    {if $ixirHasExtras}
     <div class="ixir-cart-addons" hidden>
      {foreach $domains as $dnum => $domain}
       {if isset($ixirDomainHosts[$dnum]) && $ixirDomainHosts[$dnum] == $num}
        {assign var=ixirDomainPrice value=$domain.ixirPlainPrice|default:$domain.price}
        {assign var=ixirDomainCycle value=$domain.ixirCycleLabel|default:"`$domain.regperiod` Yıllık"}
        <div class="ixir-cart-addon is-domain" data-ixir-domain="{$domain.domain|lower|escape}">
         <div class="ixir-cart-product">
          <div class="ixir-cart-product-copy">
           <div class="ixir-cart-name"><div>Domain Kaydı</div></div>
          </div>
         </div>
         <div class="ixir-cart-desc">{$domain.domain|escape}</div>
         <div class="ixir-cart-cycle">{$ixirDomainCycle|escape}</div>
         <div class="ixir-cart-price">{$ixirDomainPrice|escape}</div>
         <div class="ixir-cart-total">{$ixirDomainPrice|escape}</div>
         <div class="ixir-cart-addon-spacer" aria-hidden="true"></div>
        </div>
       {/if}
      {/foreach}

      {foreach $product.addons as $addonnum => $addon}
       {assign var=ixirAddonPrice value=$addon.ixirPlainPrice|default:$addon.totaltoday}
       {assign var=ixirAddonCycle value=$addon.ixirCycleLabel|default:$addon.billingcyclefriendly}
       <div class="ixir-cart-addon"{if !empty($addon.ixirNoScale)} data-ixir-once="1"{/if}>
        <div class="ixir-cart-product">
         <div class="ixir-cart-product-copy">
          <div class="ixir-cart-name">
           <div>{$addon.name|escape}</div>
           {if $showAddonQtyOptions && $addon.allowqty === 2}
            <div class="item-qty">
             <input type="number" name="paddonqty[{$num}][{$addonnum}]" value="{$addon.qty}" class="form-control text-center" min="0" />
             <button type="submit" class="btn btn-xs">{$LANG.orderForm.update}</button>
            </div>
           {/if}
          </div>
         </div>
        </div>
        <div class="ixir-cart-desc">Eklenti</div>
        <div class="ixir-cart-cycle"{if $addon.ixirUnitMonths} data-ixir-months="{$addon.ixirUnitMonths}"{/if}{if $addon.ixirPeriodPrice} data-ixir-period="{$addon.ixirPeriodPrice|strip_tags|escape}"{/if}{if !empty($addon.ixirNoScale)} data-ixir-once="1"{/if}>{$ixirAddonCycle|escape}</div>
        <div class="ixir-cart-price">{$ixirAddonPrice|escape}</div>
        <div class="ixir-cart-total">{$ixirAddonPrice|escape}</div>
        <div class="ixir-cart-addon-spacer" aria-hidden="true"></div>
       </div>
      {/foreach}
     </div>
    {/if}
   </div>
  {/foreach}

  {foreach $addons as $num => $addon}
   {assign var=ixirAddonPrice value=$addon.ixirPlainPrice|default:$addon.totaltoday}
   {assign var=ixirAddonCycle value=$addon.ixirCycleLabel|default:$addon.billingcyclefriendly}
   <div class="item ixir-cart-row">
    <div class="ixir-cart-main">
     <div class="ixir-cart-product">
      <div class="ixir-cart-product-copy">
       <div class="ixir-cart-name"><div>{$addon.name|escape}</div></div>
       {if $addon.productname}<div class="ixir-cart-group">{$addon.productname|escape}</div>{/if}
      </div>
     </div>
     <div class="ixir-cart-desc">Eklenti</div>
     <div class="ixir-cart-cycle">{$ixirAddonCycle|escape}</div>
     <div class="ixir-cart-price">{$ixirAddonPrice|escape}</div>
     <div class="ixir-cart-total">{$ixirAddonPrice|escape}</div>
     <div class="ixir-cart-actions">
      <button type="button" class="ixir-cart-remove" onclick="removeItem('a','{$num}')" aria-label="Kaldır">
       <i class="fas fa-trash-alt" aria-hidden="true"></i>
      </button>
     </div>
    </div>
   </div>
  {/foreach}

  {foreach $domains as $num => $domain}
   {if isset($ixirDomainHosts[$num])}{continue}{/if}
   {assign var=ixirDomainPrice value=$domain.ixirPlainPrice|default:$domain.price}
   {assign var=ixirDomainCycle value=$domain.ixirCycleLabel|default:"`$domain.regperiod` Yıllık"}
   {assign var=ixirDomainKind value=$domain.ixirKind|default:'register'}
   {assign var=ixirDomainKindLabel value=$domain.ixirKindLabel|default:'Kayıt'}
   <div class="item ixir-cart-row" data-ixir-kind="{$ixirDomainKind}"{if $domain.domain} data-ixir-domain="{$domain.domain|lower|escape}"{/if}>
    <div class="ixir-cart-main">
     <div class="ixir-cart-product">
      <div class="ixir-cart-product-copy">
       <div class="ixir-cart-name"><div>{if $ixirDomainKind == 'transfer'}{$LANG.orderdomaintransfer|escape}{else}Domain Kaydı{/if}</div></div>
       {if $domain.domain}<div class="ixir-cart-group">{$domain.domain|escape}</div>{/if}
      </div>
     </div>
     <div class="ixir-cart-desc">{$ixirDomainKindLabel|escape}</div>
     <div class="ixir-cart-cycle">{$ixirDomainCycle|escape}</div>
     <div class="ixir-cart-price">{$ixirDomainPrice|escape}</div>
     <div class="ixir-cart-total">{$ixirDomainPrice|escape}</div>
     <div class="ixir-cart-actions">
      <button type="button" class="ixir-cart-remove" onclick="removeItem('d','{$num}')" aria-label="Kaldır">
       <i class="fas fa-trash-alt" aria-hidden="true"></i>
      </button>
      <button type="button" class="ixir-cart-pay" data-pay-kind="domain" data-pay-index="{$num}" aria-label="Yalnızca bu ürünü öde" title="Yalnızca bu ürünü öde">
       <i class="fas fa-credit-card" aria-hidden="true"></i>
      </button>
     </div>
    </div>
   </div>
  {/foreach}

  {foreach $renewalsByType['services'] as $num => $service}
   <div class="item ixir-cart-row">
    <div class="ixir-cart-main">
     <div class="ixir-cart-product">
      <div class="ixir-cart-product-copy">
       <div class="ixir-cart-name"><div>{lang key='renewService.titleAltSingular'}</div></div>
       <div class="ixir-cart-group">{$service.name|escape}</div>
      </div>
     </div>
     <div class="ixir-cart-desc">{$service.domainName|escape}</div>
     <div class="ixir-cart-cycle">{$service.billingCycle|escape}</div>
     <div class="ixir-cart-price">{$service.recurringBeforeTax|escape}</div>
     <div class="ixir-cart-total">{$service.recurringBeforeTax|escape}</div>
     <div class="ixir-cart-actions">
      <button type="button" class="ixir-cart-remove" onclick="removeItem('r','{$num}','service')" aria-label="Kaldır">
       <i class="fas fa-trash-alt" aria-hidden="true"></i>
      </button>
     </div>
    </div>
   </div>
  {/foreach}

  {foreach $renewalsByType['addons'] as $num => $service}
   <div class="item ixir-cart-row">
    <div class="ixir-cart-main">
     <div class="ixir-cart-product">
      <div class="ixir-cart-product-copy">
       <div class="ixir-cart-name"><div>{lang key='renewServiceAddon.titleAltSingular'}</div></div>
       <div class="ixir-cart-group">{$service.name|escape}</div>
      </div>
     </div>
     <div class="ixir-cart-desc">{$service.domainName|escape}</div>
     <div class="ixir-cart-cycle">{$service.billingCycle|escape}</div>
     <div class="ixir-cart-price">{$service.recurringBeforeTax|escape}</div>
     <div class="ixir-cart-total">{$service.recurringBeforeTax|escape}</div>
     <div class="ixir-cart-actions">
      <button type="button" class="ixir-cart-remove" onclick="removeItem('r','{$num}','addon')" aria-label="Kaldır">
       <i class="fas fa-trash-alt" aria-hidden="true"></i>
      </button>
     </div>
    </div>
   </div>
  {/foreach}

  {foreach $renewalsByType['domains'] as $num => $domain}
   <div class="item ixir-cart-row" data-ixir-kind="renew"{if $domain.domain} data-ixir-domain="{$domain.domain|lower|escape}"{/if}>
    <div class="ixir-cart-main">
     <div class="ixir-cart-product">
      <div class="ixir-cart-product-copy">
       <div class="ixir-cart-name"><div>{$LANG.domainrenewal|escape}</div></div>
       {if $domain.domain}<div class="ixir-cart-group">{$domain.domain|escape}</div>{/if}
      </div>
     </div>
     <div class="ixir-cart-desc">Yenileme</div>
     <div class="ixir-cart-cycle">{$domain.regperiod|escape} Yıllık</div>
     <div class="ixir-cart-price">{$domain.price|escape}</div>
     <div class="ixir-cart-total">{$domain.price|escape}</div>
     <div class="ixir-cart-actions">
      <button type="button" class="ixir-cart-remove" onclick="removeItem('r','{$num}','domain')" aria-label="Kaldır">
       <i class="fas fa-trash-alt" aria-hidden="true"></i>
      </button>
     </div>
    </div>
   </div>
  {/foreach}

  {foreach $upgrades as $num => $upgrade}
   <div class="item ixir-cart-row">
    <div class="ixir-cart-main">
     <div class="ixir-cart-product">
      <div class="ixir-cart-product-copy">
       <div class="ixir-cart-name"><div>{$LANG.upgrade|escape}</div></div>
       <div class="ixir-cart-group">
        {if $upgrade->type == 'service'}
         {$upgrade->originalProduct->productGroup->name|escape} · {$upgrade->originalProduct->name|escape} => {$upgrade->newProduct->name|escape}
        {elseif $upgrade->type == 'addon'}
         {$upgrade->originalAddon->name|escape} => {$upgrade->newAddon->name|escape}
        {/if}
       </div>
      </div>
     </div>
     <div class="ixir-cart-desc">{if $upgrade->type == 'service'}{$upgrade->service->domain|escape}{/if}</div>
     <div class="ixir-cart-cycle">{$upgrade->localisedNewCycle|escape}</div>
     <div class="ixir-cart-price">{$upgrade->newRecurringAmount|escape}</div>
     <div class="ixir-cart-total">{$upgrade->newRecurringAmount|escape}</div>
     <div class="ixir-cart-actions">
      <button type="button" class="ixir-cart-remove" onclick="removeItem('u','{$num}')" aria-label="Kaldır">
       <i class="fas fa-trash-alt" aria-hidden="true"></i>
      </button>
     </div>
    </div>
   </div>
  {/foreach}
 {/if}

</div>
