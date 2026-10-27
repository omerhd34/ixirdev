  <div id="DomainSearchResults" class="ixir-domain-results{if $lookupTerm} is-visible{else} w-hidden{/if}">
   <div id="searchDomainInfo" class="ixir-domain-headline domain-checker-result-headline">
    <p id="primaryLookupSearching"
     class="domain-lookup-loader domain-lookup-primary-loader domain-searching ixir-domain-status is-searching">
     <span class="ixir-status-card">
      <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-spinner fa-spin"></i></span>
      <span class="ixir-status-text">Sorgulanıyor...</span>
     </span>
    </p>
    <div id="primaryLookupResult" class="domain-lookup-result w-hidden">
     <p class="domain-invalid domain-checker-invalid ixir-domain-status is-invalid">
      <span class="ixir-status-card">
       <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-exclamation"></i></span>
       <span class="ixir-status-text">{lang key='orderForm.domainLetterOrNumber'}</span>
      </span>
     </p>
     <p class="domain-unavailable domain-checker-unavailable ixir-domain-status is-taken">
      <span class="ixir-status-card">
       <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-times"></i></span>
       <span class="ixir-status-line">
        <strong class="ixir-status-domain"></strong>
        <span class="ixir-status-note">satın almaya uygun değildir.</span>
       </span>
      </span>
     </p>
     <p class="domain-tld-unavailable domain-checker-unavailable ixir-domain-status is-taken">
      <span class="ixir-status-card">
       <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-times"></i></span>
       <span class="ixir-status-text">{lang key='orderForm.domainHasUnavailableTld'}</span>
      </span>
     </p>
     <p class="domain-available domain-checker-available ixir-domain-status is-free">
      <span class="ixir-status-card">
       <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-check"></i></span>
       <span class="ixir-status-line">
        <strong class="ixir-status-domain"></strong>
        <span class="ixir-status-note">satın almaya uygundur.</span>
       </span>
       <span class="domain-price">
        <span class="price"></span>
        <button type="button" class="btn btn-primary btn-add-to-cart" data-whois="0" data-domain="">
         <span class="to-add"><i class="fas fa-shopping-cart" aria-hidden="true"></i>Sepete Ekle</span>
         <span class="loading"><i class="fas fa-spinner fa-spin"></i> {lang key='loading'}</span>
         <span class="added"><i class="far fa-shopping-cart"></i> {lang key='domaincheckeradded'}</span>
         <span class="unavailable"><i class="fas fa-times" aria-hidden="true"></i>{$LANG.domaincheckertaken}</span>
        </button>
       </span>
      </span>
     </p>
     <a class="domain-contact-support btn btn-primary">{$LANG.domainContactUs}</a>
     <div id="idnLanguageSelector" class="form-group idn-language-selector w-hidden">
      <div class="margin-10 text-center">{lang key='cart.idnLanguageDescription'}</div>
      <select name="idnlanguage" class="form-control">
       <option value="">{lang key='cart.idnLanguage'}</option>
       {foreach $idnLanguages as $idnLanguageKey => $idnLanguage}
        <option value="{$idnLanguageKey}">{lang key='idnLanguage.'|cat:$idnLanguageKey}</option>
       {/foreach}
      </select>
      <div class="field-error-msg">{lang key='cart.selectIdnLanguageForRegister'}</div>
     </div>
     <p class="domain-error domain-checker-unavailable ixir-domain-status is-invalid">
      <span class="ixir-status-card">
       <span class="ixir-status-icon" aria-hidden="true"><i class="fas fa-exclamation"></i></span>
       <span class="ixir-status-text"></span>
      </span>
     </p>
    </div>
   </div>

   {assign var="ixirSpotList" value=$ixirSpotlightTlds|default:[]}
   <div id="spotlightTlds" class="ixir-spotlights spotlight-tlds clearfix">
    <div class="spotlight-tlds-container">
     {foreach $ixirSpotList as $data}
      <div class="spotlight-tld-container spotlight-tld-container-{$ixirSpotList|count}">
       <div id="spotlight{$data.tldNoDots}" class="spotlight-tld">
        <span class="ixir-spot-tld">{$data.tld}</span>
        <span class="domain-lookup-loader domain-lookup-spotlight-loader">
         <i class="fas fa-spinner fa-spin"></i>
        </span>
        <div class="domain-lookup-result">
         <span class="available price" data-fallback="{$data.register|escape:'html'}">{$data.register}</span>
         <div class="ixir-spot-action">
          <button type="button" class="btn btn-add-to-cart w-hidden" data-whois="0" data-domain="">
           <span class="to-add"><i class="fas fa-shopping-cart" aria-hidden="true"></i>Sepete Ekle</span>
           <span class="loading"><i class="fas fa-spinner fa-spin"></i> {lang key='loading'}</span>
           <span class="added">{lang key='domaincheckeradded'}</span>
           <span class="unavailable"><i class="fas fa-times" aria-hidden="true"></i>{$LANG.domaincheckertaken}</span>
          </button>
          <button type="button" class="btn unavailable w-hidden" disabled="disabled"><i class="fas fa-times"
            aria-hidden="true"></i>Uygun değil</button>
          <button type="button" class="btn invalid w-hidden" disabled="disabled"><i class="fas fa-times"
            aria-hidden="true"></i>Uygun değil</button>
         </div>
        </div>
       </div>
      </div>
     {/foreach}
    </div>
    <div class="ixir-spot-controls">
     <button type="button" class="ixir-spot-nav ixir-spot-prev" aria-label="Önceki uzantılar">
      <i class="fas fa-chevron-left" aria-hidden="true"></i>
     </button>
     <div class="ixir-spot-dots" role="tablist" aria-label="Uzantı sayfaları"></div>
     <button type="button" class="ixir-spot-nav ixir-spot-next" aria-label="Sonraki uzantılar">
      <i class="fas fa-chevron-right" aria-hidden="true"></i>
     </button>
    </div>
   </div>

   <div class="suggested-domains ixir-suggestions">
    <div class="panel-heading card-header ixir-suggestions-head">
    Önerilen Domain'ler
    </div>
    <div id="suggestionsLoader" class="domain-lookup-suggestions-loader" role="status" aria-live="polite"
     aria-hidden="true" aria-label="Yükleniyor">
     <i class="fas fa-spinner fa-spin" aria-hidden="true"></i>
    </div>
    <div id="domainSuggestions" class="domain-lookup-result list-group w-hidden">
     <div class="domain-suggestion list-group-item w-hidden">
      <span class="ixir-sugg-domain">
       <span class="ixir-sugg-icon" aria-hidden="true"><i class="fas fa-globe"></i></span>
       <span class="ixir-sugg-name"><span class="domain"></span><span class="extension"></span></span>
      </span>
      <span class="promo w-hidden">
       <span class="sales-group-hot w-hidden">{lang key='domainCheckerSalesGroup.hot'}</span>
       <span class="sales-group-new w-hidden">{lang key='domainCheckerSalesGroup.new'}</span>
       <span class="sales-group-sale w-hidden">{lang key='domainCheckerSalesGroup.sale'}</span>
      </span>
      <div class="actions">
       <span class="price"></span>
       <button type="button" class="btn btn-add-to-cart" data-whois="1" data-domain="">
        <span class="to-add"><i class="fas fa-shopping-cart" aria-hidden="true"></i>Sepete Ekle</span>
        <span class="loading"><i class="fas fa-spinner fa-spin"></i> {lang key='loading'}</span>
        <span class="added"><i class="far fa-shopping-cart"></i> {lang key='domaincheckeradded'}</span>
        <span class="unavailable"><i class="fas fa-times" aria-hidden="true"></i>{$LANG.domaincheckertaken}</span>
       </button>
       <button type="button" class="btn unavailable w-hidden" disabled="disabled"><i class="fas fa-times"
         aria-hidden="true"></i>Uygun değil</button>
       <button type="button" class="btn btn-primary domain-contact-support w-hidden">
        {lang key='domainChecker.contactSupport'}
       </button>
      </div>
     </div>
    </div>
    <div class="panel-footer card-footer more-suggestions text-center w-hidden">
     <a id="moreSuggestions" href="#">Daha fazla öneri göster <i class="fas fa-chevron-down" aria-hidden="true"></i></a>
    </div>
    <p class="text-center text-muted domain-suggestions-warning">Domain önerileri her zaman müsait olmayabilir. Uygunluk durumları sepete ekleme sırasında gerçek zamanlı olarak kontrol edilir.</p>
   </div>
  </div>

<div class="domain-pricing w-hidden" aria-hidden="true"></div>