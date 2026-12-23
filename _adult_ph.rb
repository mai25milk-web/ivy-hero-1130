# 2026-12-24 オーナー「おとなクラスのここの画像、えんぴつのおしゃれなやつにして」
f='a/adult/index.html'; h=File.read(f,encoding:'utf-8')
h.sub!(%r{<div class="about__ph"><img src="\.\./assets/img/ph-watercolor\.webp" alt="[^"]*" width="900" height="1200"}, '<div class="about__ph"><img src="../assets/img/sw-0858.jpg" alt="大人クラスの作品（えんぴつで描いた、立体に見えるプール）" width="1400" height="1050"') or abort 'adult about'
File.write(f,h)
