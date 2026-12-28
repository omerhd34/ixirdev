{assign var="ixirAy" value=['','Ocak','Şubat','Mart','Nisan','Mayıs','Haziran','Temmuz','Ağustos','Eylül','Ekim','Kasım','Aralık']}
{assign var="ixirAnnDate" value=$carbon->createFromTimestamp($timestamp)}
{assign var="ixirAnnMonth" value=$ixirAnnDate->format('n')}
<div class="ixp" id="duyuru">
 {if $loggedin}
  {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="support"}
 {else}
  <div class="ixp-sheet ixp-tk-guest">
  <div class="ixp-wrap">
 {/if}

 <div class="ixp-main">
  <div class="ixp-nv{if $ixirOtherNews} has-side{/if}">
  <article class="ixp-card ixp-nv-main">
   <header class="ixp-nv-head">
    <span class="ixp-nv-icon"><i class="fas fa-bullhorn" aria-hidden="true"></i></span>
    <div>
     <h1 class="ixp-nv-title">{$title}</h1>
     <span class="ixp-nv-date"><i class="fas fa-calendar-alt" aria-hidden="true"></i>
      {$ixirAnnDate->format('j')} {$ixirAy[$ixirAnnMonth]} {$ixirAnnDate->format('Y')}</span>
    </div>
   </header>
   <div class="ixp-nv-body">
{if $twittertweet}
    <div class="pull-right">
        <a href="https://twitter.com/share" class="twitter-share-button" data-count="vertical" data-via="{$twitterusername}">Tweet</a><script type="text/javascript" src="//platform.twitter.com/widgets.js"></script>
    </div>
{/if}
   <div class="ixp-ann-text">{$text}</div>
{if $facebookrecommend}
    {literal}
    <div id="fb-root">
    </div>
    <script>(function(d, s, id) {
        var js, fjs = d.getElementsByTagName(s)[0];
        if (d.getElementById(id)) {return;}
        js = d.createElement(s); js.id = id;
        js.src = "//connect.facebook.net/en_US/all.js#xfbml=1";
        fjs.parentNode.insertBefore(js, fjs);
        }(document, 'script', 'facebook-jssdk'));</script>
    {/literal}
    <div class="fb-like" data-href="{fqdnRoutePath('announcement-view', $id, $urlfriendlytitle)}" data-send="true" data-width="450" data-show-faces="true" data-action="recommend">
    </div>
{/if}

{if $facebookcomments}
    {literal}
    <div id="fb-root">
    </div>
    <script>(function(d, s, id) {
        var js, fjs = d.getElementsByTagName(s)[0];
        if (d.getElementById(id)) {return;}
        js = d.createElement(s); js.id = id;
        js.src = "//connect.facebook.net/en_US/all.js#xfbml=1";
        fjs.parentNode.insertBefore(js, fjs);
        }(document, 'script', 'facebook-jssdk'));</script>
    {/literal}
    <fb:comments href="{fqdnRoutePath('announcement-view', $id, $urlfriendlytitle)}" num_posts="5" width="500"></fb:comments>
{/if}
   </div>
   <footer class="ixp-ann-actions ixp-nv-foot">
    <a class="ixp-btn ixp-btn--blue" href="{routePath('announcement-index')}"><i class="fas fa-arrow-left" aria-hidden="true"></i> Tüm Duyurular</a>
    {if $editLink}
     <a class="ixp-btn ixp-btn--ghost" href="{$editLink}"><i class="fas fa-pencil-alt" aria-hidden="true"></i> {$LANG.edit}</a>
    {/if}
   </footer>
  </article>

  {if $ixirOtherNews}
   <aside class="ixp-card ixp-nv-side" aria-labelledby="ixirOtherNews">
    <h2 id="ixirOtherNews">Diğer Duyurular</h2>
    <ul>
     {foreach $ixirOtherNews as $ixirNews}
      {assign var="ixirNewsDate" value=$carbon->createFromTimestamp($ixirNews.timestamp)}
      {assign var="ixirNewsMonth" value=$ixirNewsDate->format('n')}
      <li>
       <a href="{routePath('announcement-view', $ixirNews.id, $ixirNews.urlfriendlytitle)}">
        <span>{$ixirNews.title|escape:'html':'UTF-8':false}</span>
        <small>{$ixirNewsDate->format('j')} {$ixirAy[$ixirNewsMonth]} {$ixirNewsDate->format('Y')}</small>
       </a>
      </li>
     {/foreach}
    </ul>
   </aside>
  {/if}
  </div>
 </div>
 </div>
 </div>
</div>
