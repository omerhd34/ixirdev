{capture assign="ixirSecFlash"}{include file="$template/includes/flashmessage.tpl"}{/capture}

<div class="ixp" id="guvenlik-ayarlari">
 {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="security"}

 <div class="ixp-main">
  {if $ixirSecFlash|trim}
   <div class="ixp-flash">{$ixirSecFlash}</div>
  {/if}

  <section class="ixp-card ixp-sec" aria-labelledby="ixirSecTitle">
   <header class="ixp-card-head">
    <h2 id="ixirSecTitle"><i class="fas fa-lock" aria-hidden="true"></i> Hesap Güvenlik Ayarları</h2>
   </header>

   {if $twoFactorAuthAvailable}
    <div class="ixp-sec-block is-row">
     <span class="ixp-sec-icon is-blue"><i class="fas fa-key" aria-hidden="true"></i></span>
     <div class="ixp-sec-body">
      <div class="ixp-sec-title">
       <h3>{$LANG.twofactorauth}</h3>
       <span class="ixp-sec-badge is-on twofa-config-link disable{if !$twoFactorAuthEnabled} hidden{/if}">
        <i class="fas fa-check-circle" aria-hidden="true"></i> Şu anda açık
       </span>
       <span class="ixp-sec-badge is-off twofa-config-link enable{if $twoFactorAuthEnabled} hidden{/if}">
        <i class="fas fa-times-circle" aria-hidden="true"></i> Şu anda kapalı
       </span>
      </div>
      <p class="ixp-sec-text">Etkin olduğunda, girişte şifrenize ek olarak tek kullanımlık bir doğrulama kodu istenir.</p>
      <p class="ixp-sec-note is-amber twofa-config-link enable{if $twoFactorAuthEnabled} hidden{/if}">
       {if $twoFactorAuthRequired}
        {lang key="clientAreaSecurityTwoFactorAuthRequired"}
       {else}
        Hesap güvenliğiniz için iki aşamalı doğrulamayı etkinleştirmenizi mutlaka öneriyoruz.
       {/if}
      </p>
     </div>
     <div class="ixp-sec-actions">
      <a href="{routePath('account-security-two-factor-enable')}"
       class="ixp-btn ixp-btn--green open-modal twofa-config-link enable{if $twoFactorAuthEnabled} hidden{/if}"
       data-modal-title="{$LANG.twofaenable}" data-modal-class="twofa-setup" data-btn-submit-id="btnEnable2FA">
       <i class="fas fa-check" aria-hidden="true"></i> {$LANG.twofaenableclickhere}
      </a>
      <a href="{routePath('account-security-two-factor-disable')}"
       class="ixp-btn ixp-btn--pink open-modal twofa-config-link disable{if !$twoFactorAuthEnabled} hidden{/if}"
       data-modal-title="{$LANG.twofadisable}" data-modal-class="twofa-setup"
       data-btn-submit-label="{lang key='twofadisable'}" data-btn-submit-color="danger"
       data-btn-submit-id="btnDisable2FA">
       <i class="fas fa-times" aria-hidden="true"></i> {$LANG.twofadisableclickhere}
      </a>
     </div>
    </div>
   {/if}

   {if $ixirSecurityQuestions || $ixirSsoAvailable}
   <div class="ixp-sec-grid">
   {if $ixirSecurityQuestions}
    <div class="ixp-sec-block">
     <span class="ixp-sec-icon is-amber"><i class="fas fa-question-circle" aria-hidden="true"></i></span>
     <div class="ixp-sec-body">
      <div class="ixp-sec-title">
       <h3>Güvenlik Sorusu</h3>
      </div>
      <p class="ixp-sec-text">Güvenlik sorusu, yetkisiz şifre sıfırlama taleplerini önler ve hesabınızla ilgili değişiklik
       taleplerinde kimliğinizi doğrulamamıza yardımcı olur.</p>

      <form method="post" action="{routePath('user-security-question')}" class="ixp-sec-form" id="ixirSecQuestionForm">
       {if $user->hasSecurityQuestion()}
        <div class="ixp-field is-wide">
         <label for="inputCurrentAns">Mevcut sorunuz: {$user->getSecurityQuestion()}</label>
         <input type="password" name="currentsecurityqans" id="inputCurrentAns" class="ixp-input" autocomplete="off"
          placeholder="Mevcut yanıtınız" required>
        </div>
       {/if}
       <fieldset class="ixp-sec-choices is-wide">
        <legend>{$LANG.clientareasecurityquestion}</legend>
        <div class="ixp-sec-choice-list">
         {foreach $ixirSecurityQuestions as $question}
          <label class="ixp-sec-choice">
           <input type="radio" name="securityqid" value="{$question.id}" required{if $question@first} checked{/if}>
           <span>{$question.question|escape}</span>
          </label>
         {/foreach}
        </div>
       </fieldset>
       <div class="ixp-field">
        <label for="inputSecurityAns1">{$LANG.clientareasecurityanswer}</label>
        <input type="password" name="securityqans" id="inputSecurityAns1" class="ixp-input" autocomplete="off" required>
       </div>
       <div class="ixp-field">
        <label for="inputSecurityAns2">{$LANG.clientareasecurityconfanswer}</label>
        <input type="password" name="securityqans2" id="inputSecurityAns2" class="ixp-input" autocomplete="off" required>
       </div>
       <div class="ixp-sec-actions is-wide">
        <button type="submit" name="submit" value="1" class="ixp-btn ixp-btn--blue">{$LANG.clientareasavechanges}</button>
        <button type="reset" class="ixp-btn ixp-btn--ghost">{$LANG.cancel}</button>
       </div>
      </form>
     </div>
    </div>
   {/if}

   {if $ixirSsoAvailable}
    <div class="ixp-sec-block">
     <span class="ixp-sec-icon is-green"><i class="fas fa-sign-in-alt" aria-hidden="true"></i></span>
     <div class="ixp-sec-body">
      <div class="ixp-sec-title">
       <h3>{$LANG.sso.title}</h3>
      </div>
      <p class="ixp-sec-text">Üçüncü parti uygulamalar, tek hesap sistemiyle ek bir yetkilendirmeye ihtiyaç duymadan
       fatura hesabınıza erişebilir ve işlem yapabilir.</p>
      <form id="ixirSsoForm" class="ixp-sec-sso">
       <input type="hidden" name="token" value="{$token}">
       <input type="hidden" name="action" value="security">
       <input type="hidden" name="toggle_sso" value="1">
       <label class="ixp-switch" for="ixirAllowSso">
        <input type="checkbox" role="switch" name="allow_sso" id="ixirAllowSso" {if $ixirSsoEnabled} checked{/if}>
        <span class="ixp-switch-track" aria-hidden="true"></span>
        <span id="ixirSsoStatus" data-on="{$LANG.sso.enabled|escape}"
         data-off="{$LANG.sso.disabled|escape}">{if $ixirSsoEnabled}{$LANG.sso.enabled}{else}{$LANG.sso.disabled}{/if}</span>
       </label>
      </form>
      <p class="ixp-sec-error" id="ixirSsoError" role="alert" hidden>Ayar kaydedilemedi. Sayfayı yenileyip tekrar deneyin.</p>
      <p class="ixp-sec-hint">{$LANG.sso.disablenotice}</p>
     </div>
    </div>
   {/if}

   </div>
   {/if}

   {if $linkableProviders}
    <div class="ixp-sec-block">
     <span class="ixp-sec-icon is-blue"><i class="fas fa-link" aria-hidden="true"></i></span>
     <div class="ixp-sec-body">
      <div class="ixp-sec-title">
       <h3>{lang key='remoteAuthn.titleLinkedAccounts'}</h3>
      </div>
      {include file="$template/includes/linkedaccounts.tpl" linkContext="clientsecurity"}
      <div class="ixp-table-wrap">
       {include file="$template/includes/linkedaccounts.tpl" linkContext="linktable"}
      </div>
     </div>
    </div>
   {/if}
  </section>
 </div>
 </div>
 </div>
