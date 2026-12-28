<section class="ixp-kb-hero" aria-label="Bilgi Merkezinde arama">
 {if $templatefile == 'knowledgebase'}
  <h1 class="ixp-kb-hero-title">Bilgi Merkezi</h1>
 {else}
  <p class="ixp-kb-hero-title"><a href="{routePath('knowledgebase-index')}">Bilgi Merkezi</a></p>
 {/if}
 <form class="ixp-kb-search" role="search" method="post" action="{routePath('knowledgebase-search')}">
  <i class="fas fa-search" aria-hidden="true"></i>
  <input type="search" id="inputKnowledgebaseSearch" name="search" value="{$searchterm|escape:'html':'UTF-8':false}"
   placeholder="{$LANG.clientHomeSearchKb}" aria-label="Bilgi Merkezinde ara" autocomplete="off" aria-describedby="ixirKbAlert" required>
  <button type="submit" id="btnKnowledgebaseSearch" class="ixp-btn ixp-btn--blue">{$LANG.search}</button>
  <div class="ixp-kb-alert" id="ixirKbAlert" role="alert" hidden>
   <i class="fas fa-exclamation" aria-hidden="true"></i>
   <span></span>
  </div>
 </form>
 <script>
  {literal}
   (function() {
    var input = document.getElementById('inputKnowledgebaseSearch');
    var box = document.getElementById('ixirKbAlert');
    var timer;
    function hide() {
     clearTimeout(timer);
     box.hidden = true;
     input.removeAttribute('aria-invalid');
    }
    function warn(event) {
     event.preventDefault();
     clearTimeout(timer);
     box.hidden = false;
     box.lastElementChild.textContent = 'Lütfen aramak istediğiniz konuyu yazın.';
     input.setAttribute('aria-invalid', 'true');
     input.focus();
     timer = setTimeout(hide, 5000);
    }
    input.addEventListener('invalid', warn);
    input.addEventListener('input', hide);
    input.addEventListener('blur', hide);
    input.form.addEventListener('submit', function(event) {
     if (!input.value.trim()) {
      warn(event);
     }
    });
   })();
  {/literal}
 </script>
</section>
