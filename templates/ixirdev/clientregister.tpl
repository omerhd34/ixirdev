{if $loggedin}
 {if $ixirAuthReturnUrl}
  {assign var="ixirLoggedInRedirect" value=$ixirAuthReturnUrl}
 {else}
  {assign var="ixirLoggedInRedirect" value="{$WEB_ROOT}/musteri-paneli"}
 {/if}
 <div class="alert alert-success text-center">
  Giriş başarılı. Yönlendiriliyorsunuz...
 </div>
 <script>
  window.location.replace({if $ixirLoggedInRedirect}"{$ixirLoggedInRedirect|escape:'javascript'}"{else}"{$WEB_ROOT}/musteri-paneli"{/if});
 </script>
{else}
 {assign var="ixirAuthMode" value="login"}
 {if $errormessage || $smarty.get.panel eq "kayit" || $smarty.get.panel eq "register"}
  {assign var="ixirAuthMode" value="register"}
 {elseif $smarty.get.panel eq "sifre" || $smarty.get.panel eq "forgot" || $smarty.get.panel eq "reset"}
  {assign var="ixirAuthMode" value="reset"}
 {/if}
 {include file="$template/includes/auth-split.tpl" ixirAuthMode=$ixirAuthMode}
{/if}