</div>

<script>
 {literal}
  (function() {
   var form = document.getElementById('ixirSecQuestionForm');
   if (form) {
    var first = document.getElementById('inputSecurityAns1');
    var second = document.getElementById('inputSecurityAns2');
    var check = function() {
     second.setCustomValidity(second.value && first.value !== second.value ? 'Yanıtlar birbiriyle eşleşmiyor.' : '');
    };
    first.addEventListener('input', check);
    second.addEventListener('input', check);
    form.addEventListener('reset', function() { second.setCustomValidity(''); });
   }

   var sso = document.getElementById('ixirAllowSso');
   if (!sso) return;
   var status = document.getElementById('ixirSsoStatus');
   var error = document.getElementById('ixirSsoError');
   var paint = function() {
    status.textContent = status.getAttribute(sso.checked ? 'data-on' : 'data-off');
   };
   paint();
   sso.addEventListener('change', function() {
    // Devre dışı alanlar FormData'ya girmez; veri kilitlemeden önce alınmalı.
    var body = new URLSearchParams(new FormData(document.getElementById('ixirSsoForm')));
    error.hidden = true;
    sso.disabled = true;
    paint();
    fetch(whmcsBaseUrl + '/clientarea.php', {
     method: 'POST',
     credentials: 'same-origin',
     headers: { 'X-Requested-With': 'XMLHttpRequest' },
     body: body
    }).then(function(response) {
     // Oturum düştüyse WHMCS giriş sayfasına yönlendirir.
     if (!response.ok || response.redirected) throw new Error('sso');
     // Kaydın gerçekten yazıldığı güncel sayfadan doğrulanır.
     return fetch(window.location.pathname, { credentials: 'same-origin', cache: 'no-store' });
    }).then(function(response) {
     return response.text();
    }).then(function(html) {
     var saved = new DOMParser().parseFromString(html, 'text/html').getElementById('ixirAllowSso');
     if (!saved || saved.checked !== sso.checked) throw new Error('sso');
    }).catch(function() {
     sso.checked = !sso.checked;
     paint();
     error.hidden = false;
    }).then(function() {
     sso.disabled = false;
    });
   });
  })();
 {/literal}
</script>
