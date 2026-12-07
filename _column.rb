# コラム（記事）ページを作る（2026-12-08 仮）。原稿は HP/記事_仮/*.md
SRC = File.expand_path('../../記事_仮', __dir__)
ARTS = [['access','01_行き方_1207.md'],['mural','02_壁画ができるまで_1207.md'],['trial-guide','03_初めての体験レッスン_1207.md']]
MAP = File.read('a/index.html', encoding:'utf-8')[/<iframe title="教室の地図".*?<\/iframe>/m]
def esc(s) s.gsub('&','&amp;').gsub('<','&lt;').gsub('>','&gt;') end
def inl(s, pre)
  s = esc(s).gsub(/\*\*(.+?)\*\*/,'<b>\1</b>')
  s.gsub(/【(要確認|要実測)([^】]*)】/){ %(<mark class="tbd">【#{$1}#{$2}】</mark>) }
   .gsub(/【(?!写真|地図|ボタン)([^】]*)】/){ %(<mark class="tbd">【#{$1}】</mark>) }
end
def md2html(lines, pre)
  out = []; i = 0
  while i < lines.size
    l = lines[i]
    if l.strip.empty? then i += 1; next end
    if l =~ /^【ボタン/ then out << %(<p class="col-cta"><a class="btn btn--green" href="#{pre}trial/">体験申し込みはこちら<svg><use href="#arrow"/></svg></a></p>); i += 1; next end
    if l =~ /^【地図/ then out << %(<div class="col-map">#{MAP}</div>); i += 1; next end
    if l =~ /^## (.*)/ then out << "<h2>#{inl($1,pre)}</h2>"; i += 1; next end
    if l =~ /^### (.*)/ then out << "<h3>#{inl($1,pre)}</h3>"; i += 1; next end
    if l =~ /^\|/
      rows = []; while i < lines.size && lines[i] =~ /^\|/ do rows << lines[i]; i += 1 end
      rows.reject!{|r| r =~ /^\|[\s|]*-[-\s|]*\|$/ }
      cells = rows.map{|r| r.strip.sub(/^\|/,'').sub(/\|$/,'').split('|').map(&:strip) }
      head = cells.first.all?(&:empty?) ? nil : cells.shift
      cells.shift if head.nil?
      h = '<div class="col-tbl"><table>'
      h << '<thead><tr>' + head.map{|c| "<th>#{inl(c,pre)}</th>"}.join + '</tr></thead>' if head
      h << '<tbody>' + cells.map{|r| '<tr>' + r.each_with_index.map{|c,j| j==0 && !head ? "<th>#{inl(c,pre)}</th>" : "<td>#{inl(c,pre)}</td>"}.join + '</tr>'}.join + '</tbody></table></div>'
      out << h; next
    end
    if l =~ /^(-|\d+\.) /
      ol = l =~ /^\d/; items = []
      while i < lines.size && (lines[i] =~ /^(-|\d+\.) / || lines[i] =~ /^   \S/)
        if lines[i] =~ /^(?:-|\d+\.) (.*)/ then items << [$1] else items.last << lines[i].strip end
        i += 1
      end
      tag = ol ? 'ol' : 'ul'
      out << "<#{tag}>" + items.map{|it| '<li>' + it.map{|x| fig(x, pre)}.join('<br>') + '</li>'}.join + "</#{tag}>"; next
    end
    buf = []; while i < lines.size && !lines[i].strip.empty? && lines[i] !~ /^(#|\||-|\d+\.|【ボタン|【地図)/ do buf << lines[i].strip; i += 1 end
    out << '<p>' + buf.map{|x| fig(x,pre)}.join('<br>') + '</p>'
  end
  out.join("\n")
end
def fig(x, pre)
  x = inl(x, pre)
  x.gsub(/【写真([^】]*)】/){ %(<span class="ph">写真#{$1}</span>) }
end
def parse(file)
  t = File.read(File.join(SRC,file), encoding:'utf-8').lines.map(&:chomp)
  h1 = t[0].sub(/^# /,'')
  title = t.find{|l| l.start_with?('- title案：')}.sub('- title案：','')
  desc = t.find{|l| l.start_with?('- description案：')}.sub('- description案：','')
  seps = t.each_index.select{|k| t[k] == '---'}
  [h1, title, desc, t[(seps.first+1)...seps.last]]
end
%w[a b].each do |d|
  tpl = File.read("#{d}/trial/index.html", encoding:'utf-8')
  top = tpl[/\A.*?(?=<main)/m]; bot = tpl[/<\/main>.*\z/m].sub('</main>','')
  page = lambda do |depth, title, desc, crumbs, body|
    up = '../' * depth
    hd = top.gsub('href="../','href="' + up).gsub('src="../','src="' + up)
    hd = hd.sub(/<title>.*?<\/title>/, "<title>#{esc(title)}</title>")
    hd = hd.gsub(/(<meta (?:name="description"|property="og:description") content=")[^"]*/){ $1 + esc(desc) }
    hd = hd.sub(/(<meta property="og:title" content=")[^"]*/){ $1 + esc(title) }
    hd = hd.sub(/<meta property="og:type" content="website">/, depth > 1 ? '<meta property="og:type" content="article">' : '\0')
    ft = bot.gsub('href="../','href="' + up).gsub('src="../','src="' + up)
    hd + %(<main class="pg-col">\n<section class="pghead"><div class="pghead__in"><ol class="crumbs" aria-label="現在の位置">#{crumbs}</ol><p class="en">COLUMN</p>) + body + "\n</main>" + ft
  end
  cards = []
  ARTS.each do |slug, f|
    h1, title, desc, body = parse(f)
    cr = %(<li><a href="../../">TOP</a></li><li><a href="../">コラム</a></li><li aria-current="page">#{esc(h1)}</li>)
    html = page.(2, title, desc, cr, %(<h1>#{esc(h1)}</h1></div></section>\n<div class="cream"><article class="sec col-body">\n#{md2html(body,'../../')}\n<p class="col-back"><a href="../">コラム一覧へ</a></p></article></div>))
    Dir.mkdir("#{d}/column") unless Dir.exist?("#{d}/column"); Dir.mkdir("#{d}/column/#{slug}") unless Dir.exist?("#{d}/column/#{slug}")
    File.write("#{d}/column/#{slug}/index.html", html)
    cards << %(<li><a href="#{slug}/"><h2>#{esc(h1)}</h2><p>#{esc(desc)}</p><span class="go">読む<svg><use href="#arrow"/></svg></span></a></li>)
  end
  lst = page.(1, 'コラム｜横浜市旭区の絵画・造形教室アイビー', '絵画・造形教室アイビーのコラム。教室への行き方、講師の壁画の仕事、体験レッスンの流れなどを紹介します。',
    %(<li><a href="../">TOP</a></li><li aria-current="page">コラム</li>),
    %(<h1>コラム</h1><p class="pghead__lead">教室への行き方や、講師の仕事、体験レッスンのことなどを書いています。</p></div></section>\n<div class="cream"><section class="sec"><ul class="col-list">#{cards.join}</ul></section></div>))
  File.write("#{d}/column/index.html", lst)
end
# メニューとフッターに「コラム」
Dir.glob('{a,b}/**/index.html').each do |f|
  t = File.read(f, encoding:'utf-8'); next if t.include?('column/">コラム')
  n = t.gsub(%r{<li><a href="((?:\.\./)*)#access">アクセス</a></li>}){ %(<li><a href="#{$1}column/">コラム</a></li>) + $& }
  File.write(f, n) if n != t
end
puts 'column ok'
