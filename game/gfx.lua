-- 도트 인물 마감, 빛 번짐, 바닥 반사, 색 다듬기
local C, lg = require('canvas'), love.graphics local L = ROOT.GK local floor, ceil, max, min = math.floor, math.ceil, math.max, math.min
local SH = lg.newShader([[
uniform vec2 px; uniform vec4 ink, ink2, rim, sh, fc; uniform float r, r2, fl, rx, ry, top, sil; uniform vec4 gc; uniform float gr;
float al(Image t, vec2 u){ if(u.x<0.||u.y<0.||u.x>1.||u.y>1.) return 0.; return Texel(t,u).a; }
vec4 effect(vec4 c, Image t, vec2 u, vec2 s){
  vec4 k=Texel(t,u); float a=k.a;
  if(sil>.5) return a>.35? vec4(gc.rgb,1.)*c.a : vec4(0.);
  if(a>.35){ vec3 q=k.rgb/a; vec2 p=u/px; float bay=mod(floor(p.x)+floor(p.y),2.)*.5; float g=clamp((u.y-top)*1.25+(.5-u.x)*.35,0.,1.); g=floor(g*4.+bay)/4.; { float gl=dot(q,vec3(.3,.59,.11)); q=mix(q,vec3(gl)*vec3(1.02,.98,.92),gr)*(1.-gr*.22); } q=mix(q,sh.rgb*.6+q*.12,sh.a*g*.85);
    float l=dot(q,vec3(.3,.59,.11)); if(al(t,u+vec2(rx,-ry)*px)<.35 && rim.a>0.) q=mix(q,rim.rgb,.82); else if(al(t,u+vec2(0.,1.2)*px)<.35) q*=.72;
    q=mix(q,fc.rgb,fl); return vec4(q,1.)*c.a; }
  for(int i=1;i<=4;i++){ if(float(i)>r) break; float d=float(i); bool h=al(t,u+vec2(d,0.)*px)>.35||al(t,u-vec2(d,0.)*px)>.35||al(t,u+vec2(0.,d)*px)>.35||al(t,u-vec2(0.,d)*px)>.35; if(!h&&d>1.){ float e=d*.7; h=al(t,u+vec2(e,e)*px)>.35||al(t,u+vec2(-e,e)*px)>.35||al(t,u+vec2(e,-e)*px)>.35||al(t,u-vec2(e,e)*px)>.35; } if(h) return (d<=r2? ink2:ink)*c.a; }
  return vec4(0.); }]])
local A = C.new(8, 8) local pool, fr = {}, 0
L.tick = function() fr = fr + 1 if fr % 240 == 0 then for k, q in pairs(pool) do if fr - q.use > 200 then q.c.img:release() pool[k] = nil end end end end
L.flush = function() pool = {} end
local function paint(t, K, hw, up, dn, draw, o) K = K * t.cv.du_
  local w, h = ceil(hw * 2 * K), ceil((up + dn) * K) if A.w_ ~= w or A.h_ ~= h then A.width = w A.height = h end local x = A:getContext() x:reset() x:setTransform(1, 0, 0, 1, 0, 0) x:clearRect(0, 0, w, h) x:setTransform(K, 0, 0, K, floor(hw * K + .5), floor(up * K + .5)) x.mipd = nil draw(x) local bk = x.mipd
  C.use(t.cv) local a, b, c, d, e, f = t.a, t.b, t.c, t.d, t.e, t.f local sx, sy = a / K, d / K local X0, Y0 = e - hw * a, f - up * d if math.abs(sx - 1) < .02 then X0, Y0 = floor(X0 + .5), floor(Y0 + .5) end local fx = 1 if sx < 0 then end
  lg.setShader(SH) lg.setBlendMode('alpha', 'premultiplied') if t.cl then lg.setScissor(unpack(t.cl)) C.sc = t.cl elseif C.sc then lg.setScissor() C.sc = nil end local ga = t.globalAlpha SH:send('px', { 1 / w, 1 / h }) A.img:setFilter('nearest', 'nearest')
  if o.ghost then SH:send('sil', 1) SH:send('gc', C.color(o.ghost)) for i = o.gn or 3, 1, -1 do local al = ga * (.42 - i * .1) lg.setColor(al, al, al, al) lg.draw(A.img, X0 - i * (o.gdx or 14) * a, Y0, 0, sx, sy) end end
  local hot = (o.r or 1.7) > 2.2 local ink = C.color(o.ink or '#0a0710') SH:send('sil', 0) SH:send('ink', { ink[1], ink[2], ink[3], 1 }) local i2 = C.color(o.ink2 or o.ink or '#0a0710') SH:send('ink2', { i2[1], i2[2], i2[3], 1 }) SH:send('r', hot and (K > 2 and 4 or K > 1.6 and floor(K + .5) or 2) or K > 1.6 and 2 or 1) SH:send('r2', hot and o.ink2 and (K > 2 and 2 or 1) or 0) do local q = C.color(o.sh or 'rgba(14,8,30,.62)') SH:send('sh', { q[1], q[2], q[3], q[4] * (bk and .42 or 1) }) SH:send('gr', bk and 0 or o.gr or 0) end SH:send('rim', o.rim and C.color(o.rim) or { 0, 0, 0, 0 }) SH:send('rx', bk and max(1, floor(K * .45 + .3)) or max(1, floor((o.rx or 1.9) * .6 * K + .5))) SH:send('ry', bk and max(1, floor(K * .45 + .3)) or max(1, floor(K * .8 + .5))) SH:send('top', .12) SH:send('fl', o.flash and o.flash > 0 and min(.92, o.flash) or 0) SH:send('fc', C.color(o.fc or '#ffffff'))
  lg.setColor(ga, ga, ga, ga) lg.draw(A.img, X0, Y0, 0, sx, sy) lg.setShader()
