# encoding: utf-8
# _build.rb のあとに実行：メニューを5項目に、講師紹介に制作実績を入れる（何度実行しても同じ結果）
R = File.dirname(File.expand_path(__FILE__))
WORKS = [['w01','海の中を描いた壁画'],['w03','森の中のねこと、きのこの壁画'],['w05','帽子をかぶったふくろうとねこの壁画'],['w13','壁から飛び立つ小鳥のトリックアート'],
  ['w16','ひまわりを持って走る女の子の壁画'],['w22','額縁から飛び出す浮世絵のトリックアート'],['w41','シャッターに描いたサボテンの壁画'],['w47','建物の壁から顔を出すねこの壁画'],
  ['w52','木々を描いた室内の壁画'],['w60','小さな扉から顔を出すねこのトリックアート'],['w65','寄りそうインコと文鳥の絵'],['w67','ドラゴンの絵']]
%w[a b].each do |d|
  Dir.glob("#{R}/#{d}/**/*.html").each do |f|
    s = File.read(f, encoding: 'utf-8')
    next unless s =~ /<nav class="nav" id="nav" hidden>/
    pre = s[/<li><a href="((?:\.\.\/)*)trial\/">/, 1] or raise "prefix #{f}"
    menu = [['kids/','子どもクラス'],['adult/','大人クラス'],['#teacher','講師紹介'],['trial/','体験レッスン'],['#faq','よくある質問']].map{|h,t| "    <li><a href=\"#{pre}#{h}\">#{t}</a></li>"}.join("\n")
    s.sub!(/(<nav class="nav" id="nav" hidden>\s*<ul>).*?(<\/ul>)/m){ "#{$1}\n#{menu}\n  #{$2}" }
    if f.end_with?("#{d}/index.html") && !s.include?('class="tworks"')
      items = WORKS.map{|n,alt| "<li><img src=\"assets/img/works/#{n}.webp\" alt=\"#{alt}\" width=\"720\" height=\"720\" loading=\"lazy\"></li>"}.join
      block = "<div class=\"tworks\"><div class=\"tworks__head\"><h3>制作実績</h3><p class=\"en\">WORKS</p></div><ul class=\"tworks__grid\">#{items}</ul><a class=\"go\" href=\"https://artewald.com/photogallery/\" target=\"_blank\" rel=\"noopener\">ほかの作品を見る<svg><use href=\"#arrow\"/></svg></a></div>"
      s.sub!(/(<div class="teacher__body">\s*<div class="teacher__card">.*?<\/div>\s*<\/div>)/m){ $1 + "\n    " + block } or raise "teacher #{f}"
    end
    File.write(f, s)
  end
end
puts "ok（hd.js の読み込みは各HTMLの </body> 前。作り直したら付け直す）"
