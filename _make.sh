#!/bin/zsh
# TOP（a/b）を ivy-art-top から作り直す一式
set -e; cd "$(dirname "$0")"
for d in a b; do cp ../ivy-art-top/index.html $d/index.html; done
ruby -Eutf-8 _build.rb; ruby -Eutf-8 _post.rb; ruby -Eutf-8 _post2.rb
ruby -Eutf-8 _labels.rb
V=$(cat _ver 2>/dev/null || echo 1)
for d in a b; do
  perl -pi -e "s#<link rel=\"stylesheet\" href=\"assets/css/hero.css\\?v=1\">#<link rel=\"stylesheet\" href=\"assets/css/palette.css?v=$V\"><link rel=\"stylesheet\" href=\"assets/css/hero.css?v=$V\">#" $d/index.html
  perl -0pi -e "s#</body>#<script src=\"assets/js/hd.js?v=$V\" defer></script>\n</body>#" $d/index.html
  cp _palette.css $d/assets/css/palette.css; cp _hd.js $d/assets/js/hd.js
done
for d in a b; do perl -pi -e "s/main\.js\?v=\d+/main.js?v=$V/" $d/index.html; done
for f in */index.html */*/index.html */*/*/index.html; do perl -pi -e "s/(?<!Noto\+Sans\+JP:wght\@400;500;700&)family=Quicksand:wght\@700&family=Zen\+Maru\+Gothic:wght\@500;700&/family=Noto+Sans+JP:wght\@400;500;700&family=Quicksand:wght\@700&family=Zen+Maru+Gothic:wght\@500;700&/" $f; done
for f in */trial/index.html */adult/index.html */kids/index.html */trial/thanks/index.html; do perl -pi -e "s/palette\.css\?v=\d+/palette.css?v=$V/;s/hd\.js\?v=\d+/hd.js?v=$V/" $f; done
echo "built v$V"
perl -i -pe 's/style\.css\?v=g14"/style.css?v=g14e"/; s/main\.js\?v=([^"]+)"/main.js?v=$1b"/ unless /main\.js\?v=[^"]+b"/' a/index.html a/*/index.html a/*/*/index.html 2>/dev/null || true
perl -i -ne 'print unless /<img class="card__ph" src="assets\/img\/ph-straps\.webp"/' a/index.html
perl -0 -i -pe 's{(<article class="class">\s*<div class="pl">.*?</div>)(.*?)(\s*</article>)}{$1<div class="class__ov">$2</div>$3}gs' a/index.html
# 案1・案2：教室の日カレンダー
# ruby -Eutf-8 _cal.rb  # カレンダーは先方NGで外した（2026-12-03）
# 案2：ヒーローに画材の丸（2026-12-03）
ruby -Eutf-8 _hero_b.rb
# 案1・案2：制作実績から犬と猫の壁画を外す（すぐ上の「講師」カードと同じ写真のため）
perl -i -pe 's{<li><img src="assets/img/works/w45\.webp"[^>]*></li>}{}' a/index.html b/index.html
# 案1・案2：メニューに料金・アクセス、体験レッスンはボタン
ruby -Eutf-8 _nav_a.rb
# 案1・案2：電話の問い合わせを外す（2026-12-03 オーナー指示「一旦なくしていい」）
for d in a b; do
perl -0 -i -pe 's{\s*<div class="contact__dm">\s*<p class="contact__label">お電話でのお問い合わせ</p>.*?</div>\s*</div>}{}s' $d/index.html
perl -0 -i -pe 's{<section class="cta-b cta-b--tel">.*?</section>\s*}{}s; s{時間をおいてもう一度試すか、お電話（090-1705-1198）でご連絡ください。}{時間をおいてもう一度お試しください。}' $d/trial/index.html
done
# 案1・案2：体験レッスンだけ受け付ける
ruby -Eutf-8 _taiken.rb
# 案2：スマホ「2つのクラス」を写真に文字を重ねる形に
perl -0 -i -pe 's{(<article class="class">\s*<div class="pl">.*?</div>)(.*?)(\s*</article>)}{$1<div class="class__ov">$2</div>$3}gs' b/index.html
# 案1・案2：特徴の見出しをトップのキャッチと重ならない言葉に（2026-12-03 A案）
perl -i -pe 's{<h2><span>「描く」も「つくる」も</span><span>思いのままに</span></h2>}{<h2><span>描きたい日も、</span><span>つくりたい日も</span></h2>}' a/index.html b/index.html
# 案1・案2：「ほかの作品を見る」（壁画のサイトへ飛ぶ）を外す。離脱になるため（2026-12-03）
perl -i -pe 's{<a class="go" href="https://artewald\.com/photogallery/"[^>]*>ほかの作品を見る<svg><use href="#arrow"/></svg></a>}{}' a/index.html b/index.html
# 案1・案2：講師の「壁画の仕事を見る」（外部サイト）も外す（2026-12-03）
perl -i -pe 's{<a class="btn btn--green" href="https://artewald\.com/artclass/"[^>]*>講師の壁画の仕事を見る<svg><use href="#arrow"/></svg></a>}{}' a/index.html b/index.html
# 案1・案2：よくある質問を森岡さんの回答に（2026-12-05）
ruby -Eutf-8 _faq.rb
# 案1・案2：大人クラスの時間を14:00〜15:30に（2026-12-05 森岡さん）
perl -i -pe 's/13:30〜15:00/14:00〜15:30/g' a/index.html b/index.html
# 案1・案2：体験料500円・見学無料・返信の目安（2026-12-05）
ruby -Eutf-8 _taiken2.rb
# 案1・案2：駐車場は一時停車のみ・入会特典（2026-12-05）
ruby -Eutf-8 _fix1205.rb
# 案1・案2：コラム（記事3本・仮）とメニュー・フッターのリンク（2026-12-08）
# ruby -Eutf-8 _column.rb  # コラムは一旦外す(1208)
# 案1・案2：子どもクラスのカード写真をトップと同じAI写真に（2026-12-10）
perl -i -pe 's{<div class="pl"><img src="assets/img/ph-lesson\.webp"}{<div class="pl"><img src="assets/img/ph-top-ai.webp"}' a/index.html b/index.html
# 案1・案2：料金の注意書きを、スマホで変なところで切れないように（2026-12-10）
perl -CSD -Mutf8 -i -pe 's{金曜・月3回・各90分（曜日・時間は今後増やす予定です）。入会特典として、スケッチブックとクロッキー帳をお渡しします。特殊な画材を使う場合は、別途材料費をいただくことがあります。}{<span class="nw">金曜・月3回・各90分</span><span class="nw">（曜日・時間は今後増やす予定です）。</span><br>入会特典として、<span class="nw">スケッチブックとクロッキー帳を</span><span class="nw">お渡しします。</span><br>特殊な画材を使う場合は、<span class="nw">別途材料費をいただくことがあります。</span>}' a/index.html b/index.html
# 案1トップだけ：案I（noteの決まりで整えた緑パステル版。2026-12-20 オーナーOK）。下のページと案2には入れない
cp _top_i.css a/assets/css/top-i.css
perl -pi -e "s#(<link rel=\"stylesheet\" href=\"assets/css/hero.css\?v=\d+\">)#\$1<link rel=\"stylesheet\" href=\"assets/css/top-i.css?v=$V\">#" a/index.html
# 案1：「フォローする」のインスタのマークを本物の色（グラデーション）に（2026-12-20）
perl -pi -e 's{(<a class="insta__btn"[^>]*>)<svg><use href="#insta"/></svg>}{$1<svg class="ig-color" viewBox="0 0 24 24" aria-hidden="true"><defs><radialGradient id="igg" cx="6.5" cy="25" r="27" gradientUnits="userSpaceOnUse"><stop offset="0" stop-color="#FFDD55"/><stop offset=".1" stop-color="#FFDD55"/><stop offset=".5" stop-color="#FF543E"/><stop offset="1" stop-color="#C837AB"/></radialGradient></defs><rect x="1.5" y="1.5" width="21" height="21" rx="6" fill="none" stroke="url(#igg)" stroke-width="2.2"/><circle cx="12" cy="12" r="5" fill="none" stroke="url(#igg)" stroke-width="2.2"/><circle cx="18" cy="6" r="1.5" fill="url(#igg)"/></svg>}' a/index.html
# 案1トップ：料金の下の注意書き（金曜・月3回…／入会特典…／特殊な画材…）を削除（2026-12-20 オーナー指示）
perl -0 -i -pe 's{\s*<p class="price__note[^"]*"[^>]*>.*?</p>}{}s' a/index.html
# 案1トップ：ヒーローを「案B＋入口ボタン（白）」に。ロンTの写真・大人カードに作品（2026-12-21）
ruby -Eutf-8 _hero_a.rb
# 案1の子ども・大人ページ：料金をトップと同じ見せ方、作品の説明なし、説明文をスマホだけ短く（2026-12-21）
ruby -Eutf-8 _sub_a.rb
# 案1だけ全ページ：体験ボタンの書体を普通の書体に、子ども・大人の料金欄のCSS
cat _a_add.css >> a/assets/css/palette.css
# 案1 全ページ：PCはヘッダーにメニューを並べる（2026-12-21）
ruby -Eutf-8 _gnav_a.rb
# 案1トップ：ヒーローの「横浜市旭区｜金曜・月3回｜体験500円」を外す（PC・スマホとも 2026-12-21 オーナー指示）
perl -0 -i -pe 's{<ul class="he__facts">.*?</ul>}{}s' a/index.html
# 案1トップ：2つのクラスのカードを両方作品に（2026-12-21）
ruby -Eutf-8 _class_works.rb
# 案1：よくある質問の整理（トップは全体4問、クラスのページはそのクラスの質問）2026-12-21
ruby -Eutf-8 _faq_a.rb
# 案1・案2：「みんなで描くの、楽しい！」の本物の子どもの写真（IMG_0231）は使わない → トップと同じAI写真に（2026-12-21 オーナー「この写真使っちゃダメ」）
perl -i -pe 's{assets/img/ph-fig-0231\.webp}{assets/img/ph-top-ai.webp}' a/index.html b/index.html
# 案1・案2 子どもページ：上の大きい写真（本物の子どもの写真 ph-lesson）を外し、トップと同じAI写真に（2026-12-21 オーナー「1は消して」）
perl -i -pe 's{\.\./assets/img/ph-lesson\.webp}{../assets/img/ph-top-ai.webp}' a/kids/index.html b/kids/index.html
# 案1の流れ確認用ページ（flow1/2）にも残っていた本物の子どもの写真をAI写真に（2026-12-21）
perl -i -pe 's{assets/img/(ph-lesson-dslr|ph-lesson|ph-fig-0231)\.webp}{assets/img/ph-top-ai.webp}g' a/flow1.html a/flow2.html
# 案1 体験申し込み：フォーム下の「【要確認：送信先…】…届きません。」を全文外す（2026-12-21 オーナー指示）
perl -i -ne 'print unless /<p class="fm__note">【要確認：送信先/' a/trial/index.html
# 森型（mori/）と白で囲う型（waku/）：a/ のコピーにPCだけの変更（2026-12-21）
# トップの写真を新しい写真に（2026-12-21 オーナー「トップの写真これにいれかえて」）。ヒーローだけ
perl -i -pe 's{class="he__ph" src="assets/img/ph-top-ai\.webp"([^>]*)width="1536" height="1024"}{class="he__ph" src="assets/img/ph-top-new.webp"$1width="1448" height="1086"}' a/index.html
# 「みんなで描くの、楽しい！」→「友だちと一緒に！」、写真をトップと同じ子の写真に（2026-12-22 オーナー）
perl -i -pe 's{<span class="bubble">みんなで描くの、楽しい！</span><img src="assets/img/ph-top-ai\.webp"}{<span class="bubble">友だちと一緒に！</span><img src="assets/img/ph-top-new.webp"}' a/index.html
# 子どもページの作品「花火」「絵の具を散らした木」が横倒し→左に90度回した写真に（2026-12-22 オーナー）
perl -i -pe 's{ph-fireworks\.webp"([^>]*)width="800" height="1067"}{ph-fireworks-r.jpg"$1width="900" height="675"}; s{ph-tree\.webp"([^>]*)width="800" height="1067"}{ph-tree-r.jpg"$1width="900" height="675"}' a/kids/index.html
# 案1（森型・白で囲う型にも）：ボタンにかざしたときの動き・スクロールでふわっと出す（2026-12-22）
cat _motion.css >> a/assets/css/palette.css; cat _motion.js >> a/assets/js/hd.js
# 案1（森型・白で囲う型にも）：アクセス欄の電話番号を消す（2026-12-22 オーナー「消していい」）
perl -i -pe 's{<div><dt>電話</dt><dd>090-1705-1198</dd></div>}{}' a/index.html
ruby -Eutf-8 _adult_ph.rb
ruby -Eutf-8 _mori_waku.rb
# 案1だけのCSS（森型・白で囲う型には入れない）
cat _a_only.css >> a/assets/css/top-i.css
# 日本語の改行を文節で（<wbr>）。森型・白で囲う型ができたあとに3つともかける（2026-12-22）
ruby -Eutf-8 _wbr.rb a mori waku
