{if $templatefile != 'clientareahome' && $templatefile != 'clientareaproducts' && $templatefile|regex_replace:'#^clientareadomain.*#':'clientareadomain' != 'clientareadomain' && $templatefile != 'user-security' && $templatefile != 'affiliates' && $templatefile != 'affiliatessignup' && $templatefile != 'clientareaaddfunds' && $templatefile != 'supportticketslist' && $templatefile != 'supportticketsubmit-stepone' && $templatefile != 'supportticketsubmit-steptwo' && $templatefile != 'serverstatus' && $templatefile != 'announcements' && $templatefile != 'viewannouncement' && $templatefile != 'knowledgebase' && $templatefile != 'knowledgebasecat' && $templatefile != 'knowledgebasearticle' && $templatefile != 'clientareainvoices' && $templatefile != 'clientareaemails' && $templatefile != 'whois-sorgulama' && !$ixirCorporate && !$ixirDomainSearchPage && !$ixirDomainTransferPage && !($templatefile == 'product-landing' && ($ixirPageSlug == 'linux-hosting' || $ixirPageSlug == 'windows-hosting' || $ixirPageSlug == 'wordpress-hosting' || $ixirPageSlug == 'developer-hosting' || $ixirPageSlug == 'cloud-drive' || $ixirPageSlug == 'kurumsal-mail-hosting' || $ixirPageSlug == 'kurumsal-mail-server' || $ixirPageSlug == 'linux-reseller-hosting' || $ixirPageSlug == 'windows-reseller-hosting' || $ixirPageSlug == 'cloud-server' || $ixirPageSlug == 'dedicated-server' || $ixirPageSlug == 'colocation' || $ixirPageSlug == 'pci-tarama' || $ixirPageSlug == 'ek-servisler' || $ixirPageSlug == 'server-servisleri' || $ixirPageSlug == 'antispam' || $ixirPageSlug == 'outbound-mail-gateway' || $ixirPageSlug == 'site-pratik' || $ixirPageSlug == 'ssl-sertifikalari')) && ($templatefile != 'homepage' || $twitterusername || $announcements)}
 </div>
 {if !$inShoppingCart && $secondarySidebar && $secondarySidebar->hasChildren()}
  <div class="col-md-3 pull-md-left sidebar sidebar-secondary">
   {include file="$template/includes/sidebar.tpl" sidebar=$secondarySidebar}
  </div>
 {/if}
 <div class="clearfix"></div>
 </div>
 </div>
 </section>
{/if}

{if $templatefile == 'homepage'}
 {include file="$template/components/home/ixir-next/ixir-next.tpl"}
{/if}

{if !$ixirIsAuthPage && !$showingLoginPage && $templatefile != 'login' && $templatefile != 'clientregister' && $templatefile != 'password-reset' && $templatefile != 'clientareahome' && $templatefile != 'clientareaproducts' && $templatefile|regex_replace:'#^clientareadomain.*#':'clientareadomain' != 'clientareadomain' && $templatefile != 'user-security' && $templatefile != 'affiliates' && $templatefile != 'affiliatessignup' && $templatefile != 'clientareaaddfunds' && $templatefile != 'supportticketslist' && $templatefile != 'supportticketsubmit-stepone' && $templatefile != 'supportticketsubmit-steptwo' && $templatefile != 'serverstatus' && $templatefile != 'announcements' && $templatefile != 'viewannouncement' && $templatefile != 'knowledgebase' && $templatefile != 'knowledgebasecat' && $templatefile != 'knowledgebasearticle' && $templatefile != 'clientareainvoices' && $templatefile != 'clientareaemails' && $filename != 'ixir-hesabim' && $filename != 'register'}
 {include file="$template/components/help/help.tpl"}
{/if}

{include file="$template/components/footer/footer.tpl"}

<div id="fullpage-overlay" class="hidden">
 <div class="outer-wrapper">
  <div class="inner-wrapper">
   <img src="{$WEB_ROOT}/assets/img/overlay-spinner.svg">
   <br>
   <span class="msg"></span>
  </div>
 </div>
</div>

<div class="modal system-modal fade" id="modalAjax" tabindex="-1" role="dialog" aria-hidden="true">
 <div class="modal-dialog">
  <div class="modal-content panel-primary">
   <div class="modal-header panel-heading">
    <button type="button" class="close" data-dismiss="modal">
     <span aria-hidden="true">&times;</span>
     <span class="sr-only">{$LANG.close}</span>
    </button>
    <h4 class="modal-title"></h4>
   </div>
   <div class="modal-body panel-body">
    {$LANG.loading}
   </div>
   <div class="modal-footer panel-footer">
    <div class="pull-left loader">
     <i class="fas fa-circle-notch fa-spin"></i>
     {$LANG.loading}
    </div>
    <button type="button" class="btn btn-default" data-dismiss="modal">
     {$LANG.close}
    </button>
    <button type="button" class="btn btn-primary modal-submit">
     {$LANG.submit}
    </button>
   </div>
  </div>
 </div>
</div>

{include file="$template/includes/generate-password.tpl"}

<script>
 {literal}
  (function() {
   function getStickyOffset() {
    var bottom = 0;
    var selectors = ['.ixir-header', '.mobile-header', '.news-bar'];
    for (var i = 0; i < selectors.length; i++) {
     var el = document.querySelector(selectors[i]);
     if (!el || el.classList.contains('is-hidden')) continue;
     var style = window.getComputedStyle(el);
     if (style.display === 'none' || style.visibility === 'hidden' || style.position !== 'fixed') continue;
     var rect = el.getBoundingClientRect();
     if (rect.height > 0 && rect.bottom > bottom) bottom = rect.bottom;
    }
    return Math.ceil(bottom);
   }

   function cleanHashFromUrl() {
    if (window.location.hash && (window.location.hash.indexOf('ixir-') !== -1 || window.location.hash ===
      '#ixir-wh-plans')) {
     if (window.history && window.history.replaceState) {
      window.history.replaceState(null, document.title, window.location.pathname + window.location.search);
     }
    }
   }

   cleanHashFromUrl();
   if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', cleanHashFromUrl);
   }
   window.addEventListener('load', cleanHashFromUrl);
   window.addEventListener('hashchange', cleanHashFromUrl);

   document.addEventListener('click', function(e) {
    var link = e.target.closest('a');
    if (!link) return;

    var href = link.getAttribute('href');
    if (!href) return;

    var hashIndex = href.indexOf('#');
    if (hashIndex === -1) return;

    var hash = href.slice(hashIndex);
    if (!hash || hash === '#' || hash.length < 2) return;

    if (link.hasAttribute('data-toggle') || link.getAttribute('role') === 'tab') return;

    var targetId = hash.slice(1);
    var targetEl = document.getElementById(targetId);
    if (!targetEl) return;

    var linkPath = (link.pathname || '').replace(/\/+$/, '');
    var currPath = (window.location.pathname || '').replace(/\/+$/, '');
    if (link.origin && link.origin !== window.location.origin) return;
    if (linkPath && linkPath !== currPath && href.charAt(0) !== '#') return;

    var alreadyPrevented = e.defaultPrevented;
    e.preventDefault();

    if (!alreadyPrevented) {
     if (e.metaKey || e.ctrlKey || e.shiftKey || e.altKey || (e.button !== undefined && e.button !== 0)) return;
     var y = window.pageYOffset || document.documentElement.scrollTop || 0;
     var dest = Math.max(0, Math.round(targetEl.getBoundingClientRect().top + y - getStickyOffset()));
     var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
     if (reduce || Math.abs(dest - y) < 2) {
      window.scrollTo(0, dest);
     } else {
      window.scrollTo({
       top: dest,
       behavior: 'smooth'
      });
     }
    }

    cleanHashFromUrl();
   }, false);
  })();
 {/literal}
</script>

