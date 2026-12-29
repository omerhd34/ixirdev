{include file="$template/components/clientarea/domain-open.tpl" ixirDomTab="action=domaincontacts"}
{assign var="ixirContactLabels" value=['Registrant' => 'Alan Adı Sahibi', 'Admin' => 'İdari İletişim', 'Tech' => 'Teknik İletişim', 'Technical' => 'Teknik İletişim', 'Billing' => 'Fatura İletişimi']}

{if $successful}
    {include file="$template/includes/alert.tpl" type="success" msg=$LANG.changessavedsuccessfully}
{/if}

{if $pending}
    {include file="$template/includes/alert.tpl" type="info" msg=$pendingMessage}
{/if}

{if $domainInformation && !$pending && $domainInformation->getIsIrtpEnabled() && $domainInformation->isContactChangePending()}
    {if $domainInformation->getPendingSuspension()}
        {include file="$template/includes/alert.tpl" type="warning" msg="<strong>{$LANG.domains.verificationRequired}</strong><br>{$LANG.domains.newRegistration}"}
    {else}
        {include file="$template/includes/alert.tpl" type="info" msg="<strong>{$LANG.domains.contactChangePending}</strong><br>{$LANG.domains.contactsChanged}"}
    {/if}
{/if}

{if $error}
    {include file="$template/includes/alert.tpl" type="error" msg=$error}
{/if}

<div class="alert alert-info">{$LANG.whoisContactWarning}</div>

<form method="post" action="{$smarty.server.PHP_SELF}?action=domaincontacts" id="frmDomainContactModification" class="ixp-dd-stack">
 <input type="hidden" name="sub" value="save">
 <input type="hidden" name="domainid" value="{$domainid}">

 {foreach from=$contactdetails name=contactdetails key=contactdetail item=values}
  <section class="ixp-card" aria-label="{$ixirContactLabels[$contactdetail]|default:$contactdetail}">
   <header class="ixp-card-head">
    <h2><i class="fas fa-address-card" aria-hidden="true"></i> {$ixirContactLabels[$contactdetail]|default:$contactdetail}</h2>
   </header>
   <div class="ixp-dd-body">
    <div class="ixp-dd-choices">
     <label class="ixp-sec-choice"><input type="radio" name="wc[{$contactdetail}]" id="{$contactdetail}1" value="contact" onclick="useDefaultWhois(this.id)"> <span>{$LANG.domaincontactusexisting}</span></label>
     <label class="ixp-sec-choice"><input type="radio" name="wc[{$contactdetail}]" id="{$contactdetail}2" value="custom" onclick="useCustomWhois(this.id)" checked> <span>{$LANG.domaincontactusecustom}</span></label>
    </div>
    <div class="ixp-dd-fields">
     <div class="ixp-field is-wide">
      <label for="{$contactdetail}3">{$LANG.domaincontactchoose}</label>
      <input type="hidden" name="sel[{$contactdetail}]" value="">
      <select id="{$contactdetail}3" class="ixp-input {$contactdetail}defaultwhois" name="sel[{$contactdetail}]" disabled>
       <option value="u{$clientsdetails.userid}">{$LANG.domaincontactprimary}</option>
       {foreach key=num item=contact from=$contacts}
        <option value="c{$contact.id}">{$contact.name}</option>
       {/foreach}
      </select>
     </div>
     {foreach key=name item=value from=$values name=contactfields}
      <div class="ixp-field">
       <label for="ixpWhois{$smarty.foreach.contactdetails.index}x{$smarty.foreach.contactfields.index}">{$contactdetailstranslations[$name]|default:$name}</label>
       <input type="text" id="ixpWhois{$smarty.foreach.contactdetails.index}x{$smarty.foreach.contactfields.index}" name="contactdetails[{$contactdetail}][{$name}]" value="{$value|escape:'html':'UTF-8':false}" data-original-value="{$value|escape:'html':'UTF-8':false}" class="ixp-input {$contactdetail}customwhois{if array_key_exists($contactdetail, $irtpFields) && in_array($name, $irtpFields[$contactdetail])} irtp-field{/if}">
      </div>
     {/foreach}
    </div>
   </div>
  </section>
 {/foreach}

 {if $domainInformation && $irtpFields}
  <input id="irtpOptOut" type="hidden" name="irtpOptOut" value="0">
  <input id="irtpOptOutReason" type="hidden" name="irtpOptOutReason" value="">
 {/if}
 <div class="ixp-sec-actions">
  <button type="submit" class="ixp-btn ixp-btn--blue"><i class="fas fa-save" aria-hidden="true"></i> {$LANG.clientareasavechanges}</button>
  <button type="reset" class="ixp-btn ixp-btn--ghost">{$LANG.clientareacancel}</button>
 </div>
</form>

{include file="$template/components/clientarea/domain-close.tpl"}

{if $domainInformation && $irtpFields}
    <script type="text/javascript">
        var allowSubmit = 0;
    </script>
    <div class="modal fade" id="modalIRTPConfirmation" role="dialog" aria-labelledby="IRTPConfirmationLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content panel panel-primary">
                <div id="modalIRTPConfirmationHeading" class="modal-header panel-heading">
                    <button type="button" class="close" data-dismiss="modal">
                        <span aria-hidden="true">&times;</span>
                        <span class="sr-only">{lang key='orderForm.close'}</span>
                    </button>
                    <h4 class="modal-title" id="IRTPConfirmationLabel">{lang key='domains.importantReminder'}</h4>
                </div>
                <div id="modalIRTPConfirmationBody" class="modal-body panel-body text-center">
                    <div class="row">
                        <div class="col-sm-10 col-sm-offset-1">
                            {lang key='domains.irtpNotice'}
                        </div>
                        <div class="col-sm-12">
                            <div class="checkbox-inline">
                                <label for="modalIrtpOptOut">
                                    <input id="modalIrtpOptOut" class="checkbox" type="checkbox" value="1">
                                    {lang key='domains.optOut'}
                                </label>
                            </div>
                        </div>
                        <div class="col-sm-12">
                            <div class="row">
                                <div class="col-sm-12 text-left">
                                    <label for="modalReason">{lang key='domains.optOutReason'}</label>:
                                </div>
                                <div class="col-sm-12">
                                    <input id="modalReason" type="text" class="form-control input-600" autocomplete="off">
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div id="modalIRTPConfirmationFooter" class="modal-footer panel-footer">
                    <button type="button" id="IRTPConfirmation-Submit" class="btn btn-primary" onclick="irtpSubmit();return false;">
                        {lang key='supportticketsticketsubmit'}
                    </button>
                    <button type="button" id="IRTPConfirmation-Cancel" class="btn btn-default" data-dismiss="modal">
                        {lang key='cancel'}
                    </button>
                </div>
            </div>
        </div>
    </div>
{/if}

