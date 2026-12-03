# encoding: utf-8
# 案2：ヒーローに案1と同じ画材の丸を入れ、説明文の画材名もそろえる（2026-12-03）
# v85：案1のPCと同じく、丸がゆっくり横に流れる（2周ぶん並べて -50% まで送る）
f = "#{__dir__}/b/index.html"; s = File.read(f, encoding: 'UTF-8')
M = [['ph-oil.webp','油絵'],['ph-watercolor2.webp','透明水彩'],['mt-crayon.jpg','クレヨン'],['mt-clay.jpg','粘土'],['mt-paper.jpg','紙'],['mt-wood.jpg','木工']]
li = ->(h){ M.map{|i,n| "<li#{h}><img src=\"assets/img/#{i}\" alt=\"\" width=\"72\" height=\"72\"><b>#{n}</b></li>"}.join }
row = '<div class="mrow" aria-label="使える材料"><ul class="mrow__track">' + li.('') + li.(' aria-hidden="true"') + '</ul></div>'
s.sub!('油絵・水彩・パステルから、', '油絵・透明水彩・クレヨンから、') or raise 'sub'
s.sub!(%r{(<p class="hero__sub">.*?</p>)}m){ $1 + row } or raise 'row'
File.write(f, s)
