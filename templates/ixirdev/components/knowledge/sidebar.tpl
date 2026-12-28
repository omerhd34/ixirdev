{assign var="ixirKbMenu" value=$ixirKbCats}
{if !$ixirKbMenu && $templatefile == 'knowledgebase'}
 {assign var="ixirKbMenu" value=$kbcats}
{/if}
{if $ixirKbMenu}
 <aside class="ixp-kb-side">
  <details class="ixp-card ixp-kb-cats" id="ixirKbCats" open>
   <summary>
    <span>{$LANG.knowledgebasecategories}</span>
    <i class="fas fa-chevron-down" aria-hidden="true"></i>
   </summary>
   <nav aria-label="Bilgi merkezi kategorileri">
    {if $ixirKbAll}
     <a href="{$WEB_ROOT}/bilgi-bankasi"
      {if $templatefile == 'knowledgebase' && !$ixirKbAll.active} class="is-active" aria-current="page"{/if}>
      <i class="far fa-eye" aria-hidden="true"></i>
      <span>En Çok Görüntülenen</span>
     </a>
     <a href="{$WEB_ROOT}/bilgi-bankasi?tumu=1"
      {if $ixirKbAll.active} class="is-active" aria-current="page"{/if}>
      <i class="far fa-folder-open" aria-hidden="true"></i>
      <span>Tümü</span>
      <b>{$ixirKbAll.numarticles}</b>
     </a>
    {/if}
    {foreach $ixirKbMenu as $ixirKbCat}
     <a href="{routePath('knowledgebase-category-view', $ixirKbCat.id, $ixirKbCat.urlfriendlyname)}"
      {if $ixirKbCat.active} class="is-active" aria-current="true"{/if}>
      <i class="far fa-folder-open" aria-hidden="true"></i>
      <span>{$ixirKbCat.name|escape:'html':'UTF-8':false}</span>
      <b>{$ixirKbCat.numarticles}</b>
     </a>
    {/foreach}
   </nav>
  </details>
  <script>
   {literal}
    (function() {
     if (window.matchMedia('(max-width: 900px)').matches) {
      document.getElementById('ixirKbCats').removeAttribute('open');
     }
    })();
   {/literal}
  </script>
 </aside>
{/if}
