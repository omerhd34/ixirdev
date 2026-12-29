{include file="$template/components/clientarea/domain-open.tpl" ixirDomTab="action=domainemailforwarding"}

{if $error}
 {include file="$template/includes/alert.tpl" type="error" msg=$error}
{/if}

<section class="ixp-card" aria-labelledby="ixpDdMail">
 <header class="ixp-card-head">
  <h2 id="ixpDdMail"><i class="fas fa-envelope" aria-hidden="true"></i> {$LANG.domainemailforwarding}</h2>
 </header>
 <div class="ixp-dd-body">
  <p class="ixp-dd-lead">{$LANG.domainemailforwardingdesc}</p>
  {if $external}
   <div class="ixp-dd-external">{$code}</div>
  {else}
   <form method="post" action="{$smarty.server.PHP_SELF}?action=domainemailforwarding">
    <input type="hidden" name="sub" value="save">
    <input type="hidden" name="domainid" value="{$domainid}">
    <div class="ixp-dd-table-wrap">
     <table class="ixp-dd-table">
      <thead>
       <tr>
        <th scope="col">{$LANG.domainemailforwardingprefix}</th>
        <th scope="col">{$LANG.domainemailforwardingforwardto}</th>
       </tr>
      </thead>
      <tbody>
       {foreach key=num item=emailforwarder from=$emailforwarders}
        <tr>
         <td><div class="ixp-dd-suffix"><input type="text" name="emailforwarderprefix[{$num}]" value="{$emailforwarder.prefix|escape:'html':'UTF-8':false}" class="ixp-input" aria-label="{$LANG.domainemailforwardingprefix}"><span>@{$domain}</span></div></td>
         <td><input type="text" name="emailforwarderforwardto[{$num}]" value="{$emailforwarder.forwardto|escape:'html':'UTF-8':false}" class="ixp-input" aria-label="{$LANG.domainemailforwardingforwardto}"></td>
        </tr>
       {/foreach}
       <tr>
        <td><div class="ixp-dd-suffix"><input type="text" name="emailforwarderprefixnew" class="ixp-input" placeholder="bilgi" aria-label="Yeni {$LANG.domainemailforwardingprefix}"><span>@{$domain}</span></div></td>
        <td><input type="text" name="emailforwarderforwardtonew" class="ixp-input" placeholder="ornek@eposta.com" aria-label="Yeni yönlendirme adresi"></td>
       </tr>
      </tbody>
     </table>
    </div>
    <div class="ixp-sec-actions">
     <button type="submit" class="ixp-btn ixp-btn--blue"><i class="fas fa-save" aria-hidden="true"></i> {$LANG.clientareasavechanges}</button>
     <button type="reset" class="ixp-btn ixp-btn--ghost">{$LANG.clientareacancel}</button>
    </div>
   </form>
  {/if}
 </div>
</section>

{include file="$template/components/clientarea/domain-close.tpl"}
