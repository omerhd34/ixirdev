<!DOCTYPE html>
<html lang="tr">
<head>
 <meta charset="utf-8">
 <title>{$ixirEmailTitle|default:$subject} - {$companyname}</title>
 {include file="$template/includes/head.tpl"}
</head>
<body class="ixp-mail-page">
 {capture assign="ixirMailStyle"}{literal}
 <base target="_blank">
 <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&family=Space+Grotesk:wght@600;700&display=swap">
 <style>
  html, body, #bodyTable, #bodyCell { height: auto !important; min-height: 0 !important; background: #fff !important; }
  body { margin: 0 !important; padding: 26px 28px !important; box-sizing: border-box; color: #314155; font: 15px/1.65 Roboto, "Segoe UI", Arial, sans-serif; overflow-wrap: anywhere; }
  #bodyTable, #templateContainer { width: 100% !important; max-width: 100% !important; margin: 0 !important; border: 0 !important; }
  #bodyCell { padding: 0 !important; border: 0 !important; }
  #templateHeader, #templateFooter { display: none !important; }
  #templateBody { background: #fff !important; border: 0 !important; }
  .bodyContent { padding: 0 !important; color: #314155 !important; font: 15px/1.65 Roboto, "Segoe UI", Arial, sans-serif !important; text-align: left !important; }
  .bodyContent p { margin: 0 0 16px; }
  .bodyContent a { color: #3a6fe0 !important; font-weight: 600; }
  .bodyContent strong, .bodyContent b { color: #1d2a3a; }
  #templateBody td.bodyContent > p:first-child { margin-bottom: 8px; color: #1d2a3a; font-size: 18px; font-weight: 700; }
  .ixm-box { margin: 20px 0 24px; border: 1px solid #e3ebf4; border-radius: 14px; overflow: hidden; }
  .ixm-group + .ixm-group { border-top: 8px solid #f1f5fa; }
  .ixm-row { display: flex; align-items: baseline; justify-content: space-between; gap: 24px; padding: 12px 18px; }
  .ixm-row + .ixm-row { border-top: 1px solid #eef3f8; }
  .ixm-row span { color: #64748a; }
  .ixm-row b { color: #1d2a3a; font-weight: 600; text-align: right; }
  .ixm-item span { color: #1d2a3a; font-weight: 500; }
  .ixm-item small { display: block; margin-top: 2px; color: #7d8b9c; font-size: 13px; font-weight: 400; }
  .ixm-item b { white-space: nowrap; }
  .ixm-total { background: #f3f7ff; }
  .ixm-total span { color: #1d2a3a; font-weight: 600; }
  .ixm-total b { color: #234fb8; font-size: 18px; font-weight: 700; white-space: nowrap; }
  .bodyContent .ixm-cta { margin: 26px 0; text-align: center; }
  .bodyContent a.ixm-button { display: inline-block; padding: 13px 28px; border-radius: 12px; background: #3a6fe0; color: #fff !important; font-weight: 700; text-decoration: none; }
  .bodyContent a.ixm-button:hover { background: #234fb8; }
  img { max-width: 100%; height: auto; }
  @media (max-width: 480px) { body { padding: 20px 18px !important; } .ixm-row { gap: 14px; padding: 11px 14px; } }
 </style>
 {/literal}{/capture}
 <main class="ixp ixp-mail">
  <div class="ixp-mail-top">
   <a href="{$WEB_ROOT}/" title="Ana sayfa" aria-label="ixirhost ana sayfa">
    <img src="{$WEB_ROOT}/templates/{$template}/img/logo-color.webp" alt="ixirhost" width="189" height="44">
   </a>
   <button type="button" class="ixp-btn ixp-btn--ghost" id="ixirMailClose">
    <i class="fas fa-times" aria-hidden="true"></i> Sekmeyi Kapat
   </button>
  </div>
  <header class="ixp-mail-head" style="--ixp-hero-image: url('{$WEB_ROOT}/templates/{$template}/img/hero-bg.jpg');">
   <span class="ixp-mail-badge"><i class="far fa-envelope-open" aria-hidden="true"></i></span>
   <div class="ixp-mail-copy">
    <h1>{$ixirEmailTitle|default:$subject}</h1>
    {if is_array($attachments) && count($attachments) > 0}
     <ul class="ixp-mail-files" aria-label="Ek dosyalar">
      {foreach $attachments as $attachedFile}
       <li><i class="fas fa-paperclip" aria-hidden="true"></i> {$attachedFile}</li>
      {/foreach}
     </ul>
    {/if}
   </div>
  </header>
  <section class="ixp-mail-card">
   <iframe id="ixirMailFrame" title="E-posta içeriği" sandbox="allow-same-origin allow-popups allow-popups-to-escape-sandbox"
    srcdoc="{$ixirEmailMessage|default:$message|escape}{$ixirMailStyle|escape}"></iframe>
  </section>
  <footer class="ixp-mail-site">
   <div class="ixp-mail-social">
    <ul aria-label="Sosyal medya hesaplarımız">
     <li><a class="is-facebook" href="https://www.facebook.com/ixirhost" target="_blank" rel="nofollow noopener" title="Facebook" aria-label="Facebook"><i class="fab fa-facebook-f" aria-hidden="true"></i></a></li>
     <li><a class="is-twitter" href="https://x.com/ixirhost" target="_blank" rel="nofollow noopener" title="X (Twitter)" aria-label="X (Twitter)"><i class="fab fa-twitter" aria-hidden="true"></i></a></li>
     <li><a class="is-linkedin" href="https://www.linkedin.com/company/iksir-internet-hizmetleri-a-%C5%9F-/home/" target="_blank" rel="nofollow noopener" title="LinkedIn" aria-label="LinkedIn"><i class="fab fa-linkedin-in" aria-hidden="true"></i></a></li>
     <li><a class="is-youtube" href="https://www.youtube.com/ixirhostcom" target="_blank" rel="nofollow noopener" title="YouTube" aria-label="YouTube"><i class="fab fa-youtube" aria-hidden="true"></i></a></li>
     <li><a class="is-instagram" href="https://www.instagram.com/ixirhost" target="_blank" rel="nofollow noopener" title="Instagram" aria-label="Instagram"><i class="fab fa-instagram" aria-hidden="true"></i></a></li>
    </ul>
   </div>
   <div class="ixp-mail-legal">
    <nav aria-label="Alt bağlantılar">
     <a href="{$WEB_ROOT}/musteri-paneli" target="_blank">Hesabınıza Giriş Yapın</a>
     <a href="{$WEB_ROOT}/destek" target="_blank">Destek</a>
     <a href="{$WEB_ROOT}/hizmetsozlesmesi" target="_blank">Hizmet Sözleşmesi</a>
     <a href="{$WEB_ROOT}/gizlilikpolitikasi" target="_blank">Gizlilik İlkesi</a>
     <a href="{$WEB_ROOT}/kurumsal" target="_blank">Hakkımızda</a>
    </nav>
    <p>© {$smarty.now|date_format:'%Y'} İksir İnternet Hizmetleri A.Ş.</p>
   </div>
  </footer>
 </main>
 <script>
  var ixirMailList = '{$WEB_ROOT}/musteri-paneli/epostalar';
  {literal}
   document.getElementById('ixirMailClose').addEventListener('click', function() {
    window.close();
    setTimeout(function() { window.location.href = ixirMailList; }, 300);
   });
   (function() {
    var frame = document.getElementById('ixirMailFrame');
    function fit() {
     var doc = frame.contentDocument;
     if (!doc || !doc.body) return;
     if (doc.fonts && !frame.ixirFonts) {
      frame.ixirFonts = true;
      doc.fonts.ready.then(fit);
     }
     frame.style.height = '0px';
     frame.style.height = Math.max(doc.documentElement.scrollHeight, doc.body.scrollHeight) + 'px';
    }
    frame.addEventListener('load', fit);
    window.addEventListener('load', fit);
    window.addEventListener('resize', fit);
    fit();
   })();
  {/literal}
 </script>
</body>
</html>
