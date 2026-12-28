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
    <h2 class="ixp-kb-heading">{if $ixirKbAll.active}Tüm Makaleler{else}En Çok Görüntülenen Makaleler{/if}</h2>
    {if $ixirKbAll.active && $ixirKbAllList}
     {include file="$template/components/knowledge/articles.tpl" ixirKbList=$ixirKbAllList ixirKbExcerpt=true}
    {elseif $kbmostviews && !$ixirKbAll.active}
     {include file="$template/components/knowledge/articles.tpl" ixirKbList=$kbmostviews ixirKbExcerpt=true}
    {else}
     <div class="ixp-card"><p class="ixp-empty">{$LANG.knowledgebasenoarticles}</p></div>
    {/if}
   </div>
  </div>
 </div>
 </div>
 </div>
</div>
