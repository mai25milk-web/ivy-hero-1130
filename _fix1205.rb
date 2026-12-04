# 駐車場・入会特典（2026-12-05 オーナー指示）
Dir.glob('{a,b}/**/*.html').each do |f|
  t = File.read(f, encoding: 'utf-8'); o = t.dup
  t.gsub!('<div><dt>駐車場</dt><dd>あり</dd></div>', '<div><dt>駐車場</dt><dd>送迎のときの一時停車のみ</dd></div>')
  t.gsub!('<br>駐車場あり</small>', '<br>駐車は送迎のときの一時停車のみ</small>')
  t.gsub!('画材はスターターセットの販売があります。', '入会特典として、スケッチブックとクロッキー帳をお渡しします。')
  if t != o then File.write(f, t); puts f end
end
