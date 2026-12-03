# encoding: utf-8
# 案1・案2：メニューに「料金」「アクセス」を足し、体験レッスンをいちばん下のボタンにする（2026-12-03）
R = __dir__
%w[a b].each do |d|
Dir.glob("#{R}/#{d}/**/index.html").each do |f|
  s = File.read(f, encoding: 'UTF-8')
  depth = f.sub("#{R}/#{d}/", '').count('/')
  p = depth.zero? ? '' : '../' * depth
  top = depth.zero? ? '#top' : p
  items = [[top,'ホーム'],["#{p}kids/",'子どもクラス'],["#{p}adult/",'大人クラス'],["#{p}#price",'料金'],
           ["#{p}#teacher",'講師紹介'],["#{p}#faq",'よくある質問'],["#{p}#access",'アクセス']]
  ul = '<ul>' + items.map{|h,t| "<li><a href=\"#{h}\">#{t}</a></li>"}.join +
       "<li class=\"nav__cta\"><a href=\"#{p}trial/\">体験レッスン</a></li></ul>"
  n = s.sub!(%r{(<nav class="nav" id="nav" hidden>)\s*<ul>.*?</ul>}m) { $1 + ul }
  warn "nav not found: #{f}" unless n
  File.write(f, s)
end
end
