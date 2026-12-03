# encoding: utf-8
# 案1・案2：「料金と時間」の下に「教室の日」カレンダー（2026-12-03 オーナー指示「両方入れてみて」）
# 丸は _hd.js が「毎月 第1〜第3金曜」の決まりで自動でつける。休みの日は _hd.js の OFF に足す
CAL = '<div class="ical" id="calendar"><h3 class="ical__h">教室の日</h3><p class="ical__en">CALENDAR</p>' +
  '<p class="ical__next" hidden>次の教室の日は<b></b></p><div class="ical__months"></div>' +
  '<ul class="ical__leg"><li><i></i>教室の日</li><li>大人　13:30〜15:00</li><li>子ども　16:00〜17:30</li></ul></div>'
%w[a b].each do |d|
  f = "#{__dir__}/#{d}/index.html"; s = File.read(f, encoding: 'UTF-8')
  s.sub!(%r{(<p class="price__note">.*?</p>)}m){ $1 + CAL } or raise "price #{d}"
  File.write(f, s)
end
