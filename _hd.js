/* 下へスクロール中はヘッダーを隠し、上へ戻すと出す／スマホの固定ボタンは最初の画面を過ぎたら出す */
(function () {
  var hd = document.querySelector('.hd'), btn = document.querySelector('.hd__menu'), bar = document.querySelector('.spbar'),
      hero = document.querySelector('.hero,.sub-hero'), last = scrollY, ticking = false;
  function upd() {
    var y = scrollY, open = btn && btn.getAttribute('aria-expanded') === 'true';
    if (hd) {
      if (open || y < 120 || y < last - 4) hd.classList.remove('is-hide');
      else if (y > last + 4) hd.classList.add('is-hide');
    }
    if (bar) { var c = document.querySelector(".hero__cta"); var past = c && c.offsetParent ? c.getBoundingClientRect().bottom < 0 : y > (hero ? hero.offsetHeight * 0.6 : 300); bar.classList.toggle("is-show", past); }
    last = y; ticking = false;
  }
  addEventListener('scroll', function () { if (!ticking) { ticking = true; requestAnimationFrame(upd); } }, { passive: true });
  upd();
})();
/* 小鳥：見えたら話しかける */
(function () {
  var els = document.querySelectorAll('.tori');
  if (!els.length) return;
  if (!('IntersectionObserver' in window)) { els.forEach(function (e) { e.classList.add('is-talk'); }); return; }
  var io = new IntersectionObserver(function (es) { es.forEach(function (en) { if (en.isIntersecting) { en.target.classList.add('is-talk'); io.unobserve(en.target); } }); }, { rootMargin: '0px 0px -15% 0px' });
  els.forEach(function (e) { io.observe(e); });
})();
