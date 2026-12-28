<div class="ixp-kb-grid">
 {foreach $ixirKbList as $ixirKbItem}
  {assign var="ixirKbItemId" value=$ixirKbItem.id}
  <article class="ixp-card ixp-kb-card">
   <div class="ixp-kb-card-top">
    <span class="ixp-sec-icon is-blue"><i class="fas fa-file-alt" aria-hidden="true"></i></span>
    <h3><a href="{routePath('knowledgebase-article-view', $ixirKbItem.id, $ixirKbItem.urlfriendlytitle|regex_replace:'/^[.]+/':'')}">{$ixirKbItem.title}</a></h3>
   </div>
   {if $ixirKbExcerpt && $ixirKbItem.article}
    <p class="ixp-kb-excerpt">{$ixirKbItem.article|strip_tags|truncate:260:"..."}</p>
   {/if}
   {if isset($ixirKbViews.$ixirKbItemId) || $ixirKbItem.editLink}
    <div class="ixp-kb-meta">
     {if isset($ixirKbViews.$ixirKbItemId)}
      <span><i class="fas fa-eye" aria-hidden="true"></i> {$ixirKbViews.$ixirKbItemId} görüntülenme</span>
     {/if}
     {if $ixirKbItem.editLink}
      <a class="ixp-kb-edit" href="{$ixirKbItem.editLink}"><i class="fas fa-pencil-alt" aria-hidden="true"></i> {$LANG.edit}</a>
     {/if}
    </div>
   {/if}
  </article>
 {/foreach}
</div>
