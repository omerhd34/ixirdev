{assign var="ixirUnits" value=[
 'hosting' => 'Hosting, Domain, Mail, SSL Destek',
 'yonetimsiz' => 'Self / Yönetimsiz Sunucu Destek',
 'yonetim' => 'Yönetim Desteği / Managed Sunucu Destek',
 'muhasebe' => 'Muhasebe / Finans',
 'satis' => 'Satış Destek'
]}
{assign var="ixirUnitKey" value=$smarty.get.birim|default:''}
{assign var="ixirUnit" value=""}
{foreach $ixirUnits as $key => $label}
 {if $key == $ixirUnitKey}{assign var="ixirUnit" value=$label}{/if}
{/foreach}

{if $departments && count($departments) == 1 && !$ixirUnit && !$errormessage && $smarty.server.REQUEST_METHOD != 'POST'}
 {include file="$template/supportticketsubmit-stepone.tpl"}
{else}
 <div class="ixp" id="destek-formu">
  {if $loggedin}
   {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="support"}
  {else}
   <div class="ixp-sheet ixp-tk-guest">
   <div class="ixp-wrap">
  {/if}

  <div class="ixp-main">
   {if $errormessage}
    <div class="ixp-aff-note is-rose" role="alert">
     <strong>{$LANG.clientareaerrors}</strong>
     <ul>{$errormessage}</ul>
    </div>
   {/if}

   <section class="ixp-card" aria-labelledby="ixirTicketFormTitle">
    <header class="ixp-card-head">
     <h2 id="ixirTicketFormTitle"><i class="fas fa-ticket-alt" aria-hidden="true"></i> Yeni Destek Talebi</h2>
     <a class="ixp-btn ixp-btn--ghost" href="{$WEB_ROOT}/submitticket.php">
      <i class="fas fa-arrow-left" aria-hidden="true"></i> Birim Değiştir
     </a>
    </header>

    <form method="post" action="{$WEB_ROOT}/submitticket.php?step=3{if $ixirUnit}&amp;birim={$ixirUnitKey|escape:'url'}{/if}"
     enctype="multipart/form-data" class="ixp-tk-form">
     <div class="ixp-tk-fields">
      <div class="ixp-field is-half">
       <label for="inputName">{$LANG.supportticketsclientname}</label>
       <input type="text" name="name" id="inputName" value="{$name}" class="ixp-input" {if $loggedin} disabled{else}
        required{/if}>
      </div>
      <div class="ixp-field is-half">
       <label for="inputEmail">{$LANG.supportticketsclientemail}</label>
       <input type="email" name="email" id="inputEmail" value="{$email}" class="ixp-input" {if $loggedin} disabled{else}
        required{/if}>
      </div>

      <div class="ixp-field{if !$relatedservices} is-half{/if}">
       <label for="inputDepartment">{$LANG.supportticketsdepartment}</label>
       {if $ixirUnit && count($departments) == 1}
        {foreach $departments as $department}
         <input type="hidden" name="deptid" value="{$department.id}">
        {/foreach}
        <input type="text" id="inputDepartment" value="{$ixirUnit|escape}" class="ixp-input" disabled>
       {else}
        <select name="deptid" id="inputDepartment" class="ixp-input" onchange="refreshCustomFields(this)">
         {foreach $departments as $department}
          <option value="{$department.id}" {if $department.id eq $deptid} selected{/if}>{$department.name}</option>
         {/foreach}
        </select>
       {/if}
      </div>
      {if $relatedservices}
       <div class="ixp-field">
        <label for="inputRelatedService">{$LANG.relatedservice}</label>
        <select name="relatedservice" id="inputRelatedService" class="ixp-input">
         <option value="">{$LANG.none}</option>
         {foreach $relatedservices as $relatedservice}
          <option value="{$relatedservice.id}" {if $relatedservice.id eq $selectedservice} selected{/if}>
           {$relatedservice.name} ({$relatedservice.status})</option>
         {/foreach}
        </select>
       </div>
      {/if}
      <div class="ixp-field{if !$relatedservices} is-half{/if}">
       <label for="inputPriority">{$LANG.supportticketspriority}</label>
       <select name="urgency" id="inputPriority" class="ixp-input">
        <option value="High" {if $urgency eq "High"} selected{/if}>{$LANG.supportticketsticketurgencyhigh}</option>
        <option value="Medium" {if $urgency eq "Medium" || !$urgency} selected{/if}>
         {$LANG.supportticketsticketurgencymedium}</option>
        <option value="Low" {if $urgency eq "Low"} selected{/if}>{$LANG.supportticketsticketurgencylow}</option>
       </select>
      </div>

      <div class="ixp-field is-full">
       <label for="inputSubject">{$LANG.supportticketsticketsubject}</label>
       <input type="text" name="subject" id="inputSubject" class="ixp-input" required
        value="{if $subject}{$subject}{elseif $ixirUnit}[{$ixirUnit|escape}] {/if}">
      </div>
      <div class="ixp-field is-full">
       <label for="inputMessage">{$LANG.contactmessage}</label>
       <textarea name="message" id="inputMessage" rows="12" class="form-control markdown-editor"
        data-auto-save-name="client_ticket_open">{$message}</textarea>
      </div>

      <div class="ixp-field is-full">
       <label for="inputAttachments">{$LANG.supportticketsticketattachments}</label>
       <div class="ixp-tk-files">
        <div>
         <input type="file" name="attachments[]" id="inputAttachments" class="form-control">
         <div id="fileUploadsContainer"></div>
        </div>
        <button type="button" class="ixp-btn ixp-btn--ghost" onclick="extraTicketAttachment()">
         <i class="fas fa-plus" aria-hidden="true"></i> {$LANG.addmore}
        </button>
       </div>
       <p class="ixp-sec-hint">{$LANG.supportticketsallowedextensions}: {$allowedfiletypes}
        ({lang key="maxFileSize" fileSize="$uploadMaxFileSize"})</p>
      </div>

      <div id="customFieldsContainer" class="is-full">
       {include file="$template/supportticketsubmit-customfields.tpl"}
      </div>
      <div id="autoAnswerSuggestions" class="well hidden is-full"></div>
      <div class="is-full">{include file="$template/includes/captcha.tpl"}</div>
     </div>

     <div class="ixp-sec-actions">
      <input type="submit" id="openTicketSubmit" value="{$LANG.supportticketsticketsubmit}"
       class="ixp-btn ixp-btn--blue disable-on-click{if $captcha}{$captcha->getButtonClass($captchaForm)}{/if}">
      <a href="{$WEB_ROOT}/supporttickets.php" class="ixp-btn ixp-btn--ghost">{$LANG.cancel}</a>
     </div>
    </form>
   </section>
  </div>
  </div>
  </div>
 </div>

 <script>
  {literal}
   jQuery.ajaxPrefilter(function(options) {
    if (options.url.indexOf('submitticket.php') === 0) options.url = whmcsBaseUrl + '/' + options.url;
   });
  {/literal}
  {if $kbsuggestions}
   jQuery(function() { getTicketSuggestions(); });
  {/if}
 </script>
{/if}
