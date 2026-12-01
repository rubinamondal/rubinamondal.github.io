/* PUBLICATIONS: filter by thread, and copy a citation. */
(function(){
  var btns = [].slice.call(document.querySelectorAll('.filters button')), pubs = [].slice.call(document.querySelectorAll('.pub'));
  function apply(f){
    btns.forEach(function(x){ x.setAttribute('aria-pressed', x.dataset.f === f); });
    pubs.forEach(function(p){ p.hidden = !(f === 'all' || p.dataset.thread === f); });
  }
  btns.forEach(function(b){ b.addEventListener('click', function(){ apply(b.dataset.f); }); });
  var h = location.hash.replace('#', ''); if (h === 'dogs' || h === 'fish') apply(h);
  [].slice.call(document.querySelectorAll('.copy')).forEach(function(b){
    b.addEventListener('click', function(){
      window.rmCopy(b.dataset.cite, function(){
        b.textContent = 'Copied'; b.classList.add('done'); window.rmToast('Citation copied');
        setTimeout(function(){ b.textContent = 'Copy citation'; b.classList.remove('done'); }, 1800);
      });
    });
  });
})();
