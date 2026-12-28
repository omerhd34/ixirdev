{assign var="ixirAy" value=['','Ocak','Şubat','Mart','Nisan','Mayıs','Haziran','Temmuz','Ağustos','Eylül','Ekim','Kasım','Aralık']}
<div class="ixp" id="duyurular">
 {if $loggedin}
  {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="support"}
 {else}
  <div class="ixp-sheet ixp-tk-guest">
  <div class="ixp-wrap">
 {/if}

 <div class="ixp-main">
  <header class="ixp-card ixp-net-intro">
   <span class="ixp-sec-icon is-blue"><i class="fas fa-bullhorn" aria-hidden="true"></i></span>
   <div>
    <h1>Duyuru ve Haberler</h1>
    <p>Hizmetlerimiz, güvenlik güncellemeleri ve fiyat değişiklikleri hakkındaki son duyurular.</p>
   </div>
  </header>

  {if $announcements}
   <div class="ixp-ann-grid">
    {foreach $announcements as $announcement}
     {assign var="ixirAnnUrl" value=routePath('announcement-view', $announcement.id, $announcement.urlfriendlytitle)}
     {assign var="ixirAnnDate" value=$carbon->createFromTimestamp($announcement.timestamp)}
     {assign var="ixirAnnMonth" value=$ixirAnnDate->format('n')}
     <article class="ixp-card ixp-ann">
      <h2><a href="{$ixirAnnUrl}">{$announcement.title}</a></h2>
      <p>{if $announcement.text|strip_tags|strlen < 350}{$announcement.text|strip_tags}{else}{$announcement.summary|strip_tags}{/if}</p>
      <footer class="ixp-ann-foot">
       <span class="ixp-ann-date"><i class="fas fa-calendar-alt" aria-hidden="true"></i>
        {$ixirAnnDate->format('j')} {$ixirAy[$ixirAnnMonth]} {$ixirAnnDate->format('Y')}</span>
       {if $announcement.editLink}
        <a class="ixp-btn ixp-btn--ghost" href="{$announcement.editLink}"><i class="fas fa-pencil-alt" aria-hidden="true"></i> {$LANG.edit}</a>
       {/if}
       <a class="ixp-btn ixp-btn--blue" href="{$ixirAnnUrl}" aria-label="{$announcement.title|strip_tags|escape:'html':'UTF-8':false}: Devamını Oku">Devamını Oku <i class="fas fa-arrow-right" aria-hidden="true"></i></a>
      </footer>
     </article>
    {/foreach}
   </div>
  {else}
   <section class="ixp-card">
    <p class="ixp-empty">Şu anda yayında duyuru bulunmuyor.</p>
   </section>
  {/if}

  {if $prevpage || $nextpage}
   <nav class="ixp-ann-pager" aria-label="Duyuru sayfaları">
    {foreach $pagination as $item}
     {if $item.disabled}
      <span class="ixp-btn ixp-btn--ghost is-off">{$item.text}</span>
     {else}
      <a class="ixp-btn {if $item.active}ixp-btn--blue{else}ixp-btn--ghost{/if}" href="{$item.link}"{if $item.active} aria-current="page"{/if}>{$item.text}</a>
     {/if}
    {/foreach}
   </nav>
  {/if}
 </div>
 </div>
 </div>
</div>
