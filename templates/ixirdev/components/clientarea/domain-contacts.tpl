{assign var="ixirContactLabels" value=['Registrant' => 'Alan Adı Sahibi (Registrant)', 'Admin' => 'İdari İletişim (Admin)', 'Tech' => 'Teknik İletişim (Tech)', 'Technical' => 'Teknik İletişim (Technical)', 'Billing' => 'Fatura İletişimi (Billing)']}
{if $ixirContactLocked}
 {assign var="ixirContactBlank" value=['Full Name' => '', 'Email' => '', 'Company Name' => '', 'Address 1' => '', 'Address 2' => '', 'City' => '', 'State' => '', 'Postcode' => '', 'Country' => '', 'Phone Number' => '']}
 {assign var="ixirContactSets" value=['Registrant' => $ixirContactBlank, 'Admin' => $ixirContactBlank, 'Tech' => $ixirContactBlank, 'Billing' => $ixirContactBlank]}
 <div class="alert alert-warning ixp-dd-renew-info">
  <i class="fas fa-lock" aria-hidden="true"></i>
  <span>{if $systemStatus != 'Active'}Bu bölüm alan adınız aktif olunca açılacak. Alan adınızın şu anki durumu: {$status}.{else}Bu alan adının iletişim bilgileri şu anda buradan değiştirilemiyor.{/if}</span>
 </div>
{else}
 {assign var="ixirContactSets" value=$contactdetails}
{/if}
<div class="alert alert-info ixp-dd-renew-info">
 <i class="fas fa-info-circle" aria-hidden="true"></i>
 <span>{$LANG.whoisContactWarning}</span>
</div>
<section class="ixp-card" aria-labelledby="ixpDdContacts">
 <header class="ixp-card-head">
  <h2 id="ixpDdContacts"><i class="fas fa-address-card" aria-hidden="true"></i> {$ixirDomainInfo.name|default:$domain|escape:'html':'UTF-8':false} {$LANG.domaincontactinfo}</h2>
 </header>
 <form method="post" action="{$smarty.server.PHP_SELF}?action=domaincontacts" id="frmDomainContactModification" class="ixp-dd-body">
  <div class="ixp-dd-contact-tabs" role="tablist" aria-label="{$LANG.domaincontactinfo}">
   {foreach $ixirContactSets as $contactdetail => $values}
    <button type="button" role="tab" id="ixpContactTab{$values@index}" aria-controls="ixpContact{$values@index}" aria-selected="{if $values@first}true{else}false{/if}"{if !$values@first} tabindex="-1"{/if}><i class="far fa-user-circle" aria-hidden="true"></i> <span>{$ixirContactLabels[$contactdetail]|default:$contactdetail}</span></button>
   {/foreach}
  </div>
  <fieldset class="ixp-dd-ns-set"{if $ixirContactLocked} disabled{/if}>
   <legend class="sr-only">{$LANG.domaincontactinfo}</legend>
   <input type="hidden" name="sub" value="save">
   <input type="hidden" name="domainid" value="{$domainid}">
   {foreach $ixirContactSets as $contactdetail => $values}
    {assign var="ixirContactIndex" value=$values@index}
    <div class="ixp-dd-contact" role="tabpanel" id="ixpContact{$ixirContactIndex}" aria-labelledby="ixpContactTab{$ixirContactIndex}"{if !$values@first} hidden{/if}>
     <div class="ixp-dd-ns-choices">
      <label class="ixp-sec-choice">
       <input type="radio" name="wc[{$contactdetail}]" id="{$contactdetail}1" value="contact">
       <span><strong>{$LANG.domaincontactusexisting}</strong><small>Mevcut iletişim bilgilerinizi kullanın</small></span>
      </label>
      <label class="ixp-sec-choice">
       <input type="radio" name="wc[{$contactdetail}]" id="{$contactdetail}2" value="custom" checked>
       <span><strong>{$LANG.domaincontactusecustom}</strong><small>Özel iletişim bilgileri girin</small></span>
      </label>
     </div>
     <div class="ixp-dd-contact-fields" data-contact="contact" hidden>
      <div>
       <label for="{$contactdetail}3">{$LANG.domaincontactchoose}</label>
       <input type="hidden" name="sel[{$contactdetail}]" value="">
       <select id="{$contactdetail}3" class="ixp-input {$contactdetail}defaultwhois" name="sel[{$contactdetail}]" disabled>
        <option value="u{$clientsdetails.userid}">{$LANG.domaincontactprimary}</option>
        {foreach $contacts as $contact}
         <option value="c{$contact.id}">{$contact.name}</option>
        {/foreach}
       </select>
      </div>
     </div>
     <div class="ixp-dd-contact-fields" data-contact="custom">
      {foreach $values as $name => $value}
       <div>
        <label for="ixpWhois{$ixirContactIndex}x{$value@index}">{$contactdetailstranslations[$name]|default:$LANG.domaincontactdetails[$name]|default:$name}</label>
        <input type="text" id="ixpWhois{$ixirContactIndex}x{$value@index}" name="contactdetails[{$contactdetail}][{$name}]" value="{$value|escape:'html':'UTF-8':false}" data-original-value="{$value|escape:'html':'UTF-8':false}" class="ixp-input {$contactdetail}customwhois{if $irtpFields && array_key_exists($contactdetail, $irtpFields) && in_array($name, $irtpFields[$contactdetail])} irtp-field{/if}">
       </div>
      {/foreach}
     </div>
    </div>
   {/foreach}
   {if !$ixirContactLocked && $domainInformation && $irtpFields}
    <input id="irtpOptOut" type="hidden" name="irtpOptOut" value="0">
    <input id="irtpOptOutReason" type="hidden" name="irtpOptOutReason" value="">
   {/if}
   <div class="ixp-dd-ns-actions">
    <button type="submit" class="ixp-btn ixp-btn--green"><i class="fas fa-save" aria-hidden="true"></i> {$LANG.clientareasavechanges}</button>
    <button type="reset" class="ixp-btn ixp-btn--red"><i class="fas fa-times" aria-hidden="true"></i> Değişiklikleri İptal Et</button>
   </div>
  </fieldset>
 </form>
