# 体験料・見学・返信の目安（2026-12-05 森岡さんの回答）
fs = Dir.glob('{a,b}/**/*.html')
fs.each do |f|
  t = File.read(f, encoding: 'utf-8'); o = t.dup
  t.gsub!('<div><dt>体験レッスン</dt><dd>【要確認：体験料】</dd></div>',
          '<div><dt>体験レッスン</dt><dd>500円（要予約）</dd></div><div><dt>見学</dt><dd>無料（いつでもどうぞ）</dd></div>')
  t.gsub!('体験料：【要確認：体験料】', '体験料：500円（要予約）')
  t.gsub!('<dt>体験料</dt><dd>【要確認：体験料】</dd>', '<dt>体験料</dt><dd>500円（要予約）</dd>')
  t.gsub!('【要確認：返信の方法と目安（メール・電話など）】', '内容を確認しだい、教室からご連絡します。翌日くらいまでにはお返事しています。')
  t.gsub!('【要確認：返信の方法と目安】', '内容を確認しだい、教室からご連絡します。翌日くらいまでにはお返事しています。')
  if t != o then File.write(f, t); puts f end
end
# 申し込み帯に見学も（2026-12-05）
%w[a/index.html b/index.html].each do |f|
  t = File.read(f, encoding: 'utf-8')
  n = t.sub('体験料：500円（要予約）<br>体験は手ぶら', '体験料：500円（要予約）<br>見学：無料（いつでもどうぞ）<br>体験は手ぶら')
  File.write(f, n) if n != t
end
# 見学の言い回し（2026-12-05）
Dir.glob('{a,b}/**/index.html').each do |f|
  t = File.read(f, encoding: 'utf-8')
  n = t.gsub('<dd>いつでもできます（無料）</dd>', '<dd>無料（いつでもどうぞ）</dd>')
  File.write(f, n) if n != t
end
