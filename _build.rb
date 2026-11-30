# encoding: utf-8
# このあと必ず ruby -Eutf-8 _post.rb（メニュー5項目と制作実績）を実行する
R = File.dirname(File.expand_path(__FILE__))
PIN = '<p class="area"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M8 0a6 6 0 0 0-6 6c0 4.5 6 10 6 10s6-5.5 6-10a6 6 0 0 0-6-6zm0 8.5A2.5 2.5 0 1 1 8 3.5a2.5 2.5 0 0 1 0 5z"/></svg>横浜市旭区</p>'
SUB = '<p class="hero__sub">油絵・水彩・パステルから、粘土・紙・木工まで。<br class="only-pc">いろいろな材料で、描いて、<span class="nw">つくれる教室です</span></p>'
CTA = '<a class="btn btn--green hero__cta" href="trial/">体験レッスンを申し込む<svg><use href="#arrow"/></svg></a>'
def frame(cls, list)
  "<div class=\"frame #{cls}\">" + list.each_with_index.map{|(f,alt),i| "<img#{i==0 ? ' class="is-on"' : ''} src=\"assets/img/#{f}.webp\" alt=\"#{i==0 ? alt : ''}\">"}.join + "</div>"
end
SCROLL = '<div class="hero__scroll" aria-hidden="true"><span>SCROLL</span></div>'
ARC = '<svg class="hero__arc" viewBox="0 0 1440 280" preserveAspectRatio="none" aria-hidden="true"><path d="M0 280V160Q560 0 1440 100V280Z"/></svg>'
A = '<section class="hero sc">' +
  frame('f1',[['ph-lesson','教室の机で、子どもたちがトートバッグに絵を描いている様子'],['ph-room','']]) +
  frame('f2',[['ph-kids-scratch','スクラッチ画を描いている手元'],['ph-scratch','']]) +
  frame('f3 wv',[['ph-oil','教室に並んだ油絵の作品'],['ph-paintings','']]) +
  frame('f4',[['ph-tote','色をにじませて描いたトートバッグ'],['ph-whale','']]) +
  frame('f5 wv',[['ph-clay','粘土でつくった作品']]) + frame('f6',[['ph-watercolor','水彩の絵の具とスケッチブック']]) +
  '<i class="dot d1"></i><i class="dot d2"></i><i class="dot d3"></i><i class="dot d4"></i><i class="dot d5"></i>' +
  '<div class="hero__copy"><h1 class="hero__catch"><span><i class="sl" aria-hidden="true">＼</i><b>子ども</b>も<b>大人</b>も手ぶらでOK！<i class="sl" aria-hidden="true">／</i></span><span>絵画・造形教室</span></h1>' + SUB + CTA + '</div>' + SCROLL + ARC + '</section>'
B = '<section class="hero"><div class="hero__copy"><img class="hero__palette" src="assets/img/ic-palette.webp" alt="" width="130" height="90">' +
  '<h1 class="hero__catch"><span>子どもと大人のための</span><span>絵画・造形教室</span></h1>' + SUB.sub('<br class="only-pc">','') + CTA +
  '<div class="hero__ils"><img src="assets/img/ic-brushes.webp" alt="" width="84" height="110"><img src="assets/img/il-clay.webp" alt="" width="180" height="177"></div></div>' +
  '<div class="hero__strip" aria-label="教室の写真">' +
  frame('frame--a',[['ph-lesson','教室の机で、子どもたちがトートバッグに絵を描いている様子'],['ph-room',''],['ph-kids-scratch','']]) +
  frame('frame--b',[['ph-oil','教室に並んだ油絵の作品'],['ph-clay',''],['ph-watercolor','']]) +
  frame('frame--c',[['ph-tote','色をにじませて描いたトートバッグ'],['ph-whale','']]) + '</div>' + SCROLL + ARC + '</section>'
{'a'=>A,'b'=>B}.each do |d,html|
  f = "#{R}/#{d}/index.html"; s = File.read(f, encoding:'utf-8')
  n = s.sub!(/<section class="hero">.*?<\/section>/m){ html } or raise "hero not found #{d}"
  font = ''
  s.sub!('family=Zen+Maru+Gothic:wght@500;700&display=swap', "family=Zen+Maru+Gothic:wght@500;700#{font}&display=swap") or raise 'font'
  s.sub!(/(<link rel="stylesheet" href="assets\/css\/style.css\?v=\w+">)/){ $1 + '<link rel="stylesheet" href="assets/css/hero.css?v=1">' } or raise 'css'
  File.write(f, s)
end
puts 'ok'
