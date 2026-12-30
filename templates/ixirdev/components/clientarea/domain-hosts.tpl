{assign var="ixirHostDomain" value=$ixirDomainInfo.name|default:$domain}
{assign var="ixirHostForms" value=[
 ['sub' => 'register', 'icon' => 'fas fa-plus-circle', 'title' => 'Yeni Nameserver Kaydı Oluştur', 'button' => 'fas fa-plus-circle', 'fields' => ['ipaddress' => $LANG.domainregisternsip]],
 ['sub' => 'modify', 'icon' => 'far fa-edit', 'title' => 'Nameserver IP Adresini Güncelle', 'button' => 'fas fa-save', 'fields' => ['currentipaddress' => $LANG.domainregisternscurrentip, 'newipaddress' => $LANG.domainregisternsnewip]],
 ['sub' => 'delete', 'icon' => 'far fa-trash-alt', 'title' => 'Nameserver Kaydını Sil', 'button' => 'far fa-trash-alt', 'fields' => []]
]}
{if $ixirHostLocked}
 <div class="alert alert-warning ixp-dd-renew-info">
  <i class="fas fa-lock" aria-hidden="true"></i>
  <span>{if $systemStatus != 'Active'}Bu bölüm alan adınız aktif olunca açılacak. Alan adınızın şu anki durumu: {$status}.{else}Bu alan adı için özel nameserver şu anda oluşturulamıyor.{/if}</span>
 </div>
{/if}
<div class="alert alert-info ixp-dd-renew-info">
 <i class="fas fa-info-circle" aria-hidden="true"></i>
 <span>Burada kendi alan adınız için özel isim sunucuları oluşturabilir ve yönetebilirsiniz (NS1.alanadiniz.com, NS2.alanadiniz.com gibi).</span>
</div>
{foreach $ixirHostForms as $ixirHostForm}
 <section class="ixp-card" aria-labelledby="ixpHost-{$ixirHostForm.sub}">
  <header class="ixp-card-head">
   <h2 id="ixpHost-{$ixirHostForm.sub}"><i class="{$ixirHostForm.icon}" aria-hidden="true"></i> {$ixirHostForm.title}</h2>
  </header>
  <form class="ixp-dd-body" method="post" action="{$smarty.server.PHP_SELF}?action=domainregisterns">
   <fieldset class="ixp-dd-ns-set"{if $ixirHostLocked} disabled{/if}>
    <input type="hidden" name="sub" value="{$ixirHostForm.sub}">
    <input type="hidden" name="domainid" value="{$domainid}">
    <div class="ixp-dd-host-row">
     <label for="ixpHostNs-{$ixirHostForm.sub}">{$LANG.domainregisternsns}</label>
     <div class="ixp-dd-suffix"><input type="text" class="ixp-input" id="ixpHostNs-{$ixirHostForm.sub}" name="ns" placeholder="ns1" autocomplete="off" autocapitalize="none" spellcheck="false" required><span>.{$ixirHostDomain|escape:'html':'UTF-8':false}</span></div>
    </div>
    {if $ixirHostForm.fields}
     <div class="ixp-dd-host-row{if $ixirHostForm.fields|count > 1} ixp-dd-host-row--pair{/if}">
      {foreach $ixirHostForm.fields as $ixirHostField => $ixirHostLabel}
       <label for="ixpHost-{$ixirHostField}">{$ixirHostLabel}</label>
       <input type="text" class="ixp-input" id="ixpHost-{$ixirHostField}" name="{$ixirHostField}" placeholder="123.456.789.0" autocomplete="off" spellcheck="false" required>
      {/foreach}
     </div>
    {/if}
    <div class="ixp-dd-ns-actions">
     <button type="submit" class="ixp-btn {if $ixirHostForm.sub == 'delete'}ixp-btn--red{else}ixp-btn--blue{/if}"><i class="{$ixirHostForm.button}" aria-hidden="true"></i> {if $ixirHostForm.sub == 'delete'}Nameserver'ı Sil{else}{$LANG.clientareasavechanges}{/if}</button>
    </div>
   </fieldset>
  </form>
 </section>
{/foreach}
