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
    {if $ixirKbSubs}
     <nav class="ixp-kb-tabs" aria-label="{$ixirKbRoot.name|escape:'html':'UTF-8':false} alt kategorileri">
      <a href="{routePath('knowledgebase-category-view', $ixirKbRoot.id, $ixirKbRoot.urlfriendlyname)}"
       {if $ixirKbRoot.id == $ixirKbCurrent.id} class="is-active" aria-current="page"{/if}>Tümü <b>{$ixirKbRoot.numarticles}</b></a>
      {foreach $ixirKbSubs as $ixirKbSub}
       <a href="{routePath('knowledgebase-category-view', $ixirKbSub.id, $ixirKbSub.urlfriendlyname)}"
        {if $ixirKbSub.active} class="is-active" aria-current="page"{/if}>{$ixirKbSub.name|escape:'html':'UTF-8':false} <b>{$ixirKbSub.numarticles}</b></a>
      {/foreach}
     </nav>
    {/if}

    <div class="ixp-kb-title">
     <h1 class="ixp-kb-heading">
      {if $tag}
       “{$tag|escape:'html':'UTF-8':false}” etiketli makaleler
      {elseif $searchterm}
       “{$searchterm|escape:'html':'UTF-8':false}” için arama sonuçları
      {elseif $ixirKbCurrent}
       {if $ixirKbRoot && $ixirKbRoot.id != $ixirKbCurrent.id}{$ixirKbRoot.name|escape:'html':'UTF-8':false} / {/if}{$ixirKbCurrent.name|escape:'html':'UTF-8':false}
      {else}
       Makaleler
      {/if}
     </h1>
     {if $kbcurrentcat.editLink}
      <a class="ixp-btn ixp-btn--ghost" href="{$kbcurrentcat.editLink}"><i class="fas fa-pencil-alt" aria-hidden="true"></i> {$LANG.edit}</a>
     {/if}
    </div>

    {if $kbcats && !$ixirKbSubs}
     <div class="ixp-kb-subcats">
      {foreach $kbcats as $kbcat}
       <div class="ixp-card ixp-kb-subcat">
        <i class="far fa-folder-open" aria-hidden="true"></i>
        <div>
         <a href="{routePath('knowledgebase-category-view', $kbcat.id, $kbcat.urlfriendlyname)}">{$kbcat.name}</a>
         {if $kbcat.description}<p>{$kbcat.description}</p>{/if}
         {if $kbcat.editLink}
          <a class="ixp-kb-edit" href="{$kbcat.editLink}"><i class="fas fa-pencil-alt" aria-hidden="true"></i> {$LANG.edit}</a>
         {/if}
        </div>
        <b>{$kbcat.numarticles}</b>
       </div>
      {/foreach}
     </div>
    {/if}

    {if $kbarticles}
     {include file="$template/components/knowledge/articles.tpl" ixirKbList=$kbarticles ixirKbExcerpt=true}
    {elseif !$kbcats || $ixirKbSubs}
     <div class="ixp-card"><p class="ixp-empty">{if $searchterm}Aramanızla eşleşen makale bulunamadı. Farklı bir kelime deneyin veya bir kategori seçin.{else}{$LANG.knowledgebasenoarticles}{/if}</p></div>
    {/if}
   </div>
  </div>
 </div>
 </div>
 </div>
</div>