{if $templatefile == 'viewcart' && !$checkout}
 <script>
  window.ixirCartConfigureUrls = {$ixirCartConfigureUrls|@json_encode nofilter};
  {literal}
   (function() {
    var planNames = {
     'budgetdev': 'Starter', 'budget dev': 'Starter', 'economydev': 'Essential', 'economy dev': 'Essential',
     'prodev': 'Advanced', 'professional dev': 'Advanced', 'extremedev': 'Premium', 'extreme dev': 'Premium',
     'budgetlin': 'Starter', 'economylin': 'Essential', 'prolin': 'Advanced', 'extremelin': 'Premium',
     'budgetwin': 'Starter', 'economywin': 'Essential', 'prowin': 'Advanced', 'extremewin': 'Premium',
     'budgetwp': 'Starter', 'ecowp': 'Growth', 'prowp': 'Advanced',
     'corelin': 'Starter', 'starterlin': 'Essential', 'premiumresellerlin': 'Advanced', 'expertresellerlin': 'Premium',
     'corewin': 'Starter', 'starterwin': 'Essential', 'premiumresellerwin': 'Advanced', 'expertresellerwin': 'Premium',
     'budgetmail': 'Starter', 'essentialmail': 'Essential', 'economymail': 'Advanced', 'professionalmail': 'Premium',
     'budgetmailserver': 'Starter', 'economymailserver': 'Essential', 'professionalmailserver': 'Advanced', 'expertmailserver': 'Premium',
     'budgetcloud': 'Starter', 'economycloud': 'Essential', 'premiumcloud': 'Advanced', 'expertcloud': 'Premium',
     'budgetcloudpro': 'Starter', 'economycloudpro': 'Essential', 'premiumcloudpro': 'Advanced', 'expertcloudpro': 'Premium',
     'cloud drive sprinkle': 'Starter', 'cloud drive thunderstrom': 'Growth', 'cloud drive typhoon': 'Advanced',
     'budgetantispam': 'Starter', 'essentialantispam': 'Essential', 'economyantispam': 'Advanced', 'professionalantispam': 'Premium',
     'budgetoutbound': 'Starter', 'economyoutbound': 'Growth', 'professionaloutbound': 'Advanced',
     'sitepratikstarter': 'Starter', 'sitepratikgrowth': 'Growth', 'sitepratikadvanced': 'Advanced',
     'budgetmanagement': 'Starter', 'economymanagement': 'Growth', 'advancedmanagement': 'Advanced'
    };

    function planLabel(name) {
     var key = String(name || '').replace(/\s+/g, ' ').trim().toLowerCase();
     return planNames[key] || name;
    }

    function plain(node) {
     if (!node) return '';
     var copy = node.cloneNode(true);
     var controls = copy.querySelectorAll('a, button');
     for (var i = 0; i < controls.length; i++) controls[i].remove();
     return copy.textContent.replace(/\s+/g, ' ').trim();
    }

    function parseMoney(text) {
     var cleaned = String(text || '').replace(/[^\d,.\-]/g, '');
     if (!cleaned) return NaN;
     var comma = cleaned.lastIndexOf(',');
     var dot = cleaned.lastIndexOf('.');
     if (comma > -1 && dot > -1) {
      cleaned = comma > dot ? cleaned.replace(/\./g, '').replace(',', '.') : cleaned.replace(/,/g, '');
     } else if (comma > -1) {
      var bits = cleaned.split(',');
      cleaned = bits[bits.length - 1].length === 2 ? cleaned.replace(',', '.') : cleaned.replace(/,/g, '');
     }
     return parseFloat(cleaned);
    }

    function stripCurrency(text) {
     return String(text || '')
      .replace(/^\s*(?:₺|TL|TRY|USD|EUR|GBP|\$|€|£)\s*/i, '')
      .replace(/\s*(?:₺|TL|TRY|USD|EUR|GBP|\$|€|£)\s*$/i, '')
      .trim();
    }

    function formatMoney(sample, value) {
     var commaDecimal = String(sample).lastIndexOf(',') > String(sample).lastIndexOf('.');
     var fixed = Math.abs(value).toFixed(2).split('.');
     var whole = fixed[0].replace(/\B(?=(\d{3})+(?!\d))/g, commaDecimal ? '.' : ',');
     return (value < 0 ? '-' : '') + '₺' + whole + (commaDecimal ? ',' : '.') + fixed[1];
    }

    function taxRate() {
     var nodes = [
      document.querySelector('.ixir-cart-totals'),
      document.getElementById('orderSummary')
     ];
     for (var i = 0; i < nodes.length; i++) {
      if (!nodes[i]) continue;
      var match = nodes[i].textContent.match(/\(\%\s*([0-9]+(?:[.,][0-9]+)?)\)/) ||
       nodes[i].textContent.match(/([0-9]+(?:[.,][0-9]+)?)\s*%/);
      if (match) return parseFloat(match[1].replace(',', '.')) / 100;
     }
     return 0;
    }

    function cycleMonths(text) {
     var t = String(text || '').toLocaleLowerCase('tr-TR').replace(/\s+/g, ' ').trim();
     if (!t) return 0;
     var num = parseInt((t.match(/(\d+)/) || [])[1] || '0', 10);
     if (/ayl[ıi]k/.test(t)) return num > 0 ? num : 1;
     if (/y[ıi]l/.test(t)) return (num > 0 ? num : 1) * 12;
     return 0;
    }

    function normalizeCycleLabel(text) {
     var t = String(text || '').replace(/\s+/g, ' ').trim();
     if (!t) return '';
     var yearMatch = t.match(/^(\d+)\s*[Yy][ıiİI]l(?:l[ıiİI]k)?$/);
     if (yearMatch) return yearMatch[1] + ' Yıllık';
     if (/^[Yy][ıiİI]ll[ıiİI]k$/.test(t)) return '1 Yıllık';
     return t;
    }

    function productCycleMonths(row) {
     if (!row) return 0;
     var cycleEl = row.querySelector('.ixir-cart-main .ixir-cart-cycle');
     var text = cycleEl ? cycleEl.textContent : '';
     return cycleMonths(text) || 36;
    }

    function addonMonthsFromEl(cycleEl) {
     if (!cycleEl) return 1;
     var attr = parseInt(cycleEl.getAttribute('data-ixir-months') || '0', 10);
     if (attr > 0) return attr;
     return cycleMonths(cycleEl.textContent) || 1;
    }

    function addonPeriodTotal(unit, addonMonths, productMonths, noScale, cycleEl) {
     if (noScale) return Math.round(unit * 100) / 100;
     if (cycleEl) {
      var dbPeriod = parseMoney(cycleEl.getAttribute('data-ixir-period') || '');
      if (!isNaN(dbPeriod) && dbPeriod > 0) return Math.round(dbPeriod * 100) / 100;
     }
     var months = addonMonths > 0 ? addonMonths : 1;
     var hostMonths = productMonths > 0 ? productMonths : 36;
     var factor = Math.max(1, Math.round(hostMonths / months));
     return Math.round(unit * factor * 100) / 100;
    }

    function addonNoScale(el) {
     if (!el) return false;
     if (el.getAttribute('data-ixir-once') === '1') return true;
     var cycleEl = el.querySelector ? el.querySelector('.ixir-cart-cycle') : null;
     if (cycleEl && cycleEl.getAttribute('data-ixir-once') === '1') return true;
     var nameEl = el.querySelector ? el.querySelector('.ixir-cart-name, .ixir-cart-product-copy') : null;
     var name = nameEl ? String(nameEl.textContent || '').toLocaleLowerCase('tr-TR') : '';
     return /ssl|certificate|\bcert\b/.test(name);
    }

    function taxInclusive() {
     return !!document.querySelector('#order-standard_cart[data-ixir-tax-inclusive="1"]');
    }

    function cartUnitSubtotal(includeDomain) {
     if (typeof includeDomain === 'undefined') includeDomain = true;
     var total = 0;
     var rows = document.querySelectorAll('#order-standard_cart .view-cart-items > .ixir-cart-row');
     for (var i = 0; i < rows.length; i++) {
      var row = rows[i];
      var kind = row.getAttribute('data-ixir-kind') || '';
      var mainPrice = row.querySelector('.ixir-cart-main > .ixir-cart-price');
      var amount = parseMoney(mainPrice ? mainPrice.textContent : '');
      var isDomainRow = kind === 'register' || kind === 'transfer' || kind === 'renew';
      if (!isNaN(amount) && (includeDomain || !isDomainRow)) total += amount;
      if (isDomainRow) continue;
      var hostMonths = productCycleMonths(row);
      var addonRows = row.querySelectorAll('.ixir-cart-addon');
      for (var a = 0; a < addonRows.length; a++) {
       var unitEl = addonRows[a].querySelector('.ixir-cart-price');
       var cycleEl = addonRows[a].querySelector('.ixir-cart-cycle');
       var unit = parseMoney(unitEl ? unitEl.textContent : '');
       if (isNaN(unit)) continue;
       if (addonRows[a].classList.contains('is-domain')) {
        if (includeDomain) total += unit;
       } else {
        total += addonPeriodTotal(unit, addonMonthsFromEl(cycleEl), hostMonths, addonNoScale(addonRows[a]), cycleEl);
       }
      }
     }
     return Math.round(total * 100) / 100;
    }

    function paintGroupLineTotals() {
     var rate = taxRate() || 0.2;
     var rows = document.querySelectorAll('#order-standard_cart .view-cart-items > .ixir-cart-row');
     for (var i = 0; i < rows.length; i++) {
      var row = rows[i];
      var kind = row.getAttribute('data-ixir-kind') || '';
      var priceEl = row.querySelector('.ixir-cart-main > .ixir-cart-price');
      var totalEl = row.querySelector('.ixir-cart-main > .ixir-cart-total');
      if (!priceEl || !totalEl) continue;
      var unit = parseMoney(priceEl.textContent);
      if (isNaN(unit)) continue;
      var sample = priceEl.textContent;
      priceEl.textContent = formatMoney(sample, unit);
      if (kind === 'register' || kind === 'transfer' || kind === 'renew') {
       totalEl.textContent = formatMoney(sample, unit);
       continue;
      }
      var hostMonths = productCycleMonths(row);
      var group = unit;
      var addonRows = row.querySelectorAll('.ixir-cart-addon');
      for (var a = 0; a < addonRows.length; a++) {
       var addonUnitEl = addonRows[a].querySelector('.ixir-cart-price');
       var addonTotalEl = addonRows[a].querySelector('.ixir-cart-total');
       var addonCycleEl = addonRows[a].querySelector('.ixir-cart-cycle');
       var addonUnit = parseMoney(addonUnitEl ? addonUnitEl.textContent : '');
       if (isNaN(addonUnit)) continue;
       addonUnitEl.textContent = formatMoney(addonUnitEl.textContent, addonUnit);
       if (addonRows[a].classList.contains('is-domain')) {
        if (addonTotalEl) addonTotalEl.textContent = formatMoney(addonUnitEl.textContent, addonUnit);
        group += addonUnit;
        continue;
       }
       var periodTotal = addonPeriodTotal(addonUnit, addonMonthsFromEl(addonCycleEl), hostMonths, addonNoScale(addonRows[a]), addonCycleEl);
       if (addonTotalEl) addonTotalEl.textContent = formatMoney(addonUnitEl.textContent, periodTotal);
       group += periodTotal;
      }
      totalEl.textContent = formatMoney(sample, Math.round(group * (taxInclusive() ? 1 : 1 + rate) * 100) / 100);
     }
    }

    function cartPageUrl() {
     var base = (typeof whmcsBaseUrl === 'string' ? whmcsBaseUrl : '').replace(/\/$/, '');
     return base + '/sepet';
    }

    function findDomainPriceEls(domainName) {
     var key = String(domainName || '').toLowerCase();
     var lines = document.querySelectorAll('#order-standard_cart .ixir-cart-addon.is-domain');
     for (var i = 0; i < lines.length; i++) {
      var bound = (lines[i].getAttribute('data-ixir-domain') || '').toLowerCase();
      if (!bound) {
       var desc = lines[i].querySelector('.ixir-cart-desc');
       bound = desc ? desc.textContent.replace(/\s+/g, ' ').trim().toLowerCase() : '';
      }
      if (bound === key) {
       return {
        price: lines[i].querySelector('.ixir-cart-price'),
        total: lines[i].querySelector('.ixir-cart-total')
       };
      }
     }
     var rows = document.querySelectorAll('#order-standard_cart .ixir-cart-row[data-ixir-kind="register"], #order-standard_cart .ixir-cart-row[data-ixir-kind="transfer"]');
     for (var r = 0; r < rows.length; r++) {
      var bound = (rows[r].getAttribute('data-ixir-domain') || '').toLowerCase();
      if (bound !== key) continue;
      return {
       price: rows[r].querySelector('.ixir-cart-main > .ixir-cart-price'),
       total: rows[r].querySelector('.ixir-cart-main > .ixir-cart-total')
      };
     }
     return null;
    }

    function paintDomainPrice(domainName, price) {
     if (!domainName || !price) return;
     var els = findDomainPriceEls(domainName);
     if (!els || !els.price) return;
     var sample = els.price.textContent || price;
     var amount = parseMoney(price);
     var shown = !isNaN(amount) ? formatMoney(sample, amount) : stripCurrency(price);
     els.price.textContent = shown;
     if (els.total) els.total.textContent = shown;
     paintTotals();
    }

    function paintRowPrice(row, price) {
     if (!row || !price) return;
     if (row.classList.contains('is-domain')) {
      var priceEl = row.querySelector('.ixir-cart-price');
      var totalEl = row.querySelector('.ixir-cart-total');
      var sample = (priceEl && priceEl.textContent) ? priceEl.textContent : price;
      var amount = parseMoney(price);
      var shown = !isNaN(amount) ? formatMoney(sample, amount) : stripCurrency(price);
      if (priceEl) priceEl.textContent = shown;
      if (totalEl) totalEl.textContent = shown;
      paintTotals();
      return;
     }
     var priceEl = row.querySelector('.ixir-cart-main > .ixir-cart-price') || row.querySelector('.ixir-cart-price');
     var sample = (priceEl && priceEl.textContent) ? priceEl.textContent : price;
     var amount = parseMoney(price);
     var shown = !isNaN(amount) ? formatMoney(sample, amount) : stripCurrency(price);
     if (priceEl) priceEl.textContent = shown;
     paintTotals();
    }

    function linePriceFromItem(item) {
     var priceNode = item && item.querySelector('.item-price span:not(.cycle)');
     return priceNode ? priceNode.textContent.replace(/\s+/g, ' ').trim() : '';
    }

    function findCartItem(doc, kind, key) {
     var items = doc.querySelectorAll('#order-standard_cart .view-cart-items .item');
     for (var i = 0; i < items.length; i++) {
      if (kind === 'domain') {
       var itemKind = items[i].getAttribute('data-ixir-kind') || '';
       if (itemKind !== 'register' && itemKind !== 'transfer') continue;
       var domain = items[i].querySelector('.item-domain');
       if (domain && domain.textContent.replace(/\s+/g, ' ').trim().toLowerCase() === String(key).toLowerCase()) return items[i];
       continue;
      }
      var remove = items[i].querySelector('.btn-remove-from-cart');
      var source = remove ? ((remove.getAttribute('onclick') || '') + ' ' + (remove.getAttribute('href') || '')) : '';
      if (new RegExp("removeItem\\(\\s*['\"]p['\"]\\s*,\\s*['\"]?" + key + "['\"]?\\s*\\)").test(source)) return items[i];
     }
     return null;
    }

    function plainAmount(text) {
     var amount = parseMoney(text);
     return !isNaN(amount) ? formatMoney(text, amount) : stripCurrency(text);
    }

    function paintTotals() {
     paintGroupLineTotals();
     var ids = ['ixirSubtotal', 'ixirDiscount', 'ixirTax', 'ixirTax2', 'ixirGrand'];
     for (var i = 0; i < ids.length; i++) {
      var node = document.getElementById(ids[i]);
      if (node) node.textContent = plainAmount(node.textContent);
     }
     var rate = taxRate() || 0.2;
     var taxEl = document.getElementById('ixirTax');
     var grandEl = document.getElementById('ixirGrand');
     var subtotalEl = document.getElementById('ixirSubtotal');
     var discountEl = document.getElementById('ixirDiscount');
     if (!taxEl || !subtotalEl) return;
     var unitSum = cartUnitSubtotal(true);
     var inclusive = taxInclusive();
     if (inclusive && !(unitSum > 0)) return;
     var subtotal = unitSum > 0 ? unitSum : parseMoney(subtotalEl.textContent);
     if (isNaN(subtotal)) return;
     var discount = discountEl ? Math.abs(parseMoney(discountEl.textContent) || 0) : 0;
     var taxable = Math.max(0, subtotal - discount);
     var tax = Math.round(taxable * rate * 100) / 100;
     var grand = Math.round((taxable + tax) * 100) / 100;
     if (inclusive) {
      grand = taxable;
      tax = Math.round((grand - grand / (1 + rate)) * 100) / 100;
      subtotal = Math.round((grand - tax + discount) * 100) / 100;
     }
     var sample = subtotalEl.textContent || '0,00';
     subtotalEl.textContent = formatMoney(sample, subtotal);
     taxEl.textContent = formatMoney(sample, tax);
     var taxTotal1 = document.getElementById('taxTotal1');
     if (taxTotal1) taxTotal1.textContent = taxEl.textContent;
     var subtotalMirror = document.getElementById('subtotal');
     if (subtotalMirror) subtotalMirror.textContent = subtotalEl.textContent;
     if (grandEl) {
      grandEl.textContent = formatMoney(sample, grand);
      var due = document.getElementById('totalDueToday');
      if (due) due.textContent = grandEl.textContent;
     }
    }

    function applySummary(doc) {
     var ids = ['subtotal', 'discount', 'taxTotal1', 'taxTotal2', 'totalDueToday'];
     var mirrors = { subtotal: 'ixirSubtotal', discount: 'ixirDiscount', taxTotal1: 'ixirTax', taxTotal2: 'ixirTax2', totalDueToday: 'ixirGrand' };
     for (var i = 0; i < ids.length; i++) {
      var next = doc.getElementById(ids[i]);
      var current = document.getElementById(ids[i]);
      var text = next ? next.textContent.replace(/\s+/g, ' ').trim() : '';
      if (next && current) current.textContent = text;
      var mirror = document.getElementById(mirrors[ids[i]]);
      if (mirror && text) mirror.textContent = plainAmount(text);
     }
     var recurring = ['recurringMonthly', 'recurringQuarterly', 'recurringSemiAnnually', 'recurringAnnually', 'recurringBiennially', 'recurringTriennially'];
     for (var r = 0; r < recurring.length; r++) {
      var nextRecurring = doc.getElementById(recurring[r]);
      var currentRecurring = document.getElementById(recurring[r]);
      if (!nextRecurring || !currentRecurring) continue;
      currentRecurring.style.display = nextRecurring.style.display;
      var cost = nextRecurring.querySelector('.cost');
      var live = currentRecurring.querySelector('.cost');
      if (cost && live) live.textContent = cost.textContent.replace(/\s+/g, ' ').trim();
     }
     paintTotals();
    }

    var priceRefresh = 0;
    function refreshCartPrices(kind, key, row, fallbackPrice) {
     if (kind === 'domain') {
      if (fallbackPrice) paintDomainPrice(key, fallbackPrice);
     } else if (fallbackPrice) {
      paintRowPrice(row, fallbackPrice);
     }
     var ticket = ++priceRefresh;
     if (row) row._ixirPriceTicket = ticket;
     return fetch(cartPageUrl(), { credentials: 'same-origin', cache: 'no-store' })
      .then(function(response) { return response.text(); })
      .then(function(html) {
       var doc = new DOMParser().parseFromString(html, 'text/html');
       if (kind === 'domain') {
        var domainPrice = linePriceFromItem(findCartItem(doc, 'domain', key));
        if (domainPrice) paintDomainPrice(key, domainPrice);
       } else if (!row || row._ixirPriceTicket === ticket) {
        var price = linePriceFromItem(findCartItem(doc, kind, key));
        if (price) paintRowPrice(row, price);
       }
       if (ticket === priceRefresh) applySummary(doc);
      });
    }

    function paintMiniMeta(type, index, label) {
     var links = document.querySelectorAll('.ixir-cart-item-remove');
     for (var i = 0; i < links.length; i++) {
      if (links[i].getAttribute('data-type') !== type) continue;
      if (String(links[i].getAttribute('data-index')) !== String(index)) continue;
      if ((links[i].getAttribute('data-indexes') || String(index)) !== String(index)) continue;
      var meta = links[i].closest('li') && links[i].closest('li').querySelector('.ixir-cart-item-meta');
      if (meta) meta.textContent = label;
     }
    }

  function isAddonCartItem(item) {
   if (!item) return false;
   if ((item.getAttribute('data-ixir-kind') || '') === 'addon') return true;
   var group = plain(item.querySelector('.item-group')).toLocaleLowerCase('tr-TR');
   if (group === 'eklenti' || group === 'addon' || group.indexOf('eklenti') === 0) return true;
   if (item.querySelector('.btn-remove-from-cart')) return false;
   return false;
  }

  function extrasToggleLabel(row) {
   if (!row) return 'Domain & Eklenti';
   var hasDomain = !!row.querySelector('.ixir-cart-addon.is-domain');
   var addonCount = row.querySelectorAll('.ixir-cart-addon:not(.is-domain)').length;
   if (hasDomain && addonCount) return 'Domain & Eklenti';
   if (hasDomain) return 'Domain';
   if (addonCount === 1) return '1 eklenti';
   if (addonCount > 1) return addonCount + ' eklenti';
   return 'Domain & Eklenti';
  }

  function bindAddonToggle(row) {
   if (!row || !row.classList.contains('has-addons')) return;
   var wrap = row.querySelector('.ixir-cart-addons');
   var nameRow = row.querySelector('.ixir-cart-main .ixir-cart-name');
   if (!wrap || !nameRow) return;
   var label = extrasToggleLabel(row);
   var btn = nameRow.querySelector('.ixir-cart-addons-toggle');
   if (!btn) {
    btn = document.createElement('button');
    btn.type = 'button';
    btn.className = 'ixir-cart-addons-toggle';
    btn.setAttribute('aria-expanded', 'false');
    btn.innerHTML = '<span class="ixir-cart-addons-count"></span><i class="fas fa-chevron-down" aria-hidden="true"></i>';
    nameRow.appendChild(btn);
    wrap.hidden = true;
    row.classList.add('addons-collapsed');
   }
   if (!btn.getAttribute('data-ixir-bound')) {
    btn.setAttribute('data-ixir-bound', '1');
    btn.addEventListener('click', function(event) {
     event.preventDefault();
     event.stopPropagation();
     var collapsed = row.classList.toggle('addons-collapsed');
     wrap.hidden = collapsed;
     btn.setAttribute('aria-expanded', collapsed ? 'false' : 'true');
     var tip = collapsed ? 'Detayları göster' : 'Detayları gizle';
     btn.setAttribute('aria-label', tip);
     btn.title = tip;
    });
   }
   var countEl = btn.querySelector('.ixir-cart-addons-count');
   if (countEl) countEl.textContent = label;
   if (row.classList.contains('addons-collapsed')) {
    wrap.hidden = true;
    btn.setAttribute('aria-expanded', 'false');
    btn.setAttribute('aria-label', 'Detayları göster');
    btn.title = 'Detayları göster';
   }
  }

  function bindPayButtons() {
   var buttons = document.querySelectorAll('#order-standard_cart .ixir-cart-pay[data-pay-kind]');
   for (var i = 0; i < buttons.length; i++) {
    if (buttons[i].getAttribute('data-ixir-bound')) continue;
    buttons[i].setAttribute('data-ixir-bound', '1');
    buttons[i].addEventListener('click', function() {
     var button = this;
     var url = cartAddUrl();
     if (!url || button.disabled) return;
     button.disabled = true;
     var payBase = (typeof whmcsBaseUrl === 'string' ? whmcsBaseUrl : '').replace(/\/$/, '');
     var update = new FormData();
     update.append('action', 'checkout');
     update.append('kind', button.getAttribute('data-pay-kind') || 'product');
     update.append('i', button.getAttribute('data-pay-index'));
     update.append('token', tokenValue());
     fetch(url, { method: 'POST', credentials: 'same-origin', body: update })
      .then(function(response) { return response.json(); })
      .then(function(result) {
       if (result && result.ok) {
        window.location.href = payBase + '/sepet/odeme';
        return;
       }
       button.disabled = false;
      })
      .catch(function() { button.disabled = false; });
    });
   }
  }

  function enhanceCartUi() {
   var rows = document.querySelectorAll('#order-standard_cart .ixir-cart-row.has-addons');
   for (var i = 0; i < rows.length; i++) bindAddonToggle(rows[i]);
   bindPayButtons();
   paintTotals();
   bindCycleChoices();
  }

  function ensureAddonsWrap(row) {
   var wrap = row.querySelector('.ixir-cart-addons');
   if (!wrap) {
    wrap = document.createElement('div');
    wrap.className = 'ixir-cart-addons';
    row.appendChild(wrap);
    row.classList.add('has-addons');
   }
   return wrap;
  }

  function buildDomainAddonLine(row) {
   var main = row.querySelector('.ixir-cart-main');
   if (!main) return null;
   var domainMeta = main.querySelector('.ixir-cart-group');
   var domainName = domainMeta
    ? domainMeta.textContent.replace(/\s+/g, ' ').trim()
    : ((row.getAttribute('data-ixir-domain') || '').trim());
   var line = document.createElement('div');
   line.className = 'ixir-cart-addon is-domain';
   if (domainName) line.setAttribute('data-ixir-domain', domainName.toLowerCase());

   var product = document.createElement('div');
   product.className = 'ixir-cart-product';
   var copy = document.createElement('div');
   copy.className = 'ixir-cart-product-copy';
   var nameRow = document.createElement('div');
   nameRow.className = 'ixir-cart-name';
   var nameText = document.createElement('div');
   nameText.textContent = 'Domain Kaydı';
   nameRow.appendChild(nameText);
   copy.appendChild(nameRow);
   product.appendChild(copy);

   var desc = document.createElement('div');
   desc.className = 'ixir-cart-desc';
   desc.textContent = domainName || 'Kayıt';
   var cycle = document.createElement('div');
   cycle.className = 'ixir-cart-cycle';
   var srcCycle = main.querySelector('.ixir-cart-cycle');
   if (srcCycle) {
    while (srcCycle.firstChild) cycle.appendChild(srcCycle.firstChild);
   }
   var price = document.createElement('div');
   price.className = 'ixir-cart-price';
   var srcPrice = main.querySelector('.ixir-cart-price');
   price.textContent = srcPrice ? srcPrice.textContent : '';
   var total = document.createElement('div');
   total.className = 'ixir-cart-total';
   total.textContent = price.textContent;
   var spacer = document.createElement('div');
   spacer.className = 'ixir-cart-addon-spacer';
   spacer.setAttribute('aria-hidden', 'true');
   line.appendChild(product);
   line.appendChild(desc);
   line.appendChild(cycle);
   line.appendChild(price);
   line.appendChild(total);
   line.appendChild(spacer);
   return line;
  }

  function nestDomainsUnderProducts(list) {
   var products = [];
   var domains = [];
   Array.prototype.forEach.call(list.children, function(row) {
    if (!row || !row.classList || !row.classList.contains('ixir-cart-row')) return;
    var kind = row.getAttribute('data-ixir-kind') || '';
    if (kind === 'register' || kind === 'transfer' || kind === 'renew') domains.push(row);
    else if (row.getAttribute('data-cart-index') !== null) products.push(row);
   });
   domains.forEach(function(domainRow) {
    var domainName = (domainRow.getAttribute('data-ixir-domain') || '').toLowerCase();
    if (!domainName) {
     var group = domainRow.querySelector('.ixir-cart-main .ixir-cart-group');
     if (group) domainName = group.textContent.replace(/\s+/g, ' ').trim().toLowerCase();
    }
    if (!domainName) {
     var descNode = domainRow.querySelector('.ixir-cart-main .ixir-cart-desc');
     if (descNode) domainName = descNode.textContent.replace(/\s+/g, ' ').trim().toLowerCase();
    }
    if (!domainName) return;
    var host = null;
    for (var i = 0; i < products.length; i++) {
     var bound = (products[i].getAttribute('data-ixir-domain') || '').toLowerCase();
     if (bound && bound === domainName) {
      host = products[i];
      break;
     }
    }
    if (!host) {
     for (var j = 0; j < products.length; j++) {
      if (products[j].querySelector('.ixir-cart-addon.is-domain')) continue;
      var existing = (products[j].getAttribute('data-ixir-domain') || '').toLowerCase();
      if (existing && existing !== domainName) continue;
      host = products[j];
      break;
     }
    }
    if (!host) return;
    host.setAttribute('data-ixir-domain', domainName);
    var wrap = ensureAddonsWrap(host);
    var line = buildDomainAddonLine(domainRow);
    if (!line) return;
    wrap.insertBefore(line, wrap.firstChild);
    if (domainRow.parentNode) domainRow.parentNode.removeChild(domainRow);
    bindAddonToggle(host);
   });
  }

  function buildAddonLine(item, rate) {
   var titleNode = item.querySelector('.item-title');
   var groupNode = item.querySelector('.item-group');
   var cycleNode = item.querySelector('.cycle');
   var priceNode = item.querySelector('.item-price span:not(.cycle)');
   var qty = item.querySelector('.item-qty');
   var group = plain(groupNode);
   var name = plain(titleNode);
   if (group && name.indexOf(group) === 0) {
    name = name.slice(group.length).replace(/^[\s\-–—:]+/, '').trim();
   }
   var rawPrice = priceNode ? priceNode.textContent.replace(/\s+/g, ' ').trim() : '';
   var amount = parseMoney(rawPrice);
   var price = !isNaN(amount) ? formatMoney(rawPrice, amount) : stripCurrency(rawPrice);
   var total = price;
   var cycleText = normalizeCycleLabel(cycleNode ? cycleNode.textContent.replace(/\s+/g, ' ').trim() : '');

   var row = document.createElement('div');
   row.className = 'ixir-cart-addon';

   var product = document.createElement('div');
   product.className = 'ixir-cart-product';
   var productCopy = document.createElement('div');
   productCopy.className = 'ixir-cart-product-copy';
   var nameRow = document.createElement('div');
   nameRow.className = 'ixir-cart-name';
   var nameText = document.createElement('div');
   nameText.textContent = name || group || 'Eklenti';
   nameRow.appendChild(nameText);
   if (qty) nameRow.appendChild(qty);
   productCopy.appendChild(nameRow);
   product.appendChild(productCopy);

   var descEl = document.createElement('div');
   descEl.className = 'ixir-cart-desc';
   descEl.textContent = 'Eklenti';
   var cycleEl = document.createElement('div');
   cycleEl.className = 'ixir-cart-cycle';
   cycleEl.textContent = cycleText;
   var unitMonths = cycleNode ? cycleNode.getAttribute('data-ixir-months') : '';
   if (unitMonths) cycleEl.setAttribute('data-ixir-months', unitMonths);
   if (cycleNode && cycleNode.getAttribute('data-ixir-once') === '1') {
    cycleEl.setAttribute('data-ixir-once', '1');
    row.setAttribute('data-ixir-once', '1');
   }
   var periodAttr = cycleNode ? cycleNode.getAttribute('data-ixir-period') : '';
   if (periodAttr) cycleEl.setAttribute('data-ixir-period', periodAttr);
   var priceEl = document.createElement('div');
   priceEl.className = 'ixir-cart-price';
   priceEl.textContent = price;
   var totalEl = document.createElement('div');
   totalEl.className = 'ixir-cart-total';
   totalEl.textContent = total;
   var spacer = document.createElement('div');
   spacer.className = 'ixir-cart-addon-spacer';
   spacer.setAttribute('aria-hidden', 'true');

   row.appendChild(product);
   row.appendChild(descEl);
   row.appendChild(cycleEl);
   row.appendChild(priceEl);
   row.appendChild(totalEl);
   row.appendChild(spacer);
   return row;
  }

  function buildTable() {
     var cart = document.getElementById('order-standard_cart');
     var header = cart && cart.querySelector('.view-cart-items-header');
     var list = cart && cart.querySelector('.view-cart-items');
     var title = cart && cart.querySelector('.header-lined h1');
     if (!cart || !list || list.getAttribute('data-ixir-table') === '1') return;
     var items = list.querySelectorAll('.item');
     var topCount = 0;
     for (var c = 0; c < items.length; c++) {
      if (!isAddonCartItem(items[c])) topCount++;
     }
     if (title) {
      title.textContent = 'Sepet';
      title.setAttribute('data-count', topCount ? topCount + ' ürün' : '');
     }
     if (!items.length) {
      if (header) header.style.display = 'none';
      return;
     }
     list.setAttribute('data-ixir-table', '1');
     var rate = taxRate();
     if (header) {
      header.innerHTML =
       '<div class="ixir-cart-head"><span>Ürün/Seçenek</span><span>Açıklama</span><span>Kayıt Periyodu</span><span>Birim Fiyat</span><span>Toplam Fiyat</span><span></span></div>';
      var headEl = header.firstElementChild;
      if (headEl) list.insertBefore(headEl, list.firstChild);
      header.style.display = 'none';
     }
     var lastProductRow = null;
     var productRows = [];
     for (var i = 0; i < items.length; i++) {
      var item = items[i];
      var kind = item.getAttribute('data-ixir-kind') || '';
      if (isAddonCartItem(item)) {
       if (lastProductRow) {
        var addonsWrap = lastProductRow.querySelector('.ixir-cart-addons');
        if (!addonsWrap) {
         addonsWrap = document.createElement('div');
         addonsWrap.className = 'ixir-cart-addons';
         lastProductRow.appendChild(addonsWrap);
         lastProductRow.classList.add('has-addons');
        }
        addonsWrap.appendChild(buildAddonLine(item, rate));
       }
       if (item.parentNode) item.parentNode.removeChild(item);
       continue;
      }
      var titleNode = item.querySelector('.item-title');
      var groupNode = item.querySelector('.item-group');
      var domainNode = item.querySelector('.item-domain');
      var notes = item.querySelector('small');
      var cycleNode = item.querySelector('.cycle');
      var priceNode = item.querySelector('.item-price span:not(.cycle)');
      var remove = item.querySelector('.btn-remove-from-cart');
      var qty = item.querySelector('.item-qty');
      var group = plain(groupNode);
      var name = plain(titleNode);
      if (group && name.indexOf(group) === 0) {
       name = name.slice(group.length).replace(/^[\s\-–—:]+/, '').trim();
      }
      name = planLabel(name);
      var kindLabel = { register: 'Kayıt', transfer: 'Transfer', renew: 'Yenileme' }[kind] || '';
      var desc = [];
      var domain = plain(domainNode);
      var note = plain(notes);
      if (kindLabel) {
       desc.push(kindLabel);
      } else {
       desc.push(group || 'Hosting');
       if (note) desc.push(note);
      }
      if (domain) item.setAttribute('data-ixir-domain', domain.toLowerCase());
      var rawPrice = priceNode ? priceNode.textContent.replace(/\s+/g, ' ').trim() : '';
      var amount = parseMoney(rawPrice);
      var price = !isNaN(amount) ? formatMoney(rawPrice, amount) : stripCurrency(rawPrice);
      var total = price;

      var product = document.createElement('div');
      product.className = 'ixir-cart-product';
      var nameRow = document.createElement('div');
      nameRow.className = 'ixir-cart-name';
      var nameText = document.createElement('div');
      nameText.textContent = name || group;
      nameRow.appendChild(nameText);
      if (qty) nameRow.appendChild(qty);
      var productCopy = document.createElement('div');
      productCopy.className = 'ixir-cart-product-copy';
      productCopy.appendChild(nameRow);
      if (kindLabel && domain) {
       var domainEl = document.createElement('div');
       domainEl.className = 'ixir-cart-group';
       domainEl.textContent = domain;
       productCopy.appendChild(domainEl);
      }
      product.appendChild(productCopy);

      var descEl = document.createElement('div');
      descEl.className = 'ixir-cart-desc';
      descEl.textContent = desc.join(' · ');
      var cycleText = cycleNode ? cycleNode.textContent.replace(/\s+/g, ' ').trim() : '';
      if (kindLabel) {
       var periodToggle = item.querySelector('.dropdown-toggle');
       var periodNode = item.querySelector('.cycle:not(.renewal)');
       if (periodToggle) {
        cycleText = periodToggle.textContent.replace(/\s+/g, ' ').trim();
       } else if (periodNode) {
        cycleText = periodNode.textContent.replace(/\s+/g, ' ').trim();
       }
      }
      cycleText = normalizeCycleLabel(cycleText);
      var cycleEl = document.createElement('div');
      cycleEl.className = 'ixir-cart-cycle';
      cycleEl.textContent = cycleText;
      var indexSource = remove ? ((remove.getAttribute('onclick') || '') + ' ' + (remove.getAttribute('href') || '')) :
       '';
      var indexMatch = indexSource.match(/removeItem\(\s*['"]p['"]\s*,\s*['"]?(\d+)['"]?\s*\)/) || indexSource.match(
     /[?&](?:amp;)?r=p&(?:amp;)?i=(\d+)/);
      var domainMatch = indexSource.match(/removeItem\(\s*['"]d['"]\s*,\s*['"]?(\d+)['"]?\s*\)/);
      var payKind = '';
      var payIndex = '';
      if (indexMatch) {
       payKind = 'product';
       payIndex = indexMatch[1];
       item.setAttribute('data-cart-index', payIndex);
      } else if (domainMatch && (kind === 'register' || kind === 'transfer')) {
       payKind = 'domain';
       payIndex = domainMatch[1];
      }
    var pay = null;
    if (payKind) {
     var payBase = (typeof whmcsBaseUrl === 'string' ? whmcsBaseUrl : '').replace(/\/$/, '');
     var configureUrls = window.ixirCartConfigureUrls || {};
     var configurePath = configureUrls[payIndex] || configureUrls[String(payIndex)] || '';
     if (payKind === 'product' && configurePath) {
      pay = document.createElement('a');
      pay.className = 'ixir-cart-pay';
      pay.href = configurePath.charAt(0) === '/' ? payBase + configurePath : payBase + '/' + configurePath;
      pay.innerHTML = '<i class="fas fa-pencil-alt" aria-hidden="true"></i>';
      pay.setAttribute('aria-label', 'Ürün yapılandırmasını düzenle');
      pay.title = 'Yapılandırmayı düzenle';
     } else {
      pay = document.createElement('button');
      pay.type = 'button';
      pay.className = 'ixir-cart-pay';
      pay.innerHTML = '<i class="fas fa-credit-card" aria-hidden="true"></i>';
      pay.setAttribute('aria-label', 'Yalnızca bu ürünü öde');
      pay.title = 'Yalnızca bu ürünü öde';
      pay.setAttribute('data-pay-index', payIndex);
      pay.setAttribute('data-pay-kind', payKind);
      pay.addEventListener('click', function() {
       var button = this;
       var url = cartAddUrl();
       if (!url || button.disabled) return;
       button.disabled = true;
       var update = new FormData();
       update.append('action', 'checkout');
       update.append('kind', button.getAttribute('data-pay-kind') || 'product');
       update.append('i', button.getAttribute('data-pay-index'));
       update.append('token', tokenValue());
       fetch(url, { method: 'POST', credentials: 'same-origin', body: update })
        .then(function(response) { return response.json(); })
        .then(function(result) {
         if (result && result.ok) {
          window.location.href = payBase + '/sepet/odeme';
          return;
         }
         button.disabled = false;
        })
        .catch(function() { button.disabled = false; });
      });
     }
    }
    var priceEl = document.createElement('div');
    priceEl.className = 'ixir-cart-price';
    priceEl.textContent = price;
    var totalEl = document.createElement('div');
    totalEl.className = 'ixir-cart-total';
    totalEl.textContent = total;
    if (remove) {
     remove.className = 'ixir-cart-remove';
     remove.innerHTML = '<i class="fas fa-trash-alt" aria-hidden="true"></i>';
     remove.setAttribute('aria-label', 'Kaldır');
    }

    if (remove && remove.parentNode) remove.parentNode.removeChild(remove);
    var actions = document.createElement('div');
    actions.className = 'ixir-cart-actions';
    if (remove) actions.appendChild(remove);
    if (pay) actions.appendChild(pay);
    var main = document.createElement('div');
    main.className = 'ixir-cart-main';
    main.appendChild(product);
    main.appendChild(descEl);
    main.appendChild(cycleEl);
    main.appendChild(priceEl);
    main.appendChild(totalEl);
    if (actions.childNodes.length) main.appendChild(actions);
    item.className = 'item ixir-cart-row';
    item.innerHTML = '';
    item.appendChild(main);
    if (indexMatch) {
     lastProductRow = item;
     productRows.push(item);
    } else {
     lastProductRow = null;
    }
   }
   nestDomainsUnderProducts(list);
   for (var p = 0; p < productRows.length; p++) bindAddonToggle(productRows[p]);
   var topRows = 0;
   Array.prototype.forEach.call(list.children, function(row) {
    if (row && row.classList && row.classList.contains('ixir-cart-row')) topRows++;
   });
   if (title) title.setAttribute('data-count', topRows ? topRows + ' ürün' : '');
   paintTotals();
  }

  function useTry() {
   var selects = document.querySelectorAll('#order-standard_cart select[name="currency"]');
   if (!selects.length) return;
   var select = selects[selects.length - 1];
   var option = null;
   for (var i = 0; i < select.options.length; i++) {
    var label = (select.options[i].text || '').replace(/\s+/g, ' ').toUpperCase();
    if (label.indexOf('TRY') !== -1 || /(^|[^A-Z])TL([^A-Z]|$)/.test(label)) {
     option = select.options[i];
     break;
    }
   }
   if (!option || String(select.value) === String(option.value) || !select.form) {
    try { sessionStorage.removeItem('ixirCartTry'); } catch (e) {}
    return;
   }
   try {
    if (sessionStorage.getItem('ixirCartTry') === 'done') return;
    sessionStorage.setItem('ixirCartTry', 'done');
   } catch (e) {}
   select.value = option.value;
   select.form.action = window.location.pathname.replace(/\/goruntule\/?$/, '') || '/sepet';
   select.form.submit();
  }

  function cartAddUrl() {
   var menu = document.querySelector('.ixir-cart-menu[data-cart-add]');
   return menu ? menu.getAttribute('data-cart-add') : '';
  }

  function tokenValue() {
   if (typeof window.csrfToken === 'string' && window.csrfToken) return window.csrfToken;
   if (typeof csrfToken === 'string' && csrfToken) return csrfToken;
   return '';
  }

  function bindCycleChoices() {
   var url = cartAddUrl();
   var rows = document.querySelectorAll('.ixir-cart-row[data-cart-index]');
   if (!url || !rows.length) return;
   var body = new FormData();
   body.append('action', 'cycles');
   body.append('token', tokenValue());
   fetch(url, { method: 'POST', credentials: 'same-origin', body: body })
    .then(function(response) { return response.json(); })
    .then(function(data) {
     if (!data || !data.ok || !data.items) return;
     data.items.forEach(function(item) {
      if (!item.cycles || !item.cycles.length) return;
      var row = document.querySelector('.ixir-cart-row[data-cart-index="' + item.index + '"]');
      var cell = row && row.querySelector('.ixir-cart-main .ixir-cart-cycle');
      if (!cell) return;
      var current = null;
      for (var c = 0; c < item.cycles.length; c++) {
       if (item.cycles[c].id === item.current) current = item.cycles[c];
      }
      if (!current) current = item.cycles[item.cycles.length - 1];
      cell.textContent = current.label;
      paintMiniMeta('p', item.index, current.label);
     });
    })
    .catch(function() {});
  }

  function restoreHeldCart(done) {
   var url = cartAddUrl();
   if (!url) {
    done();
    return;
   }
   var body = new FormData();
   body.append('action', 'restore');
   body.append('token', tokenValue());
   fetch(url, { method: 'POST', credentials: 'same-origin', body: body })
      .then(function(response) { return response.json(); })
      .then(function(data) {
       if (data && data.restored) {
        window.location.reload();
        return;
       }
       done();
      })
      .catch(function() { done(); });
    }

    function syncMiniCart(doc) {
     var nextMenus = doc.querySelectorAll('.ixir-cart-menu');
     var menus = document.querySelectorAll('.ixir-cart-menu');
     var painted = false;
     if (window.ixirPaintCartMenus) {
      var nextItems = [];
      var nextList = nextMenus[0] && nextMenus[0].querySelector('.ixir-cart-items');
      if (nextList) {
       Array.prototype.forEach.call(nextList.children, function(li) {
        if (!li || li.tagName !== 'LI') return;
        var nameNode = li.querySelector(':scope > .ixir-cart-item-body > .ixir-cart-item-name');
        var metaNode = li.querySelector(':scope > .ixir-cart-item-body > .ixir-cart-item-meta');
        var productNode = li.querySelector('.ixir-cart-item-product');
        var remove = li.querySelector(':scope > .ixir-cart-item-remove');
        var icon = li.querySelector(':scope > .ixir-cart-item-icon i');
        var name = '';
        if (nameNode) {
         var nameCopy = nameNode.cloneNode(true);
         var extras = nameCopy.querySelectorAll('.ixir-cart-item-addons-toggle, em');
         for (var e = 0; e < extras.length; e++) extras[e].remove();
         name = String(nameCopy.textContent || '').replace(/\s+/g, ' ').trim();
        }
        if (!name) return;
        var type = 'product';
        var iconClass = icon ? String(icon.className || '') : '';
        if (iconClass.indexOf('fa-globe') !== -1) type = 'domain';
        if (iconClass.indexOf('fa-puzzle-piece') !== -1) type = 'addon';
        var addons = [];
        Array.prototype.forEach.call(li.querySelectorAll('.ixir-cart-item-addons > li'), function(addonLi) {
         var addonName = addonLi.querySelector('.ixir-cart-item-name');
         var addonMeta = addonLi.querySelector('.ixir-cart-item-meta');
         if (!addonName) return;
         var isDomain = addonLi.classList.contains('is-domain') || !!addonLi.querySelector('.fa-globe');
         addons.push({
          type: isDomain ? 'domain' : 'addon',
          name: String(addonName.textContent || '').trim(),
          meta: addonMeta ? String(addonMeta.textContent || '').trim() : (isDomain ? '' : 'Eklenti'),
          qty: 0
         });
        });
        nextItems.push({
         type: type,
         name: name,
         product: productNode ? String(productNode.textContent || '').trim() : '',
         meta: metaNode ? String(metaNode.textContent || '').trim() : '',
         qty: 1,
         addons: addons,
         removeType: remove ? String(remove.getAttribute('data-type') || '') : '',
         removeIndex: remove ? String(remove.getAttribute('data-index') || '') : '',
         renewalType: remove ? String(remove.getAttribute('data-rt') || '') : ''
        });
       });
      }
      var nextCountNode = nextMenus[0] && nextMenus[0].querySelector('.ixir-cart-count');
      var nextCount = nextCountNode ? parseInt(String(nextCountNode.textContent || '').replace(/[^\d]/g, ''), 10) : nextItems.length;
      if (!nextList) nextCount = 0;
      window.ixirPaintCartMenus(nextItems, nextCount);
      painted = true;
     }
     if (!painted) {
      for (var i = 0; i < menus.length && i < nextMenus.length; i++) {
       var nextBlock = nextMenus[i].querySelector('.ixir-cart-items, .ixir-cart-empty');
       var currentBlock = menus[i].querySelector('.ixir-cart-items, .ixir-cart-empty');
       if (nextBlock && currentBlock) currentBlock.replaceWith(document.importNode(nextBlock, true));
       var nextCountEl = nextMenus[i].querySelector('.ixir-cart-count');
       var countNode = menus[i].querySelector('.ixir-cart-count');
       var nextClear = nextMenus[i].querySelector('.ixir-cart-clear');
       var clearNode = menus[i].querySelector('.ixir-cart-clear');
       if (nextCountEl && countNode) countNode.textContent = nextCountEl.textContent;
       if (!nextCountEl && countNode && countNode.parentNode) countNode.parentNode.removeChild(countNode);
       if (!nextClear && clearNode && clearNode.parentNode) clearNode.parentNode.removeChild(clearNode);
      }
      var nextBadge = doc.querySelector('.cart-item-count');
      var badges = document.querySelectorAll('.cart-item-count');
      if (nextBadge) {
       for (var b = 0; b < badges.length; b++) badges[b].textContent = nextBadge.textContent;
      } else {
       for (var n = 0; n < badges.length; n++) {
        if (badges[n].parentNode) badges[n].parentNode.removeChild(badges[n]);
       }
      }
     }
     try {
      var keep = {};
      document.querySelectorAll('.ixir-cart-items > li').forEach(function(li) {
       var meta = li.querySelector(':scope > .ixir-cart-item-body > .ixir-cart-item-meta');
       if (meta) keep[String(meta.textContent || '').toLowerCase().trim()] = true;
       li.querySelectorAll('.ixir-cart-item-addons .ixir-cart-item-meta, .ixir-cart-item-addons .ixir-cart-item-name').forEach(function(node) {
        keep[String(node.textContent || '').toLowerCase().trim()] = true;
       });
      });
      var remembered = JSON.parse(window.sessionStorage.getItem('ixirCartDomains') || '[]');
      if (Object.prototype.toString.call(remembered) === '[object Array]') {
       window.sessionStorage.setItem('ixirCartDomains', JSON.stringify(remembered.filter(function(name) {
        return !!keep[String(name || '').toLowerCase()];
       })));
      }
     } catch (err) {}
    }

    function renderFetchedCart(doc) {
     var currentList = document.querySelector('#order-standard_cart .view-cart-items');
     var nextList = doc.querySelector('#order-standard_cart .view-cart-items');
     if (!currentList || !nextList) return false;
     var alreadyTable = nextList.getAttribute('data-ixir-table') === '1';
     currentList.innerHTML = nextList.innerHTML;
     if (alreadyTable) {
      currentList.setAttribute('data-ixir-table', '1');
     } else {
      currentList.removeAttribute('data-ixir-table');
      buildTable();
     }
     var header = document.querySelector('#order-standard_cart .view-cart-items-header');
     if (header) header.style.display = 'none';
     enhanceCartUi();
     applySummary(doc);
     var hasItems = !!document.querySelector('#order-standard_cart .ixir-cart-row');
     var checkout = document.querySelector('#order-standard_cart .ixir-cart-checkout');
     var emptyButton = document.querySelector('#order-standard_cart .empty-cart');
     if (checkout) checkout.style.display = hasItems ? '' : 'none';
     if (emptyButton) emptyButton.style.display = hasItems ? '' : 'none';
     var title = document.querySelector('#order-standard_cart .header-lined h1');
     var rowCount = document.querySelectorAll('#order-standard_cart .ixir-cart-row').length;
     if (title) title.setAttribute('data-count', rowCount ? rowCount + ' ürün' : '');
     syncMiniCart(doc);
     return true;
    }

    function hideCartModal(modal) {
     if (!modal) return;
     modal.classList.remove('show', 'in');
     modal.style.display = 'none';
     modal.setAttribute('aria-hidden', 'true');
     modal.removeAttribute('aria-modal');
     document.body.classList.remove('modal-open');
     var backdrops = document.querySelectorAll('.modal-backdrop');
     for (var i = 0; i < backdrops.length; i++) {
      if (backdrops[i].parentNode) backdrops[i].parentNode.removeChild(backdrops[i]);
     }
     if (window.jQuery && window.jQuery.fn && window.jQuery.fn.modal) {
      try { window.jQuery(modal).modal('hide'); } catch (err) {}
     }
    }

    function clearMiniCartUi() {
     if (window.ixirForgetCartDomains) window.ixirForgetCartDomains();
     if (window.ixirPaintCartMenus) window.ixirPaintCartMenus([], 0);
    }

    function hardClearCartSession() {
     var url = cartAddUrl();
     if (!url) return Promise.resolve();
     var body = new FormData();
     body.append('action', 'clear');
     body.append('token', tokenValue());
     return fetch(url, { method: 'POST', credentials: 'same-origin', body: body, cache: 'no-store' })
      .then(function(response) { return response.json().catch(function() { return null; }); })
      .catch(function() { return null; });
    }

    function clearCartView() {
     var list = document.querySelector('#order-standard_cart .view-cart-items');
     var checkout = document.querySelector('#order-standard_cart .ixir-cart-checkout');
     var emptyButton = document.querySelector('#order-standard_cart .empty-cart');
     var title = document.querySelector('#order-standard_cart .header-lined h1');
     if (list) list.innerHTML = '<div class="view-cart-empty"><span class="ixir-empty-icon" aria-hidden="true"><i class="fas fa-shopping-cart"></i></span>Sepetiniz boş.</div>';
     if (checkout) checkout.style.display = 'none';
     if (emptyButton) emptyButton.style.display = 'none';
     if (title) title.setAttribute('data-count', '');
     clearMiniCartUi();
    }

    function dropRemovedRow() {
     var typeEl = document.getElementById('inputRemoveItemType');
     var indexEl = document.getElementById('inputRemoveItemRef');
     var type = typeEl ? typeEl.value : '';
     var index = indexEl ? indexEl.value : '';
     var pattern = new RegExp("removeItem\\(\\s*['\"]" + type + "['\"]\\s*,\\s*['\"]?" + index + "['\"]?");
     var removedDomain = '';
     var buttons = document.querySelectorAll('.ixir-cart-remove');
     for (var i = 0; i < buttons.length; i++) {
      if (!pattern.test(buttons[i].getAttribute('onclick') || '')) continue;
      var nestedDomain = buttons[i].closest('.ixir-cart-addon.is-domain');
      var row = nestedDomain || buttons[i].closest('.ixir-cart-row') || buttons[i].closest('.item');
      if (nestedDomain) {
       removedDomain = (nestedDomain.getAttribute('data-ixir-domain') || '').toLowerCase();
       var host = nestedDomain.closest('.ixir-cart-row');
       if (nestedDomain.parentNode) nestedDomain.parentNode.removeChild(nestedDomain);
       if (host) {
        var leftAddons = host.querySelectorAll('.ixir-cart-addon');
        if (!leftAddons.length) {
         host.classList.remove('has-addons', 'addons-collapsed');
         var wrap = host.querySelector('.ixir-cart-addons');
         if (wrap && wrap.parentNode) wrap.parentNode.removeChild(wrap);
         var toggle = host.querySelector('.ixir-cart-addons-toggle');
         if (toggle && toggle.parentNode) toggle.parentNode.removeChild(toggle);
        } else {
         bindAddonToggle(host);
        }
       }
       continue;
      }
      if (row) {
       var kind = row.getAttribute('data-ixir-kind') || '';
       if (kind === 'register' || kind === 'transfer' || kind === 'renew' || type === 'd') {
        removedDomain = (row.getAttribute('data-ixir-domain') || '').toLowerCase();
        if (!removedDomain) {
         var group = row.querySelector('.ixir-cart-group');
         if (group) removedDomain = group.textContent.replace(/\s+/g, ' ').trim().toLowerCase();
        }
       }
       if (row.parentNode) row.parentNode.removeChild(row);
      }
     }
     if (removedDomain && window.ixirForgetCartDomain) window.ixirForgetCartDomain(removedDomain);
     if (removedDomain || type === 'd' || type === 'p') {
      document.querySelectorAll('.ixir-cart-items > li').forEach(function(li) {
       var removeBtn = li.querySelector(':scope > .ixir-cart-item-remove');
       var isDomainRow = !!li.querySelector(':scope > .ixir-cart-item-icon .fa-globe');
       var nameNode = li.querySelector(':scope > .ixir-cart-item-body > .ixir-cart-item-name');
       var name = '';
       if (nameNode) {
        var copy = nameNode.cloneNode(true);
        var extras = copy.querySelectorAll('.ixir-cart-item-addons-toggle, em');
        for (var x = 0; x < extras.length; x++) extras[x].remove();
        name = String(copy.textContent || '').toLowerCase().trim();
       }
       var sameIndex = removeBtn
        && String(removeBtn.getAttribute('data-index') || '') === String(index)
        && String(removeBtn.getAttribute('data-type') || '') === String(type);
       if ((removedDomain && isDomainRow && name === removedDomain) || sameIndex) {
        if (li.parentNode) li.parentNode.removeChild(li);
        return;
       }
       if (!removedDomain) return;
       li.querySelectorAll('.ixir-cart-item-addons > li.is-domain').forEach(function(addon) {
        var meta = addon.querySelector('.ixir-cart-item-meta');
        if (meta && String(meta.textContent || '').toLowerCase().trim() === removedDomain && addon.parentNode) {
         addon.parentNode.removeChild(addon);
        }
       });
      });
      if (window.ixirPaintCartMenus) {
       var remaining = [];
       document.querySelectorAll('.ixir-cart-items > li').forEach(function(li) {
        var nameNode = li.querySelector(':scope > .ixir-cart-item-body > .ixir-cart-item-name');
        var metaNode = li.querySelector(':scope > .ixir-cart-item-body > .ixir-cart-item-meta');
        var removeBtn = li.querySelector(':scope > .ixir-cart-item-remove');
        var nameCopy = nameNode ? nameNode.cloneNode(true) : null;
        if (nameCopy) {
         var strip = nameCopy.querySelectorAll('.ixir-cart-item-addons-toggle, em');
         for (var s = 0; s < strip.length; s++) strip[s].remove();
        }
        var addons = [];
        li.querySelectorAll('.ixir-cart-item-addons > li').forEach(function(addon) {
         var addonName = addon.querySelector('.ixir-cart-item-name');
         var addonMeta = addon.querySelector('.ixir-cart-item-meta');
         if (!addonName) return;
         addons.push({
          type: addon.classList.contains('is-domain') ? 'domain' : 'addon',
          name: String(addonName.textContent || '').trim(),
          meta: addonMeta ? String(addonMeta.textContent || '').trim() : '',
          qty: 0
         });
        });
        remaining.push({
         type: li.querySelector(':scope > .ixir-cart-item-icon .fa-globe') ? 'domain' : 'product',
         name: nameCopy ? String(nameCopy.textContent || '').trim() : '',
         meta: metaNode ? String(metaNode.textContent || '').trim() : '',
         qty: 1,
         addons: addons,
         removeType: removeBtn ? String(removeBtn.getAttribute('data-type') || '') : '',
         removeIndex: removeBtn ? String(removeBtn.getAttribute('data-index') || '') : ''
        });
       });
       window.ixirPaintCartMenus(remaining, remaining.length);
      }
     }
     var left = document.querySelectorAll('#order-standard_cart .ixir-cart-row').length;
     var title = document.querySelector('#order-standard_cart .header-lined h1');
     if (title) title.setAttribute('data-count', left ? left + ' ürün' : '');
     if (left) return;
     var checkout = document.querySelector('#order-standard_cart .ixir-cart-checkout');
     var emptyButton = document.querySelector('#order-standard_cart .empty-cart');
     var list = document.querySelector('#order-standard_cart .view-cart-items');
     if (checkout) checkout.style.display = 'none';
     if (emptyButton) emptyButton.style.display = 'none';
     if (list) list.innerHTML = '<div class="view-cart-empty"><span class="ixir-empty-icon" aria-hidden="true"><i class="fas fa-shopping-cart"></i></span>Sepetiniz boş.</div>';
     clearMiniCartUi();
    }

    function returnToCart(form) {
     if (!form || form.getAttribute('data-ixir-return')) return;
     form.setAttribute('data-ixir-return', '1');
     form.addEventListener('submit', function(event) {
      event.preventDefault();
      var submit = form.querySelector('[type="submit"]');
      var modal = form.querySelector('.modal');
      var emptying = (form.querySelector('[name="a"]') || {}).value === 'empty';
      if (submit) submit.disabled = true;
      hideCartModal(modal);
      var body = new FormData(form);
      if (!body.get('token') && tokenValue()) body.append('token', tokenValue());
      var request = emptying
       ? hardClearCartSession().then(function() {
          return fetch(form.action, {
           method: 'POST',
           credentials: 'same-origin',
           body: body,
           cache: 'no-store'
          });
         })
       : fetch(form.action, {
          method: 'POST',
          credentials: 'same-origin',
          body: body,
          cache: 'no-store'
         });
      request
       .then(function(response) { return response.text(); })
       .then(function(html) {
        var doc = new DOMParser().parseFromString(html, 'text/html');
        try {
         if (!renderFetchedCart(doc)) {
          if (emptying) clearCartView();
          else dropRemovedRow();
         } else if (emptying) {
          clearMiniCartUi();
         }
        } catch (err) {
         if (emptying) clearCartView();
         else dropRemovedRow();
        }
       })
       .catch(function() {
        if (emptying) clearCartView();
        else dropRemovedRow();
       })
       .then(function() {
        if (submit) submit.disabled = false;
        hideCartModal(modal);
       });
     });
    }
    function lockPageShift() {
     var root = document.documentElement;
     root.style.setProperty('padding-right', '0px', 'important');
     root.style.setProperty('margin-right', '0px', 'important');
     document.body.style.setProperty('padding-right', '0px', 'important');
     document.body.style.setProperty('margin-right', '0px', 'important');
    }
    if (window.jQuery) {
     window.jQuery(document).on('show.bs.modal shown.bs.modal', function() {
      lockPageShift();
      setTimeout(lockPageShift, 0);
     });
    }

    var removeModal = document.getElementById('modalRemoveItem');
    var emptyModal = document.getElementById('modalEmptyCart');
    if (removeModal) returnToCart(removeModal.closest('form'));
    if (emptyModal) returnToCart(emptyModal.closest('form'));

    try {
     buildTable();
     enhanceCartUi();
    } catch (e) {}
    restoreHeldCart(function() {
     useTry();
    });
   })();
  {/literal}
 </script>
{/if}
{$footeroutput}

</body>

</html>