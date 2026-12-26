-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"c", "w", "h", "at"}),
KEYS({"x", "R", "lm", "b", "o", "ring", "l", "p", "t"}),
KEYS({"counter", "washers", "hanger", "jars", "guitar", "coal", "bucket", "tables", "uniforms", "carts", "monitors", "forklift", "meat", "fan", "mannequins", "routemap", "umbrellas", "bunk", "tunnel", "transformer", "wheels", "drawers", "skeleton", "gowns", "helipad", "oxygen", "linen", "vials", "caseboard", "trophies", "helmets", "searchlight", "evidence", "targets", "mirror", "servers", "onair", "dish", "telescope", "cans", "generator", "drums", "cables", "furnace", "gunrack", "cot", "vault", "camp"})
}
_M.L = OBJ({}, nil)
_M.TAU = (math.pi * 2)
_M.cv = function(w_, h)
local c
c = G_document.createElement("canvas")
c.width = Mmax(1, Mceil(w_))
c.height = Mmax(1, Mceil(h))
do
return c
end
end
_M.L.cv = _M.cv
_M.L.blur = function(c, k)
local s, x, m, y, o
s = _M.cv((c.width / k), (c.height / k))
x = s:getContext("2d")
x.imageSmoothingQuality = "high"
x:drawImage(c, 0, 0, s.width, s.height)
m = _M.cv((c.width / Msqrt(k)), (c.height / Msqrt(k)))
y = m:getContext("2d")
y.imageSmoothingQuality = "high"
y:drawImage(s, 0, 0, m.width, m.height)
o = c:getContext("2d")
o:save()
o:setTransform(1, 0, 0, 1, 0, 0)
o.globalCompositeOperation = "source-over"
o.globalAlpha = 1
o:clearRect(0, 0, c.width, c.height)
o.imageSmoothingQuality = "high"
o:drawImage(m, 0, 0, c.width, c.height)
o:restore()
do
return c
end
end
_M.gl = OBJ({}, nil)
_M.L.glow = function(col)
local c, x, g, h
if T(_M.gl[col]) then
do
return _M.gl[col]
end
end
c = _M.cv(96, 96)
x = c:getContext("2d")
g = x:createRadialGradient(48, 48, 0, 48, 48, 48)
g:addColorStop(0, col)
g:addColorStop(1, "rgba(0,0,0,0)")
x.fillStyle = g
x.globalAlpha = 0.42
x:fillRect(0, 0, 96, 96)
x.globalAlpha = 0.58
h = x:createRadialGradient(48, 48, 0, 48, 48, 20)
h:addColorStop(0, col)
h:addColorStop(1, "rgba(0,0,0,0)")
x.fillStyle = h
x:fillRect(0, 0, 96, 96)
do
_M.gl[col] = c
local _t1 = _M.gl[col]
return _t1
end
end
_M.grain = nil
_M.L.grain = function()
local c, x
if T(_M.grain) then
do
return _M.grain
end
end
c = _M.cv(180, 180)
x = c:getContext("2d")
do
local i
i = 0
while true do
if not LT(i, 1500) then break end
do
x.fillStyle = ((Mrandom() < 0.5) and "rgba(0,0,0,.11)" or "rgba(255,255,255,.035)")
x:fillRect((Mrandom() * 180), (Mrandom() * 180), (1 + (Mrandom() * 3)), (1 + (Mrandom() * 1.6)))
end
i = i + 1
end
end
do
local i
i = 0
while true do
if not LT(i, 16) then break end
do
local a, b
x.strokeStyle = "rgba(0,0,0,.14)"
x:beginPath()
a = (Mrandom() * 180)
b = (Mrandom() * 180)
x:moveTo(a, b)
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
do
a = (a + ((Mrandom() * 26) - 13))
local _t2 = a
local _t4 = _t2
b = (b + (Mrandom() * 20))
local _t3 = b
x:lineTo(_t4, _t3)
end
end
k = k + 1
end
end
x:stroke()
end
i = i + 1
end
end
do
_M.grain = c
local _t5 = _M.grain
return _t5
end
end
_M.A = _M.cv(8, 8)
_M.B = _M.cv(8, 8)
_M.a = _M.A:getContext("2d")
_M.b = _M.B:getContext("2d")
_M.fit = function(c, w_, h)
if (LT(c.width, w_) or LT(c.height, h)) then
c.width = Mmax(w_, c.width)
c.height = Mmax(h, c.height)
end
end
_M.reset = function(x)
x:setTransform(1, 0, 0, 1, 0, 0)
x.globalAlpha = 1
x.globalCompositeOperation = "source-over"
end
_M.D8 = ARR({[0] = ARR({[0] = (-1), (0)}, 2), ARR({[0] = 1, (0)}, 2), ARR({[0] = 0, ((-1))}, 2), ARR({[0] = 0, (1)}, 2), ARR({[0] = (-0.7), ((-0.7))}, 2), ARR({[0] = 0.7, ((-0.7))}, 2), ARR({[0] = (-0.7), (0.7)}, 2), (ARR({[0] = 0.7, (0.7)}, 2))}, 8)
_M.pool = NewMap()
_M.fr = 0
_M.L.tick = function()
_M.fr = _M.fr + 1
if (MOD(_M.fr, 240) == 0) then
do
local _t6, _t7 = ITER(_M.pool), 0
while _t7 < _t6.n do
local k, q
local _t8 = _t6[_t7]
k = _t8[0]
q = _t8[1]
_t7 = _t7 + 1
do
if ((_M.fr - q.use) > 200) then
delete_(_M.pool, k)
end
end
end
end
end
end
_M.L.flush = function()
return clear(_M.pool)
end
_M.L.sprite = function(t, K, hw, up, dn, draw, o)
local w_, h, q, tag
if (o.id == nil) then
do
return _M.paint(t, K, hw, up, dn, draw, o)
end
end
w_ = Mceil(((hw * 2) * K))
h = Mceil(((up + dn) * K))
q = get(_M.pool, o.id)
if (((not T(q)) or (q.w ~= w_)) or (q.h ~= h)) then
q = OBJ({c = _M.cv(w_, h), w = w_, h = h, at = (-9)}, _K[1])
set(_M.pool, o.id, q)
end
q.use = _M.fr
tag = (((OR(o.ink, "") + OR(o.tag, "")) + (LT(0, o.flash) and 1 or 0)) + OR(o.ghost, ""))
do
local _t11 = (q.tag ~= tag)
if not _t11 then
local _t10 = (_M.fr - q.at)
local _t9 = o.every
if not T(_t9) then
_t9 = (T(_M.L.low) and 3 or 2)
end
_t11 = LE(_t9, _t10)
end
if _t11 then
local x
q.tag = tag
q.at = _M.fr
x = q.c:getContext("2d")
_M.reset(x)
x:clearRect(0, 0, w_, h)
x:setTransform(K, 0, 0, K, (hw * K), (up * K))
_M.paint(x, K, hw, up, dn, draw, o)
end
end
t:drawImage(q.c, 0, 0, w_, h, (-hw), (-up), (w_ / K), (h / K))
end
_M.paint = function(t, K, hw, up, dn, draw, o)
local w_, h, W, H, low, s, sil, put, r, hot
w_ = Mceil(((hw * 2) * K))
h = Mceil(((up + dn) * K))
W = (w_ / K)
H = (h / K)
low = _M.L.low
_M.fit(_M.A, w_, h)
_M.fit(_M.B, w_, h)
_M.reset(_M.a)
_M.a:clearRect(0, 0, w_, h)
_M.a:setTransform(K, 0, 0, K, (hw * K), (up * K))
_M.a:save()
draw(_M.a)
_M.a:restore()
_M.reset(_M.a)
_M.a.globalCompositeOperation = "source-atop"
s = _M.a:createLinearGradient((w_ * 0.68), ((up * K) * 0.1), (w_ * 0.36), h)
s:addColorStop(0, "rgba(0,0,0,0)")
s:addColorStop(0.45, OR(o.sh0, "rgba(14,8,30,.16)"))
s:addColorStop(1, OR(o.sh, "rgba(14,8,30,.62)"))
_M.a.fillStyle = s
_M.a:fillRect(0, 0, w_, h)
if LT(0, o.flash) then
_M.a.globalAlpha = Mmin(0.92, o.flash)
_M.a.fillStyle = OR(o.fc, "#fff")
_M.a:fillRect(0, 0, w_, h)
end
_M.reset(_M.a)
sil = function(col)
_M.reset(_M.b)
_M.b:clearRect(0, 0, w_, h)
_M.b:drawImage(_M.A, 0, 0, w_, h, 0, 0, w_, h)
_M.b.globalCompositeOperation = "source-atop"
_M.b.fillStyle = col
_M.b:fillRect(0, 0, w_, h)
end
put = function(c, x, y)
return t:drawImage(c, 0, 0, w_, h, (x - hw), (y - up), W, H)
end
if T(o.ghost) then
local g0
sil(o.ghost)
g0 = t.globalAlpha
do
local i
i = OR(o.gn, 3)
while true do
if not LT(0, i) then break end
do
t.globalAlpha = (g0 * (0.42 - (i * 0.1)))
put(_M.B, ((-i) * OR(o.gdx, 14)), 0)
end
i = i - 1
end
end
t.globalAlpha = g0
end
sil(OR(o.ink, "#0a0710"))
r = OR(o.r, 1.7)
hot = LT(2.2, r)
do
local i
i = (hot and 0 or 4)
while true do
if not LT(i, 8) then break end
do
put(_M.B, ((_M.D8[i][0] * r) * (hot and 1 or 1.2)), ((_M.D8[i][1] * r) * (hot and 1 or 1.2)))
end
i = i + 1
end
end
if (LT(2.2, o.r) and T(o.ink2)) then
sil(o.ink2)
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
put(_M.B, (_M.D8[i][0] * 1.2), (_M.D8[i][1] * 1.2))
end
i = i + 1
end
end
end
put(_M.A, 0, 0)
if (T(o.rim) and (not T(low))) then
local g0
sil(o.rim)
_M.b.globalCompositeOperation = "destination-out"
_M.b:drawImage(_M.A, 0, 0, w_, h, ((-OR(o.rx, 1.9)) * K), (((o.ry == nil) and 1.3 or o.ry) * K), w_, h)
g0 = t.globalAlpha
t.globalAlpha = (g0 * OR(o.ra, 0.9))
put(_M.B, 0, 0)
t.globalAlpha = g0
end
end
_M.b1 = nil
_M.b2 = nil
_M.rf = nil
_M.L.bloom = function(g, src, k)
local w_, h, x, y
w_ = Mceil((src.width / 6))
h = Mceil((src.height / 6))
if (((not T(_M.b1)) or (_M.b1.width ~= w_)) or (_M.b1.height ~= h)) then
_M.b1 = _M.cv(w_, h)
_M.b2 = _M.cv((w_ / 3), (h / 3))
end
x = _M.b1:getContext("2d")
y = _M.b2:getContext("2d")
_M.reset(x)
x.imageSmoothingQuality = "medium"
x:drawImage(src, 0, 0, w_, h)
x.globalCompositeOperation = "multiply"
x:drawImage(_M.b1, 0, 0)
x:drawImage(_M.b1, 0, 0)
_M.reset(y)
y:drawImage(_M.b1, 0, 0, _M.b2.width, _M.b2.height)
x.globalCompositeOperation = "source-over"
x.globalAlpha = 0.62
x:drawImage(_M.b2, 0, 0, w_, h)
g:save()
g:setTransform(1, 0, 0, 1, 0, 0)
g.globalCompositeOperation = "lighter"
g.globalAlpha = (0.6 * k)
g:drawImage(_M.b1, 0, 0, src.width, src.height)
g:restore()
end
_M.L.wet = function(g, src, gy, al)
local hd, hs, w_, h, x
hd = Mmin((src.height - gy), (src.height * 0.3))
if ((hd < 6) or LT(gy, 20)) then
do return end
end
hs = Mmin(gy, (hd * 1.7))
w_ = Mceil((src.width / 3))
h = Mceil((hs / 5))
if (((not T(_M.rf)) or (_M.rf.width ~= w_)) or (_M.rf.height ~= h)) then
_M.rf = _M.cv(w_, h)
end
x = _M.rf:getContext("2d")
_M.reset(x)
x:drawImage(src, 0, (gy - hs), src.width, hs, 0, 0, w_, h)
g:save()
g:setTransform(1, 0, 0, (-1), 0, (gy + hd))
g.globalCompositeOperation = "lighter"
g.globalAlpha = al
g:drawImage(_M.rf, 0, 0, w_, h, 0, 0, src.width, hd)
g:restore()
end
_M.L.cres = function(c, R, s, e, w_, col, a)
local n
n = 16
c.globalAlpha = a
c.fillStyle = col
c:beginPath()
do
local i
i = 0
while true do
if not LE(i, n) then break end
do
local u, t
u = (i / n)
t = (s + ((e - s) * u))
c:lineTo((Mcos(t) * (R + ((w_ * 0.22) * u))), (Msin(t) * (R + ((w_ * 0.22) * u))))
end
i = i + 1
end
end
do
local i
i = n
while true do
if not LE(0, i) then break end
do
local u, t, k
u = (i / n)
t = (s + ((e - s) * u))
k = Mmax(2, (R - ((w_ * Mpow(u, 0.8)) * (1 - Mpow(u, 9)))))
c:lineTo((Mcos(t) * k), (Msin(t) * k))
end
i = i - 1
end
end
fill(c)
c.globalAlpha = 1
end
_M.L.star = function(c, r, n, k, seed)
c:beginPath()
do
local i
i = 0
while true do
if not LT(i, (n * 2)) then break end
do
local t, q
t = (((i * math.pi) / n) + seed)
q = (TN(MOD(i, 2)) and (r * k) or (r * (0.72 + (0.4 * Mabs(Msin(((i * 7.3) + (seed * 5))))))))
c:lineTo((Mcos(t) * q), (Msin(t) * q))
end
i = i + 1
end
end
c:closePath()
end
do
_M.L.HERO = OBJ({}, nil)
local _t12 = _M.L.HERO
_M.HERO = _t12
end
_M.T6 = (math.pi * 2)
_M.L.hero = function(x, name, X, h, R, lm)
local f, k
f = _M.HERO[name]
if (not T(f)) then
do return end
end
x:save()
x:translate(X, h)
x.lineCap = "round"
x.lineJoin = "round"
k = OBJ({x = x, R = R, lm = function(a, b, w_, c, q)
return lm((X + a), (h + b), w_, c, q)
end, b = function(c, a, b, w_, e, r)
x.fillStyle = c
if T(r) then
x:beginPath()
x:roundRect(a, b, w_, e, r)
fill(x)
else
x:fillRect(a, b, w_, e)
end
end, o = function(c, a, b, r, r2)
x.fillStyle = c
x:beginPath()
do
local _t14 = a
local _t15 = b
local _t16 = r
local _t13 = r2
if not T(_t13) then
_t13 = r
end
x:ellipse(_t14, _t15, _t16, _t13, 0, 0, _M.T6)
end
fill(x)
end, ring = function(c, a, b, r, w_)
x.strokeStyle = c
x.lineWidth = w_
x:beginPath()
x:arc(a, b, r, 0, _M.T6)
x:stroke()
end, l = function(c, w_, ...)
local q = PACK(...)
x.strokeStyle = c
x.lineWidth = w_
x:beginPath()
x:moveTo(q[0], q[1])
do
local i
i = 2
while true do
if not LT(i, LEN(q)) then break end
do
x:lineTo(q[i], q[(i + 1)])
end
i = (i + 2)
end
end
x:stroke()
end, p = function(c, ...)
local q = PACK(...)
x.fillStyle = c
x:beginPath()
do
local i
i = 0
while true do
if not LT(i, LEN(q)) then break end
do
x:lineTo(q[i], q[(i + 1)])
end
i = (i + 2)
end
end
fill(x)
end, t = function(c, s, a, b, z)
x.fillStyle = c
x.font = (S(z) .. "px \"Black Han Sans\", sans-serif")
x.textAlign = "center"
x:fillText(s, a, b)
x.textAlign = "left"
end}, _K[2])
f(k)
x:restore()
end
_M.shirt = function(k, c, a, y, s)
k.p(c, (a - (13 * s)), (y + 4), (a - (5 * s)), y, (a + (5 * s)), y, (a + (13 * s)), (y + 4), (a + (17 * s)), (y + (18 * s)), (a + (10 * s)), (y + (20 * s)), (a + (9 * s)), (y + (46 * s)), (a - (9 * s)), (y + (46 * s)), (a - (10 * s)), (y + (20 * s)), (a - (17 * s)), (y + (18 * s)))
end
Object_assign(_M.HERO, OBJ({counter = function(_t17)
local b, o, t, lm
b = _t17.b
o = _t17.o
t = _t17.t
lm = _t17.lm
b("#24343a", (-72), (-56), 144, 56)
b("#3fe0c0", (-72), (-48), 144, 6)
b("#e8f4f0", (-76), (-62), 152, 8, 2)
b("#1a2226", (-52), (-92), 36, 28, 3)
b("#7dffd8", (-48), (-88), 28, 16)
b("#8a5030", 14, (-98), 40, 36, 2)
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
do
local j
j = 0
while true do
if not LT(j, 2) then break end
do
o((ARR({[0] = "#ffcf4a", ("#ff7a5c")}, 2))[j], (20 + (i * 9)), ((-88) + (j * 14)), 3.4)
end
j = j + 1
end
end
end
i = i + 1
end
end
b("#2ff2c4", (-70), (-186), 140, 30, 3)
t("#06221c", "계산대", 0, (-164), 20)
lm(0, (-170), 130, "#2ff2c4", 0.5)
end, washers = function(_t18)
local b, o, ring, lm
b = _t18.b
o = _t18.o
ring = _t18.ring
lm = _t18.lm
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
do
local j
j = 0
while true do
if not LT(j, 2) then break end
do
local a, y
a = ((-78) + (i * 54))
y = ((-56) - (j * 58))
b("#cfdde2", a, y, 50, 55, 4)
b("#8fa4ac", a, y, 50, 11, 4)
o((ARR({[0] = "#ff7a5c", "#5affc8", ("#ffd45e")}, 3))[MOD((i + j), 3)], (a + 41), (y + 6), 2.6)
o("#15242c", (a + 25), (y + 33), 17)
o((ARR({[0] = "#4a86a8", "#a86a8a", ("#6a9a78")}, 3))[MOD((i + j), 3)], (a + 25), (y + 37), 12, 9)
ring("#f4fafc", (a + 25), (y + 33), 17, 3)
end
j = j + 1
end
end
end
i = i + 1
end
end
lm(0, (-70), 110, "#9fe8ff", 0.35)
end, hanger = function(k)
local l
l = k.l
l("#c9b8a8", 4, (-62), 0, (-62), (-128), 66, (-128), 66, 0)
l("#c9b8a8", 3, (-74), 0, (-50), 0)
l("#c9b8a8", 3, 54, 0, 78, 0)
_M.shirt(k, "#e8705a", (-40), (-124), 1)
_M.shirt(k, "#5a9ac0", (-4), (-124), 0.9)
k.p("#f0e6d2", 24, (-126), 56, (-126), 54, (-60), 26, (-64))
k.p("#d9a0a8", 28, (-110), 52, (-110), 52, (-102), 28, (-102))
end, jars = function(_t19)
local b, o, l
b = _t19.b
o = _t19.o
l = _t19.l
b("#8a6a44", (-76), (-20), 152, 8)
do
local _t20, _t21 = ITER(ARR({[0] = (-66), (58)}, 2)), 0
while _t21 < _t20.n do
local a
a = _t20[_t21]
_t21 = _t21 + 1
do
b("#5a4028", a, (-14), 8, 14)
end
end
end
do
local _t22, _t23 = ITER(ARR({[0] = ARR({[0] = (-50), (1)}, 2), ARR({[0] = (-14), (1.25)}, 2), ARR({[0] = 28, (1.05)}, 2), (ARR({[0] = 58, (0.75)}, 2))}, 4)), 0
while _t23 < _t22.n do
local a, s
local _t24 = _t22[_t23]
a = _t24[0]
s = _t24[1]
_t23 = _t23 + 1
do
o("#6a3a28", a, ((-20) - (22 * s)), (19 * s), (22 * s))
o("#9a5a3a", (a - (6 * s)), ((-24) - (24 * s)), (5 * s), (12 * s))
b("#43241a", (a - (14 * s)), ((-24) - (40 * s)), (28 * s), (6 * s), 2)
end
end
end
l("#e8e0d0", 2, (-90), (-120), 90, (-132))
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
b((ARR({[0] = "#ff7a5c", "#f4ead8", "#5fc0a0", ("#ffcf4a")}, 4))[i], ((-70) + (i * 38)), ((-122) - (i * 3)), 24, 30)
end
i = i + 1
end
end
end, guitar = function(_t25)
local x, b, o, l, lm
x = _t25.x
b = _t25.b
o = _t25.o
l = _t25.l
lm = _t25.lm
b("#5a3a2a", (-70), (-26), 86, 8, 2)
b("#3a241a", (-64), (-18), 6, 18)
b("#3a241a", 4, (-18), 6, 18)
o("#d8dce0", (-34), (-36), 19, 10)
b("#b0b6bc", (-56), (-40), 44, 5, 2)
o("#ffb24a", (-34), (-40), 13, 4)
lm((-34), (-44), 60, "#ffb24a", 0.4)
x:save()
x:translate(48, (-40))
x:rotate(0.16)
o("#b8702c", 0, 14, 24, 25)
o("#b8702c", 0, (-14), 18, 19)
o("#2a1408", 0, 0, 8)
b("#4a2a14", (-4), (-96), 8, 86)
b("#2a1408", (-7), (-112), 14, 18, 2)
do
local _t26, _t27 = ITER(ARR({[0] = (-2), 0, (2)}, 3)), 0
while _t27 < _t26.n do
local q
q = _t26[_t27]
_t27 = _t27 + 1
do
l("#f4e8c8", 0.8, q, (-100), q, 20)
end
end
end
x:restore()
end, coal = function(_t28)
local o, R, b
o = _t28.o
R = _t28.R
b = _t28.b
b("#3a2c22", (-80), (-6), 160, 6)
do
local r
r = 0
while true do
if not LT(r, 5) then break end
do
do
local i
i = 0
while true do
if not LT(i, (6 - r)) then break end
do
local a, y
a = (((-62) + (r * 12)) + (i * 24))
y = ((-16) - (r * 21))
o("#19151a", a, y, 11.5)
o("#3a343c", (a - 1), (y - 1), 9.5)
do
local q
q = 0
while true do
if not LT(q, 7) then break end
do
o("#0c090c", (a + (T(q) and (Mcos((q * 1.05)) * 5.6) or 0)), (y + (T(q) and (Msin((q * 1.05)) * 5.6) or 0)), 1.7)
end
q = q + 1
end
end
end
i = i + 1
end
end
end
r = r + 1
end
end
b("#8a5a30", 62, (-96), 6, 96)
b("#7a8288", 52, (-20), 26, 20, 3)
end, bucket = function(_t29)
local x, b, o, l, R, lm
x = _t29.x
b = _t29.b
o = _t29.o
l = _t29.l
R = _t29.R
lm = _t29.lm
b("#1a0f1c", (-76), (-250), 152, 44)
b("#ff9a5a", (-71), (-246), 142, 35)
do
local _t30, _t31 = ITER(ARR({[0] = (-44), 12, (40)}, 3)), 0
while _t31 < _t30.n do
local a
a = _t30[_t31]
_t31 = _t31 + 1
do
b("#1a0f1c", a, (-246), 9, 24)
b("#1a0f1c", (a - 3), (-224), 18, 9, 3)
end
end
end
do
local i
i = 1
while true do
if not LT(i, 5) then break end
do
b("#1a0f1c", ((-71) + (i * 29)), (-246), 3, 35)
end
i = i + 1
end
end
lm(0, (-230), 150, "#ff9a5a", 0.6)
x.fillStyle = "rgba(60,110,120,.35)"
x:beginPath()
x:ellipse((-20), (-120), 40, 70, 0.2, 0, _M.T6)
fill(x)
b("#c84a3a", (-36), (-30), 40, 30, 3)
b("#e8705a", (-39), (-33), 46, 6, 2)
l("#9fd8ff", 1.6, (-16), (-120), (-16), (-36))
b("#4a86c0", 34, (-22), 34, 22, 3)
end, tables = function(_t32)
local b, o, t, lm
b = _t32.b
o = _t32.o
t = _t32.t
lm = _t32.lm
b("#142024", (-80), (-214), 160, 56, 3)
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
b((ARR({[0] = "#e8a04a", "#d95a3c", ("#7ab06a")}, 3))[i], ((-74) + (i * 52)), (-208), 44, 28, 2)
o("#fff4e0", ((-52) + (i * 52)), (-194), 11, 8)
b("#fff", ((-74) + (i * 52)), (-174), 30, 4)
end
i = i + 1
end
end
lm(0, (-190), 130, "#ffd9a0", 0.55)
do
local _t33, _t34 = ITER(ARR({[0] = (-44), (40)}, 2)), 0
while _t34 < _t33.n do
local a
a = _t33[_t34]
_t34 = _t34 + 1
do
b("#d8e4e0", (a - 34), (-42), 68, 6, 2)
b("#5a6c6c", (a - 3), (-36), 6, 36)
b("#ff6a4a", (a - 46), (-24), 18, 5, 2)
b("#ff6a4a", (a + 28), (-24), 18, 5, 2)
b("#5a6c6c", (a - 38), (-20), 4, 20)
b("#5a6c6c", (a + 34), (-20), 4, 20)
end
end
end
b("#e8b04a", (-60), (-48), 28, 6, 2)
end, uniforms = function(k)
local b, l, o, t
b = k.b
l = k.l
o = k.o
t = k.t
l("#8fb0a8", 5, (-70), (-134), 34, (-134))
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
_M.shirt(k, (ARR({[0] = "#1f9a7a", "#1f9a7a", "#c8402c", ("#1f9a7a")}, 4))[i], ((-56) + (i * 26)), (-132), 0.95)
b("#f4f8f0", ((-60) + (i * 26)), (-112), 9, 6)
end
i = i + 1
end
end
b("#d8e0dc", 46, (-160), 38, 52, 3)
o("#fff", 65, (-142), 12)
l("#1a2422", 2, 65, (-150), 65, (-142), 71, (-139))
b("#22302e", 52, (-122), 26, 9)
b("#3a5450", (-76), (-20), 118, 7, 2)
b("#22342f", (-70), (-13), 6, 13)
b("#22342f", 30, (-13), 6, 13)
end, carts = function(_t35)
local b, l, o, t, lm
b = _t35.b
l = _t35.l
o = _t35.o
t = _t35.t
lm = _t35.lm
b("#3a4a4a", 44, (-190), 34, 190)
b("#ffcf3a", 44, (-70), 34, 14)
b("#16201e", 44, (-56), 34, 14)
b("#ffcf3a", 44, (-42), 34, 14)
b("#2a7ae0", 46, (-168), 30, 30, 3)
t("#fff", "P", 61, (-145), 25)
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local a
a = ((-82) + (i * 20))
l("#c9d8d8", 2.4, a, (-58), (a + 8), (-22), (a + 48), (-22), (a + 56), (-50), a, (-58))
l("#c9d8d8", 1.4, (a + 14), (-54), (a + 18), (-24))
l("#c9d8d8", 1.4, (a + 30), (-52), (a + 32), (-24))
l("#ff5a48", 3.4, (a - 8), (-62), (a + 2), (-60))
o("#10181a", (a + 12), (-7), 5)
o("#10181a", (a + 42), (-7), 5)
l("#c9d8d8", 2, (a + 8), (-22), (a + 12), (-8))
end
i = i + 1
end
end
end, monitors = function(_t36)
local b, lm, R, l
b = _t36.b
lm = _t36.lm
R = _t36.R
l = _t36.l
b("#101c20", (-80), (-206), 160, 112, 4)
do
local j
j = 0
while true do
if not LT(j, 3) then break end
do
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local on, a, y
on = LT(R(), 0.75)
a = ((-75) + (i * 38))
y = ((-201) + (j * 36))
b((on and "#2f8a80" or "#16282c"), a, y, 34, 31, 2)
if on then
b("#7fe8d8", (a + 3), (y + 21), 28, 1.6)
b("#15403c", ((a + 5) + (R() * 14)), (y + 10), 8, 14)
else
l("#e8f4f0", 0.8, (a + 6), (y + 6), (a + 26), (y + 24))
end
end
i = i + 1
end
end
end
j = j + 1
end
end
lm(0, (-150), 130, "#5affd8", 0.45)
b("#2a3c40", (-70), (-44), 140, 7)
b("#1a282c", (-62), (-37), 124, 37)
b("#c8d4d0", (-30), (-50), 44, 6)
end, forklift = function(_t37)
local b, o, l, x
b = _t37.b
o = _t37.o
l = _t37.l
x = _t37.x
b("#c89a54", (-84), (-14), 60, 5)
b("#c89a54", (-84), (-5), 60, 5)
do
local _t38, _t39 = ITER(ARR({[0] = ARR({[0] = (-82), (-44), (28)}, 3), ARR({[0] = (-52), (-40), (26)}, 3), (ARR({[0] = (-74), (-74), (30)}, 3))}, 3)), 0
while _t39 < _t38.n do
local a, y, w_
local _t40 = _t38[_t39]
a = _t40[0]
y = _t40[1]
w_ = _t40[2]
_t39 = _t39 + 1
do
b("#a9804e", a, y, w_, 30)
b("#e8d0a0", ((a + (w_ / 2)) - 2), y, 4, 30)
end
end
end
b("#4a5254", (-20), (-130), 6, 130)
b("#4a5254", (-10), (-130), 5, 130)
b("#22282a", (-84), (-16), 66, 3)
b("#ffb820", (-4), (-52), 72, 42, 5)
b("#d08a10", 40, (-66), 30, 22, 4)
l("#22282a", 4, 4, (-52), 8, (-104), 54, (-104), 60, (-62))
b("#22282a", 14, (-72), 20, 22, 3)
do
local _t41, _t42 = ITER(ARR({[0] = ARR({[0] = 12, (13)}, 2), (ARR({[0] = 56, (11)}, 2))}, 2)), 0
while _t42 < _t41.n do
local a, r
local _t43 = _t41[_t42]
a = _t43[0]
r = _t43[1]
_t42 = _t42 + 1
do
o("#101416", a, (-r), r)
o("#6a7274", a, (-r), (r * 0.45))
end
end
end
end, meat = function(_t44)
local x, b, o, l, R, lm
x = _t44.x
b = _t44.b
o = _t44.o
l = _t44.l
R = _t44.R
lm = _t44.lm
local q
q = x:createLinearGradient(0, (-260), 0, 0)
q:addColorStop(0, "rgba(150,220,255,.42)")
q:addColorStop(1, "rgba(150,220,255,.08)")
x.fillStyle = q
x:fillRect((-120), (-260), 240, 260)
b("#5a6c74", (-110), (-214), 220, 6)
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local a
a = ((-80) + (i * 52))
l("#c8d8e0", 3, a, (-208), a, (-190))
x.fillStyle = "#a03a40"
x:beginPath()
x:moveTo((a - 8), (-190))
x:quadraticCurveTo((a - 26), (-130), (a - 10), (-84))
x:quadraticCurveTo((a + 4), (-74), (a + 14), (-88))
x:quadraticCurveTo((a + 24), (-140), (a + 7), (-190))
fill(x)
do
local j
j = 0
while true do
if not LT(j, 4) then break end
do
l("#f0c8c0", 2.4, (a - 10), ((-160) + (j * 17)), (a + 11), ((-156) + (j * 17)))
end
j = j + 1
end
end
end
i = i + 1
end
end
do
local i
i = 0
while true do
if not LT(i, 14) then break end
do
x.fillStyle = "rgba(230,248,255,.7)"
x:beginPath()
x:moveTo(((-108) + (i * 16)), (-208))
x:lineTo(((-104) + (i * 16)), ((-194) + (R() * 14)))
x:lineTo(((-100) + (i * 16)), (-208))
fill(x)
end
i = i + 1
end
end
lm(0, (-190), 170, "#9fe0ff", 0.55)
end, fan = function(_t45)
local x, b, o, l, ring, lm
x = _t45.x
b = _t45.b
o = _t45.o
l = _t45.l
ring = _t45.ring
lm = _t45.lm
b("#22383a", (-76), (-196), 152, 152, 6)
o("#081012", 0, (-120), 66)
lm(0, (-120), 100, "#5affd8", 0.3)
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
x:save()
x:translate(0, (-120))
x:rotate(((i * 1.257) + 0.3))
x.fillStyle = "#6a8c8c"
x:beginPath()
x:moveTo((-6), 0)
x:quadraticCurveTo((-22), (-40), 4, (-60))
x:quadraticCurveTo(20, (-38), 7, 0)
fill(x)
x:restore()
end
i = i + 1
end
end
o("#ffc53d", 0, (-120), 10)
do
local _t46, _t47 = ITER(ARR({[0] = 24, 44, (64)}, 3)), 0
while _t47 < _t46.n do
local r
r = _t46[_t47]
_t47 = _t47 + 1
do
ring("rgba(190,220,215,.55)", 0, (-120), r, 2)
end
end
end
b("#ffc53d", (-76), (-44), 152, 7)
b("#152426", (-64), (-37), 128, 37)
end, mannequins = function(k)
local o, b, l, lm
o = k.o
b = k.b
l = k.l
lm = k.lm
b("#0d1a18", (-82), (-170), 164, 170)
b("#24504a", (-78), (-166), 156, 160)
lm(0, (-110), 110, "#baffd8", 0.5)
do
local _t48, _t49 = ITER(ARR({[0] = ARR({[0] = (-48), "#ff6a5a", (1)}, 3), ARR({[0] = 0, "#ffd23c", (1.08)}, 3), (ARR({[0] = 48, "#5a9ae0", (0.96)}, 3))}, 3)), 0
while _t49 < _t48.n do
local a, c, d
local _t50 = _t48[_t49]
a = _t50[0]
c = _t50[1]
d = _t50[2]
_t49 = _t49 + 1
do
o("#efe2d0", a, ((-134) * d), 8, 10)
b("#efe2d0", (a - 3), ((-126) * d), 6, 8)
_M.shirt(k, c, a, ((-118) * d), 1)
b("#e0d2c0", (a - 8), (-72), 6, 56)
b("#e0d2c0", (a + 2), (-72), 6, 56)
b("#e8ece8", (a - 13), (-16), 26, 5)
end
end
end
l("rgba(255,255,255,.3)", 3, (-70), (-30), (-24), (-160))
end, routemap = function(_t51)
local b, l, o, t, lm
b = _t51.b
l = _t51.l
o = _t51.o
t = _t51.t
lm = _t51.lm
local s
b("#e8f0e4", (-84), (-212), 168, 104, 4)
s = function(c, ...)
local q = PACK(...)
do
local _t52 = ARR({}, 0)
PUSH(_t52, c)
PUSH(_t52, 5)
EXT(_t52, q)
l(UNPACK(_t52))
end
do
local i
i = 0
while true do
if not LT(i, LEN(q)) then break end
do
o("#fff", q[i], q[(i + 1)], 4.4)
o(c, q[i], q[(i + 1)], 2.4)
end
i = (i + 2)
end
end
end
s("#2aa860", (-72), (-130), (-40), (-130), (-14), (-160), 30, (-160), 70, (-196))
s("#e8a81c", (-70), (-194), (-30), (-194), 8, (-160), 8, (-124))
s("#d8503a", (-56), (-164), (-14), (-160), 40, (-126), 74, (-126))
lm(0, (-160), 110, "#d8ffe0", 0.35)
b("#24343a", (-60), (-50), 120, 7)
b("#16242a", (-54), (-43), 108, 43)
b("#ffd23c", (-30), (-66), 14, 16, 2)
b("#c8d4d0", 6, (-62), 34, 12, 2)
end, umbrellas = function(_t53)
local b, l, o, x, R
b = _t53.b
l = _t53.l
o = _t53.o
x = _t53.x
R = _t53.R
b("#3a4a34", (-80), (-176), 160, 6)
b("#3a4a34", (-80), (-112), 160, 6)
b("#3a4a34", (-84), (-180), 6, 180)
b("#3a4a34", 78, (-180), 6, 180)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local c, a
c = (ARR({[0] = "#e05a4a", "#2a2a34", "#4a8ad0", "#ffd23c", "#6ab07a", ("#c87ac0")}, 6))[i]
a = ((-66) + (i * 26))
x.fillStyle = c
x:beginPath()
x:moveTo(a, (-108))
x:lineTo((a + 6), (-40))
x:lineTo((a - 5), (-106))
x:lineTo((a - 7), (-96))
fill(x)
l(c, 7, a, (-100), (a + 1), (-52))
l("#c8c0b0", 2, a, (-106), a, (-36))
x.strokeStyle = "#6a4a2a"
x.lineWidth = 3
x:beginPath()
x:arc((a + 4), (-34), 4, math.pi, 0, true)
x:stroke()
end
i = i + 1
end
end
do
local _t54, _t55 = ITER(ARR({[0] = ARR({[0] = (-70), 40, 30, ("#8a4a34")}, 4), ARR({[0] = (-22), 34, 38, ("#3a5a80")}, 4), (ARR({[0] = 20, 46, 28, ("#5a4a6a")}, 4))}, 3)), 0
while _t55 < _t54.n do
local a, w_, h, c
local _t56 = _t54[_t55]
a = _t56[0]
w_ = _t56[1]
h = _t56[2]
c = _t56[3]
_t55 = _t55 + 1
do
b(c, a, ((-112) - h), w_, h, 4)
b("#e8d8b0", ((a + (w_ / 2)) - 5), ((-112) - (h * 0.6)), 10, 5)
l(c, 3, (a + (w_ * 0.3)), ((-112) - h), (a + (w_ * 0.36)), ((-120) - h), (a + (w_ * 0.64)), ((-120) - h), (a + (w_ * 0.7)), ((-112) - h))
end
end
end
b("#ffd23c", (-30), (-30), 60, 30, 2)
end, bunk = function(_t57)
local b, l, o, t
b = _t57.b
l = _t57.l
o = _t57.o
t = _t57.t
do
local _t58, _t59 = ITER(ARR({[0] = (-80), (74)}, 2)), 0
while _t59 < _t58.n do
local a
a = _t58[_t59]
_t59 = _t59 + 1
do
b("#5a7a70", a, (-150), 7, 150)
end
end
end
do
local _t60, _t61 = ITER(ARR({[0] = (-52), ((-122))}, 2)), 0
while _t61 < _t60.n do
local y
y = _t60[_t61]
_t61 = _t61 + 1
do
b("#5a7a70", (-80), y, 160, 6)
b("#d8e4d0", (-72), (y - 12), 144, 12, 4)
b("#3f7a5a", (-20), (y - 14), 92, 15, 4)
b("#f8fcf4", (-70), (y - 17), 30, 10, 4)
end
end
end
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
b("#8aa89c", 56, ((-138) + (i * 26)), 18, 3)
end
i = i + 1
end
end
b("#1c4a38", (-58), (-190), 30, 9, 3)
b("#1c4a38", (-64), (-182), 42, 5, 2)
o("#ffd23c", (-43), (-187), 3.4)
end, tunnel = function(_t62)
local x, b, l, o, lm
x = _t62.x
b = _t62.b
l = _t62.l
o = _t62.o
lm = _t62.lm
x.fillStyle = "#2a3a30"
x:beginPath()
x:moveTo((-100), 0)
x:lineTo((-100), (-110))
x:quadraticCurveTo((-96), (-206), 0, (-206))
x:quadraticCurveTo(96, (-206), 100, (-110))
x:lineTo(100, 0)
fill(x)
x.fillStyle = "#050907"
x:beginPath()
x:moveTo((-82), 0)
x:lineTo((-82), (-104))
x:quadraticCurveTo((-78), (-186), 0, (-186))
x:quadraticCurveTo(78, (-186), 82, (-104))
x:lineTo(82, 0)
fill(x)
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
b("#4a3a28", ((-56) + (i * 8)), ((-6) - (i * 14)), (112 - (i * 16)), (5 - (i * 0.6)))
end
i = i + 1
end
end
l("#aab8b0", 4, (-44), 0, (-7), (-74))
l("#aab8b0", 4, 44, 0, 7, (-74))
b("#16201c", 56, (-150), 16, 40, 4)
o("#ff4a3a", 64, (-140), 5)
o("#1c3a28", 64, (-122), 5)
lm(64, (-140), 60, "#ff4a3a", 0.9)
o("#ffe9a0", (-10), (-84), 3)
o("#ffe9a0", 10, (-84), 3)
lm(0, (-84), 40, "#ffe9a0", 0.6)
end, transformer = function(_t63)
local b, l, o, p, x, lm
b = _t63.b
l = _t63.l
o = _t63.o
p = _t63.p
x = _t63.x
lm = _t63.lm
b("#4a6058", (-66), (-112), 132, 100, 5)
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
b("#34463e", ((-60) + (i * 16)), (-100), 7, 80)
end
i = i + 1
end
end
b("#24302a", (-72), (-14), 144, 14)
do
local _t64, _t65 = ITER(ARR({[0] = (-42), 0, (42)}, 3)), 0
while _t65 < _t64.n do
local a
a = _t64[_t65]
_t65 = _t65 + 1
do
do
local j
j = 0
while true do
if not LT(j, 5) then break end
do
b("#c87a4a", ((a - 11) + (MOD(j, 2) * 2)), ((-164) + (j * 11)), (22 - (MOD(j, 2) * 4)), 8, 3)
end
j = j + 1
end
end
b("#d8e0d8", (a - 2), (-182), 4, 20)
end
end
end
l("#a8ffe0", 2.4, (-42), (-184), (-30), (-196), (-22), (-180), (-10), (-198), 0, (-184))
lm((-20), (-190), 80, "#8affd0", 0.9)
p("#ffd23c", 0, (-88), 22, (-50), (-22), (-50))
p("#1a2018", 2, (-80), (-7), (-64), 0, (-64), (-4), (-54), 9, (-69), 1, (-69))
end, wheels = function(_t66)
local b, o, l, ring
b = _t66.b
o = _t66.o
l = _t66.l
ring = _t66.ring
l("#8a9890", 8, (-90), (-3), 90, (-3))
do
local _t67, _t68 = ITER(ARR({[0] = (-54), (44)}, 2)), 0
while _t68 < _t67.n do
local a
a = _t67[_t68]
_t68 = _t68 + 1
do
o("#3a4440", a, (-36), 34)
ring("#a8b8b0", a, (-36), 33, 5)
o("#6a7a72", a, (-36), 14)
o("#ffd23c", a, (-36), 5)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
o("#1a221e", (a + (Mcos((i * 1.047)) * 22)), ((-36) + (Msin((i * 1.047)) * 22)), 3.4)
end
i = i + 1
end
end
end
end
end
b("#7a8a82", (-42), (-42), 74, 12)
l("#ffb43c", 7, (-86), (-190), 86, (-190))
l("#5a6a62", 3, 0, (-190), 0, (-124))
b("#ffb43c", (-13), (-128), 26, 18, 3)
l("#c8d4cc", 4, 0, (-110), 8, (-98), 0, (-90), (-8), (-96))
end, drawers = function(_t69)
local b, o, l, lm
b = _t69.b
o = _t69.o
l = _t69.l
lm = _t69.lm
b("#dcecec", (-80), (-168), 160, 168, 2)
do
local j
j = 0
while true do
if not LT(j, 6) then break end
do
do
local i
i = 0
while true do
if not LT(i, 7) then break end
do
b((TN(MOD((i + j), 5)) and "#b8d0d2" or "#8fb4b8"), ((-76) + (i * 22)), ((-122) + (j * 20)), 20, 17)
o("#5a7a80", ((-66) + (i * 22)), ((-113) + (j * 20)), 2)
end
i = i + 1
end
end
end
j = j + 1
end
end
do
local i
i = 0
while true do
if not LT(i, 11) then break end
do
b((ARR({[0] = "#ff8a7a", "#7ac8e0", "#f4f0e0", ("#a8d08a")}, 4))[MOD(i, 4)], ((-74) + (i * 14)), ((-142) - (MOD(i, 3) * 4)), 9, (16 + (MOD(i, 3) * 4)), 2)
end
i = i + 1
end
end
b("#0f7a50", (-26), (-226), 52, 46, 4)
b("#eafff4", (-6), (-218), 12, 30)
b("#eafff4", (-15), (-209), 30, 12)
lm(0, (-203), 110, "#4affa8", 0.8)
end, skeleton = function(_t70)
local b, o, l, x
b = _t70.b
o = _t70.o
l = _t70.l
x = _t70.x
local c
l("#7a8a94", 3, 0, 0, 0, (-186))
b("#5a6a74", (-20), (-5), 40, 5, 2)
c = "#f0ecdc"
o(c, 0, (-164), 12, 14)
o("#1a2830", (-4), (-165), 3.2)
o("#1a2830", 4, (-165), 3.2)
b(c, (-6), (-152), 12, 6, 2)
l(c, 4, 0, (-146), 0, (-88))
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
x.strokeStyle = c
x.lineWidth = 3
x:beginPath()
x:ellipse(0, ((-134) + (i * 8)), (17 - (i * 1.4)), 5, 0, 0.2, (math.pi - 0.2))
x:stroke()
end
i = i + 1
end
end
o(c, 0, (-86), 15, 8)
l(c, 3.6, (-17), (-140), (-25), (-108), (-21), (-78))
l(c, 3.6, 17, (-140), 25, (-108), 21, (-78))
l(c, 4.4, (-8), (-82), (-10), (-46), (-8), (-10))
l(c, 4.4, 8, (-82), 10, (-46), 8, (-10))
b("#dfe9f0", 40, (-204), 52, 74, 2)
o("#e89a8a", 66, (-184), 8, 10)
b("#e89a8a", 57, (-172), 18, 34, 4)
l("#c0392b", 2, 66, (-168), 66, (-142))
end, gowns = function(k)
local b, l, o, lm
b = k.b
l = k.l
o = k.o
lm = k.lm
l("#9ab4bc", 5, (-72), (-140), 40, (-140))
do
local _t71, _t72 = ITER(ARR({[0] = (-52), (-18), (16)}, 3)), 0
while _t72 < _t71.n do
local a
a = _t71[_t72]
_t72 = _t72 + 1
do
_M.shirt(k, "#f2f8f8", a, (-138), 1.1)
k.p("#f2f8f8", (a - 11), (-90), (a + 11), (-90), (a + 14), (-58), (a - 14), (-58))
l("#b8ccd0", 1.4, a, (-134), a, (-60))
end
end
end
l("#3a4a54", 3, (-52), (-126), (-58), (-112), (-50), (-104))
o("#c8d4d8", (-50), (-102), 4)
l("#b8c8d0", 4, 66, 0, 66, (-170))
l("#b8c8d0", 3, 54, (-168), 78, (-168))
b("rgba(170,230,250,.8)", 70, (-164), 14, 30, 4)
l("#d8f0f8", 1.4, 77, (-134), 74, (-70), 60, (-40))
l("#b8c8d0", 4, 52, 0, 80, 0)
end, helipad = function(_t73)
local x, b, l, o, p, lm, t
x = _t73.x
b = _t73.b
l = _t73.l
o = _t73.o
p = _t73.p
lm = _t73.lm
t = _t73.t
x:save()
x:translate((-20), (-46))
b("#16222c", (-58), (-58), 116, 104, 4)
o("#e8f0f0", 0, (-6), 44)
o("#2a4658", 0, (-6), 38)
t("#fff", "H", 0, 16, 60)
x:restore()
lm((-20), (-52), 110, "#d8f4ff", 0.4)
l("#c8d4d8", 4, 62, 0, 62, (-190))
p("#ff5a3c", 62, (-190), 62, (-160), 84, (-164), 84, (-184))
p("#fff", 84, (-184), 84, (-164), 98, (-167), 98, (-180))
p("#ff5a3c", 98, (-180), 98, (-167), 112, (-170), 112, (-177))
o("#ff3b36", (-84), (-8), 5)
lm((-84), (-8), 50, "#ff3b36", 0.8)
end, oxygen = function(_t74)
local b, o, l, ring
b = _t74.b
o = _t74.o
l = _t74.l
ring = _t74.ring
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
local a, c
a = ((-76) + (i * 32))
c = (ARR({[0] = "#4aa88a", "#dfe9ea", "#4aa88a", "#5a8ad0", ("#4aa88a")}, 5))[i]
b(c, a, (-108), 26, 108, 10)
b("rgba(255,255,255,.35)", (a + 4), (-100), 5, 92, 3)
b("#8a979c", (a + 8), (-122), 10, 16, 2)
l("#c8402c", 4, (a + 5), (-124), (a + 21), (-124))
end
i = i + 1
end
end
b("#3a4a50", (-82), (-66), 166, 6)
b("#3a4a50", (-82), (-26), 166, 6)
o("#f4f8f8", 0, (-170), 20)
ring("#5a6a70", 0, (-170), 20, 4)
l("#c0301a", 3, 0, (-170), 11, (-181))
l("#8a979c", 5, 0, (-150), 0, (-124))
end, linen = function(_t75)
local x, b, o, l
x = _t75.x
b = _t75.b
o = _t75.o
l = _t75.l
b("#5a7a88", (-76), (-62), 96, 52, 4)
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
l("#7aa0b0", 2, ((-70) + (i * 20)), (-58), ((-70) + (i * 20)), (-14))
end
i = i + 1
end
end
o("#f4fafa", (-54), (-66), 20, 14)
o("#dfecee", (-26), (-72), 24, 17)
o("#f4fafa", 2, (-66), 18, 13)
o("#1a2428", (-62), (-6), 6)
o("#1a2428", 8, (-6), 6)
l("#8aa0a8", 3, (-90), (-168), 94, (-176))
do
local _t76, _t77 = ITER(ARR({[0] = ARR({[0] = (-74), (46)}, 2), ARR({[0] = (-22), (52)}, 2), (ARR({[0] = 38, (44)}, 2))}, 3)), 0
while _t77 < _t76.n do
local a, w_
local _t78 = _t76[_t77]
a = _t78[0]
w_ = _t78[1]
_t77 = _t77 + 1
do
x.fillStyle = "#eaf4f4"
x:beginPath()
x:moveTo(a, (-171))
x:lineTo((a + w_), (-173))
x:quadraticCurveTo(((a + w_) + 4), (-120), ((a + w_) - 3), ((-84) - (w_ * 0.4)))
x:quadraticCurveTo((a + (w_ / 2)), (-92), (a + 2), ((-86) - (w_ * 0.3)))
fill(x)
end
end
end
x.fillStyle = "rgba(150,30,40,.55)"
x:beginPath()
x:ellipse(6, (-128), 13, 9, 0.4, 0, _M.T6)
fill(x)
end, vials = function(_t79)
local b, o, l, lm
b = _t79.b
o = _t79.o
l = _t79.l
lm = _t79.lm
b("#8fb4bc", (-80), (-190), 160, 190, 3)
b("#142a34", (-74), (-184), 72, 178)
b("#142a34", 2, (-184), 72, 178)
do
local j
j = 0
while true do
if not LT(j, 5) then break end
do
b("#a8ccd4", (-74), ((-152) + (j * 34)), 148, 3)
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
local a, c
a = (((-68) + (i * 16)) + (LT(4, i) and 4 or 0))
c = (ARR({[0] = "#b6e36a", "#ff8d8d", "#7fd6e8", "#ffcf6a", ("#d8a8ff")}, 5))[MOD(((i * 3) + j), 5)]
b(c, a, ((-166) + (j * 34)), 9, 14, 2)
b("#e8f0f0", (a + 2), ((-171) + (j * 34)), 5, 5)
end
i = i + 1
end
end
end
j = j + 1
end
end
l("rgba(255,255,255,.4)", 3, (-60), (-30), (-20), (-170))
lm(0, (-110), 130, "#c8ffb0", 0.5)
end, caseboard = function(_t80)
local b, l, o, R, x
b = _t80.b
l = _t80.l
o = _t80.o
R = _t80.R
x = _t80.x
local P
b("#7a5636", (-88), (-212), 176, 120, 2)
b("#a87a4c", (-82), (-206), 164, 108)
P = ARR({[0] = ARR({[0] = (-58), ((-180))}, 2), ARR({[0] = (-10), ((-188))}, 2), ARR({[0] = 44, ((-176))}, 2), ARR({[0] = (-38), ((-132))}, 2), ARR({[0] = 16, ((-130))}, 2), (ARR({[0] = 60, ((-128))}, 2))}, 6)
do
local _t81 = ARR({}, 0)
PUSH(_t81, "#ff3b36")
PUSH(_t81, 1.8)
EXT(_t81, P[0])
EXT(_t81, P[4])
EXT(_t81, P[1])
EXT(_t81, P[3])
EXT(_t81, P[4])
EXT(_t81, P[2])
EXT(_t81, P[5])
l(UNPACK(_t81))
end
do
local _t82, _t83 = ITER(P), 0
while _t83 < _t82.n do
local a, y
local _t84 = _t82[_t83]
a = _t84[0]
y = _t84[1]
_t83 = _t83 + 1
do
b("#f0ead8", (a - 12), (y - 12), 24, 26)
b("#5a6a80", (a - 9), (y - 9), 18, 15)
o("#d8c0a8", a, (y - 2), 4.4)
o("#ff3b36", a, (y - 12), 2.6)
end
end
end
b("#24344c", (-70), (-46), 140, 7)
b("#182438", (-64), (-39), 50, 39)
b("#182438", 16, (-39), 50, 39)
b("#e8e0c8", (-40), (-52), 26, 6)
end, trophies = function(_t85)
local b, o, l, p, x, lm
b = _t85.b
o = _t85.o
l = _t85.l
p = _t85.p
x = _t85.x
lm = _t85.lm
local cup
b("#5a3a24", (-84), (-120), 168, 120, 2)
do
local _t86, _t87 = ITER(ARR({[0] = (-112), ((-60))}, 2)), 0
while _t87 < _t86.n do
local y
y = _t86[_t87]
_t87 = _t87 + 1
do
b("#22160e", (-78), y, 156, 46)
end
end
end
cup = function(a, y, s)
x.fillStyle = "#ffcf4a"
x:beginPath()
x:moveTo((a - (11 * s)), (y - (32 * s)))
x:lineTo((a + (11 * s)), (y - (32 * s)))
x:quadraticCurveTo((a + (9 * s)), (y - (14 * s)), (a + 2), (y - (12 * s)))
x:lineTo((a + 2), (y - 5))
x:lineTo((a + (8 * s)), y)
x:lineTo((a - (8 * s)), y)
x:lineTo((a - 2), (y - 5))
x:lineTo((a - 2), (y - (12 * s)))
x:quadraticCurveTo((a - (9 * s)), (y - (14 * s)), (a - (11 * s)), (y - (32 * s)))
fill(x)
end
cup((-56), (-68), 1)
cup((-10), (-68), 1.15)
cup(42, (-68), 0.9)
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
b("#e8eef8", ((-66) + (i * 48)), (-50), 32, 30, 2)
o("#3d86ff", ((-50) + (i * 48)), (-36), 8)
end
i = i + 1
end
end
lm(0, (-90), 90, "#ffe0a0", 0.4)
l("#c8a04a", 5, 62, (-120), 62, (-224))
p("#2a5ad0", 60, (-220), 6, (-214), 14, (-176), 60, (-170))
o("#ffcf4a", 34, (-196), 9)
end, helmets = function(_t88)
local b, o, l, x, lm
b = _t88.b
o = _t88.o
l = _t88.l
x = _t88.x
lm = _t88.lm
b("#2a3c5c", (-82), (-150), 164, 7)
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local a
a = ((-62) + (i * 41))
x.fillStyle = "#1c2a48"
x:beginPath()
x:arc(a, (-160), 17, math.pi, 0)
x:lineTo((a + 17), (-152))
x:lineTo((a - 17), (-152))
fill(x)
b("rgba(170,210,255,.8)", (a - 13), (-164), 26, 10, 3)
b("#7fa8ff", (a - 17), (-153), 34, 3)
end
i = i + 1
end
end
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
b("rgba(150,190,240,.45)", ((-78) + (i * 54)), (-118), 46, 104, 6)
b("#dfe8ff", ((-72) + (i * 54)), (-78), 34, 12)
b("#2a3c5c", ((-72) + (i * 54)), (-98), 34, 4)
end
i = i + 1
end
end
b("#141e34", 56, (-140), 26, 14)
end, searchlight = function(_t89)
local x, b, o, l, lm
x = _t89.x
b = _t89.b
o = _t89.o
l = _t89.l
lm = _t89.lm
local g
g = x:createLinearGradient((-10), (-120), (-150), (-260))
g:addColorStop(0, "rgba(200,225,255,.6)")
g:addColorStop(1, "rgba(200,225,255,0)")
x.fillStyle = g
x:beginPath()
x:moveTo((-6), (-134))
x:lineTo((-190), (-330))
x:lineTo((-110), (-360))
x:lineTo(18, (-148))
fill(x)
l("#5a6c90", 6, (-28), 0, 0, (-88), 28, 0)
b("#5a6c90", (-10), (-92), 20, 8)
x:save()
x:translate(4, (-112))
x:rotate((-0.72))
b("#2a3a5c", (-26), (-30), 52, 52, 8)
o("#f0f8ff", 0, (-30), 27, 10)
x:restore()
lm((-14), (-134), 110, "#cfe4ff", 0.9)
b("#ff3b46", 56, (-22), 14, 14, 3)
b("#3d86ff", 72, (-22), 14, 14, 3)
b("#1c2840", 52, (-8), 38, 8)
lm(63, (-15), 50, "#ff3b46", 0.7)
lm(79, (-15), 50, "#3d86ff", 0.7)
end, evidence = function(_t90)
local b, l, t, R, x
b = _t90.b
l = _t90.l
t = _t90.t
R = _t90.R
x = _t90.x
b("#101828", (-84), (-190), 168, 190)
do
local j
j = 0
while true do
if not LT(j, 4) then break end
do
b("#46587c", (-84), ((-146) + (j * 46)), 168, 5)
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local a, w_, hh
a = ((-78) + (i * 40))
w_ = 30
hh = (20 + MOD(((i * 7) + (j * 5)), 14))
b((ARR({[0] = "#c8a070", "#d8d0b8", "#8a9ab8", ("#b87a5a")}, 4))[MOD((i + j), 4)], a, (((-146) + (j * 46)) - hh), w_, hh)
b("#ffd23c", (a + 8), ((((-146) + (j * 46)) - hh) + 5), 14, 10)
t("#141414", S(((i + (j * 4)) + 1)), (a + 15), ((((-146) + (j * 46)) - hh) + 14), 10)
end
i = i + 1
end
end
end
j = j + 1
end
end
x.strokeStyle = "rgba(150,175,220,.4)"
x.lineWidth = 1.3
x:beginPath()
do
local i
i = (-84)
while true do
if not LT(i, 84) then break end
do
x:moveTo(i, (-190))
x:lineTo(i, 0)
end
i = (i + 13)
end
end
do
local y
y = (-190)
while true do
if not LT(y, 0) then break end
do
x:moveTo((-84), y)
x:lineTo(84, y)
end
y = (y + 13)
end
end
x:stroke()
b("#7fa8ff", 40, (-110), 10, 18, 2)
end, targets = function(_t91)
local b, o, l, x, lm, R
b = _t91.b
o = _t91.o
l = _t91.l
x = _t91.x
lm = _t91.lm
R = _t91.R
b("#26304a", (-90), (-212), 180, 7)
do
local _t92, _t93 = ITER(ARR({[0] = (-56), 0, (56)}, 3)), 0
while _t93 < _t92.n do
local a
a = _t92[_t93]
_t93 = _t93 + 1
do
l("#8a9ab8", 2, a, (-205), a, (-184))
b("#f0ece0", (a - 23), (-184), 46, 92, 1)
x.fillStyle = "#1a1e2c"
x:beginPath()
x:arc(a, (-160), 9, 0, _M.T6)
fill(x)
x:beginPath()
x:moveTo((a - 17), (-98))
x:quadraticCurveTo((a - 17), (-146), a, (-148))
x:quadraticCurveTo((a + 17), (-146), (a + 17), (-98))
fill(x)
do
local _t94, _t95 = ITER(ARR({[0] = ARR({[0] = 11, ("#f0ece0")}, 2), ARR({[0] = 7, ("#1a1e2c")}, 2), (ARR({[0] = 3, ("#ff3b36")}, 2))}, 3)), 0
while _t95 < _t94.n do
local r, c
local _t96 = _t94[_t95]
r = _t96[0]
c = _t96[1]
_t95 = _t95 + 1
do
o(c, a, (-122), r)
end
end
end
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
o("#8a5a3a", ((a - 14) + (R() * 28)), ((-172) + (R() * 66)), 2)
end
i = i + 1
end
end
end
end
end
lm(0, (-150), 120, "#e0ecff", 0.45)
do
local _t97, _t98 = ITER(ARR({[0] = (-82), (-28), 26, (78)}, 4)), 0
while _t98 < _t97.n do
local a
a = _t97[_t98]
_t98 = _t98 + 1
do
b("#33405e", a, (-64), 5, 64)
end
end
end
b("#4a5c84", (-84), (-46), 168, 7)
end, mirror = function(_t99)
local x, b, o, l, lm
x = _t99.x
b = _t99.b
o = _t99.o
l = _t99.l
lm = _t99.lm
local g
b("#3a4a6a", (-84), (-206), 168, 92, 2)
g = x:createLinearGradient((-78), (-200), 78, (-120))
g:addColorStop(0, "#16233c")
g:addColorStop(0.5, "#33507c")
g:addColorStop(1, "#101a2e")
x.fillStyle = g
x:fillRect((-78), (-200), 156, 80)
o("rgba(8,14,26,.7)", 26, (-166), 9, 11)
b("rgba(8,14,26,.7)", 12, (-156), 28, 36, 8)
l("rgba(220,235,255,.4)", 4, (-60), (-130), (-34), (-194))
b("#8a9ab8", (-44), (-46), 88, 6)
b("#4a5a78", (-4), (-40), 8, 40)
b("#4a5a78", (-70), (-30), 24, 5)
b("#4a5a78", (-72), (-58), 5, 58)
b("#4a5a78", 46, (-30), 24, 5)
b("#4a5a78", 67, (-58), 5, 58)
l("#141c2c", 2, 0, (-280), 0, (-104))
b("#ffd9a0", (-14), (-104), 28, 8, 3)
lm(0, (-98), 110, "#ffe0a8", 0.8)
o("#f4f0e0", 20, (-49), 11, 4)
end, servers = function(_t100)
local b, o, lm, R
b = _t100.b
o = _t100.o
lm = _t100.lm
R = _t100.R
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local a
a = ((-82) + (i * 56))
b("#1c0c12", a, (-198), 50, 198, 2)
b("#3a1a22", (a + 4), (-192), 42, 184)
do
local j
j = 0
while true do
if not LT(j, 10) then break end
do
b("#12070b", (a + 6), ((-188) + (j * 18)), 38, 14)
do
local q
q = 0
while true do
if not LT(q, 4) then break end
do
o((LT(R(), 0.5) and "#ff5a3c" or (LT(R(), 0.5) and "#ffc53d" or "#5a2a30")), ((a + 12) + (q * 7)), ((-181) + (j * 18)), 1.9)
end
q = q + 1
end
end
b("#6a3a40", (a + 38), ((-184) + (j * 18)), 4, 6)
end
j = j + 1
end
end
end
i = i + 1
end
end
lm(0, (-110), 130, "#ff5a3c", 0.5)
end, onair = function(_t101)
local b, o, l, t, lm, x
b = _t101.b
o = _t101.o
l = _t101.l
t = _t101.t
lm = _t101.lm
x = _t101.x
b("#1a0a0e", (-56), (-226), 112, 40, 4)
b("#ff2a20", (-51), (-221), 102, 30, 2)
t("#fff", "방송 중", 0, (-198), 23)
lm(0, (-206), 130, "#ff3b36", 1)
b("#3a1c26", (-82), (-52), 164, 10, 2)
b("#24101a", (-76), (-42), 152, 42)
do
local i
i = 0
while true do
if not LT(i, 11) then break end
do
b("#12080c", ((-72) + (i * 13)), (-74), 4, 22)
b((ARR({[0] = "#ff6a4a", "#ffc53d", ("#f0e0d8")}, 3))[MOD(i, 3)], ((-75) + (i * 13)), ((-70) + MOD((i * 5), 14)), 10, 5, 1)
end
i = i + 1
end
end
l("#c8b8b8", 3, 62, (-52), 50, (-106), 26, (-116))
b("#d8c8c8", 12, (-126), 18, 15, 6)
b("#12080c", (-58), (-108), 40, 28, 3)
l("#ffc53d", 2, (-54), (-94), (-46), (-100), (-40), (-86), (-32), (-102), (-22), (-92))
end, dish = function(_t102)
local x, b, o, l, p, lm
x = _t102.x
b = _t102.b
o = _t102.o
l = _t102.l
p = _t102.p
lm = _t102.lm
l("#a07078", 8, 0, 0, 0, (-84))
l("#a07078", 4, (-34), 0, 0, (-54), 34, 0)
x:save()
x:translate(0, (-124))
x:rotate((-0.55))
o("#8a5560", 0, 5, 72, 34)
o("#e0c4c0", 0, 0, 72, 30)
o("#b88a8a", 0, 4, 52, 19)
x:restore()
l("#f0dcd8", 3, (-26), (-142), (-36), (-196))
l("#f0dcd8", 3, 40, (-150), (-34), (-196))
o("#ff3b36", (-36), (-198), 6)
lm((-36), (-198), 60, "#ff3b36", 0.9)
end, telescope = function(_t103)
local x, b, o, l, lm
x = _t103.x
b = _t103.b
o = _t103.o
l = _t103.l
lm = _t103.lm
l("#7a4a48", 5, (-30), 0, 0, (-84), 30, 0)
l("#7a4a48", 5, 0, (-84), 0, (-6))
x:save()
x:translate(0, (-94))
x:rotate((-0.5))
b("#d8b070", (-44), (-11), 74, 22, 4)
b("#a87a40", 28, (-15), 34, 30, 4)
b("#5a3a30", (-60), (-6), 18, 12, 2)
o("#ffdcb0", 62, 0, 5, 14)
x:restore()
b("#f0e0c8", (-92), (-196), 58, 44, 1)
do
local i
i = 0
while true do
if not LT(i, 7) then break end
do
o("#3a1c26", ((-84) + MOD((i * 17), 44)), ((-188) + MOD((i * 11), 30)), 1.8)
end
i = i + 1
end
end
l("#ff5a3c", 1.5, (-80), (-186), (-62), (-170), (-44), (-178))
end, cans = function(_t104)
local b, l, R, o
b = _t104.b
l = _t104.l
R = _t104.R
o = _t104.o
do
local r
r = 0
while true do
if not LT(r, 4) then break end
do
do
local i
i = 0
while true do
if not LT(i, (5 - r)) then break end
do
local a, y
a = (((-76) + (r * 13)) + (i * 26))
y = ((-26) - (r * 27))
b("#c8b8a8", a, y, 23, 26, 3)
b((ARR({[0] = "#d8503a", "#e8b03c", ("#7a9a5a")}, 3))[MOD((i + r), 3)], a, (y + 6), 23, 14)
end
i = i + 1
end
end
end
r = r + 1
end
end
do
local j
j = 0
while true do
if not LT(j, 4) then break end
do
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local a, y
a = ((-70) + (i * 26))
y = ((-212) + (j * 20))
do
local q
q = 0
while true do
if not LT(q, 4) then break end
do
l("#f0d8c0", 1.8, (a + (q * 4)), y, ((a + (q * 4)) + 1), (y + 13))
end
q = q + 1
end
end
l("#ff6a4a", 1.8, (a - 3), (y + 11), (a + 16), (y + 2))
end
i = i + 1
end
end
end
j = j + 1
end
end
b("#8a6a50", 60, (-44), 26, 44, 3)
end, generator = function(_t105)
local b, o, l, ring, lm
b = _t105.b
o = _t105.o
l = _t105.l
ring = _t105.ring
lm = _t105.lm
b("#a83020", (-82), (-84), 124, 70, 6)
do
local i
i = 0
while true do
if not LT(i, 7) then break end
do
b("#5a1810", ((-72) + (i * 9)), (-72), 5, 46)
end
i = i + 1
end
end
b("#2a1210", 0, (-76), 36, 34, 3)
ring("#ffc53d", 18, (-59), 11, 3)
l("#ffc53d", 2, 18, (-59), 25, (-65))
b("#1a0c0c", (-88), (-14), 176, 14)
b("#4a2420", 42, (-72), 40, 52, 4)
ring("#8a5a50", 62, (-46), 15, 5)
l("#6a4a44", 10, (-56), (-84), (-56), (-150), (-30), (-160))
o("rgba(200,180,170,.35)", (-10), (-174), 20, 13)
o("rgba(200,180,170,.25)", 14, (-194), 26, 16)
lm(18, (-59), 70, "#ffb03c", 0.6)
b("#c84a2c", 56, (-98), 24, 24, 2)
end, drums = function(_t106)
local b, o, ring, l
b = _t106.b
o = _t106.o
ring = _t106.ring
l = _t106.l
local d
d = function(a, y, r)
o("#8a5a38", a, y, r)
ring("#c08a58", a, y, (r - 3), 4)
do
local i
i = 1
while true do
if not LT(i, 4) then break end
do
ring("#1c1216", a, y, (r * (0.28 + (i * 0.13))), 4)
end
i = i + 1
end
end
o("#5a3820", a, y, (r * 0.26))
o("#1c1010", a, y, (r * 0.1))
end
d((-42), (-44), 44)
d(44, (-36), 36)
d(8, (-104), 32)
l("#1c1216", 5, 70, (-14), 84, (-4), 96, (-3))
b("#3a5a80", 58, (-96), 34, 24, 3)
b("#4a6a94", 56, (-102), 38, 9, 3)
end, cables = function(_t107)
local x, b, l, o, lm, R
x = _t107.x
b = _t107.b
l = _t107.l
o = _t107.o
lm = _t107.lm
R = _t107.R
b("#2a141a", (-84), (-200), 168, 116, 3)
b("#4a2830", (-78), (-194), 156, 104)
do
local i
i = 0
while true do
if not LT(i, 12) then break end
do
local c, a
c = (ARR({[0] = "#ff5a3c", "#ffc53d", "#5ac8e8", "#e8e0d8", ("#7ad08a")}, 5))[MOD(i, 5)]
a = ((-70) + (i * 12.6))
o("#12070b", a, ((-178) + (MOD(i, 3) * 14)), 4)
x.strokeStyle = c
x.lineWidth = 3.4
x:beginPath()
x:moveTo(a, ((-178) + (MOD(i, 3) * 14)))
x:bezierCurveTo((a + (TN(MOD(i, 2)) and 26 or (-26))), (-120), ((-a) * 0.6), (-70), (((-a) * 0.4) + (MOD(i, 4) * 6)), 0)
x:stroke()
end
i = i + 1
end
end
lm(30, (-120), 70, "#ffc53d", 0.5)
end, furnace = 0, gunrack = function(_t108)
local b, l, o, lm, x
b = _t108.b
l = _t108.l
o = _t108.o
lm = _t108.lm
x = _t108.x
b("#3a2a1c", (-92), (-182), 184, 118, 2)
do
local j
j = 0
while true do
if not LT(j, 3) then break end
do
local y
y = ((-160) + (j * 36))
b("#6a4a2c", (-84), (y + 9), 168, 4)
b("#22262a", (-70), (y - 3), 96, 5, 1)
b("#8a5a2c", 14, (y - 5), 48, 13, 4)
b("#14181a", (-24), (y + 2), 14, 11, 2)
b("#4a5258", (-74), (y - 4), 8, 7)
end
j = j + 1
end
end
lm(0, (-120), 130, "#ffd48a", 0.7)
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
b("#5a6a40", ((-80) + (i * 54)), (-30), 48, 30, 2)
b("#d8c88a", ((-68) + (i * 54)), (-20), 24, 9)
end
i = i + 1
end
end
end, cot = function(_t109)
local b, o, l, lm
b = _t109.b
o = _t109.o
l = _t109.l
lm = _t109.lm
b("#5a7078", (-86), (-34), 104, 5)
b("#e8f2f2", (-84), (-44), 100, 11, 4)
b("#fff", (-82), (-50), 26, 9, 4)
b("#a83038", (-30), (-45), 26, 8)
do
local _t110, _t111 = ITER(ARR({[0] = (-78), (8)}, 2)), 0
while _t111 < _t110.n do
local a
a = _t110[_t111]
_t111 = _t111 + 1
do
b("#5a7078", a, (-30), 5, 30)
end
end
end
b("#f4fafa", 38, (-112), 50, 112, 3)
b("#1f9a5a", 57, (-98), 12, 32)
b("#1f9a5a", 47, (-88), 32, 12)
lm(62, (-84), 90, "#a8ffd0", 0.4)
l("#141c20", 2, (-30), (-240), (-30), (-150))
b("#fff4d8", (-44), (-150), 28, 7, 3)
lm((-30), (-146), 120, "#fff0c8", 0.8)
end, vault = function(_t112)
local b, o, l, ring, lm
b = _t112.b
o = _t112.o
l = _t112.l
ring = _t112.ring
lm = _t112.lm
b("#4a5058", (-86), (-190), 172, 190, 6)
b("#2a2f36", (-76), (-180), 152, 172, 4)
o("#6a727c", 0, (-96), 66)
ring("#a8b0b8", 0, (-96), 62, 5)
ring("#3a4048", 0, (-96), 42, 4)
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
o("#d0d6dc", (Mcos((i * 0.785)) * 54), ((-96) + (Msin((i * 0.785)) * 54)), 4.4)
end
i = i + 1
end
end
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
l("#ffcf4a", 6, 0, (-96), (Mcos(((i * 1.571) + 0.5)) * 30), ((-96) + (Msin(((i * 1.571) + 0.5)) * 30)))
end
i = i + 1
end
end
o("#ffcf4a", 0, (-96), 9)
l("#ff3b36", 2, (-110), (-34), 110, (-30))
l("#ff3b36", 2, (-110), (-14), 110, (-20))
lm(0, (-26), 110, "#ff3b36", 0.7)
end, camp = function(_t113)
local x, b, o, l, p, lm
x = _t113.x
b = _t113.b
o = _t113.o
l = _t113.l
p = _t113.p
lm = _t113.lm
p("#3a5a4a", (-92), 0, (-44), (-92), 6, 0)
p("#122019", (-56), 0, (-44), (-70), (-28), 0)
l("#8ab09a", 3, (-44), (-92), (-44), (-104))
l("#c8b89a", 1.6, (-44), (-104), 96, (-128))
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
b("#f0e4cc", (10 + (i * 21)), ((-120) - (i * 3)), 16, 20)
b((ARR({[0] = "#8fb0c0", "#c08f8f", "#a8b890", ("#c0a878")}, 4))[i], (12 + (i * 21)), ((-118) - (i * 3)), 12, 12)
end
i = i + 1
end
end
do
local _t114, _t115 = ITER(ARR({[0] = ARR({[0] = 24, (16)}, 2), ARR({[0] = 34, (24)}, 2), (ARR({[0] = 44, (12)}, 2))}, 3)), 0
while _t115 < _t114.n do
local a, h
local _t116 = _t114[_t115]
a = _t116[0]
h = _t116[1]
_t115 = _t115 + 1
do
b("#f0e8d0", a, (-h), 7, h, 2)
o("#ffd87a", (a + 3.5), ((-h) - 5), 3, 6)
end
end
end
lm(38, (-26), 130, "#ffc870", 1)
b("#7a4a34", 62, (-20), 30, 20, 3)
o("#d8c8a8", 76, (-22), 12, 5)
end}, _K[3]))
_M.HERO.furnace = nil
root.GK = _M.L
return _M
