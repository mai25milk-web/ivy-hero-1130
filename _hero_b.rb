# encoding: utf-8
# 案2：ヒーローに案1と同じ画材の丸を入れ、説明文の画材名もそろえる（2026-12-03）
f = "#{__dir__}/b/index.html"; s = File.read(f, encoding: 'UTF-8')
M = [['ph-oil.webp','油絵'],['ph-watercolor2.webp','透明水彩'],['mt-crayon.jpg','クレヨン'],['mt-clay.jpg','粘土'],['mt-paper.jpg','紙'],['mt-wood.jpg','木工']]
row = '<ul class="mrow" aria-label="使える材料">' + M.map{|i,n| "<li><img src=\"assets/img/#{i}\" alt=\"\" width=\"72\" height=\"72\"><b>#{n}</b></li>"}.join + '</ul>'
s.sub!('油絵・水彩・パステルから、', '油絵・透明水彩・クレヨンから、') or raise 'sub'
s.sub!(%r{(<p class="hero__sub">.*?</p>)}m){ $1 + row } or raise 'row'
File.write(f, s)
