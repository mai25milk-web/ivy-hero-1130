# 日本語の改行を読みやすく：文節の切れ目（ひらがな→漢字・カタカナ、句読点のあと）に <wbr> を入れる。
# CSS側で word-break:keep-all にして、<wbr> と句読点のところでだけ改行させる（2026-12-22 オーナー「うまく改行して読みやすく」）
# 使い方: ruby -Eutf-8 _wbr.rb a mori waku
HIRA = /[ぁ-ゖ]/
HEAD = /[一-龯々〆ヵヶァ-ヺ0-9０-９]/
def wbr_text(t)
  t = t.gsub('<wbr>', '')
  out = +''
  chars = t.chars
  chars.each_with_index do |c, i|
    out << c
    n = chars[i + 1]
    next unless n
    if c =~ HIRA && n =~ HEAD
      # 「お問い合わせ」「ご案内」などの頭の お・ご では切らない
      prev = i > 0 ? chars[i - 1] : ''
      next if (c == 'お' || c == 'ご')
      out << '<wbr>'
    elsif '、。！？'.include?(c) && n !~ /[」）』\s<、。！？]/
      out << '<wbr>'
    end
  end
  out
end
ARGV.each do |dir|
  Dir.glob("#{dir}/**/*.html").each do |f|
    s = File.read(f, encoding: 'utf-8')
    head, body = s.split(/(?=<body)/, 2)
    next unless body
    skip = false
    body = body.split(/(<[^>]*>)/).map do |part|
      if part.start_with?('<')
        skip = true if part =~ /\A<(script|style|svg|title|textarea)\b/i
        skip = false if part =~ /\A<\/(script|style|svg|title|textarea)>/i
        part
      elsif skip || part !~ /[ぁ-ゖ]/
        part
      else
        wbr_text(part)
      end
    end.join
    File.write(f, head + body)
  end
end
