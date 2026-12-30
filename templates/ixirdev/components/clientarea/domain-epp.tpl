{if $ixirEppLocked}{assign var="ixirEppState" value="locked"}{elseif $error}{assign var="ixirEppState" value="error"}{elseif $eppcode}{assign var="ixirEppState" value="ready"}{else}{assign var="ixirEppState" value="mailed"}{/if}
{assign var="ixirEppSteps" value=[
 ['title' => 'Alan adı kilidi kaldırma', 'text' => 'Eğer henüz yapmadıysanız, <strong>Registrar Kilidi</strong> bölümünden alan adı <strong>kilidini kaldırın</strong>.'],
 ['title' => 'EPP Kodu kullanımı', 'text' => 'Transfer etmek istediğiniz kayıt firmasının web sitesine gidin ve <strong>transfer sürecini başlatın</strong>. İstendiğinde <strong>EPP kodunuzu</strong> girin.'],
 ['title' => 'E-posta onayı', 'text' => 'Alan adı yöneticisi e-posta adresinize bir <strong>onay bağlantısı</strong> gönderilecektir. Transferi tamamlamak için bu bağlantıya tıklayın.']
]}
<section class="ixp-card" aria-labelledby="ixpDdEpp">
 <header class="ixp-card-head">
  <h2 id="ixpDdEpp"><i class="fas fa-key" aria-hidden="true"></i> Transfer Kodu (EPP)</h2>
 </header>
 <div class="ixp-dd-body ixp-dd-epp">
  {if $ixirEppState == 'locked'}
   <div class="alert alert-warning ixp-dd-renew-info">
    <i class="fas fa-lock" aria-hidden="true"></i>
    <span>{if $systemStatus != 'Active'}Bu bölüm alan adınız aktif olunca açılacak. Alan adınızın şu anki durumu: {$status}.{else}Bu alan adının EPP kodu şu anda buradan alınamıyor.{/if}</span>
   </div>
  {elseif $ixirEppState == 'error'}
   {include file="$template/includes/alert.tpl" type="error" msg=$LANG.domaingeteppcodefailure|cat:" $error"}
  {/if}
  <p class="ixp-dd-epp-lead"><strong>EPP Kodu</strong>, bir alan adını <strong>sadece sahibinin</strong> transfer edebilmesi için geliştirilmiş <strong>güvenlik amaçlı bir tür şifredir</strong>. Bir alan adını bir alan adı sağlayıcısından diğerine taşımak için <strong>bu kod gereklidir</strong>.{if $ixirEppState == 'ready'} Aşağıdaki transfer kodunu alan adınızı transfer etmek istediğiniz firmaya verebilirsiniz.{/if}</p>
  {if $ixirEppState != 'error'}
   <div class="ixp-dd-epp-box is-{$ixirEppState}">
    {if $ixirEppState == 'ready'}
     <h3><i class="far fa-check-circle" aria-hidden="true"></i> EPP Kodunuz Hazır</h3>
     <div class="ixp-dd-epp-code">
      <code id="ixpEppCode">{$eppcode|escape:'html':'UTF-8':false}</code>
      <button type="button" class="ixp-btn ixp-btn--green" id="ixpEppCopy"><i class="far fa-copy" aria-hidden="true"></i> <span aria-live="polite">Kopyala</span></button>
     </div>
     <p>Bu kod, alan adınızı başka bir sağlayıcıya transfer etmeniz için gereklidir.</p>
    {elseif $ixirEppState == 'mailed'}
     <h3><i class="far fa-envelope" aria-hidden="true"></i> EPP Kodunuz E-posta ile Gönderildi</h3>
     <p>{$LANG.domaingeteppcodeemailconfirmation}</p>
    {else}
     <h3><i class="fas fa-lock" aria-hidden="true"></i> EPP Kodu Görüntülenemiyor</h3>
     <p>Kodunuz alınabilir olduğunda burada görünecek.</p>
    {/if}
   </div>
  {/if}
  <h3 class="ixp-dd-epp-title">Alan Adı Transfer Adımları</h3>
  <ol class="ixp-dd-epp-steps">
   {foreach $ixirEppSteps as $ixirEppStep}
    <li>
     <span aria-hidden="true">{$ixirEppStep@iteration}</span>
     <div>
      <h4>{$ixirEppStep.title}</h4>
      <p>{$ixirEppStep.text}</p>
     </div>
    </li>
   {/foreach}
  </ol>
 </div>
</section>
