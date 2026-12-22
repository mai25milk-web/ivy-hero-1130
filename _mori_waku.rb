# 森型（mori/）と白で囲う型（waku/）を a/ から作る。PCだけ変える（2026-12-21）
require 'fileutils'
V = File.read('_ver').strip
%w[mori waku].each do |d|
  FileUtils.rm_rf(d); FileUtils.cp_r('a', d)
  f = "#{d}/index.html"; h = File.read(f, encoding: 'utf-8')
  if d == 'mori'
    h.sub!('fetchpriority="high"><div class="he__on">', 'fetchpriority="high"><div class="sp-tate" aria-hidden="true"><span>子どもも、</span><span>大人も、</span><span>思いのままに。</span></div><div class="k8-tate" aria-hidden="true"><span>子どもも、</span><span>大人も、</span><span>思いのままに。</span></div><div class="k8-cards"><figure><img src="assets/img/ph-adult.webp" alt="大人クラスの作品"></figure><figure><img src="assets/img/ph-watercolor.webp" alt="画材"></figure><figure><img src="assets/img/sw-0858.jpg" alt="大人クラスの作品（えんぴつで描いた、立体に見えるプール）"></figure></div><div class="he__on">') or abort 'mori: hero not found'
    h.sub!('<small>壁画アーティストに習う</small>絵画・造形教室アイビー</p>', '<small>壁画アーティストに習う</small>絵画・造形教室<br class="pc-br">アイビー</p>') or abort 'mori: sub not found'
    h.sub!('</body>', %Q{<script>(function(){var h=document.querySelector('.hd');if(!h)return;function u(){h.classList.toggle('is-sc',scrollY>80)}addEventListener('scroll',u,{passive:true});u()})()</script>\n</body>})
  end
  File.write(f, h)
  File.open("#{d}/assets/css/top-i.css", 'a') { |o| o.write("\n" + File.read("_#{d}.css", encoding: 'utf-8')) }
end
puts 'mori/waku ok'
