# encoding: utf-8
# 案1トップ：ヒーローを「案B＋入口ボタン（白）」に（2026-12-21 オーナーOK）
f='a/index.html'; s=File.read(f,encoding:'UTF-8')
i=s.index('<div class="he__on">') or abort 'he__on nf'; j=s.index('<div class="dk-panel">') or abort 'dk nf'
s[i...j]='<div class="he__on"><h1 class="he__catch he__catch--img"><img src="assets/img/catch-hand2.webp" alt="子どもも大人も思いのままに！" width="2000" height="667"></h1><p class="he__sub">壁画アーティストに習う、横浜市旭区の絵画・造形教室</p><ul class="he__facts"><li>横浜市旭区</li><li>金曜・月3回</li><li>体験500円</li></ul><div class="he__go"><a href="kids/"><small>小学生〜高校生</small>子どもクラス<svg><use href="#arrow"/></svg></a><a href="adult/"><small>大人の方</small>大人クラス<svg><use href="#arrow"/></svg></a></div><a class="btn btn--green hero__cta he__cta2" href="trial/">体験申し込みはこちら</a></div>'
# 写真：男の子の服を白×黒ロンTにした版（子どもクラスのカードもトップと同じ写真にそろえる）
n=s.gsub!('assets/img/ph-top-ai.webp','assets/img/ph-top-ai2.webp'); abort 'ph nf' unless n
# 大人クラスのカード：大人クラスの作品（透明水彩）
s.sub!(%r{<div class="pl"><img src="assets/img/ph-oil\.webp" alt="[^"]*"},'<div class="pl"><img src="assets/img/ph-adult.webp" alt="大人クラスの作品（透明水彩）"') or abort 'adult nf'
File.write(f,s); puts 'hero_a ok'
