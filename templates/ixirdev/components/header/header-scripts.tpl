<script>
 {literal}
  function ixirEscCartText(text) {
   return String(text || '').replace(/[&<>"']/g, function(char) {
   return ({
    '&': '&amp;',
    '<': '&lt;',
    '>': '&gt;',
    '"': '&quot;',
    "'": '&#39;'
   })[char];
  });
 }

 function ixirNormalizeCartAddons(addons) {
  var out = [];
  (addons || []).forEach(function(addon) {
   if (!addon) return;
   var name = String(addon.name || '').trim();
   if (!name) return;
   var type = addon.type === 'domain' || name === 'Domain Kaydı' ? 'domain' : 'addon';
   out.push({
    type: type,
    name: name,
    meta: addon.meta || (type === 'domain' ? name : 'Eklenti'),
    qty: 0
   });
  });
  return out;
 }

 function ixirCartExtrasLabel(addons) {
  if (!addons || !addons.length) return 'Domain & Eklenti';
  var hasDomain = false;
  var addonCount = 0;
  addons.forEach(function(addon) {
   if (!addon) return;
   if (addon.type === 'domain' || addon.name === 'Domain Kaydı') hasDomain = true;
   else addonCount++;
  });
  if (hasDomain && addonCount) return 'Domain & Eklenti';
  if (hasDomain) return 'Domain';
  if (addonCount === 1) return '1 eklenti';
  if (addonCount > 1) return addonCount + ' eklenti';
  return 'Domain & Eklenti';
 }

 function ixirNestCartDomains(groups) {
  var products = [];
  (groups || []).forEach(function(group) {
   if (!group || group.type !== 'product') return;
   if (!group.addons) group.addons = [];
   var keptDomain = false;
   group.addons = group.addons.filter(function(addon) {
    if (!addon) return false;
    if (addon.type === 'domain' || addon.name === 'Domain Kaydı') {
     if (keptDomain) return false;
     keptDomain = true;
     return true;
    }
    return true;
   });
   products.push(group);
  });
  var out = [];
  (groups || []).forEach(function(group) {
   if (!group || group.type !== 'domain') {
    if (group && group.type === 'product') {
     group.addonsLabel = group.addons && group.addons.length ? ixirCartExtrasLabel(group.addons) : '';
    }
    out.push(group);
    return;
   }
   var name = String(group.name || '').toLowerCase().trim();
   var host = null;
   for (var i = 0; i < products.length; i++) {
    var already = (products[i].addons || []).some(function(row) {
     return row && (row.type === 'domain' || row.name === 'Domain Kaydı');
    });
    if (already) continue;
    var bound = String(products[i].meta || '').toLowerCase().trim();
    if (bound && name && bound === name) {
     host = products[i];
     break;
    }
   }
   if (!host) {
    out.push(group);
    return;
   }
   host.addons.unshift({
    type: 'domain',
    name: 'Domain Kaydı',
    meta: group.name || name,
    qty: 0
   });
   host.addonsLabel = ixirCartExtrasLabel(host.addons);
   host.meta = '';
  });
  return out;
 }

 function ixirAttachCartAddon(order, addon) {
  if (!addon || !addon.name) return;
  var host = null;
  for (var i = order.length - 1; i >= 0; i--) {
   if (order[i].type === 'product') {
    host = order[i];
    break;
   }
  }
  if (!host) {
   order.push({
    type: 'addon',
    name: addon.name,
    product: '',
    meta: addon.meta || 'Eklenti',
    qty: 1,
    indexes: [],
    addons: [],
    removeType: '',
    renewalType: ''
   });
   return;
  }
  var exists = host.addons.some(function(row) {
   return row.name === addon.name && row.meta === addon.meta;
  });
  if (!exists) host.addons.push(addon);
 }

 function ixirNormalizeCartItems(items) {
  var order = [];
  var map = {};
  (items || []).forEach(function(item) {
   var name = String(item.name || 'Ürün').trim();
   var nameQty = 0;
   var nameMatch = name.match(/^(.*?)\s+x(\d+)$/i);
   if (nameMatch) {
    name = nameMatch[1].trim() || name;
    nameQty = parseInt(nameMatch[2], 10) || 0;
   }
   var meta = item.meta || '';
   var type = item.type || 'product';
   var product = item.product || '';
   var nested = ixirNormalizeCartAddons(item.addons);
   if (type === 'addon' && (!item.removeType || item.removeType === '') && !nested.length) {
    ixirAttachCartAddon(order, {
     type: 'addon',
     name: name,
     meta: meta || 'Eklenti',
     qty: 0
    });
    return;
   }
   var key = type + '|' + product + '|' + name + '|' + meta;
   var indexes = [];
   if (Object.prototype.toString.call(item.removeIndexes) === '[object Array]') {
    item.removeIndexes.forEach(function(index) {
     indexes.push(String(index));
    });
   } else if (item.removeIndex !== undefined && item.removeIndex !== null && item.removeIndex !== '') {
    String(item.removeIndex).split(',').forEach(function(index) {
     if (index !== '') indexes.push(String(index));
    });
   }
   var qty = parseInt(item.qty, 10);
   if (!qty || qty < 1) qty = 1;
   if (nameQty > qty) qty = nameQty;
   if (!map[key]) {
    map[key] = {
     type: type,
     name: name,
     product: product,
     meta: meta,
     qty: 0,
     indexes: [],
     addons: [],
     removeType: item.removeType || '',
     renewalType: item.renewalType || '',
     configureUrl: item.configureUrl || ''
    };
    order.push(map[key]);
   }
   if (!map[key].product && product) map[key].product = product;
   if (!map[key].configureUrl && item.configureUrl) map[key].configureUrl = item.configureUrl;
   map[key].qty += qty;
   indexes.forEach(function(index) {
    if (map[key].indexes.indexOf(index) === -1) map[key].indexes.push(index);
   });
   if (item.removeType) map[key].removeType = item.removeType;
   if (item.renewalType) map[key].renewalType = item.renewalType;
   nested.forEach(function(addon) {
    var exists = map[key].addons.some(function(row) {
     return row.name === addon.name && row.meta === addon.meta;
    });
    if (!exists) map[key].addons.push(addon);
   });
  });
  return ixirNestCartDomains(order);
 }

 function ixirCartAddonHtml(addons) {
  if (!addons || !addons.length) return '';
  var html = '<ul class="ixir-cart-item-addons" hidden>';
  addons.forEach(function(addon) {
   var isDomain = addon.type === 'domain' || addon.name === 'Domain Kaydı';
   html += '<li' + (isDomain ? ' class="is-domain"' : '') + '>' +
    '<span class="ixir-cart-item-addon-body"><span class="ixir-cart-item-name">' +
    ixirEscCartText(addon.name || 'Eklenti') + '</span>' +
    (addon.meta ? '<span class="ixir-cart-item-meta">' + ixirEscCartText(addon.meta) + '</span>' : '') +
    '</span></li>';
  });
  return html + '</ul>';
 }

 function ixirCartAddonToggleHtml(label) {
  label = label || 'Domain & Eklenti';
  return '<button type="button" class="ixir-cart-item-addons-toggle" aria-expanded="false" aria-label="Detayları göster" title="Detayları göster">' +
   '<span class="ixir-cart-item-addons-count">' + ixirEscCartText(label) + '</span>' +
   '<i class="fas fa-chevron-down" aria-hidden="true"></i></button>';
 }

 function ixirCartGroupsHtml(groups) {
  var root = window.whmcsBaseUrl || '';
  var html = '';
  groups.forEach(function(group) {
   var name = ixirEscCartText(group.name || 'Ürün');
   var product = group.product ? '<span class="ixir-cart-item-product">' + ixirEscCartText(group.product) +
    '</span>' : '';
   var hasNestedDomain = (group.addons || []).some(function(addon) {
    return addon && (addon.type === 'domain' || addon.name === 'Domain Kaydı');
   });
   var meta = (!hasNestedDomain && group.meta)
    ? '<span class="ixir-cart-item-meta">' + ixirEscCartText(group.meta) + '</span>'
    : '';
   var qty = group.qty > 1 ? '<span class="ixir-cart-item-qty">' + group.qty + '</span>' : '';
   var icon = group.type === 'domain' || group.type === 'renewal' ? 'fa-globe' :
    group.type === 'addon' ? 'fa-puzzle-piece' : 'fa-cube';
   var actions = '';
   var edit = '';
   var remove = '';
   var removeType = group.removeType || (group.type === 'domain' || group.type === 'renewal' ? 'd' : group.type === 'addon' ? 'a' : 'p');
   if (group.type === 'renewal' && !group.removeType) removeType = 'r';
   var configureUrl = group.configureUrl || '';
   if (!configureUrl && group.type === 'product' && group.indexes.length) {
    var configureUrls = window.ixirCartConfigureUrls || {};
    configureUrl = configureUrls[group.indexes[0]] || configureUrls[String(group.indexes[0])] || '';
   }
   if (configureUrl && group.type === 'product') {
    var editHref = configureUrl.charAt(0) === '/' ? root + configureUrl : root + '/' + configureUrl;
    edit = '<a href="' + editHref + '" class="ixir-cart-item-edit" title="Yapılandırmayı düzenle" aria-label="' +
     name + ' yapılandırmasını düzenle"><i class="fas fa-pencil-alt" aria-hidden="true"></i></a>';
   }
   if (group.indexes.length && removeType) {
    var indexes = group.indexes.join(',');
    var first = group.indexes[0];
    var href = root + '/cart.php?a=remove&r=' + encodeURIComponent(removeType) + '&i=' + encodeURIComponent(first);
    if (group.renewalType) href += '&rt=' + encodeURIComponent(group.renewalType);
    remove = '<a href="' + href + '" class="ixir-cart-item-remove" data-type="' + ixirEscCartText(removeType) +
     '" data-index="' + ixirEscCartText(first) + '" data-indexes="' + ixirEscCartText(indexes) +
     '" data-name="' + name + '"' +
     (group.renewalType ? ' data-rt="' + ixirEscCartText(group.renewalType) + '"' : '') +
     ' title="Tümünü kaldır" aria-label="' + name + ' paketinin tümünü sepetten kaldır">' +
     '<i class="fas fa-trash-alt" aria-hidden="true"></i></a>';
   }
   if (edit || remove) {
    actions = '<span class="ixir-cart-item-actions">' + edit + remove + '</span>';
   }
   var addonsHtml = ixirCartAddonHtml(group.addons);
   var toggleHtml = addonsHtml ? ixirCartAddonToggleHtml(ixirCartExtrasLabel(group.addons)) : '';
   html += '<li' + (addonsHtml ? ' class="has-addons addons-collapsed"' : '') + '><span class="ixir-cart-item-icon"><i class="fas ' + icon +
    '"></i></span><span class="ixir-cart-item-body"><span class="ixir-cart-item-name">' + name +
    toggleHtml + '</span>' + product + meta + addonsHtml + '</span>' + qty + actions + '</li>';
  });
  return html;
 }

 window.ixirPaintCartMenus = function(items, count) {
  var groups = ixirNormalizeCartItems(items);
  var groupCount = 0;
  groups.forEach(function(group) {
   var qty = parseInt(group.qty, 10);
   groupCount += (!qty || qty < 1) ? 1 : qty;
  });
  count = parseInt(count, 10);
  if (isNaN(count) || count < 0 || count !== groupCount) {
   count = groupCount;
  }
  var $ = window.jQuery;
  if (!$) return;
  $('.ixir-cart-toggle').each(function() {
   var $toggle = $(this);
   var $badge = $toggle.find('.cart-item-count');
   if (count > 0) {
    if (!$badge.length) {
     $toggle.append('<span class="badge badge-danger cart-item-count">' + count + '</span>');
    } else {
     $badge.text(count).show();
    }
   } else {
    $badge.remove();
   }
  });
  $('#cartItemCount').text(count);
  $('.ixir-cart-menu').each(function() {
   var $menu = $(this);
   var $actions = $menu.find('.ixir-cart-head-actions');
   var $label = $actions.find('.ixir-cart-count');
   if (count > 0) {
    if (!$label.length) {
     $actions.prepend('<span class="ixir-cart-count">' + count + ' ürün</span>');
    } else {
     $label.text(count + ' ürün').show();
    }
   } else {
    $label.remove();
   }
   var $clear = $actions.find('.ixir-cart-clear');
   if (count > 0) {
    if (!$clear.length) {
     $clear = $(
      '<button type="button" class="ixir-cart-clear" title="Sepeti boşalt" aria-label="Sepetteki tüm ürünleri sil"><i class="fas fa-trash-alt" aria-hidden="true"></i></button>'
     );
     var $close = $actions.find('.ixir-cart-close');
     if ($close.length) $close.before($clear);
     else $actions.append($clear);
    }
   } else {
    $clear.remove();
   }
   $menu.find('.ixir-cart-items, .ixir-cart-empty').remove();
   var html = '';
   if (groups.length) {
    html = '<ul class="ixir-cart-items">' + ixirCartGroupsHtml(groups) + '</ul>';
   } else {
    html =
     '<div class="ixir-cart-empty"><span class="ixir-cart-empty-icon"><i class="fas fa-shopping-basket"></i></span>' +
     '<strong>Sepetiniz boş.</strong><span class="ixir-cart-empty-text">Henüz ürün eklemediniz.</span></div>';
   }
   $menu.find('.ixir-cart-head').after(html);
  });
 };

 function ixirCartTypeFromCode(code, meta) {
  if (code === 'domain' || code === 'product' || code === 'addon' || code === 'renewal') return code;
  if (code === 'd') return 'domain';
  if (code === 'a') return 'addon';
  if (code === 'r') return 'renewal';
  if (code === 'p') return 'product';
  return String(meta || '').toLowerCase() === 'domain' ? 'domain' : 'product';
 }

 function ixirCartItemNameText(nameNode) {
  if (!nameNode) return '';
  var copy = nameNode.cloneNode(true);
  var extras = copy.querySelectorAll('.ixir-cart-item-addons-toggle, em');
  for (var i = 0; i < extras.length; i++) extras[i].remove();
  return String(copy.textContent || '').trim();
 }

 function ixirDomCartItems() {
  var items = [];
  var rows = document.querySelectorAll('.ixir-cart-items > li');
  for (var i = 0; i < rows.length; i++) {
   var row = rows[i];
   var nameNode = row.querySelector(':scope > .ixir-cart-item-body > .ixir-cart-item-name');
   if (!nameNode) nameNode = row.querySelector('.ixir-cart-item-body > .ixir-cart-item-name');
   var metaNode = row.querySelector(':scope > .ixir-cart-item-body > .ixir-cart-item-meta');
   if (!metaNode) metaNode = row.querySelector('.ixir-cart-item-body > .ixir-cart-item-meta');
   var productNode = row.querySelector('.ixir-cart-item-product');
   var remove = row.querySelector(':scope > .ixir-cart-item-remove') || row.querySelector('.ixir-cart-item-remove');
   var name = ixirCartItemNameText(nameNode);
   if (!name) continue;
   var code = remove ? String(remove.getAttribute('data-type') || '') : '';
   var meta = metaNode ? String(metaNode.textContent || '').trim() : '';
   var addons = [];
   var addonRows = row.querySelectorAll('.ixir-cart-item-addons > li');
   for (var a = 0; a < addonRows.length; a++) {
    var addonName = addonRows[a].querySelector('.ixir-cart-item-name');
    var addonMeta = addonRows[a].querySelector('.ixir-cart-item-meta');
    if (!addonName) continue;
    addons.push({
     type: 'addon',
     name: String(addonName.textContent || '').trim(),
     meta: addonMeta ? String(addonMeta.textContent || '').trim() : 'Eklenti',
     qty: 0
    });
   }
   items.push({
    type: ixirCartTypeFromCode(code, meta),
    name: name,
    product: productNode ? String(productNode.textContent || '').trim() : '',
    meta: meta,
    qty: 1,
    addons: addons,
    removeType: code || (ixirCartTypeFromCode(code, meta) === 'domain' ? 'd' : 'p'),
    removeIndex: remove ? String(remove.getAttribute('data-index') || '') : ''
   });
  }
  return items;
 }

 function ixirRememberedDomainNames() {
  try {
   var parsed = JSON.parse(window.sessionStorage.getItem('ixirCartDomains') || '[]');
   return Object.prototype.toString.call(parsed) === '[object Array]' ? parsed : [];
  } catch (error) {
   return [];
  }
 }

 function ixirRememberDomain(domain) {
  domain = String(domain || '').toLowerCase();
  if (!domain) return;
  var names = ixirRememberedDomainNames();
  if (names.indexOf(domain) === -1) names.push(domain);
  try {
   window.sessionStorage.setItem('ixirCartDomains', JSON.stringify(names));
  } catch (error) {}
 }

 window.ixirForgetCartDomain = function(domain) {
  domain = String(domain || '').toLowerCase();
  if (!domain) return;
  var names = ixirRememberedDomainNames().filter(function(name) {
   return String(name).toLowerCase() !== domain;
  });
  try {
   window.sessionStorage.setItem('ixirCartDomains', JSON.stringify(names));
  } catch (error) {}
 };

 window.ixirForgetCartDomains = function() {
  try {
   window.sessionStorage.removeItem('ixirCartDomains');
  } catch (error) {}
 };

 function ixirCartHasName(items, name) {
  name = String(name || '').toLowerCase();
  for (var i = 0; i < items.length; i++) {
   if (String(items[i].name || '').toLowerCase() === name) return true;
  }
  return false;
 }

 window.ixirAbsorbCartAdd = function(data, raw) {
  if (!data || data.result !== 'added' || !window.ixirPaintCartMenus) return;
  var items = window.jQuery && window.jQuery.isArray(data.items) ? data.items.slice() : [];
  var domain = String(data.domain || '').toLowerCase();
  if (!domain && raw) {
   var match = String(raw).match(/(?:^|&)domain=([^&]*)/);
   if (match) domain = decodeURIComponent(match[1].replace(/\+/g, ' ')).toLowerCase();
  }
  ixirDomCartItems().forEach(function(item) {
   if (!ixirCartHasName(items, item.name)) items.push(item);
  });
  ixirRememberedDomainNames().forEach(function(name) {
   if (!ixirCartHasName(items, name)) {
    items.push({
     type: 'domain',
     name: name,
     meta: 'Domain',
     qty: 1,
     removeType: 'd',
     removeIndex: String(items.length)
    });
   }
  });
  if (domain) {
   ixirRememberDomain(domain);
   if (!ixirCartHasName(items, domain)) {
    items.push({
     type: 'domain',
     name: domain,
     meta: 'Domain',
     qty: 1,
     removeType: 'd',
     removeIndex: String(items.length)
    });
   }
  }
  if (!items.length) return;
  var count = parseInt(data.cartCount, 10);
  if (isNaN(count) || count < items.length) count = items.length;
  window.ixirPaintCartMenus(items, count);
 };

 if (window.jQuery) {
  window.jQuery(document).ajaxComplete(function(_, xhr, settings) {
   var raw = typeof settings.data === 'string' ? settings.data : window.jQuery.param(settings.data || {});
   if (raw.indexOf('a=addToCart') === -1 && raw.indexOf('type=addToCart') === -1) {
    return;
   }
   var data = xhr.responseJSON;
   if (!data && xhr.responseText) {
    try {
     data = JSON.parse(xhr.responseText);
    } catch (error) {
     data = null;
    }
   }
   window.ixirAbsorbCartAdd(data, raw);
  });
 }

 jQuery(function($) {
  function closeIxirCart() {
   $('.nav-cart').removeClass('open')
    .find('.ixir-cart-toggle').attr('aria-expanded', 'false');
  }

  function closeIxirAccount() {
   $('.ixir-account-menu').removeClass('open')
    .find('.ixir-account-toggle').attr('aria-expanded', 'false');
  }

  function setIxirMobileMenu(open) {
   var $header = $('.mobile-header');
   var $drawer = $('#ixirMobileMenu');
   var $toggle = $header.find('.ixir-hamburger');
   $header.toggleClass('menu-open', open);
   $('html, body').toggleClass('ixir-mobile-menu-open', open);
   $toggle.attr('aria-expanded', open ? 'true' : 'false');
   $drawer.attr('aria-hidden', open ? 'false' : 'true');
   if (!open) {
    $header.find('.ixir-mobile-nav > li.has-children').removeClass('is-open')
     .find('.ixir-mobile-toggle').attr('aria-expanded', 'false');
   }
  }
  $(document).on('click', '.ixir-cart-toggle', function(e) {
   e.preventDefault();
   e.stopPropagation();
   var $cart = $(this).closest('.nav-cart');
   var isOpen = $cart.hasClass('open');
   closeIxirCart();
   closeIxirAccount();
   if (!isOpen) {
    setIxirMobileMenu(false);
    $cart.addClass('open');
    $(this).attr('aria-expanded', 'true');
   }
  });
  $(document).on('click', '.ixir-account-toggle', function(e) {
   e.preventDefault();
   e.stopPropagation();
   var $menu = $(this).closest('.ixir-account-menu');
   var isOpen = $menu.hasClass('open');
   closeIxirCart();
   closeIxirAccount();
   if (!isOpen) {
    setIxirMobileMenu(false);
    $menu.addClass('open');
    $(this).attr('aria-expanded', 'true');
   }
  });
  $(document).on('click', function(e) {
   if (!$(e.target).closest('.nav-cart').length) {
    closeIxirCart();
   }
   if (!$(e.target).closest('.ixir-account-menu').length) {
    closeIxirAccount();
   }
  });
  $(document).on('click', '.ixir-cart-menu', function(e) {
   e.stopPropagation();
  });

  function closeIxirMega($item, forceHide) {
   var $target = $item && $item.length ?
    $item :
    $('.ixir-header .ixir-nav > li.dropdown:not(.nav-cart)');
   $target.removeClass('open').toggleClass('mega-closed', !!forceHide)
    .find('.dropdown-toggle').attr('aria-expanded', 'false').trigger('blur');
  }
  $(document).on('mouseenter', '.ixir-header .ixir-nav > li.dropdown:not(.nav-cart)', function() {
   $(this).removeClass('mega-closed');
   $(this).siblings('li.dropdown:not(.nav-cart)').removeClass('open mega-closed');
  });
  $(document).on('mouseleave', '.ixir-header .ixir-nav > li.dropdown:not(.nav-cart)', function() {
   closeIxirMega($(this), false);
  });
  $(document).on('click', '.ixir-header .ixir-nav > li.dropdown:not(.nav-cart) > .dropdown-toggle', function() {
   var $item = $(this).closest('li.dropdown');
   var wasOpen = $item.hasClass('open');
   setTimeout(function() {
    if ($item.hasClass('open')) {
     $item.removeClass('mega-closed');
    } else if (wasOpen) {
     $item.addClass('mega-closed');
    }
   }, 0);
  });
  $(document).on('click', function(e) {
   if (!$(e.target).closest('.ixir-header .ixir-nav > li.dropdown:not(.nav-cart)').length) {
    closeIxirMega(null, false);
   }
  });
  $(document).on('keydown', function(e) {
   if (e.key === 'Escape' || e.keyCode === 27) {
    closeIxirCart();
    closeIxirAccount();
    setIxirMobileMenu(false);
    closeIxirMega($(
     '.ixir-header .ixir-nav > li.dropdown:not(.nav-cart).open, .ixir-header .ixir-nav > li.dropdown:not(.nav-cart):hover'
    ), true);
   }
  });
  $(document).on('click', '.ixir-cart-close', function(e) {
   e.preventDefault();
   e.stopPropagation();
   closeIxirCart();
  });

  $(document).on('click', '.ixir-cart-item-addons-toggle', function(e) {
   e.preventDefault();
   e.stopPropagation();
   var $btn = $(this);
   var $li = $btn.closest('li.has-addons');
   var $addons = $li.find('> .ixir-cart-item-body > .ixir-cart-item-addons').first();
   if (!$li.length || !$addons.length) return;
   var collapsed = !$li.hasClass('addons-collapsed');
   $li.toggleClass('addons-collapsed', collapsed);
   $addons.prop('hidden', collapsed);
   $btn.attr('aria-expanded', collapsed ? 'false' : 'true');
   $btn.attr('aria-label', collapsed ? 'Detayları göster' : 'Detayları gizle');
   $btn.attr('title', collapsed ? 'Detayları göster' : 'Detayları gizle');
  });

  function ixirCollapseRenderedCart() {
   $('.ixir-cart-menu .ixir-cart-items').each(function() {
    var $list = $(this);
    var items = [];
    $list.children('li').each(function() {
     var $li = $(this);
     var $name = $li.children('.ixir-cart-item-body').children('.ixir-cart-item-name').first().clone();
     if (!$name.length) $name = $li.find('.ixir-cart-item-body > .ixir-cart-item-name').first().clone();
     $name.find('.ixir-cart-item-addons-toggle, em').remove();
     $name.children().remove();
     var $remove = $li.children('.ixir-cart-item-actions').children('.ixir-cart-item-remove').first();
     if (!$remove.length) $remove = $li.children('.ixir-cart-item-remove').first();
     if (!$remove.length) $remove = $li.find('> .ixir-cart-item-remove, > .ixir-cart-item-actions > .ixir-cart-item-remove').first();
     var $edit = $li.children('.ixir-cart-item-actions').children('.ixir-cart-item-edit').first();
     if (!$edit.length) $edit = $li.find('> .ixir-cart-item-actions > .ixir-cart-item-edit, > .ixir-cart-item-edit').first();
     var indexes = String($remove.attr('data-indexes') || $remove.attr('data-index') || '');
     var qty = parseInt($.trim($li.children('.ixir-cart-item-qty').first().text()), 10);
     if (!qty) {
      qty = parseInt($li.find('.ixir-cart-item-body > .ixir-cart-item-name em').first().text().replace(/[^\d]/g, ''), 10) || 1;
     }
     var icon = $li.children('.ixir-cart-item-icon').find('i').attr('class') || '';
     var type = $remove.attr('data-type') || 'product';
     if (icon.indexOf('fa-globe') !== -1) type = $remove.attr('data-type') || 'domain';
     if (icon.indexOf('fa-puzzle-piece') !== -1 && !$remove.length) type = 'addon';
     var addons = [];
     $li.find('.ixir-cart-item-addons > li').each(function() {
      var addonName = $.trim($(this).find('.ixir-cart-item-name').first().text());
      var isDomain = $(this).hasClass('is-domain') || $(this).find('.fa-globe').length > 0 || addonName === 'Domain Kaydı';
      addons.push({
       type: isDomain ? 'domain' : 'addon',
       name: addonName,
       meta: $.trim($(this).find('.ixir-cart-item-meta').first().text()) || (isDomain ? addonName : 'Eklenti'),
       qty: 0
      });
     });
     var configureUrl = '';
     if ($edit.length) {
      try {
       var editPath = $edit.attr('href') || '';
       var base = String(window.whmcsBaseUrl || '').replace(/\/$/, '');
       if (base && editPath.indexOf(base) === 0) editPath = editPath.slice(base.length) || '/';
       configureUrl = editPath;
      } catch (e) {
       configureUrl = $edit.attr('href') || '';
      }
     }
     items.push({
      type: type,
      name: $.trim($name.text()),
      product: $.trim($li.find('.ixir-cart-item-body > .ixir-cart-item-product').first().text()),
      meta: $.trim($li.find('.ixir-cart-item-body > .ixir-cart-item-meta').first().text()),
      qty: qty,
      addons: addons,
      removeIndex: indexes,
      removeIndexes: indexes ? indexes.split(',') : [],
      removeType: $remove.attr('data-type') || '',
      renewalType: $remove.attr('data-rt') || '',
      configureUrl: configureUrl
     });
    });
    var groups = ixirNormalizeCartItems(items);
    var needsProduct = groups.some(function(group) {
     return !!group.product;
    });
    var needsAddons = groups.some(function(group) {
     return group.addons && group.addons.length;
    });
    var alreadyGrouped = groups.length === $list.children('li').length && !$list.find('.ixir-cart-item-name em')
     .length &&
     (!needsProduct || $list.find('.ixir-cart-item-product').length) &&
     (!needsAddons || $list.find('.ixir-cart-item-addons').length);
    if (!groups.length || alreadyGrouped) {
     return;
    }
    $list.html(ixirCartGroupsHtml(groups));
   });
  }

  function ixirEnsureCartClear() {
   $('.ixir-cart-menu').each(function() {
    var $menu = $(this);
    var $actions = $menu.find('.ixir-cart-head-actions');
    var hasItems = $menu.find('.ixir-cart-items > li').length > 0;
    var $clear = $actions.find('.ixir-cart-clear');
    if (hasItems) {
     if (!$clear.length) {
      $clear = $(
       '<button type="button" class="ixir-cart-clear" title="Sepeti boşalt" aria-label="Sepetteki tüm ürünleri sil"><i class="fas fa-trash-alt" aria-hidden="true"></i></button>'
      );
      var $close = $actions.find('.ixir-cart-close');
      if ($close.length) $close.before($clear);
      else $actions.append($clear);
     }
    } else {
     $clear.remove();
    }
   });
  }
  ixirCollapseRenderedCart();
  ixirEnsureCartClear();
  try {
   var liveDomains = ixirDomCartItems().filter(function(item) {
    return item.type === 'domain';
   }).map(function(item) {
    return String(item.name || '').toLowerCase();
   });
   window.sessionStorage.setItem('ixirCartDomains', JSON.stringify(liveDomains));
  } catch (error) {}

  function ixirCartEmptyHtml() {
   return '<div class="ixir-cart-empty">' +
    '<span class="ixir-cart-empty-icon"><i class="fas fa-shopping-basket"></i></span>' +
    '<strong>Sepetiniz boş.</strong>' +
    '<span class="ixir-cart-empty-text">Henüz ürün eklemediniz.</span>' +
    '</div>';
  }

  function ixirResetDomainCartButton(domain) {
   if (!domain) {
    return;
   }
   var needle = String(domain).toLowerCase();
   $('button.btn-add-to-cart').each(function() {
    var value = String($(this).attr('data-domain') || '').toLowerCase();
    if (value !== needle) {
     return;
    }
    $(this).removeClass('checkout').removeAttr('disabled');
    $(this).find('span.added, span.loading, span.unavailable').hide();
    $(this).find('span.to-add').show();
   });
  }

  function ixirApplyMiniCartCount(count) {
   count = parseInt(count, 10) || 0;
   if (count > 0) {
    $('.ixir-cart-count').text(count + ' ürün');
    $('.cart-item-count').text(count).show();
    $('#cartItemCount').text(count);
   } else {
    $('.ixir-cart-count').remove();
    $('.cart-item-count').remove();
    $('#cartItemCount').text('0');
    $('.ixir-cart-items').each(function() {
     $(this).replaceWith(ixirCartEmptyHtml());
    });
   }
  }

  $(document).on('click', '.ixir-cart-item-remove', function(e) {
   e.preventDefault();
   e.stopPropagation();
   var $btn = $(this);
   if ($btn.hasClass('is-busy')) {
    return;
   }
   var type = $btn.attr('data-type');
   var key = String($btn.attr('data-indexes') || $btn.attr('data-index') || '');
   var indexes = key.split(',').map(function(value) {
    return parseInt(value, 10);
   }).filter(function(value) {
    return !isNaN(value);
   });
   indexes.sort(function(a, b) {
    return b - a;
   });
   if (!indexes.length) {
    return;
   }
   var domain = $btn.attr('data-name') || '';
   var renewalType = $btn.attr('data-rt') || '';
   var $targets = $('.ixir-cart-item-remove').filter(function() {
    return $(this).attr('data-type') === type &&
     String($(this).attr('data-indexes') || $(this).attr('data-index')) === key;
   });
   $targets.addClass('is-busy');

   function removeNext() {
    var index = indexes.shift();
    var data = {
     r: type,
     i: index,
     token: typeof csrfToken !== 'undefined' ? csrfToken : ''
    };
    if (renewalType) {
     data.rt = renewalType;
    }
    $.ajax({
     url: (window.whmcsBaseUrl || '') + '/ixir-cart-remove.php',
     type: 'POST',
     dataType: 'json',
     data: data
    }).done(function(res) {
     if (!res || !res.ok) {
      $targets.removeClass('is-busy');
      return;
     }
     if (indexes.length) {
      removeNext();
      return;
     }
     $targets.closest('li').remove();
     if (window.ixirForgetCartDomain) window.ixirForgetCartDomain(res.removedName || domain);
     ixirApplyMiniCartCount(res.count);
     ixirResetDomainCartButton(res.removedName || domain);
    }).fail(function() {
     $targets.removeClass('is-busy');
    });
   }
   removeNext();
  });
  $(document).on('click', '.ixir-cart-clear', function(e) {
   e.preventDefault();
   e.stopPropagation();
   var $btn = $(this);
   if ($btn.hasClass('is-busy')) {
    return;
   }
   var $menu = $btn.closest('.ixir-cart-menu');
   var url = $menu.attr('data-cart-add') || '';
   if (!url) {
    return;
   }
   $('.ixir-cart-clear').addClass('is-busy');
   $.ajax({
    url: url,
    type: 'POST',
    dataType: 'json',
    data: {
     action: 'clear',
     token: typeof csrfToken !== 'undefined' ? csrfToken : ''
    }
   }).done(function(res) {
    if (!res || !res.ok) {
     $('.ixir-cart-clear').removeClass('is-busy');
     return;
    }
    if (window.ixirForgetCartDomains) window.ixirForgetCartDomains();
    if (window.ixirPaintCartMenus) {
     window.ixirPaintCartMenus([], 0);
    }
   }).fail(function() {
    $('.ixir-cart-clear').removeClass('is-busy');
   });
  });
  $(document).on('click', '.ixir-hamburger', function(e) {
   e.preventDefault();
   e.stopPropagation();
   var open = !$('.mobile-header').hasClass('menu-open');
   if (open) {
    closeIxirCart();
    closeIxirAccount();
   }
   setIxirMobileMenu(open);
  });
  $(document).on('click', '.ixir-mobile-overlay, .ixir-mobile-drawer-close', function(e) {
   e.preventDefault();
   setIxirMobileMenu(false);
  });
  $(document).on('click', '.ixir-mobile-toggle', function(e) {
   e.preventDefault();
   var $item = $(this).closest('li.has-children');
   var open = !$item.hasClass('is-open');
   $item.siblings('.has-children').removeClass('is-open')
    .find('.ixir-mobile-toggle').attr('aria-expanded', 'false');
   $item.toggleClass('is-open', open);
   $(this).attr('aria-expanded', open ? 'true' : 'false');
  });

  function ixirIsMobileHeader() {
   return window.matchMedia('(max-width: 1024px)').matches;
  }

  function updateIxirHeaderSpacer() {
   var isMobile = ixirIsMobileHeader();
   var $header = isMobile ? $('.mobile-header') : $('.ixir-header');
   var $spacer = $('.ixir-header-spacer');
   var $news = $('#ixirNewsBar');
   if (!isMobile) {
    setIxirMobileMenu(false);
   }
   if (!$header.length || !$spacer.length) {
    return;
   }
   var headerEl = $header[0];
   var headerHeight = headerEl.getBoundingClientRect().height || 0;
   var newsVisible = $news.length && $news.is(':visible') && !$news.hasClass('is-hidden') && !$('body').hasClass(
    'ixir-auth-page');
   var height = headerHeight;
   if (newsVisible) {
    $news.css('top', headerHeight + 'px');
    height = $news[0].getBoundingClientRect().bottom - headerEl.getBoundingClientRect().top;
    if (height > headerHeight) {
     height -= 1;
    }
   }
   if (height > 0) {
    $spacer.css('height', height + 'px');
    document.documentElement.style.setProperty('--ixir-hero-offset', Math.round(height) + 'px');
   }
  }
  window.updateIxirHeaderSpacer = updateIxirHeaderSpacer;
  $(window).on('load resize', updateIxirHeaderSpacer);
  updateIxirHeaderSpacer();
 });

 window.ixirRevealCartExtras = function() {
  var $ = window.jQuery;
  if (!$) return;
  $('.ixir-cart-menu .ixir-cart-items > li.has-addons').each(function() {
   var $li = $(this);
   var $addons = $li.find('> .ixir-cart-item-body > .ixir-cart-item-addons').first();
   var $btn = $li.find('> .ixir-cart-item-body > .ixir-cart-item-name > .ixir-cart-item-addons-toggle').first();
   if (!$addons.length) return;
   $li.removeClass('addons-collapsed');
   $addons.prop('hidden', false);
   if ($btn.length) {
    $btn.attr('aria-expanded', 'true');
    $btn.attr('aria-label', 'Detayları gizle');
    $btn.attr('title', 'Detayları gizle');
   }
  });
 };

 window.ixirOpenMiniCart = function() {
  document.querySelectorAll('.ixir-account-menu').forEach(function(menu) {
   menu.classList.remove('open');
   var toggle = menu.querySelector('.ixir-account-toggle');
   if (toggle) toggle.setAttribute('aria-expanded', 'false');
  });
  var carts = document.querySelectorAll('.nav-cart');
  var cart = null;
  carts.forEach(function(item) {
   if (!cart && item.offsetParent !== null) cart = item;
  });
  if (!cart && carts.length) cart = carts[0];
  carts.forEach(function(item) {
   item.classList.remove('open');
  });
  if (!cart) return;
  cart.classList.add('open');
  var toggle = cart.querySelector('.ixir-cart-toggle');
  if (toggle) toggle.setAttribute('aria-expanded', 'true');
  window.ixirRevealCartExtras();
 };

 document.addEventListener('click', function(event) {
  var node = event.target;
  while (node && node !== document && (!node.tagName || node.tagName !== 'A')) {
   node = node.parentNode;
  }
  if (!node || node.tagName !== 'A' || !node.getAttribute('data-pid')) return;
  if (!node.classList.contains('ixir-wh-buy') && !node.classList.contains('ssl-buy-btn')) return;
  if (node.classList.contains('is-adding')) {
   event.preventDefault();
   return;
  }

  if (node.classList.contains('ixir-wh-buy') && !node.classList.contains('ssl-buy-btn')) {
   var buyPid = parseInt(node.getAttribute('data-pid'), 10) || 0;
   var href = String(node.getAttribute('href') || '');
   if (buyPid > 0 || (href && href !== '#' && href.indexOf('a=add') !== -1)) {
    event.preventDefault();
    event.stopPropagation();
    var base = (typeof whmcsBaseUrl === 'string' ? whmcsBaseUrl : '').replace(/\/$/, '');
    var cycle = node.getAttribute('data-billingcycle') || 'triennially';
    document.cookie = 'ixir_plan_conf=; expires=Thu, 01 Jan 1970 00:00:00 GMT; path=/';
    var target = buyPid > 0
     ? (base + '/cart.php?a=add&pid=' + buyPid + '&billingcycle=' + encodeURIComponent(cycle) + '&ixir_new=1')
     : href;
    window.location.assign(target);
    return;
   }
  }

  if (!node.classList.contains('ssl-buy-btn')) return;
  event.preventDefault();
  var menu = document.querySelector('.ixir-cart-menu');
  var url = menu ? menu.getAttribute('data-cart-add') : '';
  if (!url || !window.jQuery) return;
  var label = node.textContent;
  var card = node.closest('article');
  var amount = card ? card.querySelector('.ixir-wh-amount, .ixir-cs-amount') : null;
  var price = amount ? amount.textContent.replace(/\s+/g, ' ').trim() : '';
  node.classList.add('is-adding');
  node.setAttribute('aria-disabled', 'true');
  window.jQuery.ajax({
   url: url,
   type: 'POST',
   dataType: 'json',
   data: {
    pid: node.getAttribute('data-pid'),
    billingcycle: node.getAttribute('data-billingcycle') || 'triennially',
    price: price,
    token: window.csrfToken || (typeof csrfToken !== 'undefined' ? csrfToken : '')
   }
  }).done(function(data) {
   if (!data || !data.ok || !data.items) {
    node.textContent = 'Eklenemedi';
    window.setTimeout(function() {
     node.textContent = label;
    }, 1600);
    return;
   }
   if (window.ixirPaintCartMenus) {
    window.ixirPaintCartMenus(data.items, parseInt(data.cartCount, 10) || data.items.length);
   }
   ixirOpenMiniCart();
   node.textContent = 'Sepete Eklendi';
   window.setTimeout(function() {
    node.textContent = label;
   }, 1600);
  }).fail(function() {
   node.textContent = 'Eklenemedi';
   window.setTimeout(function() {
    node.textContent = label;
   }, 1600);
  }).always(function() {
   node.classList.remove('is-adding');
   node.removeAttribute('aria-disabled');
  });
 }, true);
 {/literal}
</script>