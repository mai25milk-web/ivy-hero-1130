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
/* 「教室の日」カレンダー：毎月 第1〜第3金曜に丸。今月と来月を出す（スマホは1か月ずつ） */
(function () {
  var box = document.querySelector('.ical'); if (!box) return;
  var OFF = []; /* 休みの日を 'YYYY-MM-DD' で足す */
  var now = new Date(), today = new Date(now.getFullYear(), now.getMonth(), now.getDate());
  function key(y, m, d) { return y + '-' + ('0' + (m + 1)).slice(-2) + '-' + ('0' + d).slice(-2); }
  function isOn(y, m, d) { var w = new Date(y, m, d).getDay(); return w === 5 && d <= 21 && OFF.indexOf(key(y, m, d)) < 0; }
  function month(y, m, i) {
    var d1 = new Date(y, m, 1).getDay(), n = new Date(y, m + 1, 0).getDate(), h = '';
    for (var k = 0; k < d1; k++) h += '<span></span>';
    for (var d = 1; d <= n; d++) {
      var past = new Date(y, m, d) < today, c = isOn(y, m, d) ? 'on' : '';
      if (past) c += ' past';
      h += '<span class="' + c + '"><i>' + d + '</i></span>';
    }
    return '<div class="ical__mo' + (i ? ' is-next' : '') + '"><p class="ical__ttl"><button type="button" class="ical__nav ical__prev" aria-label="今月を見る"' + (i ? '' : ' disabled') + '>‹</button>' +
      '<span>' + (m + 1) + '月<small>' + y + '</small></span><button type="button" class="ical__nav ical__nxt" aria-label="来月を見る"' + (i ? ' disabled' : '') + '>›</button></p>' +
      '<div class="ical__grid"><b>日</b><b>月</b><b>火</b><b>水</b><b>木</b><b>金</b><b>土</b>' + h + '</div></div>';
  }
  var y = today.getFullYear(), m = today.getMonth(), y2 = m === 11 ? y + 1 : y, m2 = (m + 1) % 12;
  box.querySelector('.ical__months').innerHTML = month(y, m, 0) + month(y2, m2, 1);
  for (var t = 0; t < 70; t++) {
    var x = new Date(y, m, today.getDate() + t);
    if (isOn(x.getFullYear(), x.getMonth(), x.getDate())) {
      var nx = box.querySelector('.ical__next'); nx.querySelector('b').textContent = (x.getMonth() + 1) + '月' + x.getDate() + '日'; nx.hidden = false; break;
    }
  }
  box.addEventListener('click', function (e) {
    if (e.target.closest('.ical__nxt')) box.classList.add('show-next');
    if (e.target.closest('.ical__prev')) box.classList.remove('show-next');
  });
})();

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
