  <section class="ixir-as-plans ixir-wh-plans ixir-slide ixir-slide--right is-slide-on" id="ixir-as-plans"
   aria-labelledby="ixir-as-plans-title">
   <script>
    {literal}
     (function() {
      var root = document.getElementById('ixir-as-plans') || document.getElementById('ixir-wh-plans');
      if (!root || !window.IntersectionObserver) return;
      if (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
      if (window.matchMedia && window.matchMedia('(max-width: 1024px)').matches) return;
      root.classList.add('is-armed');
     })();
    {/literal}
   </script>
   <div class="container">
    <header class="ixir-as-plans-head ixir-wh-plans-head">
     <div class="ixir-badge-pill ixir-ssl-badge-pill">
      <i class="fas fa-shield-virus" aria-hidden="true"></i> ANTİSPAM LİSANSLARI
     </div>
     {include file="$template/components/Heading.tpl" title="AntiSpam Paketleri" id="ixir-as-plans-title" align="center"}
     <p>İhtiyacınıza uygun paketi seçin, e-postalarınızı hemen güvenceye alın.</p>
    </header>
    <div class="ixir-as-grid ixir-wh-grid">
     <article class="ixir-as-plan ixir-wh-plan">
      <header class="ixir-as-plan-head ixir-wh-plan-head">
       <h3>Budget</h3>
       <p>Küçük ekipler için başlangıç</p>
      </header>
      <div class="ixir-as-price ixir-wh-price">
       {if $ixirPlans[44].best.save}<s>{$ixirPlans[44].best.was} TL</s>{/if}
       <div class="ixir-as-amount ixir-wh-amount"><b>{$ixirPlans[44].best.whole|default:'—'}</b>{if $ixirPlans[44].best}<span>,{$ixirPlans[44].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
       {if $ixirPlans[44].best.save}<span class="ixir-as-save ixir-wh-save">%{$ixirPlans[44].best.save} tasarruf</span>{/if}
      </div>
      <div class="ixir-as-billing ixir-wh-billing">
       <button type="button" class="ixir-as-billing-btn ixir-wh-billing-btn" aria-expanded="false"
        aria-controls="ixir-as-bill-starter">Ödeme
        Planları</button>
       <div class="ixir-as-billing-pop ixir-wh-billing-pop" id="ixir-as-bill-starter" role="dialog"
        aria-label="Starter ödeme planı">
        <div class="ixir-as-billing-top ixir-wh-billing-top">
         <strong>Starter Planı</strong>
         <button type="button" class="ixir-as-billing-close ixir-wh-billing-close" aria-label="Kapat">&times;</button>
        </div>
        <table>
         <thead>
          <tr>
           <th>Periyot</th>
           <th>Aylık</th>
           <th>Toplam</th>
          </tr>
         </thead>
         <tbody>
          {foreach $ixirPlans[44].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
           <td>{$ixirCycle.label}</td>
           <td>{$ixirCycle.monthly} TL</td>
           <td>{$ixirCycle.total} TL</td>
          </tr>{/foreach}
         </tbody>
        </table>
        <p>* En avantajlı fiyat</p>
       </div>
      </div>
      <a class="ixir-as-buy ixir-wh-buy" data-pid="44" data-name="Starter" data-product="AntiSpam"
       data-billingcycle="{$ixirPlans[44].best.cycle|default:'annually'}" href="#">Satın Al</a>
      <ul class="ixir-as-specs ixir-wh-specs">
       <li><span>Mail Koruma Adeti</span><b>10</b></li>
       <li><span>Domain Koruma Adeti</span><b>1</b></li>
      </ul>
     </article>
     <article class="ixir-as-plan ixir-wh-plan">
      <header class="ixir-as-plan-head ixir-wh-plan-head">
       <h3>Economy</h3>
       <p>Büyüyen işletmeler için temel koruma</p>
      </header>
      <div class="ixir-as-price ixir-wh-price">
       {if $ixirPlans[45].best.save}<s>{$ixirPlans[45].best.was} TL</s>{/if}
       <div class="ixir-as-amount ixir-wh-amount"><b>{$ixirPlans[45].best.whole|default:'—'}</b>{if $ixirPlans[45].best}<span>,{$ixirPlans[45].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
       {if $ixirPlans[45].best.save}<span class="ixir-as-save ixir-wh-save">%{$ixirPlans[45].best.save} tasarruf</span>{/if}
      </div>
      <div class="ixir-as-billing ixir-wh-billing">
       <button type="button" class="ixir-as-billing-btn ixir-wh-billing-btn" aria-expanded="false"
        aria-controls="ixir-as-bill-essential">Ödeme
        Planları</button>
       <div class="ixir-as-billing-pop ixir-wh-billing-pop" id="ixir-as-bill-essential" role="dialog"
        aria-label="Essential ödeme planı">
        <div class="ixir-as-billing-top ixir-wh-billing-top">
         <strong>Essential Planı</strong>
         <button type="button" class="ixir-as-billing-close ixir-wh-billing-close" aria-label="Kapat">&times;</button>
        </div>
        <table>
         <thead>
          <tr>
           <th>Periyot</th>
           <th>Aylık</th>
           <th>Toplam</th>
          </tr>
         </thead>
         <tbody>
          {foreach $ixirPlans[45].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
           <td>{$ixirCycle.label}</td>
           <td>{$ixirCycle.monthly} TL</td>
           <td>{$ixirCycle.total} TL</td>
          </tr>{/foreach}
         </tbody>
        </table>
        <p>* En avantajlı fiyat</p>
       </div>
      </div>
      <a class="ixir-as-buy ixir-wh-buy" data-pid="45" data-name="Essential" data-product="AntiSpam"
       data-billingcycle="{$ixirPlans[45].best.cycle|default:'annually'}" href="#">Satın Al</a>
      <ul class="ixir-as-specs ixir-wh-specs">
       <li><span>Mail Koruma Adeti</span><b>30</b></li>
       <li><span>Domain Koruma Adeti</span><b>1</b></li>
      </ul>
     </article>
     <article class="ixir-as-plan ixir-wh-plan ixir-as-plan--best ixir-wh-plan--best">
      <span class="ixir-as-badge ixir-wh-badge">En İyi Tercih</span>
      <header class="ixir-as-plan-head ixir-wh-plan-head">
       <h3>Professional</h3>
       <p>Orta Ölçekli Firmalar için Kapsamlı Çözüm</p>
      </header>
      <div class="ixir-as-price ixir-wh-price">
       {if $ixirPlans[46].best.save}<s>{$ixirPlans[46].best.was} TL</s>{/if}
       <div class="ixir-as-amount ixir-wh-amount"><b>{$ixirPlans[46].best.whole|default:'—'}</b>{if $ixirPlans[46].best}<span>,{$ixirPlans[46].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
       {if $ixirPlans[46].best.save}<span class="ixir-as-save ixir-wh-save">%{$ixirPlans[46].best.save} tasarruf</span>{/if}
      </div>
      <div class="ixir-as-billing ixir-wh-billing">
       <button type="button" class="ixir-as-billing-btn ixir-wh-billing-btn" aria-expanded="false"
        aria-controls="ixir-as-bill-advanced">Ödeme Planları</button>
       <div class="ixir-as-billing-pop ixir-wh-billing-pop" id="ixir-as-bill-advanced" role="dialog"
        aria-label="Advanced ödeme planı">
        <div class="ixir-as-billing-top ixir-wh-billing-top">
         <strong>Advanced Planı</strong>
         <button type="button" class="ixir-as-billing-close ixir-wh-billing-close" aria-label="Kapat">&times;</button>
        </div>
        <table>
         <thead>
          <tr>
           <th>Periyot</th>
           <th>Aylık</th>
           <th>Toplam</th>
          </tr>
         </thead>
         <tbody>
          {foreach $ixirPlans[46].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
           <td>{$ixirCycle.label}</td>
           <td>{$ixirCycle.monthly} TL</td>
           <td>{$ixirCycle.total} TL</td>
          </tr>{/foreach}
         </tbody>
        </table>
        <p>* En avantajlı fiyat</p>
       </div>
      </div>
      <a class="ixir-as-buy ixir-wh-buy" data-pid="46" data-name="Advanced" data-product="AntiSpam"
       data-billingcycle="{$ixirPlans[46].best.cycle|default:'annually'}" href="#">Satın Al</a>
      <ul class="ixir-as-specs ixir-wh-specs">
       <li><span>Mail Koruma Adeti</span><b>100</b></li>
       <li><span>Domain Koruma Adeti</span><b>1</b></li>
      </ul>
     </article>
     <article class="ixir-as-plan ixir-wh-plan">
      <header class="ixir-as-plan-head ixir-wh-plan-head">
       <h3>Extreme</h3>
       <p>500 Kullanıcılı Kurumsal Ortamlar için</p>
      </header>
      <div class="ixir-as-price ixir-wh-price">
       {if $ixirPlans[47].best.save}<s>{$ixirPlans[47].best.was} TL</s>{/if}
       <div class="ixir-as-amount ixir-wh-amount"><b>{$ixirPlans[47].best.whole|default:'—'}</b>{if $ixirPlans[47].best}<span>,{$ixirPlans[47].best.fraction}</span>{/if}<small>TL<small>/ay</small></small></div>
       {if $ixirPlans[47].best.save}<span class="ixir-as-save ixir-wh-save">%{$ixirPlans[47].best.save} tasarruf</span>{/if}
      </div>
      <div class="ixir-as-billing ixir-wh-billing">
       <button type="button" class="ixir-as-billing-btn ixir-wh-billing-btn" aria-expanded="false"
        aria-controls="ixir-as-bill-premium">Ödeme
        Planları</button>
       <div class="ixir-as-billing-pop ixir-wh-billing-pop" id="ixir-as-bill-premium" role="dialog"
        aria-label="Premium ödeme planı">
        <div class="ixir-as-billing-top ixir-wh-billing-top">
         <strong>Premium Planı</strong>
         <button type="button" class="ixir-as-billing-close ixir-wh-billing-close" aria-label="Kapat">&times;</button>
        </div>
        <table>
         <thead>
          <tr>
           <th>Periyot</th>
           <th>Aylık</th>
           <th>Toplam</th>
          </tr>
         </thead>
         <tbody>
          {foreach $ixirPlans[47].cycles as $ixirCycle}<tr{if $ixirCycle.best} class="is-best"{/if}>
           <td>{$ixirCycle.label}</td>
           <td>{$ixirCycle.monthly} TL</td>
           <td>{$ixirCycle.total} TL</td>
          </tr>{/foreach}
         </tbody>
        </table>
        <p>* En avantajlı fiyat</p>
       </div>
      </div>
      <a class="ixir-as-buy ixir-wh-buy" data-pid="47" data-name="Premium" data-product="AntiSpam"
       data-billingcycle="{$ixirPlans[47].best.cycle|default:'annually'}" href="#">Satın Al</a>
      <ul class="ixir-as-specs ixir-wh-specs">
       <li><span>Mail Koruma Adeti</span><b>500</b></li>
       <li><span>Domain Koruma Adeti</span><b>1</b></li>
      </ul>
     </article>
    </div>
    <div class="ixir-as-shared-box ixir-wh-shared-box">
     <div class="ixir-as-shared-head ixir-wh-shared-head">
      <p class="ixir-as-shared-label ixir-wh-shared-label">Tüm paketlerde ortak bulunan özellikler</p>
      <span>Hangi paketi seçerseniz seçin, aşağıdaki özelliklerin tamamı dahildir.</span>
     </div>
     <ul class="ixir-as-shared ixir-wh-shared ixir-wh-shared--click">
      <li><i class="fas fa-globe" aria-hidden="true"></i>Domain Koruma</li>
      <li><i class="fas fa-envelope" aria-hidden="true"></i>Mail Koruma</li>
      <li><i class="fas fa-brain" aria-hidden="true"></i>Kendi Öğrenen Sistem</li>
      <li><i class="fas fa-shield-alt" aria-hidden="true"></i>%99.8 Koruma</li>
      <li><i class="fas fa-inbox" aria-hidden="true"></i>Gelen E-posta Koruması</li>
      <li><i class="fas fa-shield-check" aria-hidden="true"></i>Antivirüs Koruması</li>
      <li><i class="fas fa-lock" aria-hidden="true"></i>SMTP-TLS/SSL Desteği</li>
      <li><i class="fas fa-user-shield" aria-hidden="true"></i>KVKK 6698 Tam Uyumlu</li>
     </ul>
    </div>
   </div>

</section>