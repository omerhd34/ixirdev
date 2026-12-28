<div class="ixp" id="satis-ortakligi">
 {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="affiliates"}

 <div class="ixp-main">
  {if $affiliatesystemenabled}
   <section class="ixp-card ixp-aff-join" aria-labelledby="ixirAffJoinTitle">
    <span class="ixp-sec-icon is-green"><i class="fas fa-bullhorn" aria-hidden="true"></i></span>
    <div class="ixp-sec-body">
     <h2 id="ixirAffJoinTitle">{$LANG.affiliatesignuptitle}</h2>
     <p class="ixp-sec-text">{$LANG.affiliatesignupintro}</p>
     <ul>
      <li>{$LANG.affiliatesignupinfo1}</li>
      <li>{$LANG.affiliatesignupinfo2}</li>
      <li>{$LANG.affiliatesignupinfo3}</li>
     </ul>
     <form method="post" action="{$WEB_ROOT}/affiliates.php">
      <input type="hidden" name="activate" value="true">
      <button type="submit" id="activateAffiliate" class="ixp-btn ixp-btn--green">
       <i class="fas fa-check" aria-hidden="true"></i> {$LANG.affiliatesactivate}
      </button>
     </form>
    </div>
   </section>
  {else}
   <p class="ixp-aff-note is-amber">Şu anda satış ortaklığı sistemi aktif değil.</p>
  {/if}
 </div>
 </div>
 </div>
</div>
