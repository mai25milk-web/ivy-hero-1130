/* 下へスクロール中はヘッダーを隠し、上へ戻すと出す（写真や本文にロゴがかぶらないように） */
(function () {
  var hd = document.querySelector('.hd'), btn = document.querySelector('.hd__menu'), last = scrollY, ticking = false;
  if (!hd) return;
  function upd() {
    var y = scrollY, open = btn && btn.getAttribute('aria-expanded') === 'true';
    if (open || y < 120 || y < last - 4) hd.classList.remove('is-hide');
    else if (y > last + 4) hd.classList.add('is-hide');
    last = y; ticking = false;
  }
  addEventListener('scroll', function () { if (!ticking) { ticking = true; requestAnimationFrame(upd); } }, { passive: true });
})();
