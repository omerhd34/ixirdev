{assign var="ixirDomId" value=$ixirDomainInfo.id|default:$domainid}
{assign var="ixirDomName" value=$ixirDomainInfo.name|default:$domain}
{assign var="ixirDomBase" value="`$WEB_ROOT`/clientarea.php?action=domaindetails&amp;id=`$ixirDomId`"}
<div class="ixp" id="alan-adi-yonetimi">
 {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="domains"}

 <div class="ixp-main">
  <section class="ixp-card ixp-dd-head" aria-label="Alan adı">
   <span class="ixp-dd-head-icon"><i class="fas fa-globe" aria-hidden="true"></i></span>
   <div class="ixp-dd-head-copy">
    <a class="ixp-dd-back" href="{$WEB_ROOT}/clientarea.php?action=domains"><i class="fas fa-chevron-left" aria-hidden="true"></i> Alan Adlarım</a>
    <div class="ixp-dd-head-name">
     <h2>{$ixirDomName|escape:'html':'UTF-8':false}</h2>
     {if $ixirDomainInfo.status}
      <span class="ixp-dom-status is-{$ixirDomainInfo.statusKey}">{$ixirDomainInfo.status|escape}</span>
     {/if}
     {if $ixirDomainInfo.left}
      <span class="ixp-dd-left{if $ixirDomainInfo.urgent} is-urgent{/if}"><i class="far fa-clock" aria-hidden="true"></i> {$ixirDomainInfo.left}</span>
     {/if}
    </div>
   </div>
   {if $ixirDomName}
    <a class="ixp-btn ixp-btn--ghost" href="http://{$ixirDomName|escape:'html':'UTF-8':false}" target="_blank" rel="noopener"><i class="fas fa-external-link-alt" aria-hidden="true"></i> Siteyi Görüntüle</a>
   {/if}
  </section>

  <div class="ixp-dd" id="ixpDomainPanel">
   <div class="ixp-dd-side">
   <nav class="ixp-card ixp-dd-nav" aria-label="Alan adı yönetimi">
    {assign var="ixirNavMap" value=[]}
    {assign var="ixirNavIds" value=[]}
    {assign var="ixirNavExtra" value=[]}
    {assign var="ixirNavLocked" value=[]}
    {assign var="ixirNavItems" value=[
     ['key' => 'tabOverview', 'id' => 'genel-bakis', 'icon' => 'fa-th-large', 'label' => 'Genel Bakış', 'text' => ''],
     ['key' => 'tabAutorenew', 'id' => 'otomatik-yenileme', 'icon' => 'fa-sync-alt', 'label' => 'Otomatik Yenileme', 'text' => 'Alan adınızın süresi dolmadan otomatik olarak yenilenmesini buradan açıp kapatabilirsiniz.'],
     ['key' => 'tabNameservers', 'id' => 'isim-sunuculari', 'icon' => 'fa-server', 'label' => 'İsim Sunucuları', 'text' => 'Alan adınızın hangi sunucuya yönleneceğini buradan belirleyebilirsiniz.'],
     ['key' => 'tabReglock', 'id' => 'transfer-kilidi', 'icon' => 'fa-lock', 'label' => 'Registrar Kilidi', 'text' => 'Alan adınızın izniniz olmadan başka bir firmaya taşınmasını buradan engelleyebilirsiniz.'],
     ['key' => 'tabAddons', 'id' => 'eklentiler', 'icon' => 'fa-puzzle-piece', 'label' => 'Eklentiler', 'text' => 'Whois gizliliği gibi ek hizmetleri buradan yönetebilirsiniz.'],
     ['key' => 'action=domaincontacts', 'id' => 'iletisim-bilgileri', 'icon' => 'fa-address-card', 'label' => 'İletişim Bilgileri', 'text' => 'Alan adınızın WHOIS bilgilerini buradan güncelleyebilirsiniz.'],
     ['key' => 'action=domainregisterns', 'id' => 'ozel-nameserver', 'icon' => 'fa-network-wired', 'label' => 'Özel Nameserver', 'text' => 'Alan adınıza özel nameserver adreslerini buradan oluşturabilirsiniz.'],
     ['key' => 'action=domaindns', 'id' => 'dns-yonetimi', 'icon' => 'fa-sitemap', 'label' => 'DNS Yönetimi', 'text' => 'Alan adınızın DNS kayıtlarını buradan düzenleyebilirsiniz.', 'optional' => true],
     ['key' => 'action=domainemailforwarding', 'id' => 'e-posta-yonlendirme', 'icon' => 'fa-envelope', 'label' => 'E-posta Yönlendirme', 'text' => '', 'optional' => true],
     ['key' => 'tabRelease', 'id' => 'alan-adi-tasima', 'icon' => 'fa-share-square', 'label' => 'Alan Adını Taşı', 'text' => '', 'optional' => true],
     ['key' => 'action=domaingetepp', 'id' => 'transfer-kodu', 'icon' => 'fa-key', 'label' => 'Transfer Kodu (EPP)', 'text' => 'Alan adınızı taşımak için gereken transfer kodunu buradan alabilirsiniz.']
    ]}
    {foreach $ixirNavItems as $ixirNavRow}
     {$ixirNavMap[$ixirNavRow.key] = ''}
     {$ixirNavIds[$ixirNavRow.key] = $ixirNavRow.id}
    {/foreach}
    {$ixirNavMap['tabOverview'] = "`$ixirDomBase`#genel-bakis"}
    {if $primarySidebar}
     {foreach $primarySidebar as $ixirNavPanel}
      {if $ixirNavPanel->hasChildren()}
       {foreach $ixirNavPanel->getChildren() as $ixirNavItem}
        {if $ixirNavItem->getUri() && !$ixirNavItem->isDisabled()}
         {assign var="ixirNavUri" value=$ixirNavItem->getUri()|regex_replace:'#^clientarea\.php#':"`$WEB_ROOT`/clientarea.php"}
         {assign var="ixirNavKey" value=$ixirNavUri|regex_replace:'#^.*(tab[A-Z][A-Za-z]+|action=domain[a-z]+).*$#':'$1'}
         {if isset($ixirNavMap[$ixirNavKey])}
          {assign var="ixirNavHash" value="#`$ixirNavIds[$ixirNavKey]`"}
          {$ixirNavMap[$ixirNavKey] = $ixirNavUri|regex_replace:'/#tab[A-Za-z]+$/':$ixirNavHash}
         {elseif $ixirNavKey != 'action=domaindetails' || $ixirNavUri|regex_replace:'#^.*modop=.*$#':'custom' == 'custom'}
          {$ixirNavExtra[] = ['uri' => $ixirNavUri, 'label' => $ixirNavItem->getLabel()]}
         {/if}
        {/if}
       {/foreach}
      {/if}
     {/foreach}
    {/if}
    {foreach $ixirNavItems as $ixirNavRow}
     {assign var="ixirNavUri" value=$ixirNavMap[$ixirNavRow.key]}
     {if $ixirNavUri}
      <a href="{$ixirNavUri}"{if $ixirNavRow.key == $ixirDomTab} class="is-current" aria-current="page"{/if}><i class="fas {$ixirNavRow.icon}" aria-hidden="true"></i><span>{$ixirNavRow.label}</span></a>
     {elseif !$ixirNavRow.optional}
      {$ixirNavLocked[] = $ixirNavRow}
      <a class="is-locked" href="{$ixirDomBase}#{$ixirNavRow.id}" title="Şu anda kullanılamıyor"><i class="fas {$ixirNavRow.icon}" aria-hidden="true"></i><span>{$ixirNavRow.label}</span><i class="fas fa-lock ixp-dd-nav-lock" aria-hidden="true"></i></a>
     {/if}
    {/foreach}
    {foreach $ixirNavExtra as $ixirNavRow}
     <a href="{$ixirNavRow.uri}"><i class="fas fa-cog" aria-hidden="true"></i><span>{$ixirNavRow.label}</span></a>
    {/foreach}
    {assign var="ixirNavLocked" value=$ixirNavLocked scope="parent"}
    {assign var="ixirNavMap" value=$ixirNavMap scope="parent"}
   </nav>
   {if $ixirDomTab == 'action=domainregisterns' || ($ixirDomTab == 'tabOverview' && !$ixirNavMap['action=domainregisterns'])}
    {include file="$template/components/clientarea/domain-hosts-info.tpl"}
   {/if}
   {if $ixirDomTab == 'action=domaingetepp' || ($ixirDomTab == 'tabOverview' && !$ixirNavMap['action=domaingetepp'])}
    {include file="$template/components/clientarea/domain-epp-info.tpl"}
   {/if}
   </div>
   <script>
    {literal}
    (function() {
     var nav = document.querySelector('.ixp-dd-nav');
     function center() {
      var link = nav.querySelector('.is-current');
      if (!link || nav.scrollWidth <= nav.clientWidth) return;
      nav.scrollLeft += link.getBoundingClientRect().left - nav.getBoundingClientRect().left - (nav.clientWidth - link.offsetWidth) / 2;
     }
     nav.addEventListener('ixp:current', center);
     center();
    })();
    {/literal}
   </script>

   <div class="ixp-dd-main">
