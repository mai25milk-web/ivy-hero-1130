# encoding: utf-8
# 案1 子ども・大人ページ（2026-12-21 オーナー指示）
# 料金欄をトップと同じ見せ方に／子どもの作品の一言説明を外す／「このクラスについて」をスマホだけ短く
place='<p class="sp-price__place"><b>場所</b>古道カフェ ヱンルゥト 内（横浜市旭区中白根2-13-32 金子ハイツC-101）<br>駐車は送迎のときの一時停車のみ</p>'
info='<dl class="sp-price__info"><div><dt>入会金</dt><dd>5,000円</dd></div><div><dt>年会費</dt><dd>なし</dd></div><div><dt>体験レッスン</dt><dd>500円（要予約）</dd></div><div><dt>見学</dt><dd>無料（随時受付中）</dd></div></dl>'
row=->(tag,h,t,y){%Q{<article><p class="sp-price__tag">#{tag}</p><h3>#{h}</h3><p class="sp-price__time">#{t}</p><p class="sp-price__yen"><small>月謝</small><b>#{y}</b><small>円</small></p></article>}}
pages={
 'kids'=>{list: row.('子どもクラス','小学生','金曜・月3回　16:00〜17:30（各90分）','6,000')+row.('子どもクラス','中学生・高校生','金曜・月3回　16:00〜17:30（各90分）','7,500'),
          short:'<p class="sp-only">家ではできない大きな絵や、木・ボード・粘土の立体にも挑戦できます。少人数制で、一人ひとりの興味に合わせて進めます。講師は現役の壁画アーティストです。</p>'},
 'adult'=>{list: row.('大人クラス','大人','金曜・月3回　14:00〜15:30（各90分）','9,000'),
          short:'<p class="sp-only">昔好きだった絵を、もう一度。油絵や透明水彩を基礎から学べます。少人数制で、一人ひとりに合わせて進めます。講師は現役の壁画アーティストです。</p>'}}
pages.each do |pg,v|
  f="a/#{pg}/index.html"; s=File.read(f,encoding:'UTF-8')
  if s.include?('<div class="price__box">')
    s.sub!(%r{<section class="sec">\s*<div class="price__box">.*?(<p class="price__note">.*?</p>)\s*</div>\s*</section>}m){
      note=$1
      %Q{<section class="sec sp-price"><header class="sp-price__head"><h2>日時と料金</h2></header><div class="sp-price__list">#{v[:list]}</div>#{info}#{place}#{note}</section>}
    } or abort "price nf #{pg}"
  end
  unless s.include?('class="sp-only"')
    s.sub!(%r{(<header class="head head--left"><h2>このクラスについて</h2><p>ABOUT</p></header>)((?:\s*<p>.*?</p>)+)}m){
      h=$1; ps=$2.gsub('<p>','<p class="pc-only">'); "#{h}#{ps}\n      #{v[:short]}"
    } or abort "about nf #{pg}"
  end
  s.gsub!(%r{(<ul class="works">.*?</ul>)}m){ $1.gsub(%r{<span>[^<]*</span>},'') } if pg=='kids'
  File.write(f,s); puts "#{pg} ok"
end
