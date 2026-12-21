# 案1トップ「2つのクラス」のカード写真を両方とも本物の作品に（2026-12-21 オーナー指示）
# 子ども＝くじらの形の上に色を散らした絵（子どもページの作品）、大人＝透明水彩の海と空（大人ページの作品、正しい向き）
f = 'a/index.html'; h = File.read(f, encoding: 'utf-8')
h.sub!(%r{<div class="pl"><img src="assets/img/ph-top-ai\.webp" alt="[^"]*"}, '<div class="pl"><img src="assets/img/ph-whale.webp" alt="子どもクラスの作品（くじらの形の上に色を散らした絵）"') or abort 'kids card'
h.sub!(%r{<div class="pl"><img src="assets/img/ph-adult\.webp" alt="[^"]*"}, '<div class="pl"><img src="assets/img/sw-0619.webp?r=2" alt="大人クラスの作品（透明水彩で描いた海と空）"') or abort 'adult card'
File.write(f, h); puts 'class works ok'