end
L.sprite = function(t, K, hw, up, dn, draw, o)
  hw, up, dn = ceil(hw), ceil(up), ceil(dn) if o.id == nil then return paint(t, K, hw, up, dn, draw, o) end
  K = K * t.cv.du_ local w, h = ceil(hw * 2 * K), ceil((up + dn) * K) local q = pool[o.id] if not q or q.w ~= w or q.h ~= h then if q then q.c.img:release() end q = { c = C.new(w, h), w = w, h = h, at = -9 } pool[o.id] = q end q.use = fr
  local tag = (o.ink or '') .. (o.tag or '') .. ((o.flash or 0) > 0 and '1' or '0') .. (o.ghost or '') if q.tag ~= tag or fr - q.at >= max(3, o.every or 0) then q.tag, q.at = tag, fr local x = q.c:getContext() x:setTransform(1, 0, 0, 1, 0, 0) x:clearRect(0, 0, w, h) x.globalAlpha = 1 x:setTransform(K, 0, 0, K, hw * K, up * K) paint(x, K, hw, up, dn, draw, o) end
  t:drawImage(q.c, 0, 0, w, h, -hw, -up, w / K, h / K)
end
-- 흐림: 줄였다 늘린다
L.blur = function(c, k) k = max(1.5, k) local s = C.new(c.w_ / k, c.h_ / k) local x = s:getContext() x:drawImage(c, 0, 0, s.w_, s.h_) local o = c:getContext() o:save() o:setTransform(1, 0, 0, 1, 0, 0) o.globalAlpha = 1 o.globalCompositeOperation = 'source-over' o:clearRect(0, 0, c.w_, c.h_) o:drawImage(s, 0, 0, c.w_, c.h_) o:restore() return c end
L.bloom = function() end
local rf L.wet = function(g, src, gy, al) local U = src.du_ local hd = min(src.h_ - gy, floor(src.h_ * .3)) if hd < 6 or gy < 20 then return end local hs = min(gy, floor(hd * 1.7)) if not rf or rf.w_ ~= src.w_ or rf.h_ ~= hs then rf = C.new(src.w_, hs) end local x = rf:getContext() x:clearRect(0, 0, rf.w_, hs) x:drawImage(src, 0, gy - hs, src.w_, hs, 0, 0, src.w_, hs)
  C.use(g.cv) lg.setScissor() C.sc = nil lg.setBlendMode('add', 'premultiplied') rf.img:setFilter('nearest', 'nearest') local t = love.timer.getTime() local q = lg.newQuad(0, 0, src.w_, 1, src.w_, hs) for y = 0, hd - 1, 1 do local sy = hs - 1 - floor(y / hd * hs) local f = al * (1 - y / hd * .75) local ox = floor(math.sin(y * .7 + t * 2.2) * (y / hd) * 3 + .5) lg.setColor(f, f, f, f) q:setViewport(0, sy, src.w_, 1) lg.draw(rf.img, q, ox * U, (gy + y) * U, 0, U, U) end end
