{math equation="x + 2592000" x=$smarty.now assign="ixirSoonTs"}
{assign var="ixirTodayKey" value=$smarty.now|date_format:"%Y%m%d"}
{assign var="ixirSoonKey" value=$ixirSoonTs|date_format:"%Y%m%d"}
{assign var="ixirDomTotal" value=0}
{assign var="ixirDomSoon" value=0}
{assign var="ixirDomRenew" value=0}
{if $domains}
 {foreach $domains as $domain}
  {math equation="x + 1" x=$ixirDomTotal assign="ixirDomTotal"}
  {if $domain.autorenew}{math equation="x + 1" x=$ixirDomRenew assign="ixirDomRenew"}{/if}
  {assign var="ixirDueKey" value=""}
  {if $domain.normalisedNextDueDate}
   {if $domain.normalisedNextDueDate|regex_replace:'#^[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]$':'YMD' == 'YMD'}
    {assign var="ixirDueKey" value=$domain.normalisedNextDueDate}
   {else}
    {assign var="ixirDueKey" value=$domain.normalisedNextDueDate|date_format:"%Y%m%d"}
   {/if}
  {/if}
  {assign var="ixirRowSoon" value=0}
  {if $ixirDueKey >= 19700101 && $ixirDueKey >= $ixirTodayKey && $ixirDueKey <= $ixirSoonKey}{assign var="ixirRowSoon" value=1}{/if}
  {if !$ixirRowSoon && $domain.expiringSoon}{assign var="ixirRowSoon" value=1}{/if}
  {assign var="ixirStatusKey" value=$domain.statusClass|lower}
  {if !$ixirStatusKey && $domain.status == 'Active'}{assign var="ixirStatusKey" value="active"}{/if}
  {if $ixirStatusKey != 'active'}{assign var="ixirRowSoon" value=0}{/if}
  {if $ixirRowSoon}{math equation="x + 1" x=$ixirDomSoon assign="ixirDomSoon"}{/if}
 {/foreach}
{/if}

