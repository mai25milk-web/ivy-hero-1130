
/* v159 スクロールで中身をふわっと出す（ヒーローは除く） */
(function () {
  if (!('IntersectionObserver' in window)) return;
  if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
  var sel = 'main h2, .classes__head, .class, .card, .hello__txt, .hello__photos, .insta__head, .ig-embeds, .teacher__card, .teacher__body, .tworks__head, .tworks__grid li, .price__box, .price__info, .steps li, .faq details, .faq__more, .access > *, .contact__in, .sec .head, .mats';
  var els = [].slice.call(document.querySelectorAll(sel)).filter(function (el) {
    return !el.closest('.hero') && !el.closest('.mo') && el.getBoundingClientRect().top > innerHeight;
  });
  if (!els.length) return;
  document.documentElement.classList.add('js-mo');
  els.forEach(function (el) {
    el.classList.add('mo');
    var sib = el.parentNode ? [].filter.call(el.parentNode.children, function (c) { return c.classList.contains('mo'); }) : [];
    var i = sib.indexOf(el);
    if (i > 0) el.style.transitionDelay = Math.min(i, 4) * 0.12 + 's';
  });
  var io = new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('is-in'); io.unobserve(e.target); } });
  }, { rootMargin: '0px 0px -8% 0px' });
  els.forEach(function (el) { io.observe(el); });
  /* ページのいちばん下まで来たら残りを全部出す（下すぎて見えないままにならないように） */
  addEventListener('scroll', function () { if (innerHeight + scrollY >= document.documentElement.scrollHeight - 40) els.forEach(function (el) { el.classList.add('is-in'); }); }, { passive: true });
})();
