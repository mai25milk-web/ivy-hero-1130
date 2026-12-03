# encoding: utf-8
# 案1・案2：受け付けは体験レッスンだけ。見学と、フォーム以外の問い合わせ先を外す。電話番号はアクセスに書いておく（2026-12-03 オーナー指示）
%w[a b].each do |d|
  Dir.glob("#{__dir__}/#{d}/**/index.html").each do |f|
    s = File.read(f, encoding: 'UTF-8')
    s.gsub!(%r{\s*<div><dt>見学</dt><dd>できます</dd></div>}, '')
    s.gsub!(%r{\s*<details><summary><i>Q</i>見学だけでもできますか？</summary>.*?</details>}m, '')
    s.gsub!('<br>見学：できます（体験フォームからご連絡ください）<br>申込方法：【要確認：申込方法】', '')
    s.sub!(%r{(<dt>住所</dt>\s*<dd>[^<]*</dd>\s*</div>)}){ $1 + '<div><dt>電話</dt><dd>090-1705-1198</dd></div>' } unless s.include?('<dt>電話</dt>')
    File.write(f, s)
  end
end
