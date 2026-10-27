<script>
 (function ixirDomainBoot() {
  if (window.__ixirDomainBooted) {
   return;
  }
  if (!window.jQuery) {
   window.setTimeout(ixirDomainBoot, 30);
   return;
  }
  window.__ixirDomainBooted = true;
  var jQuery = window.jQuery;
  window.recaptchaValidationComplete = true;
  jQuery('#captchaContainer').remove();

  function ixirCheckUrl() {
   return (window.whmcsBaseUrl || '') + '/ixir-domain-check.php';
  }

  function ixirPostJson(payload) {
   return jQuery.ajax({
    type: 'POST',
    url: ixirCheckUrl(),
    data: payload,
    dataType: 'json',
    headers: {
     'X-Requested-With': 'XMLHttpRequest'
    }
   });
  }

  var ixirWhmcsPriceRows = {$ixirDomainPriceJson|default:'[]' nofilter};

  function ixirPriceForTld(tld) {
   tld = '.' + String(tld || '').replace(/^\./, '').toLowerCase();
   var found = '';
   jQuery.each(ixirWhmcsPriceRows || [], function(_, row) {
    if (found || !row) {
     return;
    }
    if (String(row.tld || '').toLowerCase() === tld && row.register && row.register !== '-') {
     found = row.register;
    }
   });
   return found;
  }

  function ixirRegisterPrice(pricing, fallback) {
   if (pricing && typeof pricing === 'object') {
    var keys = Object.keys(pricing);
    var index;
    for (index = 0; index < keys.length; index += 1) {
     var register = pricing[keys[index]] && pricing[keys[index]].register;
     if (register && register !== '-') {
      return register;
     }
    }
   }
   return fallback || '';
  }

  function ixirShowResults() {
   jQuery('#DomainSearchResults')
    .removeClass('w-hidden hidden')
    .addClass('is-visible')
    .css({ display: 'block' });
  }

  function ixirTldIsSold(tld) {
   tld = String(tld || '').replace(/^\./, '').toLowerCase();
   var rows = ixirWhmcsPriceRows || [];
   if (!tld || !rows.length) {
    return true;
   }
   var found = false;
   jQuery.each(rows, function(_, row) {
    if (found || !row) {
     return;
    }
    if (String(row.tld || '').replace(/^\./, '').toLowerCase() === tld) {
     found = true;
    }
   });
   return found;
  }

  function ixirParseTerm(raw) {
   raw = String(raw || '').trim().toLowerCase()
    .replace(/^https?:\/\//, '')
    .replace(/^www\./, '')
    .split('/')[0]
    .split('?')[0];
   if (!raw) {
    return { sld: '', tld: 'com', full: '' };
   }
   if (raw.indexOf('.') === -1) {
    return { sld: raw, tld: 'com', full: raw + '.com' };
   }
   var parts = raw.split('.');
   var last = parts[parts.length - 1];
   var second = parts.length > 1 ? parts[parts.length - 2] : '';
   var doubles = ['com', 'net', 'org', 'info', 'biz', 'gen', 'web', 'name', 'tv', 'co', 'dr', 'av', 'k12', 'bel',
    'gov'
   ];
   var tld = last;
   var sld = parts.slice(0, -1).join('.');
   var compound = (last === 'tr' && doubles.indexOf(second) !== -1) || (last === 'uk' && second === 'co');
   if (compound && parts.length >= 3) {
    tld = second + '.' + last;
    sld = parts.slice(0, -2).join('.');
   }
   if (sld && !ixirTldIsSold(tld)) {
    return { sld: sld, tld: 'com', full: sld + '.com' };
   }
   return { sld: sld, tld: tld, full: sld + '.' + tld };
  }

  function ixirFirstDomain(data) {
   if (typeof data === 'string') {
    try {
     data = JSON.parse(data);
    } catch (err) {
     return { error: 'Sorgulanamadı, lütfen tekrar deneyin.' };
    }
   }
   if (!data || typeof data !== 'object' || !data.result) {
    return null;
   }
   var result = data.result;
   if (typeof result === 'string') {
    return { error: result };
   }
   if (result.error && !result.domainName && !result.isValidDomain) {
    return { error: result.error };
   }
   if (jQuery.isArray(result)) {
    return result[0] || null;
   }
   var found = null;
   jQuery.each(result, function(key, value) {
    if (found) {
     return;
    }
    if (key === 'error' && typeof value === 'string' && !result.domainName) {
     found = { error: value };
     return;
    }
    if (value && typeof value === 'object') {
     found = value;
    }
   });
   return found;
  }

  function ixirAvailability(domain) {
   if (!domain) {
    return null;
   }
   var value = domain.isAvailable;
   if (value === true || value === 1 || value === '1' || value === 'true') {
    return true;
   }
   if (value === false || value === 0 || value === '0' || value === 'false') {
    return false;
   }
   return null;
  }

  function ixirShowStatus($el) {
   $el.css('display', 'block');
  }

  function ixirShowError(message) {
   var $el = jQuery('#primaryLookupResult .domain-error');
   $el.find('.ixir-status-text').text(message || 'Sorgulanamadı, lütfen tekrar deneyin.');
   ixirShowStatus($el);
   ixirLookupExtras(false);
  }

  function ixirSldInvalid(sld) {
   sld = String(sld || '').toLowerCase();
   if (!sld || sld.length > 63) {
    return true;
   }
   if (!/^[a-z0-9]/.test(sld) || !/[a-z0-9]$/.test(sld)) {
    return true;
   }
   return /[^a-z0-9-]/.test(sld);
  }

  function ixirLookupExtras(show) {
   jQuery('.ixir-spotlights, .suggested-domains').toggleClass('is-suppressed', !show);
  }

  function ixirHeadline(domain, parsed) {
   var result = jQuery('#primaryLookupResult');
   jQuery('#primaryLookupSearching').hide();
   result.removeClass('w-hidden').show().children().hide();
   if (!domain) {
    ixirShowError('Sorgulanamadı, lütfen tekrar deneyin.');
    return;
   }
   if (domain.error && !domain.domainName) {
    ixirShowError('Sorgulanamadı, lütfen tekrar deneyin.');
    return;
   }
   if (domain.isValidDomain === false || ixirSldInvalid(domain.sld || (parsed && parsed.sld))) {
    ixirShowStatus(result.find('.domain-invalid'));
    ixirLookupExtras(false);
    return;
   }
   ixirLookupExtras(true);
   var name = domain.domainName || domain.idnDomainName || (parsed && parsed.full) || jQuery('#inputDomain').val();
   var available = ixirAvailability(domain);
   if (available === true) {
    result.find('.domain-available .ixir-status-domain').text(name);
    ixirShowStatus(result.find('.domain-available'));
    if (domain.pricing && typeof domain.pricing !== 'string') {
     var priceBtn = result.find('.domain-price').css({ display: 'flex' })
      .find('span.price').html(ixirRegisterPrice(domain.pricing, '')).end()
      .find('button').attr('data-domain', String(name).toLowerCase()).show();
     ixirSetCartButtons(priceBtn, '');
    }
    return;
   }
   if (available === false) {
    result.find('.domain-unavailable .ixir-status-domain').text(name);
    ixirShowStatus(result.find('.domain-unavailable'));
    return;
   }
   ixirShowError('Sorgulanamadı, lütfen tekrar deneyin.');
  }

  function ixirFillSpotlight(domain) {
   var tldKey = String(domain.tldNoDots || (domain.tld || '').replace(/\./g, ''));
   var box = jQuery('#spotlight' + tldKey);
   if (!box.length) {
    return false;
   }
   var result = box.find('.domain-lookup-result');
   var fallbackPrice = box.find('span.available.price').attr('data-fallback') || box.find('span.available.price')
    .text();
   box.find('.domain-lookup-spotlight-loader').hide();
   result.find('button').removeClass('checkout').addClass('w-hidden').hide();
   result.find('span.available').html(ixirRegisterPrice(domain.pricing, fallbackPrice));
   var available = ixirAvailability(domain);
   if (domain.isValidDomain === false) {
    result.find('button.invalid').removeClass('w-hidden').show();
   } else if (available === true) {
    var addBtn = result.find('button.btn-add-to-cart').removeClass('w-hidden').show()
     .attr('data-domain', String(domain.domainName || '').toLowerCase());
    ixirSetCartButtons(addBtn, '');
   } else if (available === false) {
    result.find('button.unavailable').removeClass('w-hidden').show();
   } else {
    var pendingBtn = result.find('button.btn-add-to-cart').removeClass('w-hidden').show()
     .attr('data-domain', String(domain.domainName || '').toLowerCase());
    ixirSetCartButtons(pendingBtn, '');
   }
   result.css('display', 'flex');
   return true;
  }

  function ixirMarkSpotlightOrder() {
   jQuery('.ixir-spotlights .spotlight-tld-container').each(function(index) {
    if (this.getAttribute('data-ixir-order') === null) {
     this.setAttribute('data-ixir-order', String(index));
    }
   });
  }

  function ixirSpotlightIsTaken(el) {
   return jQuery(el).find('button.unavailable:not(.w-hidden), button.invalid:not(.w-hidden)').length > 0;
  }

  function ixirSortSpotlight() {
   var container = jQuery('.ixir-spotlights .spotlight-tlds-container');
   if (!container.length) {
    return;
   }
   ixirMarkSpotlightOrder();
   var cards = container.children('.spotlight-tld-container').get();
   cards.sort(function(a, b) {
    var aTaken = ixirSpotlightIsTaken(a) ? 1 : 0;
    var bTaken = ixirSpotlightIsTaken(b) ? 1 : 0;
    if (aTaken !== bTaken) {
     return aTaken - bTaken;
    }
    return (parseInt(a.getAttribute('data-ixir-order'), 10) || 0) -
     (parseInt(b.getAttribute('data-ixir-order'), 10) || 0);
   });
   container.append(cards);
   ixirRenderSpotSlider();
  }

  var ixirSpotPageIndex = 0;
  var ixirSpotPerPage = 12;

  function ixirRenderSpotSlider() {
   var root = jQuery('.ixir-spotlights');
   var cards = root.find('.spotlight-tlds-container').children('.spotlight-tld-container');
   var pages = Math.max(1, Math.ceil(cards.length / ixirSpotPerPage));
   if (ixirSpotPageIndex >= pages) {
    ixirSpotPageIndex = pages - 1;
   }
   if (ixirSpotPageIndex < 0) {
    ixirSpotPageIndex = 0;
   }
   var start = ixirSpotPageIndex * ixirSpotPerPage;
   var end = start + ixirSpotPerPage;
   cards.each(function(index) {
    jQuery(this).toggleClass('is-spot-visible', index >= start && index < end);
   });
   root.toggleClass('is-spot-ready', cards.length > 0);
   root.find('.ixir-spot-prev').prop('disabled', ixirSpotPageIndex <= 0);
   root.find('.ixir-spot-next').prop('disabled', ixirSpotPageIndex >= pages - 1);
   var dots = root.find('.ixir-spot-dots');
   dots.empty();
   root.find('.ixir-spot-controls').toggle(pages > 1);
   if (pages < 2) {
    return;
   }
   for (var i = 0; i < pages; i++) {
    var dot = jQuery('<span class="ixir-spot-dot"></span>');
    if (i === ixirSpotPageIndex) {
     dot.addClass('is-active');
    }
    dots.append(dot);
   }
  }

  function ixirBindSpotSlider() {
   var root = jQuery('.ixir-spotlights');
   if (!root.length || root.data('ixirSpotBound')) {
    return;
   }
   root.data('ixirSpotBound', 1);
   root.on('click', '.ixir-spot-prev', function() {
    ixirSpotPageIndex -= 1;
    ixirRenderSpotSlider();
   });
   root.on('click', '.ixir-spot-next', function() {
    ixirSpotPageIndex += 1;
    ixirRenderSpotSlider();
   });
  }

  function ixirRevealMissedSpotlights(parsed) {
   jQuery('.ixir-spotlights .spotlight-tld').each(function() {
    var box = jQuery(this);
    if (box.find('.domain-lookup-result').is(':visible')) {
     return;
    }
    var price = jQuery.trim(box.find('span.available.price').attr('data-fallback') || '');
    var tld = jQuery.trim(box.find('.ixir-spot-tld').text() || '').replace(/^\./, '');
    box.find('.domain-lookup-spotlight-loader').hide();
    if (!price || price === '-' || !tld || !parsed || !parsed.sld) {
     box.find('.domain-lookup-result').hide();
     return;
    }
    ixirFillSpotlight({
     tld: tld,
     tldNoDots: String(tld).replace(/\./g, ''),
     domainName: parsed.sld + '.' + tld,
     isAvailable: true,
     isValidDomain: true,
     pricing: { 1: { register: price } }
    });
   });
  }

  function ixirSpotlightTlds() {
   var map = {};
   jQuery('.ixir-spotlights .ixir-spot-tld').each(function() {
    var tld = jQuery.trim(jQuery(this).text() || '').replace(/^\./, '').toLowerCase();
    if (tld) {
     map[tld] = 1;
    }
   });
   return map;
  }

  function ixirSuggestionTld(domain) {
   return String((domain && domain.tld) || '').replace(/^\./, '').toLowerCase();
  }

  function ixirKeepSuggestion(domain, parsed) {
   if (!domain || (domain.error && !domain.domainName)) {
    return false;
   }
   if (ixirAvailability(domain) !== true) {
    return false;
   }
   var tld = ixirSuggestionTld(domain);
   if (!tld) {
    return false;
   }
   var sld = String(domain.sld || '').toLowerCase();
   var full = String(domain.domainName || (sld && tld ? sld + '.' + tld : '')).toLowerCase();
   if (parsed && parsed.full && full === String(parsed.full).toLowerCase()) {
    return false;
   }
   if (parsed && sld && sld === String(parsed.sld || '').toLowerCase() && ixirSpotlightTlds()[tld]) {
    return false;
   }
   return true;
  }

  function ixirSuggestionsLoading(on) {
   var box = jQuery('.suggested-domains');
   var loader = jQuery('#suggestionsLoader');
   if (on) {
    box.addClass('is-loading');
    loader.attr('aria-hidden', 'false');
    return;
   }
   box.removeClass('is-loading');
   loader.attr('aria-hidden', 'true');
  }

  function ixirFillSuggestions(list, parsed, allowFallback) {
   if (jQuery('.suggested-domains').hasClass('is-suppressed')) {
    return;
   }
   var suggestions = jQuery('#domainSuggestions');
   suggestions.find('.clone').remove();
   ixirSuggestionsLoading(false);
   list = jQuery.grep(list || [], function(domain) {
    return ixirKeepSuggestion(domain, parsed);
   });
   if (!list.length) {
    jQuery('.suggested-domains').hide();
    return;
   }
   jQuery('.suggested-domains').removeClass('w-hidden').css('display', 'block').show();
   suggestions.removeClass('w-hidden').show();
   var count = 0;
   jQuery.each(list, function(index, domain) {
    var pricing = domain.pricing;
    if (typeof pricing === 'string' && pricing === '') {
     return;
    }
    var tpl = suggestions.find('div.domain-suggestion').first();
    var row = tpl.clone(true, true).removeClass('w-hidden').addClass('clone');
    var sld = domain.sld || parsed.sld;
    var tld = ixirSuggestionTld(domain);
    var full = domain.domainName || (sld + '.' + tld);
    row.find('span.domain').text(sld);
    row.find('span.extension').text('.' + tld);
    if (typeof pricing === 'string') {
     row.find('button.btn-add-to-cart').remove();
     if (pricing) {
      row.find('button.domain-contact-support').show();
      row.find('span.price').hide();
     } else {
      return;
     }
    } else {
     row.find('span.price').html(ixirRegisterPrice(pricing, domain.price || ''));
     row.find('button.unavailable').remove();
     row.find('button.btn-add-to-cart').attr('data-domain', String(full).toLowerCase());
     ixirSetCartButtons(row.find('button.btn-add-to-cart'), '');
    }
    if (count >= 14) {
     return;
    }
    row.css('display', 'flex');
    suggestions.append(row);
    count += 1;
   });
   if (!suggestions.find('div.domain-suggestion.clone').length) {
    jQuery('.suggested-domains').hide();
    return;
   }
   if (suggestions.find('div.domain-suggestion.clone:hidden').length) {
    jQuery('div.more-suggestions').removeClass('w-hidden').show();
    jQuery('#moreSuggestions').show();
   } else {
    jQuery('div.more-suggestions').hide();
   }
  }

  var ixirBusy = false;

  function ixirQueryFromLocation() {
   var search = window.location.search || '';
   var match = search.match(/[?&]query=([^&]*)/);
   if (!match) {
    return '';
   }
   try {
    return decodeURIComponent(String(match[1]).replace(/\+/g, ' ')).trim();
   } catch (err) {
    return String(match[1] || '').trim();
   }
  }

  function ixirKeepCleanSearchUrl() {
   if (!window.history || !window.history.replaceState || !window.location.search) {
    return;
   }
   var path = window.location.pathname || '/domain-sorgu';
   window.history.replaceState({}, document.title, path);
  }

  function ixirHeaderOffset() {
   var spacer = document.querySelector('.ixir-header-spacer');
   return spacer ? spacer.getBoundingClientRect().height : 0;
  }

  function ixirScrollPastHero() {
   var hero = document.getElementById('home-banner');
   if (!hero) {
    return;
   }
   var input = document.getElementById('inputDomain');
   if (input && document.activeElement === input) {
    input.blur();
   }
   var top = Math.round(
    hero.getBoundingClientRect().bottom + (window.pageYOffset || window.scrollY || 0) - ixirHeaderOffset()
   );
   window.scrollTo({
    top: Math.max(0, top),
    behavior: 'smooth'
   });
  }

  function ixirScheduleScrollPastHero() {
   window.requestAnimationFrame(ixirScrollPastHero);
   window.setTimeout(ixirScrollPastHero, 180);
  }

  var ixirBootTerm = ixirQueryFromLocation();
  ixirKeepCleanSearchUrl();
  window.addEventListener('pageshow', ixirKeepCleanSearchUrl);

  if ((ixirBootTerm || jQuery.trim(jQuery('#inputDomain').val() || '')) && !window.ixirArmDomainInput) {
   var stopHeroFocus = function(e) {
    if (e.target && e.target.id === 'inputDomain') {
     e.target.blur();
    }
   };
   document.addEventListener('focusin', stopHeroFocus, true);
   window.setTimeout(function() {
    document.removeEventListener('focusin', stopHeroFocus, true);
   }, 700);
  }

  function ixirEmptyError() {
   var form = document.getElementById('frmDomainChecker');
   var input = document.getElementById('inputDomain');
   if (!form || !input) {
    return {
     show: function() {},
     hide: function() {}
    };
   }
   var placeholderFull = input.getAttribute('data-placeholder') || input.getAttribute('placeholder') ||
    'Sorgulamak istediğiniz domain\'i yazınız.';
   var placeholderSm = input.getAttribute('data-placeholder-sm') || 'Sorgulamak istediğiniz domain\'i yazınız.';
   var placeholderError = input.getAttribute('data-placeholder-error') || 'Lütfen bir domain girin.';

   function isSm() {
    return window.innerWidth <= 767;
   }

   var floatLabel = form.querySelector('.ixir-dc-label');

   function formatLabelText(text) {
    if (!text) return '';
    var out = text.indexOf('lang="en"') !== -1 ? text : text.replace(/\b(domain)\b/gi, '<span lang="en">$1</span>');
    if (out.indexOf('ixir-dc-domain-sample') === -1) {
     out = out.replace(/\b(ixirhost\.com)\b/gi, '<span class="ixir-dc-domain-sample">$1</span>');
    }
    return out;
   }

   function applyPlaceholder() {
    var labelText = isSm() ? placeholderSm : placeholderFull;
    if (floatLabel) {
     floatLabel.innerHTML = formatLabelText(labelText);
    }
    if (form.classList.contains('ixir-dc-invalid')) {
     input.setAttribute('placeholder', placeholderError);
    } else {
     input.setAttribute('placeholder', ' ');
    }
   }

   function show() {
    form.classList.remove('ixir-dc-shake');
    void form.offsetWidth;
    form.classList.add('ixir-dc-invalid', 'ixir-dc-shake');
    input.setAttribute('aria-invalid', 'true');
    input.value = '';
    applyPlaceholder();
    if (window.ixirArmDomainInput) {
     window.ixirArmDomainInput();
    }
    input.focus();
   }

   function hide() {
    form.classList.remove('ixir-dc-invalid', 'ixir-dc-shake');
    input.removeAttribute('aria-invalid');
    applyPlaceholder();
   }

   applyPlaceholder();
   window.addEventListener('resize', applyPlaceholder);
   jQuery(input).on('input keydown', function() {
    if (jQuery.trim(input.value)) {
     hide();
    }
   });

   return {
    show: show,
    hide: hide
   };
  }

  var ixirDomainEmptyError = ixirEmptyError();

  function ixirRunDomainSearch() {
   var frm = jQuery('#frmDomainChecker');
   var input = jQuery('#inputDomain');
   var term = String(input.val() || '').replace(/^\s+|\s+$/g, '');
   if (!term) {
    ixirDomainEmptyError.show();
    return;
   }
   ixirDomainEmptyError.hide();
   var parsed = ixirParseTerm(term);
   var urlTerm = parsed.full || term;
   if (urlTerm) {
    input.val(urlTerm);
   }
   ixirKeepCleanSearchUrl();
   if (ixirBusy) {
    return;
   }
   ixirBusy = true;
   var pending = 3;

   function doneOne() {
    pending -= 1;
    if (pending <= 0) {
     ixirBusy = false;
     jQuery('#btnCheckAvailability').removeAttr('disabled').removeClass('disabled');
    }
   }
   jQuery('#btnCheckAvailability').attr('disabled', 'disabled').addClass('disabled');
   ixirShowResults();
   ixirScheduleScrollPastHero();
   if (ixirSldInvalid(parsed.sld)) {
    ixirBusy = false;
    jQuery('#btnCheckAvailability').removeAttr('disabled').removeClass('disabled');
    jQuery('#primaryLookupSearching').hide();
    jQuery('#primaryLookupResult').removeClass('w-hidden').show().children().hide();
    ixirShowStatus(jQuery('#primaryLookupResult .domain-invalid'));
    ixirLookupExtras(false);
    return;
   }
   ixirLookupExtras(true);
   jQuery('#primaryLookupSearching').show();
   jQuery('#primaryLookupResult').addClass('w-hidden').hide();
   jQuery('.ixir-spotlights .domain-lookup-result').hide();
   jQuery('.ixir-spotlights .domain-lookup-spotlight-loader').show();
   ixirSpotPageIndex = 0;
   ixirRenderSpotSlider();
   jQuery('#domainSuggestions').find('.clone').remove();
   jQuery('#domainSuggestions').addClass('w-hidden');
   jQuery('.suggested-domains').removeClass('w-hidden').show();
   ixirSuggestionsLoading(true);
   jQuery('div.more-suggestions').hide();
   ixirSetCartButtons(jQuery('.ixir-domain-page .btn-add-to-cart'), '');

   var payload = frm.serialize();

   ixirPostJson(payload + '&type=domain').done(function(data) {
    var domain = ixirFirstDomain(data);
    ixirHeadline(domain, parsed);
   }).fail(function() {
    ixirHeadline({ error: 'Sorgulanamadı, lütfen tekrar deneyin.' }, parsed);
   }).always(doneOne);

   ixirPostJson(payload + '&type=spotlight').done(function(data) {
    var filled = 0;
    if (data && data.result && !data.result.error) {
     jQuery.each(data.result, function(index, domain) {
      if (domain && (domain.tldNoDots || domain.tld)) {
       if (ixirFillSpotlight(domain)) {
        filled += 1;
       }
      }
     });
    }
    if (!jQuery('.ixir-spotlights').hasClass('is-suppressed')) {
     ixirRevealMissedSpotlights(parsed);
     ixirRenderSpotSlider();
    }
   }).fail(function() {
    ixirRevealMissedSpotlights(parsed);
   }).always(doneOne);

   ixirPostJson(payload + '&type=suggestions').done(function(data) {
    var list = [];
    if (data && data.result && !data.result.error) {
     if (jQuery.isArray(data.result)) {
      list = data.result;
     } else {
      jQuery.each(data.result, function(k, v) {
       if (v && typeof v === 'object' && k !== 'error') {
        list.push(v);
       }
      });
     }
    }
    ixirFillSuggestions(list, parsed);
   }).fail(function() {
    ixirSuggestionsLoading(false);
    jQuery('.suggested-domains').hide();
   }).always(doneOne);
  }

  function ixirCsrfToken() {
   if (typeof window.csrfToken === 'string' && window.csrfToken) {
    return window.csrfToken;
   }
   if (typeof csrfToken === 'string' && csrfToken) {
    return csrfToken;
   }
   return String(jQuery('#frmDomainChecker input[name="token"]').val() || '');
  }

  function ixirEsc(text) {
   return jQuery('<div/>').text(String(text || '')).html();
  }

  function ixirPaintMiniCart(payload) {
   var items = (payload && payload.items) ? payload.items : [];
   var count = (payload && payload.cartCount !== undefined) ? parseInt(payload.cartCount, 10) : items.length;
   if (window.ixirPaintCartMenus) {
    window.ixirPaintCartMenus(items, count);
   }
  }

  function ixirSetCartButtons(buttons, state) {
   buttons.removeClass('is-loading is-added is-unavailable checkout');
   if (state) {
    buttons.addClass(state);
   }
   buttons.find('span').hide();
   if (state === 'is-loading') {
    buttons.find('span.loading').show();
   } else if (state === 'is-added') {
    buttons.find('span.added').show();
    buttons.attr('disabled', 'disabled');
   } else if (state === 'is-unavailable') {
    buttons.find('span.unavailable').show();
    buttons.attr('disabled', 'disabled');
   } else {
    buttons.find('span.to-add').show();
    buttons.removeAttr('disabled');
   }
  }

  function ixirAddDomainToCart(btn) {
   var domain = String(btn.attr('data-domain') || '').trim().toLowerCase();
   if (!domain || btn.hasClass('is-loading') || btn.hasClass('is-added')) {
    return;
   }
   var selector = 'button.btn-add-to-cart[data-domain="' + domain.replace(/"/g, '\\"') + '"]';
   var buttons = jQuery(selector);
   if (!buttons.length) {
    buttons = btn;
   }
   ixirSetCartButtons(buttons, 'is-loading');
   var token = ixirCsrfToken();
   jQuery.ajax({
    type: 'POST',
    url: ixirCheckUrl(),
    data: {
     a: 'addToCart',
     type: 'addToCart',
     domain: domain,
     token: token,
     whois: btn.attr('data-whois') || '0',
     sideorder: '1'
    },
    dataType: 'json',
    headers: {
     'X-Requested-With': 'XMLHttpRequest'
    }
   }).done(function(data) {
    if (data && data.result === 'added') {
     ixirSetCartButtons(buttons, 'is-added');
     ixirPaintMiniCart(data);
    } else {
     ixirSetCartButtons(buttons, 'is-unavailable');
    }
   }).fail(function() {
    ixirSetCartButtons(buttons, '');
   });
  }

  function ixirBindForm() {
   var form = document.getElementById('frmDomainChecker');
   if (form && !form.getAttribute('data-ixir-bound')) {
    form.setAttribute('data-ixir-bound', '1');
    form.addEventListener('submit', function(e) {
     e.preventDefault();
     e.stopImmediatePropagation();
     ixirRunDomainSearch();
    }, true);
   }
   jQuery('#frmDomainChecker').off('submit').on('submit', function(e) {
    e.preventDefault();
    e.stopImmediatePropagation();
    ixirRunDomainSearch();
   });
   jQuery('.ixir-domain-page .btn-add-to-cart').off('click');
  }

  var cartRoot = document.getElementById('order-standard_cart');
  if (cartRoot && !cartRoot.getAttribute('data-ixir-cart-bound')) {
   cartRoot.setAttribute('data-ixir-cart-bound', '1');
   cartRoot.addEventListener('click', function(e) {
    var node = e.target;
    while (node && node !== cartRoot && !(node.classList && node.classList.contains('btn-add-to-cart'))) {
     node = node.parentNode;
    }
    if (!node || node === cartRoot || !node.classList.contains('btn-add-to-cart')) {
     return;
    }
    e.preventDefault();
    e.stopPropagation();
    if (typeof e.stopImmediatePropagation === 'function') {
     e.stopImmediatePropagation();
    }
    ixirAddDomainToCart(jQuery(node));
   }, true);
  }

  ixirBindForm();
  window.setTimeout(ixirBindForm, 0);
  window.setTimeout(ixirBindForm, 400);

  jQuery('#moreSuggestions').off('click').on('click', function(e) {
   e.preventDefault();
   var hidden = jQuery('#domainSuggestions .domain-suggestion.clone:hidden');
   hidden.slice(0, 6).css('display', 'flex');
   if (!jQuery('#domainSuggestions .domain-suggestion.clone:hidden').length) {
    jQuery('div.more-suggestions').hide();
   }
  });

  {if $lookupTerm && !$invalid}
  ixirShowResults();
  ixirRunDomainSearch();
  jQuery(function() {
   ixirScheduleScrollPastHero();
  });
  {/if}
  {if $invalid}
  ixirShowResults();
  jQuery('#primaryLookupSearching').hide();
  jQuery('#primaryLookupResult').removeClass('w-hidden').show().children().hide();
  jQuery('.domain-invalid').show();
  {/if}

  (function initIxirHeroFill() {
   var hero = document.getElementById('home-banner');
   if (!hero) {
    return;
   }

   function apply() {
    var offsetY = Math.max(0, Math.round(hero.getBoundingClientRect().top + (window.pageYOffset || window.scrollY ||
     0)));
    hero.style.setProperty('--ixir-hero-offset', offsetY + 'px');
   }
   apply();
   window.addEventListener('resize', apply);
   window.addEventListener('load', apply);
  })();

  (function initIxirTldCarousel() {
   var viewport = document.getElementById('ixirDomainTlds');
   if (!viewport) {
    return;
   }
   var track = viewport.querySelector('.ixir-tld-track');
   if (!track || !track.children.length) {
    return;
   }
   var originalHTML = track.innerHTML;
   var x = 0;
   var setWidth = 0;
   var dragging = false;
   var paused = false;
   var startX = 0;
   var startOffset = 0;
   var lastX = 0;
   var velocity = 0;
   var resumeTimer = null;
   var reduceMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
   var speed = reduceMotion ? 0 : 0.45;

   function build() {
    var keep = x;
    track.innerHTML = originalHTML;
    var baseWidth = track.scrollWidth;
    var need = Math.max(2, Math.ceil((viewport.clientWidth * 2) / Math.max(baseWidth, 1)) + 1);
    var i;
    var html = originalHTML;
    for (i = 1; i < need; i++) {
     html += originalHTML;
    }
    track.innerHTML = html + html;
    setWidth = track.scrollWidth / 2;
    x = keep;
    apply();
   }

   function wrap() {
    if (!setWidth) {
     return;
    }
    while (x <= -setWidth) {
     x += setWidth;
    }
    while (x > 0) {
     x -= setWidth;
    }
   }

   function apply() {
    wrap();
    track.style.transform = 'translate3d(' + x + 'px,0,0)';
   }

   function tick() {
    if (!dragging && !paused && speed) {
     x -= speed;
     apply();
    }
    window.requestAnimationFrame(tick);
   }

   function endDrag() {
    if (!dragging) {
     return;
    }
    dragging = false;
    viewport.classList.remove('is-dragging');
    x += velocity * 10;
    apply();
    window.clearTimeout(resumeTimer);
    resumeTimer = window.setTimeout(function() {
     if (!dragging) {
      paused = false;
     }
    }, 350);
   }
   viewport.addEventListener('pointerdown', function(e) {
    if (e.pointerType === 'mouse' && e.button !== 0) {
     return;
    }
    dragging = true;
    paused = true;
    startX = e.clientX;
    startOffset = x;
    lastX = e.clientX;
    velocity = 0;
    viewport.classList.add('is-dragging');
    if (viewport.setPointerCapture) {
     viewport.setPointerCapture(e.pointerId);
    }
    e.preventDefault();
   });
   viewport.addEventListener('pointermove', function(e) {
    if (!dragging) {
     return;
    }
    velocity = e.clientX - lastX;
    lastX = e.clientX;
    x = startOffset + (e.clientX - startX);
    apply();
   });
   viewport.addEventListener('pointerup', endDrag);
   viewport.addEventListener('pointercancel', endDrag);
   viewport.addEventListener('pointerenter', function(e) {
    if (e.pointerType === 'mouse' && !dragging) {
     paused = true;
    }
   });
   viewport.addEventListener('pointerleave', function(e) {
    if (e.pointerType === 'mouse' && !dragging) {
     paused = false;
    }
   });
   window.addEventListener('resize', build);
   window.addEventListener('load', build);
   build();
   window.requestAnimationFrame(tick);
  })();

  (function initIxirDomainPrices() {
   var body = document.getElementById('ixirDomainPriceBody');
   var pager = document.getElementById('ixirDomainPricePager');
   var search = document.getElementById('ixirDomainPriceSearch');
   var table = body ? body.closest('table') : null;
   if (!body || !pager) {
    return;
   }
   var rows = Array.prototype.slice.call(body.querySelectorAll('tr'));
   var perPage = 5;
   var page = 1;
   var sortKey = '';
   var sortDir = 'asc';

   function value(row, key) {
    var raw = row.getAttribute('data-' + key) || '';
    if (key === 'tld') {
     return raw.toLowerCase();
    }
    return parseFloat(raw) || 0;
   }

   function filtered() {
    var q = (search && search.value ? search.value : '').toLowerCase().replace(/^\s+|\s+$/g, '');
    var list = !q ? rows.slice() : rows.filter(function(row) {
     return (row.getAttribute('data-tld') || row.textContent || '').toLowerCase().indexOf(q) !== -1;
    });
    if (!sortKey) {
     return list;
    }
    return list.sort(function(a, b) {
     var av = value(a, sortKey);
     var bv = value(b, sortKey);
     if (av < bv) {
      return sortDir === 'asc' ? -1 : 1;
     }
     if (av > bv) {
      return sortDir === 'asc' ? 1 : -1;
     }
     return 0;
    });
   }

   function render() {
    var list = filtered();
    var pages = Math.max(1, Math.ceil(list.length / perPage));
    if (page > pages) {
     page = pages;
    }
    rows.forEach(function(row) {
     row.style.display = 'none';
    });
    var start = (page - 1) * perPage;
    list.slice(start, start + perPage).forEach(function(row) {
     row.style.display = '';
    });
    pager.innerHTML = '';
    if (pages <= 1) {
     pager.style.display = 'none';
     return;
    }
    pager.style.display = 'flex';
    var prev = document.createElement('button');
    prev.type = 'button';
    prev.setAttribute('aria-label', 'Önceki sayfa');
    prev.innerHTML = '<i class="fas fa-chevron-left" aria-hidden="true"></i>';
    prev.disabled = page <= 1;
    prev.addEventListener('click', function() {
     if (page > 1) {
      page -= 1;
      render();
     }
    });
    pager.appendChild(prev);
    var next = document.createElement('button');
    next.type = 'button';
    next.setAttribute('aria-label', 'Sonraki sayfa');
    next.innerHTML = '<i class="fas fa-chevron-right" aria-hidden="true"></i>';
    next.disabled = page >= pages;
    next.addEventListener('click', function() {
     if (page < pages) {
      page += 1;
      render();
     }
    });
    pager.appendChild(next);
   }

   if (table) {
    Array.prototype.forEach.call(table.querySelectorAll('th[data-sort]'), function(th) {
     th.addEventListener('click', function() {
      var key = th.getAttribute('data-sort') || '';
      if (sortKey === key) {
       sortDir = sortDir === 'asc' ? 'desc' : 'asc';
      } else {
       sortKey = key;
       sortDir = 'asc';
      }
      Array.prototype.forEach.call(table.querySelectorAll('th[data-sort]'), function(item) {
       item.classList.toggle('is-sorted', item === th);
       item.classList.toggle('is-desc', item === th && sortDir === 'desc');
      });
      page = 1;
      render();
     });
    });
   }
   if (search) {
    search.addEventListener('input', function() {
     page = 1;
     render();
    });
   }
   render();
  })();

  ixirBindSpotSlider();
  ixirRenderSpotSlider();
 })();
</script>