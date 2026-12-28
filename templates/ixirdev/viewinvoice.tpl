<!DOCTYPE html>
<html lang="tr">
<head>
 <meta charset="{$charset}" />
 <meta http-equiv="X-UA-Compatible" content="IE=edge">
 <meta name="viewport" content="width=device-width, initial-scale=1">
 <title>{$companyname} - {$pagetitle}</title>
 <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&amp;display=swap" rel="stylesheet">
 <link href="{assetPath file='all.min.css'}?v={$versionHash}" rel="stylesheet">
 <link href="{$WEB_ROOT}/assets/css/fontawesome-all.min.css" rel="stylesheet">
 <link href="{assetPath file='invoice.css'}?v={$versionHash}-ixir4" rel="stylesheet">
 <script>var whmcsBaseUrl = "{$WEB_ROOT}";</script>
 <script src="{assetPath file='scripts.min.js'}?v={$versionHash}"></script>
</head>
<body class="ixir-invoice-page">

{if $invalidInvoiceIdRequested}
 <div class="ixir-invoice-shell">
  <div class="ixir-invoice-alert is-danger">{$LANG.invoiceserror}</div>
  <p class="ixir-invoice-back"><a href="{$WEB_ROOT}/musteri-paneli/faturalar">{$LANG.invoicesbacktoclientarea}</a></p>
 </div>
{else}

 <div class="ixir-invoice-shell">
  <header class="ixir-invoice-topbar hidden-print">
   <a href="{$WEB_ROOT}/musteri-paneli/faturalar" class="ixir-invoice-link"><i class="fas fa-arrow-left" aria-hidden="true"></i> Faturalarım</a>
   <div class="ixir-invoice-topbar-actions">
    <a href="dl.php?type=i&amp;id={$invoiceid}" class="ixir-invoice-btn is-ghost"><i class="fas fa-file-pdf" aria-hidden="true"></i> PDF</a>
    <a href="javascript:window.print()" class="ixir-invoice-btn is-ghost"><i class="fas fa-print" aria-hidden="true"></i> Yazdır</a>
   </div>
  </header>

  {if $paymentSuccessAwaitingNotification}
   <div class="ixir-invoice-alert is-success">{$LANG.invoicePaymentSuccessAwaitingNotify}</div>
  {elseif $paymentSuccess}
   <div class="ixir-invoice-alert is-success">{$LANG.invoicepaymentsuccessconfirmation}</div>
  {elseif $paymentInititated}
   <div class="ixir-invoice-alert is-info">{$LANG.invoicePaymentInitiated}</div>
  {elseif $pendingReview}
   <div class="ixir-invoice-alert is-info">{$LANG.invoicepaymentpendingreview}</div>
  {elseif $paymentFailed}
   <div class="ixir-invoice-alert is-danger">{$LANG.invoicepaymentfailedconfirmation}</div>
  {elseif $offlineReview}
   <div class="ixir-invoice-alert is-info">{$LANG.invoiceofflinepaid}</div>
  {/if}

  {if $status eq "Unpaid" || $status eq "Draft"}
   <section class="ixir-invoice-paypanel hidden-print">
    <h2>Ödeme Yöntemi</h2>

    {if $allowchangegateway}
     <div class="ixir-invoice-gateway-form" data-role="paymethod-info">
      <form method="post" action="{$smarty.server.PHP_SELF}?id={$invoiceid}" class="ixir-invoice-gateway-select">
       {$gatewaydropdown}
      </form>
     </div>
    {else}
     <div class="ixir-invoice-method-name">{$paymentmethod}{if $paymethoddisplayname} ({$paymethoddisplayname}){/if}</div>
    {/if}

    {if $ixirIsBankPay}
     <div class="ixir-invoice-bank">
      <p class="ixir-invoice-bank-note">
       Havale yaptıysanız <a href="{$WEB_ROOT}/musteri-paneli">Ödeme Bildirimi</a> yapın.
       Online öderseniz fatura otomatik ödenir.
       <a href="{$WEB_ROOT}/kurumsal/banka-hesaplarimiz">Banka Hesaplarımız</a>
      </p>
      <div class="ixir-invoice-ref">Referans Numarası: <strong>{$invoiceid}</strong></div>

      <article class="ixir-invoice-bank-card">
       <div class="ixir-invoice-bank-card-top">
        <img src="{$WEB_ROOT}/templates/{$template}/img/garanti.png" alt="Garanti BBVA" width="110" height="28">
        <span class="ixir-invoice-bank-currency">TL</span>
       </div>
       <div class="ixir-invoice-bank-holder">
        <span>Hesap Sahibi</span>
        <strong>Eurota Internet Services Ltd.</strong>
       </div>
       <div class="ixir-invoice-iban" data-iban="TR64 0006 2001 4450 0006 2989 93">
        <div>
         <span class="ixir-invoice-iban-label">IBAN</span>
         <span class="ixir-invoice-iban-value">TR64 0006 2001 4450 0006 2989 93</span>
        </div>
        <button type="button" class="ixir-invoice-copy" aria-label="IBAN kopyala">
         <i class="far fa-copy" aria-hidden="true"></i>
         <span>Kopyala</span>
        </button>
       </div>
      </article>
     </div>
    {/if}

    {if !$ixirIsBankPay}
     <div class="ixir-invoice-online-pay">
      {$paymentbutton}
     </div>
    {/if}
   </section>
  {/if}

  {if $manualapplycredit}
   <section class="ixir-invoice-credit panel panel-success">
    <div class="panel-heading"><h3 class="panel-title">{$LANG.invoiceaddcreditapply}</h3></div>
    <div class="panel-body">
     <form method="post" action="{$smarty.server.PHP_SELF}?id={$invoiceid}">
      <input type="hidden" name="applycredit" value="true" />
      {$LANG.invoiceaddcreditdesc1} <strong>{$totalcredit}</strong>. {$LANG.invoiceaddcreditdesc2}.
      <div class="input-group" style="max-width:280px;margin-top:10px">
       <input type="text" name="creditamount" value="{$creditamount}" class="form-control" />
       <span class="input-group-btn">
        <input type="submit" value="{$LANG.invoiceaddcreditapply}" class="btn btn-success" id="btnInvoiceAddCreditApply" />
       </span>
      </div>
     </form>
    </div>
   </section>
  {/if}

  {assign var="ixirInvTaxed" value=false}
  <section class="ixir-invoice-doc" aria-label="Fatura {$invoiceid}">
   <div class="ixir-invoice-doc-head">
    <div class="ixir-invoice-brand">
     <img src="{$WEB_ROOT}/templates/{$template}/img/logo-color.webp" alt="ixirhost" class="ixir-invoice-logo" width="189" height="44">
     <div class="ixir-invoice-seller">
      <strong>Eurota Internet Services Ltd.</strong>
      <span>Salih Kanat Sk. N:12/2 Girne/KKTC</span>
     </div>
     <span class="ixir-invoice-status is-{$status|lower|replace:' ':''}">
     {if $status eq "Draft"}{$LANG.invoicesdraft}
     {elseif $status eq "Unpaid"}ÖDENMEDİ
     {elseif $status eq "Paid"}ÖDENDİ
     {elseif $status eq "Refunded"}{$LANG.invoicesrefunded}
     {elseif $status eq "Cancelled"}{$LANG.invoicescancelled}
     {elseif $status eq "Collections"}{$LANG.invoicescollections}
     {elseif $status eq "Payment Pending"}{$LANG.invoicesPaymentPending}
     {else}{$status}
     {/if}
    </span>
    </div>
    <div class="ixir-invoice-doc-meta">
     <h1 class="ixir-invoice-doc-title">FATURA NO {$invoiceid}</h1>
     <div class="ixir-invoice-dates">
      <div><span><i class="far fa-calendar-alt" aria-hidden="true"></i> Fatura Tarihi</span><strong>{$date}</strong></div>
     </div>
     <div class="ixir-invoice-barcode" data-code="{$invoiceid}" aria-hidden="true"></div>
    </div>
   </div>

   {if $notes}
    <div class="ixir-invoice-notes">{$notes}</div>
   {/if}

   <div class="ixir-invoice-lines">
    <table>
     <thead>
      <tr>
       <th>Açıklama</th>
       <th class="is-amount">Tutar</th>
      </tr>
     </thead>
     <tbody>
      {foreach from=$invoiceitems item=item}
       {if $item.taxed eq "true"}{assign var="ixirInvTaxed" value=true}{/if}
       <tr>
        <td>{$item.description}{if $item.taxed eq "true"} *{/if}</td>
        <td class="is-amount">{$item.amount}</td>
       </tr>
      {/foreach}
     </tbody>
    </table>
   </div>

   <div class="ixir-invoice-summary">
    <div class="ixir-invoice-billto">
     <h2>Fatura Sahibi</h2>
      <address>
       {if $clientsdetails.companyname}<strong>{$clientsdetails.companyname}</strong><br>{/if}
       {$clientsdetails.firstname} {$clientsdetails.lastname}<br>
       {if $clientsdetails.address1}{$clientsdetails.address1}{if $clientsdetails.address2}, {$clientsdetails.address2}{/if}<br>{/if}
       {if $clientsdetails.city}{$clientsdetails.city}{if $clientsdetails.state}, {$clientsdetails.state}{/if}{if $clientsdetails.postcode} {$clientsdetails.postcode}{/if}<br>{/if}
       {$clientsdetails.country}
       {if $clientsdetails.tax_id}<br>{$taxIdLabel}: {$clientsdetails.tax_id}{/if}
      </address>
    </div>
    <div class="ixir-invoice-totals">
      <div><span>Ara Toplam</span><strong>{$subtotal}</strong></div>
      {if $taxname}
       <div><span>{$taxrate}% Vergi</span><strong>{$tax}</strong></div>
      {/if}
      {if $taxname2}
       <div><span>{$taxrate2}% {$taxname2}</span><strong>{$tax2}</strong></div>
      {/if}
      <div><span>Kredi</span><strong>{$credit}</strong></div>
      <div class="is-grand"><span>Toplam</span><strong>{$total}</strong></div>
     {if $ixirInvTaxed}
      <p class="ixir-invoice-tax-note">* {$LANG.invoicestaxindicator}</p>
     {/if}
    </div>
   </div>

   <div class="ixir-invoice-transactions">
    <table>
     <thead>
      <tr>
       <th>İşlem Tarihi</th>
       <th>Ödeme Kanalı</th>
       <th>İşlem No</th>
       <th class="is-amount">Tutar</th>
      </tr>
     </thead>
     <tbody>
      {foreach from=$transactions item=transaction}
       <tr>
        <td>{$transaction.date}</td>
        <td>{$transaction.gateway}</td>
        <td>{$transaction.transid}</td>
        <td class="is-amount">{$transaction.amount}</td>
       </tr>
      {foreachelse}
       <tr>
        <td colspan="4" class="is-empty">{$LANG.invoicestransnonefound}</td>
       </tr>
      {/foreach}
     </tbody>
    </table>
    <div class="ixir-invoice-balance"><span>{$LANG.invoicesbalance}</span><strong>{$balance}</strong></div>
   </div>
  </section>
 </div>

 <script>
 {literal}
 (function () {
  // Fatura numarasını Code 39 barkoduna çevirir.
  var box = document.querySelector('.ixir-invoice-barcode');
  var code = box ? box.getAttribute('data-code') : '';
  if (/^\d+$/.test(code)) {
   var bars = {
    0: '101001101101', 1: '110100101011', 2: '101100101011', 3: '110110010101', 4: '101001101011',
    5: '110100110101', 6: '101100110101', 7: '101001011011', 8: '110100101101', 9: '101100101101',
    '*': '100101101101'
   };
   var bits = ('*' + code + '*').split('').map(function (c) { return bars[c]; }).join('0');
   var path = '';
   bits.replace(/1+/g, function (run, at) {
    path += 'M' + at + ' 0h' + run.length + 'v24h-' + run.length + 'z';
    return run;
   });
   box.innerHTML = '<svg viewBox="0 0 ' + bits.length + ' 24" width="' + bits.length * 2 +
    '" height="24" preserveAspectRatio="none" shape-rendering="crispEdges"><path d="' + path + '"/></svg>';
  }

  document.addEventListener('click', function (e) {
   var btn = e.target.closest('.ixir-invoice-copy');
   if (!btn) return;
   e.preventDefault();
   var wrap = btn.closest('[data-iban]');
   var iban = wrap ? (wrap.getAttribute('data-iban') || '').replace(/\s+/g, '') : '';
   if (!iban || !navigator.clipboard) return;
   navigator.clipboard.writeText(iban).then(function () {
    btn.classList.add('is-copied');
    var label = btn.querySelector('span');
    var prev = label ? label.textContent : '';
    if (label) label.textContent = 'Kopyalandı';
    setTimeout(function () {
     btn.classList.remove('is-copied');
     if (label) label.textContent = prev || 'Kopyala';
    }, 1600);
   }).catch(function () {});
  });
 })();
 {/literal}
 </script>
{/if}

 <div id="fullpage-overlay" class="hidden">
  <div class="outer-wrapper">
   <div class="inner-wrapper">
    <img src="{$WEB_ROOT}/assets/img/overlay-spinner.svg" alt="">
    <br>
    <span class="msg"></span>
   </div>
  </div>
 </div>
</body>
</html>