<div class="ixp" id="alan-adlarim">
 {include file="$template/components/clientarea/shell.tpl" ixirPanelTab="domains"}

 <div class="ixp-main ixp-domains">
  {if $warnings}
   {include file="$template/includes/alert.tpl" type="warning" msg=$warnings textcenter=true}
  {/if}

  <section class="ixp-dom-promo">
   <div>
    <h2><i class="fas fa-pencil-alt" aria-hidden="true"></i> Projeleriniz İçin Yeni Alan Adları Kaydedin!</h2>
    <p>Özel fiyatlarla projeleriniz için alan adları tescil edin. İlk yıl için %20'ye varan indirimler sizleri bekliyor.
    </p>
   </div>
   <a href="{$WEB_ROOT}/domain-sorgu">Hemen Alan Adı Sorgula</a>
  </section>

  <section class="ixp-card" aria-label="Alan adları">
   <div class="ixp-card-head">
    <h2><i class="fas fa-user-circle" aria-hidden="true"></i> Alan Adlarım</h2>
   </div>

   <div class="ixp-dom-stats">
    <article class="ixp-dom-stat">
     <span class="ixp-dom-stat-icon"><i class="fas fa-globe" aria-hidden="true"></i></span>
     <span>
      <strong>{$ixirDomTotal}</strong>
      <small>Toplam Alan Adı</small>
     </span>
    </article>
    <article class="ixp-dom-stat">
     <span class="ixp-dom-stat-icon"><i class="far fa-clock" aria-hidden="true"></i></span>
     <span>
      <strong>{$ixirDomSoon}</strong>
      <small>30 Gün İçinde Sona Erecek</small>
     </span>
    </article>
    <article class="ixp-dom-stat">
     <span class="ixp-dom-stat-icon"><i class="fas fa-sync-alt" aria-hidden="true"></i></span>
     <span>
      <strong>{$ixirDomRenew}</strong>
      <small>Otomatik Yenilenen</small>
     </span>
    </article>
    <a class="ixp-dom-register" href="{$WEB_ROOT}/domain-sorgu">
     <span class="ixp-dom-register-icon"><i class="fas fa-plus" aria-hidden="true"></i></span>
     <span>
      <strong>Yeni</strong>
      <small>Alan Adı Tescil Et</small>
     </span>
    </a>
   </div>

   <aside class="ixp-dom-tip" id="ixpDomTip">
    <span class="ixp-dom-tip-icon" aria-hidden="true"><i class="fas fa-lightbulb"></i></span>
    <span>
     <strong>Alan Adı İpucu</strong>
     <p id="ixpDomTipText" aria-live="polite">com/net/org domainlerde dns yönetimini panelinizden ücretsiz yapabilirsiniz.</p>
    </span>
    <button type="button" class="ixp-dom-tip-close" id="ixpDomTipNext" aria-label="Sonraki ipucunu göster" title="Sonraki ipucu">
     <i class="fas fa-sync-alt" aria-hidden="true"></i>
    </button>
   </aside>

   <div class="ixp-dom-filters" role="group" aria-label="Alan adı filtreleri">
    <div class="ixp-dom-filters-row">
     <div class="ixp-dom-filters-group">
      <div class="ixp-dom-tabs" role="group" aria-label="Duruma göre filtrele">
       <button type="button" class="ixp-dom-tab" data-status="" aria-pressed="true">Tümü <span>{$ixirDomTotal}</span></button>
       <button type="button" class="ixp-dom-tab is-active" data-status="active" aria-pressed="false">Aktif <span>0</span></button>
       <button type="button" class="ixp-dom-tab is-pending" data-status="pending" aria-pressed="false">Beklemede <span>0</span></button>
       <button type="button" class="ixp-dom-tab is-expired" data-status="expired" aria-pressed="false">Süresi Dolmuş <span>0</span></button>
      </div>
      <div class="ixp-dom-chips" role="group" aria-label="Ek filtreler">
       <button type="button" class="ixp-dom-chip" data-flag="renew" aria-pressed="false">
        <i class="fas fa-sync-alt" aria-hidden="true"></i> Oto-Yenileme Açık <span>0</span>
       </button>
       <button type="button" class="ixp-dom-chip" data-flag="soon" aria-pressed="false">
        <i class="far fa-clock" aria-hidden="true"></i> 30 Gün İçinde Bitecek <span>0</span>
       </button>
      </div>
     </div>
     <div class="ixp-dom-filters-end">
      <div class="ixp-dom-result" id="ixpDomResultRow" hidden>
       <span id="ixpDomResult" aria-live="polite"></span>
       <button type="button" class="ixp-dom-clear" id="ixpDomClear">
        <i class="fas fa-times" aria-hidden="true"></i> Filtreleri Temizle
       </button>
      </div>
      <label class="ixp-dom-search">
       <i class="fas fa-search" aria-hidden="true"></i>
       <input type="search" id="ixpDomSearch" placeholder="Alan adı, durum veya tarih ara" aria-label="Alan adı ara" autocomplete="off">
      </label>
     </div>
    </div>
   </div>

   <form id="domainForm" method="post" action="{$WEB_ROOT}/clientarea.php?action=bulkdomain">
    <input id="bulkaction" name="update" type="hidden" />
    <div class="ixp-dom-bulk" id="ixpDomBulk" hidden>
     <span id="ixpDomBulkCount">0 alan adı seçildi</span>
     <a href="#" id="nameservers" class="setBulkAction">Nameserver</a>
     <a href="#" id="autorenew" class="setBulkAction">Otomatik Yenileme</a>
     <a href="#" id="reglock" class="setBulkAction">Registrar Kilidi</a>
     <a href="#" id="contactinfo" class="setBulkAction">İletişim</a>
     {if $allowrenew}<a href="#" id="renewDomains" class="setBulkAction">Yenile</a>{/if}
    </div>
    <div class="ixp-dom-table-wrap">
     <table class="ixp-dom-table" id="tableDomainsList">
      <thead>
       <tr>
        <th class="ixp-dom-checkcol"><input type="checkbox" id="ixpDomAll" aria-label="Görünen alan adlarını seç"></th>
        <th data-sort="text">Alan Adı</th>
        <th data-sort="date">Kayıt Tarihi</th>
        <th data-sort="date">Sonraki Ödeme Tarihi</th>
        <th data-sort="text">Otomatik Yenileme</th>
        <th data-sort="text">Durum</th>
        <th>İşlemler</th>
       </tr>
      </thead>
      <tbody>
       {if $domains}{foreach $domains as $domain}
       {assign var="ixirDueKey" value=""}
       {if $domain.normalisedNextDueDate}
       {if $domain.normalisedNextDueDate|regex_replace:'#^[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]$':'YMD' == 'YMD'}
       {assign var="ixirDueKey" value=$domain.normalisedNextDueDate}
       {else}
       {assign var="ixirDueKey" value=$domain.normalisedNextDueDate|date_format:"%Y%m%d"}
       {/if}
       {/if}
       {assign var="ixirRowSoon" value=0}
       {if $ixirDueKey >= 19700101 && $ixirDueKey >= $ixirTodayKey && $ixirDueKey <= $ixirSoonKey}{assign var="ixirRowSoon" value=1}{/if}
       {if !$ixirRowSoon && $domain.expiringSoon}{assign var="ixirRowSoon" value=1}{/if}
       {assign var="ixirStatusKey" value=$domain.statusClass|lower}
       {if !$ixirStatusKey && $domain.status == 'Active'}{assign var="ixirStatusKey" value="active"}{/if}
       {if $ixirStatusKey != 'active'}{assign var="ixirRowSoon" value=0}{/if}
       <tr data-active="{if $ixirStatusKey == 'active'}1{else}0{/if}"
        data-pending="{if $ixirStatusKey|regex_replace:'#^pending.*$#':'pending' == 'pending'}1{else}0{/if}"
        data-expired="{if $ixirStatusKey == 'expired' || $ixirStatusKey == 'grace' || $ixirStatusKey == 'redemption' || $ixirStatusKey == 'cancelled'}1{else}0{/if}"
        data-renew="{if $domain.autorenew}1{else}0{/if}" data-soon="{if $ixirRowSoon}1{else}0{/if}"
        data-search="{$domain.domain|escape} {$domain.statustext|escape} {$domain.registrationdate|escape} {$domain.nextduedate|escape} {if $domain.autorenew}etkin{else}kapalı{/if}">
        <td class="ixp-dom-checkcol">
         <input type="checkbox" name="domids[]" class="domids stopEventBubble" value="{$domain.id}" />
        </td>
        <td>
         <a class="ixp-dom-name" href="http://{$domain.domain|escape:'url'}" target="_blank" rel="noopener">
          <i class="fas fa-globe" aria-hidden="true"></i>
          {$domain.domain|escape}
         </a>
        </td>
        <td data-value="{$domain.normalisedRegistrationDate|default:$domain.registrationdate|escape}">{$domain.registrationdate|escape}</td>
        <td data-value="{$ixirDueKey|default:$domain.nextduedate|escape}">{$domain.nextduedate|escape}</td>
        <td>
         {if $domain.autorenew}
         <span class="ixp-dom-renew is-on"><i class="far fa-check-circle" aria-hidden="true"></i> Etkin</span>
         {else}
         <span class="ixp-dom-renew is-off"><i class="far fa-times-circle" aria-hidden="true"></i> Kapalı</span>
         {/if}
        </td>
        <td><span class="ixp-dom-status is-{$ixirStatusKey|escape}">{$domain.statustext|escape}</span></td>
        <td>
         <a class="ixp-dom-manage" href="{$WEB_ROOT}/clientarea.php?action=domaindetails&amp;id={$domain.id}">
          <i class="fas fa-cog" aria-hidden="true"></i> Yönet
         </a>
        </td>
       </tr>
       {/foreach}{/if}
      </tbody>
     </table>
     <p class="ixp-dom-empty" id="ixpDomEmpty" hidden>Gösterilecek alan adı bulunmuyor.</p>
    </div>
   </form>
  </section>

  <section class="ixp-boost-wrap" aria-label="Alan adınızı güçlendirin">
   <h2><span>Alan Adınızı Güçlendirin</span></h2>
   <div class="ixp-boost-grid">
    <article class="ixp-boost">
     <div class="ixp-boost-top">
      <span class="ixp-boost-badge">En Popüler</span>
      <span class="ixp-boost-icon"><i class="fas fa-shield-alt" aria-hidden="true"></i></span>
      <h3>SSL Sertifikası</h3>
     </div>
     <div class="ixp-boost-body">
      <p>Alan adınızı SSL sertifikası ile güvenli hale getirin, ziyaretçilerinizin güvenini kazanın.</p>
      <ul>
       <li><i class="fas fa-check" aria-hidden="true"></i> Google sıralamasında avantaj</li>
       <li><i class="fas fa-check" aria-hidden="true"></i> Veri güvenliği ve şifreleme</li>
       <li><i class="fas fa-check" aria-hidden="true"></i> Güvenli ödeme imkanı</li>
      </ul>
      <div class="ixp-boost-buy">
       <strong><small>TL</small> 199 <span>/ yıl</span></strong>
       <a class="ixp-btn ixp-btn--blue" href="{$WEB_ROOT}/ssl-sertifikalari">Satın Al <i class="fas fa-chevron-right"
         aria-hidden="true"></i></a>
      </div>
     </div>
    </article>
    <article class="ixp-boost">
     <div class="ixp-boost-top">
      <span class="ixp-boost-icon"><i class="fas fa-server" aria-hidden="true"></i></span>
      <h3>Web Hosting</h3>
     </div>
     <div class="ixp-boost-body">
      <p>Alan adınız için hızlı ve güvenilir hosting çözümleri ile sitenizi hemen yayına alın.</p>
      <ul>
       <li><i class="fas fa-check" aria-hidden="true"></i> NVME Disk Altyapısı</li>
       <li><i class="fas fa-check" aria-hidden="true"></i> Benzersiz özellikler</li>
       <li><i class="fas fa-check" aria-hidden="true"></i> %99.9 Uptime Garantisi</li>
      </ul>
      <div class="ixp-boost-buy">
       <strong><small>TL</small> 55.50 <span>/ ay</span></strong>
       <a class="ixp-btn ixp-btn--blue" href="{$WEB_ROOT}/linux-hosting">Satın Al <i class="fas fa-chevron-right"
         aria-hidden="true"></i></a>
      </div>
     </div>
    </article>
    <article class="ixp-boost">
     <div class="ixp-boost-top">
      <span class="ixp-boost-badge is-sale">İndirimli</span>
      <span class="ixp-boost-icon"><i class="fas fa-envelope" aria-hidden="true"></i></span>
      <h3>Kurumsal E-posta</h3>
     </div>
     <div class="ixp-boost-body">
      <p>Alan adınızla profesyonel e-posta hesapları oluşturun ve kurumsal kimliğinizi güçlendirin.</p>
      <ul>
       <li><i class="fas fa-check" aria-hidden="true"></i> KVKK Uyumlu Bulut E-Posta</li>
       <li><i class="fas fa-check" aria-hidden="true"></i> Kişiler, Takvimler, Dosyalar</li>
       <li><i class="fas fa-check" aria-hidden="true"></i> Mobil uyumlu arayüz</li>
      </ul>
      <div class="ixp-boost-buy">
       <strong><small>TL</small> 577.15 <span>/ ay</span></strong>
       <a class="ixp-btn ixp-btn--blue" href="{$WEB_ROOT}/kurumsal-mail-hosting">Satın Al <i
         class="fas fa-chevron-right" aria-hidden="true"></i></a>
      </div>
     </div>
    </article>
   </div>
  </section>
 </div>
