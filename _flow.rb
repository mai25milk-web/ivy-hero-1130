# encoding: utf-8
# 素材の丸が横に流れる確認ページ（a/flow1.html＝下の帯、a/flow2.html＝左の列）を作る
src = File.read('a/index.html', encoding: 'UTF-8')
COMMON = <<CSS
@media (min-width:768px){
.hero.he .he__on{left:80px;top:112px}
.hero.he .he__catch--img{margin-left:-58px}
.hero.he .he__sub{margin-left:-.5em;letter-spacing:.06em;margin-top:20px!important}
.he__on .dk__cta{position:relative;margin-top:32px;display:inline-flex;width:auto}
.flw{overflow:hidden;-webkit-mask-image:linear-gradient(90deg,transparent,#000 7%,#000 93%,transparent);mask-image:linear-gradient(90deg,transparent,#000 7%,#000 93%,transparent)}
.flw__track{display:flex;width:max-content;margin:0;padding:8px 0;list-style:none;animation:flw 45s linear infinite}
.flw:hover .flw__track{animation-play-state:paused}
.flw li{flex:none;display:flex;flex-direction:column;align-items:center;gap:8px;margin-right:var(--gap)}
.flw img{width:var(--s);height:var(--s);border-radius:50%;object-fit:cover;border:4px solid #fff;box-shadow:0 4px 14px rgba(0,0,0,.28)}
.flw b{font-family:"Zen Maru Gothic",sans-serif;font-size:17px;color:#fff;text-shadow:0 1px 3px rgba(0,0,0,.6),0 0 10px rgba(0,0,0,.4)}
@keyframes flw{to{transform:translateX(-50%)}}
}
@media (prefers-reduced-motion:reduce){.flw__track{animation:none}}
CSS
V1 = '@media (min-width:768px){.flw{position:absolute;z-index:3;left:0;right:0;bottom:84px;--s:136px;--gap:36px}}'
V2 = '@media (min-width:768px){.flw{position:relative;width:min(640px,46vw);margin-top:32px;--s:112px;--gap:24px}.he__on .flw{margin-left:-24px}}'
def js(into)
  "<script>(function(){if(innerWidth<768)return;var p=document.querySelector('.dk-panel'),on=document.querySelector('.he__on');var lis=[].slice.call(p.querySelectorAll('.dk li'));var m=document.createElement('div');m.className='flw';var t=document.createElement('ul');t.className='flw__track';for(var k=0;k<2;k++)lis.forEach(function(li){var c=li.cloneNode(true);if(k)c.setAttribute('aria-hidden','true');t.appendChild(c)});m.appendChild(t);var cta=p.querySelector('.dk__cta');#{into}on.appendChild(cta);p.remove();})();</script>"
end
[['flow1.html', V1, "document.querySelector('.hero').appendChild(m);"], ['flow2.html', V2, "on.appendChild(m);"]].each do |f, v, into|
  s = src.sub('</head>', "<style>#{COMMON}#{v}</style></head>").sub('</body>', js(into) + '</body>')
  s = s.sub('<head>', '<head><meta name="robots" content="noindex">')
  File.write("a/#{f}", s)
end
puts 'ok'
