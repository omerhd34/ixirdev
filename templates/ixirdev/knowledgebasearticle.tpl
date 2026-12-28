<div class="ixp" id="bilgi-bankasi">
 {if $loggedin}
  {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="knowledge"}
 {else}
  <div class="ixp-sheet ixp-tk-guest">
  <div class="ixp-wrap">
 {/if}

 <div class="ixp-main">
  {include file="$template/components/knowledge/search.tpl"}

  <div class="ixp-kb-layout">
   {include file="$template/components/knowledge/sidebar.tpl"}

   <div class="ixp-kb-body">
    {assign var="ixirKbId" value=$kbarticle.id}
    <article class="ixp-card ixp-ann-view ixp-kb-article">
     <div class="ixp-kb-article-head">
      <div>
       {if $ixirKbCurrent}
        <a class="ixp-kb-crumb" href="{routePath('knowledgebase-category-view', $ixirKbCurrent.id, $ixirKbCurrent.urlfriendlyname)}"><i class="far fa-folder-open" aria-hidden="true"></i> {$ixirKbCurrent.name|escape:'html':'UTF-8':false}</a>
       {/if}
       <h1>{$kbarticle.title}</h1>
      </div>
      <button type="button" class="ixp-btn ixp-btn--ghost ixp-kb-print" onclick="window.print()"><i class="fas fa-print" aria-hidden="true"></i> Yazdır</button>
     </div>
     <div class="ixp-kb-meta">
      {if isset($ixirKbViews.$ixirKbId)}
       <span><i class="fas fa-eye" aria-hidden="true"></i> {$ixirKbViews.$ixirKbId} görüntülenme</span>
      {/if}
      <span><i class="fas fa-thumbs-up" aria-hidden="true"></i> {$kbarticle.useful} kişi faydalı buldu</span>
      {if $kbarticle.tags}
       <span><i class="fas fa-tag" aria-hidden="true"></i> {$kbarticle.tags}</span>
      {/if}
      {if $kbarticle.editLink}
       <a class="ixp-kb-edit" href="{$kbarticle.editLink}"><i class="fas fa-pencil-alt" aria-hidden="true"></i> {$LANG.edit}</a>
      {/if}
     </div>

     <div class="ixp-ann-text">{$kbarticle.text}</div>

     <form class="ixp-kb-rate" method="post" action="{routePath('knowledgebase-article-view', $kbarticle.id, $kbarticle.urlfriendlytitle|regex_replace:'/^[.]+/':'')}">
      <input type="hidden" name="useful" value="vote">
      {if $kbarticle.voted}
       <p role="status"><i class="fas fa-check-circle" aria-hidden="true"></i> Oyunuz için teşekkür ederiz.</p>
      {else}
       <p>{$LANG.knowledgebasehelpful}</p>
       <div>
        <button type="submit" name="vote" value="yes" class="ixp-btn ixp-btn--soft-green"><i class="fas fa-thumbs-up" aria-hidden="true"></i> {$LANG.knowledgebaseyes}</button>
        <button type="submit" name="vote" value="no" class="ixp-btn ixp-btn--ghost"><i class="fas fa-thumbs-down" aria-hidden="true"></i> {$LANG.knowledgebaseno}</button>
       </div>
      {/if}
     </form>
    </article>

    {if $kbarticles}
     <section class="ixp-kb-related">
      <h2 class="ixp-kb-heading">İlgili Makaleler</h2>
      {include file="$template/components/knowledge/articles.tpl" ixirKbList=$kbarticles ixirKbExcerpt=false}
     </section>
    {/if}
   </div>
  </div>
 </div>
 </div>
 </div>
</div>
