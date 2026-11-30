# encoding: utf-8
# 申し込みボタンの文言を「気軽さ」寄りに（体験料は未確認なので「無料」とは書かない。手ぶらはサイト本文にある事実）
R = File.dirname(File.expand_path(__FILE__))
Dir.glob("#{R}/{a,b}/**/*.html").each do |f|
  s = File.read(f, encoding: 'utf-8'); o = s.dup
  s.gsub!(/(<a class="hd__cta"[^>]*>).*?(<\/a>)/m){ "#{$1}体験申し込みはこちら#{$2}" }
  s.gsub!('>体験を申し込む<', '>体験申し込みはこちら<')
  s.gsub!('>体験レッスンを申し込む<svg', '>体験申し込みはこちら<svg')
  File.write(f, s) if s != o
end
# 前の文言から付け替え
Dir.glob("#{R}/{a,b}/**/*.html").each{|f| t = File.read(f, encoding: 'utf-8'); u = t.gsub('>手ぶらで体験してみる<', '>体験申し込みはこちら<'); File.write(f, u) if u != t }
puts 'labels ok'
