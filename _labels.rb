# encoding: utf-8
# 申し込みボタンの文言を「気軽さ」寄りに（体験料は未確認なので「無料」とは書かない。手ぶらはサイト本文にある事実）
R = File.dirname(File.expand_path(__FILE__))
Dir.glob("#{R}/{a,b}/**/*.html").each do |f|
  s = File.read(f, encoding: 'utf-8'); o = s.dup
  s.gsub!(/(<a class="hd__cta"[^>]*>).*?(<\/a>)/m){ "#{$1}手ぶらで体験してみる#{$2}" }
  s.gsub!('>体験を申し込む<', '>手ぶらで体験してみる<')
  s.gsub!('>体験レッスンを申し込む<svg', '>手ぶらで体験してみる<svg')
  File.write(f, s) if s != o
end
puts 'labels ok'
