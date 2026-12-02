# encoding: utf-8
# このあと必ず ruby -Eutf-8 _post.rb（メニュー5項目と制作実績）を実行する
R = File.dirname(File.expand_path(__FILE__))
PIN = '<p class="area"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M8 0a6 6 0 0 0-6 6c0 4.5 6 10 6 10s6-5.5 6-10a6 6 0 0 0-6-6zm0 8.5A2.5 2.5 0 1 1 8 3.5a2.5 2.5 0 0 1 0 5z"/></svg>横浜市旭区</p>'
SUB = '<p class="hero__sub">油絵・水彩・パステルから、<span class="nw">粘土・紙・木工まで。</span><br>いろいろな材料で、描いて、<span class="nw">つくれる教室です</span></p>'
CTA = '<a class="btn btn--green hero__cta" href="trial/">体験レッスンを申し込む<svg><use href="#arrow"/></svg></a>'
def frame(cls, list)
  "<div class=\"frame #{cls}\">" + list.each_with_index.map{|(f,alt),i| "<img#{i==0 ? ' class="is-on"' : ''} src=\"assets/img/#{f}.webp\" alt=\"#{i==0 ? alt : ''}\">"}.join + "</div>"
end
SCROLL = '<div class="hero__scroll" aria-hidden="true"><span>SCROLL</span></div>'
ARC = '<svg class="hero__arc" viewBox="0 0 1440 280" preserveAspectRatio="none" aria-hidden="true"><path d="M0 280V160Q560 0 1440 100V280Z"/></svg>'
A = '<section class="hero sc hbg"><img class="hbg__ph" src="assets/img/ph-lesson-wide.webp" alt="教室の机で、子どもたちがトートバッグに絵を描いている様子" width="2000" height="1500" fetchpriority="high">' +
  '<div class="hbg__box"><p class="stamp">初心者<br>歓迎</p><h1 class="hbg__catch"><span class="hbg__lead"><i aria-hidden="true">＼</i>壁画アーティストに習う<i aria-hidden="true">／</i></span><span>絵画・造形教室</span></h1>' + SUB + CTA + '</div>' + ARC + '</section>'
B = '<section class="hero"><div class="hero__copy"><img class="hero__palette" src="assets/img/ic-palette.webp" alt="" width="130" height="90">' +
  '<h1 class="hero__catch"><span>子どもと大人のための</span><span>絵画・造形教室</span></h1>' + SUB.sub('<br class="only-pc">','') + CTA +
  '<div class="hero__ils"><img src="assets/img/ic-brushes.webp" alt="" width="84" height="110"><img src="assets/img/il-clay.webp" alt="" width="180" height="177"></div></div>' +
  '<div class="hero__strip" aria-label="教室の写真"><p class="stamp">初心者<br>歓迎</p>' +
  frame('frame--a',[['ph-lesson','教室の机で、子どもたちがトートバッグに絵を描いている様子'],['works/w45','']]).sub('<img src="assets/img/works/w45.webp"','<img class="only-sp" src="assets/img/works/w45.webp"') +
  frame('frame--b',[['works/w45','犬と猫の壁画'],['works/w64','']]) +
  frame('frame--c',[['ph-fig-0640','絵の具を散らして描いた作品'],['works/w58','']]) + '</div>' + SCROLL + ARC + '</section>'
{'a'=>A,'b'=>B}.each do |d,html|
  f = "#{R}/#{d}/index.html"; s = File.read(f, encoding:'utf-8')
  n = s.sub!(/<section class="hero">.*?<\/section>/m){ html } or raise "hero not found #{d}"
  font = ''
  s.sub!('family=Zen+Maru+Gothic:wght@500;700&display=swap', "family=Zen+Maru+Gothic:wght@500;700#{font}&display=swap") or raise 'font'
  s.sub!(/(<link rel="stylesheet" href="assets\/css\/style.css\?v=\w+">)/){ $1 + '<link rel="stylesheet" href="assets/css/hero.css?v=1">' } or raise 'css'
  File.write(f, s)
end
puts 'ok'
