# encoding: utf-8
# 案1 全ページ：PCはハンバーガーにしまわず、ヘッダーにメニューを並べる（2026-12-21 オーナー指示）
Dir.glob('a/**/index.html').each do |f|
  s=File.read(f,encoding:'UTF-8')
  next if s.include?('class="gnav"')
  nav=s[%r{<nav class="nav" id="nav" hidden><ul>(.*?)</ul>}m,1] or next
  items=nav.scan(%r{<li(?: class="[^"]*")?><a href="([^"]*)">([^<]*)</a></li>}).reject{|h,t| t=='ホーム' || t=='体験レッスン'}
  g='<ul class="gnav">'+items.map{|h,t| %Q{<li><a href="#{h}">#{t}</a></li>}}.join+'</ul>'
  s.sub!('<div class="hd__r">',%Q{<div class="hd__r">#{g}}) or next
  File.write(f,s); puts f
end