-- 마지막 손질: 색 단계 줄이기 + 번짐 + 확대
local BR = lg.newShader([[vec4 effect(vec4 c, Image t, vec2 u, vec2 s){ vec3 q=Texel(t,u).rgb; float m=max(q.r,max(q.g,q.b)); return vec4(q*smoothstep(.62,1.,m),1.); }]])
local BL = lg.newShader([[uniform vec2 d; vec4 effect(vec4 c, Image t, vec2 u, vec2 s){ vec3 q=Texel(t,u).rgb*.227; q+=(Texel(t,u+d*1.38).rgb+Texel(t,u-d*1.38).rgb)*.316; q+=(Texel(t,u+d*3.23).rgb+Texel(t,u-d*3.23).rgb)*.0703; return vec4(q,1.)*c; }]])
local FN = lg.newShader([[uniform Image bl; uniform vec2 sz; uniform float amt, sat, warm; float bay(vec2 p){ vec2 q=mod(floor(p),4.); float x=q.x,y=q.y; float a=mod(x,2.),b=mod(y,2.),e=floor(x/2.),f=floor(y/2.); return (4.*mod(a*2.+b*3.,4.)+mod(e*2.+f*3.,4.))/16.-.47; }
vec4 effect(vec4 c, Image t, vec2 u, vec2 s){ vec3 q=Texel(t,u).rgb+Texel(bl,u).rgb*amt; float l=dot(q,vec3(.3,.59,.11)); q=mix(vec3(l),q,sat); q*=mix(vec3(1.),vec3(1.03,.985,.92),warm); q=mix(q,q*q*(3.-2.*q),.35); vec2 p=u*sz; q=floor(clamp(q,0.,1.)*22.+.5+bay(p)*.85)/22.; return vec4(q,1.); }]])
local b1, b2, out function L.finish(cv) C.done() local w, h = cv.w_ * cv.du_, cv.h_ * cv.du_ if not out or out:getWidth() ~= w or out:getHeight() ~= h then b1, b2 = lg.newCanvas(floor(w / 2), floor(h / 2)), lg.newCanvas(floor(w / 2), floor(h / 2)) out = lg.newCanvas(w, h) out:setFilter('nearest', 'nearest') end lg.setBlendMode('replace', 'premultiplied') cv.img:setFilter('linear', 'linear') lg.setCanvas(b1) lg.setShader(BR) lg.draw(cv.img, 0, 0, 0, .5, .5) lg.setShader(BL) for i = 1, 2 do lg.setCanvas(b2) BL:send('d', { i * 2 / w, 0 }) lg.draw(b1) lg.setCanvas(b1) BL:send('d', { 0, i * 2 / h }) lg.draw(b2) end cv.img:setFilter('nearest', 'nearest') lg.setCanvas(out) lg.setShader(FN) FN:send('bl', b1) FN:send('sz', { cv.w_, cv.h_ }) FN:send('amt', ROOT.GV.glare or .5) FN:send('sat', ROOT.GV.sat or .8) FN:send('warm', 1) lg.draw(cv.img) lg.setShader() lg.setCanvas() lg.setBlendMode('alpha') return out end
-- 모르는 것은 한 가지 색 그림자로만 보인다
L.dark = function(cv, col) local t = C.new(cv.w_, cv.h_) t.du = cv.du_ t:getContext():drawImage(cv, 0, 0) C.use(cv) lg.setScissor() C.sc = nil lg.clear(0, 0, 0, 0) lg.setShader(SH) lg.setBlendMode('alpha', 'premultiplied') SH:send('sil', 1) SH:send('gc', C.color(col)) lg.setColor(1, 1, 1, 1) lg.draw(t.img, 0, 0) lg.setShader() SH:send('sil', 0) end
