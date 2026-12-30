{assign var="ixirAddonNote" value='Bu hizmeti kullanmak için servisi aktif ettikten sonra İsim Sunucuları kısmından <strong>varsayılan nameserver adreslerini kullan seçeneğini seçmelisiniz</strong>, aksi takdirde çalışmayacaktır.'}
{assign var="ixirAddonRows" value=[
 ['key' => 'idprotection', 'form' => 'idprotect', 'icon' => 'fa-shield-alt', 'art' => 'fa-user-shield', 'title' => 'ID (Whois Kimlik Bilgileri) Koruma', 'text' => 'Kişisel verilerinizi önemsiyoruz, whois sorgulamalarında görünen kişisel bilgilerinizi korumak ve spam mailleri azaltmak için ID kimlik koruma özelliğini kullanabilirsiniz.', 'note' => false, 'manage' => ''],
 ['key' => 'dnsmanagement', 'form' => 'dnsmanagement', 'icon' => 'fa-cloud', 'art' => 'fa-server', 'title' => 'DNS Zone Kaydı Yönetimi', 'text' => 'Harici DNS Barındırma, alan adınıza ait dns zone tablosu yönetimi sağlar, a, mx, txt, cname gibi kayıtları girebilir, URL yönlendirme yapabilirsiniz.', 'note' => true, 'manage' => 'domaindns'],
 ['key' => 'emailforwarding', 'form' => 'emailfwd', 'icon' => 'fa-envelope', 'art' => 'fa-envelope-open-text', 'title' => 'E-Posta Yönlendirme', 'text' => 'Herhangi bir hosting hesabınız olmadan alan adınıza mail adresi tanımlayıp mevcut kullandığınız e-posta adresine yönlendirin.', 'note' => true, 'manage' => 'domainemailforwarding']
]}
{if $ixirAddonLocked}
 <div class="alert alert-warning ixp-dd-renew-info">
  <i class="fas fa-lock" aria-hidden="true"></i>
  <span>{if $systemStatus != 'Active'}Bu bölüm alan adınız aktif olunca açılacak. Alan adınızın şu anki durumu: {$status}.{else}Bu alan adı için eklentiler şu anda aktifleştirilemiyor.{/if}</span>
 </div>
{elseif !$addons.idprotection && !$addons.dnsmanagement && !$addons.emailforwarding}
 <section class="ixp-card"><p class="ixp-empty">Bu alan adı için kullanılabilir eklenti bulunmuyor.</p></section>
{/if}
{foreach $ixirAddonRows as $ixirAddonRow}
 {assign var="ixirAddonKey" value=$ixirAddonRow.key}
 {if $ixirAddonLocked || $addons.$ixirAddonKey}
  {assign var="ixirAddonOn" value=$addonstatus.$ixirAddonKey}
  <section class="ixp-card">
   <header class="ixp-card-head">
    <h2><i class="fas {$ixirAddonRow.icon}" aria-hidden="true"></i> {$ixirAddonRow.title}</h2>
    <form action="{$WEB_ROOT}/clientarea.php?action=domainaddons" method="post" class="ixp-dd-addon-form">
     <input type="hidden" name="id" value="{$domainid}">
     {if $ixirAddonOn && !$ixirAddonLocked}
      <input type="hidden" name="disable" value="{$ixirAddonRow.form}">
      {if $ixirAddonRow.manage}
       <a class="ixp-btn ixp-btn--blue" href="{$WEB_ROOT}/clientarea.php?action={$ixirAddonRow.manage}&amp;domainid={$domainid}"><i class="fas fa-cog" aria-hidden="true"></i> {$LANG.manage}</a>
      {/if}
      <button type="submit" class="ixp-btn ixp-btn--red"><i class="far fa-times-circle" aria-hidden="true"></i> Devre Dışı Bırak</button>
     {elseif !$ixirAddonOn}
      <input type="hidden" name="buy" value="{$ixirAddonRow.form}">
      <button type="submit" class="ixp-btn ixp-btn--green"{if $ixirAddonLocked} disabled{/if}><i class="fas fa-plus-circle" aria-hidden="true"></i> Hemen Aktifleştir{if !$ixirAddonLocked && $addonspricing.$ixirAddonKey} &gt; {$addonspricing.$ixirAddonKey}{/if}</button>
     {/if}
    </form>
   </header>
   <div class="ixp-dd-body ixp-dd-addon">
    <div class="ixp-dd-addon-text">
     <p>{$ixirAddonRow.text}</p>
     {if $ixirAddonRow.note}<p><strong>Dikkat:</strong> {$ixirAddonNote}</p>{/if}
    </div>
    <div class="ixp-dd-addon-state{if $ixirAddonOn} is-on{/if}">
     <i class="fas {$ixirAddonRow.art}" aria-hidden="true"></i>
     <span class="ixp-sec-badge {if $ixirAddonOn}is-on{else}is-passive{/if}">{if $ixirAddonOn}Aktif{else}Pasif{/if}</span>
    </div>
   </div>
  </section>
 {/if}
{/foreach}