</div>
</div>
</div>

<script>
 {literal}
 (function() {
  var tipText = document.getElementById('ixpDomTipText');
  var tipNext = document.getElementById('ixpDomTipNext');
  if (tipText && tipNext) {
   var tips = [
    tipText.textContent.trim(),
    'Alan adınızı korumak için transfer kilitli durumda tutunuz.',
    'IDN (Internationalized Domain Name) desteği ile Türkçe karakterli alan adlarını da tescil edebilirsiniz.',
    'Cezalı ve kurtarma yenilemeleriyle karşılaşmamak için zamanında alan adlarınızı yenilemenizi öneririz.',
    'Uluslararası alan adı uzantılarında whois bilgileri artık kapalı gizliliğinizi koruyoruz.',
    'Hesabınıza bakiye ekleyip otomatik yenilemeyi aktif ederseniz süresi geldiğinde alan adınız otomatik yenilenir.'
   ];
   var tipIndex = 0;
   tipNext.addEventListener('click', function() {
    tipIndex = (tipIndex + 1) % tips.length;
    tipText.textContent = tips[tipIndex];
   });
  }

  var table = document.getElementById('tableDomainsList');
  if (!table) return;
  var rows = Array.prototype.slice.call(table.querySelectorAll('tbody tr'));
  var search = document.getElementById('ixpDomSearch');
  var empty = document.getElementById('ixpDomEmpty');
  var selectAll = document.getElementById('ixpDomAll');
  var bulk = document.getElementById('ixpDomBulk');
  var bulkCount = document.getElementById('ixpDomBulkCount');
  var tabs = Array.prototype.slice.call(document.querySelectorAll('.ixp-dom-tab'));
  var chips = Array.prototype.slice.call(document.querySelectorAll('.ixp-dom-chip'));
  var result = document.getElementById('ixpDomResult');
  var resultRow = document.getElementById('ixpDomResultRow');
  var clear = document.getElementById('ixpDomClear');
  var emptyText = empty ? empty.textContent : '';
  var status = '';
  var flags = { renew: false, soon: false };

  function has(row, name) {
   return row.getAttribute('data-' + name) === '1';
  }

  try {
   if (localStorage.getItem('ixpDomOnlyActive') === '1' && rows.some(function(row) { return has(row, 'active'); })) status = 'active';
  } catch (e) {}

  function visibleRows() {
   return rows.filter(function(row) { return row.style.display !== 'none'; });
  }

  function matches(row, query, wantedStatus, wantedFlags) {
   if (wantedStatus && !has(row, wantedStatus)) return false;
   if (wantedFlags.renew && !has(row, 'renew')) return false;
   if (wantedFlags.soon && !has(row, 'soon')) return false;
   return !query || (row.getAttribute('data-search') || '').toLocaleLowerCase('tr').indexOf(query) !== -1;
  }

  function setButton(button, pressed, count) {
   button.setAttribute('aria-pressed', pressed ? 'true' : 'false');
   button.classList.toggle('is-zero', count === 0);
   button.querySelector('span').textContent = count;
  }

  function apply() {
   var query = search ? search.value.trim().toLocaleLowerCase('tr') : '';
   var filtered = Boolean(status || flags.renew || flags.soon || query);
   var shown = 0;
   rows.forEach(function(row) {
    var ok = matches(row, query, status, flags);
    row.style.display = ok ? '' : 'none';
    if (ok) {
     shown += 1;
    } else {
     var box = row.querySelector('.domids');
     if (box) box.checked = false;
    }
   });
   tabs.forEach(function(tab) {
    var value = tab.getAttribute('data-status');
    setButton(tab, value === status, rows.filter(function(row) {
     return matches(row, query, value, flags);
    }).length);
   });
   chips.forEach(function(chip) {
    var flag = chip.getAttribute('data-flag');
    var wanted = { renew: flags.renew, soon: flags.soon };
    wanted[flag] = true;
    setButton(chip, flags[flag], rows.filter(function(row) {
     return matches(row, query, status, wanted);
    }).length);
   });
   if (resultRow) resultRow.hidden = !filtered;
   if (result) result.textContent = shown + ' / ' + rows.length + ' alan adı';
   if (empty) {
    empty.hidden = shown !== 0;
    empty.textContent = rows.length ? 'Bu filtrelere uygun alan adı bulunamadı.' : emptyText;
   }
   updateBulk();
  }

  function setStatus(value) {
   status = value;
   try { localStorage.setItem('ixpDomOnlyActive', status === 'active' ? '1' : '0'); } catch (e) {}
  }

  function updateBulk() {
   var count = table.querySelectorAll('.domids:checked').length;
   if (bulk) bulk.hidden = count === 0;
   if (bulkCount) bulkCount.textContent = count + ' alan adı seçildi';
   if (selectAll) {
    var visible = visibleRows();
    var checked = visible.filter(function(row) {
     var box = row.querySelector('.domids');
     return box && box.checked;
    }).length;
    selectAll.checked = visible.length > 0 && checked === visible.length;
    selectAll.indeterminate = checked > 0 && checked < visible.length;
   }
  }

  tabs.forEach(function(tab) {
   tab.addEventListener('click', function() {
    setStatus(tab.getAttribute('data-status'));
    apply();
   });
  });
  chips.forEach(function(chip) {
   chip.addEventListener('click', function() {
    var flag = chip.getAttribute('data-flag');
    flags[flag] = !flags[flag];
    apply();
   });
  });
  if (clear) clear.addEventListener('click', function() {
   setStatus('');
   flags.renew = false;
   flags.soon = false;
   if (search) search.value = '';
   apply();
   if (tabs[0]) tabs[0].focus();
  });
  if (search) search.addEventListener('input', apply);
  if (selectAll) selectAll.addEventListener('change', function() {
   visibleRows().forEach(function(row) {
    var box = row.querySelector('.domids');
    if (box) box.checked = selectAll.checked;
   });
   updateBulk();
  });
  table.addEventListener('change', function(e) {
   if (e.target && e.target.classList.contains('domids')) updateBulk();
  });

  function dateKey(cell) {
   var value = (cell.getAttribute('data-value') || cell.textContent).trim();
   var match = value.match(/^(\d{4})\D?(\d{2})\D?(\d{2})/);
   if (match) return Number(match[1] + match[2] + match[3]);
   match = value.match(/^(\d{1,2})\D(\d{1,2})\D(\d{4})/);
   return match ? Number(match[3]) * 10000 + Number(match[2]) * 100 + Number(match[1]) : 0;
  }

  function setSortIcon(head) {
   var state = head.getAttribute('aria-sort');
   var name = state === 'ascending' ? 'fa-sort-up' : (state === 'descending' ? 'fa-sort-down' : 'fa-sort');
   head.querySelector('i').className = 'fas ' + name;
  }

  var heads = Array.prototype.slice.call(table.querySelectorAll('th[data-sort]'));
  if (rows.length > 1) heads.forEach(function(head) {
   var column = head.cellIndex;
   var isDate = head.getAttribute('data-sort') === 'date';
   var sorter = document.createElement('button');
   var icon = document.createElement('i');
   sorter.type = 'button';
   sorter.className = 'ixp-sort';
   sorter.textContent = head.textContent;
   icon.setAttribute('aria-hidden', 'true');
   sorter.appendChild(icon);
   head.textContent = '';
   head.appendChild(sorter);
   setSortIcon(head);

   sorter.addEventListener('click', function() {
    var direction = head.getAttribute('aria-sort') === 'ascending' ? -1 : 1;
    rows.sort(function(a, b) {
     var x = a.cells[column];
     var y = b.cells[column];
     var result = isDate ?
      dateKey(x) - dateKey(y) :
      x.textContent.trim().localeCompare(y.textContent.trim(), 'tr', { numeric: true });
     return result * direction;
    });
    rows.forEach(function(row) { row.parentNode.appendChild(row); });
    heads.forEach(function(other) {
     other.removeAttribute('aria-sort');
     if (other === head) other.setAttribute('aria-sort', direction === 1 ? 'ascending' : 'descending');
     setSortIcon(other);
    });
   });
  });
  apply();
 })();
 {/literal}
</script>