</section>
<script>
 {literal}
 (function() {
  var form = document.getElementById('frmDomainContactModification');
  function sync() {
   form.querySelectorAll('.ixp-dd-contact').forEach(function(group) {
    var picked = group.querySelector('input[type="radio"]:checked');
    var mode = picked ? picked.value : 'custom';
    group.querySelectorAll('[data-contact]').forEach(function(box) {
     var active = box.getAttribute('data-contact') === mode;
     box.hidden = !active;
     box.querySelectorAll(box.getAttribute('data-contact') === 'custom' ? 'input, select' : 'select').forEach(function(field) { field.disabled = !active; });
    });
   });
  }
  var tabs = Array.prototype.slice.call(form.querySelectorAll('[role="tab"]'));
  function open(tab) {
   tabs.forEach(function(item) {
    var active = item === tab;
    item.setAttribute('aria-selected', active ? 'true' : 'false');
    item.tabIndex = active ? 0 : -1;
    document.getElementById(item.getAttribute('aria-controls')).hidden = !active;
   });
  }
  tabs.forEach(function(tab, index) {
   tab.addEventListener('click', function() { open(tab); });
   tab.addEventListener('keydown', function(e) {
    var step = e.key === 'ArrowRight' ? 1 : e.key === 'ArrowLeft' ? -1 : 0;
    if (!step) return;
    var next = tabs[(index + step + tabs.length) % tabs.length];
    e.preventDefault();
    open(next);
    next.focus();
   });
  });
  window.addEventListener('load', function() {
   if (!window.jQuery || !jQuery.fn.intlTelInput) return;
   form.querySelectorAll('.ixp-dd-contact').forEach(function(group) {
    var country = group.querySelector('[name$="][Country]"]');
    var phone = group.querySelector('.intl-tel-input input[name$="][Phone Number]"], .intl-tel-input input[name$="][Phone]"]');
    if (phone && phone.value === '' && (!country || country.value === '')) jQuery(phone).intlTelInput('setCountry', 'tr');
   });
  });
  form.addEventListener('change', function(e) {
   if (e.target.type === 'radio') sync();
  });
  form.addEventListener('reset', function() { setTimeout(sync, 0); });
  window.addEventListener('pageshow', sync);
  sync();
 })();
 {/literal}
</script>
