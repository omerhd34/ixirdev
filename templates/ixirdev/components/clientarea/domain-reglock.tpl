{if $ixirRegLocked}{assign var="ixirRegId" value="Locked"}{assign var="ixirRegState" value="unknown"}{else}{assign var="ixirRegId" value=""}{if $lockstatus == 'locked'}{assign var="ixirRegState" value="on"}{elseif $lockstatus == 'unlocked'}{assign var="ixirRegState" value="off"}{else}{assign var="ixirRegState" value="unknown"}{/if}{/if}
<section class="ixp-card" aria-labelledby="ixpDdLock{$ixirRegId}">
 <header class="ixp-card-head">
  <h2 id="ixpDdLock{$ixirRegId}"><i class="fas fa-lock" aria-hidden="true"></i> {$LANG.domainregistrarlock}</h2>
  {if $ixirRegState != 'unknown'}
   <span class="ixp-sec-badge is-{$ixirRegState}"><i class="fas {if $ixirRegState == 'on'}fa-check-circle{else}fa-times-circle{/if}" aria-hidden="true"></i> {if $ixirRegState == 'on'}{$LANG.domainsautorenewenabled}{else}{$LANG.domainsautorenewdisabled}{/if}</span>
  {/if}
 </header>
 <div class="ixp-dd-body ixp-dd-renew">
  {if $ixirRegLocked}
   <div class="alert alert-warning ixp-dd-renew-info">
    <i class="fas fa-lock" aria-hidden="true"></i>
    <span>{if $systemStatus != 'Active'}Bu bölüm alan adınız aktif olunca açılacak. Alan adınızın şu anki durumu: {$status}.{else}Bu alan adının registrar kilidi şu anda buradan değiştirilemiyor.{/if}</span>
   </div>
  {/if}
  <div class="alert alert-info ixp-dd-renew-info">
   <i class="fas fa-info-circle" aria-hidden="true"></i>
   <span>İzniniz olmadan alan adının transfer edilmesini istemiyorsanız registrar kilidini aktif edin ve alan adınızı hırsızlığa karşı koruyun.</span>
  </div>
  <div class="ixp-dd-reglock is-{$ixirRegState}">
   <i class="fas {if $ixirRegState == 'off'}fa-lock-open{else}fa-lock{/if}" aria-hidden="true"></i>
   <p>{if $ixirRegState == 'on'}Alan adınız şu anda kilitli ve başka kayıt firmasına transfer edilemez.{elseif $ixirRegState == 'off'}Alan adınızın kilidi şu anda kapalı ve başka kayıt firmasına transfer edilebilir.{else}Registrar kilidinin durumu şu anda görüntülenemiyor.{/if}</p>
  </div>
  <form method="post" action="{$smarty.server.PHP_SELF}?action=domaindetails#transfer-kilidi">
   <input type="hidden" name="id" value="{$domainid}">
   <input type="hidden" name="sub" value="savereglock">
   {if $ixirRegState == 'on'}
    <button type="submit" class="ixp-btn ixp-btn--red"><i class="fas fa-lock-open" aria-hidden="true"></i> {$LANG.domainreglockdisable}</button>
   {else}
    <button type="submit" class="ixp-btn ixp-btn--green" name="reglock" value="1"{if $ixirRegLocked} disabled{/if}><i class="fas fa-lock" aria-hidden="true"></i> {$LANG.domainreglockenable}</button>
   {/if}
  </form>
 </div>
</section>
