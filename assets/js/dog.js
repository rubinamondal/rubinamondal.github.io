/* DOGS: the drawn dog on the home page blinks, twitches and wags; its eye and the peekers' eyes follow the pointer. */
(function(){
  var reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
  function calm(){ return reduce || document.documentElement.classList.contains('calm'); }

  /* on phones, crop the drawing to the bank, the street and the dog */
  var sceneSvg = document.getElementById('sceneSvg');
  if (sceneSvg){
    var mq = matchMedia('(max-width:640px)');
    var crop = function(){ sceneSvg.setAttribute('preserveAspectRatio', mq.matches ? 'xMaxYMax slice' : 'xMidYMax meet'); };
    crop(); (mq.addEventListener ? mq.addEventListener('change', crop) : mq.addListener(crop));
  }

  var dog = document.getElementById('dog'), pupil = document.getElementById('pupil');
  var eyes = [].slice.call(document.querySelectorAll('[data-eye]'));

  function lookHero(cx, cy){
    if (!dog || !pupil) return;
    var m = sceneSvg.getScreenCTM(); if (!m) return;
    var ex = m.a * 754 + m.e, ey = m.d * 60 + m.f;
    var dx = cx - ex, dy = cy - ey, d = Math.hypot(dx, dy) || 1, r = Math.min(1.7, d / 60);
    pupil.setAttribute('transform', 'translate(' + (dx / d * r).toFixed(2) + ' ' + (dy / d * r * .7).toFixed(2) + ')');
  }
  function lookPeekers(cx, cy){
    eyes.forEach(function(g){
      var white = g.querySelector('.peeker__white'), p = g.querySelector('.peeker__pupil');
      var b = white.getBoundingClientRect(); if (!b.width) return;
      var ex = b.left + b.width / 2, ey = b.top + b.height / 2;
      var dx = cx - ex, dy = cy - ey, d = Math.hypot(dx, dy) || 1, r = Math.min(8, d / 30);
      var flip = g.closest('.peeker--r') ? -1 : 1;
      p.setAttribute('transform', 'translate(' + (flip * dx / d * r).toFixed(2) + ' ' + (dy / d * r).toFixed(2) + ')');
    });
  }
  addEventListener('pointermove', function(e){ if (calm()) return; lookHero(e.clientX, e.clientY); lookPeekers(e.clientX, e.clientY); }, {passive:true});

  if (!dog) return;
  function once(cls, ms){ dog.classList.add(cls); setTimeout(function(){ dog.classList.remove(cls); }, ms); }
  (function blinkLoop(){ setTimeout(function(){ if (!calm()) once('blink', 200); blinkLoop(); }, 2600 + Math.random() * 3200); })();
  (function earLoop(){ setTimeout(function(){ if (!calm()) once('twitch', 520); earLoop(); }, 5000 + Math.random() * 6000); })();
  function wag(){ if (!calm() && !dog.classList.contains('wag')) once('wag', 1400); }
  dog.addEventListener('pointerenter', wag);
  dog.addEventListener('click', wag);
  setTimeout(wag, 4200);
  var name = document.querySelector('.name');
  if (name) name.addEventListener('pointerenter', function(){ if (!calm()) once('twitch', 520); });
})();
