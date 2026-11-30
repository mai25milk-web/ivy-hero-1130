# encoding: utf-8
# 大人ページ：油絵・透明水彩の写真2枚 → 生徒さんの作品6点／TOP：教室の様子（Instagram）を特徴の前へ（何度実行しても同じ）
R = File.dirname(File.expand_path(__FILE__))
SW = [['0619','透明水彩で描いた海と空','透明水彩の海と空'],['0362','絵の具を散らして葉を表した木の絵','絵の具を散らした木'],['0434','マーカーの色をにじませたトートバッグ','マーカーのにじみ'],
      ['1667','色をにじませて描いたトートバッグ','にじみ染めのトートバッグ'],['0221','ぞうと花を描いたトートバッグ','ぞうのトートバッグ'],['0712','紙でつくった家','紙でつくった家']]
%w[a b].each do |d|
  f = "#{R}/#{d}/adult/index.html"; s = File.read(f, encoding: 'utf-8')
  unless s.include?('sw-0619')
    li = SW.map{|id,alt,cap| "      <li><img src=\"../assets/img/sw-#{id}.webp\" alt=\"#{alt}\" width=\"900\" height=\"900\" loading=\"lazy\"><span>#{cap}</span></li>"}.join("\n")
    s.sub!(/<header class="head"><h2>油絵と透明水彩を、<br class="only-sp">基礎から<\/h2><p>OIL &amp; WATERCOLOR<\/p><\/header>\s*<div class="two-ph">.*?<\/div>/m,
      "<header class=\"head\"><h2>生徒さんの作品</h2><p>WORKS</p></header>\n    <p class=\"lead-c\">油絵や透明水彩も、基礎から教えます。</p>\n    <ul class=\"works works--3\">\n#{li}\n    </ul>") or raise "adult #{d}"
    File.write(f, s)
  end
  f = "#{R}/#{d}/index.html"; s = File.read(f, encoding: 'utf-8')
  unless s.index('id="instagram"') < s.index('id="features"')
    insta = s[/  <section class="insta" id="instagram">.*?<\/section>\n/m] or raise "insta #{d}"
    s.sub!(insta, '')
    s.sub!(/(<div class="cream">\s*\n)(\s*<section class="sec" id="features">)/){ $1 + insta + $2 } or raise "features #{d}"
    File.write(f, s)
  end
end
puts 'ok'
# 2つのクラスの写真：子ども＝子どもたちが描いている教室、大人＝透明水彩のパレットとスケッチブック
%w[a b].each do |d|
  f = "#{R}/#{d}/index.html"; s = File.read(f, encoding: 'utf-8')
  s.sub!('<img src="assets/img/ph-bubble.webp" alt="ストローで泡の絵の具を吹いて描いている子どもの手元"', '<img src="assets/img/ph-lesson.webp" alt="教室の机で、子どもたちがトートバッグに絵を描いている様子"')
  s.sub!('<img src="assets/img/ph-scratch.webp" alt="黒く塗ったクレヨンを竹串でけずって描いている手元"', '<img src="assets/img/ph-watercolor.webp" alt="透明水彩のパレットと、色を散らしたスケッチブック"')
  File.write(f, s)
end
puts 'ok2'
# 大人クラスのカード写真＝透明水彩の作品／TOPの「子どもに育てたい力」は外す（子どもクラスのページにある）
%w[a b].each do |d|
  f = "#{R}/#{d}/index.html"; s = File.read(f, encoding: 'utf-8')
  s.sub!('<img src="assets/img/ph-watercolor.webp" alt="透明水彩のパレットと、色を散らしたスケッチブック"', '<img src="assets/img/ph-adult.webp" alt="透明水彩で描いた海と空の作品"')
  s.sub!(/\n  <section class="sec sec--tight" id="grow">.*?<\/section>/m, '')
  File.write(f, s)
end
puts 'ok3'
