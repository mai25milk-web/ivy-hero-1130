# 案1トップ「2つのクラス」のカード写真を両方とも本物の作品に（2026-12-21 オーナー指示）
# 子ども＝くじらの形の上に色を散らした絵（子どもページの作品）、大人＝えんぴつで描いた立体に見えるプール（先方素材 IMG_0858、オーナーOK）
f = 'a/index.html'; h = File.read(f, encoding: 'utf-8')
h.sub!(%r{<div class="pl"><img src="assets/img/ph-top-ai\.webp" alt="[^"]*"}, '<div class="pl"><img src="assets/img/ph-whale.webp" alt="子どもクラスの作品（くじらの形の上に色を散らした絵）"') or abort 'kids card'
h.sub!(%r{<div class="pl"><img src="assets/img/ph-adult\.webp" alt="[^"]*"}, '<div class="pl"><img src="assets/img/sw-0858.jpg" alt="大人クラスの作品（えんぴつで描いた、立体に見えるプール）"') or abort 'adult card'
File.write(f, h); puts 'class works ok'
