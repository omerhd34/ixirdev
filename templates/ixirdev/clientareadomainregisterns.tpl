{include file="$template/components/clientarea/domain-open.tpl" ixirDomTab="action=domainregisterns"}

{if $result}
 {include file="$template/includes/alert.tpl" type="warning" msg=$result}
{/if}
{include file="$template/components/clientarea/domain-hosts.tpl" ixirHostLocked=false}

{include file="$template/components/clientarea/domain-close.tpl"}
