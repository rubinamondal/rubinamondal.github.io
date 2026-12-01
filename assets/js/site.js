/* SITE: header state, reading progress, the menu, copy buttons, calm mode, footer paw prints. */
(function(){
  var root = document.documentElement;

  /* calm mode: remembered in this browser only */
  var calmBtn = document.getElementById('calmBtn');
  function setCalm(on){
    root.classList.toggle('calm', on);
    if (calmBtn){ calmBtn.setAttribute('aria-pressed', on); calmBtn.textContent = 'Calm mode: ' + (on ? 'on' : 'off'); }
  }
  try{ setCalm(localStorage.getItem('rm-calm') === '1'); }catch(e){}
  if (calmBtn) calmBtn.addEventListener('click', function(){
    var on = !root.classList.contains('calm'); setCalm(on);
    try{ localStorage.setItem('rm-calm', on ? '1' : '0'); }catch(e){}
  });

  /* small message at the bottom of the screen */
  var toastEl = document.getElementById('toast'), tt;
  window.rmToast = function(msg){ if (!toastEl) return; toastEl.textContent = msg; toastEl.classList.add('on'); clearTimeout(tt); tt = setTimeout(function(){ toastEl.classList.remove('on'); }, 2200); };
  window.rmCopy = function(text, ok){
    try{ navigator.clipboard.writeText(text).then(ok, function(){ window.rmToast('Select the text to copy it'); }); }
    catch(e){ window.rmToast('Select the text to copy it'); }
  };

  /* header border + a trail of paw prints along the bottom edge as you read */
  var hud = document.getElementById('hud'), trail = document.getElementById('progTrail');
  function onScroll(){
    var y = window.scrollY, h = document.documentElement.scrollHeight - innerHeight;
    var p = h > 0 ? Math.min(1, y / h) : 0;
    hud.classList.toggle('scrolled', y > 8);
    trail.style.width = (Math.floor(p * innerWidth / 40) * 40) + 'px'; /* one print at a time */
  }
  addEventListener('scroll', onScroll, {passive:true}); onScroll();

  /* menu */
  var btn = document.getElementById('menuBtn'), sheet = document.getElementById('sheet');
  function setMenu(open){
    document.body.classList.toggle('menu-open', open); btn.setAttribute('aria-expanded', open); sheet.setAttribute('aria-hidden', !open);
    btn.firstChild.nodeValue = open ? 'Close ' : 'Menu ';
  }
  btn.addEventListener('click', function(){ setMenu(!document.body.classList.contains('menu-open')); });
  sheet.addEventListener('click', function(e){ if (e.target.closest('a')) setMenu(false); });
  addEventListener('keydown', function(e){ if (e.key === 'Escape') setMenu(false); });

  /* contact: copy the email address */
  var copyMail = document.getElementById('copyMail');
  if (copyMail) copyMail.addEventListener('click', function(){
    window.rmCopy(copyMail.dataset.email, function(){ window.rmToast('Email address copied'); });
  });

  /* footer: a dog trots across when you linger */
  var paws = document.getElementById('paws');
  /* 7 prints, well spaced, in their own lane between the links and the copyright line */
  if (paws) for (var i = 0; i < 7; i++){
    var s = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
    s.setAttribute('viewBox', '0 0 24 24'); s.innerHTML = '<use href="#g-paw"/>';
    s.style.left = (6 + i * 14) + '%'; s.style.top = (i % 2 ? 16 : 4) + 'px';
    s.style.transform = 'rotate(90deg)'; s.style.animationDelay = (i * .22) + 's';
    paws.appendChild(s);
  }
})();
