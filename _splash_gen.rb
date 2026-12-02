# 筆を振ったときの絵の具の飛沫SVGを作る
srand(ARGV[1].to_i)
W,H=1200,533
def blob(cx,cy,r,col,k=0.28,n=22)
  pts=(0...n).map{|i| a=2*Math::PI*i/n; rr=r*(1+k*(rand-0.5)); [cx+rr*Math.cos(a), cy+rr*Math.sin(a)]}
  d="M#{pts[0].map{|v|v.round(1)}.join(' ')} "
  pts.each_with_index{|p,i| q=pts[(i+1)%n]; m=[(p[0]+q[0])/2,(p[1]+q[1])/2]; d+="Q#{p.map{|v|v.round(1)}.join(' ')} #{m.map{|v|v.round(1)}.join(' ')} "}
  "<path d=\"#{d}Z\" fill=\"#{col}\"/>"
end
def drop(x,y,ang,len,w,col) # しずく（尾が中心を向く）
  ux,uy=Math.cos(ang),Math.sin(ang); px,py=-uy,ux
  tx,ty=x-ux*len,y-uy*len
  "<path d=\"M#{(tx).round(1)} #{(ty).round(1)} Q#{(x+px*w).round(1)} #{(y+py*w-uy*0).round(1)} #{(x+ux*w).round(1)} #{(y+uy*w).round(1)} Q#{(x-px*w).round(1)} #{(y-py*w).round(1)} #{tx.round(1)} #{ty.round(1)}Z\" fill=\"#{col}\"/><circle cx=\"#{x.round(1)}\" cy=\"#{y.round(1)}\" r=\"#{w.round(1)}\" fill=\"#{col}\"/>"
end
def splat(cx,cy,r,col,dir,spread)
  s=blob(cx,cy,r,col)
  # 大きめのはね
  (5+rand(4)).times{ a=dir+(rand-0.5)*spread; d=r*(1.1+rand*1.6); s+=drop(cx+d*Math.cos(a),cy+d*Math.sin(a),a,r*(0.5+rand*0.9),r*(0.12+rand*0.14),col)}
  # 筆を振った方向に点々
  (10+rand(8)).times{|i| a=dir+(rand-0.5)*spread*0.6; d=r*(2+rand*4.5); rr=r*(0.04+rand*0.13)*(1.4-d/(r*7)); s+="<circle cx=\"#{(cx+d*Math.cos(a)).round(1)}\" cy=\"#{(cy+d*Math.sin(a)).round(1)}\" r=\"#{[rr,1.5].max.round(1)}\" fill=\"#{col}\"/>"}
  s
end
Y='#F7C933';P='#F0749B';B='#4FA6E6';G='#55C08C';O='#F59A3B';V='#A486E0'
g=''
g+=splat(185,135,34,Y,Math::PI*1.2,1.4)
g+=splat(300,62,17,P,Math::PI*1.45,1.2)
g+=splat(995,100,30,B,-0.35,1.4)
g+=splat(1080,200,15,G,0.1,1.1)
g+=splat(1050,405,26,O,0.35,1.3)
g+=splat(160,415,16,V,Math::PI*0.85,1.1)
File.write(ARGV[0],"<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 #{W} #{H}\"><g opacity=\".92\">#{g}</g></svg>")
