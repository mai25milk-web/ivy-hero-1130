# 案1：よくある質問を整理（2026-12-21 オーナー指示「整理してなおして」）
# トップ＝教室全体の質問4問＋クラスのページへの案内。子ども・大人のページ＝そのクラスに関係する質問だけ
def drop(f, qs)
  h = File.read(f, encoding: 'utf-8')
  qs.each { |q| h.sub!(/^\s*<details[^>]*><summary><i>Q<\/i>#{Regexp.escape(q)}<\/summary>.*?<\/details>\n/, '') or abort "#{f}: #{q} なし" }
  h
end
top = drop('a/index.html', ['汚れてもいい服で行ったほうがいいですか？', 'お休みした回の振替はできますか？', '子どもの教室に、保護者の付き添いは必要ですか？', '何を描きたいか決まっていなくても入れますか？（大人の方）', '中学生・高校生も通えますか？'])
top.sub!(%r{(<section class="sec" id="faq">.*?<div class="faq">.*?)(\n\s*</div>\n\s*</section>)}m) { "#{$1}\n    </div>\n    <p class=\"faq__more\">クラスごとの質問は、<a href=\"kids/#faq\">子どもクラス</a>・<a href=\"adult/#faq\">大人クラス</a>のページにあります。</p>\n  </section>" } or abort 'top faq'
File.write('a/index.html', top)
File.write('a/kids/index.html', drop('a/kids/index.html', ['何を描きたいか決まっていなくても入れますか？（大人の方）']))
ad = drop('a/adult/index.html', ['子どもの教室に、保護者の付き添いは必要ですか？', '中学生・高校生も通えますか？'])
ad.sub!('何を描きたいか決まっていなくても入れますか？（大人の方）', '何を描きたいか決まっていなくても入れますか？') or abort 'adult q'
File.write('a/adult/index.html', ad)
puts 'faq ok'
