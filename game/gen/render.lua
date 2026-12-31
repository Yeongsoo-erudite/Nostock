-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"alley", "mart", "hospital", "police", "tower", "pier", "span", "flats", "school"}),
KEYS({"x", "y", "w", "c", "k"}),
KEYS({"x", "y", "w", "c", "k", "f"}),
KEYS({"id", "tag", "every", "ink", "r", "sh"}),
KEYS({"event", "vault", "relay"}),
KEYS({"id", "tag", "every", "ink", "r", "rim", "sh"}),
KEYS({"c", "vx", "vy", "g", "r", "life"}),
KEYS({"hajun", "soyul", "taesik", "dongsu", "okja", "minjae"}),
KEYS({"ph", "run", "t", "wep", "ready"}),
KEYS({"c", "q"}),
KEYS({"ink", "r", "rim", "rx", "sh", "id", "tag", "every"}),
KEYS({"w"}),
KEYS({"g"}),
KEYS({"two"}),
KEYS({"s", "hard"}),
KEYS({"mv", "w", "a", "rx"}),
KEYS({"ph", "run", "t", "wep"}),
KEYS({"ink", "r", "rim", "sh"}),
KEYS({"c", "vx", "vy", "r"}),
KEYS({"x", "y", "vx", "vy", "g", "t", "life", "r", "c"}),
KEYS({"x", "y", "s", "c", "sz", "t", "id"}),
KEYS({"coat", "coat2", "pants", "skin", "hair"}),
KEYS({"ph", "run", "atk", "t", "wep"}),
KEYS({"gr", "ink", "ink2", "r", "rim", "rx", "sh", "flash", "id", "tag", "every"}),
KEYS({"swipe", "slam", "charge", "leap", "needle"}),
KEYS({"ink", "r", "rim", "ra", "rx", "sh0", "sh", "ghost", "gdx", "flash", "fc", "id", "tag", "every"}),
KEYS({"ph", "run", "air", "job", "job2", "atk", "dodge", "use", "search", "gun", "hurt", "rec", "ready", "mem", "wep", "t"}),
KEYS({"day", "sky", "far", "mid", "wall", "ground", "edge", "lit", "acc", "acc2", "fog", "rim", "sh", "open", "wx"}),
KEYS({"sky", "far", "mid", "wall", "ground", "edge", "lit", "acc", "acc2", "fog", "rim", "sh", "open", "wx"}),
KEYS({"alley", "mart", "metro", "hospital", "police", "tower", "span", "flats", "school", "tunnel", "pier"}),
KEYS({"wall", "ground", "open", "wx"}),
KEYS({"dim", "wall", "ground", "open", "wx"}),
KEYS({"store", "home", "boiler", "office", "depot"}),
KEYS({"alley", "mart", "metro", "hospital", "police", "tower", "tunnel", "pier", "span", "flats", "school"}),
KEYS({"open", "zone", "ground", "sky"}),
KEYS({"zone", "day", "wall", "ground", "edge", "acc", "acc2", "lit", "fog", "rim", "sky"}),
KEYS({"T"}),
KEYS({"x", "y"}),
KEYS({"t", "d"}),
KEYS({"id", "tiles", "layers", "decal"}),
KEYS({"span", "flats", "school", "tunnel", "pier", "alley", "mart", "metro", "hospital", "police", "tower"}),
KEYS({"mart", "metro", "hospital", "police", "tower"}),
KEYS({"store", "home", "roof", "boiler", "office", "depot"}),
KEYS({"tunnel", "pier"}),
KEYS({"span", "flats", "school"}),
KEYS({"guard", "haste", "drain", "chain", "refund", "burn", "echo"}),
KEYS({"melee", "gun"}),
KEYS({"hardhat", "gasmask", "goggles", "beanie", "jacket", "vest", "padding", "raincoat", "work", "leather", "tactical", "rubber", "cargo", "knee", "denim", "boots", "sneakers", "hiking", "soft", "watch", "photo", "lighter", "coin", "whistle"}),
KEYS({"scoot", "courier", "halfg", "tights", "aircush", "invoice", "rescue", "medcoat", "latex", "resq", "duty", "steth", "weld", "plate", "iron", "chaps", "steelt", "tape"}),
KEYS({"hajun", "soyul", "taesik"}),
KEYS({"watch", "photo", "lighter", "coin", "whistle", "gasmask"}),
KEYS({"k", "a", "b", "c", "r", "hi"}),
KEYS({"gasmask", "raincoat", "tactical", "hardhat", "goggles", "vest", "padding", "knee"}),
KEYS({"w", "pt", "back", "wr", "wx"}),
KEYS({"h", "w", "l", "p", "f", "r", "t", "g"}),
KEYS({"one", "two", "knife"}),
KEYS({"h", "w", "l", "p", "f", "r", "t"}),
KEYS({"one1", "one2", "two1", "two2", "chop", "drive", "bash", "stab", "lunge", "cut1", "cut2"}),
KEYS({"slice", "ax1", "ham1", "ham2", "smash"}),
KEYS({"crowbar", "machete", "bat", "axe", "hammer", "knife"}),
KEYS({"bat", "axe", "hammer", "crowbar", "machete"}),
KEYS({"crowbar", "bat", "knife", "axe", "hammer", "machete"}),
KEYS({"v", "s", "k"}),
KEYS({"manager", "butcher", "driver", "nurse", "captain", "chorus"}),
KEYS({"sump", "skipper", "navigator"}),
KEYS({"janitor", "lunch"}),
KEYS({"patient"}),
KEYS({"b", "type", "h", "w", "id", "vx", "walkT", "st", "aware", "t", "tot", "charm", "stagger", "boss"}),
KEYS({"ink", "r", "rim", "sh", "gr"}),
KEYS({"b", "h", "w", "id", "vx", "walkT", "st", "atk", "t", "tot", "aware", "stagger", "run"}),
KEYS({"t", "life"}),
KEYS({"k", "x", "y", "d", "c", "life", "pl"}),
KEYS({"k", "x", "y", "d", "life", "x0"}),
KEYS({"k", "mv", "n", "fin", "d", "t", "life", "pl", "x", "y", "go"}),
KEYS({"k", "x", "y", "d", "c", "life", "pl", "fast"}),
KEYS({"k", "x", "x2", "y", "d", "life", "c"}),
KEYS({"k", "x", "y", "d", "r", "life"}),
KEYS({"k", "x", "y", "life", "r", "c"}),
KEYS({"c", "vx", "vy", "r", "life"}),
KEYS({"k", "x", "y", "r", "c", "life"}),
KEYS({"k", "x", "y", "x2", "y2", "life"}),
KEYS({"k", "x", "y", "d", "life", "r"}),
KEYS({"k", "x", "y", "r", "life", "c"}),
KEYS({"k", "x", "y", "d", "a", "life", "r"}),
KEYS({"k", "x", "y", "d", "life", "r", "c"}),
KEYS({"c", "vx", "vy", "r", "g", "life"}),
KEYS({"c", "vy", "g"}),
KEYS({"t", "n", "s", "k", "p"}),
KEYS({"k", "x", "y", "d", "a", "life", "r", "c"}),
KEYS({"k", "x", "y", "life"}),
KEYS({"c", "vx", "vy", "g", "life"}),
KEYS({"cd"}),
KEYS({"c", "vy", "r"}),
KEYS({"k", "x", "y", "r", "life"}),
KEYS({"c", "vx", "vy", "life"}),
KEYS({"parcel", "rubble", "chain"}),
KEYS({"k", "x", "y", "r", "life", "gas"}),
KEYS({"c", "vx", "vy", "g", "r"}),
KEYS({"c", "vx", "vy", "g"}),
KEYS({"k", "x", "y", "r", "c", "life", "a"}),
KEYS({"c", "vy"}),
KEYS({"c"}),
KEYS({"k", "life", "pl", "c"}),
KEYS({"c", "vx", "vy", "g", "life", "r"}),
KEYS({"k", "life", "pl", "lv"}),
KEYS({"c", "g"}),
KEYS({"k", "life", "pl"}),
KEYS({"k", "x", "y", "l", "life"}),
KEYS({"c", "vy", "vx", "r"}),
KEYS({"c", "vx", "g", "r"}),
KEYS({"k", "x", "y", "d", "len", "life"}),
KEYS({"c", "r"}),
KEYS({"c", "g", "life"}),
KEYS({"k", "x", "y", "d", "life", "len"}),
KEYS({"x", "r"}),
KEYS({"x", "y", "h"}),
KEYS({"gun", "gunA"}),
KEYS({"ready", "wep"}),
KEYS({"b", "type", "h", "w", "id", "vx", "walkT", "st", "aware", "t", "tot", "charm", "stagger"}),
KEYS({"combo", "lunge", "dodge", "upper", "air", "dive", "bowl", "exe", "sneak", "open"}),
KEYS({"ph", "run"}),
KEYS({"x", "y", "r", "st", "d"}),
KEYS({"b", "type", "h", "w", "id", "vx", "walkT", "st", "atk", "aware", "t", "tot", "charm", "stagger", "boss", "phase"}),
KEYS({"r", "rim", "sh"}),
KEYS({"look"}),
KEYS({"base", "slot", "id", "rar"}),
KEYS({"run", "wep"}),
KEYS({"ready"}),
KEYS({"run", "ph"}),
KEYS({"skin", "coat", "hair"}),
KEYS({"k", "w", "r", "R", "o", "y", "Y", "g", "G", "b", "B", "n", "N", "p", "P", "s", "S", "c", "m", "M"}),
KEYS({"ramen", "kimchi", "ham", "egg", "rice", "tuna", "coffee", "choco", "milk", "mre", "lettuce"}),
KEYS({"ph", "run", "wep", "ready"}),
KEYS({"farm", "rain", "radio"}),
KEYS({"bed", "clinic", "kitchen", "bench", "door", "home"}),
KEYS({"w", "pt", "pack", "build", "scarf"}),
KEYS({"head", "armor", "hands", "legs", "feet", "charm"}),
KEYS({"b", "h", "w", "id", "vx", "walkT", "st", "aware", "t", "tot"}),
KEYS({"ink", "r", "rim", "rx", "sh"}),
KEYS({"r", "rim", "rx", "sh", "sh0"}),
KEYS({"pistol", "glock", "deagle", "shotgun", "crossbow", "nailgun", "mp5", "k1a", "k2", "m4", "ak47", "benelli", "k14", "k3", "m79"}),
KEYS({"ph", "run", "t", "wep", "job", "job2", "atk"}),
KEYS({"rim"})
}
_M.shade = function(hex, k)
local m, v
m = _M.shC[hex]
if (not T(m)) then
do
_M.shC[hex] = OBJ({}, nil)
local _t1 = _M.shC[hex]
m = _t1
end
end
v = m[k]
if T(v) then
do
return v
end
end
do
_M.shN = _M.shN + 1
local _t2 = _M.shN
if (_t2 > 6000) then
_M.shC = OBJ({}, nil)
_M.shN = 0
do
_M.shC[hex] = OBJ({}, nil)
local _t3 = _M.shC[hex]
m = _t3
end
end
end
do
m[k] = _M.shade0(hex, k)
local _t4 = m[k]
return _t4
end
end
_M.shade0 = function(hex, k)
local n, f
n = parseInt(slice(hex, 1), 16)
f = function(v)
return Mmax(0, Mmin(255, Mround((LT(k, 0) and (v * (1 + k)) or (v + ((255 - v) * k))))))
end
do
return ("rgb(" .. S(f(SAR(n, 16))) .. "," .. S(f(BAND(SAR(n, 8), 255))) .. "," .. S(f(BAND(n, 255))) .. ")")
end
end
_M.mk = function(w_, h)
local c, x
c = G_document.createElement("canvas")
c.width = Mceil(((w_ * _M.S_) * _M.dpr))
c.height = Mceil(((h * _M.S_) * _M.dpr))
x = c:getContext("2d")
x:scale((_M.S_ * _M.dpr), (_M.S_ * _M.dpr))
do
return ARR({[0] = c, (x)}, 2)
end
end
_M.rr = function(c, x, y, w_, h, r)
c:beginPath()
c:roundRect(x, y, w_, h, r)
end
_M.skyline = function(depth)
local key, w_, h, c, x, R, col, px, m
key = ("sky" .. S(depth))
if T(_M.layers[key]) then
do
return _M.layers[key]
end
end
w_ = 1400
h = 420
do
local _t5 = _M.mk(w_, h)
c = _t5[0]
x = _t5[1]
end
R = _M.E.rng((((_M.zi * 91) + (depth * 7)) + 3))
do
local _t6
if T(depth) then
_t6 = _M.th.mid
else
_t6 = _M.th.far
end
col = _t6
end
px = (-20)
while true do
if not LT(px, w_) then break end
do
local bw, bh, bx, by
bw = (44 + (R() * 96))
bh = ((T(depth) and 120 or 200) + (R() * (T(depth) and 130 or 200)))
bx = px
by = (h - bh)
x.fillStyle = _M.shade(col, ((R() - 0.5) * 0.12))
x:beginPath()
x:moveTo(bx, h)
x:lineTo(bx, by)
if LT(R(), 0.26) then
x:lineTo((bx + (bw * 0.3)), (by - 12))
x:lineTo((bx + (bw * 0.45)), (by + 16))
x:lineTo((bx + (bw * 0.7)), (by + 4))
x:lineTo((bx + bw), (by + 34))
else
x:lineTo(bx, by)
if LT(R(), 0.4) then
x:lineTo((bx + (bw * 0.2)), by)
x:lineTo((bx + (bw * 0.2)), (by - 18))
x:lineTo((bx + (bw * 0.7)), (by - 18))
x:lineTo((bx + (bw * 0.7)), by)
end
x:lineTo((bx + bw), by)
end
x:lineTo((bx + bw), h)
fill(x)
if LT(R(), 0.4) then
x:fillRect((bx + (bw * 0.5)), (by - 34), 2.4, 36)
x:fillRect(((bx + (bw * 0.5)) - 8), (by - 26), 18, 2)
if LT(R(), 0.6) then
x.fillStyle = "#ff3b36"
x:fillRect(((bx + (bw * 0.5)) - 1.4), (by - 38), 5, 5)
end
end
if LT(R(), 0.3) then
x.fillStyle = _M.shade(col, (-0.3))
x:fillRect((bx + 6), (by - 20), 20, 16)
x:fillRect((bx + 8), (by - 5), 3, 6)
x:fillRect((bx + 21), (by - 5), 3, 6)
end
do
local yy
yy = (by + 26)
while true do
if not LT(yy, (h - 14)) then break end
do
do
local xx
xx = (bx + 7)
while true do
if not LT(xx, ((bx + bw) - 9)) then break end
do
local z
z = R()
if LT(z, 0.055) then
do
local _t7
if LT(z, 0.02) then
_t7 = _M.th.acc
else
_t7 = _M.th.lit
end
x.fillStyle = _t7
end
x.globalAlpha = 0.9
x:fillRect(xx, yy, 5.5, 7.5)
x.globalAlpha = 1
else
if LT(z, 0.42) then
x.fillStyle = "rgba(0,0,0,.24)"
x:fillRect(xx, yy, 5, 7)
end
end
end
xx = (xx + 12)
end
end
end
yy = (yy + 15)
end
end
if (T(depth) and LT(R(), 0.34)) then
local nc, nh
do
local _t8
if LT(R(), 0.5) then
_t8 = _M.th.acc
else
_t8 = _M.th.acc2
end
nc = _t8
end
nh = (46 + (R() * 50))
x:save()
x.shadowColor = nc
x.shadowBlur = ((16 * _M.S_) * _M.dpr)
x.fillStyle = nc
x:fillRect(((bx + bw) - 12), (by + 24), 9, nh)
x.fillStyle = "rgba(0,0,0,.55)"
do
local k
k = 6
while true do
if not LT(k, (nh - 6)) then break end
do
x:fillRect(((bx + bw) - 10.5), ((by + 24) + k), 6, 6)
end
k = (k + 11)
end
end
x:restore()
end
px = (px + (bw + (LT(R(), 0.3) and 16 or 0)))
end
end
x.globalCompositeOperation = "source-atop"
m = x:createLinearGradient(0, (h * 0.25), 0, h)
m:addColorStop(0, ("rgba(" .. S(_M.th.fog) .. ",0)"))
m:addColorStop(1, ("rgba(" .. S(_M.th.fog) .. "," .. S((T(depth) and 0.3 or 0.55)) .. ")"))
x.fillStyle = m
x:fillRect(0, 0, w_, h)
_M.K2.blur(c, ((T(depth) and 2.4 or 5) * Mmax(1, ((_M.S_ * _M.dpr) * 0.8))))
do
_M.layers[key] = c
local _t9 = _M.layers[key]
return _t9
end
end
_M.front = function()
local w_, h, c, x, R, fc
if T(_M.fgc) then
do
return _M.fgc
end
end
w_ = 1500
h = 110
do
local _t10 = _M.mk(w_, h)
c = _t10[0]
x = _t10[1]
end
R = _M.E.rng(((_M.zi * 53) + 9))
fc = _M.shade(_M.th.ground, (-0.72))
x.fillStyle = fc
x.strokeStyle = fc
x.lineCap = "round"
x:fillRect(0, (h - 10), w_, 10)
do
local px
px = 20
while true do
if not LT(px, (w_ - 130)) then break end
do
local z
z = R()
if LT(z, 0.24) then
x.lineWidth = 6
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
x:beginPath()
x:moveTo((px + (k * 34)), h)
x:lineTo(((px + (k * 34)) + 4), (30 + (R() * 14)))
x:stroke()
end
k = k + 1
end
end
x.lineWidth = 2.6
do
local _t11, _t12 = ITER(ARR({[0] = 44, 62, (82)}, 3)), 0
while _t12 < _t11.n do
local y
y = _t11[_t12]
_t12 = _t12 + 1
do
x:beginPath()
x:moveTo(px, y)
x:quadraticCurveTo((px + 52), (y + 10), (px + 106), (y - 3))
x:stroke()
end
end
end
px = (px + 160)
else
if LT(z, 0.46) then
x:beginPath()
x:moveTo(px, h)
do
local k
k = 0
while true do
if not LE(k, 8) then break end
do
x:lineTo((px + (k * 15)), (((h - 18) - (Msin(((k / 8) * math.pi)) * 34)) - (R() * 16)))
end
k = k + 1
end
end
x:lineTo((px + 122), h)
fill(x)
px = (px + 170)
else
if LT(z, 0.66) then
x.lineWidth = 3.4
do
local k
k = 0
while true do
if not LT(k, 12) then break end
do
x:beginPath()
x:moveTo((px + (k * 6)), h)
x:quadraticCurveTo(((px + (k * 6)) + ((R() - 0.5) * 10)), (h - 34), ((px + (k * 6)) + ((R() - 0.5) * 46)), ((h - 48) - (R() * 34)))
x:stroke()
end
k = k + 1
end
end
px = (px + 130)
else
if LT(z, 0.8) then
_M.rr(x, px, (h - 66), 46, 70, 6)
fill(x)
x:fillRect((px - 3), (h - 48), 52, 5)
x:fillRect((px - 3), (h - 26), 52, 5)
px = (px + 110)
else
x:beginPath()
x:moveTo((px + 8), h)
x:lineTo((px + 24), (h - 62))
x:lineTo((px + 34), (h - 62))
x:lineTo((px + 50), h)
fill(x)
x:fillRect(px, (h - 8), 58, 8)
px = (px + 130)
end
end
end
end
end
end
end
do
_M.fgc = c
local _t13 = _M.fgc
return _t13
end
end
_M.view = function(x, X, Y, w_, h, R)
local z, C, s, B
z = _M.th.zone
C = (OBJ({alley = ARR({[0] = "#5ab4ec", ("#e4f2e0")}, 2), mart = ARR({[0] = "#6cbce8", ("#d8f0ea")}, 2), hospital = ARR({[0] = "#7cc0e8", ("#f0f6f4")}, 2), police = ARR({[0] = "#8fa8c4", ("#d8e2ea")}, 2), tower = ARR({[0] = "#6a4a90", ("#ffb870")}, 2), pier = ARR({[0] = "#7fa6bc", ("#e6ded0")}, 2), span = ARR({[0] = "#8a7a90", ("#f0b884")}, 2), flats = ARR({[0] = "#8fa4b4", ("#e8dcc4")}, 2), school = ARR({[0] = "#8fbcd0", ("#eee8cc")}, 2)}, _K[1]))[z]
if ((z == "metro") or (z == "tunnel")) then
x.fillStyle = "#cfdcc0"
x:fillRect((X - 6), (Y - 6), (w_ + 12), (h + 12))
x.strokeStyle = "rgba(60,80,40,.4)"
x.lineWidth = 1.4
x:beginPath()
do
local k
k = 0
while true do
if not LE(k, (w_ + 12)) then break end
do
x:moveTo(((X - 6) + k), (Y - 6))
x:lineTo(((X - 6) + k), ((Y + h) + 6))
end
k = (k + 14)
end
end
do
local k
k = 0
while true do
if not LE(k, (h + 12)) then break end
do
x:moveTo((X - 6), ((Y - 6) + k))
x:lineTo(((X + w_) + 6), ((Y - 6) + k))
end
k = (k + 14)
end
end
x:stroke()
x.fillStyle = "#ffd23c"
x:fillRect((X - 6), (Y + (h * 0.42)), (w_ + 12), 17)
x.fillStyle = "#1c2a18"
x.font = "15px \"Black Han Sans\", sans-serif"
x.textAlign = "center"
x:fillText("나가는 곳 →", (X + (w_ / 2)), ((Y + (h * 0.42)) + 14), w_)
x.textAlign = "left"
do return end
end
x.fillStyle = "#120c18"
x:fillRect((X - 6), (Y - 6), (w_ + 12), (h + 12))
s = x:createLinearGradient(0, Y, 0, (Y + h))
s:addColorStop(0, C[0])
s:addColorStop(1, C[1])
x.fillStyle = s
x:fillRect(X, Y, w_, h)
x:save()
x:beginPath()
x:rect(X, Y, w_, h)
x:clip()
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect((X + a), (Y + b), ww, hh)
end
if (z == "mart") then
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
B("#0a1416", (w_ * (0.16 + (k * 0.32))), (h * 0.3), 3, h)
B("#eafff4", ((w_ * (0.16 + (k * 0.32))) - 8), (h * 0.3), 19, 4)
end
k = k + 1
end
end
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
B("#0c1a1c", (6 + ((k * w_) * 0.34)), (h * 0.78), (w_ * 0.26), (h * 0.16))
B("#0c1a1c", (12 + ((k * w_) * 0.34)), (h * 0.68), (w_ * 0.16), (h * 0.12))
end
k = k + 1
end
end
else
if (z == "hospital") then
B("#2a4256", (w_ * 0.5), (h * 0.24), (w_ * 0.5), h)
B("#2fd08a", (w_ * 0.68), (h * 0.36), (w_ * 0.06), (h * 0.26))
B("#2fd08a", (w_ * 0.62), (h * 0.45), (w_ * 0.18), (h * 0.08))
x.fillStyle = "rgba(235,250,252,.82)"
do
local k
k = 0
while true do
if not LT(k, (h * 0.4)) then break end
do
x:fillRect(X, (Y + k), w_, 4.4)
end
k = (k + 7)
end
end
else
if (z == "police") then
B("#6f86a0", 0, (h * 0.72), (w_ * 0.45), h)
B("#6f86a0", (w_ * 0.55), (h * 0.6), w_, h)
x.fillStyle = "#5a6c94"
do
local k
k = 8
while true do
if not LT(k, w_) then break end
do
x:fillRect((X + k), Y, 5, h)
end
k = (k + 15)
end
end
x:fillRect(X, (Y + (h * 0.5)), w_, 5)
else
if (z == "tower") then
do
local k
k = 0
while true do
if not LT(k, 9) then break end
do
B((TN(MOD(k, 2)) and "#7a4a68" or "#8c5670"), ((k * w_) * 0.12), (h * (0.74 + (MOD((k * 7), 5) * 0.03))), (w_ * 0.11), h)
end
k = k + 1
end
end
do
local k
k = 0
while true do
if not LT(k, 9) then break end
do
B("#ffb48a", (5 + MOD((k * 37), (w_ - 8))), (h * (0.8 + (MOD(k, 4) * 0.04))), 2.4, 2.4)
end
k = k + 1
end
end
x.fillStyle = "rgba(255,200,180,.25)"
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
x:beginPath()
x:ellipse((X + (w_ * (0.2 + (k * 0.3)))), (Y + (h * (0.32 + (MOD(k, 2) * 0.16)))), (w_ * 0.22), (h * 0.05), 0, 0, _M.TAU)
fill(x)
end
k = k + 1
end
end
else
do
local k
k = 0
while true do
if not LT(k, 6) then break end
do
B("#7e9fb4", ((k * w_) * 0.18), (h * (0.55 + (MOD((k * 5), 4) * 0.08))), (w_ * 0.17), h)
end
k = k + 1
end
end
B("#ffd08a", (w_ * 0.24), (h * 0.72), 4, 5)
B("#ffd08a", (w_ * 0.62), (h * 0.78), 4, 5)
end
end
end
end
x:restore()
x.strokeStyle = "#120c18"
x.lineWidth = 4
x:beginPath()
if (z ~= "tower") then
x:moveTo((X + (w_ / 2)), Y)
x:lineTo((X + (w_ / 2)), (Y + h))
end
if (z == "alley") then
x:moveTo(X, (Y + (h / 2)))
x:lineTo((X + w_), (Y + (h / 2)))
end
x:stroke()
_M.lampAt(x, (X + (w_ / 2)), (Y + (h / 2)), 110, C[1], 0.45)
end
_M.floorArt = function(L, vw)
local R0, W0, mid, z, B, S0, slant
R0 = (L - 20)
W0 = (vw + 40)
mid = (L + (vw / 2))
do
local _t14
if T(_M.ZART[_M.tn]) then
_t14 = _M.tn
else
_t14 = _M.th.zone
end
z = _t14
end
B = function(c, a, b, ww, hh)
_M.g.fillStyle = c
_M.g:fillRect(a, b, ww, hh)
end
S0 = function(s)
return (Mfloor(((L - 80) / s)) * s)
end
slant = function(x, y0, y1, ww, c)
local q
q = function(y)
return (((x - mid) * 0.0032) * y)
end
_M.g.fillStyle = c
_M.g:beginPath()
_M.g:moveTo((x + q(y0)), y0)
_M.g:lineTo(((x + ww) + (q(y0) * (1 + (ww / 400)))), y0)
_M.g:lineTo(((x + ww) + ((((x + ww) - mid) * 0.0032) * y1)), y1)
_M.g:lineTo((x + q(y1)), y1)
fill(_M.g)
end
if ((_M.tn == "mart") or (_M.tn == "store")) then
local c, ys
c = ((z == "mart") and "#e2483c" or ((z == "hospital") and "#5cc8bc" or ((z == "metro") and "#1f8a5c" or ((z == "police") and "#3a62c0" or ((z == "tower") and "#c0483c" or "#e09a52")))))
ys = ARR({[0] = 4, 16, 34, 62, 104, (160)}, 6)
do
local r
r = 0
while true do
if not LT(r, 5) then break end
do
do
local x
x = (S0(80) + (MOD(r, 2) * 40))
while true do
if not LT(x, ((L + vw) + 90)) then break end
do
slant(x, ys[r], ys[(r + 1)], 40, c)
end
x = (x + 80)
end
end
end
r = r + 1
end
end
B("rgba(255,255,255,.35)", R0, 4, W0, 2)
else
if (_M.tn == "metro") then
B("#ffd21f", R0, 5, W0, 13)
do
local x
x = S0(9)
while true do
if not LT(x, ((L + vw) + 20)) then break end
do
B("#c99a00", x, 8, 4, 2.6)
B("#c99a00", (x + 4), 13, 4, 2.6)
end
x = (x + 9)
end
end
B("#0a100e", R0, 32, W0, 430)
B("#8a9a92", R0, 28, W0, 4)
do
local x
x = S0(46)
while true do
if not LT(x, ((L + vw) + 60)) then break end
do
slant(x, 44, 86, 20, "#4a3a2c")
end
x = (x + 46)
end
end
B("#aebcb6", R0, 50, W0, 4)
B("#5e6c66", R0, 54, W0, 3)
B("#c8d4ce", R0, 72, W0, 5)
B("#66746e", R0, 77, W0, 4)
else
if (_M.tn == "hospital") then
do
local x
x = S0(130)
while true do
if not LT(x, ((L + vw) + 130)) then break end
do
slant(x, 4, 160, 1.6, "rgba(20,130,130,.35)")
end
x = (x + 130)
end
end
B("#ff3b52", R0, 14, W0, 4)
B("#ffc22a", R0, 21, W0, 4)
B("#2f8cff", R0, 28, W0, 4)
do
local x
x = (S0(260) + 60)
while true do
if not LT(x, (L + vw)) then break end
do
_M.g.fillStyle = "#fff"
_M.g:beginPath()
_M.g:moveTo(x, 12)
_M.g:lineTo((x + 14), 16)
_M.g:lineTo(x, 20)
fill(_M.g)
end
x = (x + 260)
end
end
do
local x
x = S0(200)
while true do
if not LT(x, ((L + vw) + 100)) then break end
do
slant(x, 38, 160, 46, "rgba(255,255,255,.4)")
end
x = (x + 200)
end
end
else
if (_M.tn == "police") then
do
local _t15, _t16 = ITER(ARR({[0] = 22, 46, (84)}, 3)), 0
while _t16 < _t15.n do
local y
y = _t15[_t16]
_t16 = _t16 + 1
do
B("rgba(10,16,50,.5)", R0, y, W0, 1.6)
end
end
end
do
local x
x = S0(60)
while true do
if not LT(x, ((L + vw) + 60)) then break end
do
slant(x, 16, 160, 1.6, "rgba(10,16,50,.5)")
end
x = (x + 60)
end
end
B("#ffcf3a", R0, 5, W0, 8)
do
local x
x = S0(26)
while true do
if not LT(x, ((L + vw) + 20)) then break end
do
_M.g.fillStyle = "#12182c"
_M.g:beginPath()
_M.g:moveTo(x, 13)
_M.g:lineTo((x + 8), 5)
_M.g:lineTo((x + 19), 5)
_M.g:lineTo((x + 11), 13)
fill(_M.g)
end
x = (x + 26)
end
end
else
if (_M.tn == "tower") then
B("#2a1a30", R0, 4, W0, 460)
do
local x
x = S0(30)
while true do
if not LT(x, ((L + vw) + 20)) then break end
do
slant(x, 6, 60, 3, "#7a5a78")
end
x = (x + 30)
end
end
do
local _t17, _t18 = ITER(ARR({[0] = 6, 14, 24, 37, (54)}, 5)), 0
while _t18 < _t17.n do
local y
y = _t17[_t18]
_t18 = _t18 + 1
do
B("#7a5a78", R0, y, W0, 2)
end
end
end
B("#e0382a", R0, 60, W0, 9)
B("#fff0e6", R0, 60, W0, 2)
do
local x
x = S0(110)
while true do
if not LT(x, (L + vw)) then break end
do
B("#fff0e6", x, 60, 46, 9)
end
x = (x + 110)
end
end
B("#ff9a6a", R0, 69, W0, 400)
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local x
x = ((MOD(((MOD(((i * 290) - (L * 0.4)), (vw + 220)) + vw) + 220), (vw + 220)) + L) - 130)
_M.g.fillStyle = "rgba(255,226,200,.75)"
_M.g:beginPath()
_M.g:ellipse(x, (92 + (MOD(i, 3) * 12)), 84, 12, 0, 0, _M.TAU)
fill(_M.g)
end
i = i + 1
end
end
else
if (_M.tn == "span") then
B("#3e3c42", R0, 6, W0, 460)
B("#ffd86a", R0, 4, W0, 3)
do
local x
x = S0(150)
while true do
if not LT(x, ((L + vw) + 150)) then break end
do
slant(x, 34, 56, 7, "#d8d0b8")
end
x = (x + 150)
end
end
do
local x
x = (S0(260) + 60)
while true do
if not LT(x, ((L + vw) + 60)) then break end
do
slant(x, 6, 160, 3, "#26242a")
end
x = (x + 260)
end
end
B("#56545a", R0, 92, W0, 3)
else
if (_M.tn == "flats") then
local a
a = "#6a6660"
do
local _t19, _t20 = ITER(ARR({[0] = 20, 46, (84)}, 3)), 0
while _t20 < _t19.n do
local y
y = _t19[_t20]
_t20 = _t20 + 1
do
B(a, R0, y, W0, 1.6)
end
end
end
do
local x
x = S0(110)
while true do
if not LT(x, ((L + vw) + 110)) then break end
do
slant(x, 4, 160, 1.8, a)
end
x = (x + 110)
end
end
B("#c8c0ac", R0, 4, W0, 5)
do
local x
x = (S0(300) + 80)
while true do
if not LT(x, ((L + vw) + 60)) then break end
do
B("#4a4640", x, 12, 46, 5)
end
x = (x + 300)
end
end
else
if (_M.tn == "school") then
forEach(ARR({[0] = 4, 13, 25, 41, 62, (90)}, 6), function(y, i)
B((TN(MOD(i, 2)) and "#b8804e" or "#a8744a"), R0, y, W0, 30)
B("#6e4628", R0, y, W0, 1.5)
do
local x
x = (S0(110) + (i * 41))
while true do
if not LT(x, ((L + vw) + 110)) then break end
do
B("#6e4628", x, y, 1.6, 14)
end
x = (x + 110)
end
end
end)
else
if (_M.tn == "tunnel") then
B("#20282a", R0, 6, W0, 460)
do
local x
x = S0(26)
while true do
if not LT(x, ((L + vw) + 20)) then break end
do
slant(x, 6, 120, 4, "#5a6668")
end
x = (x + 26)
end
end
do
local _t21, _t22 = ITER(ARR({[0] = 6, 17, 32, 56, (92)}, 5)), 0
while _t22 < _t21.n do
local y
y = _t21[_t22]
_t22 = _t22 + 1
do
B("#768488", R0, y, W0, 2.4)
end
end
end
B("#ff9a2e", R0, 4, W0, 3)
else
if (_M.tn == "pier") then
forEach(ARR({[0] = 4, 13, 25, 41, 62, (90)}, 6), function(y, i)
B((TN(MOD(i, 2)) and "#a8845c" or "#96724c"), R0, y, W0, 30)
B("#5e442c", R0, y, W0, 1.8)
do
local x
x = (S0(150) + (i * 57))
while true do
if not LT(x, ((L + vw) + 150)) then break end
do
B("#5e442c", x, y, 2, 14)
end
x = (x + 150)
end
end
end)
else
if (_M.tn == "home") then
local a, b
a = _M.shade(_M.th.ground, (-0.22))
b = _M.shade(_M.th.ground, 0.14)
forEach(ARR({[0] = 4, 13, 25, 41, 62, (90)}, 6), function(y, i)
do
local _t23
if TN(MOD(i, 2)) then
_t23 = b
else
_t23 = _M.th.ground
end
B(_t23, R0, y, W0, 30)
end
B(a, R0, y, W0, 1.6)
do
local x
x = (S0(120) + (i * 43))
while true do
if not LT(x, ((L + vw) + 100)) then break end
do
B(a, x, y, 1.6, (9 + (i * 4)))
end
x = (x + 120)
end
end
end)
else
if (_M.tn == "boiler") then
B("#17100e", R0, 6, W0, 460)
do
local x
x = S0(24)
while true do
if not LT(x, ((L + vw) + 20)) then break end
do
slant(x, 6, 120, 5, _M.shade(_M.th.ground, 0.06))
end
x = (x + 24)
end
end
do
local _t24, _t25 = ITER(ARR({[0] = 6, 18, 34, 58, (92)}, 5)), 0
while _t25 < _t24.n do
local y
y = _t24[_t25]
_t25 = _t25 + 1
do
B(_M.shade(_M.th.ground, 0.24), R0, y, W0, 3)
end
end
end
_M.g.globalCompositeOperation = "lighter"
_M.g.globalAlpha = 0.35
_M.g:drawImage(_M.K2.glow("#ff6a2a"), (mid - 260), 30, 520, 120)
_M.g.globalAlpha = 1
_M.g.globalCompositeOperation = "source-over"
else
if (_M.tn == "office") then
local a
a = _M.shade(_M.th.ground, (-0.12))
do
local _t26, _t27 = ITER(ARR({[0] = 4, 24, 56, (104)}, 4)), 0
while _t27 < _t26.n do
local y
y = _t26[_t27]
_t27 = _t27 + 1
do
do
local x
x = (S0(120) + (((y == 24) or (y == 104)) and 60 or 0))
while true do
if not LT(x, ((L + vw) + 120)) then break end
do
slant(x, y, ((y == 4) and 24 or ((y == 24) and 56 or ((y == 56) and 104 or 170))), 60, a)
end
x = (x + 120)
end
end
end
end
end
else
do
local _t28, _t29 = ITER(ARR({[0] = 20, (48)}, 2)), 0
while _t29 < _t28.n do
local y
y = _t28[_t29]
_t29 = _t29 + 1
do
B(_M.shade(_M.th.ground, (-0.2)), R0, y, W0, 1.6)
end
end
end
do
local x
x = S0(180)
while true do
if not LT(x, ((L + vw) + 180)) then break end
do
slant(x, 4, 160, 2, _M.shade(_M.th.ground, (-0.25)))
end
x = (x + 180)
end
end
B("#ffd23a", R0, 8, W0, 5)
do
local x
x = (S0(260) + 40)
while true do
if not LT(x, ((L + vw) + 100)) then break end
do
slant(x, 28, 70, 5, "rgba(255,240,180,.7)")
slant((x + 90), 28, 70, 5, "rgba(255,240,180,.7)")
end
x = (x + 260)
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
_M.tile = function(i)
local w_, h, c, x, R, t, wall, top, grd, ao
if T(_M.tiles[i]) then
do
return _M.tiles[i]
end
end
w_ = 520
h = 420
do
local _t30 = _M.mk(w_, h)
c = _t30[0]
x = _t30[1]
end
x:scale((c.width / ((w_ * _M.S_) * _M.dpr)), (c.height / ((h * _M.S_) * _M.dpr)))
R = _M.E.rng(((((_M.zi * 1000) + (i * 31)) + 5) + _M.sd))
t = _M.tn
wall = _M.th.wall[((MOD(i, 3) < 0) and 0 or MOD((MOD(i, 3) + 3), 3))]
top = (T(_M.th.open) and (60 + (R() * 110)) or 0)
_M.tl = ARR({}, 0)
grd = x:createLinearGradient(0, top, 0, h)
grd:addColorStop(0, _M.shade(wall, 0.05))
grd:addColorStop(1, _M.shade(wall, (-0.35)))
x.fillStyle = grd
if T(_M.ZART[t]) then
_M.ZART[t](x, w_, h, R, _M.th.wall[0], MOD((MOD(i, 3) + 3), 3))
else
if T(_M.ART[t]) then
_M.ART[t](x, w_, h, R, wall, i)
if (t ~= "roof") then
_M.post(x, w_, h, _M.th.zone)
end
else
if (t == "tower") then
local s
x.strokeStyle = _M.shade(wall, 0.12)
x.lineWidth = 7
s = 130
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
x:beginPath()
x:moveTo((k * s), 40)
x:lineTo((k * s), h)
x:stroke()
end
k = k + 1
end
end
x.lineWidth = 3.5
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
do
local y
y = 40
while true do
if not LT(y, h) then break end
do
x:beginPath()
x:moveTo((k * s), y)
x:lineTo(((k + 1) * s), (y + 95))
x:moveTo(((k + 1) * s), y)
x:lineTo((k * s), (y + 95))
x:moveTo((k * s), y)
x:lineTo(((k + 1) * s), y)
x:stroke()
end
y = (y + 95)
end
end
end
k = k + 1
end
end
x.fillStyle = _M.shade(wall, (-0.3))
x:fillRect(0, (h - 74), w_, 74)
do
local k
k = 0
while true do
if not LT(k, w_) then break end
do
x.fillStyle = "rgba(255,255,255,.05)"
x:fillRect(k, (h - 74), 2, 74)
end
k = (k + 26)
end
end
else
if T(_M.th.open) then
local split_, lo
split_ = (180 + (R() * 160))
lo = LT(R(), 0.5)
do
local _t31, _t32 = ITER(ARR({[0] = ARR({[0] = 0, split_, ((lo and (216 + (R() * 44)) or (70 + (R() * 50))))}, 3), (ARR({[0] = split_, (w_ - split_), ((lo and (60 + (R() * 60)) or (208 + (R() * 50))))}, 3))}, 2)), 0
while _t32 < _t31.n do
local a, b, tp
local _t33 = _t31[_t32]
a = _t33[0]
b = _t33[1]
tp = _t33[2]
_t32 = _t32 + 1
do
local g2, cc, sx, sw
g2 = x:createLinearGradient(0, tp, 0, h)
cc = _M.th.wall[I0((R() * 3))]
g2:addColorStop(0, _M.shade(cc, 0.09))
g2:addColorStop(1, _M.shade(cc, (-0.3)))
x.fillStyle = g2
x:fillRect(a, tp, b, h)
x.fillStyle = _M.shade(cc, 0.18)
x:fillRect((a - 2), tp, (b + 4), 5)
x:save()
x:beginPath()
x:rect(a, (tp + 6), b, h)
x:clip()
do
local y, q
y = (tp + 8)
q = 0
while true do
if not LT(y, (h - 124)) then break end
do
x.fillStyle = "rgba(60,26,40,.17)"
x:fillRect(a, y, b, 1)
do
local k
k = (a + (MOD(q, 2) * 9))
while true do
if not LT(k, (a + b)) then break end
do
x:fillRect(k, y, 1, 9)
end
k = (k + 18)
end
end
if LT(R(), 0.7) then
x.fillStyle = (LT(R(), 0.5) and "rgba(255,240,214,.13)" or "rgba(70,24,40,.12)")
x:fillRect((((a + (MOD(q, 2) * 9)) + (Mfloor(((R() * b) / 18)) * 18)) + 1), (y + 1), 17, 8)
end
end
y = (y + 9)
q = q + 1
end
end
x:restore()
do
local y
y = (tp + 26)
while true do
if not LT(y, (h - 150)) then break end
do
do
local xx
xx = (a + 20)
while true do
if not LT(xx, ((a + b) - 40)) then break end
do
local on
on = LT(R(), 0.13)
do
local _t34
if on then
_t34 = _M.th.lit
else
_t34 = (T(_M.th.day) and "#40607c" or "#0e0a18")
end
x.fillStyle = _t34
end
x.globalAlpha = (on and 1 or 0.92)
if on then
push(_M.tl, OBJ({x = (xx + 15), y = (y - 402), w = 76, c = _M.th.lit, k = 0.5}, _K[2]))
end
x:fillRect(xx, y, 30, 36)
if (on and LT(R(), 0.55)) then
x.fillStyle = "rgba(20,8,20,.85)"
x:beginPath()
x:arc((xx + 11), (y + 20), 5, 0, _M.TAU)
fill(x)
x:fillRect((xx + 4), (y + 25), 14, 11)
end
x.globalAlpha = 1
x.strokeStyle = _M.shade(cc, 0.16)
x.lineWidth = 2
x:strokeRect(xx, y, 30, 36)
if (not on) then
x.fillStyle = "rgba(210,236,250,.4)"
x:beginPath()
x:moveTo((xx + 3), (y + 20))
x:lineTo((xx + 16), (y + 2))
x:lineTo((xx + 23), (y + 2))
x:lineTo((xx + 3), (y + 30))
fill(x)
end
x.fillStyle = _M.shade(cc, 0.32)
x:fillRect((xx - 3), (y + 36), 36, 4)
x.fillStyle = "rgba(40,20,40,.25)"
x:fillRect((xx - 3), (y + 40), 36, 2)
x:beginPath()
x:moveTo((xx + 15), y)
x:lineTo((xx + 15), (y + 36))
x:stroke()
if ((not on) and LT(R(), 0.3)) then
x.strokeStyle = "#8a6a50"
x.lineWidth = 4
x:beginPath()
x:moveTo((xx - 3), (y + 6))
x:lineTo((xx + 34), (y + 28))
x:moveTo((xx - 3), (y + 28))
x:lineTo((xx + 34), (y + 10))
x:stroke()
end
if LT(R(), 0.25) then
x.fillStyle = _M.shade(cc, 0.22)
x:fillRect((xx + 2), (y + 38), 26, 14)
x.fillStyle = "rgba(0,0,0,.35)"
x:beginPath()
x:arc((xx + 11), (y + 45), 5, 0, _M.TAU)
fill(x)
end
end
xx = (xx + 56)
end
end
end
y = (y + 58)
end
end
sx = (a + 14)
sw = (b - 28)
if (sw > 90) then
x.fillStyle = (T(_M.th.day) and "#33424e" or "#17121f")
x:fillRect(sx, (h - 96), sw, 96)
if LT(R(), 0.5) then
x.fillStyle = _M.shade(cc, 0.12)
do
local y
y = (h - 96)
while true do
if not LT(y, h) then break end
do
x:fillRect(sx, y, sw, 5)
end
y = (y + 7)
end
end
else
x.fillStyle = _M.th.acc
x.globalAlpha = 0.1
x:fillRect(sx, (h - 96), sw, 96)
x.globalAlpha = 1
x.strokeStyle = "rgba(255,255,255,.14)"
x.lineWidth = 2
do
local k
k = 1
while true do
if not LT(k, 4) then break end
do
x:strokeRect((sx + ((sw / 4) * (k - 1))), (h - 96), (sw / 4), 96)
end
k = k + 1
end
end
end
do
local _t39 = x
local _t40 = sx
local _t41 = (h - 122)
local _t42 = sw
local _t35 = _M.rsign
if not T(_t35) then
_t35 = _M.SIGNS[t]
end
local _t38 = _t35
local _t37 = R()
local _t36 = _M.rsign
if not T(_t36) then
_t36 = _M.SIGNS[t]
end
_M.sign(_t39, _t40, _t41, _t42, 24, _t38[I0((_t37 * LEN(_t36)))], LT(R(), 0.6), R)
end
end
end
end
end
x.strokeStyle = "rgba(10,6,16,.7)"
x.lineWidth = 1.6
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
x:beginPath()
x:moveTo(0, (50 + (k * 13)))
x:quadraticCurveTo((w_ / 2), (90 + (k * 17)), w_, (50 + (k * 13)))
x:stroke()
end
k = k + 1
end
end
else
x:fillRect(0, 0, w_, h)
x.fillStyle = "rgba(0,0,0,.28)"
x:fillRect(0, 0, w_, 34)
do
local k
k = 60
while true do
if not LT(k, w_) then break end
do
local on
on = LT(R(), 0.6)
x.fillStyle = (on and "#fff" or "#2a343a")
x:fillRect(k, 30, 78, 6)
if on then
local l
push(_M.tl, OBJ({x = (k + 39), y = (-386), w = 150, c = _M.th.lit, k = 0.5}, _K[2]))
l = x:createLinearGradient(0, 36, 0, h)
l:addColorStop(0, ("rgba(" .. S(_M.th.fog) .. ",.22)"))
l:addColorStop(1, ("rgba(" .. S(_M.th.fog) .. ",0)"))
x.fillStyle = l
x:beginPath()
x:moveTo(k, 36)
x:lineTo((k + 78), 36)
x:lineTo((k + 150), h)
x:lineTo((k - 72), h)
fill(x)
end
end
k = (k + 200)
end
end
if ((t == "metro") or (t == "hospital")) then
x.strokeStyle = "rgba(255,255,255,.055)"
x.lineWidth = 1
do
local y
y = 200
while true do
if not LT(y, h) then break end
do
x:beginPath()
x:moveTo(0, y)
x:lineTo(w_, y)
x:stroke()
end
y = (y + 18)
end
end
do
local k
k = 0
while true do
if not LT(k, w_) then break end
do
x:beginPath()
x:moveTo(k, 200)
x:lineTo(k, h)
x:stroke()
end
k = (k + 26)
end
end
x.fillStyle = _M.th.acc
x.globalAlpha = 0.55
x:fillRect(0, 190, w_, 7)
x.globalAlpha = 1
end
if (t == "mart") then
do
local k
k = 20
while true do
if not LT(k, (w_ - 90)) then break end
do
x.fillStyle = _M.shade(wall, (-0.4))
x:fillRect(k, (h - 200), 140, 200)
do
local y
y = (h - 190)
while true do
if not LT(y, (h - 20)) then break end
do
x.fillStyle = _M.shade(wall, 0.12)
x:fillRect(k, (y + 28), 140, 4)
do
local q
q = (k + 5)
while true do
if not LT(q, (k + 130)) then break end
do
if LT(R(), 0.38) then
local hh
x.fillStyle = (ARR({[0] = "#c9655a", "#d8b15a", "#6aa58b", ("#b9c4c0")}, 4))[I0((R() * 4))]
x.globalAlpha = 0.6
hh = (10 + (R() * 14))
x:fillRect(q, ((y + 28) - hh), 10, hh)
x.globalAlpha = 1
end
end
q = (q + 13)
end
end
end
y = (y + 38)
end
end
end
k = (k + 165)
end
end
else
do
local k
k = 40
while true do
if not LT(k, (w_ - 100)) then break end
do
local wg
x.fillStyle = "#10181f"
x:fillRect(k, 70, 120, 86)
wg = x:createLinearGradient(0, 70, 0, 156)
wg:addColorStop(0, _M.th.sky[1])
wg:addColorStop(1, _M.th.sky[2])
if (t ~= "metro") then
x.fillStyle = wg
x.globalAlpha = 0.6
x:fillRect((k + 4), 74, 112, 78)
x.globalAlpha = 1
x.strokeStyle = _M.shade(wall, 0.2)
x.lineWidth = 4
x:strokeRect(k, 70, 120, 86)
x:beginPath()
x:moveTo((k + 60), 70)
x:lineTo((k + 60), 156)
x:stroke()
if LT(R(), 0.4) then
x.strokeStyle = "rgba(255,255,255,.4)"
x.lineWidth = 1
do
local q
q = 0
while true do
if not LT(q, 6) then break end
do
x:beginPath()
x:moveTo((k + 80), 110)
x:lineTo(((k + 80) + (Mcos(q) * 34)), (110 + (Msin(q) * 30)))
x:stroke()
end
q = q + 1
end
end
end
else
x.fillStyle = _M.shade(wall, 0.1)
x:fillRect((k + 4), 74, 112, 78)
x.strokeStyle = _M.th.acc
x.lineWidth = 3
x:beginPath()
x:moveTo((k + 14), 120)
x:lineTo((k + 50), 96)
x:lineTo((k + 104), 96)
x:stroke()
x.fillStyle = "#fff"
do
local q
q = 0
while true do
if not LT(q, 4) then break end
do
x:beginPath()
x:arc(((k + 30) + (q * 22)), (T(q) and 96 or 109), 3, 0, _M.TAU)
fill(x)
end
q = q + 1
end
end
end
end
k = (k + 230)
end
end
end
if ((t == "hospital") or (t == "police")) then
x.fillStyle = _M.shade(wall, (-0.5))
x:fillRect((w_ - 120), (h - 128), 78, 128)
x.fillStyle = _M.shade(wall, 0.12)
x:fillRect((w_ - 116), (h - 124), 34, 124)
x:fillRect((w_ - 80), (h - 124), 34, 124)
end
if (_M.rart ~= "mirror") then
do
local _t47 = x
local _t48 = (190 + (R() * 60))
local _t43 = _M.rsign
if not T(_t43) then
_t43 = _M.SIGNS[t]
end
local _t46 = _t43
local _t45 = R()
local _t44 = _M.rsign
if not T(_t44) then
_t44 = _M.SIGNS[t]
end
_M.sign(_t47, _t48, 168, 130, 24, _t46[I0((_t45 * LEN(_t44)))], LT(R(), 0.7), R)
end
end
end
end
end
end
if T(_M.rart) then
x:save()
_M.K2.hero(x, _M.rart, 262, h, R, function(a, b, ww, c, q)
return _M.lampAt(x, a, b, ww, c, q)
end)
x:restore()
end
do
local k
k = 0
while true do
if not LT(k, 2) then break end
do
if (LT(R(), 0.6) and (t ~= "roof")) then
local bx, by, d
x.fillStyle = "rgba(80,14,22,.4)"
bx = (40 + (R() * (w_ - 80)))
by = ((h - 26) - (R() * 70))
d = (LT(R(), 0.5) and (-1) or 1)
do
local q
q = 0
while true do
if not LT(q, 16) then break end
do
local f
f = R()
x:beginPath()
x:ellipse(((bx + (((d * f) * f) * 62)) + ((R() - 0.5) * 10)), ((by - (f * 34)) + ((R() - 0.5) * 16)), (((1 - f) * 7) + 1), (((1 - f) * 4.5) + 0.8), ((-d) * 0.5), 0, _M.TAU)
fill(x)
end
q = q + 1
end
end
end
end
k = k + 1
end
end
if (LT(R(), 0.3) and (t ~= "roof")) then
x:save()
x:translate((60 + (R() * 260)), ((h - 50) - (R() * 30)))
x:rotate((-0.07))
x.font = "700 19px \"Black Han Sans\", sans-serif"
x.fillStyle = "rgba(150,34,40,.5)"
x:fillText((ARR({[0] = "살아 있다", "물 있음 →", "소리 내지 마", "엄마 미안해", "여긴 비었음", ("북쪽으로")}, 6))[I0((R() * 6))], 0, 0)
x:restore()
end
if (((((t ~= "tower") and (t ~= "roof")) and (t ~= "pier")) and (t ~= "flats")) and (t ~= "span")) then
local pt, px
x:save()
x.globalCompositeOperation = "source-atop"
pt = x.createPattern(_M.K2.grain(), "repeat")
x.fillStyle = pt
x:fillRect(0, 0, w_, h)
do
local k
k = 0
while true do
if not LT(k, 7) then break end
do
local sx, sl, sg
sx = (R() * w_)
sl = (60 + (R() * 170))
sg = x:createLinearGradient(0, (h - 330), 0, ((h - 330) + sl))
sg:addColorStop(0, "rgba(0,0,0,.22)")
sg:addColorStop(1, "rgba(0,0,0,0)")
x.fillStyle = sg
x:fillRect(sx, (h - 330), (5 + (R() * 16)), sl)
end
k = k + 1
end
end
x:restore()
px = (30 + (R() * (w_ - 60)))
x.fillStyle = _M.shade(wall, (-0.45))
x:fillRect(px, 0, 9, h)
x.fillStyle = _M.shade(wall, 0.2)
x:fillRect((px + 1.5), 0, 2, h)
x.fillStyle = _M.shade(wall, (-0.2))
do
local _t49, _t50 = ITER(ARR({[0] = 120, 230, (330)}, 3)), 0
while _t50 < _t49.n do
local y
y = _t49[_t50]
_t50 = _t50 + 1
do
x:fillRect((px - 3), y, 15, 6)
end
end
end
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
local qx, qy
qx = (24 + (R() * (w_ - 80)))
qy = ((h - 78) - (R() * 34))
x:save()
x:translate(qx, qy)
x:rotate(((R() - 0.5) * 0.24))
x.fillStyle = (ARR({[0] = "#cfc4ae", "#b9b0a0", "#c98f76", ("#8fa9a6")}, 4))[I0((R() * 4))]
x.globalAlpha = 0.5
x:fillRect(0, 0, 18, 24)
x.fillStyle = "#241a24"
x:fillRect(3, 4, 12, 7)
do
local l
l = 0
while true do
if not LT(l, 3) then break end
do
x:fillRect(3, (14 + (l * 3)), (12 - (l * 3)), 1.3)
end
l = l + 1
end
end
x:restore()
end
k = k + 1
end
end
end
x:save()
x.globalCompositeOperation = "source-atop"
ao = x:createLinearGradient(0, (h - 90), 0, h)
ao:addColorStop(0, "rgba(4,2,10,0)")
ao:addColorStop(1, "rgba(30,14,44,.4)")
x.fillStyle = ao
x:fillRect(0, (h - 90), w_, 90)
x.globalCompositeOperation = "lighter"
do
local _t51, _t52 = ITER(_M.tl), 0
while _t52 < _t51.n do
local q
q = _t51[_t52]
_t52 = _t52 + 1
do
x.globalAlpha = ((T(_M.th.day) and 0.16 or 0.32) * q.k)
x:drawImage(_M.K2.glow(q.c), (q.x - q.w), ((q.y + h) - (q.w * 0.8)), (q.w * 2), (q.w * 1.6))
end
end
end
x:restore()
c.L = _M.tl
do
_M.tiles[i] = c
local _t53 = _M.tiles[i]
return _t53
end
end
_M.sign = function(x, sx, sy, sw, sh, txt, on, R)
local mx, my, c
if (T(_M.th.day) and T(on)) then
local c
do
local _t54
if LT(R(), 0.68) then
_t54 = _M.th.acc
else
_t54 = _M.th.acc2
end
c = _t54
end
push(_M.tl, OBJ({x = (sx + (sw / 2)), y = ((sy + (sh / 2)) - 420), w = Mmin(170, (sw * 0.7)), c = c, k = 1, f = 0}, _K[3]))
x.fillStyle = "rgba(30,12,36,.35)"
x:fillRect((sx + 3), (sy + 3), sw, (sh + 4))
x.fillStyle = _M.shade(c, (-0.35))
x:fillRect(sx, (sy - 2), sw, (sh + 4))
x.fillStyle = c
x:fillRect((sx + 2), sy, (sw - 4), sh)
x.fillStyle = _M.shade(c, 0.35)
x:fillRect((sx + 2), sy, (sw - 4), 2)
x.font = "19px \"Black Han Sans\", sans-serif"
x.textAlign = "center"
x.fillStyle = "rgba(20,8,24,.4)"
x:fillText(txt, ((sx + (sw / 2)) + 1.5), ((sy + sh) - 3), (sw - 14))
x.fillStyle = "#fffdf2"
x:fillText(txt, (sx + (sw / 2)), ((sy + sh) - 4.5), (sw - 14))
x.textAlign = "left"
do return end
end
x.fillStyle = "#0b0812"
x:fillRect(sx, (sy - 2), sw, (sh + 4))
x.font = "19px \"Black Han Sans\", sans-serif"
x.textAlign = "center"
mx = (sx + (sw / 2))
my = ((sy + sh) - 4.5)
if (not T(on)) then
x.strokeStyle = "rgba(255,255,255,.12)"
x.lineWidth = 1.5
x:strokeRect((sx + 2), sy, (sw - 4), sh)
x.fillStyle = "#4d4656"
x:fillText(txt, mx, my, (sw - 14))
x.textAlign = "left"
do return end
end
do
local _t55
if LT(R(), 0.68) then
_t55 = _M.th.acc
else
_t55 = _M.th.acc2
end
c = _t55
end
push(_M.tl, OBJ({x = mx, y = ((sy + (sh / 2)) - 420), w = Mmin(170, (sw * 0.7)), c = c, k = 1, f = (LT(R(), 0.35) and (1 + (R() * 9)) or 0)}, _K[3]))
x:save()
x.shadowColor = c
x.shadowBlur = ((14 * _M.S_) * _M.dpr)
x.strokeStyle = c
x.lineWidth = 2.4
x:strokeRect((sx + 4), (sy + 1), (sw - 8), (sh - 2))
x.fillStyle = c
x:fillText(txt, mx, my, (sw - 18))
x.shadowBlur = ((5 * _M.S_) * _M.dpr)
x.fillStyle = "#fff"
x.globalAlpha = 0.82
x:fillText(txt, mx, my, (sw - 18))
x:restore()
x.textAlign = "left"
end
_M.plat = function(q)
local G0, up
G0 = _M.g
up = (((q.kind == "balcony") or (q.kind == "awning")) and 8 or 14)
_M.g:save()
_M.g:translate((q.x + (q.w / 2)), 0)
_M.K2.sprite(_M.g, (_M.S_ * _M.dpr), ((q.w / 2) + 22), ((-q.y) + up), 8, function(gq)
_M.g = gq
gq:translate(((-q.x) - (q.w / 2)), 0)
_M.plat0(q)
_M.g = G0
end, OBJ({id = ((((("pl" .. S(_M.run.room.id)) .. "_") .. S(I0(q.x))) .. "_") .. S(I0(q.y))), tag = q.kind, every = 90, ink = "#1a1020", r = 1, sh = "rgba(40,20,60,.34)"}, _K[4]))
_M.g:restore()
end
_M.plat0 = function(q)
local x, y, w_, kind, h
x = q.x
y = q.y
w_ = q.w
kind = q.kind
h = (-y)
_M.g:save()
_M.g:translate(x, y)
if (kind == "car") then
_M.g:save()
_M.g:translate(((w_ / 2) - 1), h)
_M.g:scale(((w_ - 48) / 41), (h / 51))
if (((w_ - 48) / 41) > 1.5) then
_M.g:restore()
_M.g:save()
_M.g:translate(((w_ / 2) - 1), h)
_M.g:scale(((w_ + 26) / 117), (h / 51))
end
_M.carBody((ARR({[0] = "#8b4a4a", "#55708a", "#6a5a7c", ("#5e6b5a")}, 4))[MOD(I0(x), 4)], false, false, false)
_M.g:restore()
else
if (kind == "awning") then
_M.g.fillStyle = _M.shade(_M.th.acc, (-0.35))
_M.g:beginPath()
_M.g:moveTo(0, 0)
_M.g:lineTo(w_, 0)
_M.g:lineTo((w_ + 8), 20)
_M.g:lineTo((-8), 20)
fill(_M.g)
_M.g.fillStyle = "rgba(255,255,255,.35)"
do
local k
k = 0
while true do
if not LT(k, w_) then break end
do
_M.g:beginPath()
_M.g:moveTo(k, 0)
_M.g:lineTo((k + 13), 0)
_M.g:lineTo((k + 12), 20)
_M.g:lineTo((k - 2), 20)
fill(_M.g)
end
k = (k + 26)
end
end
_M.g.fillStyle = _M.shade(_M.th.acc, 0.3)
_M.g:fillRect((-1), (-2), (w_ + 2), 3)
else
if (kind == "balcony") then
_M.g.fillStyle = _M.shade(_M.th.wall[0], 0.16)
_M.g:fillRect((-4), 0, (w_ + 8), 9)
_M.g.fillStyle = _M.th.edge
_M.g:fillRect((-4), (-1), (w_ + 8), 2.5)
_M.g.fillStyle = "rgba(0,0,0,.3)"
_M.g:fillRect((-4), 9, (w_ + 8), 5)
_M.g.strokeStyle = _M.shade(_M.th.wall[0], 0.3)
_M.g.lineWidth = 2.5
_M.g:beginPath()
do
local _t56, _t57 = ITER(ARR({[0] = 8, ((w_ - 8))}, 2)), 0
while _t57 < _t56.n do
local k
k = _t56[_t57]
_t57 = _t57 + 1
do
_M.g:moveTo(k, 10)
_M.g:lineTo((k + (LT(k, (w_ / 2)) and 18 or (-18))), 34)
end
end
end
_M.g:stroke()
else
if (kind == "scaffold") then
_M.g.strokeStyle = "#a7a2ab"
_M.g.globalAlpha = 0.7
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo(6, 4)
_M.g:lineTo(6, h)
_M.g:moveTo((w_ - 6), 4)
_M.g:lineTo((w_ - 6), h)
_M.g:moveTo(6, (h * 0.95))
_M.g:lineTo((w_ - 6), 20)
_M.g:stroke()
_M.g.globalAlpha = 1
_M.g.fillStyle = "#b58a55"
_M.g:fillRect((-4), 0, (w_ + 8), 7)
_M.g.fillStyle = "#d9b27c"
_M.g:fillRect((-4), (-1), (w_ + 8), 2.5)
else
if (kind == "shelf") then
local R
_M.g.fillStyle = "#26363b"
_M.g:fillRect(0, 0, w_, h)
_M.g.fillStyle = "#b8cfc8"
_M.g:fillRect((-3), (-1), (w_ + 6), 4)
do
local yy
yy = 22
while true do
if not LT(yy, (h - 6)) then break end
do
_M.g.fillStyle = "#6d8783"
_M.g:fillRect(0, yy, w_, 3)
end
yy = (yy + 22)
end
end
R = _M.E.rng(I0(x))
do
local yy
yy = 22
while true do
if not LT(yy, h) then break end
do
do
local k
k = 4
while true do
if not LT(k, (w_ - 10)) then break end
do
if LT(R(), 0.45) then
local hh
_M.g.fillStyle = (ARR({[0] = "#d9705f", "#e2bd62", "#79b79a", "#d5dcd6", ("#7e9fc9")}, 5))[I0((R() * 5))]
hh = (8 + (R() * 8))
_M.g:fillRect(k, (yy - hh), 9, hh)
end
end
k = (k + 12)
end
end
end
yy = (yy + 22)
end
end
else
if (kind == "bed") then
_M.g.fillStyle = "#dfe9e8"
_M.g:fillRect(0, 0, w_, 13)
_M.g.fillStyle = "#9fb8bb"
_M.g:fillRect(0, 11, w_, 5)
_M.g.fillStyle = "#f7fbfa"
_M.rr(_M.g, 5, (-5), 26, 9, 4)
fill(_M.g)
_M.g.strokeStyle = "#8aa0a5"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo(10, 14)
_M.g:lineTo((w_ - 14), (h - 8))
_M.g:moveTo((w_ - 10), 14)
_M.g:lineTo(14, (h - 8))
_M.g:stroke()
_M.g.fillStyle = "#222b30"
do
local _t58, _t59 = ITER(ARR({[0] = 12, ((w_ - 12))}, 2)), 0
while _t59 < _t58.n do
local k
k = _t58[_t59]
_t59 = _t59 + 1
do
_M.g:beginPath()
_M.g:arc(k, (h - 5), 5, 0, _M.TAU)
fill(_M.g)
end
end
end
_M.g.fillStyle = "rgba(120,20,28,.7)"
_M.g:beginPath()
_M.g:ellipse((w_ * 0.6), 4, 18, 5, 0, 0, _M.TAU)
fill(_M.g)
else
if (kind == "desk") then
_M.g.fillStyle = "#4a3a30"
_M.g:fillRect(4, 8, (w_ - 8), (h - 8))
_M.g.fillStyle = "#2c221c"
_M.g:fillRect((w_ * 0.34), 14, (w_ * 0.3), (h - 14))
_M.g.fillStyle = "#5c493c"
do
local _t60, _t61 = ITER(ARR({[0] = 9, ((w_ * 0.68))}, 2)), 0
while _t61 < _t60.n do
local k
k = _t60[_t61]
_t61 = _t61 + 1
do
do
local y
y = 13
while true do
if not LT(y, (h - 10)) then break end
do
_M.g:fillRect(k, y, (w_ * 0.22), 13)
end
y = (y + 17)
end
end
end
end
end
_M.g.fillStyle = "#a07a56"
_M.g:fillRect((-5), (-1), (w_ + 10), 8)
_M.g.fillStyle = "#d0a478"
_M.g:fillRect((-5), (-1), (w_ + 10), 2.4)
else
if (kind == "sofa") then
_M.g.fillStyle = "#6a2f3c"
_M.rr(_M.g, (-6), 0, (w_ + 12), (h - 5), 9)
fill(_M.g)
_M.g.fillStyle = "#8c4250"
_M.rr(_M.g, 8, (h * 0.42), (w_ - 16), (h * 0.3), 6)
fill(_M.g)
_M.g.fillStyle = "#a9566a"
_M.g:fillRect(0, 0, w_, 4)
_M.g.fillStyle = "#4e2230"
_M.g:fillRect(((w_ / 2) - 1.5), (h * 0.42), 3, (h * 0.3))
_M.rr(_M.g, (-9), (h * 0.3), 15, (h * 0.6), 6)
fill(_M.g)
_M.rr(_M.g, (w_ - 6), (h * 0.3), 15, (h * 0.6), 6)
fill(_M.g)
else
if (kind == "tank") then
_M.g.fillStyle = "#54606c"
_M.rr(_M.g, 0, 0, w_, (h - 6), 7)
fill(_M.g)
_M.g.fillStyle = "#7a8a98"
_M.g:fillRect((-2), (-1), (w_ + 4), 5)
_M.g.fillStyle = "#3c4650"
do
local k
k = 16
while true do
if not LT(k, (w_ - 8)) then break end
do
_M.g:fillRect(k, 9, 14, (h - 24))
end
k = (k + 26)
end
end
_M.g.fillStyle = "#20262c"
_M.g:fillRect(8, (h - 7), 12, 7)
_M.g:fillRect((w_ - 20), (h - 7), 12, 7)
else
if (kind == "pipe") then
local p
_M.g.strokeStyle = "#3a2a22"
_M.g.lineWidth = 4
_M.g:beginPath()
do
local _t62, _t63 = ITER(ARR({[0] = 12, ((w_ - 12))}, 2)), 0
while _t63 < _t62.n do
local k
k = _t62[_t63]
_t63 = _t63 + 1
do
_M.g:moveTo(k, 10)
_M.g:lineTo(k, 40)
end
end
end
_M.g:stroke()
p = _M.g:createLinearGradient(0, (-1), 0, 18)
p:addColorStop(0, "#e09058")
p:addColorStop(0.35, "#9a5a34")
p:addColorStop(1, "#3a1c10")
_M.g.fillStyle = p
_M.g:fillRect((-6), (-1), (w_ + 12), 18)
_M.g.fillStyle = "#c0784a"
_M.g:fillRect((-8), (-3), 9, 22)
_M.g:fillRect((w_ - 1), (-3), 9, 22)
else
if ((kind == "bench") or (kind == "train")) then
if (kind == "train") then
_M.g.fillStyle = "#c3ccd0"
_M.g:fillRect(0, 0, w_, Mmin(h, 70))
_M.g.fillStyle = _M.th.acc
_M.g:fillRect(0, 44, w_, 8)
_M.g.fillStyle = "#131b20"
do
local k
k = 10
while true do
if not LT(k, (w_ - 30)) then break end
do
_M.g:fillRect(k, 10, 34, 28)
end
k = (k + 44)
end
end
_M.g.fillStyle = "#eef3f4"
_M.g:fillRect((-2), (-1), (w_ + 4), 4)
if (h > 70) then
_M.g.fillStyle = "#5d676c"
_M.g:fillRect(8, 70, 8, (h - 70))
_M.g:fillRect((w_ - 16), 70, 8, (h - 70))
end
else
_M.g.fillStyle = "#6a5038"
_M.g:fillRect(0, 0, w_, 7)
_M.g:fillRect(0, (h * 0.45), w_, 8)
_M.g.fillStyle = "#98764f"
_M.g:fillRect(0, (-1), w_, 3)
_M.g.fillStyle = "#3c464a"
_M.g:fillRect(8, 4, 6, (h - 4))
_M.g:fillRect((w_ - 14), 4, 6, (h - 4))
end
else
local c
c = ((kind == "dumpster") and "#3f6d58" or "#8a6a48")
_M.g.fillStyle = c
_M.g:fillRect(0, 0, w_, h)
_M.g.fillStyle = _M.shade(c, 0.28)
_M.g:fillRect((-3), (-1), (w_ + 6), 6)
_M.g.fillStyle = "rgba(0,0,0,.22)"
do
local k
k = 14
while true do
if not LT(k, w_) then break end
do
_M.g:fillRect(k, 7, 3, (h - 7))
end
k = (k + ((kind == "dumpster") and 20 or 34))
end
end
if (kind ~= "dumpster") then
_M.g.strokeStyle = _M.shade(c, (-0.35))
_M.g.lineWidth = 4
_M.g:strokeRect(4, 9, (w_ - 8), (h - 13))
_M.g:beginPath()
_M.g:moveTo(5, 10)
_M.g:lineTo((w_ - 5), (h - 5))
_M.g:stroke()
else
_M.g.fillStyle = "#101418"
_M.g:fillRect(6, (h - 5), 10, 5)
_M.g:fillRect((w_ - 16), (h - 5), 10, 5)
end
end
end
end
end
end
end
end
end
end
end
end
_M.g:restore()
end
_M.cont = function(c, near)
local dn, G0
if T(c.hid) then
local nr, k
nr = (((Mabs((c.x - _M.run.pl.x)) < 190) and (Mabs((c.y - _M.run.pl.y)) < 150)) and (not T(_M.run.room.hot)))
if (T(nr) and (not LT(0, c.nr))) then
c.nr = _M.time
else
if (not T(nr)) then
c.nr = 0
end
end
k = (T(nr) and (MOD((_M.time - c.nr), 0.95) * 0.7) or MOD(((_M.time * 0.6) + (c.x * 0.01)), 1.6))
if T(nr) then
_M.g:save()
_M.g.globalCompositeOperation = "lighter"
_M.g.globalAlpha = 0.34
_M.g:drawImage(_M.K2.glow("#ffe39a"), (c.x - 30), (c.y - 40), 60, 52)
_M.g:restore()
end
if LT(k, 0.5) then
local a
a = (Msin(((k / 0.5) * math.pi)) * (T(nr) and 1.7 or 1))
_M.g:save()
_M.g.globalCompositeOperation = "lighter"
_M.g:translate(c.x, (c.y - 14))
_M.g:rotate((k * 2))
_M.g.strokeStyle = ("rgba(255,235,170," .. S(a) .. ")")
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:moveTo(((-9) * a), 0)
_M.g:lineTo((9 * a), 0)
_M.g:moveTo(0, ((-9) * a))
_M.g:lineTo(0, (9 * a))
_M.g:stroke()
_M.g:restore()
end
do return end
end
dn = c.done
_M.g:save()
_M.g:translate(c.x, c.y)
_M.g.globalAlpha = (T(dn) and 0.6 or 1)
if (not T(dn)) then
local nt, k, a, gl, col
do
local _t64 = _M.run.night
if T(_t64) then
_t64 = (not T(_M.D.CONTAINERS[c.k].sp))
end
nt = _t64
end
k = (T(nt) and 2 or _M.D.CONTAINERS[c.k].tier)
a = ((T(nt) and 0.62 or 0.35) + (0.2 * Msin(((_M.time * 3) + c.x))))
if T(nt) then
local l
l = _M.g:createLinearGradient(0, (-130), 0, 0)
l:addColorStop(0, "rgba(255,200,80,0)")
l:addColorStop(1, ("rgba(255,200,80," .. S((a * 0.5)) .. ")"))
_M.g.fillStyle = l
_M.g:fillRect((-13), (-130), 26, 130)
end
gl = _M.g:createRadialGradient(0, (-20), 2, 0, (-20), 46)
col = ((k == 2) and "255,190,70" or ((k == 1) and "110,190,255" or "255,255,255"))
gl:addColorStop(0, ("rgba(" .. S(col) .. "," .. S((a * (T(k) and 0.8 or 0.4))) .. ")"))
gl:addColorStop(1, ("rgba(" .. S(col) .. ",0)"))
_M.g.fillStyle = gl
_M.g:fillRect((-46), (-66), 92, 70)
end
G0 = _M.g
_M.K2.sprite(G0, (_M.S_ * _M.dpr), 78, 112, 8, function(gq)
local box
_M.g = gq
box = function(w_, h, c1, lid)
_M.g.fillStyle = c1
_M.g:fillRect(((-w_) / 2), (-h), w_, h)
_M.g.fillStyle = _M.shade(c1, 0.25)
_M.g:fillRect(((-w_) / 2), (-h), w_, 3)
_M.g.fillStyle = "rgba(0,0,0,.25)"
_M.g:fillRect(((w_ / 2) - 5), (-h), 5, h)
if T(dn) then
_M.g.fillStyle = "#120e16"
do
local _t66 = (((-w_) / 2) + 4)
local _t67 = ((-h) + 5)
local _t68 = (w_ - 8)
local _t65 = lid
if not T(_t65) then
_t65 = (h * 0.4)
end
_M.g:fillRect(_t66, _t67, _t68, _t65)
end
end
end
if (c.k == "trash") then
box(26, 34, "#5d6a72")
_M.g.fillStyle = "#7d8b93"
if T(dn) then
_M.g:save()
_M.g:translate(16, (-32))
_M.g:rotate(1)
_M.g:fillRect((-15), (-3), 30, 5)
_M.g:restore()
else
_M.g:fillRect((-16), (-39), 32, 6)
end
else
if (c.k == "box") then
box(34, 26, "#b98a55")
_M.g.fillStyle = "#e4cfa2"
_M.g:fillRect((-3), (-26), 6, (T(dn) and 6 or 26))
if T(dn) then
_M.g.fillStyle = "#cfa069"
_M.g:beginPath()
_M.g:moveTo((-17), (-26))
_M.g:lineTo((-29), (-36))
_M.g:lineTo((-25), (-38))
_M.g:lineTo((-13), (-26))
_M.g:moveTo(17, (-26))
_M.g:lineTo(29, (-36))
_M.g:lineTo(25, (-38))
_M.g:lineTo(13, (-26))
fill(_M.g)
end
else
if (c.k == "car") then
_M.carBody((ARR({[0] = "#8a4444", "#4a6a88", "#5f6f58", ("#7a6a8c")}, 4))[MOD(Mabs(I0(c.x)), 4)], dn, false, false)
else
if (c.k == "shelf") then
box(48, 58, "#4b6166", 14)
do
local y
y = (-50)
while true do
if not LT(y, (-6)) then break end
do
_M.g.fillStyle = "#8ba6a2"
_M.g:fillRect((-24), (y + 12), 48, 3)
if (not T(dn)) then
do
local k
k = (-20)
while true do
if not LT(k, 18) then break end
do
_M.g.fillStyle = (ARR({[0] = "#e0705d", "#f0c65e", ("#84c6a4")}, 3))[MOD(Mabs((k + y)), 3)]
_M.g:fillRect(k, (y + 2), 8, 10)
end
k = (k + 11)
end
end
end
end
y = (y + 16)
end
end
else
if (c.k == "vending") then
box(40, 72, "#c8433c", 20)
_M.g.fillStyle = (T(dn) and "#1a1418" or "#eafcff")
_M.g:fillRect((-15), (-66), 24, 40)
if (not T(dn)) then
do
local y
y = 0
while true do
if not LT(y, 3) then break end
do
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
_M.g.fillStyle = (ARR({[0] = "#4d9fe0", "#e7b24a", ("#5bbd7d")}, 3))[MOD((y + k), 3)]
_M.g:fillRect(((-12) + (k * 7)), ((-62) + (y * 13)), 5, 9)
end
k = k + 1
end
end
end
y = y + 1
end
end
end
_M.g.fillStyle = "#2a1416"
_M.g:fillRect((-15), (-20), 24, 10)
else
if (c.k == "locker") then
box(38, 66, "#5a7f9e", 0)
_M.g.strokeStyle = "#2f4a60"
_M.g.lineWidth = 2
_M.g:strokeRect((-18), (-64), 18, 62)
_M.g:strokeRect(0, (-64), 18, 62)
_M.g.fillStyle = "#2f4a60"
do
local _t69, _t70 = ITER(ARR({[0] = (-14), (4)}, 2)), 0
while _t70 < _t69.n do
local k
k = _t69[_t70]
_t70 = _t70 + 1
do
do
local q
q = 0
while true do
if not LT(q, 3) then break end
do
_M.g:fillRect(k, ((-58) + (q * 4)), 10, 1.6)
end
q = q + 1
end
end
end
end
end
if T(dn) then
_M.g.fillStyle = "#10141a"
_M.g:fillRect(1, (-63), 16, 60)
_M.g.fillStyle = "#6d93b3"
_M.g:fillRect(17, (-64), 9, 62)
end
else
if (c.k == "medkit") then
box(34, 28, "#f3f1ea")
_M.g.fillStyle = "#e4443e"
_M.g:fillRect((-3), (-22), 6, 16)
_M.g:fillRect((-8), (-17), 16, 6)
else
if (c.k == "safe") then
box(42, 44, "#4f5560", 0)
_M.g.fillStyle = "#7b838f"
_M.rr(_M.g, (-17), (-39), 34, 34, 3)
fill(_M.g)
_M.g.fillStyle = (T(dn) and "#15161b" or "#ffcf5a")
if T(dn) then
_M.g:fillRect((-14), (-36), 28, 28)
else
_M.g:beginPath()
_M.g:arc(0, (-22), 8, 0, _M.TAU)
fill(_M.g)
_M.g.strokeStyle = "#6a4c10"
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:moveTo(0, (-22))
_M.g:lineTo(5, (-26))
_M.g:stroke()
end
else
if (c.k == "stash") then
_M.g.fillStyle = "#2a1c14"
_M.g:fillRect((-22), (-3), 44, 4)
box(38, 22, "#6a4a7a", 9)
_M.g.fillStyle = "#e8c06a"
do
local _t71, _t72 = ITER(ARR({[0] = (-19), (-3), (13)}, 3)), 0
while _t72 < _t71.n do
local k
k = _t71[_t72]
_t72 = _t72 + 1
do
_M.g:fillRect(k, (-22), 5, 22)
end
end
end
if (not T(dn)) then
_M.g.fillStyle = "#fff2c0"
_M.g:fillRect((-3), (-14), 6, 6)
end
else
if (c.k == "arms") then
box(72, 30, "#4d5c38", 11)
_M.g.fillStyle = "#d8c88a"
_M.g:fillRect((-10), (-20), 20, 8)
_M.g.fillStyle = "#23291a"
do
local _t73, _t74 = ITER(ARR({[0] = (-30), (24)}, 2)), 0
while _t74 < _t73.n do
local k
k = _t73[_t74]
_t74 = _t74 + 1
do
_M.g:fillRect(k, (-24), 6, 12)
end
end
end
if T(dn) then
_M.g.fillStyle = "#3a4042"
_M.g:fillRect((-26), (-35), 46, 4)
end
else
if (c.k == "aidbox") then
_M.g.strokeStyle = "#3a2018"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:arc(0, (-30), 9, math.pi, 0)
_M.g:stroke()
box(42, 30, "#6a3a28", 9)
_M.g.fillStyle = "#f4ead8"
_M.g:beginPath()
_M.g:arc(0, (-14), 9, 0, _M.TAU)
fill(_M.g)
_M.g.fillStyle = "#1f9a5a"
_M.g:fillRect((-2), (-20), 4, 12)
_M.g:fillRect((-6), (-16), 12, 4)
else
if (c.k == "vault") then
box(54, 58, "#3a3f48", 0)
_M.g.fillStyle = "#5a626e"
_M.rr(_M.g, (-23), (-53), 46, 46, 3)
fill(_M.g)
_M.g.fillStyle = (T(dn) and "#121318" or "#ffb43c")
if T(dn) then
_M.g:fillRect((-19), (-49), 38, 38)
else
local bl
_M.g:beginPath()
_M.g:arc(0, (-30), 11, 0, _M.TAU)
fill(_M.g)
_M.g.strokeStyle = "#4a2c08"
_M.g.lineWidth = 3
_M.g:beginPath()
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
_M.g:moveTo(0, (-30))
_M.g:lineTo((Mcos(((k * 2.1) + 0.4)) * 9), ((-30) + (Msin(((k * 2.1) + 0.4)) * 9)))
end
k = k + 1
end
end
_M.g:stroke()
bl = (Msin((_M.time * 6)) > 0)
_M.g.strokeStyle = (bl and "#ff3b30" or "#7a201a")
_M.g.lineWidth = 1.6
_M.g:beginPath()
_M.g:moveTo((-60), (-4))
_M.g:lineTo((-26), (-8))
_M.g:moveTo(26, (-8))
_M.g:lineTo(60, (-4))
_M.g:stroke()
_M.g.fillStyle = (bl and "#ff3b30" or "#5a1a16")
_M.g:beginPath()
_M.g:arc(20, (-62), 4, 0, _M.TAU)
fill(_M.g)
end
else
if (c.k == "stashed") then
_M.g.fillStyle = "#3f5a4a"
_M.rr(_M.g, (-19), (-36), 38, 36, 9)
fill(_M.g)
_M.g.fillStyle = "#587a66"
_M.rr(_M.g, (-15), (T(dn) and (-46) or (-37)), 30, 14, 6)
fill(_M.g)
_M.g.fillStyle = "#2a3c32"
_M.g:fillRect((-13), (-18), 26, 13)
_M.g.fillStyle = "#e8c06a"
_M.g:fillRect((-3), (-24), 6, 6)
else
if (c.k == "relief") then
_M.g.fillStyle = "#c5301f"
_M.g:fillRect((-24), (-34), 48, 34)
_M.g.fillStyle = "#e8503c"
_M.g:fillRect((-24), (-34), 48, 6)
_M.g.fillStyle = "#fff"
_M.g:fillRect((-4), (-27), 8, 20)
_M.g:fillRect((-10), (-21), 20, 8)
if (not T(dn)) then
_M.g.fillStyle = "#f4eee2"
_M.g:beginPath()
_M.g:moveTo((-40), (-36))
_M.g:quadraticCurveTo((-10), (-58), 30, (-40))
_M.g:quadraticCurveTo(44, (-30), 38, (-20))
_M.g:lineTo(26, (-32))
_M.g:lineTo((-24), (-34))
fill(_M.g)
else
_M.g.fillStyle = "#2a0c08"
_M.g:fillRect((-20), (-32), 40, 7)
end
else
if (c.k == "habit") then
_M.g.fillStyle = "#2a2433"
_M.g:fillRect((-4), (-46), 8, 46)
_M.g:fillRect((-14), (-5), 28, 5)
_M.g.fillStyle = (T(dn) and "#5a5468" or "#ffb84a")
_M.g:fillRect((-19), (-78), 38, 34)
_M.g.fillStyle = "#2a1d2c"
_M.g:beginPath()
_M.g:arc(0, (-61), 11, 0, _M.TAU)
fill(_M.g)
_M.g.fillStyle = (T(dn) and "#7a7488" or "#fff0c8")
_M.g:beginPath()
_M.g:arc(0, (-61), 5, 0, _M.TAU)
fill(_M.g)
if (not T(dn)) then
local q
_M.g.strokeStyle = "#ffe08a"
_M.g.lineWidth = 2.5
q = MOD((_M.time * 1.4), 1)
do
local _t75, _t76 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t76 < _t75.n do
local d
d = _t75[_t76]
_t76 = _t76 + 1
do
_M.g.globalAlpha = (1 - q)
_M.g:beginPath()
_M.g:arc((d * 14), (-61), (8 + (q * 13)), (LT(0, d) and (-0.8) or (math.pi - 0.8)), (LT(0, d) and 0.8 or (math.pi + 0.8)))
_M.g:stroke()
end
end
end
_M.g.globalAlpha = 1
end
else
if (c.k == "gbox") then
if (not T(dn)) then
_M.g.fillStyle = "#c8955a"
_M.g:fillRect((-17), (-28), 34, 28)
_M.g.fillStyle = "#e4bd84"
_M.g:fillRect((-17), (-28), 34, 5)
_M.g.fillStyle = "#e8402c"
_M.g:fillRect((-4), (-28), 8, 28)
_M.g.fillStyle = "#fff"
_M.g:fillRect((-2), (-20), 4, 9)
_M.g:fillRect((-2), (-8), 4, 4)
end
else
if (c.k == "gdoor") then
_M.g.fillStyle = "#3a2a24"
_M.g:fillRect((-24), (-82), 48, 82)
_M.g.fillStyle = (T(c.lock) and "#5a6a72" or "#2f9a8a")
_M.g:fillRect((-19), (-77), 38, 77)
_M.g.fillStyle = "#ffe9b0"
_M.g:fillRect((-9), (-66), 18, 10)
_M.g.fillStyle = "#ffd52e"
_M.g:fillRect(10, (-38), 5, 6)
if T(dn) then
_M.g.fillStyle = "#c8955a"
_M.g:fillRect((-13), (-18), 26, 18)
_M.g.fillStyle = "#e8402c"
_M.g:fillRect((-3), (-18), 6, 18)
end
else
if (c.k == "ghurt") then
if (not T(dn)) then
local q
_M.g.fillStyle = "#7a8ab0"
_M.g:fillRect((-26), (-10), 34, 10)
_M.g.fillStyle = "#c8a070"
_M.g:fillRect(6, (-26), 14, 18)
_M.g.fillStyle = "#f0c4a0"
_M.g:beginPath()
_M.g:arc(14, (-31), 8, 0, _M.TAU)
fill(_M.g)
_M.g.fillStyle = "#4a3028"
_M.g:fillRect(6, (-40), 15, 6)
_M.g.fillStyle = "#e4332f"
_M.g:fillRect((-14), (-11), 8, 5)
q = Mabs(Msin((_M.time * 3)))
_M.g.fillStyle = "#e4332f"
_M.g:fillRect((-2), ((-62) - (q * 4)), 6, 16)
_M.g:fillRect((-7), ((-57) - (q * 4)), 16, 6)
end
else
if (c.k == "gwall") then
if (not T(dn)) then
_M.g.fillStyle = "#7a7078"
_M.g:fillRect((-32), (-104), 64, 104)
_M.g.fillStyle = "#958a92"
do
local y
y = 0
while true do
if not LT(y, 6) then break end
do
do
local x
x = 0
while true do
if not LT(x, 3) then break end
do
_M.g:fillRect((((-31) + (x * 21)) + (MOD(y, 2) * 6)), ((-103) + (y * 17)), 18, 14)
end
x = x + 1
end
end
end
y = y + 1
end
end
_M.g.strokeStyle = "#1c1620"
_M.g.lineWidth = 3.5
_M.g:beginPath()
_M.g:moveTo((-12), (-98))
_M.g:lineTo(3, (-72))
_M.g:lineTo((-9), (-50))
_M.g:lineTo(9, (-28))
_M.g:lineTo((-2), (-4))
_M.g:moveTo(3, (-72))
_M.g:lineTo(20, (-60))
_M.g:stroke()
else
_M.g.fillStyle = "#7a7078"
do
local i
i = 0
while true do
if not LT(i, 7) then break end
do
_M.g:fillRect(((-34) + (i * 10)), ((-8) - MOD((i * 5), 13)), 12, (9 + MOD((i * 5), 13)))
end
i = i + 1
end
end
end
else
if (c.k == "note") then
_M.g.fillStyle = "#6a4a34"
_M.g:fillRect((-20), (-24), 40, 24)
_M.g.fillStyle = "#8a6448"
_M.g:fillRect((-22), (-27), 44, 4)
if (not T(dn)) then
_M.g:save()
_M.g:translate(0, (-36))
_M.g:rotate((-0.12))
_M.g.fillStyle = "#f6ecd4"
_M.g:fillRect((-11), (-12), 22, 25)
_M.g.fillStyle = "#6a5a4c"
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
_M.g:fillRect((-8), ((-8) + (k * 5)), (16 - (MOD(k, 2) * 5)), 1.6)
end
k = k + 1
end
end
_M.g:restore()
end
else
if (c.k == "mailbox") then
box(30, 40, "#e2703a", 0)
_M.g.fillStyle = "#5a2412"
_M.g:fillRect((-10), (-33), 20, 4)
_M.g.fillStyle = "#fff4e0"
if T(dn) then
_M.g:fillRect((-7), (-40), 14, 9)
else
_M.g:fillRect((-9), (-22), 18, 10)
_M.g.fillStyle = "#e2703a"
_M.g:fillRect((-1), (-22), 2, 10)
end
_M.g.fillStyle = "#6a5a52"
_M.g:fillRect((-3), (-2), 6, 2)
else
if (c.k == "relay") then
local on
_M.g.strokeStyle = "#8f98a3"
_M.g.lineWidth = 4
_M.g:beginPath()
_M.g:moveTo((-10), 0)
_M.g:lineTo(0, (-56))
_M.g:lineTo(10, 0)
_M.g:moveTo((-7), (-18))
_M.g:lineTo(7, (-18))
_M.g:moveTo((-14), (-56))
_M.g:lineTo(14, (-56))
_M.g:stroke()
_M.g.fillStyle = "#343b46"
_M.g:fillRect((-12), (-30), 24, 20)
do
local _t77 = dn
if not T(_t77) then
_t77 = (Msin((_M.time * 5)) > 0.4)
end
on = _t77
end
_M.g.fillStyle = (T(dn) and "#3fe0b8" or (T(on) and "#ff5a4a" or "#5a2a28"))
_M.g:beginPath()
_M.g:arc(0, (-62), 5, 0, _M.TAU)
fill(_M.g)
_M.g:fillRect((-7), (-24), 14, 3)
if T(dn) then
_M.g.strokeStyle = "rgba(63,224,184,.7)"
_M.g.lineWidth = 2
do
local _t78, _t79 = ITER(ARR({[0] = 10, (17)}, 2)), 0
while _t79 < _t78.n do
local q
q = _t78[_t79]
_t79 = _t79 + 1
do
_M.g:beginPath()
_M.g:arc(0, (-62), q, (-2.4), (-0.7))
_M.g:stroke()
end
end
end
end
else
if (c.k == "armory") then
_M.g.fillStyle = "#26303f"
_M.g:fillRect((-34), (-84), 68, 84)
_M.g.fillStyle = (T(dn) and "#0d1118" or "#3d4d66")
_M.g:fillRect((-29), (-79), 58, 79)
if T(dn) then
_M.g.strokeStyle = "#5b6b84"
_M.g.lineWidth = 3
do
local _t80, _t81 = ITER(ARR({[0] = (-15), 0, (15)}, 3)), 0
while _t81 < _t80.n do
local k
k = _t80[_t81]
_t81 = _t81 + 1
do
_M.g:beginPath()
_M.g:moveTo(k, (-66))
_M.g:lineTo(k, (-20))
_M.g:stroke()
end
end
end
else
_M.g.strokeStyle = "#26303f"
_M.g.lineWidth = 3
_M.g:strokeRect((-24), (-74), 22, 68)
_M.g:strokeRect(2, (-74), 22, 68)
_M.g.fillStyle = (T(c.lock) and "#ff4b3c" or "#3fe0b8")
_M.g:beginPath()
_M.g:arc(0, (-40), 5, 0, _M.TAU)
fill(_M.g)
end
_M.g.fillStyle = (T(c.lock) and "#ff7a6a" or "#cfe2ff")
_M.g.font = "14px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g:fillText((T(c.lock) and "잠김" or "무기고"), 0, (-90))
else
if (c.k == "event") then
if (c.ev == "van") then
_M.g.fillStyle = "#d8d3c8"
_M.g:fillRect((-52), (-66), 72, 56)
_M.g.fillStyle = "#2f8f7c"
_M.g:fillRect((-52), (-44), 72, 9)
_M.g:beginPath()
_M.g:moveTo(22, (-54))
_M.g:lineTo(42, (-52))
_M.g:lineTo(54, (-30))
_M.g:lineTo(54, (-10))
_M.g:lineTo(22, (-10))
fill(_M.g)
_M.g.fillStyle = "#18222a"
_M.g:beginPath()
_M.g:moveTo(27, (-49))
_M.g:lineTo(40, (-47))
_M.g:lineTo(48, (-31))
_M.g:lineTo(27, (-31))
fill(_M.g)
_M.g.fillStyle = "#0c0a10"
do
local _t82, _t83 = ITER(ARR({[0] = (-34), (36)}, 2)), 0
while _t83 < _t82.n do
local k
k = _t82[_t83]
_t83 = _t83 + 1
do
_M.g:beginPath()
_M.g:arc(k, (-9), 10, 0, _M.TAU)
fill(_M.g)
end
end
end
else
if (c.ev == "vend") then
box(42, 76, "#4a4f66", 0)
_M.g.fillStyle = (T(dn) and "#14131c" or "#23283c")
_M.g:fillRect((-16), (-70), 24, 44)
if (not T(dn)) then
_M.g.fillStyle = "#ffd45e"
_M.g:beginPath()
_M.g:arc(13, (-44), 3.6, 0, _M.TAU)
fill(_M.g)
_M.g.globalAlpha = 0.25
_M.g:beginPath()
_M.g:arc(13, (-44), (11 + (Msin((_M.time * 5)) * 2)), 0, _M.TAU)
fill(_M.g)
_M.g.globalAlpha = 1
end
else
_M.g.fillStyle = "#3f6a8a"
_M.rr(_M.g, (-15), (-34), 30, 34, 9)
fill(_M.g)
_M.g.fillStyle = "#2c4c66"
_M.rr(_M.g, (-11), (-17), 22, 14, 4)
fill(_M.g)
_M.g.strokeStyle = "#2c4c66"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:arc(0, (-35), 7, math.pi, 0)
_M.g:stroke()
_M.g.fillStyle = "#fff4e0"
_M.g:fillRect(6, (-31), 10, 6)
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
_M.g = G0
end, OBJ({id = ((((("ct" .. S(_M.run.room.id)) .. "_") .. S(I0(c.x))) .. "_") .. S(I0(c.y))), tag = ((S(c.k) .. (T(dn) and "d" or "")) .. (T(c.lock) and "l" or "")), every = OR((OBJ({event = 6, vault = 6, relay = 6}, _K[5]))[c.k], 40), ink = "#0a0710", r = 1, rim = "rgba(255,214,170,.0)", sh = "rgba(24,12,46,.42)"}, _K[6]))
_M.g.globalAlpha = 1
_M.g:restore()
if ((not T(dn)) and (c.k == "event")) then
local b
_M.g.fillStyle = "#ffcf5a"
_M.g.font = "30px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g.lineWidth = 4
_M.g.strokeStyle = "rgba(15,8,18,.8)"
b = (Msin((_M.time * 4)) * 3)
_M.g:strokeText("?", c.x, ((c.y - 92) + b))
_M.g:fillText("?", c.x, ((c.y - 92) + b))
end
if (LT(0, c.prog) and (not T(dn))) then
_M.g.strokeStyle = "rgba(0,0,0,.5)"
_M.g.lineWidth = 6
_M.g:beginPath()
_M.g:arc(c.x, (c.y - 88), 13, 0, _M.TAU)
_M.g:stroke()
_M.g.strokeStyle = "#fff"
_M.g.lineWidth = 4
_M.g:beginPath()
_M.g:arc(c.x, (c.y - 88), 13, ((-_M.TAU) / 4), (((-_M.TAU) / 4) + (_M.TAU * Mmin(1, c.prog))))
_M.g:stroke()
else
if T(near) then
local b
b = (Msin((_M.time * 6)) * 2)
_M.g.fillStyle = "#fff"
_M.g:beginPath()
_M.g:moveTo((c.x - 7), ((c.y - 86) + b))
_M.g:lineTo((c.x + 7), ((c.y - 86) + b))
_M.g:lineTo(c.x, ((c.y - 76) + b))
fill(_M.g)
end
end
end
_M.crack = function(q)
local d, j, a
if T(q.gone) then
do return end
end
d = (3 - q.hp)
j = (LT(0, q.wob) and (Msin((_M.time * 60)) * 2) or 0)
if LT(0, q.wob) then
q.wob = (q.wob - (1 / 60))
end
_M.g:save()
_M.g:translate((q.x + j), 0)
_M.g.fillStyle = _M.shade(_M.th.wall[0], 0.1)
_M.g:beginPath()
_M.g:moveTo((-26), 0)
_M.g:lineTo((-29), (-44))
_M.g:lineTo((-20), (-92))
_M.g:lineTo(10, (-100))
_M.g:lineTo(27, (-76))
_M.g:lineTo(29, (-20))
_M.g:lineTo(23, 0)
fill(_M.g)
_M.g.strokeStyle = "rgba(8,4,12,.85)"
_M.g.lineWidth = 2.4
_M.g:beginPath()
do
local _t84, _t85 = ITER(ARR({[0] = ARR({[0] = 0, (-96), (-7), (-72), 5, (-52), (-6), (-30), 3, (0)}, 10), ARR({[0] = 5, (-52), 22, ((-62))}, 4), ARR({[0] = (-6), (-30), (-24), ((-40))}, 4), (ARR({[0] = (-7), (-72), (-22), ((-80))}, 4))}, 4)), 0
while _t85 < _t84.n do
local l
l = _t84[_t85]
_t85 = _t85 + 1
do
_M.g:moveTo(l[0], l[1])
do
local i
i = 2
while true do
if not LT(i, LEN(l)) then break end
do
_M.g:lineTo(l[i], l[(i + 1)])
end
i = (i + 2)
end
end
end
end
end
_M.g:stroke()
a = (0.5 + (0.35 * Msin((_M.time * 2.2))))
_M.g.globalCompositeOperation = "lighter"
_M.g.strokeStyle = ("rgba(255,215,130," .. S(((0.45 + (0.25 * d)) + (a * 0.2))) .. ")")
_M.g.lineWidth = (1.2 + (d * 1.6))
_M.g:beginPath()
_M.g:moveTo(0, (-94))
_M.g:lineTo((-7), (-72))
_M.g:lineTo(5, (-52))
_M.g:lineTo((-6), (-30))
_M.g:lineTo(3, (-4))
_M.g:stroke()
_M.g.globalAlpha = ((0.35 * a) + (0.15 * d))
_M.g:drawImage(_M.K2.glow("#ffd27a"), (-44), (-96), 88, 96)
_M.g:restore()
if (Mrandom() < 0.05) then
_M.P((q.x + _M.rnd((-12), 12)), (-_M.rnd(30, 90)), OBJ({c = "#cbb89a", vx = 0, vy = 10, g = 300, r = 1.6, life = 0.7}, _K[7]))
end
end
_M.radio = function(q)
local on, j
on = LT(0, q.ring)
j = (on and (Msin((_M.time * 70)) * 1.2) or 0)
_M.g.strokeStyle = "#4a3324"
_M.g.lineWidth = 4
_M.g:beginPath()
do
local _t86, _t87 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t87 < _t86.n do
local s
s = _t86[_t87]
_t87 = _t87 + 1
do
_M.g:moveTo((s * 15), (-24))
_M.g:lineTo((s * 19), 0)
end
end
end
_M.g:moveTo((-17), (-10))
_M.g:lineTo(17, (-10))
_M.g:stroke()
_M.g.fillStyle = "#7a5638"
_M.g:fillRect((-23), (-28), 46, 5)
_M.g:translate(j, 0)
_M.g.strokeStyle = "#c9ccd2"
_M.g.lineWidth = 1.6
_M.g:beginPath()
_M.g:moveTo(17, (-58))
_M.g:lineTo(31, (-88))
_M.g:stroke()
_M.g.strokeStyle = "#2a2430"
_M.g.lineWidth = 3.5
_M.g:beginPath()
_M.g:moveTo((-17), (-58))
_M.g:lineTo((-17), (-66))
_M.g:lineTo(13, (-66))
_M.g:lineTo(13, (-58))
_M.g:stroke()
_M.g.fillStyle = ((T(q.used) and (not on)) and "#7a6a3a" or "#d9b13c")
_M.rr(_M.g, (-27), (-59), 54, 31, 4)
fill(_M.g)
_M.g.fillStyle = "rgba(0,0,0,.28)"
_M.g:fillRect((-27), (-33), 54, 5)
do
local _t88, _t89 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t89 < _t88.n do
local s
s = _t88[_t89]
_t89 = _t89 + 1
do
_M.g.fillStyle = "#1b1720"
_M.g:beginPath()
_M.g:arc((s * 16), (-43), 9, 0, _M.TAU)
fill(_M.g)
_M.g.strokeStyle = "#6b6672"
_M.g.lineWidth = 1.4
_M.g:beginPath()
_M.g:arc((s * 16), (-43), (6 + (on and (Mabs(Msin((_M.time * 22))) * 2) or 0)), 0, _M.TAU)
_M.g:stroke()
end
end
end
_M.g.fillStyle = "#1b1720"
_M.g:fillRect((-5), (-53), 10, 7)
_M.g:fillRect((-5), (-43), 10, 9)
_M.g.fillStyle = ((on and (Msin((_M.time * 18)) > 0)) and "#ff5a3c" or "#ffefb8")
_M.g:fillRect((-4), (-52), 8, 2.4)
if (not T(q.used)) then
_M.g.fillStyle = ("rgba(255,80,60," .. S((0.35 + (0.65 * (0.5 + (0.5 * Msin((_M.time * 4))))))) .. ")")
_M.g:beginPath()
_M.g:arc(0, (-38.5), 2.8, 0, _M.TAU)
fill(_M.g)
end
if on then
local k
k = MOD((_M.time * 2), 1)
_M.g.strokeStyle = ("rgba(255,200,80," .. S((0.75 - (k * 0.7))) .. ")")
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:arc(0, (-44), (34 + (k * 90)), 0, _M.TAU)
_M.g:stroke()
end
end
_M.bell = function(q)
local B, on
B = function(x, y, w_, h, c)
_M.g.fillStyle = c
_M.g:fillRect(x, y, w_, h)
end
on = (((not T(q.used)) and (not LT(0, q.cd))) and _M.run.gate)
_M.g:save()
_M.g:translate((q.x + (LT(0, q.wob) and (Msin((_M.time * 60)) * 2) or 0)), 0)
if T(on) then
_M.g:save()
_M.g.globalCompositeOperation = "lighter"
_M.g.globalAlpha = (0.5 + (0.3 * Msin((_M.time * 6))))
_M.g:drawImage(_M.K2.glow("rgb(120,240,220)"), (-52), (-100), 104, 104)
_M.g:restore()
end
_M.g.globalAlpha = (T(q.used) and 0.45 or 1)
B((-23), (-4), 46, 4, "#0a0710")
if (q.b == "manager") then
B((-22), (-38), 44, 38, "#1b7a6a")
B((-24), (-42), 48, 6, "#f0e6d0")
B((-10), (-52), 20, 10, "#ffd23f")
B((-13), (-44), 26, 3, "#a87a1c")
B((-2), (-56), 4, 5, "#ffd23f")
else
if (q.b == "butcher") then
B((-20), (-34), 40, 34, "#c8d0da")
B((-24), (-40), 48, 7, "#8490a0")
B((-14), (-62), 28, 22, "#fff")
B((-2), (-58), 3, 12, "#e8402c")
B((-17), (-65), 34, 4, "#e8402c")
else
if (q.b == "driver") then
B((-3), (-74), 6, 74, "#4a525c")
B((-12), (-98), 24, 42, "#1a1a22")
B((-7), (-93), 14, 14, (T(on) and "#ff3b22" or "#5a1a14"))
B((-7), (-75), 14, 14, "#173a24")
else
if (q.b == "nurse") then
B((-3), (-58), 6, 58, "#c0ccd4")
B((-15), (-84), 30, 28, "#f4f8f8")
B((-7), (-77), 14, 14, (T(on) and "#ff5a72" or "#8a3a48"))
B((-15), (-84), 30, 4, "#5ab0c0")
else
if (q.b == "captain") then
B((-3), (-56), 6, 56, "#5a4a34")
_M.g.fillStyle = "#ffd23f"
_M.g:beginPath()
_M.g:moveTo((-20), (-64))
_M.g:lineTo(8, (-68))
_M.g:lineTo(26, (-80))
_M.g:lineTo(26, (-50))
_M.g:lineTo(8, (-60))
_M.g:lineTo((-20), (-60))
fill(_M.g)
B((-24), (-66), 6, 8, "#a87a1c")
else
B((-3), (-68), 6, 68, "#3a3a48")
B((-14), (-5), 28, 5, "#3a3a48")
B((-8), (-92), 16, 24, "#8a90a0")
B((-8), (-86), 16, 2, "#4a4e5c")
B((-8), (-80), 16, 2, "#4a4e5c")
B((-8), (-66), 16, 3, (T(on) and "#7dffb0" or "#2a4034"))
end
end
end
end
end
_M.g.globalAlpha = 1
if (not T(q.used)) then
do
local i
i = 0
while true do
if not LT(i, q.n) then break end
do
B(((-9) + (i * 7)), 5, 5, 4, (LT(0, q.cd) and "#6a6472" or "#7dffe0"))
end
i = i + 1
end
end
end
_M.g:restore()
end
_M.pal = function(a)
local past, wp, gun, o, L
past = _M.D.FOLK[a.k].past
wp = OR((OBJ({hajun = "crowbar", soyul = "knife", taesik = "hammer", dongsu = "crowbar", okja = "bat", minjae = "bat"}, _K[8]))[a.k], "crowbar")
gun = (a.k == "hajun")
o = OBJ({ph = (a.w * 0.055), run = ((T(a.run) and (not LT(0, a.act))) and 1 or 0), t = _M.time, wep = wp, ready = (LT(a.cd, 0.5) and 1 or 0)}, _K[9])
if LT(0, a.act) then
local q
q = (1 - (a.act / 0.35))
if gun then
o.gun = "pistol"
o.gunA = 0
else
o.atk = OBJ({c = ((a.k == "taesik") and 3 or 1), q = q}, _K[10])
end
end
L = _M.palLook(a.k)
_M.g:save()
_M.g.fillStyle = "rgba(0,0,0,.3)"
_M.g:beginPath()
_M.g:ellipse(a.x, (a.y + 1), 15, 4, 0, 0, _M.TAU)
fill(_M.g)
_M.g:translate(a.x, a.y)
_M.K2.sprite(_M.g, (_M.S_ * _M.dpr), 92, 112, 22, function(c)
c:scale(a.dir, 1)
_M.hero(c, L, o)
end, OBJ({ink = "#08050d", r = 1.7, rim = _M.th.rim, rx = 2, sh = _M.th.sh, id = "pal", tag = (S(a.dir) .. (LT(0, a.act) and "a" or "")), every = (LT(0, a.act) and 1 or 0)}, _K[11]))
_M.g.font = "12px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g.lineWidth = 3
_M.g.strokeStyle = "rgba(15,8,18,.85)"
_M.g:strokeText(_M.D.FOLK[a.k].name, 0, (-78))
_M.g.fillStyle = "#a8ffd8"
_M.g:fillText(_M.D.FOLK[a.k].name, 0, (-78))
_M.g:restore()
end
_M.prop = function(q)
if (q.k == "iv") then
do
return _M.iv(q)
end
end
if (q.k == "crack") then
do
return _M.crack(q)
end
end
if (q.k == "bell") then
do
return _M.bell(q)
end
end
if (q.k == "valve") then
do
return _M.valve(q)
end
end
if (q.k == "class") then
do
return _M.classD(q)
end
end
_M.g:save()
_M.g:translate(q.x, 0)
if (q.k == "radio") then
_M.radio(q)
else
if (q.k == "car") then
local on, bl
on = LT(0, q.ring)
bl = (on and (Msin((_M.time * 18)) > 0))
_M.K2.sprite(_M.g, (_M.S_ * _M.dpr), 78, 76, 8, function(gq)
local G0
G0 = _M.g
_M.g = gq
_M.carBody(((T(q.used) and (not on)) and "#8f7a3c" or "#d9a92c"), false, bl, true)
_M.g = G0
end, OBJ({id = ((("pc" .. S(_M.run.room.id)) .. "_") .. S(I0(q.x))), tag = (T(q.used) and "u" or ""), every = (on and 3 or 40), ink = "#0a0710", r = 1, sh = "rgba(24,12,46,.42)"}, _K[4]))
if (not T(q.used)) then
local k
k = (0.5 + (0.5 * Msin((_M.time * 4))))
_M.g.fillStyle = ("rgba(255,80,60," .. S((0.35 + (0.65 * k))) .. ")")
_M.g:beginPath()
_M.g:arc(2, (-58), 4, 0, _M.TAU)
fill(_M.g)
end
if on then
_M.g.strokeStyle = ("rgba(255,200,80," .. S((0.75 - (MOD((_M.time * 2), 1) * 0.7))) .. ")")
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:arc(0, (-40), (40 + (MOD((_M.time * 2), 1) * 90)), 0, _M.TAU)
_M.g:stroke()
end
else
local a, d
a = (T(q.fallen) and 1.42 or (LT(0, q.tilt) and (0.12 + (0.5 * Mpow((1 - (q.tilt / _M.run.rule.delay)), 2))) or (LT(0, q.wob) and (Msin((_M.time * 50)) * 0.04) or (LT(q.hp, 2) and 0.05 or 0))))
d = OR(q.fd, 1)
if LT(0, q.tilt) then
_M.g.fillStyle = "rgba(255,80,50,.28)"
_M.g:fillRect((LT(0, d) and 0 or (-_M.run.rule.reach)), (-5), _M.run.rule.reach, 7)
end
_M.g:translate((d * 20), 0)
_M.g:rotate((a * d))
_M.g:translate(((-d) * 20), 0)
_M.g.fillStyle = "#7d3a2c"
_M.g:fillRect((-20), (-150), 40, 150)
_M.g.fillStyle = "#f0d9a8"
_M.g:fillRect((-22), (-152), 44, 5)
do
local y
y = 0
while true do
if not LT(y, 4) then break end
do
_M.g.fillStyle = "#2a1512"
_M.g:fillRect((-16), ((-143) + (y * 36)), 32, 28)
_M.g.fillStyle = "#f0d9a8"
_M.g:fillRect((-18), ((-115) + (y * 36)), 36, 4)
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
_M.g.fillStyle = (ARR({[0] = "#e0705d", "#f0c65e", "#84c6a4", ("#e8e2d4")}, 4))[MOD(((k + y) + q.id), 4)]
_M.g:fillRect(((-14) + (k * 10)), (((-132) + (y * 36)) + (MOD(k, 2) * 4)), 8, (17 - (MOD(k, 2) * 4)))
end
k = k + 1
end
end
end
y = y + 1
end
end
if (not T(q.used)) then
_M.g.fillStyle = "#ffd45e"
_M.g:beginPath()
_M.g:moveTo(0, (-176))
_M.g:lineTo(9, (-160))
_M.g:lineTo((-9), (-160))
fill(_M.g)
_M.g.fillStyle = "#2a1512"
_M.g:fillRect((-1), (-171), 2, 6)
_M.g:fillRect((-1), (-164), 2, 2)
end
end
end
_M.g:restore()
end
_M.wire = function(w_)
local on, y
on = (not T(w_.done))
y = (T(w_.low) and (-20) or (-84))
_M.g.fillStyle = "#39404e"
do
local _t90, _t91 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t91 < _t90.n do
local s
s = _t90[_t91]
_t91 = _t91 + 1
do
_M.g:fillRect(((w_.x + (s * 9)) - 3), (T(w_.low) and (-28) or (-100)), 6, (T(w_.low) and 28 or 100))
end
end
end
if on then
local k, q
k = (0.7 + (0.3 * Msin((_M.time * 7))))
_M.g.strokeStyle = ("rgba(255,60,50," .. S(k) .. ")")
_M.g.lineWidth = 3
_M.g:beginPath()
do
local i
i = 0
while true do
if not LT(i, (T(w_.low) and 3 or 4)) then break end
do
local yy
yy = ((y + (i * (T(w_.low) and 7 or (-7)))) - (T(w_.low) and 4 or (-4)))
_M.g:moveTo((w_.x - 9), yy)
_M.g:lineTo((w_.x + 9), yy)
end
i = i + 1
end
end
_M.g:stroke()
_M.g.fillStyle = ("rgba(255,60,50," .. S((0.16 * k)) .. ")")
_M.g:fillRect((w_.x - 26), (T(w_.low) and (-32) or (-112)), 52, (T(w_.low) and 32 or 36))
_M.g.fillStyle = "#ff8f7a"
q = (Msin((_M.time * 5)) * 3)
_M.g:beginPath()
if T(w_.low) then
_M.g:moveTo((w_.x - 7), ((-42) + q))
_M.g:lineTo((w_.x + 7), ((-42) + q))
_M.g:lineTo(w_.x, ((-53) + q))
end
fill(_M.g)
end
end
_M.cart = function(L, vw)
local s, wn, c, w_
s = _M.run.rs
wn = _M.run.rule.warn
if (T(s.d) and (T(s.cart) or LE(s.cd, wn))) then
local bl
bl = (Msin((_M.time * 16)) > 0)
do
local i
i = Mfloor((L / 120))
while true do
if not LT((i * 120), (L + vw)) then break end
do
_M.g.fillStyle = (bl and "#ff5a3c" or "#5a241c")
_M.g:fillRect((i * 120), (-7), 16, 6)
if bl then
_M.g.fillStyle = "rgba(255,90,60,.25)"
_M.g:beginPath()
_M.g:moveTo(((i * 120) + 40), (-4))
_M.g:lineTo((((i * 120) + 40) + (s.d * 26)), (-12))
_M.g:lineTo(((i * 120) + 40), (-20))
fill(_M.g)
end
end
i = i + 1
end
end
_M.g.fillStyle = ("rgba(255,90,60," .. S((bl and 0.16 or 0.08)) .. ")")
_M.g:fillRect(L, (-_M.run.rule.h), vw, _M.run.rule.h)
end
c = s.cart
if (((not T(c)) or LT(((L + vw) + 300), c.x)) or LT((c.x + _M.run.rule.w), (L - 300))) then
do return end
end
w_ = _M.run.rule.w
_M.g:save()
_M.g:translate((c.x + (w_ / 2)), 0)
_M.g:scale(c.d, 1)
_M.g.fillStyle = "rgba(255,240,170,.35)"
_M.g:beginPath()
_M.g:moveTo((w_ / 2), (-34))
_M.g:lineTo(((w_ / 2) + 330), (-80))
_M.g:lineTo(((w_ / 2) + 330), 0)
_M.g:lineTo((w_ / 2), (-14))
fill(_M.g)
_M.g.fillStyle = "#e8b52c"
_M.g:fillRect(((-w_) / 2), (-42), w_, 32)
_M.g:beginPath()
_M.g:moveTo((w_ / 2), (-42))
_M.g:lineTo(((w_ / 2) + 22), (-12))
_M.g:lineTo((w_ / 2), (-10))
fill(_M.g)
_M.g.fillStyle = "#1e2226"
do
local k
k = (((-w_) / 2) + 10)
while true do
if not LT(k, ((w_ / 2) - 20)) then break end
do
_M.g:beginPath()
_M.g:moveTo(k, (-10))
_M.g:lineTo((k + 18), (-42))
_M.g:lineTo((k + 32), (-42))
_M.g:lineTo((k + 14), (-10))
fill(_M.g)
end
k = (k + 46)
end
end
_M.g.fillStyle = "#0c0a10"
do
local k
k = (((-w_) / 2) + 24)
while true do
if not LT(k, (w_ / 2)) then break end
do
_M.g:beginPath()
_M.g:arc(k, (-7), 8, 0, _M.TAU)
fill(_M.g)
end
k = (k + 62)
end
end
_M.g.fillStyle = "#fff8d8"
_M.g:fillRect(((w_ / 2) - 6), (-34), 10, 12)
_M.g:restore()
end
_M.windFx = function(L, vw, vh)
local s, k
s = _M.run.rs
if (not T(s.d)) then
do return end
end
k = (LT(0, s.gust) and 1 or 0.4)
_M.g.strokeStyle = ("rgba(255,225,205," .. S((0.42 * k)) .. ")")
_M.g.lineWidth = 2
_M.g:beginPath()
do
local i
i = 0
while true do
if not LT(i, (20 * k)) then break end
do
local y, l, sp, W2, x
y = ((-MOD((i * 61.7), (vh * 0.8))) - 6)
l = (50 + MOD((i * 37), 70))
sp = (620 + MOD((i * 97), 420))
W2 = (vw + 200)
x = MOD(((i * 173) + (_M.time * sp)), W2)
if LT(s.d, 0) then
x = (W2 - x)
end
x = (x + (L - 100))
_M.g:moveTo(x, y)
_M.g:quadraticCurveTo((x + (l / 2)), (y - 5), (x + l), y)
end
i = i + 1
end
end
_M.g:stroke()
end
_M.haz = function(h, L, vw)
local bl, A, s
bl = (Msin((_M.time * 18)) > 0)
A = _M.run.arena
_M.g:save()
if T(_M.haz2(h, bl)) then
_M.g:restore()
do return end
end
if (h.k == "till") then
_M.g.fillStyle = "rgba(255,60,40,.28)"
do
local _t92
if LT(0, h.d) then
_t92 = h.x
else
_t92 = A
end
_M.g:fillRect(_t92, (-6), (LT(0, h.d) and (_M.run.len - h.x) or (h.x - A)), 8)
end
_M.g:translate(h.x, 0)
_M.g:scale(h.d, 1)
_M.g.fillStyle = "#5b6672"
_M.g:fillRect((-36), (-40), 72, 34)
_M.g.fillStyle = "#8b98a6"
_M.g:fillRect((-38), (-44), 76, 7)
_M.g.fillStyle = "#20262c"
_M.g:fillRect((-30), (-31), 44, 18)
_M.g.fillStyle = "#e8655a"
_M.g:fillRect((-36), (-13), 72, 5)
_M.g.fillStyle = "#d9dfe5"
_M.g:fillRect(4, (-64), 25, 20)
_M.g.fillStyle = "#48e0a0"
_M.g:fillRect(8, (-60), 17, 8)
_M.g.fillStyle = "#1a1418"
do
local _t93, _t94 = ITER(ARR({[0] = (-24), (24)}, 2)), 0
while _t94 < _t93.n do
local x
x = _t93[_t94]
_t94 = _t94 + 1
do
_M.g:beginPath()
_M.g:arc(x, (-4), 5, 0, _M.TAU)
fill(_M.g)
end
end
end
_M.g.strokeStyle = "rgba(255,255,255,.55)"
_M.g.lineWidth = 3
do
local _t95, _t96 = ITER(ARR({[0] = (-34), (-20), ((-8))}, 3)), 0
while _t96 < _t95.n do
local y
y = _t95[_t96]
_t96 = _t96 + 1
do
_M.g:beginPath()
_M.g:moveTo((-44), y)
_M.g:lineTo(((-66) - _M.rnd(0, 18)), y)
_M.g:stroke()
end
end
end
else
if (h.k == "tag") then
local q, near
q = (1 - (Mmax(0, h.t) / h.t0))
near = LT(h.t, 0.35)
_M.g.fillStyle = ("rgba(255,60,40," .. S(((near and bl) and 0.6 or (0.22 + (q * 0.2)))) .. ")")
_M.g:beginPath()
_M.g:ellipse(h.x, (-1), h.r, 8, 0, 0, _M.TAU)
fill(_M.g)
_M.g.strokeStyle = "#ff5a40"
_M.g.lineWidth = 2.5
_M.g:beginPath()
_M.g:ellipse(h.x, (-1), (h.r * (1.7 - (0.7 * q))), 9, 0, 0, _M.TAU)
_M.g:stroke()
_M.g:translate(h.x, (-112))
_M.g:rotate((Msin(((_M.time * 4) + h.n)) * 0.08))
_M.g.fillStyle = "#ffdf3a"
_M.g:fillRect((-23), (-19), 46, 38)
_M.g.fillStyle = "#d5281e"
_M.g:fillRect((-23), (-19), 46, 11)
_M.g.font = "25px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g:fillText(h.n, 0, 15)
_M.g:rotate(0)
if near then
_M.g.fillStyle = "#c08a4e"
_M.g:fillRect((-24), (((-40) - (h.t * 900)) + 60), 48, 36)
_M.g.fillStyle = "#f2dfb4"
_M.g:fillRect((-4), (((-40) - (h.t * 900)) + 60), 8, 36)
end
else
if (h.k == "can") then
local q, x, y
q = (1 - (h.t / h.t0))
x = (h.x0 + ((h.x - h.x0) * q))
y = (((-60) - (Msin((q * 3.14)) * 90)) + (q * 55))
_M.g.fillStyle = "rgba(255,60,40,.25)"
_M.g:fillRect((h.x - h.r), (-6), (h.r * 2), 8)
_M.g:translate(x, y)
_M.g:rotate((_M.time * 14))
_M.g.fillStyle = "#aab4a0"
_M.g:fillRect((-5), (-10), 10, 20)
_M.g.fillStyle = "#e04a3a"
_M.g:fillRect((-5), (-4), 10, 4)
else
if (h.k == "train") then
if (h.x == nil) then
_M.g.fillStyle = (bl and "rgba(255,190,60,.55)" or "rgba(255,60,40,.35)")
_M.g:fillRect(L, (-7), vw, 9)
do
local x
x = (Mfloor((L / 90)) * 90)
while true do
if not LT(x, (L + vw)) then break end
do
_M.g.fillStyle = (bl and "#ffd23c" or "#7a4a1c")
_M.g:beginPath()
_M.g:arc(x, (-10), 5, 0, _M.TAU)
fill(_M.g)
end
x = (x + 90)
end
end
else
local w_, l
_M.g:translate((h.x + (h.w / 2)), 0)
_M.g:scale(h.d, 1)
w_ = h.w
_M.g.fillStyle = "#2d4a5c"
_M.rr(_M.g, ((-w_) / 2), (-52), w_, 46, 8)
fill(_M.g)
_M.g.fillStyle = "#e5c84a"
_M.g:fillRect(((-w_) / 2), (-24), w_, 6)
do
local x
x = (((-w_) / 2) + 14)
while true do
if not LT(x, ((w_ / 2) - 50)) then break end
do
_M.g.fillStyle = "#dff3f0"
_M.g:fillRect(x, (-46), 32, 16)
end
x = (x + 44)
end
end
_M.g.fillStyle = "#fff6c8"
_M.g:beginPath()
_M.g:arc(((w_ / 2) - 8), (-20), 8, 0, _M.TAU)
fill(_M.g)
l = _M.g:createLinearGradient((w_ / 2), 0, ((w_ / 2) + 220), 0)
l:addColorStop(0, "rgba(255,246,190,.6)")
l:addColorStop(1, "rgba(255,246,190,0)")
_M.g.fillStyle = l
_M.g:beginPath()
_M.g:moveTo((w_ / 2), (-24))
_M.g:lineTo(((w_ / 2) + 220), (-56))
_M.g:lineTo(((w_ / 2) + 220), 0)
_M.g:lineTo((w_ / 2), (-12))
fill(_M.g)
end
else
if ((h.k == "ring") and LT(0, h.wait)) then
local c, q, y0, y1
c = (T(h.lo) and "255,214,60" or "190,110,255")
q = (1 - (h.wait / 0.35))
_M.g.fillStyle = ("rgba(" .. S(c) .. "," .. S((0.25 + (q * 0.5))) .. ")")
y0 = (T(h.lo) and (-26) or (-140))
y1 = (T(h.lo) and 0 or (-75))
_M.g:fillRect(((h.x - 20) - (q * 26)), y0, (40 + (q * 52)), (y1 - y0))
else
if (h.k == "ring") then
local c, y0, y1
c = (T(h.lo) and "255,214,60" or "190,110,255")
do
local _t97 = (T(h.lo) and ARR({[0] = (-26), (0)}, 2) or ARR({[0] = (-140), ((-75))}, 2))
y0 = _t97[0]
y1 = _t97[1]
end
do
local _t98, _t99 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t99 < _t98.n do
local s
s = _t98[_t99]
_t99 = _t99 + 1
do
local x
x = (h.x + (s * h.r))
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local xx
_M.g.strokeStyle = ("rgba(" .. S(c) .. "," .. S((0.95 - (i * 0.24))) .. ")")
_M.g.lineWidth = (7 - (i * 1.5))
_M.g:beginPath()
xx = (x - ((s * i) * 11))
_M.g:moveTo((xx - (s * 7)), y0)
_M.g:quadraticCurveTo((xx + (s * 11)), ((y0 + y1) / 2), (xx - (s * 7)), y1)
_M.g:stroke()
end
i = i + 1
end
end
end
end
end
end
end
end
end
end
end
_M.g:restore()
do
local _t102 = (h.k == "train")
if _t102 then
local _t101 = (h.x == nil)
if not _t101 then
local _t100
if LT(0, h.d) then
_t100 = LT((h.x + h.w), L)
else
_t100 = LT((L + vw), h.x)
end
_t101 = _t100
end
_t102 = _t101
end
local _t105
if _t102 then
_t105 = (-h.d)
else
local _t104 = ((h.k == "till") and (LT(h.x, L) or LT((L + vw), h.x)))
if _t104 then
local _t103
if LT(0, h.d) then
_t103 = LT(h.x, L)
else
_t103 = LT(L, h.x)
end
_t104 = _t103
end
_t105 = (_t104 and (-h.d) or 0)
end
s = _t105
end
if T(s) then
_M.edge(L, vw, s)
end
end
_M.edge = function(L, vw, s)
local x, k
do
local _t106
if LT(s, 0) then
_t106 = (L + 30)
else
_t106 = ((L + vw) - 30)
end
x = _t106
end
k = (1 + (Msin((_M.time * 16)) * 0.15))
_M.g:save()
_M.g:translate(x, (-62))
_M.g:scale(((-s) * k), k)
_M.g.fillStyle = "#ff3b2a"
_M.g.strokeStyle = "#fff"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo(24, 0)
_M.g:lineTo((-2), (-24))
_M.g:lineTo((-2), (-10))
_M.g:lineTo((-20), (-10))
_M.g:lineTo((-20), 10)
_M.g:lineTo((-2), 10)
_M.g:lineTo((-2), 24)
_M.g:closePath()
fill(_M.g)
_M.g:stroke()
_M.g:restore()
end
_M.sigTell = function(e, L, vw)
local w_, q, m, B, d, al, band
w_ = (e.st == "wind")
q = (w_ and (1 - (e.t / e.tot)) or 1)
m = e.atk
do
local _t107 = _M.D.BOSS_MOVES[m]
if not T(_t107) then
_t107 = OBJ({}, nil)
end
B = _t107
end
d = e.dir
al = (0.22 + (q * 0.35))
band = function(x0, len, h, c)
_M.g.fillStyle = ("rgba(" .. S(OR(c, "255,50,34")) .. "," .. S(al) .. ")")
do
local _t108
if LT(0, d) then
_t108 = x0
else
_t108 = (x0 - len)
end
_M.g:fillRect(_t108, (-h), len, h)
end
end
if T(e.dead) then
do return end
end
_M.g:save()
_M.g:translate(e.x, 0)
_M.tell2(e, band)
if (w_ and (m == "till")) then
band(0, (LT(0, d) and (_M.run.len - e.x) or (e.x - _M.run.arena)), 9)
_M.g:scale(d, 1)
_M.g.globalAlpha = (0.4 + (q * 0.6))
_M.g.fillStyle = "#5b6672"
_M.g:fillRect((24 + (Msin((_M.time * 40)) * 2)), (-42), 66, 38)
_M.g.fillStyle = "#8b98a6"
_M.g:fillRect(22, (-44), 70, 7)
_M.g.fillStyle = "#48e0a0"
_M.g:fillRect(64, (-60), 17, 8)
end
if (w_ and (m == "hook")) then
band(0, B.len, B.h)
_M.g.strokeStyle = "#ff4632"
_M.g.lineWidth = 3
_M.g:setLineDash(ARR({[0] = 12, (8)}, 2))
_M.g:beginPath()
_M.g:moveTo(0, (-B.h))
_M.g:lineTo((d * B.len), (-B.h))
_M.g:stroke()
_M.g:setLineDash(ARR({}, 0))
_M.g:save()
_M.g:translate((d * 20), (-92))
_M.g:rotate((_M.time * 16))
_M.g.strokeStyle = "#dfe6ea"
_M.g.lineWidth = 4
_M.g:beginPath()
_M.g:moveTo(0, 0)
_M.g:lineTo(26, 0)
_M.g:arc(26, 9, 9, (-1.57), 1.8)
_M.g:stroke()
_M.g:restore()
end
if (w_ and (m == "chop")) then
band(((-d) * 20), (B.w + 20), 11)
_M.g.fillStyle = "#ff4632"
do
local i
i = 0
while true do
if not LT(i, B.n) then break end
do
_M.g.globalAlpha = (LE(e.n, i) and 1 or 0.25)
_M.g:fillRect((((i - 1) * 17) - 6), ((-e.h) - 52), 12, 14)
end
i = i + 1
end
end
_M.g.globalAlpha = 1
_M.g.strokeStyle = "rgba(255,255,255,.8)"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:arc((d * 26), (-60), 52, ((-2.4) + (LT(d, 0) and 0.8 or 0)), ((-1.4) + (LT(d, 0) and 0.8 or 0)))
_M.g:stroke()
end
if (m == "transfer") then
if w_ then
band(0, (LT(0, d) and (_M.run.len - e.x) or (e.x - _M.run.arena)), 10)
end
_M.g.strokeStyle = "rgba(180,240,235,.7)"
_M.g.lineWidth = 3
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
local y
y = ((-20) - (i * 16))
_M.g:beginPath()
_M.g:moveTo(((-d) * 26), y)
_M.g:lineTo(((-d) * (60 + _M.rnd(0, (w_ and 20 or 90)))), y)
_M.g:stroke()
end
i = i + 1
end
end
end
if (w_ and (m == "train")) then
_M.g.fillStyle = "#fff"
_M.g:fillRect(((d * 14) - 4), ((-e.h) * 0.82), 11, 6)
_M.g.strokeStyle = "rgba(255,255,255,.85)"
_M.g.lineWidth = 2.5
do
local i
i = 1
while true do
if not LT(i, 4) then break end
do
_M.g:beginPath()
_M.g:arc((d * 16), ((-e.h) * 0.8), ((i * 12) + MOD((_M.time * 40), 12)), (LT(0, d) and (-0.6) or 2.54), (LT(0, d) and 0.6 or 3.74))
_M.g:stroke()
end
i = i + 1
end
end
end
if (w_ and (m == "lights")) then
_M.g.strokeStyle = "#ffe9a0"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo((d * 14), ((-e.h) - 30))
_M.g:lineTo((d * 14), (((-e.h) + 4) + (q * 14)))
_M.g:stroke()
_M.g.fillStyle = ((Msin((_M.time * 30)) > 0) and "#ffe9a0" or "#5a4a30")
_M.g:beginPath()
_M.g:arc((d * 14), ((-e.h) - 36), 10, 0, _M.TAU)
fill(_M.g)
end
if (w_ and (m == "drip")) then
do
local _t109, _t110 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t110 < _t109.n do
local s
s = _t109[_t110]
_t110 = _t110 + 1
do
_M.g.strokeStyle = ("rgba(120,255,190," .. S((al + 0.3)) .. ")")
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:ellipse((s * B.gap), (-2), 20, 5, 0, 0, _M.TAU)
_M.g:stroke()
_M.g:beginPath()
_M.g:moveTo((s * 20), (-60))
_M.g:quadraticCurveTo((s * 90), (-120), (s * B.gap), (-4))
_M.g:stroke()
end
end
end
end
if ((m == "wall") or (m == "shove")) then
local z
if (m == "shove") then
band(0, _M.D.BOSS_MOVES.wall.len, 11)
else
band(0, 70, 7)
end
_M.g:scale(d, 1)
z = (((m == "shove") and w_) and 20 or 34)
_M.g.fillStyle = "#27364e"
_M.rr(_M.g, z, (-100), 22, 98, 5)
fill(_M.g)
_M.g.strokeStyle = "#a9c4e8"
_M.g.lineWidth = 3.5
_M.g:stroke()
_M.g.fillStyle = "#dfe9f6"
_M.g:fillRect((z + 15), (-92), 4, 82)
_M.g.fillStyle = "rgba(180,215,255,.5)"
_M.g:fillRect((z + 4), (-88), 9, 22)
_M.g.fillStyle = "#7dffe0"
_M.g.globalAlpha = (0.6 + (0.4 * Msin((_M.time * 10))))
if (m == "wall") then
_M.g:beginPath()
_M.g:moveTo((-30), (-58))
_M.g:lineTo((-44), (-48))
_M.g:lineTo((-30), (-38))
fill(_M.g)
end
end
if (w_ and (m == "gas")) then
_M.g.fillStyle = "#aab4a0"
do
local _t111, _t112 = ITER(ARR({[0] = 0, (1)}, 2)), 0
while _t112 < _t111.n do
local s
s = _t111[_t112]
_t112 = _t112 + 1
do
_M.g:fillRect(((d * (8 + (s * 12))) - 4), (((-e.h) - 24) - (q * 8)), 9, 18)
end
end
end
end
if ((m == "voices") and T(e.seq)) then
local n
n = (w_ and 0 or e.n)
do
local i
i = n
while true do
if not LT(i, LEN(e.seq)) then break end
do
local lo, x, y, k
lo = (e.seq[i] == "lo")
x = (((i - n) - (((LEN(e.seq) - n) - 1) / 2)) * 25)
y = ((-e.h) - 36)
k = ((i == n) and 1.35 or 1)
_M.g.fillStyle = (lo and "#ffd63c" or "#be6eff")
_M.g.strokeStyle = "rgba(15,8,18,.9)"
_M.g.lineWidth = 3
_M.g:beginPath()
if lo then
_M.g:moveTo((x - (8 * k)), (y - (5 * k)))
_M.g:lineTo((x + (8 * k)), (y - (5 * k)))
_M.g:lineTo(x, (y + (8 * k)))
else
_M.g:moveTo((x - (8 * k)), (y + (5 * k)))
_M.g:lineTo((x + (8 * k)), (y + (5 * k)))
_M.g:lineTo(x, (y - (8 * k)))
end
_M.g:closePath()
_M.g:stroke()
fill(_M.g)
end
i = i + 1
end
end
end
if (w_ and (m == "needle")) then
_M.g:scale(d, 1)
_M.g.fillStyle = "#eafcff"
_M.g:fillRect(16, (-58), 30, 9)
_M.g.fillStyle = "#7dff9a"
_M.g:fillRect(18, (-56), 20, 5)
_M.g.fillStyle = "#fff"
_M.g:fillRect(46, (-54.5), 20, 2)
end
_M.g:restore()
if (((m == "transfer") and w_) and (LT(e.x, L) or LT((L + vw), e.x))) then
_M.edge(L, vw, (LT(e.x, L) and (-1) or 1))
end
end
_M.iv = function(q)
local b, y
_M.g:save()
_M.g:translate((q.x + (LT(0, q.wob) and (Msin((_M.time * 60)) * 3) or 0)), 0)
_M.g.strokeStyle = "#c9d6dc"
_M.g.lineWidth = 3.5
_M.g:beginPath()
_M.g:moveTo(0, 0)
_M.g:lineTo(0, (-80))
_M.g:moveTo((-13), 0)
_M.g:lineTo(13, 0)
_M.g:moveTo((-10), (-78))
_M.g:lineTo(10, (-78))
_M.g:stroke()
_M.g.fillStyle = (LT(1, q.hp) and "rgba(150,255,200,.95)" or "rgba(255,150,130,.95)")
_M.rr(_M.g, (-11), (-76), 22, 30, 6)
fill(_M.g)
_M.g.strokeStyle = "#fff"
_M.g.lineWidth = 2
_M.g:stroke()
b = q.by
_M.g:restore()
if (T(b) and (not T(b.dead))) then
_M.g.strokeStyle = ("rgba(125,255,170," .. S((0.5 + (0.3 * Msin((_M.time * 8))))) .. ")")
_M.g.lineWidth = 2.5
_M.g:beginPath()
_M.g:moveTo(q.x, (-48))
_M.g:quadraticCurveTo(((q.x + b.x) / 2), (-14), b.x, (b.y - (b.h * 0.5)))
_M.g:stroke()
end
_M.g.fillStyle = "#ff8f7a"
_M.g:beginPath()
y = ((-96) + (Msin((_M.time * 6)) * 3))
_M.g:moveTo((q.x - 8), (y - 8))
_M.g:lineTo((q.x + 8), (y - 8))
_M.g:lineTo(q.x, (y + 3))
fill(_M.g)
end
_M.forkFx = function(p)
local k, q, c, bl
do
local _t113, _t114 = ITER(_M.run.bombs), 0
while _t114 < _t113.n do
local b
b = _t113[_t114]
_t114 = _t114 + 1
do
if (b.style == "echo") then
local q, y, r
q = Mmax(0, (1 - (b.t / b.t0)))
do
local _t115
if T(b.stick) then
_t115 = b.stick.y
else
_t115 = (b.y + 20)
end
y = _t115
end
r = (66 - (40 * q))
_M.g:save()
_M.g:translate(b.x, (y - 2))
_M.g:scale(1, 0.24)
_M.g.strokeStyle = _M.FKC.echo
_M.g.globalAlpha = (0.45 + (0.5 * q))
_M.g.lineWidth = 5
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local a
a = (((i * _M.TAU) / 4) + (q * 2))
_M.g:beginPath()
_M.g:arc(0, 0, r, a, (a + 0.95))
_M.g:stroke()
end
i = i + 1
end
end
_M.g:beginPath()
_M.g:arc(0, 0, (9 + (9 * q)), 0, _M.TAU)
_M.g:stroke()
_M.g:restore()
end
end
end
end
k = p.fk
if ((not T(k)) or (not LT(0, k.t))) then
do return end
end
q = Mmin(1, (k.t / k.t0))
c = _M.FKC[k.f]
bl = (LT(k.t, 0.6) and (0.45 + (0.55 * Mabs(Msin((_M.time * 14))))) or 1)
_M.g:save()
_M.g:translate(p.x, (p.y - 1))
do
_M.g.fillStyle = c
local _t116 = _M.g.fillStyle
_M.g.strokeStyle = _t116
end
_M.g.lineCap = "butt"
_M.g:save()
_M.g:scale(1, 0.26)
_M.g.globalAlpha = (0.25 * bl)
_M.g.lineWidth = 7
_M.g:beginPath()
_M.g:arc(0, 0, 34, 0, _M.TAU)
_M.g:stroke()
_M.g.globalAlpha = (0.95 * bl)
_M.g:beginPath()
_M.g:arc(0, 0, 34, ((-math.pi) / 2), (((-math.pi) / 2) + (_M.TAU * q)))
_M.g:stroke()
_M.g:restore()
_M.g.globalAlpha = (0.9 * bl)
if (k.f == "guard") then
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
_M.g:save()
_M.g:translate(((-p.dir) * (24 - (Mabs((i - 1)) * 4))), ((-14) - (i * 21)))
_M.g:beginPath()
do
local j
j = 0
while true do
if not LT(j, 6) then break end
do
_M.g:lineTo((Mcos(((j * _M.TAU) / 6)) * 9), (Msin(((j * _M.TAU) / 6)) * 9))
end
j = j + 1
end
end
_M.g:closePath()
_M.g.lineWidth = 2.4
_M.g.globalAlpha = (0.35 * bl)
fill(_M.g)
_M.g.globalAlpha = (0.95 * bl)
_M.g:stroke()
_M.g:restore()
end
i = i + 1
end
end
else
if (k.f == "haste") then
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local o
o = MOD(((_M.time * 3.4) + (i * 0.37)), 1)
_M.g.globalAlpha = ((1 - o) * bl)
_M.g:fillRect((((-p.dir) * (16 + (o * 26))) - 11), ((-12) - (i * 14)), 22, 3.4)
end
i = i + 1
end
end
else
if (k.f == "drain") then
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local o, x, y, s
o = MOD(((_M.time * 0.9) + (i * 0.25)), 1)
x = ((TN(MOD(i, 2)) and 1 or (-1)) * (30 - (o * 14)))
y = ((-4) - (o * 34))
s = (4.6 * (1 - (o * 0.4)))
_M.g.globalAlpha = ((1 - o) * bl)
_M.g:beginPath()
_M.g:moveTo(x, (y - (s * 1.9)))
_M.g:quadraticCurveTo((x + (s * 1.5)), (y + s), x, (y + s))
_M.g:quadraticCurveTo((x - (s * 1.5)), (y + s), x, (y - (s * 1.9)))
fill(_M.g)
end
i = i + 1
end
end
else
if (k.f == "chain") then
_M.g.lineWidth = 2.6
do
local _t117, _t118 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t118 < _t117.n do
local s
s = _t117[_t118]
_t118 = _t118 + 1
do
_M.g:beginPath()
_M.g:moveTo((s * 34), (-1))
do
local i
i = 1
while true do
if not LT(i, 5) then break end
do
_M.g:lineTo((s * ((30 + (MOD((Mfloor((_M.time * 16)) + (i * 7)), 5) * 2.4)) - i)), ((-i) * 9))
end
i = i + 1
end
end
_M.g:stroke()
end
end
end
do
local i
i = 0
while true do
if not LT(i, Mmin(12, k.n)) then break end
do
_M.g:fillRect((((-k.n) * 3) + (i * 6)), 11, 4, 4)
end
i = i + 1
end
end
else
if (k.f == "refund") then
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo(((-p.dir) * 24), (-44))
_M.g:arc(((-p.dir) * 24), (-44), 9, 0, _M.TAU)
_M.g:moveTo(((-p.dir) * 24), (-44))
_M.g:lineTo((((-p.dir) * 24) + (Msin(((-_M.time) * 5)) * 7)), ((-44) - (Mcos((_M.time * 5)) * 7)))
_M.g:stroke()
else
if (k.f == "burn") then
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local o, x
o = MOD(((_M.time * 1.3) + (i * 0.19)), 1)
x = (Msin(((i * 2.4) + (_M.time * 2))) * 31)
_M.g.globalAlpha = ((1 - o) * bl)
_M.g:fillRect(x, ((-o) * 40), (3.6 - (o * 2)), (5.5 - (o * 3)))
end
i = i + 1
end
end
end
end
end
end
end
end
_M.g:restore()
end
_M.tells = function(L, vw)
local p, a
do
local _t119, _t120 = ITER(_M.run.foes), 0
while _t120 < _t119.n do
local e
e = _t119[_t120]
_t120 = _t120 + 1
do
if ((((((not T(e.dead)) and ((e.st == "wind") or T(e.now))) and (not LT(0, e.stagger))) and (not LT(0, e.charm))) and LT((L - 30), e.x)) and LT(e.x, ((L + vw) + 30))) then
local s, q, hd, k
s = ((e.st == "wind") and (e.tot - e.t) or 1)
q = ((e.st == "wind") and (1 - (e.t / e.tot)) or 1)
do
local _t122 = _M.time
local _t121 = e.heldAt
if not T(_t121) then
_t121 = (-9)
end
hd = (_t122 - _t121)
end
k = (((LT(s, 0.1) and (1.5 - (s * 5)) or 1) * (T(e.now) and 1.18 or 1)) * (T(e.boss) and 1.2 or 1))
_M.g:save()
_M.g:translate((e.x + ((hd < 0.18) and (Msin((_M.time * 90)) * 3.5) or 0)), ((e.y - e.h) - (T(e.boss) and 30 or 25)))
_M.g:scale(k, k)
_M.g.lineJoin = "round"
_M.g:beginPath()
_M.g:moveTo(0, (-13))
_M.g:lineTo(12, 0)
_M.g:lineTo(0, 13)
_M.g:lineTo((-12), 0)
_M.g:closePath()
_M.g.lineWidth = 6
_M.g.strokeStyle = "#0a0408"
_M.g:stroke()
if (hd < 0.3) then
_M.g.lineWidth = 4
_M.g.strokeStyle = "#c9d2dc"
_M.g:stroke()
end
_M.g.fillStyle = (T(e.now) and "#ffffff" or "#ff3418")
fill(_M.g)
if (not T(e.now)) then
_M.g:save()
_M.g:clip()
_M.g.fillStyle = "rgba(90,0,0,.28)"
_M.g:fillRect((-13), (-13), 26, (26 * (1 - q)))
_M.g:restore()
end
_M.g.fillStyle = (T(e.now) and "#d3120a" or "#fff")
_M.g:fillRect((-1.9), (-8), 3.8, 9.4)
_M.g:fillRect((-1.9), 3.6, 3.8, 3.8)
_M.g:restore()
end
end
end
end
do
local _t123, _t124 = ITER(_M.fx), 0
while _t124 < _t123.n do
local f
f = _t123[_t124]
_t124 = _t124 + 1
do
if (f.k == "cutmark") then
local q
q = (f.t / f.life)
_M.g:save()
_M.g.globalAlpha = Mmax(0, (1 - q))
do
local _t125, _t126 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t126 < _t125.n do
local s
s = _t125[_t126]
_t126 = _t126 + 1
do
_M.g:save()
_M.g:translate((f.x + (s * (3 + (20 * q)))), (f.y + ((34 * q) * q)))
_M.g:rotate(((s * q) * 1.6))
_M.g.fillStyle = "#ff3418"
_M.g.strokeStyle = "#0a0408"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo(0, (-13))
_M.g:lineTo((s * 12), 0)
_M.g:lineTo(0, 13)
_M.g:lineTo((s * 3), 2)
_M.g:closePath()
_M.g:stroke()
fill(_M.g)
_M.g:restore()
end
end
end
_M.g:restore()
end
end
end
end
p = _M.run.pl
a = (_M.time - _M.bite.t)
if (a < 0.45) then
local q, d
q = (a / 0.45)
d = _M.bite.d
_M.g:save()
_M.g:translate((p.x + (d * (26 + (5 * q)))), (p.y - 34))
_M.g:scale(d, 1)
_M.g.globalAlpha = (1 - (q * q))
_M.g.fillStyle = "#ffd23c"
_M.g.strokeStyle = "#0a0408"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo((-4), (-24))
_M.g:quadraticCurveTo(20, 0, (-4), 24)
_M.g:quadraticCurveTo(7, 0, (-4), (-24))
_M.g:closePath()
_M.g:stroke()
fill(_M.g)
_M.g:restore()
end
end
_M.eyes = function()
do
local _t127, _t128 = ITER(_M.run.foes), 0
while _t128 < _t127.n do
local e
e = _t127[_t128]
_t128 = _t128 + 1
do
if (((not T(e.dead)) and (not LT(0, e.charm))) and (e.st ~= "lurk")) then
local y, x
y = (e.y - ((e.type == "crawler") and 20 or (e.h - 4)))
x = (e.x + (e.dir * ((e.type == "crawler") and 20 or 13)))
_M.g.fillStyle = (T(e.aware) and "#ffd84a" or "#e9e4b0")
_M.g:fillRect((x - 5), (y - 2), 3.4, 3.4)
_M.g:fillRect((x + 1), (y - 2), 3.4, 3.4)
if (e.st == "wind") then
local rr2
_M.g.fillStyle = "rgba(255,60,40,.3)"
rr2 = ((T(e.b.ranged) or T(e.b.scream)) and 0 or (e.b.range + 16))
do
local _t129
if LT(0, e.dir) then
_t129 = e.x
else
_t129 = (e.x - rr2)
end
_M.g:fillRect(_t129, (e.y - 5), rr2, 7)
end
end
end
end
end
end
end
_M.weapon = function(c, look, x, y, a)
local wp, L, dk
if (look == "none") then
do return end
end
c:save()
c:translate(x, y)
c:rotate(a)
wp = root.GPART[("w_" .. S(look))]
if T(wp) then
_M.part(c, ("w_" .. S(look)), 0, 0, 0, 1, 1, nil)
end
c.lineCap = "round"
c.lineJoin = "round"
L = function(w_, col, ...)
local q = PACK(...)
c.lineWidth = w_
c.strokeStyle = col
c:beginPath()
c:moveTo(q[0], q[1])
do
local i
i = 2
while true do
if not LT(i, LEN(q)) then break end
do
c:lineTo(q[i], q[(i + 1)])
end
i = (i + 2)
end
end
c:stroke()
end
if T(wp) then
else
if (look == "crowbar") then
local bar
bar = function()
c:beginPath()
c:moveTo(0, 10)
c:lineTo(0, (-31))
c:bezierCurveTo(0, (-39), 9, (-40), 9.6, (-32.5))
end
c.lineCap = "butt"
c.lineWidth = 4.4
c.strokeStyle = "#7d1f1c"
bar()
c:stroke()
c.lineWidth = 2.6
c.strokeStyle = "#c23a30"
bar()
c:stroke()
c.lineWidth = 0.9
c.strokeStyle = "#f08a78"
c:save()
c:translate((-0.9), 0)
bar()
c:stroke()
c:restore()
_M.poly(c, "#aab3ba", ARR({[0] = 7.4, (-33), 11.8, (-33), 12.8, (-27.5), 10.4, (-28.6), 9.4, (-28), 8.4, ((-28.8))}, 12))
L(0.8, "#3a4046", 9.8, (-31.5), 10, (-28.6))
_M.poly(c, "#9aa3aa", ARR({[0] = (-2.2), 8, 2.2, 8, 3, 13.6, (-1.6), (13.6)}, 8))
_M.poly(c, "#dfe5e9", ARR({[0] = (-1.8), 12.2, 2.9, 12.2, 3, 13.6, (-1.6), (13.6)}, 8))
do
local _t130, _t131 = ITER(ARR({[0] = (-24), (-17), ((-9))}, 3)), 0
while _t131 < _t130.n do
local k
k = _t130[_t131]
_t131 = _t131 + 1
do
L(0.9, "#8f979d", (-1.2), k, 1.2, (k - 1.4))
end
end
end
c.fillStyle = "rgba(20,14,18,.55)"
c:fillRect((-2.2), (-5), 4.4, 11)
else
if (look == "bat") then
c.fillStyle = _M.lg(c, (-3.6), 3.6, ARR({[0] = "#7a4c24", "#c98f52", "#e9bd82", ("#a8703a")}, 4))
c:beginPath()
c:moveTo((-1.5), 6)
c:lineTo((-1.6), (-8))
c:bezierCurveTo((-1.9), (-18), (-3.5), (-22), (-3.6), (-31))
c:quadraticCurveTo((-3.6), (-37.5), 0, (-37.6))
c:quadraticCurveTo(3.6, (-37.5), 3.6, (-31))
c:bezierCurveTo(3.5, (-22), 1.9, (-18), 1.6, (-8))
c:lineTo(1.5, 6)
fill(c)
c.fillStyle = "#9a6632"
_M.rr(c, (-2.7), 5, 5.4, 2.8, 1.3)
fill(c)
c.fillStyle = "#1e1a22"
c:fillRect((-1.9), (-7), 3.8, 12)
do
local k
k = (-6)
while true do
if not LT(k, 5) then break end
do
L(0.7, "#5a5266", (-1.9), (k + 1), 1.9, k)
end
k = (k + 2.6)
end
end
L(0.6, "rgba(90,48,18,.7)", (-1.2), (-16), (-1.8), (-34))
L(0.6, "rgba(90,48,18,.6)", 1, (-18), 1.6, (-33))
c.fillStyle = "#3a2416"
c:fillRect((-1.6), (-28), 3.6, 3.4)
_M.poly(c, "rgba(120,16,24,.8)", ARR({[0] = 3.6, (-35), 1, (-33.6), 1.8, (-30), 3.6, ((-28.6))}, 8))
else
if (look == "knife") then
c.fillStyle = "#26201f"
c:beginPath()
c:moveTo((-2), 8.6)
c:quadraticCurveTo((-3), 2, (-1.8), (-2))
c:lineTo(2, (-2))
c:lineTo(2.2, 7.4)
c:quadraticCurveTo(0.6, 9.8, (-2), 8.6)
fill(c)
c.fillStyle = "#c8cdd0"
do
local _t132, _t133 = ITER(ARR({[0] = 0, 3.2, (6.2)}, 3)), 0
while _t133 < _t132.n do
local k
k = _t132[_t133]
_t133 = _t133 + 1
do
c:beginPath()
c:arc(0, k, 0.8, 0, _M.TAU)
fill(c)
end
end
end
c.fillStyle = "#8d959b"
c:fillRect((-2.1), (-4.2), 4.4, 2.4)
c.fillStyle = _M.lg(c, (-2), 5, ARR({[0] = "#8f999f", "#cfd7db", ("#f6fafb")}, 3))
c:beginPath()
c:moveTo((-2), (-4))
c:lineTo((-1.8), (-20))
c:quadraticCurveTo((-1.6), (-25), (-0.6), (-27))
c:quadraticCurveTo(4.6, (-20), 5, (-11))
c:lineTo(4.8, (-4.4))
fill(c)
L(0.7, "#ffffff", 4.7, (-5), 4.7, (-11), 3.3, (-18.4), 0, (-25.6))
L(0.6, "rgba(60,70,78,.6)", 2.6, (-5), 2.4, (-14), 0.6, (-22))
_M.poly(c, "rgba(140,18,26,.75)", ARR({[0] = 4.8, (-10), 2.6, (-13), 1.6, (-20), 3.4, ((-18))}, 8))
else
if (look == "axe") then
c.fillStyle = _M.lg(c, (-2.4), 2.4, ARR({[0] = "#8f5a22", "#e0a24c", ("#b8772c")}, 3))
c:beginPath()
c:moveTo((-1.6), (-36))
c:bezierCurveTo((-2.6), (-18), (-0.6), (-4), (-2.6), 13)
c:lineTo((-3), 16.4)
c:lineTo(2, 16.4)
c:lineTo(1.4, 12)
c:bezierCurveTo(2.8, (-4), 1, (-18), 1.7, (-36))
fill(c)
c.fillStyle = "#1d1a1e"
c:fillRect((-2.6), 5, 4.6, 8)
do
local k
k = 6
while true do
if not LT(k, 13) then break end
do
L(0.6, "#55505c", (-2.5), k, 1.9, k)
end
k = (k + 2)
end
end
c.fillStyle = _M.lg(c, (-11), 16, ARR({[0] = "#7c1512", "#c62a22", "#d93a30", ("#a81f1a")}, 4))
c:beginPath()
c:moveTo((-11), (-33.6))
c:lineTo((-2.6), (-37.6))
c:lineTo(3, (-37.8))
c:quadraticCurveTo(8, (-39), 12.4, (-43.4))
c:quadraticCurveTo(15.8, (-34), 12.6, (-23.6))
c:quadraticCurveTo(8, (-29.6), 3, (-30.8))
c:lineTo((-2.6), (-30.8))
fill(c)
c.fillStyle = "#d7dee2"
c:beginPath()
c:moveTo(12.4, (-43.4))
c:quadraticCurveTo(18.6, (-34), 12.6, (-23.6))
c:quadraticCurveTo(13.4, (-34), 10.4, (-41.4))
fill(c)
L(0.7, "#ffffff", 13, (-42), 15.6, (-34), 13.1, (-25))
_M.poly(c, "#b9c2c7", ARR({[0] = (-11), (-33.6), (-7), (-35.6), (-7), ((-32.4))}, 6))
c.fillStyle = "rgba(255,255,255,.28)"
c:fillRect((-2), (-37), 9, 1.4)
else
if (look == "hammer") then
local h
c.fillStyle = _M.lg(c, (-2.3), 2.3, ARR({[0] = "#7a4e26", "#cf9550", ("#9c662e")}, 3))
c:beginPath()
c:moveTo((-1.7), (-34))
c:lineTo((-2.3), 15)
c:quadraticCurveTo(0, 17.4, 2.3, 15)
c:lineTo(1.7, (-34))
fill(c)
c.fillStyle = "#231d1f"
c:fillRect((-2.5), 3, 5, 9)
do
local k
k = 4
while true do
if not LT(k, 12) then break end
do
L(0.6, "#5b5258", (-2.4), k, 2.4, k)
end
k = (k + 2)
end
end
c:translate(0, (-7))
c:scale(0.82, 0.86)
h = c:createLinearGradient(0, (-46), 0, (-32))
h:addColorStop(0, "#aab2b8")
h:addColorStop(0.35, "#6f787f")
h:addColorStop(1, "#353b40")
c.fillStyle = h
c:beginPath()
c:moveTo((-11), (-44.6))
c:lineTo((-8.6), (-46.4))
c:lineTo(8.6, (-46.4))
c:lineTo(11, (-44.6))
c:lineTo(11, (-34))
c:lineTo(8.6, (-32.2))
c:lineTo((-8.6), (-32.2))
c:lineTo((-11), (-34))
fill(c)
do
local _t134, _t135 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t135 < _t134.n do
local d
d = _t134[_t135]
_t135 = _t135 + 1
do
c.fillStyle = (LT(d, 0) and "#565e64" or "#c4ccd1")
c:fillRect((LT(d, 0) and (-13) or 10.4), (-44), 2.6, 9.6)
L(0.7, "#23282c", (d * 8.4), (-46), (d * 8.4), (-32.6))
end
end
end
c.fillStyle = "#e0e6ea"
c:fillRect((-7.6), (-45.6), 15, 1.3)
c.fillStyle = "#b07a3a"
c:fillRect((-1.8), (-47.4), 3.6, 1.6)
_M.poly(c, "rgba(120,16,24,.75)", ARR({[0] = 13, (-42), 9, (-40), 9.6, (-36), 13, ((-35))}, 8))
else
if (look == "machete") then
c.fillStyle = "#1f2224"
c:beginPath()
c:moveTo((-2.2), 8)
c:quadraticCurveTo((-2.8), 3, (-1.8), (-2.4))
c:lineTo(2.2, (-2.4))
c:quadraticCurveTo(1.6, 3, 3, 8.6)
c:quadraticCurveTo(0, 10.4, (-2.2), 8)
fill(c)
do
local _t136, _t137 = ITER(ARR({[0] = 0, 3, (6)}, 3)), 0
while _t137 < _t136.n do
local k
k = _t136[_t137]
_t137 = _t137 + 1
do
L(0.7, "#4c5257", (-2), k, 2, k)
end
end
end
c.fillStyle = "#50575c"
c:fillRect((-2.8), (-4), 6.2, 1.9)
c.fillStyle = _M.lg(c, (-2.4), 6, ARR({[0] = "#5d666b", "#9aa4a9", ("#d9e0e3")}, 3))
c:beginPath()
c:moveTo((-2), (-4))
c:bezierCurveTo((-2), (-14), (-2.8), (-24), (-2.4), (-32))
c:quadraticCurveTo((-1), (-36.6), 2.4, (-37))
c:quadraticCurveTo(7.4, (-31), 6.2, (-24))
c:bezierCurveTo(5, (-16), 3, (-12), 2.8, (-4))
fill(c)
L(0.8, "#ffffff", 2.9, (-5), 3.4, (-12), 5.8, (-22), 6.4, (-28), 2.8, (-36))
L(0.7, "rgba(40,48,52,.55)", (-0.6), (-6), (-0.8), (-30))
_M.poly(c, "rgba(120,60,24,.4)", ARR({[0] = (-2.4), (-22), 0, (-21), (-0.6), (-17), (-2.3), ((-16))}, 8))
_M.poly(c, "rgba(130,16,24,.7)", ARR({[0] = 6.2, (-27), 3, (-29), 2.4, (-23), 5, ((-20))}, 8))
else
_M.gunArt(c, look)
end
end
end
end
end
end
end
dk = _M.V.deco
if T(dk) then
local gun, l
gun = (not (not T(_M.D.GUN[look])))
do
local _t138
if gun then
_t138 = dk.gun
else
_t138 = dk.melee
end
l = _t138
end
if T(l) then
do
local _t139, _t140 = ITER(l), 0
while _t140 < _t139.n do
local k
k = _t139[_t140]
_t140 = _t140 + 1
do
if T(k) then
_M.decoArt(c, k, gun, look, L)
end
end
end
end
end
end
c:restore()
end
_M.decoArt = function(c, k, gun, look, L)
local t, C, lng, e
t = _M.time
C = _M.D.PART[k].c
if (not T(gun)) then
local top
top = ((look == "knife") and (-22) or (-33))
if (k == "wire") then
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local y
y = ((top + 3) + (i * 5))
L(1.2, "#c9d2d8", (-4), (y + 2), 4, (y - 1))
L(1, "#f4f8fa", (-5.5), y, (-3), (y + 3.4))
L(1, "#f4f8fa", 3, (y - 3), 5.5, (y + 0.6))
end
i = i + 1
end
end
else
if (k == "torch") then
c.fillStyle = "#5a3a28"
c:fillRect((-3.4), top, 6.8, 9)
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local h
h = (9 + (Msin(((t * 17) + (i * 2.1))) * 4))
c.fillStyle = (T(i) and "#ffd24a" or "#ff6a22")
c:beginPath()
c:moveTo(((-4) + (i * 1.6)), (top + 3))
c:lineTo((Msin(((t * 11) + i)) * 2), ((top - h) + (i * 2.4)))
c:lineTo((4 - (i * 1.6)), (top + 3))
fill(c)
end
i = i + 1
end
end
else
if (k == "prod") then
c.fillStyle = "#1c2a3a"
c:fillRect((-3), (-9), 6, 6)
c.fillStyle = "#7fd8ff"
c:fillRect((-1), (-8), 2, 4)
if (Msin((t * 23)) > (-0.3)) then
local a
a = (Msin((t * 41)) * 4)
L(1.6, "#dff6ff", (-3), (top + 12), a, (top + 6), (-a), (top + 1), 2, (top - 6))
end
else
if (k == "lead") then
c.fillStyle = "#59616c"
c:fillRect((-5), (top + 1), 10, 7)
c.fillStyle = "#aab2bc"
c:fillRect((-5), (top + 1), 10, 2)
c.fillStyle = "#2a3038"
c:fillRect((-5), (top + 7), 10, 1.4)
else
if (k == "wrap") then
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
L(2, (TN(MOD(i, 2)) and "#f0d0a8" or "#c08a5a"), (-2.6), ((-4) + (i * 3)), 2.6, ((-5.4) + (i * 3)))
end
i = i + 1
end
end
L(1.4, "#e0b48a", 2, 8, 6, (13 + (Msin((t * 6)) * 1.5)))
else
L(2, "#d8dee4", 0, (top + 3), (-6), (top + 1), (-8.5), (top + 6), (-5.5), (top + 9))
L(0.8, "#ff6a72", (-6), (top + 1.6), (-8), (top + 6))
end
end
end
end
end
do return end
end
lng = _M.D.GUN[look].long
e = (T(lng) and 27 or 14)
c:save()
if (k == "muffle") then
c.fillStyle = "#23272e"
c:fillRect(e, (-3.4), 13, 4.6)
c.fillStyle = "#5a626e"
c:fillRect(e, (-3.4), 13, 1.2)
else
if (k == "optic") then
c.fillStyle = "#1b2026"
c:fillRect(0, (-9.4), 13, 4)
c:fillRect(4, (-5.6), 4, 2.4)
c.fillStyle = "#7fffd0"
c:fillRect(12, (-8.8), 1.8, 2.8)
if T(_M.V.deco.los) then
c.globalAlpha = 0.35
c.fillStyle = "#ff3b36"
c:fillRect(e, (-1.8), 120, 0.9)
end
else
if (k == "mag") then
c.fillStyle = "#c9a24a"
c:beginPath()
c:moveTo((T(lng) and 9 or 1), 3)
c:lineTo((T(lng) and 15 or 6), 3)
c:lineTo((T(lng) and 18 or 7), 14)
c:lineTo((T(lng) and 12 or 2), 15)
fill(c)
else
if (k == "barrel") then
c.fillStyle = "#a9b4bd"
c:fillRect((e - 8), (-3.2), 12, 3.8)
c.fillStyle = "#3a4048"
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
c:fillRect(((e - 6) + (i * 3.4)), (-2.4), 1.4, 2)
end
i = i + 1
end
end
else
c.fillStyle = C
c:fillRect((e - 5), (-4), 4, 5.4)
c.globalAlpha = (0.55 + (0.45 * Msin((t * 9))))
c.fillStyle = "#fff"
c:fillRect((e - 4), (-2.6), 2, 2.4)
end
end
end
end
c:restore()
end
_M.gunArt = function(c, look)
local steel, R, wood
c:rotate(((-math.pi) / 2))
steel = function(y, h, k)
local q
q = c:createLinearGradient(0, y, 0, (y + h))
q:addColorStop(0, (T(k) and "#7d868e" or "#5a626a"))
q:addColorStop(0.4, (T(k) and "#4a5158" or "#30353b"))
q:addColorStop(1, "#15181b")
do
return q
end
end
R = function(col, x, y, w_, h, r)
c.fillStyle = col
_M.rr(c, x, y, w_, h, OR(r, 0.8))
fill(c)
end
wood = function(y, h)
local q
q = c:createLinearGradient(0, y, 0, (y + h))
q:addColorStop(0, "#b5763c")
q:addColorStop(1, "#5e3416")
do
return q
end
end
if (look == "pistol") then
_M.poly(c, "#1d2024", ARR({[0] = (-3.6), (-1), 2.6, (-1), 1.2, 9, (-5.4), (9)}, 8))
do
local k
k = 1
while true do
if not LT(k, 8) then break end
do
c.fillStyle = "#3a4047"
c:fillRect(((-3.6) - (k * 0.12)), k, 4, 0.7)
end
k = (k + 1.8)
end
end
c.strokeStyle = "#1d2024"
c.lineWidth = 1.2
c:beginPath()
c:moveTo(2, 0.6)
c:quadraticCurveTo(3, 4.4, 7.4, 3.4)
c:lineTo(8, 0)
c:stroke()
R("#24282d", (-4), (-2.4), 17, 3, 0.8)
R(steel((-6.6), 4.8, 1), (-5), (-6.6), 19.6, 4.8, 1)
c.fillStyle = "#1a1d21"
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
c:fillRect(((-3.8) + (k * 1.3)), (-6), 0.6, 3.6)
end
k = k + 1
end
end
R("#14171a", 3.6, (-6.4), 4, 2, 0.4)
c.fillStyle = "#e8edf0"
c:fillRect(12.4, (-7.5), 1.3, 1)
c.fillStyle = "#2b3036"
c:fillRect((-4.4), (-7.6), 2, 1.2)
R("#0b0c0e", 13.8, (-5.2), 1.4, 2.2, 0.3)
else
if (look == "shotgun") then
c.fillStyle = wood((-3), 9)
c:beginPath()
c:moveTo((-2), (-3.4))
c:lineTo((-6), (-1.6))
c:lineTo((-18), 0.6)
c:lineTo((-18), 8)
c:lineTo((-7), 4)
c:quadraticCurveTo((-3), 6.4, (-1.4), 5.4)
c:lineTo(1, 0.6)
fill(c)
R("#1a1614", (-19.4), 0.4, 1.8, 7.8, 0.6)
R(steel((-5), 6, 1), (-3), (-5), 13, 6, 1.2)
R("#0f1113", 2, (-3.4), 5, 1.8, 0.4)
R(steel((-4.8), 2.6, 1), 9, (-4.8), 25, 2.6, 0.8)
R(steel((-1.8), 2.4), 9, (-1.8), 21, 2.4, 0.8)
R(wood((-2.6), 4.6), 13, (-2.6), 10.6, 4.6, 1.4)
c.fillStyle = "rgba(40,20,8,.6)"
do
local k
k = 0
while true do
if not LT(k, 6) then break end
do
c:fillRect((14.2 + (k * 1.5)), (-2.2), 0.6, 3.8)
end
k = k + 1
end
end
c.strokeStyle = "#1d2024"
c.lineWidth = 1.1
c:beginPath()
c:moveTo(0.6, 1)
c:quadraticCurveTo(1.6, 4.6, 5.4, 1)
c:stroke()
c.fillStyle = "#ffcf6a"
c:fillRect(32, (-6), 1.4, 1.3)
else
if (look == "crossbow") then
c.fillStyle = wood((-3), 8)
c:beginPath()
c:moveTo(24, (-2.6))
c:lineTo((-4), (-2.8))
c:lineTo((-15), (-1.8))
c:lineTo((-15.6), 5.4)
c:lineTo((-7), 2.6)
c:lineTo((-4), 1.4)
c:lineTo((-3.4), 7.6)
c:lineTo(0, 7.6)
c:lineTo(1, 1.2)
c:lineTo(24, 0.4)
fill(c)
R("#14171a", (-16.8), (-2), 1.8, 7.6, 0.6)
R("#2a2f34", (-3), (-4.2), 27, 1.7, 0.4)
c.strokeStyle = "#15181b"
c.lineWidth = 3
c:beginPath()
c:moveTo(15, (-13))
c:quadraticCurveTo(24.5, (-7), 23, (-1.6))
c:quadraticCurveTo(24.5, 5, 15, 10)
c:stroke()
c.lineWidth = 1.2
c.strokeStyle = "#59636c"
c:beginPath()
c:moveTo(15.4, (-12.4))
c:quadraticCurveTo(23.4, (-7), 22.4, (-1.6))
c:quadraticCurveTo(23.4, 4.6, 15.4, 9.4)
c:stroke()
c.strokeStyle = "#f0e8d6"
c.lineWidth = 0.7
c:beginPath()
c:moveTo(15, (-13))
c:lineTo(4, (-4))
c:lineTo(15, 10)
c:stroke()
R("#c9ced2", 4, (-5.4), 24, 1.1, 0.4)
_M.poly(c, "#eef3f5", ARR({[0] = 28, (-6.6), 32, (-4.9), 28, ((-3.2))}, 6))
_M.poly(c, "#d9483c", ARR({[0] = 4, (-5.4), 1.4, (-7), 6, ((-5.4))}, 6))
R("#1c2024", (-2), (-8.4), 9, 2.8, 1.2)
c.fillStyle = "#7fd8ff"
c:fillRect(6.4, (-8), 1, 2)
c.strokeStyle = "#4a5259"
c.lineWidth = 1.4
c:strokeRect(24, (-3.4), 4, 3.8)
else
if (look == "glock") then
_M.poly(c, "#22262b", ARR({[0] = (-3.4), (-1), 2.4, (-1), 1.4, 9.4, (-4.8), (9.4)}, 8))
c.fillStyle = "#3a4048"
do
local k
k = 1.4
while true do
if not LT(k, 8) then break end
do
c:fillRect(((-3.4) - (k * 0.1)), k, 4.2, 0.8)
end
k = (k + 1.8)
end
end
c.strokeStyle = "#22262b"
c.lineWidth = 1.3
c:beginPath()
c:moveTo(2.2, 3.6)
c:lineTo(7.4, 3.6)
c:lineTo(7.8, 0)
c:stroke()
R("#2b3036", (-4), (-2.2), 16, 2.6, 0.4)
R(steel((-6.4), 4.6, 1), (-4.8), (-6.4), 18, 4.6, 0.4)
c.fillStyle = "#14171a"
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
c:fillRect(((-4) + (k * 1.4)), (-5.8), 0.7, 3.4)
end
k = k + 1
end
end
R("#14171a", 13, (-5.4), 1.4, 2.4, 0.2)
c.fillStyle = "#fff"
c:fillRect((-4.2), (-7.2), 1.6, 0.9)
c:fillRect(12, (-7.2), 1.2, 0.9)
else
if (look == "deagle") then
local s
_M.poly(c, "#1b1d21", ARR({[0] = (-3.8), (-1), 3, (-1), 1.6, 10.6, (-5.8), (10.6)}, 8))
c.fillStyle = "#4a2f22"
c:fillRect((-3.6), 1, 4.4, 7.6)
c.strokeStyle = "#8d959c"
c.lineWidth = 1.5
c:beginPath()
c:moveTo(2.6, 4.4)
c:lineTo(8.6, 4.2)
c:lineTo(9, 0)
c:stroke()
R("#aab2b8", (-4.4), (-2.6), 21, 3.6, 0.4)
s = c:createLinearGradient(0, (-8.6), 0, (-2.4))
s:addColorStop(0, "#f2f5f7")
s:addColorStop(0.5, "#b4bcc2")
s:addColorStop(1, "#6f787f")
R(s, (-5.6), (-8.4), 24.6, 6, 0.6)
_M.poly(c, "#8a9299", ARR({[0] = 9, (-8.4), 19, (-8.4), 19, (-6.4), 12, ((-6.4))}, 8))
c.fillStyle = "#5a6269"
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
c:fillRect(((-4.6) + (k * 1.5)), (-7.6), 0.8, 4.4)
end
k = k + 1
end
end
R("#16181b", 18.6, (-7), 1.4, 3, 0.2)
else
if (look == "mp5") then
R("#191c20", (-17), (-2.4), 13, 2, 0.4)
_M.poly(c, "#191c20", ARR({[0] = (-18.6), (-3.6), (-16), (-3.6), (-16), 6.4, (-18.6), (5)}, 8))
R("#23272c", (-5), (-5.4), 19, 5.6, 0.8)
_M.poly(c, "#1f2327", ARR({[0] = (-3.4), 0, 2.2, 0, 1, 8.6, (-4.6), (8.6)}, 8))
_M.poly(c, "#15171a", ARR({[0] = 6, 0, 10, 0, 13, 11.4, 9, (12)}, 8))
R("#2f353b", 13, (-5), 11, 4.8, 1.2)
c.fillStyle = "#15171a"
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
c:fillRect((14.4 + (k * 2.3)), (-4.2), 1.1, 3.2)
end
k = k + 1
end
end
R("#0f1113", 24, (-4), 5, 2, 0.3)
R("#3a4047", (-2), (-6.8), 14, 1.5, 0.4)
R("#191c20", 22, (-7.8), 2, 3, 0.3)
R("#191c20", (-4), (-7.6), 2, 2, 0.3)
c.fillStyle = "#c0392b"
c:fillRect((-1), (-2.8), 1.6, 1)
else
if (look == "k1a") then
c.strokeStyle = "#25292e"
c.lineWidth = 1.4
c:beginPath()
c:moveTo((-5), (-3.4))
c:lineTo((-17), (-3.4))
c:moveTo((-5), (-0.4))
c:lineTo((-17), 0.6)
c:stroke()
R("#25292e", (-18.4), (-4.4), 2, 8, 0.4)
R("#2c3137", (-5.4), (-5.4), 17, 5.6, 0.6)
_M.poly(c, "#1c1f23", ARR({[0] = (-3.4), 0, 2.2, 0, 0.6, 8.8, (-5), (8.8)}, 8))
_M.poly(c, "#3a4046", ARR({[0] = 5, 0, 9.4, 0, 11, 11, 7, (11.6)}, 8))
R("#1c1f23", 11.4, (-5), 9.6, 5, 1)
c.fillStyle = "#0f1113"
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
c:fillRect((12.8 + (k * 2.6)), (-4), 1.4, 1.6)
end
k = k + 1
end
end
R("#15181b", 21, (-4), 7, 2, 0.3)
R("#2c3137", 27.4, (-4.8), 4.4, 3.4, 0.5)
R("#1c1f23", (-3), (-7.4), 3, 2.2, 0.3)
_M.poly(c, "#1c1f23", ARR({[0] = 18, (-5), 20.6, (-5), 19.8, (-8.6), 18.8, ((-8.6))}, 8))
else
if (look == "k2") then
_M.poly(c, "#2a2e33", ARR({[0] = (-5), (-4.6), (-19), (-3), (-20), (-3), (-20), 5.6, (-17.6), 5.6, (-9), 1, (-5), (0.6)}, 14))
R("#15181b", (-21), (-3.2), 1.6, 9, 0.3)
R("#32373d", (-5.4), (-5.6), 17, 6, 0.6)
_M.poly(c, "#1e2226", ARR({[0] = (-3.4), 0.2, 2.2, 0.2, 0.6, 9, (-5), (9)}, 8))
_M.poly(c, "#454c53", ARR({[0] = 5, 0.2, 9.4, 0.2, 11.8, 11.4, 7.6, (12.2)}, 8))
c.fillStyle = "#2b3036"
c:fillRect(7, 4, 3.4, 1)
c:fillRect(7.8, 7, 3.4, 1)
R("#1e2226", 11.4, (-5.2), 13, 5.2, 1)
c.fillStyle = "#0f1113"
do
local k
k = 0
while true do
if not LT(k, 5) then break end
do
c:fillRect((12.8 + (k * 2.4)), (-4.2), 1.2, 1.2)
end
k = k + 1
end
end
R("#15181b", 24, (-4), 11, 1.9, 0.3)
R("#2a2e33", 34, (-4.6), 4.6, 3.2, 0.4)
R("#1e2226", 13, (-6.8), 13, 1.4, 0.3)
_M.poly(c, "#1e2226", ARR({[0] = 27, (-4), 29.8, (-4), 29, (-9), 27.8, ((-9))}, 8))
R("#1e2226", (-4.4), (-8), 3.4, 2.6, 0.3)
c.fillStyle = "#59636c"
c:fillRect((-4), (-5), 14, 0.8)
else
if (look == "m4") then
R("#23272c", (-18.6), (-4.4), 6, 9.4, 0.8)
R("#1a1d21", (-13), (-3.6), 9, 3, 0.3)
R("#2e3339", (-5), (-5.4), 16, 5.8, 0.4)
_M.poly(c, "#1a1d21", ARR({[0] = (-3), 0.4, 2, 0.4, (-0.4), 9, (-5.2), (8)}, 8))
_M.poly(c, "#3a4148", ARR({[0] = 5, 0.4, 9.2, 0.4, 10.8, 11, 6.8, (11.8)}, 8))
R("#3a4148", 11, (-5.6), 14, 5.6, 0.4)
c.fillStyle = "#1a1d21"
do
local k
k = 0
while true do
if not LT(k, 6) then break end
do
c:fillRect((12 + (k * 2.2)), (-5.6), 1.1, 1.1)
c:fillRect((12 + (k * 2.2)), (-1.2), 1.1, 1.1)
end
k = k + 1
end
end
R("#15181b", 25, (-3.8), 8, 1.8, 0.2)
R("#23272c", 32, (-4.4), 4, 3, 0.4)
R("#1a1d21", (-5), (-6.8), 30, 1.3, 0.2)
R("#0f1113", (-1), (-11), 9, 4.2, 1)
c.fillStyle = "#7fd8ff"
c:fillRect(7, (-10.2), 1.2, 2.6)
_M.poly(c, "#1a1d21", ARR({[0] = 22, (-6.8), 24.4, (-6.8), 23.8, (-10), 22.8, ((-10))}, 8))
_M.poly(c, "#1a1d21", ARR({[0] = 16, 0, 19, 0, 18.4, 6.4, 16, (6.4)}, 8))
else
if (look == "ak47") then
c.fillStyle = wood((-4), 10)
c:beginPath()
c:moveTo((-5), (-4))
c:lineTo((-19), (-0.6))
c:lineTo((-20.4), 6.8)
c:lineTo((-17), 7)
c:lineTo((-5), 0.8)
fill(c)
R("#1a1614", (-21), (-0.6), 1.6, 7.8, 0.3)
R("#3a3f45", (-5.6), (-5.4), 18, 6, 0.5)
c.fillStyle = "#565d64"
c:fillRect((-5), (-5.2), 17, 1.4)
c.fillStyle = wood(0, 9)
c:beginPath()
c:moveTo((-3), 0.4)
c:lineTo(1.8, 0.4)
c:lineTo(0, 8.8)
c:lineTo((-5), 8.2)
fill(c)
c.fillStyle = "#c0662c"
c:beginPath()
c:moveTo(5, 0.4)
c:lineTo(10, 0.4)
c:quadraticCurveTo(12, 7, 17.4, 11.4)
c:lineTo(13.4, 14.4)
c:quadraticCurveTo(6.6, 9, 5, 0.4)
fill(c)
c.fillStyle = "#8a4218"
do
local _t141, _t142 = ITER(ARR({[0] = 3.4, 6.4, (9.4)}, 3)), 0
while _t142 < _t141.n do
local q
q = _t141[_t142]
_t142 = _t142 + 1
do
c:fillRect((6.4 + (q * 0.4)), q, 4.6, 0.9)
end
end
end
R(wood((-5.6), 5.8), 12, (-5.4), 11, 5.6, 1)
R(steel((-7.6), 2.2, 1), 12, (-7.6), 13, 2.2, 0.5)
R("#1c1f23", 23, (-4.2), 12, 2, 0.3)
_M.poly(c, "#1c1f23", ARR({[0] = 30, (-4), 33, (-4), 32.4, (-9.4), 31, ((-9.4))}, 8))
R("#2b2f34", 35, (-4.6), 3, 2.8, 0.3)
R("#1c1f23", 9, (-8.4), 3, 2.8, 0.3)
else
if (look == "benelli") then
_M.poly(c, "#22262a", ARR({[0] = (-4.6), (-4), (-18.6), (-1.4), (-19.4), 6.6, (-16.6), 6.8, (-7), 1.6, (-4.6), (1)}, 12))
_M.poly(c, "#1a1d20", ARR({[0] = (-3.4), 0, 1.6, 0, (-0.4), 8.2, (-5.2), (7.4)}, 8))
R("#33393f", (-5), (-5.6), 17, 6, 0.6)
R("#0f1113", 1, (-4), 6, 1.8, 0.3)
R(steel((-5.4), 2.6, 1), 12, (-5.4), 23, 2.6, 0.4)
R(steel((-2.4), 2.8), 12, (-2.4), 19, 2.8, 0.4)
R("#22262a", 12, (-4.4), 11.6, 5.4, 1.2)
c.fillStyle = "#0f1113"
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
c:fillRect((13.6 + (k * 2.5)), (-2.4), 1.2, 2.4)
end
k = k + 1
end
end
R("#1a1d20", (-3), (-8), 4, 2.6, 0.4)
R("#c8342c", 33.4, (-6.6), 1.6, 1.4, 0.2)
else
if (look == "k14") then
_M.poly(c, "#5b6246", ARR({[0] = (-4), (-3.6), (-9), (-4.4), (-23), (-4.4), (-24), 5.8, (-20.6), 6, (-14), 2, (-6), 2, (-4.6), 8.6, 0.6, 8.6, 1.4, 1.6, 19, 1.2, 19, ((-3.6))}, 24))
R("#474d36", (-21), (-6.2), 9, 2, 0.6)
R("#1a1d20", (-25), (-4.2), 1.6, 10, 0.3)
R("#22262a", (-3), (-5.4), 16, 2.6, 0.4)
R("#1a1d20", 4.6, 1.4, 5.6, 4.6, 0.4)
R(steel((-5.2), 2.4, 1), 13, (-5.2), 28, 2.4, 0.4)
R("#22262a", 40, (-6), 5, 4, 0.5)
R("#0f1113", (-4), (-12.4), 18, 4, 1.4)
R("#1a1d20", (-6), (-13.2), 4, 5.6, 0.8)
R("#1a1d20", 12, (-13.4), 5, 6, 0.8)
c.fillStyle = "#6fd0ff"
c:fillRect(16.4, (-12.4), 1, 4)
R("#1a1d20", 0, (-8.6), 2, 3.4, 0.2)
R("#1a1d20", 8.6, (-8.6), 2, 3.4, 0.2)
c.strokeStyle = "#1a1d20"
c.lineWidth = 1.4
c:beginPath()
c:moveTo(16, 0)
c:lineTo(24, 7)
c:stroke()
R("#8d959c", (-5), (-4.6), 3.4, 1.4, 0.4)
else
if (look == "k3") then
_M.poly(c, "#23272b", ARR({[0] = (-5), (-5), (-18), (-4), (-19.6), 6, (-16.6), 6.2, (-9), 1.6, (-5), (1)}, 12))
R("#2e3338", (-5.6), (-7), 22, 8, 0.6)
R("#454c53", (-5), (-8.2), 17, 2, 0.4)
_M.poly(c, "#1a1d20", ARR({[0] = (-3.4), 1, 1.8, 1, 0.2, 9, (-5), (9)}, 8))
R("#4e5638", 3.4, 1.2, 11, 10, 1)
R("#3c4329", 3.4, 5, 11, 1.2, 0.2)
c.fillStyle = "#d8b040"
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
c:fillRect((4 + (k * 1.6)), ((-1.6) + (k * 0.6)), 1.1, 2.6)
end
k = k + 1
end
end
R("#1a1d20", 16, (-6), 9, 5, 0.8)
c.fillStyle = "#0f1113"
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
c:fillRect((17.4 + (k * 2.5)), (-4.6), 1.2, 2.2)
end
k = k + 1
end
end
R(steel((-5.4), 2.4, 1), 25, (-5.4), 15, 2.4, 0.3)
R("#23272b", 39, (-6), 4.6, 3.6, 0.4)
c.strokeStyle = "#1a1d20"
c.lineWidth = 1.5
c:beginPath()
c:moveTo(27, (-3))
c:lineTo(22, 5)
c:moveTo(27, (-3))
c:lineTo(31, 5)
c:stroke()
c:beginPath()
c:moveTo(4, (-8.4))
c:lineTo(6, (-11.4))
c:lineTo(13, (-11.4))
c:lineTo(14, (-8.4))
c:stroke()
else
if (look == "m79") then
c.fillStyle = wood((-4), 11)
c:beginPath()
c:moveTo((-3), (-4))
c:lineTo((-18), (-1.6))
c:lineTo((-19), 7)
c:lineTo((-15.6), 7.2)
c:lineTo((-6), 3)
c:quadraticCurveTo((-3.6), 6, (-1), 5.4)
c:lineTo(1.4, 0.8)
fill(c)
R("#1a1614", (-20), (-1.6), 1.6, 9, 0.3)
R("#3a4046", (-4), (-6.6), 9, 7, 0.8)
R(steel((-7.6), 8.4, 1), 5, (-7.6), 19, 8.4, 1.4)
R("#565d64", 22, (-8.2), 3, 9.6, 0.8)
R("#0c0d0f", 25, (-6.4), 1, 6, 0.2)
c.fillStyle = wood((-1), 5)
c:fillRect(8, 0.4, 11, 4)
R("#23272b", 10, (-11.6), 1.6, 4, 0.2)
R("#23272b", 14, (-11.6), 1.6, 4, 0.2)
R("#23272b", 10, (-12), 5.6, 1.2, 0.2)
c.strokeStyle = "#23272b"
c.lineWidth = 1.2
c:beginPath()
c:moveTo(0.6, 1)
c:quadraticCurveTo(1.8, 4.6, 5.6, 0.6)
c:stroke()
else
R("#f0b32c", (-5), (-9), 17, 8, 2.4)
R("#d2921a", (-5), (-4), 17, 3, 1)
_M.poly(c, "#1f2225", ARR({[0] = (-4.4), (-2), 1.4, (-2), 0, 8.4, (-5.6), (8.4)}, 8))
R("#2b2f33", (-7), 8, 9.4, 4, 1.2)
c.fillStyle = "#57d38a"
c:fillRect((-5.4), 9.2, 2, 1.2)
R("#15181b", 11.4, (-7.4), 5.4, 5.4, 1)
R("#9aa3aa", 16.4, (-5.8), 2.6, 2.2, 0.4)
c:save()
c:translate(13, (-2.4))
c:rotate(0.42)
R("#4a5259", (-13.5), 0.4, 14, 3.8, 0.8)
c.fillStyle = "#d6dde1"
do
local k
k = 0
while true do
if not LT(k, 7) then break end
do
c:fillRect(((-12.6) + (k * 1.7)), 1, 0.7, 2.6)
end
k = k + 1
end
end
c:restore()
c.strokeStyle = "#1f2225"
c.lineWidth = 1.2
c:beginPath()
c:moveTo(1, 0)
c:quadraticCurveTo(2.4, 4, 6, (-0.6))
c:stroke()
R("#15181b", (-3), (-7.6), 8, 1.6, 0.6)
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
_M.charm = function(c, Ch, t, sway)
if ((Ch.k == "watch") or (Ch.k == "steth")) then
do return end
end
c:save()
c:translate((-17), 5)
c:rotate(((Msin((t * 3)) * 0.12) + (sway * 0.03)))
c.strokeStyle = "#efe6d8"
c.lineWidth = 1.4
c:beginPath()
c:moveTo(0, (-6))
c:lineTo(0, 1)
c:stroke()
c:translate(0, 6)
if (Ch.k == "invoice") then
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
do
local _t143
if (i == 2) then
_t143 = Ch.a
else
_t143 = Ch.b
end
c.fillStyle = _t143
end
c:save()
c:rotate(((i - 1) * 0.22))
c:fillRect((-4.6), (-3), 9.4, 13)
c:restore()
end
i = i + 1
end
end
c.fillStyle = Ch.c
c:fillRect((-2.6), 0, 6, 1.6)
c:fillRect((-2.6), 3.4, 4.4, 1.6)
else
if (Ch.k == "tape") then
c.fillStyle = Ch.a
_M.rr(c, (-6), (-4), 13, 12, 3)
fill(c)
c.fillStyle = Ch.b
c:beginPath()
c:arc(0.4, 2, 3, 0, _M.TAU)
fill(c)
c.fillStyle = Ch.c
c:fillRect(5, 6, 3, 9)
else
if (Ch.k == "coin") then
c.fillStyle = Ch.b
c:beginPath()
c:arc(0, 0, 6.4, 0, _M.TAU)
fill(c)
c.fillStyle = Ch.a
c:beginPath()
c:arc(0, 0, 5, 0, _M.TAU)
fill(c)
c.fillStyle = Ch.c
c:fillRect((-1), (-3), 2, 6)
else
if (Ch.k == "whistle") then
c.fillStyle = Ch.a
_M.rr(c, (-4), (-4), 12, 5.6, 2)
fill(c)
c:beginPath()
c:arc((-1), 1.6, 5, 0, _M.TAU)
fill(c)
c.fillStyle = Ch.c
c:beginPath()
c:arc((-1), 1.6, 2, 0, _M.TAU)
fill(c)
else
if (Ch.k == "photo") then
c:rotate(0.14)
c.fillStyle = Ch.a
c:fillRect((-7), (-6), 14, 15)
c.fillStyle = Ch.b
c:fillRect((-5.2), (-4.2), 10.4, 9)
c.fillStyle = Ch.c
c:beginPath()
c:arc((-1.8), 1.6, 2.2, 0, _M.TAU)
c:arc(2.4, 1.8, 2, 0, _M.TAU)
fill(c)
else
local w_
c.fillStyle = Ch.a
_M.rr(c, (-4), (-1), 8, 11, 1.6)
fill(c)
c.fillStyle = Ch.b
c:fillRect((-4), 2, 8, 1.6)
w_ = (Msin((t * 11)) * 1.6)
c.fillStyle = Ch.c
c:beginPath()
c:moveTo((-3), (-1))
c:quadraticCurveTo((-4), (-8), w_, (-13))
c:quadraticCurveTo(4, (-7), 3, (-1))
fill(c)
c.fillStyle = "#fff2b0"
c:beginPath()
c:arc(0, (-3), 2, 0, _M.TAU)
fill(c)
end
end
end
end
end
c:restore()
end
_M.torso = function(c, A, look)
local k
k = A.k
if (k == "courier") then
c.fillStyle = A.b
c:fillRect((-9.4), (-4), 18, 5.4)
c:beginPath()
c:moveTo(2, (-26.6))
c:lineTo(9.8, (-25))
c:lineTo(10.2, (-15))
c:lineTo(3.4, (-15))
fill(c)
c.fillStyle = A.c
c:fillRect((-9.8), (-14), 20, 4.6)
c.fillStyle = "#fffbe0"
c:fillRect((-9.8), (-12.4), 20, 1.6)
c.fillStyle = A.c
c:beginPath()
c:moveTo((-6), (-26))
c:lineTo((-2.6), (-26))
c:lineTo(0.4, (-14))
c:lineTo((-3.4), (-14))
fill(c)
c.strokeStyle = "#0a2c2c"
c.lineWidth = 1.3
c:beginPath()
c:moveTo(4, (-24))
c:lineTo(3.4, 1)
c:stroke()
else
if (k == "medcoat") then
c.strokeStyle = A.b
c.lineWidth = 1.6
c:beginPath()
c:moveTo(3.4, (-21))
c:lineTo(3.4, 2)
c:stroke()
c.fillStyle = A.b
c:beginPath()
c:moveTo((-1), (-26.6))
c:lineTo(9, (-26))
c:lineTo(3.6, (-15.4))
fill(c)
c.fillStyle = A.c
c:fillRect((-9), (-7.4), 18, 4.4)
c:fillRect((-7.4), (-19), 7.6, 2.8)
c:fillRect((-5), (-21.4), 2.8, 7.6)
else
if (k == "plate") then
c.fillStyle = A.b
c:fillRect((-7.6), (-27), 3.2, 8)
c:fillRect(4.2, (-27), 3.2, 8)
c.fillStyle = A.a
c:beginPath()
c:moveTo((-8.6), 2)
c:lineTo((-9), (-19))
c:lineTo((-5), (-22))
c:lineTo(7, (-22))
c:lineTo(10.6, (-19))
c:lineTo(9.2, 2)
fill(c)
c.fillStyle = _M.shade(A.a, 0.28)
c:fillRect((-8), (-20.6), 17, 2)
c.fillStyle = A.b
c:fillRect((-8.8), (-9.4), 18.4, 1.8)
do
local _t144, _t145 = ITER(ARR({[0] = ARR({[0] = (-6.6), ((-16.6))}, 2), ARR({[0] = 7, ((-16.6))}, 2), ARR({[0] = (-6.4), ((-5.4))}, 2), (ARR({[0] = 6.8, ((-5.4))}, 2))}, 4)), 0
while _t145 < _t144.n do
local x, y
local _t146 = _t144[_t145]
x = _t146[0]
y = _t146[1]
_t145 = _t145 + 1
do
c:beginPath()
c:arc(x, y, 1.4, 0, _M.TAU)
fill(c)
end
end
end
c.fillStyle = A.c
c:fillRect((-3.6), (-16), 7.4, 4)
c.fillStyle = "#2a1c14"
c:fillRect((-9), (-1.8), 18.4, 4.4)
else
if (k == "jacket") then
c.fillStyle = A.b
c:fillRect((-9.4), (-5), 18.4, 5.6)
c:beginPath()
c:moveTo((-3), (-26.6))
c:lineTo(3, (-15))
c:lineTo(9.6, (-26))
c:lineTo(9.6, (-21))
c:lineTo(3, (-9))
c:lineTo((-7), (-25))
fill(c)
c.strokeStyle = _M.shade(A.b, (-0.4))
c.lineWidth = 1.4
c:beginPath()
c:moveTo(3, (-13))
c:lineTo(3, 1)
c:stroke()
c.fillStyle = A.c
c:fillRect((-9.6), (-12.4), 11, 2.6)
c:fillRect(4.6, (-12.4), 5.4, 2.6)
c.fillStyle = A.b
c:fillRect((-7.6), (-19.6), 6.4, 5)
else
if (k == "vest") then
c.fillStyle = A.b
_M.rr(c, (-8), (-30), 14, 6, 2)
fill(c)
c.fillStyle = A.a
c:beginPath()
c:moveTo((-9.4), 0)
c:lineTo((-10.6), (-22))
c:lineTo((-6), (-26.4))
c:lineTo(7, (-26.4))
c:lineTo(11, (-22))
c:lineTo(9.6, 0)
fill(c)
c.fillStyle = A.b
c:fillRect((-8.6), (-22), 18, 7)
do
local _t147, _t148 = ITER(ARR({[0] = (-8.6), (-2.4), (3.8)}, 3)), 0
while _t148 < _t147.n do
local x
x = _t147[_t148]
_t148 = _t148 + 1
do
_M.rr(c, x, (-11.6), 5.4, 9, 1.4)
fill(c)
end
end
end
c.fillStyle = A.c
c:fillRect((-6.6), (-20), 8, 2.8)
do
local _t149, _t150 = ITER(ARR({[0] = (-8.6), (-2.4), (3.8)}, 3)), 0
while _t150 < _t149.n do
local x
x = _t149[_t150]
_t150 = _t150 + 1
do
c:fillRect((x + 1), (-11), 3.4, 1.3)
end
end
end
else
if (k == "padding") then
c.fillStyle = A.b
c:fillRect((-9), (-7), 18, 8)
c.fillStyle = A.a
c:beginPath()
c:moveTo((-9.6), (-8))
c:lineTo((-10.6), (-22))
c:lineTo(0, (-26.4))
c:lineTo(11.4, (-22))
c:lineTo(10.4, (-9))
c:lineTo(1, (-5))
fill(c)
c.fillStyle = A.c
c:beginPath()
c:moveTo((-9), (-14))
c:lineTo(1, (-9.6))
c:lineTo(10.6, (-15))
c:lineTo(10.4, (-12))
c:lineTo(1, (-6.6))
c:lineTo((-9), (-11))
fill(c)
c.fillStyle = A.b
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
c:fillRect(((-8.4) + (i * 1)), ((-5.4) + (i * 2.2)), (16 - (i * 2)), 1.2)
end
i = i + 1
end
end
else
c.fillStyle = A.b
c:beginPath()
c:moveTo((-11), (-20))
c:quadraticCurveTo((-13), (-30), (-3), (-28))
c:lineTo(9, (-27))
c:quadraticCurveTo(11.6, (-22), 7, (-20))
fill(c)
c.strokeStyle = A.b
c.lineWidth = 1.8
c:beginPath()
c:moveTo(3.4, (-21))
c:lineTo(3.4, 2)
c:stroke()
c.fillStyle = A.c
do
local _t151, _t152 = ITER(ARR({[0] = (-17), (-11), ((-5))}, 3)), 0
while _t152 < _t151.n do
local y
y = _t151[_t152]
_t152 = _t152 + 1
do
c:beginPath()
c:arc(3.4, y, 1.7, 0, _M.TAU)
fill(c)
end
end
end
c.fillStyle = "rgba(255,255,255,.35)"
c:fillRect((-7), (-21), 2.6, 18)
end
end
end
end
end
end
if T(A.r) then
c.strokeStyle = A.r
c.lineWidth = (T(A.hi) and 2.2 or 1.6)
c:beginPath()
c:moveTo((-9), 1)
c:lineTo(9, 1)
c:moveTo((-10), (-20))
c:lineTo((-6), (-25.4))
c:moveTo(7, (-25.4))
c:lineTo(11, (-20))
c:stroke()
end
end
_M.fight = function(wep, c, q)
local st, rd, name, K, two, at, T_, i, u, t1, k
do
local _t153 = _M.STY[wep]
if not T(_t153) then
_t153 = _M.STY.crowbar
end
st = _t153
end
rd = _M.RDY[st[0]]
name = ((c == 4) and "stab" or ((c == 5) and "lunge" or ((c == 6) and "drive" or ((c == 7) and "bash" or st[c]))))
K = _M.FK[name]
two = ((name ~= "bash") and (((st[0] == "two") or (name == "chop")) or (name == "drive")))
at = function(i)
local _t154
if LE(LEN(K), i) then
_t154 = ((name == "ham1") and Object_assign(OBJ({}, nil), rd, OBJ({w = (rd.w - _M.TAU)}, _K[12])) or rd)
else
_t154 = (T(K[i][1]) and Object_assign(OBJ({g = ARR({[0] = 0, (0)}, 2)}, _K[13]), K[i][1]) or rd)
end
return _t154
end
T_ = function(i)
return (LE(LEN(K), i) and 1 or K[i][0])
end
i = 0
while true do
if not (LT(i, LEN(K)) and LE(T_((i + 1)), q)) then break end
do
i = i + 1
end
end
if LE(LEN(K), i) then
do
return Object_assign(OBJ({two = two}, _K[14]), rd)
end
end
u = ((q - T_(i)) / (T_((i + 1)) - T_(i)))
t1 = T_((i + 1))
k = (LE(t1, 0.24) and (1 - ((1 - u) * (1 - u))) or (LE(t1, 0.38) and ((u * u) * (1.6 - (0.6 * u))) or (1 - Mpow((1 - u), 2.4))))
do
return Object_assign(_M.mix(at(i), at((i + 1)), k), OBJ({two = two}, _K[14]))
end
end
_M.sweep = function(wep, c, q, d)
local F, sx, sy, l, k, hx, hy
F = _M.fight(wep, c, q)
sx = (((F.p[0] + (Msin(F.l) * 24)) + 1.5) + (F.t * 3.4))
sy = (((F.p[1] * 1.15) - (Mcos(F.l) * 24)) + 4)
l = Mhypot(F.h[0], F.h[1])
k = ((l > 23) and (23 / l) or 1)
hx = (sx + (F.h[0] * k))
hy = (sy + (F.h[1] * k))
do
return ARR({[0] = (hx + (Msin(F.w) * d)), ((hy - (Mcos(F.w) * d)))}, 2)
end
end
_M.part = function(c, n, x, y, r, kx, ky, t)
local q
q = _M.GP[n]
if (not T(q)) then
do return end
end
c:save()
c:translate(x, y)
if T(r) then
c:rotate(r)
end
c:scale((kx * 0.2), (ky * 0.2))
c.tint = OR(t, nil)
c:drawImage(root.ATLAS, q[0], q[1], q[2], q[3], (-q[4]), (-q[5]), q[2], q[3])
c.tint = nil
c:restore()
end
_M.hero = function(c, look, o)
local BD, LW, TW, pk, br, lean, hipY, hipX, F, a1, a2, b1, b2, wa, l1, l2, r1, r2, ph, M, bk, cs, cc, sx, sy, W2, H, hg, Ar, ak
local Hn, Lg, lk, Ft, fk, Ch, ex, wv, sway, dk, hk, glove, gs2, hand, twist, sf, sb, longG, kick, pt, who, big, HA, BA, LA, T_, TB, f0, J, pair
local end_, frame, jb, bagF, bh, leg, lf, wh, arm
do
local _t155 = look.build
if not T(_t155) then
_t155 = ARR({[0] = 1, 1, (1)}, 3)
end
BD = _t155
end
LW = BD[2]
TW = BD[1]
pk = look.pack
c:save()
c:scale((BD[0] * 1.05), (BD[0] * 1.05))
br = (Msin((o.t * 3)) * 0.8)
lean = (o.run * 0.22)
hipY = (-29)
hipX = 0
F = nil
a1 = 0.3
a2 = 0.6
b1 = (-0.35)
b2 = 0.1
wa = 0.5
l1 = nil
l2 = nil
r1 = nil
r2 = nil
ph = o.ph
l1 = ((Msin(ph) * 0.85) * o.run)
l2 = ((l1 - ((Mmax(0, Mcos(ph)) * 1.15) * o.run)) - 0.04)
r1 = ((Msin((ph + math.pi)) * 0.85) * o.run)
r2 = ((r1 - ((Mmax(0, Mcos((ph + math.pi))) * 1.15) * o.run)) - 0.04)
if LT(0.1, o.run) then
hipY = (hipY + (Mabs(Msin(ph)) * (-2.5)))
a1 = (Msin((ph + math.pi)) * 0.8)
a2 = (a1 + 1)
b1 = (Msin(ph) * 0.8)
b2 = (b1 + 0.9)
wa = 1
end
if T(o.air) then
l1 = 0.7
l2 = (-0.5)
r1 = (-0.2)
r2 = (-0.9)
a1 = 1.1
a2 = 1.7
b1 = (-1)
b2 = (-0.4)
end
if LT(0, o.dodge) then
c:translate(0, (-20))
c:rotate(((1 - o.dodge) * _M.TAU))
c:translate(0, 22)
lean = 0.9
l1 = 1.5
l2 = (-0.4)
r1 = 1.2
r2 = (-0.6)
a1 = 1.4
a2 = 2
b1 = 1.2
b2 = 1.8
hipY = (-22)
else
if (T(o.atk) and LE(o.atk.c, 7)) then
F = _M.fight(OR(o.wep, "crowbar"), o.atk.c, o.atk.q)
if T(o.air) then
F.p = ARR({[0] = (F.p[0] * 0.4), ((-32))}, 2)
end
else
if T(o.atk) then
local q, k, e, f
q = o.atk.q
k = o.atk.c
e = (LT(q, 0.34) and (-(q / 0.34)) or ((Mmin(1, ((q - 0.34) / 0.2)) * 2) - 1))
f = (LT(0.6, q) and (1 - (((q - 0.6) / 0.4) * 0.4)) or 1)
if (k == 1) then
a1 = (2.6 - (((e + 1) * 1) * f))
a2 = (a1 + 0.2)
wa = ((((math.pi - a1) + 0.5) - ((1 - e) * 0.9)) + ((e + 1) * 0.75))
lean = (0.12 + (e * 0.18))
else
if (k == 2) then
a1 = (0.1 + (((e + 1) * 1.05) * f))
a2 = (a1 + 0.35)
wa = (2.4 - ((e + 1) * 1))
lean = (0.1 + (e * 0.12))
else
if (k == 4) then
local n
n = (((e + 1) / 2) * f)
a1 = ((-0.5) + (n * 2.1))
a2 = (1.9 - (n * 0.35))
wa = (math.pi / 2)
lean = (0.1 + (n * 0.3))
b1 = (-0.8)
b2 = 0.6
else
if (k == 5) then
local n
n = (((e + 1) / 2) * f)
a1 = ((-0.9) + (n * 2.5))
a2 = 1.6
wa = (math.pi / 2)
b1 = (1.5 * n)
b2 = 1.6
lean = ((-0.1) + (n * 0.55))
else
if (k == 6) then
local n
n = ((e + 1) / 2)
a1 = ((-1.4) + ((n * 3.1) * f))
a2 = (a1 + 0.15)
b1 = (a1 - 0.25)
b2 = a2
wa = 2.6
lean = ((-0.3) + (n * 0.6))
else
if (k == 7) then
local n
n = (((e + 1) / 2) * f)
b1 = (0.7 + (n * 0.95))
b2 = (1.4 + (n * 0.2))
a1 = (-0.6)
a2 = 0.5
wa = 0.6
lean = (0.05 + (n * 0.32))
else
a1 = (3.3 - (((e + 1) * 1.25) * f))
a2 = (a1 + 0.1)
wa = ((-0.7) + ((e + 1) * 1.35))
lean = ((-0.2) + ((e + 1) * 0.3))
b1 = (a1 - 0.2)
b2 = a2
end
end
end
end
end
end
l1 = 0.5
l2 = 0.05
r1 = (-0.45)
r2 = (-0.7)
hipY = (-27)
else
if T(o.search) then
lean = 0.75
hipY = (-20)
l1 = 1.1
l2 = (-0.5)
r1 = 0.4
r2 = (-1.2)
a1 = (1 + (Msin((o.t * 18)) * 0.3))
a2 = 1.5
b1 = (1.2 - (Msin((o.t * 18)) * 0.3))
b2 = 1.6
else
if T(o.use) then
a1 = 0.9
a2 = 2.4
b1 = 0.7
b2 = (1.9 + (Msin((o.t * 14)) * 0.3))
hipY = (-25)
l1 = 0.6
l2 = (-0.3)
r1 = (-0.1)
r2 = (-0.7)
else
if T(o.gun) then
b1 = 1.55
b2 = 1.6
a1 = 1.3
a2 = 1.7
wa = 0
else
if (((T(o.ready) and LT(o.run, 0.1)) and (not T(o.air))) and T(o.wep)) then
local st, bb
do
local _t156 = _M.STY[o.wep]
if not T(_t156) then
_t156 = _M.STY.crowbar
end
st = _t156[0]
end
F = Object_assign(OBJ({two = (st == "two")}, _K[14]), _M.RDY[st])
bb = Msin((o.t * 5.2))
F.p = ARR({[0] = F.p[0], ((F.p[1] + (bb * 0.6)))}, 2)
F.h = ARR({[0] = (F.h[0] + (bb * 0.5)), ((F.h[1] + (bb * 0.8)))}, 2)
F.w = (F.w + (bb * 0.04))
end
end
end
end
end
end
end
if T(o.hurt) then
F = nil
lean = (-0.5)
a1 = 0.9
a2 = 1.7
b1 = (-1.1)
b2 = (-0.5)
l1 = 0.55
l2 = 0.3
r1 = (-0.5)
r2 = (-0.9)
hipY = (-26)
hipX = (-4)
wa = 1.2
end
if T(F) then
lean = F.l
hipY = (F.p[1] + 3.4)
hipX = F.p[0]
wa = F.w
end
M = o.mem
bk = (T(M) and (1 - Mexp(((-Mmin(0.1, Mmax(0, (o.t - OR(M.t, 0))))) * (((T(o.atk) and LT(0.24, o.atk.q)) and LT(o.atk.q, 0.5)) and 90 or ((LT(0, o.dodge) or T(o.hurt)) and 60 or 24))))) or 1)
if T(M) then
if ((M.lean == nil) or ((o.t - M.t) > 0.25)) then
M.lean = lean
M.hipY = hipY
M.hipX = hipX
M.ang = nil
end
do
M.lean = (M.lean + ((lean - M.lean) * bk))
local _t157 = M.lean
lean = _t157
end
do
M.hipY = (M.hipY + ((hipY - M.hipY) * bk))
local _t158 = M.hipY
hipY = _t158
end
do
M.hipX = (M.hipX + ((hipX - M.hipX) * bk))
local _t159 = M.hipX
hipX = _t159
end
M.t = o.t
end
c:translate(hipX, 0)
hipY = ((hipY - 3.4) * 1.15)
cs = Msin(lean)
cc = Mcos(lean)
sx = (cs * 24)
sy = ((hipY - (cc * 24)) + (br * 0.4))
do
local _t160 = look.w
if not T(_t160) then
_t160 = OBJ({}, nil)
end
W2 = _t160
end
H = W2.head
do
local _t161 = H
if T(_t161) then
_t161 = H.k
end
hg = _t161
end
Ar = W2.armor
do
local _t162 = Ar
if T(_t162) then
_t162 = Ar.k
end
ak = _t162
end
Hn = W2.hands
Lg = W2.legs
do
local _t163 = Lg
if T(_t163) then
_t163 = Lg.k
end
lk = _t163
end
Ft = W2.feet
do
local _t164 = Ft
if T(_t164) then
_t164 = Ft.k
end
fk = _t164
end
Ch = W2.charm
ex = look.extra
wv = Msin((o.t * 7))
sway = (((o.run * 5) + (T(o.air) and 4 or 0)) + (Msin((o.t * 2.2)) * 0.8))
dk = _M.shade(look.coat, (-0.34))
do
local _t165 = Hn
if T(_t165) then
_t165 = Hn.k
end
hk = _t165
end
do
local _t167
if T(Hn) then
_t167 = Hn.a
else
local _t166
if T(look.bare) then
_t166 = look.skin
else
_t166 = "#1d1822"
end
_t167 = _t166
end
glove = _t167
end
gs2 = ((hk == "iron") and 7 or (((hk == "halfg") or (hk == "latex")) and 4 or (T(Hn) and (4.7 * Mmax(1, (LW * 0.9))) or (3.8 * LW))))
hand = function(x, y, a, r)
if T(Hn) then
c:save()
c:translate(x, y)
c:rotate((-a))
c.fillStyle = Hn.b
c:fillRect((-4.6), (-7.6), 9.2, 4.6)
if ((Hn.k == "tactical") or (Hn.k == "work")) then
c.fillStyle = Hn.c
c:fillRect((-4.6), (-5), 9.2, 1.4)
end
if T(Hn.r) then
c.fillStyle = Hn.r
c:fillRect((-4.8), (-8.4), 9.6, 1.5)
end
c:restore()
end
c.fillStyle = glove
c:beginPath()
c:arc(x, y, r, 0, _M.TAU)
fill(c)
if (T(Hn) and (Hn.k == "tactical")) then
c.fillStyle = Hn.b
c:fillRect((x - 1), (y - 3.4), 4, 2.6)
end
if (hk == "halfg") then
c.fillStyle = look.skin
c:beginPath()
c:arc((x + 1.8), (y + 1), 2.4, 0, _M.TAU)
fill(c)
end
if (hk == "iron") then
c.fillStyle = Hn.b
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
c:fillRect(((x - 5) + (i * 3.8)), (y - 4.6), 2.6, 4)
end
i = i + 1
end
end
c.fillStyle = Hn.c
c:fillRect((x - 5), (y + 1.6), 10, 1.8)
end
if (T(Hn) and (Hn.k == "rubber")) then
c.fillStyle = "rgba(255,255,255,.55)"
c:fillRect((x - 2), (y - 3), 2, 2.6)
end
end
twist = (T(F) and (F.t * 3.4) or 0)
sf = ((sx + 1.5) + twist)
sb = ((sx - 3) - (twist * 0.8))
longG = (not (not (T(_M.D.GUN[o.gun]) and T(_M.D.GUN[o.gun].long))))
kick = OR(o.rec, 0)
if T(F) then
local hx0, hy0, gd
do
local _t168 = _M.ik(sf, (sy + 4), (sf + F.h[0]), ((sy + 4) + F.h[1]), 11.6, 12, (-1))
a1 = _t168[0]
a2 = _t168[1]
end
hx0 = ((sf + (Msin(a1) * 11.6)) + (Msin(a2) * 12))
hy0 = (((sy + 4) + (Mcos(a1) * 11.6)) + (Mcos(a2) * 12))
gd = OR(_M.GRIP[o.wep], 6)
if (T(F.two) and (not T(o.gun))) then
do
local _t169 = _M.ik(sb, (sy + 4), (hx0 - (Msin(wa) * gd)), (hy0 + (Mcos(wa) * gd)), 11.6, 11.6, (-1))
b1 = _t169[0]
b2 = _t169[1]
end
else
do
local _t170 = _M.ik(sb, (sy + 4), (sb + F.g[0]), ((sy + 4) + F.g[1]), 11.6, 11.6, (-1))
b1 = _t170[0]
b2 = _t170[1]
end
end
if (not T(o.air)) then
do
local _t171 = _M.ik(1.5, hipY, (F.f[0] - hipX), (F.f[1] - 1), 17.98, 18.4, 1)
l1 = _t171[0]
l2 = _t171[1]
end
do
local _t172 = _M.ik((-1.5), hipY, (F.r[0] - hipX), (F.r[1] - 1), 17.98, 18.4, 1)
r1 = _t172[0]
r2 = _t172[1]
end
end
end
if T(o.gun) then
local up, gx, gy
up = (0.5 * kick)
do
local _t173 = _M.ik(sb, (sy + 4), ((sf + (longG and 7 or 17)) - (kick * 5)), ((sy + 3) - (kick * 3)), 11.6, 11.6, (-1))
b1 = _t173[0]
b2 = _t173[1]
end
gx = ((sb + (Msin(b1) * 11.6)) + (Msin(b2) * 11.6))
gy = (((sy + 4) + (Mcos(b1) * 11.6)) + (Mcos(b2) * 11.6))
if longG then
do
local _t174 = _M.ik(sf, (sy + 4), (gx + 17), ((gy - 1) - (up * 8)), 11.6, 12, (-1))
a1 = _t174[0]
a2 = _t174[1]
end
else
do
local _t175 = _M.ik(sf, (sy + 4), (sf + 3), (sy + 17), 11.6, 12, (-1))
a1 = _t175[0]
a2 = _t175[1]
end
wa = 2.6
end
if (LT(o.run, 0.1) and (not T(o.air))) then
do
local _t176 = _M.ik(1.5, hipY, 9, (-1), 17.98, 18.4, 1)
l1 = _t176[0]
l2 = _t176[1]
end
do
local _t177 = _M.ik((-1.5), hipY, (-10), (-1), 17.98, 18.4, 1)
r1 = _t177[0]
r2 = _t177[1]
end
end
end
if T(M) then
local A
A = ARR({[0] = a1, a2, b1, b2, l1, l2, r1, r2, (wa)}, 9)
if (not T(M.ang)) then
M.ang = slice(A)
end
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
local d
d = (A[i] - M.ang[i])
if LT(i, 8) then
d = Matan2(Msin(d), Mcos(d))
else
if (Mabs(d) > 3.6) then
d = Matan2(Msin(d), Mcos(d))
end
end
M.ang[i] = (M.ang[i] + (d * bk))
end
i = i + 1
end
end
do
local _t178 = M.ang
a1 = _t178[0]
a2 = _t178[1]
b1 = _t178[2]
b2 = _t178[3]
l1 = _t178[4]
l2 = _t178[5]
r1 = _t178[6]
r2 = _t178[7]
wa = _t178[8]
end
if ((T(F) and T(F.two)) and (not T(o.gun))) then
local hx0, hy0, gd
hx0 = ((sf + (Msin(a1) * 11.6)) + (Msin(a2) * 12))
hy0 = (((sy + 4) + (Mcos(a1) * 11.6)) + (Mcos(a2) * 12))
gd = OR(_M.GRIP[o.wep], 6)
do
local _t179 = _M.ik(sb, (sy + 4), (hx0 - (Msin(wa) * gd)), (hy0 + (Mcos(wa) * gd)), 11.6, 11.6, (-1))
b1 = _t179[0]
b2 = _t179[1]
end
end
end
do
local _t180 = look.pt
if not T(_t180) then
_t180 = ARR({[0] = "hajun", 0, 0, (0)}, 4)
end
pt = _t180
end
who = pt[0][0]
big = (who == "t")
HA = (who + pt[1])
BA = (who + pt[2])
LA = (who + pt[3])
T_ = OR(look.tint, nil)
TB = OR(look.tint, "#8d8894")
f0 = Mmin(1, ((o.run + (T(o.air) and 0.8 or 0)) + (T(o.atk) and 0.5 or 0)))
J = function(n, x, y, r, t)
local _t182 = c
local _t183 = n
local _t184 = x
local _t185 = y
local _t186 = r
local _t181
if (t == nil) then
_t181 = T_
else
_t181 = t
end
return _M.part(_t182, _t183, _t184, _t185, _t186, 1, 1, _t181)
end
pair = function(n, m, x, y, a, b, l, t)
local x2, y2
x2 = (x + (Msin(a) * l))
y2 = (y + (Mcos(a) * l))
J((S(n) .. "o"), x, y, (-a), nil)
J((S(m) .. "o"), x2, y2, (-b), nil)
J((S(n) .. "f"), x, y, (-a), t)
J((S(m) .. "f"), x2, y2, (-b), t)
end
end_ = function(x, y, a, b, l, m)
return ARR({[0] = ((x + (Msin(a) * l)) + (Msin(b) * m)), (((y + (Mcos(a) * l)) + (Mcos(b) * m)))}, 2)
end
frame = function(r, fn)
c:save()
c:translate(0, hipY)
c:rotate(r)
fn()
c:restore()
end
jb = ((Mabs(Msin(ph)) * o.run) * 1.6)
do
local _t187 = o.atk
if T(_t187) then
_t187 = (o.atk.c == 6)
end
bagF = _t187
end
frame(((lean + (f0 * 0.42)) + ((wv * 0.03) * (0.4 + f0))), function()
return J((S(BA) .. "cl"), 0, 0, 0)
end)
if (T(look.pack) and (not T(bagF))) then
frame(lean, function()
return J((S(BA) .. "pk"), 0, (-jb), 0)
end)
else
if (big and (pt[2] == 2)) then
frame(lean, function()
return J((S(BA) .. "pk"), 0, 0, 0)
end)
end
end
bh = end_(sb, (sy + 4), b1, b2, 11.6, 11.6)
pair((S(BA) .. "ua"), (S(BA) .. "fa"), sb, (sy + 4), b1, b2, 11.6, TB)
if T(o.gun) then
_M.weapon(c, o.gun, bh[0], bh[1], ((((math.pi / 2) - OR(o.gunA, 0)) - (kick * 0.16)) - (math.pi / 2)))
else
if ((((((o.wep == "knife") and (who == "s")) and (not (T(F) and T(F.two)))) and (not T(o.use))) and (not T(o.search))) and (not (T(o.atk) and (o.atk.c == 7)))) then
J("w_knife", bh[0], bh[1], 0.75, TB)
end
end
J((S(BA) .. "fh"), bh[0], bh[1], (1.57 - b2), TB)
if (T(o.atk) and (o.atk.c == 7)) then
J("zrsd", (bh[0] + 5), bh[1], 0)
end
if (((T(look.back) and (not T(o.gun))) and T(_M.D.GUN[look.back])) and T(_M.D.GUN[look.back].long)) then
c:save()
c:translate(((sx * 0.6) - 13), (((hipY + sy) / 2) - 2))
c:rotate((lean + 0.55))
_M.weapon(c, look.back, 0, 20, 0)
c:restore()
end
leg = function(x, a, b, t, lift)
local e
pair((S(LA) .. "th"), (S(LA) .. "sh"), x, hipY, a, b, 17.98, t)
e = end_(x, hipY, a, b, 17.98, 18.4)
if ((pt[3] == 1) and (t == T_)) then
J((S(LA) .. "kn"), (x + (Msin(a) * 17.98)), (hipY + (Mcos(a) * 17.98)), ((-(a + b)) / 2), t)
end
J((S(LA) .. "bt"), e[0], e[1], (T(lift) and Mmax((-0.5), Mmin(1.1, ((-b) * 0.62))) or 0), t)
end
do
local _t188 = (LT(0.1, o.run) or o.air)
if not T(_t188) then
_t188 = LT(0, o.dodge)
end
lf = _t188
end
do
local _t190 = r1
local _t191 = r2
local _t192 = TB
local _t189 = lf
if not T(_t189) then
_t189 = LT(r2, (-0.6))
end
leg((-1.5), _t190, _t191, _t192, _t189)
end
leg(1.5, l1, l2, T_, lf)
frame(lean, function()
J((S(BA) .. "to"), 0, 0, 0)
if (((T(look.back) and (not T(o.gun))) and T(_M.D.GUN[look.back])) and (not T(_M.D.GUN[look.back].long))) then
c.fillStyle = "#241a1c"
_M.rr(c, (-7.6), 0, 7.6, 10, 2)
fill(c)
c.fillStyle = "#4a5058"
c:fillRect((-7), (-5), 6.4, 5.6)
end
if T(Ch) then
_M.charm(c, Ch, o.t, sway)
end
end)
c.fillStyle = _M.shade(((T(_M.D.CHARS.taesik) and big) and "#b98a68" or "#d9b190"), (-0.42))
if T(look.tint) then
c.fillStyle = _M.shade(look.tint, (-0.3))
end
c:save()
c:translate((sx + 0.6), (sy + 1.5))
c:rotate((lean * 0.6))
c:fillRect((big and (-4) or (-2.4)), (-6), (big and 8.4 or 5), 9)
c:restore()
wh = end_(sf, (sy + 4), a1, a2, 11.6, 12)
arm = function()
local free
free = (((not T(o.search)) and (not T(o.use))) and (not T(o.gun)))
if T(bagF) then
c:save()
c:translate(wh[0], wh[1])
c:rotate(wa)
c:translate(14, (-6))
_M.part(c, "h0pk", 0, 0, 0, 1, 1, T_)
c:restore()
else
if (T(o.wep) and T(free)) then
if T(look.wr) then
c:save()
c.globalAlpha = (c.globalAlpha * (T(look.wx) and 0.6 or 0.34))
c.strokeStyle = look.wr
c.lineCap = "round"
c.lineWidth = (T(look.wx) and 12 or 8)
c:translate(wh[0], wh[1])
c:rotate(wa)
c:beginPath()
c:moveTo(0, (-12))
c:lineTo(0, (-36))
c:stroke()
c:restore()
end
_M.weapon(c, o.wep, wh[0], wh[1], wa)
end
end
pair((S(BA) .. "ua"), (S(BA) .. "fa"), sf, (sy + 4), a1, a2, 11.6, T_)
if T(_M.GP[(S(BA) .. "pd")]) then
J((S(BA) .. "pd"), sf, (sy + 3), ((-a1) * 0.35))
end
if T(o.job) then
c:save()
c:translate((sf + (Msin(a1) * 9)), ((sy + 4) + (Mcos(a1) * 9)))
c:rotate((-a1))
c.fillStyle = _M.shade(o.job, (-0.3))
c:fillRect((big and (-5.6) or (-3.8)), (-1), (big and 11 or 7.4), 2.4)
if T(o.job2) then
c.fillStyle = _M.shade(o.job2, (-0.3))
c:fillRect((big and (-5.6) or (-3.8)), (-4), (big and 11 or 7.4), 2.4)
end
c:restore()
end
J((S(BA) .. "fh"), wh[0], wh[1], ((1.57 - a2) - 1.2))
if T(o.use) then
c.fillStyle = "#d8cbb0"
c:fillRect((wh[0] - 4), (wh[1] - 4), 9, 8)
c.fillStyle = "#8f3a30"
c:fillRect((wh[0] - 0.7), (wh[1] - 2.8), 2.4, 5.6)
c:fillRect((wh[0] - 2.4), (wh[1] - 1.2), 5.8, 2.4)
end
end
if big then
arm()
end
J((S(HA) .. "hd"), ((sx + (cs * 5)) + 2.6), (sy - 8.2), (((lean * 0.4) + (T(o.hurt) and (-0.2) or 0)) + 0.04))
if (not big) then
frame(lean, function()
return J((S(BA) .. "co"), 0, 0, 0)
end)
arm()
end
c:restore()
end
_M.foot = function(c, x, y)
c.fillStyle = "#15101a"
_M.rr(c, (x - 4.5), (y - 4), 12.5, 6.6, 2.4)
fill(c)
end
_M.claw = function(c, p, a, col)
c.strokeStyle = col
c.lineCap = "round"
c.lineWidth = 1.7
do
local _t193, _t194 = ITER(ARR({[0] = (-0.42), 0, (0.42)}, 3)), 0
while _t194 < _t193.n do
local d
d = _t193[_t194]
_t194 = _t194 + 1
do
c:beginPath()
c:moveTo(p[0], p[1])
c:lineTo((p[0] + (Msin(((a + d) + 0.2)) * 6.4)), (p[1] + (Mcos(((a + d) + 0.2)) * 6.4)))
c:stroke()
end
end
end
do
return p
end
end
_M.react = function(e)
local r, t, v
r = e.rx
if (not T(r)) then
do
return _M.RX0
end
end
t = r.t
do
local _t195
if LT(t, 0.03) then
_t195 = r.p
else
_t195 = ((r.p * Mexp(((-(t - 0.03)) * 8.5))) * Mcos(((t - 0.03) * 11)))
end
v = _t195
end
if LT(0.6, t) then
e.rx = nil
end
r.v = v
do
return r
end
end
_M.fall = function(c, e, rx)
local d, t, bo, k1, u
if (not T(e.dead)) then
do
return (LT(0, e.stagger) and 0.22 or ((rx.k == "slam") and (Mmax(0, rx.v) * 0.5) or 0))
end
end
do
local _t197 = e.die
if not T(_t197) then
e.die = OBJ({s = (-1), hard = MOD(e.id, 2)}, _K[15])
local _t196 = e.die
_t197 = _t196
end
d = _t197
end
t = e.deadT
c.globalAlpha = Mmax(0, Mmin(1, ((6 - t) / 1.5)))
bo = function(u)
return (LT(u, 1) and ((u * u) * (T(d.hard) and (1.35 - (0.35 * u)) or 1)) or (1 - (Msin((Mmin(1, ((u - 1) * 2.4)) * math.pi)) * 0.07)))
end
if T(d.hard) then
local u
u = (t / 0.26)
c:translate(0, ((-4) * Mmin(1, u)))
c:rotate(((d.s * 1.52) * bo(u)))
do
return ((0.35 * Mmin(1, u)) * (1 - (0.7 * Mmin(1, (t / 0.6)))))
end
end
k1 = Mmin(1, (t / 0.24))
u = Mmax(0, ((t - 0.2) / 0.3))
c:translate(((d.s * 3) * k1), ((-4) * Mmin(1, u)))
c:rotate(((d.s * 1.5) * bo(u)))
do
return (k1 * (1 - (0.8 * Mmin(1, u))))
end
end
_M.zombie = function(c, e, t)
local b, ph, mv, R, skin, coat, wq, sw, rx, dz, kn, vi, rt, TC, TD, op, J, pair, hd, big, sc, lean, hipY, l1, r1, l9, r9, pants, leg, sx
local sy, arm, ar, UA, FA
b = e.b
ph = (e.walkT * 0.075)
mv = Mmin(1, (Mabs(e.vx) / 60))
R = _M.E.rng((e.id * 13))
skin = (LT(0, e.charm) and "#8fd6a0" or (ARR({[0] = "#93a878", "#a0a886", ("#7f9a80")}, 3))[MOD(e.id, 3)])
coat = _M.ZC[MOD((e.id * 7), 5)]
do
local _t198
if (e.st == "wind") then
_t198 = _M.cock(e)
else
_t198 = 0
end
wq = _t198
end
sw = ((e.st == "rec") and LT(0, e.hitT))
rx = _M.react(e)
dz = (LT(0, e.stagger) and (not T(e.dead)))
c:save()
kn = _M.fall(c, e, rx)
if T(dz) then
c:rotate((Msin(((t * 7) + e.id)) * 0.07))
end
vi = ("z" .. S(MOD(e.id, 3)))
rt = (e.type == "riot")
TC = (LT(0, e.charm) and "#a8f0b8" or ((e.type == "runner") and "#e8c8b8" or ((e.type == "drowned") and "#8fc4c0" or ((e.type == "hanger") and "#c8a8b8" or (T(e.dead) and "#a8a0a8" or nil)))))
TD = (LT(0, e.charm) and "#6fa87c" or "#857e8c")
op = ((((LT(0.35, wq) or T(sw)) or ((e.type == "screamer") and (e.st == "act"))) or T(e.dead)) and "o" or "c")
J = function(n, x, y, r, tt, k)
return _M.part(c, n, x, y, r, OR(k, 1), OR(k, 1), tt)
end
pair = function(n, m, x, y, a, b, l, tt)
local x2, y2
x2 = (x + (Msin(a) * l))
y2 = (y + (Mcos(a) * l))
J((S(n) .. "o"), x, y, (-a), nil)
J((S(m) .. "o"), x2, y2, (-b), nil)
J((S(n) .. "f"), x, y, (-a), tt)
J((S(m) .. "f"), x2, y2, (-b), tt)
end
hd = function(x, y, r, k)
local n
n = (rt and ("zrh" .. S(op)) or ((e.type == "screamer") and ("zsh" .. S(op)) or ((S(vi) .. "h") .. S(op))))
c:save()
c:translate(x, y)
c:rotate(r)
J(n, 0, 0, 0, TC, k)
if (not T(e.dead)) then
local col
col = (LT(0, e.charm) and "#9dffc0" or (T(e.aware) and "#ff4a2a" or "#e8d08a"))
do
local _t199, _t200 = ITER(ARR({[0] = ARR({[0] = 0.8, (1.35)}, 2), (ARR({[0] = 4.6, (1)}, 2))}, 2)), 0
while _t200 < _t199.n do
local ex, er
local _t201 = _t199[_t200]
ex = _t201[0]
er = _t201[1]
_t200 = _t200 + 1
do
c.globalAlpha = (c.globalAlpha * 0.45)
c.fillStyle = col
c:beginPath()
c:arc((ex * OR(k, 1)), (-0.3), (er * 1.8), 0, _M.TAU)
fill(c)
c.globalAlpha = (c.globalAlpha / 0.45)
c:fillRect(((ex * OR(k, 1)) - (er * 0.8)), ((-0.3) - (er * 0.8)), (er * 1.6), (er * 1.6))
end
end
end
end
c:restore()
end
if ((e.type == "crawler") or (e.type == "drowned")) then
local cr
cr = (Msin(((t * 9) * mv)) * 0.35)
pair((S(vi) .. "th"), (S(vi) .. "sh"), (-16), (-8), ((-1.3) + (cr * 0.4)), (-1.55), 13, TD)
c:save()
c:translate((-13), (-8))
c:rotate((1.32 - (wq * 0.4)))
J((S(vi) .. "to"), 0, 0, 0, TC, 0.94)
c:restore()
pair((S(vi) .. "ua"), (S(vi) .. "fa"), 7, (-13), (0.7 - cr), (1.35 - (cr * 0.5)), 11, TD)
hd(15, ((-18) - (wq * 8)), (0.12 - (wq * 0.4)), 0.95)
pair((S(vi) .. "ua"), (S(vi) .. "fa"), 9, (-12), ((0.95 + cr) + wq), (1.45 + (wq * 1.2)), 11, TC)
c:restore()
do return end
end
big = (e.type == "bloater")
sc = (big and 1.1 or ((e.type == "riot") and 1.06 or 1))
c:scale(sc, sc)
lean = (((((T(e.dead) and (-0.04) or (((e.type == "runner") and 0.5 or 0.24) + (Msin(((t * 2) + e.id)) * 0.04))) - (wq * 0.35)) + (T(sw) and 0.6 or 0)) + ((rx.k == "slam") and (rx.v * 0.7) or ((rx.s * rx.v) * 0.85))) + (T(dz) and (-0.16) or 0))
hipY = ((-((15.4 * Mcos((1.1 * kn))) + (16 * Mcos((1.2 * kn))))) + 0.4)
l1 = ((((Msin(ph) * 0.6) * mv) + (1.1 * kn)) + ((rx.s * rx.v) * 0.25))
r1 = (((((-Msin(ph)) * 0.6) * mv) + (0.95 * kn)) - ((rx.s * rx.v) * 0.4))
l9 = (((l1 - (0.3 * mv)) - 0.08) - (2.3 * kn))
r9 = (((r1 - (0.3 * mv)) - 0.08) - (2.2 * kn))
pants = (ARR({[0] = "#463f52", "#51483f", ("#3c4a54")}, 3))[MOD(e.id, 3)]
leg = function(x, u, v, tt)
pair((S(vi) .. "th"), (S(vi) .. "sh"), x, hipY, u, v, 15.4, tt)
J((S(vi) .. "ft"), ((x + (Msin(u) * 15.4)) + (Msin(v) * 16)), ((hipY + (Mcos(u) * 15.4)) + (Mcos(v) * 16)), Mmax((-0.4), Mmin(1, ((-v) * 0.5))), tt)
end
leg((-1.5), r1, r9, TD)
leg(1.5, l1, l9, TC)
sx = (Msin(lean) * 23)
sy = (hipY - (Mcos(lean) * 23))
arm = ((e.type == "riot") and 0.6 or (1.1 + (Msin(((t * 2.3) + e.id)) * 0.12)))
ar = ((T(wq) and (1.1 + (wq * 1.7)) or (T(sw) and 0.9 or (T(e.dead) and (TN(MOD(e.id, 2)) and 0.12 or 2.75) or (T(dz) and 0.5 or arm)))) + (((rx.k == "slam") and (-0.5) or ((-rx.s) * 0.9)) * rx.v))
UA = (rt and "zrua" or (S(vi) .. "ua"))
FA = (rt and "zrfa" or (S(vi) .. "fa"))
pair(UA, FA, (sx - 3), (sy + 4), (ar - 0.2), (ar + 0.15), 12, TD)
c:save()
c:translate(0, hipY)
c:rotate(lean)
if big then
local p
p = ((1 + (Msin((t * 5)) * 0.03)) + (wq * 0.15))
_M.part(c, "zbto", 0, 0, 0, (p * 0.98), p, TC)
else
J((rt and "zrto" or (S(vi) .. "to")), 0, 0, 0, TC)
end
if (e.type == "spitter") then
_M.part(c, "zsp", 4, (-21), 0, (1 + (wq * 0.5)), (1 + (wq * 0.5)), nil)
end
c:restore()
do
local nx, ny, na
nx = ((sx + (Msin(lean) * 7)) + 2.4)
ny = (((sy - 7.4) - (big and 4 or 0)) + ((rx.k == "slam") and (rx.v * 4) or 0))
na = ((((((rx.k == "slam") and 0.5 or rx.s) * rx.v) * 0.95) + (T(dz) and (0.3 + (Msin((t * 6)) * 0.1)) or (T(e.dead) and 0.35 or 0))) + 0.06)
c:save()
c:translate((nx - 2), (ny + 6))
c:rotate(na)
hd((2 + ((rx.s * rx.v) * 2)), (-6), 0, ((e.type == "screamer") and 1.12 or 1))
c:restore()
end
if ((e.type == "carrier") and (not T(e.dead))) then
local v2, T2, by
v2 = ("z" .. S(MOD((e.id + 1), 3)))
T2 = "#b8a898"
by = ((sy - 5) + (Msin((ph * 2)) * 0.8))
c:save()
c:translate((sx - 9), by)
c:rotate((((-0.12) + (lean * 0.4)) - (wq * 0.2)))
J((S(v2) .. "to"), 0, 8, 0.2, T2, 0.86)
J((S(v2) .. "ua"), 1, (-8), (-1.1), T2)
J((S(v2) .. "fa"), 11, (-4), (-1.5), T2)
J((S(v2) .. "th"), (-2), 8, (-1.2), "#857e8c", 0.9)
J(((S(v2) .. "h") .. (LT(0.35, wq) and "o" or "c")), 1, (-22), (0.25 + (Msin(((t * 3) + e.id)) * 0.1)), T2, 0.95)
c.fillStyle = "#ff9a5a"
c:fillRect(1.5, (-23), 2, 2)
c:restore()
end
if (e.type == "caller") then
c:save()
c:translate((sx + 11), ((sy - 5) - (LT(0, e.calling) and 3 or 0)))
c:rotate((LT(0, e.calling) and (-0.25) or 0.7))
c.fillStyle = "#120c14"
c:beginPath()
c:moveTo((-6), (-4))
c:lineTo(14, (-10))
c:lineTo(14, 10)
c:lineTo((-6), 4)
fill(c)
c.fillStyle = "#d8a02a"
c:beginPath()
c:moveTo((-4), (-2.4))
c:lineTo(12, (-7.6))
c:lineTo(12, 7.6)
c:lineTo((-4), 2.4)
fill(c)
c.fillStyle = "#c0402c"
c:fillRect(11, (-8), 3, 16)
c:restore()
end
pair(UA, FA, (sx + 1.5), (sy + 4), (LT(0, e.calling) and 1.9 or ar), (LT(0, e.calling) and 2.1 or ((ar + 0.3) + (T(sw) and 0.2 or 0))), 12, TC)
if rt then
J("zrsd", ((sx + 17) + (wq * 6)), (sy + 20), 0, TC)
end
c:restore()
end
_M.head = function(c, x, y, r, skin, e, R, wq)
local k, m, eye
k = (r / 8.2)
m = ((((e.type == "screamer") and 0.5 or 0.26) + (OR(wq, 0) * 0.55)) + ((T(e.aware) and (not T(e.dead))) and 0.1 or 0))
eye = (T(e.dead) and "#3a3236" or (LT(0, e.charm) and "#9dffc0" or (T(e.aware) and "#ff5a3a" or "#ffe9a0")))
c:save()
c:translate(x, y)
c:scale(k, k)
c.fillStyle = _M.shade2(skin, (-0.3))
c:fillRect((-4), 3, 6, 6)
c:save()
c:translate((-1), 2.4)
c:rotate(m)
c.fillStyle = _M.shade2(skin, (-0.18))
c:beginPath()
c:moveTo((-3), 0)
c:lineTo(7.6, 0.6)
c:lineTo(6.6, 4.2)
c:lineTo(1, 5.4)
fill(c)
c.fillStyle = "#e9dfc4"
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
c:fillRect((2.6 + (i * 1.7)), (-0.7), 1, 1.7)
end
i = i + 1
end
end
c:restore()
c.fillStyle = "#2a0a10"
c:beginPath()
c:moveTo(1, 2)
c:lineTo(7, 2.2)
c:lineTo(5.4, (4.6 + (m * 3)))
c:lineTo(0, 3.6)
fill(c)
c.fillStyle = skin
c:beginPath()
c:arc((-0.8), (-1.4), 7.7, 0, _M.TAU)
fill(c)
c:beginPath()
c:moveTo(5.2, (-4.4))
c:lineTo(8, 0.2)
c:lineTo(6.4, 2.6)
c:lineTo((-1), 2.8)
c:lineTo((-2), (-4))
fill(c)
c.fillStyle = _M.shade2(skin, (-0.34))
c:beginPath()
c:moveTo((-2), 0.4)
c:lineTo(3, 1.2)
c:lineTo(1.4, 3.4)
c:lineTo((-3), 3)
fill(c)
c.fillStyle = "#17090e"
c:beginPath()
c:ellipse(4, (-1.6), 3.1, 2.5, 0.2, 0, _M.TAU)
fill(c)
c.fillStyle = eye
c:beginPath()
c:arc(4.6, (-1.5), 1.75, 0, _M.TAU)
fill(c)
if ((not T(e.dead)) and T(e.aware)) then
c.fillStyle = "#fff2d0"
c:fillRect(4.3, (-2), 1.1, 1.1)
end
c.fillStyle = (ARR({[0] = "#241b20", "#3d2c22", ("#4c4648")}, 3))[MOD(e.id, 3)]
c:beginPath()
c:moveTo(4.6, (-6))
c:lineTo(1.6, (-5))
c:lineTo((-0.6), (-6.4))
c:lineTo((-3), (-3.4))
c:lineTo((-5.2), (-4))
c:lineTo((-6.4), 1.6)
c:lineTo((-8.8), 0.4)
c:quadraticCurveTo((-10), (-8.4), (-2), (-9.6))
c:quadraticCurveTo(3, (-10), 4.6, (-6))
fill(c)
c:restore()
end
_M.shade2 = function(col, k)
do
local _t202
if (col[0] == "#") then
_t202 = _M.shade(col, k)
else
_t202 = col
end
return _t202
end
end
_M.anchor = function(c)
c.lineCap = "round"
do
local _t203, _t204 = ITER(ARR({[0] = ARR({[0] = "#0a0c10", (10)}, 2), (ARR({[0] = "#7d8a90", (6)}, 2))}, 2)), 0
while _t204 < _t203.n do
local col, w_
local _t205 = _t203[_t204]
col = _t205[0]
w_ = _t205[1]
_t204 = _t204 + 1
do
c.strokeStyle = col
c.lineWidth = w_
c:beginPath()
c:moveTo(0, 14)
c:lineTo(0, (-16))
c:moveTo((-10), 9)
c:lineTo(10, 9)
c:moveTo((-17), (-10))
c:quadraticCurveTo(0, (-28), 17, (-10))
c:stroke()
end
end
end
end
_M.syr = function(c, x, y, a, s)
c:save()
c:translate(x, y)
c:rotate((-a))
c:scale(s, s)
c.fillStyle = "#eafcff"
c:fillRect((-2.4), (-2), 4.8, 12)
c.fillStyle = "#7dff9a"
c:fillRect((-1.6), 2, 3.2, 7)
c.fillStyle = "#c9d6dc"
c:fillRect((-3.6), (-4), 7.2, 2)
c:fillRect((-0.7), 10, 1.4, 8)
c:restore()
end
_M.boss = function(c, e, t)
local k, rx
k = (e.h / 62)
c:save()
if T(e.dead) then
local q
q = Mmin(1, (e.deadT * 1.6))
c:rotate(((-1.5) * q))
c.globalAlpha = Mmax(0, Mmin(1, ((6 - e.deadT) / 2)))
end
rx = _M.react(e)
if (LT(0, e.stagger) and (not T(e.dead))) then
c:rotate(((-0.16) + (Msin((t * 7)) * 0.05)))
end
if (not T(e.dead)) then
c:rotate(((rx.s * rx.v) * 0.13))
end
c:scale(k, k)
do
local _t208 = c
local _t209 = e
local _t210 = t
local _t207 = Mmin(1, (Mabs(e.vx) / 60))
local _t206
if (e.st == "wind") then
_t206 = _M.cock(e)
else
_t206 = 0
end
_M.BA[e.b.look](_t208, _t209, _t210, OBJ({mv = _t207, w = _t206, a = ((e.st == "act") and 1 or 0), rx = (rx.s * rx.v)}, _K[16]))
end
c:restore()
end
_M.haz2 = function(h, bl)
if (h.k == "hole") then
local a, q
a = (h.x - (h.w / 2))
q = (LT(0, h.t) and (1 - (h.t / h.t0)) or 1)
if LT(0, h.t) then
_M.g.strokeStyle = ((LT(h.t, 0.5) and T(bl)) and "#fff" or "#ff9a3c")
_M.g.lineWidth = 2.5
_M.g:strokeRect(a, (-3), h.w, 40)
_M.g.strokeStyle = "#140e12"
_M.g.lineWidth = (2 + (q * 2.5))
_M.g:beginPath()
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local x
x = (a + (((i + 0.5) * h.w) / 6))
_M.g:moveTo(x, 0)
_M.g:lineTo((x + ((Msin((i * 7)) * 14) * q)), 14)
_M.g:lineTo((x + ((Mcos((i * 5)) * 18) * q)), 34)
end
i = i + 1
end
end
_M.g:stroke()
else
local k, l
k = Mmin(1, (h.on * 4))
_M.g.fillStyle = "#0a0a14"
_M.g:fillRect(a, (-2), h.w, 400)
l = _M.g:createLinearGradient(0, 0, 0, 120)
l:addColorStop(0, "rgba(255,170,110,.35)")
l:addColorStop(1, "rgba(90,120,150,.5)")
_M.g.globalAlpha = k
_M.g.fillStyle = l
_M.g:fillRect(a, 0, h.w, 400)
_M.g.globalAlpha = 1
_M.g.strokeStyle = "#c8694a"
_M.g.lineWidth = 3
do
local _t211, _t212 = ITER(ARR({[0] = ARR({[0] = a, (1)}, 2), (ARR({[0] = (a + h.w), ((-1))}, 2))}, 2)), 0
while _t212 < _t211.n do
local x, d
local _t213 = _t211[_t212]
x = _t213[0]
d = _t213[1]
_t212 = _t212 + 1
do
_M.g:beginPath()
_M.g:moveTo(x, 2)
_M.g:lineTo((x + (d * 12)), 9)
_M.g:moveTo(x, 12)
_M.g:lineTo((x + (d * 8)), 20)
_M.g:stroke()
end
end
end
end
do
return 1
end
end
if (h.k == "pot") then
local q, y, bk
q = (1 - (h.t / h.t0))
y = ((-30) - ((h.t * h.t) * 420))
bk = (0.25 + (q * 0.3))
_M.g.fillStyle = ("rgba(20,10,16," .. S(bk) .. ")")
_M.g:beginPath()
_M.g:ellipse(h.x, (-1), (h.r * (0.45 + (0.55 * q))), 7, 0, 0, _M.TAU)
fill(_M.g)
_M.g.strokeStyle = ((LT(h.t, 0.4) and T(bl)) and "#fff" or "#ff9a3c")
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:ellipse(h.x, (-1), h.r, 8, 0, 0, _M.TAU)
_M.g:stroke()
if LT(h.t, 0.95) then
_M.g:translate(h.x, y)
_M.g:rotate((Msin(((_M.time * 7) + h.x)) * 0.5))
if (h.v == 0) then
_M.g.fillStyle = "#4a7a3a"
do
local i
i = (-2)
while true do
if not LT(i, 3) then break end
do
_M.g:beginPath()
_M.g:ellipse((i * 5), ((-20) - (Mabs(i) * (-3))), 4, 11, (i * 0.4), 0, _M.TAU)
fill(_M.g)
end
i = i + 1
end
end
_M.g.fillStyle = "#c0563a"
_M.g:beginPath()
_M.g:moveTo((-14), (-12))
_M.g:lineTo(14, (-12))
_M.g:lineTo(9, 14)
_M.g:lineTo((-9), 14)
fill(_M.g)
_M.g.fillStyle = "#d8704a"
_M.g:fillRect((-16), (-14), 32, 6)
else
if (h.v == 1) then
_M.g.fillStyle = "#20262c"
_M.g:fillRect((-22), (-16), 44, 32)
_M.g.fillStyle = "#d8dcd8"
_M.g:fillRect((-20), (-14), 40, 28)
_M.g.fillStyle = "#6a7478"
_M.g:beginPath()
_M.g:arc((-4), 0, 11, 0, _M.TAU)
fill(_M.g)
_M.g.fillStyle = "#20262c"
_M.g:fillRect((-14), (-1), 20, 2)
_M.g:fillRect((-5), (-10), 2, 20)
else
_M.g.fillStyle = "#5a3a24"
_M.g:fillRect((-15), (-22), 30, 5)
_M.g:fillRect((-15), (-20), 5, 42)
_M.g:fillRect(10, (-20), 5, 42)
_M.g.fillStyle = "#c8483a"
_M.g:fillRect((-13), (-2), 26, 7)
end
end
end
do
return 1
end
end
if ((h.k == "scan") and (h.tk == "mop")) then
if LT(0, h.wait) then
do
return 1
end
end
_M.g:translate(h.x, 0)
_M.g.fillStyle = "rgba(190,235,245,.5)"
_M.g:beginPath()
_M.g:moveTo(((-h.d) * 80), 0)
_M.g:quadraticCurveTo(((-h.d) * 30), (-10), 0, (-30))
_M.g:quadraticCurveTo((h.d * 14), (-26), (h.d * 12), 0)
fill(_M.g)
_M.g.strokeStyle = "#fff"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo(((-h.d) * 26), (-14))
_M.g:quadraticCurveTo(((-h.d) * 4), (-34), (h.d * 13), (-18))
_M.g:stroke()
do
return 1
end
end
if (h.k == "scan") then
local c, y0, y1, gr
if LT(0, h.wait) then
do
return 1
end
end
c = (T(h.lo) and "255,214,60" or "190,110,255")
do
local _t214 = (T(h.lo) and ARR({[0] = (-32), (0)}, 2) or ARR({[0] = (-160), ((-66))}, 2))
y0 = _t214[0]
y1 = _t214[1]
end
_M.g:translate(h.x, 0)
gr = _M.g:createLinearGradient(((-h.d) * 70), 0, 0, 0)
gr:addColorStop(0, ("rgba(" .. S(c) .. ",0)"))
gr:addColorStop(1, ("rgba(" .. S(c) .. ",.55)"))
_M.g.fillStyle = gr
_M.g:fillRect(Mmin(0, ((-h.d) * 70)), y0, 70, (y1 - y0))
_M.g.fillStyle = "#fff"
_M.g:fillRect((-2), y0, 4, (y1 - y0))
_M.g.fillStyle = ("rgb(" .. S(c) .. ")")
do
local _t215, _t216 = ITER(ARR({[0] = ARR({[0] = (-7), (2)}, 2), ARR({[0] = (-12), (4)}, 2), ARR({[0] = (-19), (2)}, 2), ARR({[0] = (-24), (5)}, 2), (ARR({[0] = (-33), (2)}, 2))}, 5)), 0
while _t216 < _t215.n do
local x, w_
local _t217 = _t215[_t216]
x = _t217[0]
w_ = _t217[1]
_t216 = _t216 + 1
do
_M.g:fillRect(((h.d * x) - (w_ / 2)), y0, w_, (y1 - y0))
end
end
end
do
return 1
end
end
if (h.k == "cleave") then
local x1
_M.g.fillStyle = "rgba(255,60,40,.22)"
x1 = (h.x0 + (h.d * h.far))
_M.g:fillRect(Mmin(h.x0, x1), (-5), Mabs((x1 - h.x0)), 7)
if (h.tk == "anchor") then
_M.g.strokeStyle = "#5a666c"
_M.g.lineWidth = 4
_M.g:setLineDash(ARR({[0] = 7, (5)}, 2))
_M.g:beginPath()
_M.g:moveTo(h.by.x, ((-h.by.h) * 0.55))
_M.g:quadraticCurveTo(((h.by.x + h.x) / 2), (-14), h.x, (-24))
_M.g:stroke()
_M.g:setLineDash(ARR({}, 0))
_M.g:translate(h.x, (-24))
_M.g:rotate(((h.d * 1.57) + (Msin((_M.time * 12)) * 0.2)))
_M.anchor(_M.g)
do
return 1
end
end
_M.g:translate(h.x, (-24))
_M.g:rotate(((_M.time * 17) * h.d))
_M.g.fillStyle = "#0a0612"
_M.g:fillRect((-20), (-15), 42, 30)
_M.g.fillStyle = "#dfe6e8"
_M.g:fillRect((-18), (-13), 26, 26)
_M.g.fillStyle = "#a3222a"
_M.g:fillRect((-18), 5, 26, 8)
_M.g.fillStyle = "#5a3a26"
_M.g:fillRect(8, (-3), 12, 6)
do
return 1
end
end
if (h.k == "flash") then
local q, x, y
q = (1 - (h.t / h.t0))
x = (h.x0 + ((h.x - h.x0) * Mmin(1, (q * 1.7))))
y = ((-14) - (Msin((Mmin(1, (q * 1.7)) * 3.14)) * 80))
_M.g:translate(x, y)
_M.g.strokeStyle = (T(bl) and "#fff" or "#ffe14d")
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:arc(0, 0, (16 + ((1 - q) * 60)), 0, _M.TAU)
_M.g:stroke()
_M.g.fillStyle = "#39465a"
_M.g:fillRect((-5), (-9), 10, 18)
_M.g.fillStyle = "#fff"
_M.g:fillRect((-5), (-4), 10, 5)
if (q > 0.25) then
_M.g.font = "19px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g.lineWidth = 4
_M.g.strokeStyle = "rgba(10,6,16,.9)"
_M.g:strokeText("등을 돌려라", 0, ((-y) - 150))
_M.g.fillStyle = "#fff"
_M.g:fillText("등을 돌려라", 0, ((-y) - 150))
end
do
return 1
end
end
if (h.k == "beam") then
local x, w_, q
x = ((h.x - (h.w / 2)) + 3)
w_ = (h.w - 6)
if LT(0, h.wait) then
if LT(h.wait, 0.95) then
_M.g.strokeStyle = "rgba(255,106,88,.4)"
_M.g.lineWidth = 2
_M.g:setLineDash(ARR({[0] = 7, (7)}, 2))
_M.g:strokeRect(x, (-8), w_, 9)
_M.g:setLineDash(ARR({}, 0))
end
do
return 1
end
end
q = (1 - (h.t / h.t0))
if T(h.hot) then
local gr
gr = _M.g:createLinearGradient(0, (-330), 0, 0)
gr:addColorStop(0, "rgba(255,120,90,0)")
gr:addColorStop(0.35, "rgba(255,120,90,.8)")
gr:addColorStop(1, "#fff2d8")
_M.g.fillStyle = gr
_M.g:fillRect(x, (-330), w_, 332)
else
local nx, ny
_M.g.fillStyle = ("rgba(255,70,50," .. S(((0.12 + (q * 0.22)) + (((q > 0.7) and T(bl)) and 0.16 or 0))) .. ")")
_M.g:fillRect(x, (-200), w_, 200)
_M.g.fillStyle = "#ff5a40"
_M.g:fillRect(x, (-7), (w_ * q), 8)
_M.g.fillStyle = ("rgba(255,220,200," .. S((0.5 + (q * 0.5))) .. ")")
nx = h.x
ny = ((-120) + (Msin((_M.time * 5)) * 4))
_M.g:beginPath()
_M.g:ellipse((nx - 5), (ny + 14), 9, 7, (-0.4), 0, _M.TAU)
fill(_M.g)
_M.g:fillRect((nx + 1.5), (ny - 18), 4, 32)
end
do
return 1
end
end
if ((h.k == "tag") and T(h.tk)) then
local q, near
q = (1 - (Mmax(0, h.t) / h.t0))
near = LT(h.t, 0.3)
_M.g.fillStyle = ("rgba(255,60,40," .. S(((near and T(bl)) and 0.65 or (0.2 + (q * 0.25)))) .. ")")
_M.g:beginPath()
_M.g:ellipse(h.x, (-1), h.r, 7, 0, 0, _M.TAU)
fill(_M.g)
_M.g.strokeStyle = "#ff5a40"
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:ellipse(h.x, (-1), (h.r * (1.6 - (0.6 * q))), 8, 0, 0, _M.TAU)
_M.g:stroke()
if (h.tk == "geyser") then
if LT(h.t, 0.16) then
_M.g.fillStyle = "rgba(200,240,250,.85)"
_M.g:beginPath()
_M.g:moveTo((h.x - (h.r * 0.6)), 0)
_M.g:quadraticCurveTo((h.x - 12), (-130), (h.x - 22), (-190))
_M.g:lineTo((h.x + 22), (-190))
_M.g:quadraticCurveTo((h.x + 12), (-130), (h.x + (h.r * 0.6)), 0)
fill(_M.g)
else
_M.g.fillStyle = "rgba(210,245,255,.8)"
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local b
b = MOD(((_M.time * 2) + (i * 0.17)), 1)
_M.g:beginPath()
_M.g:arc((h.x + ((Msin((i * 2.3)) * h.r) * 0.6)), (((-b) * 34) * (0.4 + q)), (2 + MOD(i, 3)), 0, _M.TAU)
fill(_M.g)
end
i = i + 1
end
end
end
else
if (h.tk == "soup") then
local y
y = ((-16) - (Mmax(0, h.t) * 300))
_M.g.fillStyle = "#d8702a"
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
_M.g:beginPath()
_M.g:arc((h.x + ((i - 1.5) * 8)), (y - (MOD(i, 2) * 9)), (6 - (MOD(i, 2) * 2)), 0, _M.TAU)
fill(_M.g)
end
i = i + 1
end
end
_M.g.fillStyle = "rgba(255,240,220,.4)"
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
_M.g:beginPath()
_M.g:arc((h.x + ((i - 1) * 10)), ((y - 20) - MOD(((_M.time * 40) + (i * 9)), 22)), 5, 0, _M.TAU)
fill(_M.g)
end
i = i + 1
end
end
else
if (h.tk == "key") then
_M.g:translate(h.x, ((-20) - (Mmax(0, h.t) * 560)))
_M.g:rotate((_M.time * 11))
_M.g.strokeStyle = "#0a0710"
_M.g.lineWidth = 7
_M.g:beginPath()
_M.g:arc(0, 0, 9, 0, _M.TAU)
_M.g:stroke()
_M.g.strokeStyle = "#e8c04a"
_M.g.lineWidth = 3.5
_M.g:beginPath()
_M.g:arc(0, 0, 9, 0, _M.TAU)
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local a
a = ((i * 0.7) + 0.6)
_M.g:moveTo((Mcos(a) * 9), (Msin(a) * 9))
_M.g:lineTo((Mcos(a) * 24), (Msin(a) * 24))
end
i = i + 1
end
end
_M.g:stroke()
else
if ((h.tk == "shell") or (h.tk == "flare")) then
local y, fl
y = ((-20) - (Mmax(0, h.t) * 520))
fl = (h.tk == "flare")
_M.g.globalCompositeOperation = "lighter"
_M.g:drawImage(_M.K2.glow((fl and "rgb(255,80,60)" or "rgb(255,190,90)")), (h.x - 40), (y - 40), 80, 80)
_M.g.globalCompositeOperation = "source-over"
_M.g.fillStyle = (fl and "#fff0d0" or "#20262c")
_M.g:beginPath()
_M.g:arc(h.x, y, (fl and 5 or 10), 0, _M.TAU)
fill(_M.g)
_M.g.strokeStyle = (fl and "rgba(255,120,90,.8)" or "rgba(120,110,100,.7)")
_M.g.lineWidth = (fl and 3 or 6)
_M.g:beginPath()
_M.g:moveTo(h.x, (y - 8))
_M.g:lineTo((h.x + (Msin((_M.time * 20)) * 4)), (y - 60))
_M.g:stroke()
else
if (h.tk == "needle") then
_M.g:translate(h.x, ((-20) - (Mmax(0, h.t) * 620)))
_M.syr(_M.g, 0, (-14), 0, 1.7)
else
_M.g:translate(h.x, ((-9) - (Mabs(Msin(((_M.time * 9) + h.x))) * 5)))
_M.g:rotate((Msin(((_M.time * 6) + h.x)) * 0.3))
_M.g.fillStyle = "#f2eadb"
_M.g:fillRect((-13), (-8), 26, 15)
_M.g.fillStyle = "#d5281e"
_M.g:fillRect((-13), (-8), 26, 4)
_M.g.fillStyle = (near and "#ff3a20" or "#6a5a4c")
_M.g:fillRect((-8), (-1), 16, 2.4)
end
end
end
end
end
do
return 1
end
end
do
return 0
end
end
_M.tell2 = function(e, band)
local m, d, w_
m = e.atk
d = e.dir
w_ = (e.st == "wind")
if ((e.b.roam == "shuttle") and T(e.run)) then
local gr
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local y
y = ((-18) - (i * 18))
_M.g.strokeStyle = "rgba(255,220,130,.6)"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo(((-d) * 30), y)
_M.g:lineTo(((-d) * (70 + _M.rnd(0, 80))), y)
_M.g:stroke()
end
i = i + 1
end
end
gr = _M.g:createLinearGradient(0, 0, (d * 230), 0)
gr:addColorStop(0, "rgba(255,245,190,.5)")
gr:addColorStop(1, "rgba(255,245,190,0)")
_M.g.fillStyle = gr
_M.g:beginPath()
_M.g:moveTo((d * 34), (-76))
_M.g:lineTo((d * 230), (-120))
_M.g:lineTo((d * 230), (-4))
fill(_M.g)
end
if (not w_) then
do return end
end
if (m == "scan") then
local c, L, y, h, ax
c = (T(e.lo) and "255,214,60" or "190,110,255")
L = (LT(0, d) and (_M.run.len - e.x) or (e.x - _M.run.arena))
do
local _t218 = (T(e.lo) and ARR({[0] = (-32), (32)}, 2) or ARR({[0] = (-160), (94)}, 2))
y = _t218[0]
h = _t218[1]
end
_M.g.fillStyle = ("rgba(" .. S(c) .. "," .. S((0.1 + (0.2 * (1 - (e.t / e.tot))))) .. ")")
_M.g:fillRect((LT(0, d) and 0 or (-L)), y, L, h)
_M.g.fillStyle = ("rgb(" .. S(c) .. ")")
_M.g:beginPath()
ax = (d * 80)
if T(e.lo) then
_M.g:moveTo((ax - 13), (-46))
_M.g:lineTo((ax + 13), (-46))
_M.g:lineTo(ax, (-66))
else
_M.g:moveTo((ax - 13), (-58))
_M.g:lineTo((ax + 13), (-58))
_M.g:lineTo(ax, (-38))
end
fill(_M.g)
end
if (m == "cleave") then
band(0, 330, 44)
end
end
_M.flameB = function(x, y, r, col, col2)
_M.g.fillStyle = col
_M.g:beginPath()
_M.g:moveTo((x - r), y)
_M.g:quadraticCurveTo((x - (r * 1.1)), (y - (r * 1.2)), (x + ((Msin(((_M.time * 15) + x)) * r) * 0.4)), (y - (r * 2.4)))
_M.g:quadraticCurveTo((x + (r * 1.1)), (y - (r * 1.2)), (x + r), y)
_M.g:arc(x, y, r, 0, math.pi)
fill(_M.g)
_M.orb(_M.g, col2, x, y, (r * 0.55))
end
_M.plusFx = function(L, vw, back)
local p
p = _M.run.pl
if T(back) then
do
local _t219, _t220 = ITER(_M.run.sancts), 0
while _t220 < _t219.n do
local s
s = _t219[_t220]
_t220 = _t220 + 1
do
local a, gr
a = MminV(1, (s.t * 2), ((s.t0 - s.t) * 4))
_M.g:save()
_M.g:translate(s.x, s.y)
_M.g.globalAlpha = a
gr = _M.g:createLinearGradient(0, (-190), 0, 0)
gr:addColorStop(0, "rgba(255,235,150,0)")
gr:addColorStop(1, "rgba(255,235,150,.34)")
_M.g.fillStyle = gr
_M.g:fillRect((-s.r), (-190), (s.r * 2), 190)
_M.g.strokeStyle = "#ffe9a0"
_M.g.lineWidth = 3
do
local _t221, _t222 = ITER(ARR({[0] = 1, (0.72)}, 2)), 0
while _t222 < _t221.n do
local k
k = _t221[_t222]
_t222 = _t222 + 1
do
_M.g:beginPath()
_M.g:ellipse(0, (-1), (s.r * k), (11 * k), 0, 0, _M.TAU)
_M.g:stroke()
end
end
end
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
local q
q = ((i * 0.785) + (_M.time * 0.8))
_M.g.fillStyle = "#fff6cf"
_M.g:fillRect((((Mcos(q) * s.r) * 0.86) - 2), ((Msin(q) * 10) - 9), 4, 10)
end
i = i + 1
end
end
_M.g:restore()
end
end
end
if T(_M.run.decoy) then
local q, C
q = _M.run.decoy
C = _M.D.CHARS[_M.run.cp.char]
_M.g:save()
_M.g.globalAlpha = (0.4 + (0.12 * Msin((_M.time * 9))))
_M.g:translate(q.x, q.y)
_M.g:scale(q.dir, 1)
_M.K2.sprite(_M.g, (_M.S_ * _M.dpr), 50, 100, 12, function(c)
local _t224 = c
local _t223 = _M.lookV
if not T(_t223) then
_t223 = C.look
end
return _M.hero(_t224, _t223, OBJ({ph = 0, run = 0, t = _M.time, wep = _M.D.MELEE[_M.run.wep.base].look}, _K[17]))
end, OBJ({ink = "#b79aff", r = 2.4, rim = "#e0d0ff", sh = "rgba(80,40,160,.7)"}, _K[18]))
_M.g:restore()
end
if T(_M.run.guard) then
local q
q = _M.run.guard
_M.g:save()
_M.g.globalAlpha = MminV(0.95, (q.t * 1.5), ((q.t0 - q.t) * 2.5))
_M.g:translate(q.x, q.y)
_M.g:scale((q.dir * 1.15), 1.15)
_M.spirit(_M.g, _M.time, q.hit)
_M.g:restore()
end
do return end
end
do
local _t225, _t226 = ITER(_M.run.beams), 0
while _t226 < _t225.n do
local b
b = _t225[_t226]
_t226 = _t226 + 1
do
if LT(b.t, 0.3) then
local a
a = (1 - (b.t / 0.3))
_M.g.strokeStyle = ("rgba(255,226,140," .. S((0.4 + (a * 0.6))) .. ")")
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:ellipse(b.x, b.y, (b.r * (1.5 - (a * 0.5))), 9, 0, 0, _M.TAU)
_M.g:stroke()
end
end
end
end
do
local _t227, _t228 = ITER(_M.run.wisps), 0
while _t228 < _t227.n do
local w_
w_ = _t227[_t228]
_t228 = _t228 + 1
do
if (not LT(0, w_.wait)) then
local jd
jd = (_M.run.cp.jobs[1] == "judge")
if (jd and (w_.src == "skill")) then
_M.g:save()
_M.g:translate(w_.x, w_.y)
_M.g:rotate(Matan2(w_.vy, w_.vx))
_M.blade(_M.g, 1)
_M.g:restore()
else
_M.flameB(w_.x, w_.y, 8, "rgba(60,130,255,.9)", "#d8f0ff")
if (Mrandom() < 0.3) then
_M.P(w_.x, w_.y, OBJ({c = "#7fc4ff", vx = 0, vy = (-30), g = 0, r = 2.4, life = 0.3}, _K[7]))
end
end
end
end
end
end
if T(_M.run.orbit) then
local o
o = _M.run.orbit
do
local j
j = 0
while true do
if not LT(j, o.n) then break end
do
local a, x, y
a = (o.a + ((j / o.n) * _M.TAU))
x = (p.x + (Mcos(a) * o.r))
y = ((p.y - 36) + ((Msin(a) * o.r) * 0.55))
_M.g:save()
_M.g:translate(x, y)
_M.g:rotate(Matan2((Mcos(a) * 0.55), (-Msin(a))))
_M.g.globalAlpha = ((Msin(a) < (-0.2)) and 0.65 or 1)
_M.blade(_M.g, 1)
_M.g:restore()
end
j = j + 1
end
end
end
if ((_M.run.minor == "drone") and T(_M.run.drone)) then
local q
q = _M.run.drone
_M.g:save()
_M.g:translate(q.x, q.y)
_M.g.fillStyle = "#0a0612"
_M.rr(_M.g, (-13), (-7), 26, 15, 5)
fill(_M.g)
_M.g.fillStyle = "#d9a441"
_M.rr(_M.g, (-11), (-5), 22, 11, 4)
fill(_M.g)
_M.g.fillStyle = "#2b2030"
_M.g:fillRect(((OR(q.dir, 1) * 5) - 3), (-2), 7, 5)
_M.g.fillStyle = "#7dffe0"
_M.g:fillRect((OR(q.dir, 1) * 6), (-1), 3, 3)
_M.g.strokeStyle = "rgba(230,235,240,.75)"
_M.g.lineWidth = 2.4
do
local _t229, _t230 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t230 < _t229.n do
local s
s = _t229[_t230]
_t230 = _t230 + 1
do
local l
l = ((11 * Mabs(Msin(((_M.time * 40) + s)))) + 2)
_M.g:beginPath()
_M.g:moveTo(((s * 11) - l), (-9))
_M.g:lineTo(((s * 11) + l), (-9))
_M.g:stroke()
end
end
end
_M.g:restore()
end
if T(p.snipe) then
_M.g.strokeStyle = ("rgba(255,60,40," .. S((0.4 + (0.5 * (1 - (p.snipe.t / 0.5))))) .. ")")
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:moveTo((p.x + (p.dir * 24)), (p.y - 42))
do
local _t231
if LT(0, p.dir) then
_t231 = (L + vw)
else
_t231 = L
end
_M.g:lineTo(_t231, (p.y - 42))
end
_M.g:stroke()
end
if T(p.aimed) then
_M.g.strokeStyle = "#a8d8ff"
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:arc(p.x, (p.y - 34), 34, 0, _M.TAU)
_M.g:stroke()
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local a
a = (i * 1.57)
_M.g:beginPath()
_M.g:moveTo((p.x + (Mcos(a) * 28)), ((p.y - 34) + (Msin(a) * 28)))
_M.g:lineTo((p.x + (Mcos(a) * 41)), ((p.y - 34) + (Msin(a) * 41)))
_M.g:stroke()
end
i = i + 1
end
end
end
do
local _t232, _t233 = ITER(_M.run.foes), 0
while _t233 < _t232.n do
local e
e = _t232[_t233]
_t233 = _t233 + 1
do
if ((not T(e.dead)) and LT(Mabs(((e.x - L) - (vw / 2))), vw)) then
if LT(_M.run.t, e.mark) then
local y, r
_M.g.strokeStyle = "#ffd23f"
_M.g.lineWidth = 2.5
y = (e.y - (e.h * 0.55))
r = 15
_M.g:beginPath()
_M.g:arc(e.x, y, r, 0, _M.TAU)
_M.g:moveTo(((e.x - r) - 6), y)
_M.g:lineTo(((e.x - r) + 5), y)
_M.g:moveTo(((e.x + r) - 5), y)
_M.g:lineTo(((e.x + r) + 6), y)
_M.g:stroke()
end
if LT(_M.run.t, e.hex) then
_M.g.fillStyle = "#c58cff"
_M.g:save()
_M.g:translate((e.x - (e.dir * 10)), (e.y - (e.h * 0.62)))
_M.g:rotate((Msin((_M.time * 5)) * 0.12))
_M.g.fillStyle = "#ffe27a"
_M.g:fillRect((-6), (-11), 12, 23)
_M.g.fillStyle = "#c8263a"
_M.g:fillRect((-3), (-8), 6, 2)
_M.g:fillRect((-1), (-8), 2, 15)
_M.g:fillRect((-4), (-1), 8, 2)
_M.g:restore()
end
if (LT(0, e.bleed) and (Mrandom() < (e.bleed * 0.05))) then
_M.P((e.x + _M.rnd((-6), 6)), (e.y - (e.h * _M.rnd(0.3, 0.6))), OBJ({c = "#b3202c", vx = 0, vy = 10, r = 2.4}, _K[19]))
end
end
end
end
end
end
_M.blade = function(c, s)
c.fillStyle = "rgba(255,220,110,.45)"
c:beginPath()
c:ellipse(0, 0, (24 * s), (8 * s), 0, 0, _M.TAU)
fill(c)
c.fillStyle = "#fff8dc"
c:beginPath()
c:moveTo((23 * s), 0)
c:lineTo(((-9) * s), ((-4) * s))
c:lineTo(((-9) * s), (4 * s))
fill(c)
c.fillStyle = "#e0a83a"
c:fillRect(((-11) * s), ((-7) * s), (3 * s), (14 * s))
c:fillRect(((-18) * s), ((-2) * s), (8 * s), (4 * s))
end
_M.moveFx = function(c, mv, n, fin, q, R, tint)
local a, W, sw
a = Mmin(1, ((1 - q) * 1.5))
W = "255,255,255"
sw = function(w_, cols)
return _M.arc3(c, R, (T(fin) and (-2) or ((n == 1) and (-1.5) or 1.2)), (T(fin) and 1.2 or ((n == 1) and 0.9 or (-1.1))), q, a, w_, cols)
end
if (mv == "runner") then
if T(fin) then
c.globalAlpha = a
do
local _t234, _t235 = ITER(ARR({[0] = (-9), 0, (9)}, 3)), 0
while _t235 < _t234.n do
local y
y = _t234[_t235]
_t235 = _t235 + 1
do
c.fillStyle = (T(y) and "rgba(63,224,208,.8)" or "#eafffb")
c:beginPath()
c:moveTo(((-R) * 1.5), y)
c:lineTo((R * 1.25), (y - 2.2))
c:lineTo((R * 1.25), (y + 2.2))
fill(c)
end
end
end
c.globalAlpha = 1
else
c:scale(1.18, 0.62)
sw(3, ARR({[0] = W, "63,224,208", ("63,224,208")}, 3))
end
else
if ((mv == "scav") and T(fin)) then
local t
t = ((-2.7) + (3.9 * Mmin(1, (q * 1.5))))
_M.arc3(c, R, (-2.7), 1.2, q, a, 15, ARR({[0] = "201,138,75", ("122,80,44")}, 2))
c:save()
c.globalAlpha = Mmin(1, (a * 2))
c:rotate(t)
c:translate((R * 0.86), 0)
c:rotate(1.57)
c.fillStyle = "#5a3a20"
_M.rr(c, (-19), (-17), 38, 34, 9)
fill(c)
c.fillStyle = "#b3783f"
_M.rr(c, (-16), (-14), 32, 28, 7)
fill(c)
c.fillStyle = "#e8c48c"
c:fillRect((-16), (-3), 32, 5)
c.fillStyle = "#5a3a20"
c:fillRect((-4), (-5), 8, 9)
c:restore()
else
if (mv == "medic") then
if T(fin) then
local s
s = (0.6 + (Mmin(1, (q * 4)) * 0.6))
c.globalAlpha = a
c:translate((R * 0.8), 0)
c:scale(s, s)
c.fillStyle = "#fff"
c:fillRect((-10), (-27), 20, 54)
c:fillRect((-27), (-10), 54, 20)
c.fillStyle = OR(tint, "#ff3b3b")
c:fillRect((-7), (-24), 14, 48)
c:fillRect((-24), (-7), 48, 14)
c.globalAlpha = 1
else
local y, x
y = (ARR({[0] = (-7), 5, ((-1))}, 3))[(n - 1)]
x = (R * (0.5 + (Mmin(1, (q * 3)) * 0.75)))
c.globalAlpha = a
c.fillStyle = "#fff"
c:beginPath()
c:moveTo(4, (y - 1))
c:lineTo((x - 12), (y - 5))
c:lineTo((x + 10), y)
c:lineTo((x - 12), (y + 5))
c:lineTo(4, (y + 1))
fill(c)
c.globalAlpha = (a * 0.5)
c:fillRect(6, (y - 13), (x * 0.6), 2)
c:fillRect(10, (y + 12), (x * 0.5), 2)
c.globalAlpha = 1
end
else
if (mv == "toxic") then
sw((T(fin) and 8 or 5.5), ARR({[0] = "235,255,190", "164,224,90", ("96,160,40")}, 3))
c.globalAlpha = a
c.fillStyle = "#c3f06a"
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local t
t = ((-1.3) + (i * 0.42))
c:beginPath()
c:arc((Mcos(t) * R), ((Msin(t) * R) + (q * 26)), (3.4 - MOD(i, 3)), 0, _M.TAU)
fill(c)
end
i = i + 1
end
end
c.globalAlpha = 1
else
if (mv == "guard") then
if (n == 1) then
local x
x = (R * (0.45 + (0.6 * Mmin(1, (q * 3)))))
c.globalAlpha = a
c.strokeStyle = "#dcebf5"
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
c.lineWidth = (7 - (i * 2))
c:beginPath()
c:arc(((x - 34) - (i * 10)), 0, 36, (-0.8), 0.8)
c:stroke()
end
i = i + 1
end
end
c.globalAlpha = 1
else
sw((T(fin) and 13 or 7), ARR({[0] = W, ("190,215,235")}, 2))
end
else
if (mv == "blaster") then
local t
sw((T(fin) and 8 or 4.5), ARR({[0] = W, ("255,154,60")}, 2))
t = ((T(fin) and (-2) or ((n == 1) and (-1.5) or 1.2)) + ((T(fin) and 3.2 or ((n == 1) and 2.4 or (-2.3))) * Mmin(1, (q * 1.7))))
c.globalAlpha = a
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
local k, z
k = (t + _M.rnd((-0.3), 0.1))
z = (R + _M.rnd((-6), 12))
c.fillStyle = (TN(MOD(i, 2)) and "#ffe08a" or "#ff7a2a")
c:fillRect((Mcos(k) * z), (Msin(k) * z), 4.5, 4.5)
end
i = i + 1
end
end
c.globalAlpha = 1
else
if (mv == "gunner") then
sw((T(fin) and 5 or 4), ARR({[0] = W, "127,208,255", ("60,130,200")}, 3))
if T(fin) then
c.globalAlpha = a
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local x, y
x = ((R * (0.4 + (Mmin(1, (q * 2.4)) * 1.5))) - (i * 16))
y = ((i - 1) * 9)
c.fillStyle = "#fff3c0"
c:fillRect(x, (y - 1.8), 30, 3.6)
end
i = i + 1
end
end
c.globalAlpha = 1
end
else
if (mv == "oath") then
sw((T(fin) and 11 or 6), ARR({[0] = "255,255,240", "255,226,140", ("232,170,60")}, 3))
if T(fin) then
local x
c.globalAlpha = a
c.fillStyle = "#fff6cf"
x = (R * (0.6 + q))
c:fillRect((x - 2), (-34), 4, 62)
c:fillRect((x - 15), (-16), 30, 4)
c.globalAlpha = 1
end
else
if (mv == "goblin") then
sw((T(fin) and 11 or 6), ARR({[0] = "225,245,255", "95,180,255", ("40,90,220")}, 3))
c.globalAlpha = a
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local t, z
t = ((-1.4) + (i * 0.5))
z = (R + 4)
c.fillStyle = (TN(MOD(i, 2)) and "#bfe6ff" or "#4a90ff")
c:beginPath()
c:arc((Mcos(t) * z), ((Msin(t) * z) - (q * 24)), (5 - (q * 3)), 0, _M.TAU)
fill(c)
end
i = i + 1
end
end
c.globalAlpha = 1
else
do
local _t240 = (T(fin) and 7 or 4.5)
local _t238 = W
local _t236 = tint
if not T(_t236) then
_t236 = W
end
local _t239 = _t236
local _t237 = tint
if not T(_t237) then
_t237 = W
end
sw(_t240, ARR({[0] = _t238, _t239, (_t237)}, 3))
end
end
end
end
end
end
end
end
end
end
end
_M.P = function(x, y, o)
if (LEN(_M.parts) > 420) then
do return end
end
push(_M.parts, Object_assign(OBJ({x = x, y = y, vx = _M.rnd((-90), 90), vy = _M.rnd((-160), (-20)), g = 700, t = 0, life = _M.rnd(0.3, 0.7), r = _M.rnd(1.4, 3.6), c = "#fff"}, _K[20]), o))
end
_M.num_ = function(x, y, s, c, sz, id)
local up, n
up = 0
while true do
if not (LT(up, 5) and some(_M.nums, function(n)
return ((LT(n.t, 0.3) and (Mabs((n.x - x)) < 34)) and (Mabs((n.y - (y - (up * 17)))) < 14))
end)) then break end
do
up = up + 1
end
end
n = OBJ({x = x, y = (y - (up * 17)), s = S(s), c = c, sz = Mmax(14, OR(sz, 15)), t = 0, id = id}, _K[21])
push(_M.nums, n)
if (LEN(_M.nums) > 40) then
shift(_M.nums)
end
do
return n
end
end
_M.dmgNum = function(e)
local dot, c, sz, old, n
if T(_M.V.numOff) then
do return end
end
dot = (e.src == "dot")
c = (T(e.tox) and "#c3f06a" or (dot and "#ffb27a" or (T(e.open) and "#7dffe0" or (T(e.crit) and "#ffe14d" or (T(e.boss) and "#e2d6da" or "#fff")))))
sz = ((dot and 14 or (T(e.crit) and 23 or 16)) + (T(e.open) and 5 or 0))
old = find(_M.nums, function(n)
return (((n.id == e.id) and (n.at ~= nil)) and ((_M.time - n.at) < 0.12))
end)
if T(old) then
old.v = (old.v + e.dmg)
old.s = S(old.v)
old.at = _M.time
old.t = Mmin(old.t, 0.1)
if LE(old.sz, sz) then
old.sz = sz
old.c = c
end
do return end
end
n = _M.num_(((e.x + (_M.run.pl.dir * (T(e.boss) and 36 or 8))) + _M.rnd((-5), 5)), (e.y - 12), e.dmg, c, sz, e.id)
n.v = e.dmg
n.at = _M.time
end
_M.drawFx = function(f)
local q, a
q = (f.t / f.life)
a = (1 - q)
if T(f.pl) then
f.x = _M.run.pl.x
f.y = (_M.run.pl.y - 34)
end
_M.g:save()
if (((f.k == "slash") and T(f.pl)) and (not T(f.fast))) then
else
if (f.k == "slash") then
local R, s, e2, en, c3
_M.g:translate((f.x + (f.d * 12)), f.y)
_M.g:scale(f.d, 1)
R = (((_M.D.MELEE[_M.run.wep.base].range * _M.run.st.reach) * ((f.c == 3) and 1.15 or 1)) * 0.95)
do
local _t241 = ((f.c == 1) and ARR({[0] = (-1.5), (0.9)}, 2) or ((f.c == 2) and ARR({[0] = 1.2, ((-1.1))}, 2) or ARR({[0] = (-2), (1.2)}, 2)))
s = _t241[0]
e2 = _t241[1]
end
en = (s + ((e2 - s) * Mmin(1, (q * 1.7))))
c3 = (LT(0.2, _M.run.st.burn) and "255,130,50" or (LT(0.2, _M.run.st.shock) and "110,210,255" or "255,196,150"))
_M.arc3(_M.g, R, s, e2, q, a, ((f.c == 3) and 7 or 4.6), ARR({[0] = "255,255,255", c3, (c3)}, 3))
else
if ((((f.k == "move") and (not T(f.fin))) and LT(f.n, 9)) and (f.mv ~= "guard")) then
else
if (f.k == "move") then
_M.g:translate(((f.x + (f.d * 10)) + (T(f.go) and (f.d * 26) or 0)), f.y)
_M.g:scale(f.d, 1)
do
local _t243 = _M.g
local _t244 = f.mv
local _t245 = f.n
local _t246 = f.fin
local _t247 = q
local _t248 = (((_M.D.MELEE[_M.run.wep.base].range * _M.run.st.reach) * (T(f.fin) and ((f.mv == "scav") and 1.35 or 1.15) or 1)) * 0.95)
local _t242
if (f.mv == "medic") then
_t242 = ((_M.run.tw.id == "suture") and "#ffb52e" or nil)
else
_t242 = (LT(0.2, _M.run.st.burn) and "255,150,70" or (LT(0.2, _M.run.st.shock) and "140,220,255" or nil))
end
_M.moveFx(_t243, _t244, _t245, _t246, _t247, _t248, _t242)
end
else
if (f.k == "shade") then
local C
C = _M.D.CHARS[_M.run.cp.char]
do
local _t249, _t250 = ITER(ARR({[0] = ARR({[0] = 0.05, (0.6)}, 2), (ARR({[0] = 0.5, (0.45)}, 2))}, 2)), 0
while _t250 < _t249.n do
local k, al
local _t251 = _t249[_t250]
k = _t251[0]
al = _t251[1]
_t250 = _t250 + 1
do
_M.g:save()
_M.g.globalAlpha = (al * a)
_M.g:translate((f.x + ((f.x2 - f.x) * k)), f.y)
_M.g:scale(f.d, 1)
_M.hero(_M.g, Object_assign(OBJ({}, nil), C.look, OBJ({coat = "#3fe0d0", coat2 = "#1f9f95", pants = "#2b8f88", skin = "#9ff5ea", hair = "#1f8f86"}, _K[22])), OBJ({ph = 0, run = 0, atk = OBJ({c = 3, q = (0.3 + (k * 0.4))}, _K[10]), t = 0, wep = _M.D.MELEE[_M.run.wep.base].look}, _K[23]))
_M.g:restore()
end
end
end
else
if (f.k == "holy") then
local gr, w_
gr = _M.g:createLinearGradient(0, (f.y - 260), 0, f.y)
gr:addColorStop(0, "rgba(255,240,170,0)")
gr:addColorStop(0.5, ("rgba(255,232,150," .. S((a * 0.8)) .. ")"))
gr:addColorStop(1, ("rgba(255,255,240," .. S(a) .. ")"))
_M.g.fillStyle = gr
w_ = (f.r * (0.5 + (a * 0.5)))
_M.g:fillRect((f.x - w_), (f.y - 260), (w_ * 2), 262)
_M.g.fillStyle = ("rgba(255,255,250," .. S(a) .. ")")
_M.g:fillRect((f.x - (w_ * 0.35)), (f.y - 260), (w_ * 0.7), 262)
else
if (f.k == "snipe") then
local x
_M.g.globalAlpha = a
do
local _t252
if LT(0, f.d) then
_t252 = f.x
else
_t252 = (f.x - f.len)
end
x = _t252
end
_M.g.fillStyle = "rgba(120,200,255,.6)"
_M.g:fillRect(x, (f.y - (11 * a)), f.len, (22 * a))
_M.g.fillStyle = "#fff"
_M.g:fillRect(x, (f.y - (4 * a)), f.len, (8 * a))
else
if (f.k == "after") then
_M.g:translate(f.x, f.y)
_M.g:scale(f.d, 1)
_M.arc3(_M.g, f.r, (-2), 1.2, q, a, 8, ARR({[0] = "225,205,255", "160,100,255", ("90,40,170")}, 3))
else
if (f.k == "cog") then
local x, y
x = (f.x + ((f.x2 - f.x) * Mmin(1, (q * 1.5))))
y = (f.y + ((f.y2 - f.y) * Mmin(1, (q * 1.5))))
_M.g:translate(x, y)
_M.g:rotate((q * 12))
_M.g.fillStyle = "#e0b34a"
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
_M.g:rotate((_M.TAU / 8))
_M.g:fillRect((-3), (-13), 6, 7)
end
i = i + 1
end
end
_M.g:beginPath()
_M.g:arc(0, 0, 9, 0, _M.TAU)
fill(_M.g)
_M.g.fillStyle = "#3a2a16"
_M.g:beginPath()
_M.g:arc(0, 0, 3.4, 0, _M.TAU)
fill(_M.g)
else
if (f.k == "thread") then
_M.g.strokeStyle = ("rgba(150,230,70," .. S(a) .. ")")
_M.g.lineWidth = (4 * a)
_M.g:beginPath()
_M.g:moveTo(f.x, f.y)
_M.g:quadraticCurveTo(((f.x + f.x2) / 2), (Mmin(f.y, f.y2) - 40), f.x2, f.y2)
_M.g:stroke()
else
if (f.k == "hook") then
local l
l = ((f.len * Mmin(1, (q * 3))) * ((q > 0.6) and (1 - ((q - 0.6) * 1.6)) or 1))
_M.g.strokeStyle = "#cfd8dc"
_M.g.lineWidth = 5
_M.g:setLineDash(ARR({[0] = 9, (4)}, 2))
_M.g:beginPath()
_M.g:moveTo(f.x, f.y)
_M.g:lineTo((f.x + (f.d * l)), f.y)
_M.g:stroke()
_M.g:setLineDash(ARR({}, 0))
_M.g.lineWidth = 6
_M.g:beginPath()
_M.g:arc((f.x + (f.d * l)), (f.y + 8), 11, (-1.57), (LT(0, f.d) and 1.9 or 1.2), LT(f.d, 0))
_M.g:stroke()
else
if (f.k == "spark") then
local z, sd
_M.g:translate(f.x, f.y)
z = (f.r * (0.7 + (q * 0.7)))
sd = MOD(f.x, 6)
if (q < 0.7) then
_M.g.fillStyle = "#0a0612"
_M.K2.star(_M.g, (z + 5), 7, 0.36, sd)
fill(_M.g)
_M.g.fillStyle = OR(f.c, "#ffb43a")
_M.K2.star(_M.g, z, 7, 0.34, sd)
fill(_M.g)
_M.g.fillStyle = "#fff"
_M.K2.star(_M.g, (z * 0.6), 7, 0.4, sd)
fill(_M.g)
end
_M.g.globalAlpha = a
_M.g.strokeStyle = OR(f.c, "#fff0c8")
_M.g.lineWidth = (2.6 * a)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local t
t = ((i * 1.05) + sd)
_M.g:beginPath()
_M.g:moveTo(((Mcos(t) * f.r) * (0.8 + q)), ((Msin(t) * f.r) * (0.8 + q)))
_M.g:lineTo(((Mcos(t) * f.r) * (1.2 + (q * 1.8))), ((Msin(t) * f.r) * (1.2 + (q * 1.8))))
_M.g:stroke()
end
i = i + 1
end
end
else
if (f.k == "gash") then
local l, w_, sl
_M.g:translate(f.x, f.y)
_M.g:scale(f.d, 1)
_M.g:rotate(f.a)
l = (f.r * (1 + (q * 1.3)))
w_ = ((f.r * 0.2) * (1 - (q * q)))
sl = function(k, col)
_M.g.fillStyle = col
_M.g:beginPath()
_M.g:moveTo(((-l) * k), 0)
_M.g:quadraticCurveTo(0, ((-w_) * k), ((l * 1.15) * k), 0)
_M.g:quadraticCurveTo(0, (w_ * k), ((-l) * k), 0)
fill(_M.g)
end
sl(1.08, "rgba(120,10,20,.85)")
sl(0.95, OR(f.c, "#ffd9c8"))
sl(0.8, "#fff")
else
if (f.k == "thud") then
local z
_M.g:translate(f.x, f.y)
z = (f.r * (0.55 + (0.75 * Msqrt(q))))
_M.g.globalCompositeOperation = "lighter"
_M.g.globalAlpha = (a * 0.42)
_M.g:drawImage(_M.K2.glow(OR(f.c, "#ffd9a0")), ((-z) * 1.1), ((-z) * 1.1), (z * 2.2), (z * 2.2))
_M.g.globalCompositeOperation = "source-over"
_M.g.globalAlpha = Mmin(1, (a * 1.3))
if (q < 0.3) then
_M.g.fillStyle = "#fff"
_M.g:beginPath()
_M.g:ellipse(0, 0, (z * 0.16), (z * 0.42), (f.d * 0.2), 0, _M.TAU)
fill(_M.g)
end
_M.g.strokeStyle = OR(f.c, "#fff3dc")
_M.g.lineWidth = ((3.4 * a) + 0.4)
_M.g:beginPath()
_M.g:ellipse(((f.d * z) * 0.2), 0, (z * 0.42), z, (f.d * 0.12), 0, _M.TAU)
_M.g:stroke()
_M.g.lineWidth = (2 * a)
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
local t
t = ((-0.9) + (i * 0.45))
_M.g:beginPath()
_M.g:moveTo((((f.d * Mcos(t)) * z) * 0.7), ((Msin(t) * z) * 0.8))
_M.g:lineTo((((f.d * Mcos(t)) * z) * 1.35), ((Msin(t) * z) * 1.35))
_M.g:stroke()
end
i = i + 1
end
end
else
if (f.k == "ring") then
_M.g.strokeStyle = ("rgba(" .. S(f.c) .. "," .. S((a * OR(f.a, 0.8))) .. ")")
_M.g.lineWidth = ((4 * a) + 1)
_M.g:beginPath()
_M.g:arc(f.x, f.y, (f.r * (0.15 + (0.85 * Msqrt(q)))), 0, _M.TAU)
_M.g:stroke()
else
if (f.k == "wave") then
_M.g.strokeStyle = ("rgba(" .. S(f.c) .. "," .. S(a) .. ")")
_M.g.lineWidth = ((7 * a) + 1)
_M.g:beginPath()
_M.g:ellipse(f.x, f.y, (f.r * Msqrt(q)), ((f.r * 0.26) * Msqrt(q)), 0, 0, _M.TAU)
_M.g:stroke()
_M.g.fillStyle = ("rgba(" .. S(f.c) .. "," .. S((a * 0.25)) .. ")")
fill(_M.g)
else
if (f.k == "boom") then
local r, gr
r = (f.r * (0.4 + (0.6 * Msqrt(q))))
gr = _M.g:createRadialGradient(f.x, f.y, 0, f.x, f.y, r)
gr:addColorStop(0, (T(f.gas) and ("rgba(230,255,150," .. S(a) .. ")") or ("rgba(255,250,215," .. S(a) .. ")")))
gr:addColorStop(0.5, (T(f.gas) and ("rgba(160,205,70," .. S((a * 0.7)) .. ")") or ("rgba(255,150,60," .. S((a * 0.8)) .. ")")))
gr:addColorStop(1, "rgba(120,30,20,0)")
_M.g.fillStyle = gr
_M.g:beginPath()
_M.g:arc(f.x, f.y, r, 0, _M.TAU)
fill(_M.g)
else
if (f.k == "cut") then
_M.g.strokeStyle = ("rgba(143,255,225," .. S(a) .. ")")
_M.g.lineWidth = (9 * a)
_M.g:beginPath()
_M.g:moveTo(f.x0, f.y)
_M.g:lineTo((_M.run.pl.x + (f.d * 24)), (_M.run.pl.y - 30))
_M.g:stroke()
_M.g.strokeStyle = ("rgba(255,255,255," .. S(a) .. ")")
_M.g.lineWidth = (3 * a)
_M.g:stroke()
else
if (f.k == "parcel") then
_M.g:translate(f.x, (f.y + 20))
_M.g.fillStyle = ("rgba(255,225,130," .. S((a * 0.8)) .. ")")
_M.g:beginPath()
do
local i
i = 0
while true do
if not LT(i, 16) then break end
do
local t, l
t = ((i * _M.TAU) / 16)
l = ((f.r * (TN(MOD(i, 2)) and 0.5 or 1)) * Msqrt(q))
_M.g:lineTo((Mcos(t) * l), (((Msin(t) * l) * 0.8) - 16))
end
i = i + 1
end
end
fill(_M.g)
_M.g.fillStyle = ("rgba(150,100,50," .. S(a) .. ")")
do
local _t253, _t254 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t254 < _t253.n do
local s
s = _t253[_t254]
_t254 = _t254 + 1
do
_M.g:save()
_M.g:translate((s * (10 + (46 * q))), ((-24) - (40 * Msin((q * 3)))))
_M.g:rotate(((s * q) * 5))
_M.g:fillRect((-13), (-9), 26, 18)
_M.g:restore()
end
end
end
else
if (f.k == "rubble") then
local up
_M.g:translate(f.x, (f.y + 15))
up = (Msin((Mmin(1, (q * 2.4)) * 1.57)) * ((q > 0.7) and ((1 - q) / 0.3) or 1))
_M.g.fillStyle = ("rgba(170,172,176," .. S((a * 0.45)) .. ")")
_M.g:beginPath()
_M.g:ellipse(0, (-4), (f.r * (0.6 + (q * 0.6))), 20, 0, 0, _M.TAU)
fill(_M.g)
do
local _t255, _t256 = ITER(ARR({[0] = ARR({[0] = (-24), 22, (58)}, 3), ARR({[0] = 2, 30, (104)}, 3), (ARR({[0] = 27, 20, (70)}, 3))}, 3)), 0
while _t256 < _t255.n do
local x, w_, h
local _t257 = _t255[_t256]
x = _t257[0]
w_ = _t257[1]
h = _t257[2]
_t256 = _t256 + 1
do
_M.g.fillStyle = "#8d9096"
_M.g:beginPath()
_M.g:moveTo((x - (w_ / 2)), 2)
_M.g:lineTo(((x - (w_ / 2)) + 3), ((-h) * up))
_M.g:lineTo((x + (w_ / 4)), (((-h) * up) - (10 * up)))
_M.g:lineTo((x + (w_ / 2)), (((-h) * up) * 0.86))
_M.g:lineTo((x + (w_ / 2)), 2)
fill(_M.g)
_M.g.fillStyle = "#e8b52c"
_M.g:fillRect(((x - (w_ / 2)) + 1), (((-h) * up) * 0.55), (w_ - 2), (5 * up))
_M.g.fillStyle = "rgba(0,0,0,.25)"
_M.g:fillRect((x + (w_ / 4)), (((-h) * up) * 0.86), (w_ / 4), ((h * up) * 0.86))
end
end
end
else
if (f.k == "chain") then
local bl
bl = (MOD(q, 0.3) < 0.15)
do
local _t258, _t259 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t259 < _t258.n do
local s
s = _t258[_t259]
_t259 = _t259 + 1
do
_M.g.fillStyle = ("rgba(" .. ((LT(0, s) == bl) and "80,150,255" or "255,70,70") .. "," .. S((a * 0.5)) .. ")")
_M.g:beginPath()
_M.g:ellipse((f.x + ((s * f.r) * 0.45)), (f.y + 10), (f.r * 0.7), 46, 0, 0, _M.TAU)
fill(_M.g)
end
end
end
_M.g.strokeStyle = ("rgba(230,240,255," .. S(a) .. ")")
_M.g.lineWidth = (8 * a)
_M.g:beginPath()
_M.g:moveTo(f.x, (f.y - 190))
_M.g:lineTo(f.x, (f.y + 20))
_M.g:stroke()
_M.g:beginPath()
_M.g:ellipse(f.x, (f.y + 20), ((f.r * Msqrt(q)) * 1.1), (16 * Msqrt(q)), 0, 0, _M.TAU)
_M.g:stroke()
else
if (f.k == "links") then
do
local _t260, _t261 = ITER(f.l), 0
while _t261 < _t260.n do
local id
id = _t260[_t261]
_t261 = _t261 + 1
repeat
do
local e, x2, y2, n
e = find(_M.run.foes, function(x)
return (x.id == id)
end)
if (not T(e)) then
do break end
end
x2 = e.x
y2 = (e.y - (e.h * 0.55))
n = Mmax(2, (Mhypot((x2 - f.x), (y2 - f.y)) / 12))
_M.g.strokeStyle = ("rgba(130,185,255," .. S(Mmin(1, (a * 2))) .. ")")
_M.g.lineWidth = 3
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
local t
t = (i / n)
_M.g:beginPath()
_M.g:ellipse((f.x + ((x2 - f.x) * t)), (f.y + ((y2 - f.y) * t)), 6, (TN(MOD(i, 2)) and 2 or 4), Matan2((y2 - f.y), (x2 - f.x)), 0, _M.TAU)
_M.g:stroke()
end
i = i + 1
end
end
end
until true
end
end
else
if (f.k == "halo") then
local w_, gr
w_ = ((46 * Mmin(1, (q * 5))) * Mmin(1, (a * 2)))
gr = _M.g:createLinearGradient((f.x - w_), 0, (f.x + w_), 0)
gr:addColorStop(0, "rgba(255,214,100,0)")
gr:addColorStop(0.5, ("rgba(255,244,190," .. S(Mmin(0.85, (a * 1.5))) .. ")"))
gr:addColorStop(1, "rgba(255,214,100,0)")
_M.g.fillStyle = gr
_M.g:fillRect((f.x - w_), (f.y - 520), (w_ * 2), 554)
_M.g.strokeStyle = ("rgba(255,214,100," .. S(a) .. ")")
_M.g.lineWidth = 4
_M.g:beginPath()
_M.g:ellipse(f.x, (f.y + 34), (40 + (90 * q)), (10 + (14 * q)), 0, 0, _M.TAU)
_M.g:stroke()
else
if (f.k == "zap") then
_M.g.strokeStyle = ("rgba(150,225,255," .. S(a) .. ")")
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo(f.x, f.y)
do
local i
i = 1
while true do
if not LT(i, 6) then break end
do
_M.g:lineTo(((f.x + (((f.x2 - f.x) * i) / 6)) + _M.rnd((-9), 9)), ((f.y + (((f.y2 - f.y) * i) / 6)) + _M.rnd((-9), 9)))
end
i = i + 1
end
end
_M.g:lineTo(f.x2, f.y2)
_M.g:stroke()
else
if (f.k == "thunder") then
_M.g.strokeStyle = ("rgba(210,240,255," .. S(a) .. ")")
_M.g.lineWidth = (7 * a)
_M.g:beginPath()
_M.g:moveTo((f.x + 30), (-420))
do
local i
i = 1
while true do
if not LT(i, 8) then break end
do
_M.g:lineTo((f.x + _M.rnd((-22), 22)), ((-420) + (i * 52)))
end
i = i + 1
end
end
_M.g:lineTo(f.x, f.y)
_M.g:stroke()
else
if (f.k == "blink") then
_M.g.strokeStyle = ("rgba(215,166,255," .. S(a) .. ")")
_M.g.lineWidth = (12 * a)
_M.g:beginPath()
_M.g:moveTo(f.x, (f.y - 30))
_M.g:lineTo(f.x2, (f.y2 - 30))
_M.g:stroke()
else
if (f.k == "muzzle") then
_M.g:translate(f.x, f.y)
_M.g:scale(OR(f.r, 1), OR(f.r, 1))
_M.g:translate((-f.x), (-f.y))
_M.g.globalCompositeOperation = "lighter"
_M.g:drawImage(_M.K2.glow("#ffb45a"), (f.x - 40), (f.y - 40), 80, 80)
_M.g.globalCompositeOperation = "source-over"
_M.g.fillStyle = "#fff1b0"
_M.g:beginPath()
_M.g:moveTo(f.x, (f.y - 6))
_M.g:lineTo((f.x + (f.d * 30)), f.y)
_M.g:lineTo(f.x, (f.y + 6))
fill(_M.g)
_M.g:beginPath()
_M.g:arc(f.x, f.y, 8, 0, _M.TAU)
fill(_M.g)
else
if (f.k == "alert") then
_M.g.fillStyle = ("rgba(255,214,77," .. S(a) .. ")")
_M.g.font = "26px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g:fillText("!", f.x, (f.y - (q * 8)))
else
if (f.k == "levelup") then
local gr
gr = _M.g:createLinearGradient(0, (f.y - 230), 0, (f.y + 34))
gr:addColorStop(0, "rgba(255,233,160,0)")
gr:addColorStop(1, ("rgba(255,233,160," .. S((a * 0.8)) .. ")"))
_M.g.fillStyle = gr
_M.g:fillRect((f.x - (26 * a)), (f.y - 230), (52 * a), 264)
_M.g.strokeStyle = ("rgba(255,233,160," .. S(a) .. ")")
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:ellipse(f.x, (f.y + 34), (80 * q), (18 * q), 0, 0, _M.TAU)
_M.g:stroke()
if T(f.lv) then
local s
s = (46 * ((q < 0.14) and (0.5 + (q * 4)) or 1))
_M.g.font = (S(s) .. "px \"Black Han Sans\", sans-serif")
_M.g.textAlign = "center"
_M.g.lineWidth = 7
_M.g.lineJoin = "round"
_M.g.globalAlpha = Mmin(1, (a * 3))
_M.g.strokeStyle = "#2a1430"
_M.g:strokeText(("Lv " .. S(f.lv)), f.x, (f.y - 92))
_M.g.fillStyle = "#ffe9a0"
_M.g:fillText(("Lv " .. S(f.lv)), f.x, (f.y - 92))
end
else
if (f.k == "pillar") then
local w_, gr
w_ = ((20 * Mmin(1, (q * 6))) * Mmin(1, (a * 2.2)))
gr = _M.g:createLinearGradient((f.x - w_), 0, (f.x + w_), 0)
gr:addColorStop(0, (S(f.c) .. "00"))
gr:addColorStop(0.5, f.c)
gr:addColorStop(1, (S(f.c) .. "00"))
_M.g.globalAlpha = Mmin(1, (a * 1.6))
_M.g.fillStyle = gr
_M.g:fillRect((f.x - w_), (f.y - 520), (w_ * 2), 554)
_M.g.fillStyle = "#fff"
_M.g:fillRect((f.x - 1.2), (f.y - 520), 2.4, 554)
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
_M.g:restore()
end
_M.air = function(L, vw, vh, gy, nt, out)
local ember, leaf, n, f
if T(out) then
do return end
end
ember = ((_M.th.wx == "ember") or (LT(0.6, _M.nk) and _M.th.open))
leaf = ((_M.th.wx == "leaf") and (not T(ember)))
n = (T(_M.K2.low) and 10 or 30)
_M.g.globalCompositeOperation = "lighter"
f = _M.K2.glow(("rgb(" .. S((T(nt) and "70,95,190" or _M.th.fog)) .. ")"))
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local w_, x
w_ = (420 + (i * 60))
x = MOD((((i * 260) + (_M.time * (7 + (i * 3)))) - (L * 0.9)), (vw + w_))
_M.g.globalAlpha = 0.13
do
local _t263 = f
local _t262
if (x < 0) then
_t262 = ((x + vw) + w_)
else
_t262 = x
end
_M.g:drawImage(_t263, (_t262 - w_), ((gy - 46) - (i * 5)), w_, 84)
end
end
i = i + 1
end
end
do
local i
i = 0
while true do
if not LT(i, n) then break end
repeat
do
local h1, h2, a, b, z, sp, x, y, s
h1 = MOD((Msin((i * 91.7)) * 43758.5), 1)
h2 = MOD((Msin((i * 47.3)) * 23421.6), 1)
a = Mabs(h1)
b = Mabs(h2)
z = (0.5 + b)
sp = (T(ember) and (16 + (a * 34)) or (4 + (a * 7)))
x = MOD(((((a * 1900) + (Msin(((_M.time * (0.5 + b)) + i)) * 24)) + (_M.time * (T(ember) and 14 or 5))) - (L * z)), (vw + 60))
if LT(x, 0) then
x = (x + (vw + 60))
end
y = MOD(((b * 900) - (_M.time * sp)), (gy + 40))
if LT(y, 0) then
y = (y + (gy + 40))
end
s = (T(ember) and (1.2 + (a * 1.9)) or (1 + (b * 1.6)))
_M.g.globalAlpha = ((T(ember) and 0.55 or 0.3) * (0.5 + (0.5 * Msin(((_M.time * (2 + (a * 4))) + (i * 3))))))
_M.g.fillStyle = (T(ember) and (TN(MOD(i, 3)) and "#ff8a4a" or "#ffd08a") or ("rgb(" .. S(_M.th.fog) .. ")"))
if T(leaf) then
if TN(MOD(i, 3)) then
do break end
end
_M.g.globalCompositeOperation = "source-over"
_M.g.globalAlpha = 0.9
_M.g.fillStyle = (TN(MOD(i, 2)) and "#e0a040" or "#8fb050")
_M.g:fillRect((x - 30), y, 3, 2)
else
_M.g:fillRect((x - 30), y, s, s)
end
end
until true
i = i + 1
end
end
_M.g.globalAlpha = 1
_M.g.globalCompositeOperation = "source-over"
end
_M.door = function(x)
local q, open, side, s, on, col, pu, seen, t, gd, w_, ty, ox
q = _M.run.rooms[x.to]
open = _M.run:canPass(x)
side = ((x.dir == "l") or (x.dir == "r"))
s = ((x.dir == "l") and (-1) or 1)
on = (_M.run.nearExit == x)
col = (T(open) and ((q.kind == "boss") and "#ff4b36" or ((q.kind == "secret") and "#ffcf4a" or "#39e08c")) or "#ff4b36")
pu = (0.5 + (0.5 * Msin((_M.time * 4))))
_M.g:save()
if (T(side) and (not T(x.secret))) then
local ex, l
ex = (LT(s, 0) and 0 or _M.run.len)
_M.g:translate(ex, 0)
_M.g:scale(s, 1)
_M.g.fillStyle = "#07040a"
_M.g:fillRect((-10), (-112), 90, 112)
l = _M.g:createLinearGradient((-10), 0, 70, 0)
l:addColorStop(0, (T(open) and "rgba(255,220,170,.05)" or "rgba(255,60,40,.04)"))
l:addColorStop(1, (T(open) and "rgba(255,220,170,.5)" or "rgba(255,60,40,.22)"))
_M.g.fillStyle = l
_M.g:fillRect((-10), (-106), 90, 106)
_M.g.fillStyle = _M.shade(_M.th.wall[0], 0.34)
_M.g:fillRect((-17), (-122), 10, 122)
_M.g:fillRect((-17), (-122), 100, 10)
_M.g.fillStyle = col
_M.g.globalAlpha = (0.6 + (0.4 * pu))
_M.g:fillRect((-9), (-112), 3, 112)
_M.g.globalAlpha = 1
if (not T(open)) then
_M.g.fillStyle = "#2c1a1e"
do
local y
y = (-106)
while true do
if not LT(y, 0) then break end
do
_M.g:fillRect((-7), y, 26, 11)
end
y = (y + 15)
end
end
_M.g.fillStyle = "#ff4b36"
do
local y
y = (-106)
while true do
if not LT(y, 0) then break end
do
_M.g:fillRect((-7), y, 26, 3)
end
y = (y + 30)
end
end
else
local b
_M.g.fillStyle = col
b = (pu * 5)
_M.g:beginPath()
_M.g:moveTo((10 + b), (-62))
_M.g:lineTo((24 + b), (-50))
_M.g:lineTo((10 + b), (-38))
fill(_M.g)
end
_M.g:restore()
_M.g:save()
_M.g:translate((LT(s, 0) and 46 or (_M.run.len - 46)), 0)
else
if (T(x.secret) or (q.kind == "secret")) then
_M.g:translate(x.x, 0)
_M.g.fillStyle = "#0a0608"
_M.g:beginPath()
_M.g:moveTo((-24), 0)
_M.g:lineTo((-28), (-46))
_M.g:lineTo((-17), (-92))
_M.g:lineTo(12, (-98))
_M.g:lineTo(27, (-70))
_M.g:lineTo(25, 0)
fill(_M.g)
_M.g.globalCompositeOperation = "lighter"
_M.g.globalAlpha = 0.6
_M.g:drawImage(_M.K2.glow("#ffcf6a"), (-40), (-100), 80, 110)
_M.g.globalAlpha = 1
_M.g.globalCompositeOperation = "source-over"
else
local up
up = (x.dir == "u")
_M.g:translate(x.x, 0)
_M.g.fillStyle = _M.shade(_M.th.wall[0], 0.34)
_M.g:fillRect((-34), (-112), 68, 112)
_M.g.fillStyle = "#0a0710"
_M.g:fillRect((-28), (-106), 56, 106)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local w_, y
w_ = (up and (52 - (i * 6)) or (28 + (i * 5)))
y = (up and ((-8) - (i * 14)) or ((-4) - ((5 - i) * 9)))
_M.g.fillStyle = ("rgba(255,225,180," .. S((up and (0.5 - (i * 0.07)) or (0.16 + (i * 0.05)))) .. ")")
_M.g:fillRect(((-w_) / 2), (y - 6), w_, 6)
_M.g.fillStyle = "rgba(0,0,0,.5)"
_M.g:fillRect(((-w_) / 2), y, w_, 7)
end
i = i + 1
end
end
if (not T(open)) then
_M.g.fillStyle = "rgba(44,26,30,.94)"
do
local y
y = (-106)
while true do
if not LT(y, 0) then break end
do
_M.g:fillRect((-28), y, 56, 11)
end
y = (y + 15)
end
end
_M.g.fillStyle = "#ff4b36"
do
local y
y = (-106)
while true do
if not LT(y, 0) then break end
do
_M.g:fillRect((-28), y, 56, 3)
end
y = (y + 30)
end
end
else
local b, y
_M.g.fillStyle = col
b = (((up and (-1) or 1) * pu) * 5)
y = ((-58) + b)
_M.g:beginPath()
_M.g:moveTo((-13), (y - (up and (-7) or 7)))
_M.g:lineTo(13, (y - (up and (-7) or 7)))
_M.g:lineTo(0, (y + (up and (-9) or 9)))
fill(_M.g)
end
end
end
do
local _t264 = q.visited
if not T(_t264) then
_t264 = _M.run.cp.tree.l3
end
seen = _t264
end
do
local _t265
if (T(seen) or (q.kind == "secret")) then
_t265 = q.name
else
_t265 = _M.D.HINT[q.kind]
end
t = _t265
end
_M.g.font = "13px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
do
local _t266
if (T(q.goods) and (not (T(q.visited) and (not some(q.conts, function(c)
return ((not T(c.done)) and (not T(c.hid)))
end))))) then
_t266 = q.goods
else
_t266 = ARR({}, 0)
end
gd = _t266
end
w_ = Mmax(50, ((_M.g:measureText(t).width + 16) + (TN(LEN(gd)) and ((LEN(gd) * 18) + 3) or 0)))
ty = ((T(side) and (not T(x.secret))) and (-138) or ((some(_M.run.exits, function(e)
return (((e ~= x) and (e.kind == "door")) and (Mabs((e.x - x.x)) < 150))
end) and LT(x.x, MminV(UNPACK(map(filter(_M.run.exits, function(e)
return (((e ~= x) and (e.kind == "door")) and (Mabs((e.x - x.x)) < 150))
end), function(e)
return e.x
end))))) and (-147) or (-126)))
ox = 0
if (T(side) and (not T(x.secret))) then
ox = (LT(s, 0) and Mmax(0, ((w_ / 2) - 44)) or (-Mmax(0, ((w_ / 2) - 44))))
end
_M.g.fillStyle = "#0a0710"
_M.rr(_M.g, ((ox - (w_ / 2)) - 2), (ty - 15), (w_ + 4), 23, 4)
fill(_M.g)
_M.g.fillStyle = ((T(q.cleared) and T(q.visited)) and "#4a4356" or col)
_M.rr(_M.g, (ox - (w_ / 2)), (ty - 13), w_, 19, 3)
fill(_M.g)
_M.g.fillStyle = ((T(q.cleared) and T(q.visited)) and "#e6dfee" or "#08130e")
_M.g:fillText(t, (ox - (TN(LEN(gd)) and ((LEN(gd) * 9) + 2) or 0)), (ty + 1.5))
forEach(gd, function(m, i)
local X
X = ((((ox + (w_ / 2)) - 8) - ((LEN(gd) - i) * 18)) + 9)
_M.g.fillStyle = "#0a0710"
_M.rr(_M.g, (X - 8.5), (ty - 12), 17, 17, 3)
fill(_M.g)
_M.g:save()
_M.g:translate((X - 7), (ty - 10.5))
_M.g:scale((14 / 46), (14 / 46))
_M.g.fillStyle = _M.D.MATS[m].color
fill(_M.g, _M.MP(m), "evenodd")
_M.g:restore()
end)
if ((q.kind == "ambush") and (not T(q.visited))) then
_M.g.strokeStyle = "rgba(200,30,40,.85)"
_M.g.lineWidth = 2.4
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
_M.g:beginPath()
_M.g:moveTo(((-34) + (i * 6)), ((-88) + (i * 2)))
_M.g:quadraticCurveTo(((-31) + (i * 6)), (-72), ((-36) + (i * 6)), ((-56) + (i * 3)))
_M.g:stroke()
end
i = i + 1
end
end
end
if (on and T(open)) then
local b
b = (Msin((_M.time * 6)) * 2)
_M.g.fillStyle = col
_M.g:beginPath()
_M.g:moveTo((ox - 7), ((ty - 30) + b))
_M.g:lineTo((ox + 7), ((ty - 30) + b))
_M.g:lineTo(ox, ((ty - 20) + b))
fill(_M.g)
end
_M.g:restore()
end
_M.ends = function(L, vw)
local w0, w1
w0 = _M.shade(_M.th.wall[0], (-0.55))
w1 = _M.shade(_M.th.wall[0], 0.3)
do
local _t267, _t268 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t268 < _t267.n do
local s
s = _t267[_t268]
_t268 = _t268 + 1
repeat
do
local x, a, w_, sh
x = (LT(s, 0) and 0 or _M.run.len)
do
local _t269
if LT(s, 0) then
_t269 = LT(0, L)
else
_t269 = LT((L + vw), _M.run.len)
end
if _t269 then
do break end
end
end
a = (LT(s, 0) and (L - 40) or x)
w_ = (LT(s, 0) and (x - a) or (((L + vw) + 40) - x))
_M.g.fillStyle = w0
_M.g:fillRect(a, (-1500), w_, 2100)
_M.g.fillStyle = "rgba(0,0,0,.35)"
do
local y
y = (-460)
while true do
if not LT(y, 200) then break end
do
_M.g:fillRect(a, y, w_, 2)
end
y = (y + 40)
end
end
_M.g.fillStyle = w1
_M.g:fillRect((LT(s, 0) and (x - 7) or x), (-1500), 7, 1500)
sh = _M.g:createLinearGradient(x, 0, (x - (s * 60)), 0)
sh:addColorStop(0, "rgba(4,2,8,.6)")
sh:addColorStop(1, "rgba(4,2,8,0)")
_M.g.fillStyle = sh
do
local _t270
if LT(s, 0) then
_t270 = x
else
_t270 = (x - 60)
end
_M.g:fillRect(_t270, (-1500), 60, 1500)
end
end
until true
end
end
end
_M.omen = function()
local a, q
a = _M.run.room.amb
if (((not T(a)) or (not T(a.on))) or (not LT(0, a.t))) then
do return end
end
q = (1 - (a.t / a.t0))
do
local _t271, _t272 = ITER(a.pts), 0
while _t272 < _t271.n do
local s
s = _t271[_t272]
_t272 = _t272 + 1
do
_M.g.strokeStyle = ("rgba(255,70,50," .. S((0.4 + (0.6 * q))) .. ")")
_M.g.fillStyle = ("rgba(255,60,40," .. S((0.12 + (0.2 * q))) .. ")")
_M.g.lineWidth = 2.5
_M.g:beginPath()
_M.g:ellipse(s.x, 0, (34 * (1.5 - (q * 0.6))), 8, 0, 0, _M.TAU)
fill(_M.g)
_M.g:stroke()
_M.g.fillStyle = "#ff5a3c"
_M.g.font = (S((20 + (10 * q))) .. "px \"Black Han Sans\", sans-serif")
_M.g.textAlign = "center"
_M.g:fillText("!", s.x, ((-26) - (Msin((_M.time * 20)) * 3)))
if (Mrandom() < 0.5) then
_M.P((s.x + _M.rnd((-16), 16)), (-_M.rnd(180, 260)), OBJ({c = "#a89a8c", vx = 0, vy = _M.rnd(60, 160), g = 500, r = _M.rnd(1.5, 3.5), life = 0.7}, _K[7]))
end
end
end
end
end
_M.exit = function(x)
local lock
if (x.kind == "door") then
do
return _M.door(x)
end
end
do
local _t273 = ((x.kind == "end") and _M.run.boss)
if T(_t273) then
_t273 = (not T(_M.run.boss.dead))
end
lock = _t273
end
_M.g:save()
_M.g:translate(x.x, 0)
_M.g.fillStyle = "#14202a"
_M.g:fillRect((-25), (-86), 50, 86)
_M.g.fillStyle = (T(lock) and "#4a3a40" or "#2e9e6a")
_M.g:fillRect((-21), (-82), 42, 82)
if (not T(lock)) then
local l
l = _M.g:createLinearGradient(0, (-82), 0, 0)
l:addColorStop(0, "rgba(180,255,215,.55)")
l:addColorStop(1, "rgba(180,255,215,.1)")
_M.g.fillStyle = l
_M.g:fillRect((-21), (-82), 42, 82)
end
_M.g.fillStyle = (T(lock) and "#6a5a60" or "#39e08c")
_M.g:fillRect((-27), (-106), 54, 17)
_M.g.fillStyle = "#08130e"
_M.g.font = "12px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g:fillText((T(lock) and "잠김" or "비상구"), 0, (-93))
_M.g:restore()
if (_M.run.nearExit == x) then
local b
b = (Msin((_M.time * 6)) * 2)
_M.g.fillStyle = "#39e08c"
_M.g:beginPath()
_M.g:moveTo((x.x - 7), ((-124) + b))
_M.g:lineTo((x.x + 7), ((-124) + b))
_M.g:lineTo(x.x, ((-114) + b))
fill(_M.g)
end
end
_M.cloud = function(c)
local a
a = Mmin(1, c.t)
_M.g:save()
if T(c.gas) then
_M.g.fillStyle = ("rgba(255,60,40," .. S((0.3 * a)) .. ")")
_M.g:fillRect((c.x - c.r), (-5), (c.r * 2), 7)
do
local i
i = 0
while true do
if not LT(i, 11) then break end
do
local x
x = (((c.x - c.r) + 10) + MOD((i * 47), ((c.r * 2) - 20)))
_M.g.globalAlpha = (0.3 * a)
_M.g.fillStyle = (TN(MOD(i, 2)) and "#f2ecd8" or "#c9c3ae")
_M.g:beginPath()
_M.g:arc((x + (Msin(((_M.time * 1.3) + i)) * 6)), (((-14) - MOD((i * 17), 44)) - (Msin(((_M.time * 1.7) + i)) * 5)), (19 + (MOD(i, 3) * 4)), 0, _M.TAU)
fill(_M.g)
end
i = i + 1
end
end
_M.g.globalAlpha = 1
else
if T(c.fire) then
do
local i
i = 0
while true do
if not LT(i, (c.r / 6)) then break end
do
local x, h
x = ((c.x - c.r) + MOD(((i * 12.7) + 5), (c.r * 2)))
h = ((16 + (22 * Mabs(Msin(((_M.time * 7) + (i * 2.1)))))) * a)
_M.g.fillStyle = (TN(MOD(i, 2)) and "rgba(255,120,40,.75)" or "rgba(255,205,90,.75)")
_M.g:beginPath()
_M.g:moveTo((x - 7), c.y)
_M.g:quadraticCurveTo((x - 6), (c.y - (h * 0.6)), (x + (Msin(((_M.time * 9) + i)) * 4)), (c.y - h))
_M.g:quadraticCurveTo((x + 6), (c.y - (h * 0.5)), (x + 7), c.y)
fill(_M.g)
end
i = i + 1
end
end
else
_M.g.fillStyle = c.color
_M.g.globalAlpha = (0.5 * a)
_M.g:beginPath()
_M.g:ellipse(c.x, c.y, c.r, 7, 0, 0, _M.TAU)
fill(_M.g)
if T(c.own) then
do
local i
i = 0
while true do
if not LT(i, (c.r / 11)) then break end
do
local x
_M.g.globalAlpha = (0.2 * a)
x = ((c.x - c.r) + MOD((i * 37), (c.r * 2)))
_M.g:beginPath()
_M.g:arc(x, ((c.y - 16) - (14 * Msin(((_M.time * 1.6) + (i * 1.7))))), 20, 0, _M.TAU)
fill(_M.g)
end
i = i + 1
end
end
end
end
end
_M.g:restore()
end
_M.turret = function(t)
_M.g:save()
_M.g:translate(t.x, t.y)
_M.g.strokeStyle = "#8a929b"
_M.g.lineWidth = 4
_M.g:beginPath()
_M.g:moveTo((-12), 0)
_M.g:lineTo(0, (-20))
_M.g:lineTo(12, 0)
_M.g:stroke()
_M.g:scale(t.dir, 1)
_M.g.fillStyle = "#e0a83a"
_M.g:fillRect((-10), (-36), 20, 16)
_M.g.fillStyle = "#2a2e35"
_M.g:fillRect(8, (-32), 17, 6)
_M.g:restore()
end
_M.dropPic = function(d)
local gear, sl, lk, key, n, c, x, col
gear = (d.kind == "gear")
do
local _t274
if gear then
_t274 = d.g.slot
else
_t274 = ""
end
sl = _t274
end
do
local _t276
if (sl == "melee") then
_t276 = _M.D.MELEE[d.g.base].look
else
local _t275
if (sl == "gun") then
_t275 = _M.D.GUN[d.g.base].look
else
_t275 = ""
end
_t276 = _t275
end
lk = _t276
end
do
local _t278
if gear then
local _t277 = lk
if not T(_t277) then
_t277 = sl
end
_t278 = (_t277 + d.g.rar)
else
_t278 = d.id
end
key = _t278
end
if T(_M.dps[key]) then
do
return _M.dps[key]
end
end
n = (gear and 34 or 20)
c = G_document.createElement("canvas")
c.width = n
c.height = n
x = c:getContext("2d")
do
local _t279
if gear then
_t279 = _M.D.RARITY[d.g.rar].color
else
_t279 = _M.D.MATS[d.id].color
end
col = _t279
end
x.fillStyle = "#140c1a"
x:fillRect(2, 0, (n - 4), n)
x:fillRect(0, 2, n, (n - 4))
x:fillRect(1, 1, (n - 2), (n - 2))
x.fillStyle = col
x:fillRect(2, 1, (n - 4), (n - 2))
x:fillRect(1, 2, (n - 2), (n - 4))
x.fillStyle = "#2a2036"
x:fillRect(3, 2, (n - 6), (n - 4))
x:fillRect(2, 3, (n - 4), (n - 6))
if T(lk) then
local w_
w_ = G_document.createElement("canvas")
do
w_.clientHeight = 28
local _t280 = w_.clientHeight
w_.clientWidth = _t280
end
_M.V.weaponIcon(w_, lk)
x:drawImage(w_, 0, 0, w_.width, w_.height, 3, 3, (n - 6), (n - 6))
else
local s, o
x:save()
s = ((n - (gear and 10 or 6)) / 46)
o = (gear and 5 or 3)
x:translate(o, o)
x:scale(s, s)
x.fillStyle = (gear and "#fff" or col)
fill(x, (gear and NewPath2D(root.GICON[sl]) or _M.MP(d.id)))
x:restore()
end
do
_M.dps[key] = c
local _t281 = _M.dps[key]
return _t281
end
end
_M.drop = function(d)
local gear, c, n, y, K, X, Y
gear = (d.kind == "gear")
c = _M.dropPic(d)
n = (c.width / _M.S_)
y = (((d.y - (n / 2)) - 5) + Mround((Msin(((_M.time * 4) + (d.x * 0.1))) * 2)))
K = (_M.S_ * _M.dpr)
if gear then
local h, col, w_
h = (46 + (d.g.rar * 30))
col = _M.D.RARITY[d.g.rar].color
w_ = (3 + (d.g.rar * 1.6))
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
_M.g.globalAlpha = (0.42 * (1 - (i / 6)))
_M.g.fillStyle = col
_M.g:fillRect((d.x - w_), (y - (((i + 1) * h) / 6)), (w_ * 2), (h / 6))
end
i = i + 1
end
end
_M.g.globalAlpha = 1
else
_M.g.fillStyle = "rgba(20,8,30,.3)"
_M.g:beginPath()
_M.g:ellipse(d.x, Mmax(d.y, (-1)), 8, 2.4, 0, 0, _M.TAU)
fill(_M.g)
end
X = Mround(((_M.g.a * (d.x - (n / 2))) + _M.g.e))
Y = Mround(((_M.g.d * (y - (n / 2))) + _M.g.f))
_M.g:save()
_M.g:setTransform(1, 0, 0, 1, 0, 0)
_M.g:drawImage(c, X, Y)
_M.g:restore()
end
_M.shot = function(s)
local a
_M.g:save()
_M.g:translate(s.x, s.y)
a = Matan2(s.vy, s.vx)
if ((s.kind == "bullet") or (s.kind == "bolt")) then
_M.g:rotate(a)
if (s.kind == "bolt") then
_M.g.fillStyle = "#d8b98a"
_M.g:fillRect((-14), (-1.5), 18, 3)
else
local k
k = ((s.gun == "k14") and 4.6 or (((s.gun == "deagle") or (s.gun == "ak47")) and 1.7 or (((s.gun == "shotgun") or (s.gun == "benelli")) and 0.7 or 1.2)))
_M.g.fillStyle = "rgba(255,190,80,.55)"
_M.g:fillRect(((-26) * k), (-1.4), (26 * k), 2.8)
_M.g.fillStyle = "#fff6c8"
_M.g:fillRect(((-9) * k), (-1.2), ((9 * k) + 4), 2.4)
end
else
if (s.kind == "nade") then
_M.g:rotate(a)
_M.g.fillStyle = "#22300f"
_M.g:fillRect((-9), (-5), 17, 10)
_M.g.fillStyle = "#7f9a3a"
_M.g:fillRect((-8), (-4), 11, 8)
_M.g.fillStyle = "#e8c25a"
_M.g:fillRect(3, (-4), 5, 8)
else
if ((s.style == "light") or (s.style == "wind")) then
local d
d = (LT(0, s.vx) and 1 or (-1))
_M.g:scale(d, 1)
_M.g.fillStyle = ((s.style == "light") and "rgba(255,226,130,.6)" or "rgba(170,240,230,.6)")
_M.g:beginPath()
_M.g:arc((-16), 0, 38, (-1.05), 1.05)
_M.g:quadraticCurveTo(8, 0, 3, (-33))
fill(_M.g)
_M.g.fillStyle = "#fffdf0"
_M.g:beginPath()
_M.g:arc((-14), 0, 36, (-0.85), 0.85)
_M.g:quadraticCurveTo(12, 0, 9.7, (-27))
fill(_M.g)
else
if (s.kind == "wave") then
local d
_M.g.fillStyle = (T(s.own) and "rgba(255,226,150,.85)" or "rgba(255,100,80,.85)")
d = (LT(0, s.vx) and 1 or (-1))
_M.g:beginPath()
_M.g:moveTo(((-d) * 24), 10)
_M.g:quadraticCurveTo((d * 4), 6, (d * 6), (-26))
_M.g:quadraticCurveTo((d * 24), (-8), (d * 16), 10)
fill(_M.g)
else
if (s.kind == "acid") then
_M.g.fillStyle = "#c3ef58"
_M.g:beginPath()
_M.g:arc(0, 0, s.r, 0, _M.TAU)
fill(_M.g)
_M.g.fillStyle = "#efffc0"
_M.g:beginPath()
_M.g:arc((-2), (-3), 3, 0, _M.TAU)
fill(_M.g)
else
if (s.kind == "junk") then
_M.g:rotate((_M.time * 12))
_M.g.fillStyle = "#e8655a"
_M.g:fillRect((-7), (-9), 14, 18)
_M.g.fillStyle = "#fff"
_M.g:fillRect((-7), (-3), 14, 5)
else
_M.g:rotate((_M.time * 14))
_M.g.fillStyle = ((s.kind == "flask") and "#a4e05a" or "#c7743a")
_M.g:fillRect((-4), (-8), 8, 15)
_M.g.fillStyle = "#ffd36a"
_M.g:fillRect((-2), (-13), 4, 6)
end
end
end
end
end
end
_M.g:restore()
end
_M.foe = function(e)
local air, prone, dw, wind, bit_, hot, flat_
if T(e.hide) then
_M.ripple(e)
do return end
end
if (LT(0, e.hang) and (not T(e.dead))) then
_M.hang(e)
do return end
end
_M.g:save()
_M.g.fillStyle = "rgba(0,0,0,.32)"
_M.g:beginPath()
do
local _t283 = e.x
local _t282
if T(e.plat) then
_t282 = e.plat.y
else
_t282 = 0
end
_M.g:ellipse(_t283, (_t282 + 1), (e.w * 0.8), 4, 0, 0, _M.TAU)
end
fill(_M.g)
_M.g:translate(e.x, e.y)
if T(e.rx) then
if (not (LT(0, _M.run.stop) or LT(0, e.hold))) then
e.rx.t = (e.rx.t + _M.ddt)
else
if LT(e.rx.t, 0.03) then
_M.g:translate(((Msin((_M.time * 95)) * 2.4) * Mmin(1.2, e.rx.p)), 0)
end
end
end
if (T(e.elite) and (not T(e.dead))) then
_M.g.strokeStyle = "#ffb13d"
_M.g.lineWidth = 2.5
_M.g:beginPath()
_M.g:ellipse(0, 0, (e.w * 0.95), 6, 0, 0, _M.TAU)
_M.g:stroke()
end
if (T(e.chaser) and (not T(e.dead))) then
_M.g.strokeStyle = "#ff3a26"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:ellipse(0, 0, e.w, 7, 0, 0, _M.TAU)
_M.g:stroke()
end
if (T(e.tr) and (not T(e.dead))) then
_M.g.strokeStyle = e.trColor
_M.g.lineWidth = 3.5
_M.g:beginPath()
_M.g:ellipse(0, 0, (e.w * 1.25), 9, 0, 0, _M.TAU)
_M.g:stroke()
if (((T(e.tr.hard) and (not LT(0, e.stagger))) and (e.st ~= "rec")) and (not LT(0, e.down))) then
_M.g:save()
_M.g:scale(e.dir, 1)
_M.g.strokeStyle = "#cfe4f8"
_M.g.lineWidth = 4
_M.g:beginPath()
_M.g:arc((-4), ((-e.h) * 0.5), (e.h * 0.5), (-0.75), 0.75)
_M.g:stroke()
_M.g:restore()
end
end
_M.g:save()
do
local _t284 = e.launch
if T(_t284) then
_t284 = (not T(e.ground))
end
local _t285 = _t284
if T(_t285) then
_t285 = (not T(e.dead))
end
local _t286 = _t285
if T(_t286) then
_t286 = (not T(e.boss))
end
air = _t286
end
prone = (((not T(air)) and (not T(e.dead))) and LT(_M.run.t, e.prone))
if T(air) then
if (not T(e.airAt)) then
e.airAt = _M.run.t
end
else
e.airAt = 0
end
dw = function(c)
c:scale(e.dir, 1)
if T(air) then
local b, a
b = (((e.vx * e.dir) > 10) and 1 or (-1))
a = (T(e.spike) and 1.5 or Mmin(1.45, (0.3 + ((_M.run.t - e.airAt) * 3))))
c:translate(0, ((-e.h) * 0.45))
c:rotate((b * a))
c:translate(0, (e.h * 0.45))
else
if T(prone) then
local k
k = Mmin(1, ((e.prone - _M.run.t) * 7))
c:translate(0, ((-7) * k))
c:rotate(((-1.42) * k))
end
end
if LT(0, e.down) then
local k
k = MminV(1, ((1.2 - e.down) * 7), (e.down * 5))
c:translate(0, ((-7) * k))
c:rotate(((-1.35) * k))
end
if T(e.me) then
_M.hero(c, _M.V.mineLook(), OBJ({ph = (e.walkT * 0.055), run = (((Mabs(e.vx) > 12) and T(e.ground)) and 1 or 0), t = _M.time, wep = "crowbar", ready = ((e.st == "wind") and 1 or 0)}, _K[9]))
else
if T(e.boss) then
if LT(0, e.bow) then
local k
k = MminV(1, (e.bow * 3), ((2.6 - e.bow) * 5))
c:rotate((0.34 * k))
end
_M.boss(c, e, _M.time)
else
_M.zombie(c, e, _M.time)
end
end
end
if (e.st == "lurk") then
_M.g.globalAlpha = 0.75
end
wind = (((not T(e.dead)) and (e.st == "wind")) and (not LT(0, e.stagger)))
do
local _t289 = (not T(e.dead))
if _t289 then
local _t288 = _M.time
local _t287 = e.bitAt
if not T(_t287) then
_t287 = (-9)
end
_t289 = ((_t288 - _t287) < 0.4)
end
bit_ = _t289
end
hot = ((not T(e.dead)) and (T(e.now) and "#ffffff" or (T(bit_) and "#ffd23c" or (T(wind) and "#ff3418" or (T(e.open) and "#5cffdc" or (T(e.chaser) and "#ff3a26" or (T(e.elite) and "#ffb13d" or nil)))))))
do
local _t290 = e.dead
if not T(_t290) then
_t290 = LT(0, e.down)
end
local _t291 = _t290
if not T(_t291) then
_t291 = air
end
local _t292 = _t291
if not T(_t292) then
_t292 = prone
end
flat_ = _t292
end
do
local _t303 = _M.g
local _t304 = (_M.S_ * _M.dpr)
local _t305 = (e.h * (T(e.boss) and 1.42 or (T(flat_) and 1.25 or 0.95)))
local _t306 = (e.h * (T(e.boss) and 1.95 or 1.5))
local _t307 = dw
local _t295 = (T(e.boss) and 0.42 or 0)
local _t296 = OR(hot, "#08050d")
local _t297 = (T(hot) and ((T(e.now) or T(bit_)) and 3.8 or (T(wind) and 3.6 or 3)) or (T(e.boss) and 2.3 or 1.8))
local _t298 = _M.th.rim
local _t299 = (T(e.boss) and 2.6 or 2)
local _t300 = _M.th.sh
local _t301 = (T(e.dead) and 0 or (Mmax(0, (e.flash - 0.07)) * 13))
local _t302 = e.id
local _t294 = (((((S((e.dir + e.st)) .. (T(air) and ("A" .. S(I0((_M.run.t * 30)))) or (T(prone) and ("P" .. S(I0(((e.prone - _M.run.t) * 30)))) or ""))) .. (T(bit_) and "b" or "")) .. (T(e.now) and "n" or "")) .. S(((T(wind) and ((e.tot - e.t) < 0.14)) and I0((e.t * 60)) or ""))) .. (T(e.dead) and "x" or ""))
local _t293
if (T(e.rx) and LT(e.rx.t, 0.08)) then
_t293 = e.rx.n
else
_t293 = ""
end
_M.K2.sprite(_t303, _t304, _t305, _t306, 16, _t307, OBJ({gr = _t295, ink = _t296, ink2 = "#08050d", r = _t297, rim = _t298, rx = _t299, sh = _t300, flash = _t301, id = _t302, tag = (_t294 .. S(_t293)), every = ((T(e.dead) and LT(0.5, e.deadT)) and 8 or 0)}, _K[24]))
end
_M.g:restore()
if T(_M.run:isGrog(e)) then
local y
y = (((-e.h) - 30) - (Mabs(Msin((_M.time * 7))) * 4))
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local a
a = ((_M.time * 5) + ((i * _M.TAU) / 3))
_M.g.fillStyle = ((Msin(a) > 0) and "#ffe45c" or "#b98f1c")
_M.g:fillRect(((Mcos(a) * 15) - 2.5), ((((-e.h) - 6) + (Msin(a) * 4)) - 2.5), 5, 5)
end
i = i + 1
end
end
_M.g.font = "17px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g.lineWidth = 4
_M.g.strokeStyle = "rgba(15,8,18,.9)"
_M.g:strokeText("처형", 0, y)
_M.g.fillStyle = ((Msin((_M.time * 16)) > 0) and "#ffffff" or "#ff4f5f")
_M.g:fillText("처형", 0, y)
end
if ((LT(_M.run.t, e.rush) and (not T(e.dead))) and (Mabs(e.vx) > 40)) then
_M.g.fillStyle = "rgba(255,90,60,.55)"
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
_M.g:fillRect((((-e.dir) * (16 + (i * 10))) - 8), ((-14) - (i * 15)), 16, 2.5)
end
i = i + 1
end
end
end
if (T(e.open) and (not T(e.dead))) then
_M.g.globalCompositeOperation = "lighter"
_M.g.globalAlpha = (0.5 + (0.2 * Msin((_M.time * 16))))
_M.g:drawImage(_M.K2.glow("#2fdcb8"), ((-e.h) * 0.8), ((-e.h) * 1.25), (e.h * 1.6), (e.h * 1.5))
_M.g.globalCompositeOperation = "source-over"
_M.g.globalAlpha = 1
_M.g.font = "21px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g.lineWidth = 4
_M.g.strokeStyle = "rgba(15,8,18,.85)"
_M.g:strokeText("빈틈", ((-_M.run.pl.dir) * 16), ((-e.h) - 24))
_M.g.fillStyle = "#7dffe0"
_M.g:fillText("빈틈", ((-_M.run.pl.dir) * 16), ((-e.h) - 24))
end
if (not T(e.dead)) then
local nm
if LT(0, e.burn) then
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
_M.g.fillStyle = (TN(MOD(i, 2)) and "rgba(255,190,80,.8)" or "rgba(255,110,40,.8)")
_M.g:beginPath()
_M.g:arc(((-10) + (i * 7)), ((-e.h) * (0.3 + MOD(((_M.time * 1.4) + (i * 0.3)), 0.7))), 4.5, 0, _M.TAU)
fill(_M.g)
end
i = i + 1
end
end
end
if ((T(e.boss) and (e.st == "act")) and (e.atk == "leap")) then
local lx
lx = (e.vx * Mmax(0, (e.t - 0.02)))
_M.g.strokeStyle = "rgba(255,60,40,.85)"
_M.g.fillStyle = "rgba(255,60,40,.25)"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:ellipse(lx, (-e.y), 105, 11, 0, 0, _M.TAU)
fill(_M.g)
_M.g:stroke()
end
if (e.st == "wind") then
local q, rr2
q = (1 - (e.t / e.tot))
do
local _t308
if T(e.boss) then
_t308 = OR((OBJ({swipe = 96, slam = 105, charge = 330, leap = 0, needle = 170}, _K[25]))[e.atk], 0)
else
_t308 = ((T(e.b.ranged) or T(e.b.scream)) and 0 or (e.b.range + 16))
end
rr2 = _t308
end
if T(rr2) then
_M.g.fillStyle = ("rgba(255,60,40," .. S((0.1 + (q * 0.22))) .. ")")
if (e.atk == "slam") then
_M.g:fillRect((-rr2), (-5), (rr2 * 2), 7)
else
_M.g:fillRect((LT(0, e.dir) and 0 or (-rr2)), (-5), rr2, 7)
end
end
end
if LT(0, e.tox) then
local up
up = (e.h + ((e.st == "wind") and 40 or 18))
do
local i
i = 0
while true do
if not LT(i, e.tox) then break end
do
_M.g.fillStyle = (LE(3, e.tox) and "#b8f04a" or "#86b83a")
_M.g.strokeStyle = "rgba(15,20,8,.9)"
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:arc(((i - ((e.tox - 1) / 2)) * 9), (-up), 3.6, 0, _M.TAU)
_M.g:stroke()
fill(_M.g)
end
i = i + 1
end
end
if ((_M.run.tw.id == "train") and LE(3, e.tox)) then
_M.g.fillStyle = "#b8f04a"
_M.g:fillRect(((e.dir * 8) - 3), ((-e.h) + (T(e.boss) and 14 or 5)), 7, 4)
end
end
if ((not T(e.boss)) and (LT(e.hp, e.max) or T(e.elite))) then
local w_
w_ = (T(e.elite) and 44 or 32)
_M.g.fillStyle = "rgba(10,5,12,.7)"
_M.g:fillRect(((-w_) / 2), ((-e.h) - 9), w_, 4.5)
_M.g.fillStyle = (T(e.elite) and "#ffb13d" or "#e8505b")
_M.g:fillRect(((-w_) / 2), ((-e.h) - 9), (w_ * Mmax(0, (e.hp / e.max))), 4.5)
end
if T(e.tag) then
_M.g.font = "14px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g.lineWidth = 3
_M.g.strokeStyle = "rgba(15,8,18,.85)"
_M.g:strokeText(e.tag, 0, ((-e.h) - 14))
_M.g.fillStyle = "#ffd45e"
_M.g:fillText(e.tag, 0, ((-e.h) - 14))
end
if LT(0, e.hab) then
local tq, w_, yy
tq = OR(e.hs, "")
_M.g.font = "13px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
w_ = (_M.g:measureText(tq).width + 12)
yy = (((-e.h) - 34) - (MOD(e.id, 2) * 17))
_M.g.fillStyle = "rgba(12,8,18,.85)"
_M.g:fillRect(((-w_) / 2), yy, w_, 17)
_M.g.fillStyle = "#ffe08a"
_M.g:fillText(tq, 0, (yy + 13))
end
nm = (T(e.cap) and ("길목 대장 " .. S(e.cap)) or (T(e.me) and "쓰러졌던 나" or (T(e.tag) and "" or (T(e.chaser) and "추격자" or e.trName))))
if (T(nm) and (not LT(0, e.charm))) then
local y
_M.g.font = "14px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g.lineWidth = 3
_M.g.strokeStyle = "rgba(15,8,18,.85)"
y = ((-e.h) - ((e.st == "wind") and 40 or 14))
_M.g:strokeText(nm, 0, y)
_M.g.fillStyle = (T(e.cap) and "#ffcf4a" or (T(e.me) and "#a8ff8a" or (T(e.chaser) and "#ff6a55" or e.trColor)))
_M.g:fillText(nm, 0, y)
end
if LT(0, e.charm) then
_M.g.fillStyle = "#8fffb0"
_M.g.font = "12px \"Black Han Sans\""
_M.g.textAlign = "center"
_M.g:fillText("아군", 0, ((-e.h) - 14))
end
end
_M.g:restore()
end
_M.ripple = function(e)
_M.g:save()
_M.g:translate(e.x, (((-_M.run.rule.h) * OR(_M.run.rs.w, 0.2)) * 0.9))
_M.g.strokeStyle = "rgba(220,250,255,.85)"
_M.g.lineWidth = 2.5
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local q
q = MOD(((_M.time * 1.3) + (i / 3)), 1)
_M.g.globalAlpha = (1 - q)
_M.g:beginPath()
_M.g:ellipse(0, 0, (14 + (q * 46)), (3 + (q * 6)), 0, 0, _M.TAU)
_M.g:stroke()
end
i = i + 1
end
end
_M.g.globalAlpha = 1
_M.g.fillStyle = "#ffb45a"
_M.g:beginPath()
_M.g:arc(0, 5, (5 + Msin((_M.time * 9))), 0, _M.TAU)
fill(_M.g)
_M.g:restore()
end
_M.hang = function(e)
local q, up
q = ((e.hang == 2) and (1 - (e.t / _M.D.HANG.warn)) or 0)
_M.g:save()
_M.g:translate(e.x, 0)
_M.g.fillStyle = ((e.hang == 2) and ("rgba(255,50,40," .. S((0.35 + (0.4 * q))) .. ")") or "rgba(0,0,0,.42)")
_M.g:beginPath()
_M.g:ellipse(0, (-1), ((e.hang == 2) and (15 + (q * 17)) or 13), (5 + (q * 3)), 0, 0, _M.TAU)
fill(_M.g)
if (e.hang == 2) then
_M.g.strokeStyle = "#ff5a40"
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:ellipse(0, (-1), (44 - (q * 12)), 9, 0, 0, _M.TAU)
_M.g:stroke()
end
if LT(e.hang, 3) then
_M.g.strokeStyle = "#15181c"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:moveTo((-3), (-900))
_M.g:lineTo((-3), (e.y - 54))
_M.g:moveTo(5, (-900))
_M.g:lineTo(5, (e.y - 50))
_M.g:stroke()
end
_M.g:translate((LT(0.4, q) and (Msin((_M.time * 60)) * 1.6) or 0), e.y)
up = LT(e.hang, 3)
_M.K2.sprite(_M.g, (_M.S_ * _M.dpr), 86, 96, 16, function(c)
c:scale(e.dir, 1)
if up then
c:translate(0, (-62))
c:scale(1, (-1))
end
_M.zombie(c, e, _M.time)
end, OBJ({ink = ((e.hang == 2) and "#ff4a30" or "#08050d"), r = ((e.hang == 2) and 3 or 1.8), rim = _M.th.rim, rx = 2, sh = _M.th.sh, id = ("hg" .. S(e.id)), tag = ((S(e.dir) .. ":") .. S(e.hang)), every = 3}, _K[11]))
_M.g:restore()
if LT(e.hp, e.max) then
_M.g.fillStyle = "#e8505b"
_M.g:fillRect((e.x - 16), (e.y - 74), ((32 * e.hp) / e.max), 4)
end
end
_M.water = function(L, vw)
local w_, y, q
w_ = OR(_M.run.rs.w, 0)
if ((_M.run.rule.id ~= "flood") or LT(w_, 0.02)) then
do return end
end
y = ((-_M.run.rule.h) * w_)
q = _M.g:createLinearGradient(0, y, 0, 60)
q:addColorStop(0, "rgba(70,170,190,.5)")
q:addColorStop(0.5, "rgba(24,84,104,.62)")
q:addColorStop(1, "rgba(8,34,48,.8)")
_M.g.fillStyle = q
_M.g:beginPath()
_M.g:moveTo((L - 20), 460)
do
local x
x = (L - 20)
while true do
if not LE(x, ((L + vw) + 30)) then break end
do
_M.g:lineTo(x, ((y + ((Msin(((x * 0.03) + (_M.time * 2.4))) * 2.4) * w_)) + ((Msin(((x * 0.011) - (_M.time * 1.7))) * 1.8) * w_)))
end
x = (x + 16)
end
end
_M.g:lineTo(((L + vw) + 30), 460)
fill(_M.g)
_M.g.strokeStyle = "rgba(225,250,255,.7)"
_M.g.lineWidth = 1.8
_M.g:beginPath()
do
local x
x = (L - 20)
while true do
if not LE(x, ((L + vw) + 30)) then break end
do
_M.g:lineTo(x, ((y + ((Msin(((x * 0.03) + (_M.time * 2.4))) * 2.4) * w_)) + ((Msin(((x * 0.011) - (_M.time * 1.7))) * 1.8) * w_)))
end
x = (x + 16)
end
end
_M.g:stroke()
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
local x
x = (L + MOD(((i * 173) + (_M.time * (14 + (i * 3)))), (vw + 40)))
_M.g.fillStyle = "rgba(230,250,255,.35)"
_M.g:fillRect(x, ((y + 9) + MOD((i * 13), 26)), (22 + (MOD(i, 3) * 12)), 1.8)
end
i = i + 1
end
end
end
_M.classD = function(q)
local B, lost, k
B = function(c, x, y, w_, h)
_M.g.fillStyle = c
_M.g:fillRect(x, y, w_, h)
end
lost = (q.st == 3)
k = (q.hp / q.max)
_M.g:save()
_M.g:translate((q.x + (LT(0, q.wob) and (Msin((_M.time * 70)) * 2.5) or 0)), 0)
if (not lost) then
_M.g.globalCompositeOperation = "lighter"
_M.g.globalAlpha = 0.34
_M.g:drawImage(_M.K2.glow("rgb(255,214,120)"), (-76), (-132), 152, 152)
_M.g.globalAlpha = 1
_M.g.globalCompositeOperation = "source-over"
end
B("#2a1a10", (-36), (-112), 72, 112)
B((lost and "#1a0e0a" or "#8a5a34"), (-32), (-108), 64, 108)
if (not lost) then
B("#a8744a", (-29), (-105), 58, 50)
B("#ffe2a0", (-23), (-99), 46, 36)
_M.g.fillStyle = "rgba(70,36,20,.85)"
do
local _t309, _t310 = ITER(ARR({[0] = ARR({[0] = (-10), (6)}, 2), (ARR({[0] = 8, (5)}, 2))}, 2)), 0
while _t310 < _t309.n do
local x, r
local _t311 = _t309[_t310]
x = _t311[0]
r = _t311[1]
_t310 = _t310 + 1
do
local y
y = ((-70) + (Msin(((_M.time * 2) + x)) * 1.5))
_M.g:beginPath()
_M.g:arc(x, y, r, 0, _M.TAU)
fill(_M.g)
_M.g:fillRect((x - r), (y + 3), (r * 2), 9)
end
end
end
B("#8a5a34", (-23), (-82), 46, 3)
B("#8a5a34", (-1.5), (-99), 3, 36)
B("#c8b088", (-34), (-48), 68, 9)
if (k < 0.75) then
_M.g.strokeStyle = "#3a2010"
_M.g.lineWidth = 2.5
_M.g:beginPath()
_M.g:moveTo((-26), (-30))
_M.g:lineTo((-6), (-22))
_M.g:lineTo(4, (-36))
if (k < 0.45) then
_M.g:moveTo(26, (-90))
_M.g:lineTo(8, (-60))
_M.g:lineTo(20, (-14))
end
_M.g:stroke()
end
end
B("#fff", (-26), (-128), 52, 14)
_M.g.font = "11px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
_M.g.fillStyle = (lost and "#b5342a" or "#2f6a4a")
_M.g:fillText((lost and "비었음" or "3학년 2반"), 0, (-117))
if (q.st == 1) then
B("#0a0710", (-31), (-140), 62, 7)
B(((k < 0.4) and "#ff5a40" or "#3fe0b8"), (-30), (-139), (60 * Mmax(0, k)), 5)
end
if (q.st == 2) then
_M.g.fillStyle = "#3fe0b8"
_M.g.font = "15px \"Black Han Sans\", sans-serif"
_M.g:fillText("지켰다", 0, (-140))
end
_M.g:restore()
end
_M.valve = function(q)
local on, a
on = (not LT(0, q.cd))
a = (LT(0, q.wob) and (_M.time * 22) or 0)
_M.g:save()
_M.g:translate(q.x, 0)
if on then
_M.g.globalCompositeOperation = "lighter"
_M.g.globalAlpha = (0.32 + (0.16 * Msin((_M.time * 5))))
_M.g:drawImage(_M.K2.glow("rgb(255,150,60)"), (-46), (-100), 92, 92)
_M.g.globalAlpha = 1
_M.g.globalCompositeOperation = "source-over"
end
_M.g.fillStyle = "#1c2226"
_M.g:fillRect((-12), (-46), 24, 46)
_M.g.fillStyle = "#5a686c"
_M.g:fillRect((-10), (-44), 20, 44)
_M.g.fillStyle = "#7d8c90"
_M.g:fillRect((-10), (-44), 5, 44)
_M.g.fillStyle = "#1c2226"
_M.g:fillRect((-17), (-8), 34, 8)
_M.g:translate(0, (-56))
_M.g:rotate(a)
_M.g.strokeStyle = "#1a0c08"
_M.g.lineWidth = 9
_M.g:beginPath()
_M.g:arc(0, 0, 16, 0, _M.TAU)
_M.g:stroke()
_M.g.strokeStyle = (on and "#e0452e" or "#6a4a44")
_M.g.lineWidth = 5
_M.g:beginPath()
_M.g:arc(0, 0, 16, 0, _M.TAU)
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
local b
b = ((k * _M.TAU) / 6)
_M.g:moveTo((Mcos(b) * (-16)), (Msin(b) * (-16)))
_M.g:lineTo((Mcos(b) * 16), (Msin(b) * 16))
end
k = k + 1
end
end
_M.g:stroke()
_M.g.fillStyle = "#ffd9a0"
_M.g:beginPath()
_M.g:arc(0, 0, 4, 0, _M.TAU)
fill(_M.g)
_M.g:restore()
end
_M.callFx = function(e)
local q, s, w_
q = (1 - (e.calling / _M.D.CALL.wind))
_M.g:save()
_M.g:translate(e.x, (e.y - (e.h * 0.8)))
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local r
r = (MOD(((q * 1.6) + (i / 3)), 1) * 90)
_M.g.strokeStyle = ("rgba(255,190,90," .. S((0.8 * (1 - (r / 90)))) .. ")")
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:arc((e.dir * 14), 0, r, 0, _M.TAU)
_M.g:stroke()
end
i = i + 1
end
end
s = (ARR({[0] = "“살려 주세요!”", "“여기예요, 엄마!”", ("“문 좀 열어 줘요!”")}, 3))[MOD(e.id, 3)]
_M.g.font = "14px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
w_ = (_M.g:measureText(s).width + 16)
_M.g.fillStyle = "rgba(12,8,16,.92)"
_M.g:fillRect(((-w_) / 2), (-62), w_, 22)
_M.g.fillStyle = "#ffd890"
_M.g:fillRect(((-w_) / 2), (-62), w_, 2)
_M.g:fillText(s, 0, (-46))
_M.g.fillStyle = "#ff9a3c"
_M.g:fillRect(((-w_) / 2), (-40), (w_ * q), 3)
_M.g:restore()
end
_M.player = function(p)
local C, gh, po, eqk
C = _M.D.CHARS[_M.run.cp.char]
_M.g:save()
_M.g.fillStyle = "rgba(0,0,0,.35)"
_M.g:beginPath()
do
local _t313 = p.x
local _t312
if (T(p.plat) and T(p.ground)) then
_t312 = p.plat.y
else
_t312 = (T(p.ground) and 0 or 0)
end
_M.g:ellipse(_t313, (_t312 + 1), 17, 4, 0, 0, _M.TAU)
end
fill(_M.g)
_M.g:translate(p.x, p.y)
do
local _t314 = p.dash
if not T(_t314) then
_t314 = LT(0, p.dodgeT)
end
local _t315 = _t314
if not T(_t315) then
_t315 = p.dive
end
local _t316 = _t315
if not T(_t316) then
_t316 = p.exe
end
local _t317 = _t316
if not T(_t317) then
_t317 = LT(0, p.lng)
end
local _t318 = _t317
if not T(_t318) then
_t318 = p.chase
end
local _t319 = _t318
if not T(_t319) then
_t319 = _M.run:buffOf("stim")
end
gh = _t319
end
if LT(0, p.stealth) then
_M.g.globalAlpha = 0.35
end
if ((((LT(0, p.inv) and LE(p.dodgeT, 0)) and (not T(p.dash))) and LE(p.hurt, 0)) and (Msin((_M.time * 40)) > 0)) then
_M.g.globalAlpha = 0.55
end
po = _M.pose(p)
eqk = JSON_stringify(_M.run.cp.eq)
if (_M.lookK ~= eqk) then
_M.lookK = eqk
_M.lookV = _M.V.look(_M.run.cp)
end
do
local _t331 = _M.g
local _t332 = (_M.S_ * _M.dpr)
local _t326 = _M.th.rim
local _t327 = replace(_M.th.sh, REGEX("[\\d.]+\\)$", ""), ".42)")
local _t321
if T(gh) then
local _t320 = po.job
if not T(_t320) then
_t320 = C.look.scarf
end
_t321 = OR(_t320, "#ff5136")
else
_t321 = nil
end
local _t328 = _t321
local _t329 = (p.dir * 13)
local _t330 = (LT(0.2, p.hurt) and 0.5 or 0)
local _t325 = (S(p.dir) .. ":")
local _t324
if T(p.dive) then
_t324 = "v"
else
local _t323
if T(p.exe) then
_t323 = ("x" .. S(p.exe.hit))
else
local _t322
if LT(0, p.atkT) then
_t322 = p.combo
else
_t322 = 0
end
_t323 = _t322
end
_t324 = _t323
end
_M.K2.sprite(_t331, _t332, 96, 112, 22, function(c)
c:scale(p.dir, 1)
_M.V.deco = _M.V.decoOf(_M.run.cp)
_M.hero(c, _M.lookV, po)
_M.V.deco = nil
end, OBJ({ink = "#08050d", r = 1.9, rim = _t326, ra = 1, rx = 2.2, sh0 = "rgba(14,8,30,.06)", sh = _t327, ghost = _t328, gdx = _t329, flash = _t330, fc = "#ff4a4a", id = "me", tag = (((_t325 .. S(_t324)) .. (LT(0, p.dodgeT) and "d" or "")) .. (LT(0, p.hurt) and "h" or "")), every = ((((LT(0, p.atkT) or LT(0, p.shootT)) or T(p.dive)) or T(p.exe)) and 1 or 0)}, _K[26]))
end
if (((LT(0, p.atkT) and T(p.step)) and LE(p.step.pose, 5)) and (not T(p.flurry))) then
_M.trail(p, po)
end
if T(p.dive) then
_M.g.globalCompositeOperation = "lighter"
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
_M.g.fillStyle = ("rgba(255,236,200," .. S((0.42 - (i * 0.05))) .. ")")
_M.g:fillRect(((-20) + (i * 8)), ((-150) - MOD((i * 37), 60)), 2.4, (70 + MOD((i * 23), 40)))
end
i = i + 1
end
end
_M.g.globalCompositeOperation = "source-over"
end
_M.g.globalAlpha = 1
_M.g:scale(p.dir, 1)
if LT(0, p.bul) then
local heat, col
heat = Mmin(1, (p.bulStore / (_M.run.st.hp * 0.8)))
col = ("rgb(" .. S(Mround((150 + (105 * heat)))) .. "," .. S(Mround((165 - (20 * heat)))) .. "," .. S(Mround((180 - (120 * heat)))) .. ")")
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local t, x, k
t = ((_M.time * 3) + ((i * _M.TAU) / 3))
x = (Mcos(t) * 32)
k = (0.35 + (0.65 * Mabs(Msin(t))))
_M.g.globalAlpha = ((Msin(t) > 0) and 1 or 0.5)
_M.g.fillStyle = col
_M.g:fillRect((x - (11 * k)), (-60), (22 * k), 54)
_M.g.strokeStyle = "#e9eef2"
_M.g.lineWidth = 2
_M.g:strokeRect((x - (11 * k)), (-60), (22 * k), 54)
_M.g.fillStyle = "#4a525c"
_M.g:fillRect((x - (2 * k)), (-36), (4 * k), 5)
end
i = i + 1
end
end
_M.g.globalAlpha = 1
else
if (LT(0, p.guard) and LT(0, p.halo)) then
_M.g.strokeStyle = ("rgba(255,214,100," .. S((0.7 + (0.3 * Msin((_M.time * 9))))) .. ")")
_M.g.fillStyle = "rgba(255,226,130,.2)"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:ellipse(0, (-32), 27, 40, 0, 0, _M.TAU)
fill(_M.g)
_M.g:stroke()
_M.g:beginPath()
_M.g:ellipse(2, (-80), 15, 4.5, 0, 0, _M.TAU)
_M.g:stroke()
else
if LT(0, p.guard) then
_M.g.fillStyle = "rgba(150,195,225,.8)"
_M.rr(_M.g, 17, (-60), 10, 56, 5)
fill(_M.g)
_M.g.strokeStyle = "#eef5fa"
_M.g.lineWidth = 2
_M.g:stroke()
end
end
end
if LT(0, p.ward) then
_M.g.strokeStyle = "rgba(120,210,255,.7)"
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:arc(0, (-32), 36, (-2.6), (-0.5))
_M.g:stroke()
end
if LT(0, p.acc) then
_M.g.fillStyle = "#ffe14d"
_M.g.globalAlpha = 0.85
_M.g:fillRect(((-8) - (p.acc * 11)), (-3), (p.acc * 11), 3.5)
if LT(2, p.acc) then
_M.g:fillRect(((-8) - (p.acc * 8)), (-10), (p.acc * 8), 2.5)
end
_M.g.globalAlpha = 1
end
if T(_M.run:buffOf("overdrive")) then
_M.g:save()
_M.g:scale(p.dir, 1)
_M.g:translate(0, (-90))
_M.g.strokeStyle = "#ffe14d"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:arc(0, 0, 13, 0, _M.TAU)
_M.g:stroke()
_M.g:beginPath()
_M.g:moveTo(0, 0)
_M.g:lineTo((Mcos((_M.time * 14)) * 10), (Msin((_M.time * 14)) * 10))
_M.g:moveTo(0, 0)
_M.g:lineTo((Mcos((_M.time * 2)) * 7), (Msin((_M.time * 2)) * 7))
_M.g:stroke()
_M.g:restore()
_M.g.strokeStyle = "#ffe14d"
_M.g.lineWidth = 3
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local x
x = ((-20) - (i * 26))
_M.g:beginPath()
_M.g:moveTo(x, (-4))
_M.g:lineTo((x - 7), ((-16) - _M.rnd(0, 8)))
_M.g:lineTo((x + 3), (-14))
_M.g:lineTo((x - 5), ((-30) - _M.rnd(0, 10)))
_M.g:stroke()
end
i = i + 1
end
end
end
if LT(0, p.counter) then
_M.g.strokeStyle = "rgba(143,234,255,.8)"
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:ellipse(0, (-30), 24, 36, 0, 0, _M.TAU)
_M.g:stroke()
end
_M.g:restore()
end
_M.trail = function(p, po)
local q, w_, k, stab, q0, n, al, tint, D1, A, B
q = (1 - (p.atkT / p.atkDur))
w_ = po.wep
k = po.atk.c
stab = (((k == 4) or (k == 5)) or ((k == 3) and (w_ == "knife")))
if ((q < 0.28) or (q > 0.62)) then
do return end
end
q0 = Mmax(0.25, (q - 0.13))
n = 12
al = ((q > 0.46) and (1 - ((q - 0.46) / 0.16)) or 1)
do
local _t335
if LT(0.2, _M.run.st.burn) then
_t335 = "255,140,60"
else
local _t334
if LT(0.2, _M.run.st.shock) then
_t334 = "130,215,255"
else
local _t333
if T(po.job) then
_t333 = _M.hx(po.job)
else
_t333 = "255,236,214"
end
_t334 = _t333
end
_t335 = _t334
end
tint = _t335
end
D1 = OR(_M.TIP[w_], 36)
A = ARR({}, 0)
B = ARR({}, 0)
do
local i
i = 0
while true do
if not LE(i, n) then break end
do
local t
t = (q0 + (((Mmin(q, 0.52) - q0) * i) / n))
if LT(t, q0) then
do break end
end
push(A, _M.sweep(w_, k, t, (D1 * 1.05)))
push(B, _M.sweep(w_, k, t, (D1 * (T(stab) and 0.86 or 0.45))))
end
i = i + 1
end
end
if (LEN(A) < 3) then
do return end
end
_M.g:save()
_M.g:scale(p.dir, 1)
_M.g.globalCompositeOperation = "lighter"
do
local i
i = 1
while true do
if not LT(i, LEN(A)) then break end
do
local f, a
f = (i / LEN(A))
a = ((al * f) * f)
_M.g.fillStyle = ("rgba(" .. S(tint) .. "," .. S((a * 0.55)) .. ")")
_M.g:beginPath()
_M.g:moveTo(UNPACK(A[(i - 1)]))
_M.g:lineTo(UNPACK(A[i]))
_M.g:lineTo(UNPACK(B[i]))
_M.g:lineTo(UNPACK(B[(i - 1)]))
fill(_M.g)
_M.g.strokeStyle = ("rgba(255,255,255," .. S((a * 0.9)) .. ")")
_M.g.lineWidth = (0.6 + (f * 2))
_M.g:beginPath()
_M.g:moveTo(UNPACK(A[(i - 1)]))
_M.g:lineTo(UNPACK(A[i]))
_M.g:stroke()
end
i = i + 1
end
end
_M.g:restore()
end
_M.pose = function(p)
if LT(0, p.atkT) then
p.lastAtk = _M.run.t
end
do
local _t353 = (p.walkT * 0.062)
local _t354 = (T(p.ground) and Mmin(1, (Mabs(p.vx) / 150)) or 0)
local _t355 = (not T(p.ground))
local _t336 = _M.run.cp.jobs[0]
if T(_t336) then
_t336 = _M.D.JOBS[_M.run.cp.jobs[0]].color
end
local _t356 = _t336
local _t337 = _M.run.cp.jobs[1]
if T(_t337) then
_t337 = _M.D.JOBS[_M.run.cp.jobs[1]].color
end
local _t357 = _t337
local _t346
if T(p.dive) then
_t346 = OBJ({c = 3, q = 0.3}, _K[10])
else
local _t345
if T(p.exe) then
_t345 = OBJ({c = 3, q = (T(p.exe.hit) and Mmin(0.95, (0.44 + ((0.22 - p.exe.t) * 2))) or (0.12 + ((0.46 - p.exe.t) * 0.9)))}, _K[10])
else
local _t340 = LT(0, p.atkLock)
if _t340 then
local _t339 = _M.run.t
local _t338 = _M.diveT
if not T(_t338) then
_t338 = (-9)
end
_t340 = ((_t339 - _t338) < 0.2)
end
local _t344
if _t340 then
_t344 = OBJ({c = 3, q = 0.52}, _K[10])
else
local _t343
if LT(0, p.atkT) then
local _t342
if T(p.up) then
_t342 = 2
else
local _t341
if T(p.step) then
_t341 = p.step.pose
else
_t341 = p.combo
end
_t342 = _t341
end
_t343 = OBJ({c = _t342, q = (1 - (p.atkT / p.atkDur))}, _K[10])
else
_t343 = (T(p.flurry) and OBJ({c = (1 + MOD(p.flurry.n, 2)), q = 0.5}, _K[10]) or (LT(0, p.cast) and OBJ({c = 3, q = (1 - (p.cast / 0.3))}, _K[10]) or nil))
end
_t344 = _t343
end
_t345 = _t344
end
_t346 = _t345
end
local _t358 = _t346
local _t359 = (LT(0, p.dodgeT) and (p.dodgeT / 0.34) or 0)
local _t360 = LT(0, p.use)
local _t361 = (not (not T(p.search)))
local _t347
if ((LT(0, p.gunCd) and T(_M.run.gun)) and LE(p.atkT, 0)) then
_t347 = _M.D.GUN[_M.run.gun.base].look
else
_t347 = nil
end
local _t362 = _t347
local _t363 = LT(0, p.hurt)
local _t364 = (LT(0, p.shootT) and Mmin(1, (p.shootT / 0.16)) or 0)
local _t352 = some(_M.run.foes, function(e)
local _t348 = ((not T(e.dead)) and e.aware)
if T(_t348) then
_t348 = (not LT(0, e.charm))
end
local _t349 = _t348
if T(_t349) then
_t349 = (Mabs((e.x - p.x)) < 300)
end
return _t349
end)
if not _t352 then
local _t351 = _M.run.t
local _t350 = p.lastAtk
if not T(_t350) then
_t350 = (-9)
end
_t352 = ((_t351 - _t350) < 0.9)
end
return OBJ({ph = _t353, run = _t354, air = _t355, job = _t356, job2 = _t357, atk = _t358, dodge = _t359, use = _t360, search = _t361, gun = _t362, hurt = _t363, rec = _t364, ready = _t352, mem = _M.heroMem, wep = _M.D.MELEE[_M.run.wep.base].look, t = _M.time}, _K[27])
end
end
_M.borrow = function(z, k, d, fn)
local o
o = ARR({[0] = _M.th, _M.zi, _M.tn, _M.S_, _M.dpr, _M.layers, _M.tiles, _M.fgc, _M.tl, _M.sd, _M.rart, (_M.rsign)}, 12)
_M.sd = 0
_M.rart = 0
_M.rsign = nil
_M.tn = _M.D.ZONES[z].theme
_M.th = _M.THEME[_M.tn]
_M.zi = z
_M.S_ = k
_M.dpr = d
_M.layers = OBJ({}, nil)
_M.tiles = OBJ({}, nil)
_M.fgc = nil
do
local _t365, _t366, _t367 = pcall(function()
fn()
end)
if _t365 and _t366 == RET then return _t367 end
if not _t365 then
end
end
end
_M.ash = function(c, w_, h, a)
c.fillStyle = ("rgba(110,92,76," .. S(a) .. ")")
c:fillRect(0, 0, w_, h)
c.globalCompositeOperation = "multiply"
c.fillStyle = "#c4a488"
c:fillRect(0, 0, w_, h)
c.globalCompositeOperation = "source-over"
end
_M.twistFx = function(c, id, q, R, t)
local a
a = (1 - q)
c:save()
if (id == "after") then
c:translate((-26), 0)
_M.arc3(c, R, (-2), 1.2, q, a, 9, ARR({[0] = "225,205,255", "160,100,255", ("90,40,170")}, 3))
else
if (id == "accel") then
c.fillStyle = "#ffe14d"
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
c:fillRect(((-70) - (i * 8)), (32 - (i * 11)), 52, 3.5)
end
i = i + 1
end
end
else
if (id == "cog") then
c:translate((30 + (q * 70)), 0)
c:rotate((q * 14))
c.fillStyle = "#e0b34a"
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
c:rotate((_M.TAU / 8))
c:fillRect((-3), (-14), 6, 7)
end
i = i + 1
end
end
c:beginPath()
c:arc(0, 0, 9, 0, _M.TAU)
fill(c)
else
if (id == "haggle") then
c.font = "24px \"Black Han Sans\", sans-serif"
c.textAlign = "center"
c.lineWidth = 5
c.strokeStyle = "#2a1430"
c:strokeText("×2", 58, ((-42) - (q * 16)))
c.fillStyle = "#ffcf3a"
c:fillText("×2", 58, ((-42) - (q * 16)))
else
if (id == "suture") then
c.fillStyle = "#ffb52e"
c.globalAlpha = a
c:fillRect(38, (-28), 14, 56)
c:fillRect(17, (-7), 56, 14)
else
if (id == "warmth") then
c.strokeStyle = ("rgba(255,214,100," .. S(a) .. ")")
c.fillStyle = ("rgba(255,226,130," .. S((a * 0.25)) .. ")")
c.lineWidth = 4
c:beginPath()
c:ellipse(0, 2, 30, 42, 0, 0, _M.TAU)
fill(c)
c:stroke()
else
if (id == "spread") then
c.strokeStyle = ("rgba(150,230,70," .. S(a) .. ")")
c.lineWidth = 4
do
local _t368, _t369 = ITER(ARR({[0] = 90, (120)}, 2)), 0
while _t369 < _t368.n do
local x
x = _t368[_t369]
_t369 = _t369 + 1
do
c:beginPath()
c:moveTo(46, (-10))
c:quadraticCurveTo(((46 + x) / 2), (-60), x, (-6))
c:stroke()
end
end
end
else
if (id == "train") then
c.fillStyle = "#b8f04a"
c:fillRect(40, (-27), 14, 5)
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
c:beginPath()
c:arc((38 + (i * 9)), (-44), 3.6, 0, _M.TAU)
fill(c)
end
i = i + 1
end
end
else
if (id == "ring") then
c.strokeStyle = ("rgba(200,215,230," .. S(a) .. ")")
c.lineWidth = ((8 * a) + 1)
c:beginPath()
c:ellipse(0, 30, (92 * Msqrt(q)), (22 * Msqrt(q)), 0, 0, _M.TAU)
c:stroke()
c:beginPath()
c:arc(0, 0, (60 * Msqrt(q)), 0, _M.TAU)
c:stroke()
else
if (id == "drag") then
c.strokeStyle = "#aebcf0"
c.lineWidth = 4
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
c:beginPath()
c:ellipse((24 + (i * 12)), 2, 7, 4, (TN(MOD(i, 2)) and 0.3 or (-0.3)), 0, _M.TAU)
c:stroke()
end
i = i + 1
end
end
else
if (id == "crack") then
c.fillStyle = "#c4b8a8"
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local h
h = ((34 * Msin((Mmin(1, (q * 2)) * 1.57))) * (1 - (Mabs((i - 1.5)) * 0.25)))
c:beginPath()
c:moveTo((62 + (i * 15)), 34)
c:lineTo((69 + (i * 15)), (34 - (h * 1.6)))
c:lineTo((78 + (i * 15)), 34)
fill(c)
end
i = i + 1
end
end
else
if (id == "ember") then
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local h
c.fillStyle = (TN(MOD(i, 2)) and "#ff7a2a" or "#ffd05a")
h = (22 + (12 * Msin(((t * 11) + (i * 2)))))
c:beginPath()
c:moveTo((18 + (i * 13)), 34)
c:quadraticCurveTo((24 + (i * 13)), (34 - h), (25 + (i * 13)), (34 - (h * 1.3)))
c:lineTo((33 + (i * 13)), 34)
fill(c)
end
i = i + 1
end
end
end
end
end
end
end
end
end
end
end
end
end
end
c:restore()
end
_M.D = root.GD
_M.E = root.GE
_M.K2 = root.GK
_M.TAU = (math.pi * 2)
_M.THEME = OBJ({alley = OBJ({day = 1, sky = ARR({[0] = "#2f97ea", "#7fd0f8", ("#fff0c4")}, 3), far = "#93c4dc", mid = "#6f9fbe", wall = ARR({[0] = "#d2875c", "#c0694e", ("#e0ad78")}, 3), ground = "#7d7a80", edge = "#f7e9c4", lit = "#ffe9a8", acc = "#0fa88c", acc2 = "#ee4a34", fog = "255,238,196", rim = "#fff6d8", sh = "rgba(52,44,96,.4)", open = true, wx = "leaf"}, _K[28]), mart = OBJ({day = 1, sky = ARR({[0] = "#5fb0e0", "#a8dcf0", ("#eef6e6")}, 3), far = "#a9c6c8", mid = "#88aab0", wall = ARR({[0] = "#ffc93c", "#ffd45a", ("#f8bd30")}, 3), ground = "#d8d2c4", edge = "#ffffff", lit = "#fff8dc", acc = "#e0322a", acc2 = "#1f9a5a", fog = "255,236,170", rim = "#fff6d0", sh = "rgba(110,50,20,.4)", open = false, wx = "dust"}, _K[28]), metro = OBJ({sky = ARR({[0] = "#0a1614", "#122420", ("#1c342c")}, 3), far = "#1c3a32", mid = "#16302a", wall = ARR({[0] = "#1f4a3e", "#1a4236", ("#235446")}, 3), ground = "#3a4640", edge = "#ffd21f", lit = "#d8ffe8", acc = "#1fc46e", acc2 = "#ffd21f", fog = "120,220,170", rim = "#c8ffe0", sh = "rgba(4,24,22,.55)", open = false, wx = "dust"}, _K[29]), hospital = OBJ({day = 1, sky = ARR({[0] = "#6db4e2", "#b5def0", ("#f2f6f2")}, 3), far = "#b2cddb", mid = "#93b3c6", wall = ARR({[0] = "#dff6f6", "#e8fafa", ("#d2f0f0")}, 3), ground = "#a9dcdc", edge = "#ffffff", lit = "#ffffff", acc = "#ff3b52", acc2 = "#10b5a4", fog = "225,255,252", rim = "#ffffff", sh = "rgba(20,96,110,.38)", open = false, wx = "dust"}, _K[28]), police = OBJ({day = 1, sky = ARR({[0] = "#7f97b4", "#aebfd0", ("#dfe5e8")}, 3), far = "#93a8c0", mid = "#7389a6", wall = ARR({[0] = "#2c4fa0", "#274894", ("#3358ac")}, 3), ground = "#3a4668", edge = "#ffcf3a", lit = "#cfe0ff", acc = "#2f7bff", acc2 = "#ff3540", fog = "130,165,255", rim = "#dbe8ff", sh = "rgba(10,18,70,.5)", open = false, wx = "dust"}, _K[28]), tower = OBJ({day = 1, sky = ARR({[0] = "#3a2a86", "#e8508a", ("#ffb44a")}, 3), far = "#a04a86", mid = "#6e3470", wall = ARR({[0] = "#d8402f", "#c93828", ("#e24c38")}, 3), ground = "#5c4058", edge = "#ffc060", lit = "#ffd9a0", acc = "#ff3b2e", acc2 = "#ffd23a", fog = "255,150,110", rim = "#ffd9a8", sh = "rgba(60,14,70,.52)", open = true, wx = "ember"}, _K[28]), span = OBJ({day = 1, sky = ARR({[0] = "#4a5470", "#a07a80", ("#f0b07a")}, 3), far = "#7a7488", mid = "#5e5a70", wall = ARR({[0] = "#8a8078", "#7c726c", ("#988c82")}, 3), ground = "#5e5c60", edge = "#ffd86a", lit = "#ffd9a0", acc = "#d8482e", acc2 = "#ffd23a", fog = "250,180,130", rim = "#ffe0b8", sh = "rgba(40,24,50,.5)", open = true, wx = "ember"}, _K[28]), flats = OBJ({day = 1, sky = ARR({[0] = "#7d8ea2", "#b4bcc0", ("#ecd9b8")}, 3), far = "#96a2ac", mid = "#7c8a96", wall = ARR({[0] = "#d8cbb4", "#cbbda4", ("#e2d6c0")}, 3), ground = "#8a8680", edge = "#f4e8cc", lit = "#ffdf9a", acc = "#3a7a5a", acc2 = "#d8482e", fog = "236,220,190", rim = "#fff0d4", sh = "rgba(50,40,60,.42)", open = true, wx = "dust"}, _K[28]), school = OBJ({day = 1, sky = ARR({[0] = "#86b0c8", "#c4dcdc", ("#f6ecd0")}, 3), far = "#a8c0c4", mid = "#8aa6ac", wall = ARR({[0] = "#e6dcb8", "#dfd3aa", ("#ece4c6")}, 3), ground = "#a8744a", edge = "#fff4d0", lit = "#fff0c0", acc = "#2f8a5a", acc2 = "#e8a02a", fog = "250,236,200", rim = "#fff6dc", sh = "rgba(70,40,20,.4)", open = false, wx = "dust"}, _K[28]), tunnel = OBJ({sky = ARR({[0] = "#0a1216", "#10222a", ("#18343c")}, 3), far = "#1c3a44", mid = "#163038", wall = ARR({[0] = "#4a5a5e", "#435256", ("#536468")}, 3), ground = "#4a5254", edge = "#ff9a2e", lit = "#ffdca0", acc = "#ff8a1e", acc2 = "#38b0c8", fog = "120,190,210", rim = "#ffe0b0", sh = "rgba(4,16,24,.55)", open = false, wx = "dust"}, _K[29]), pier = OBJ({day = 1, sky = ARR({[0] = "#5f8aa6", "#a9c4cc", ("#f0dcc0")}, 3), far = "#8aa6b4", mid = "#6c8a9a", wall = ARR({[0] = "#dfe4e2", "#d2dad8", ("#e8ebe6")}, 3), ground = "#a07a52", edge = "#ffffff", lit = "#ffe9b8", acc = "#1f6fae", acc2 = "#e0452e", fog = "220,232,236", rim = "#fff4e0", sh = "rgba(24,40,60,.42)", open = true, wx = "dust"}, _K[28])}, _K[30])
_M.LOOK = OBJ({store = OBJ({wall = ARR({[0] = "#dbe4d8", "#e6e2cf", ("#cfdcd6")}, 3), ground = "#a8b0a8", open = false, wx = "dust"}, _K[31]), home = OBJ({wall = ARR({[0] = "#d9b48c", "#e0c09a", ("#cfa889")}, 3), ground = "#9a7658", open = false, wx = "dust"}, _K[31]), boiler = OBJ({dim = 1, wall = ARR({[0] = "#8a5a46", "#7c5040", ("#96654c")}, 3), ground = "#5c4238", open = false, wx = "ember"}, _K[32]), office = OBJ({wall = ARR({[0] = "#c3cfd8", "#cfd8de", ("#b6c4d0")}, 3), ground = "#8893a0", open = false, wx = "dust"}, _K[31]), depot = OBJ({wall = ARR({[0] = "#b89c78", "#c4a986", ("#ab8f6c")}, 3), ground = "#857562", open = false, wx = "dust"}, _K[31])}, _K[33])
_M.ZWALL = OBJ({alley = "#d4804e", mart = "#ffc43a", metro = "#1c5a48", hospital = "#c8f2f2", police = "#2c50a6", tower = "#b03a4a", tunnel = "#5a6a6c", pier = "#8fb0c0", span = "#7a6a68", flats = "#b8a488", school = "#c8b070"}, _K[34])
_M.hmC = OBJ({}, nil)
_M.hmN = 0
_M.hexMix = function(a, b, k)
local id
if LE(k, 0) then
do
return a
end
end
if LE(1, k) then
do
return b
end
end
id = ((a + b) + Mround((k * 200)))
if T(_M.hmC[id]) then
do
return _M.hmC[id]
end
end
do
_M.hmN = _M.hmN + 1
local _t370 = _M.hmN
if (_t370 > 3000) then
_M.hmC = OBJ({}, nil)
_M.hmN = 0
end
end
do
_M.hmC[id] = _M.hexMix0(a, b, k)
local _t371 = _M.hmC[id]
return _t371
end
end
_M.hexMix0 = function(a, b, k)
local p, A, B
p = function(h)
return map(ARR({[0] = 1, 3, (5)}, 3), function(i)
return parseInt(slice(h, i, (i + 2)), 16)
end)
end
A = p(a)
B = p(b)
do
return ("#" .. join(map(A, function(v, i)
return padStart(toString(Mround((v + ((B[i] - v) * k))), 16), 2, "0")
end), ""))
end
end
_M.skins = OBJ({}, nil)
_M.themeOf = function(k, z)
local id, L, Z, m
if (k == "roof") then
do
return Object_assign(OBJ({}, nil), _M.THEME[z], OBJ({open = true, zone = z, ground = ((z == "metro") and "#5a6a62" or _M.THEME[z].ground), sky = ((z == "metro") and ARR({[0] = "#4a7a8a", "#9ac4c0", ("#e4ecd0")}, 3) or _M.THEME[z].sky)}, _K[35]))
end
end
if (not T(_M.LOOK[k])) then
do
return _M.THEME[k]
end
end
id = (k + z)
if T(_M.skins[id]) then
do
return _M.skins[id]
end
end
L = _M.LOOK[k]
Z = _M.THEME[z]
m = ((k == "boiler") and 0.42 or 0.56)
do
_M.skins[id] = Object_assign(OBJ({}, nil), Z, L, OBJ({zone = z, day = ((k == "boiler") and 0 or Z.day), wall = map(L.wall, function(c)
return _M.hexMix(c, _M.ZWALL[z], m)
end), ground = _M.hexMix(L.ground, _M.ZWALL[z], 0.34), edge = Z.edge, acc = Z.acc, acc2 = Z.acc2, lit = Z.lit, fog = Z.fog, rim = Z.rim, sky = Z.sky}, _K[36]))
local _t372 = _M.skins[id]
return _t372
end
end
_M.V = OBJ({T = _M.THEME}, _K[37])
_M.W = 0
_M.H = 0
_M.dpr = 1
_M.S_ = 1
_M.port = false
_M.run = nil
_M.th = nil
_M.tiles = OBJ({}, nil)
_M.layers = OBJ({}, nil)
_M.cam = OBJ({x = 0, y = 0}, _K[38])
_M.fx = ARR({}, 0)
_M.parts = ARR({}, 0)
_M.nums = ARR({}, 0)
_M.shake = 0
_M.flashA = 0
_M.flashC = "#fff"
_M.bite = OBJ({t = (-9), d = 1}, _K[39])
_M.time = 0
_M.light = nil
_M.zi = 0
_M.tn = "alley"
_M.tl = nil
_M.decal = ARR({}, 0)
_M.cine = 0
_M.slow = 0
_M.slowN = 0
_M.fgc = nil
_M.nk = 0
do
local _t373 = root.matchMedia
if T(_t373) then
_t373 = root.matchMedia("(prefers-reduced-motion: reduce)").matches
end
_M.reduce_ = _t373
end
_M.V.init = function(c)
_M.cv = c
_M.g = c:getContext("2d")
end
_M.V.sat = 0.92
_M.V.DU = 2
_M.V.dens = function(n)
_M.V.DU = n
_M.cv.du = n
_M.K2.flush()
if T(_M.V.onDens) then
_M.V.onDens(n)
end
end
_M.V.resize = function(w_, h, cl)
local x, q
_M.cv.du = _M.V.DU
_M.coarseLand = (not (not T(cl)))
_M.W = w_
_M.H = h
_M.dpr = Mmin(2, OR(root.devicePixelRatio, 1))
_M.cv.width = (w_ * _M.dpr)
_M.cv.height = (h * _M.dpr)
_M.port = LT(w_, h)
_M.S_ = (1.25 * OR(_M.V.zoomK, 1))
_M.light = G_document.createElement("canvas")
_M.vgn = G_document.createElement("canvas")
_M.vgn.width = _M.cv.width
_M.vgn.height = _M.cv.height
x = _M.vgn:getContext("2d")
x:scale(_M.dpr, _M.dpr)
q = x:createRadialGradient((_M.W / 2), (_M.H * 0.55), (Mmin(_M.W, _M.H) * 0.45), (_M.W / 2), (_M.H * 0.55), (Mmax(_M.W, _M.H) * 0.78))
q:addColorStop(0, "rgba(10,4,16,0)")
q:addColorStop(1, "rgba(6,2,12,.78)")
x.fillStyle = q
x:fillRect(0, 0, _M.W, _M.H)
end
_M.V.setRun = function(r)
_M.run = r
_M.zi = r.zi
_M.cine = 0
_M.lookK = nil
_M.K2.flush()
_M.shelf = ARR({}, 0)
_M.cam.y = 0
_M.V.room(nil)
_M.trans = nil
end
_M.shelf = ARR({}, 0)
_M.trans = nil
_M.sd = 0
_M.rart = 0
_M.rsign = nil
_M.V.room = function(dir)
local q, o
q = _M.run.room
_M.S_ = (((q.kind == "boss") and 1.1 or 1.25) * OR(_M.V.zoomK, 1))
_M.light = G_document.createElement("canvas")
_M.tn = q.look
_M.th = _M.themeOf(_M.tn, _M.run.z.theme)
_M.sd = q.seed
_M.rart = OR(q.art, 0)
_M.rsign = q.sign
o = find(_M.shelf, function(a)
return (a.id == q.id)
end)
if T(o) then
_M.shelf = concat(filter(_M.shelf, function(a)
return (a ~= o)
end), o)
_M.tiles = o.tiles
_M.layers = o.layers
_M.decal = o.decal
else
_M.tiles = OBJ({}, nil)
_M.layers = OBJ({}, nil)
_M.decal = ARR({}, 0)
push(_M.shelf, OBJ({id = q.id, tiles = _M.tiles, layers = _M.layers, decal = _M.decal}, _K[40]))
if (LEN(_M.shelf) > 4) then
shift(_M.shelf)
end
end
_M.fgc = nil
_M.fx = ARR({}, 0)
_M.parts = ARR({}, 0)
_M.nums = ARR({}, 0)
_M.shake = 0
_M.prep = 0
_M.cam.x = _M.run.pl.x
_M.trans = OBJ({t = 0, d = dir}, _K[39])
end
_M.rnd = function(a, b)
return (a + (Mrandom() * (b - a)))
end
_M.shC = OBJ({}, nil)
_M.shN = 0
_M.lookK = nil
_M.lookV = nil
_M.coarseLand = false
_M.vgn = nil
_M.ocv = nil
_M.prep = 0
_M.SIGNS = OBJ({span = ARR({[0] = "북쪽 2.1km", "검문", ("진입 금지")}, 3), flats = ARR({[0] = "관리사무소", "1402", ("분리수거")}, 3), school = ARR({[0] = "3학년 2반", "급식실", ("복도에서 뛰지 않기")}, 3), tunnel = ARR({[0] = "출입 금지", "감전 주의", ("한강 하저")}, 3), pier = ARR({[0] = "한강 유람선", "승선장", ("구명조끼")}, 3), alley = ARR({[0] = "24시 편의점", "세탁", "분식", "부동산", ("노래방")}, 5), mart = ARR({[0] = "1+1", "반값", "정육", "채소", ("계산대")}, 5), metro = ARR({[0] = "나가는 곳 3", "갈아타는 곳", "2호선", ("열차 운행 중단")}, 4), hospital = ARR({[0] = "응급의료센터", "접수·수납", "격리 구역", ("수술실")}, 4), police = ARR({[0] = "민원실", "유치장", "출입 통제", ("무기고")}, 4), tower = ARR({[0] = "접근 금지", "고압 위험", ("송출 중")}, 3)}, _K[41])
_M.lampAt = function(x, tx, ty, w_, c, k)
push(_M.tl, OBJ({x = tx, y = (ty - 420), w = w_, c = c, k = k}, _K[2]))
end
_M.cone = function(x, a, b, y0, h, c, al)
local l
al = (al * 0.8)
l = x:createLinearGradient(0, y0, 0, h)
l:addColorStop(0, ("rgba(" .. S(c) .. "," .. S(al) .. ")"))
l:addColorStop(1, ("rgba(" .. S(c) .. ",0)"))
x.fillStyle = l
x:beginPath()
x:moveTo(a, y0)
x:lineTo(b, y0)
x:lineTo((b + 70), h)
x:lineTo((a - 70), h)
fill(x)
end
_M.ART = OBJ({store = function(x, w_, h, R, wall)
local k
x:fillRect(0, 0, w_, h)
x.fillStyle = "rgba(0,0,0,.3)"
x:fillRect(0, 0, w_, 130)
x.fillStyle = _M.shade(wall, 0.2)
x:fillRect(0, 128, w_, 5)
do
local k
k = 30
while true do
if not LT(k, w_) then break end
do
local on
on = LT(R(), 0.75)
x.fillStyle = (on and "#f4fffb" or "#24353a")
x:fillRect(k, 134, 110, 7)
if on then
_M.lampAt(x, (k + 55), 142, 170, _M.th.lit, 0.55)
_M.cone(x, k, (k + 110), 141, h, _M.th.fog, 0.2)
end
end
k = (k + 170)
end
end
k = 14
while true do
if not LT(k, (w_ - 90)) then break end
repeat
do
local z
z = R()
if ((T(_M.rart) and LT(k, 346)) and LT(176, (k + 130))) then
k = 352
do break end
end
if LT(z, (includes(ARR({[0] = "washers", "drawers", ("mannequins")}, 3), _M.rart) and 0 or 0.4)) then
local gl
x.fillStyle = "#0d1a20"
x:fillRect(k, (h - 176), 96, 176)
gl = x:createLinearGradient(0, (h - 170), 0, h)
gl:addColorStop(0, "#9ff4ff")
gl:addColorStop(1, "#2b6a80")
x.fillStyle = gl
x.globalAlpha = 0.75
x:fillRect((k + 5), (h - 166), 86, 158)
x.globalAlpha = 1
_M.lampAt(x, (k + 48), (h - 90), 110, "#7fe8ff", 0.5)
do
local y
y = (h - 134)
while true do
if not LT(y, h) then break end
do
x.fillStyle = "#0d2a34"
x:fillRect((k + 5), y, 86, 3)
do
local q
q = (k + 9)
while true do
if not LT(q, (k + 86)) then break end
do
if LT(R(), 0.55) then
x.fillStyle = (ARR({[0] = "#e8564a", "#ffd24a", "#4ac08a", "#f4f4f4", ("#4a7ae0")}, 5))[I0((R() * 5))]
x:fillRect(q, (y - 20), 7, 20)
x:fillRect((q + 2), (y - 25), 3, 5)
end
end
q = (q + 11)
end
end
end
y = (y + 34)
end
end
x.fillStyle = "#d6eef2"
x:fillRect((k + 46), (h - 166), 3, 158)
k = (k + 106)
else
local ww
ww = 130
x.fillStyle = _M.shade(wall, (-0.42))
x:fillRect(k, (h - 158), ww, 158)
do
local y
y = (h - 124)
while true do
if not LT(y, h) then break end
do
x.fillStyle = _M.shade(wall, 0.3)
x:fillRect(k, y, ww, 4)
do
local q
q = (k + 5)
while true do
if not LT(q, ((k + ww) - 12)) then break end
do
if LT(R(), 0.42) then
local hh
x.fillStyle = (ARR({[0] = "#d9695c", "#e6c05e", "#6fb596", "#c8d2cc", ("#8a6ab0")}, 5))[I0((R() * 5))]
x.globalAlpha = 0.72
hh = (12 + (R() * 13))
x:fillRect(q, (y - hh), 11, hh)
x.globalAlpha = 1
end
end
q = (q + 14)
end
end
end
y = (y + 36)
end
end
k = (k + (ww + 14))
end
end
until true
end
if T(_M.rsign) then
_M.sign(x, (14 + (R() * 20)), 186, 140, 30, _M.rsign[I0((R() * LEN(_M.rsign)))], true, R)
end
end, home = function(x, w_, h, R, wall)
local wx, zn, cx, wd, lx
x:fillRect(0, 0, w_, h)
x.fillStyle = "rgba(0,0,0,.32)"
x:fillRect(0, 0, w_, 150)
x.fillStyle = _M.shade(wall, 0.24)
x:fillRect(0, 148, w_, 6)
x.fillStyle = "rgba(255,220,190,.05)"
do
local k
k = 0
while true do
if not LT(k, w_) then break end
do
x:fillRect(k, 154, 12, h)
end
k = (k + 28)
end
end
x.fillStyle = _M.shade(wall, (-0.3))
x:fillRect(0, (h - 30), w_, 30)
x.fillStyle = _M.shade(wall, 0.2)
x:fillRect(0, (h - 32), w_, 3)
wx = (34 + (R() * 30))
zn = _M.th.zone
if (_M.rart ~= "bucket") then
_M.view(x, wx, (h - 213), 98, 86, R)
end
if ((zn == "alley") and (_M.rart ~= "bucket")) then
x.fillStyle = "#7a3a44"
x:beginPath()
x:moveTo((wx - 12), (h - 222))
x:quadraticCurveTo((wx + 26), (h - 180), (wx - 6), (h - 112))
x:lineTo((wx - 18), (h - 112))
x:lineTo((wx - 18), (h - 222))
x:moveTo((wx + 110), (h - 222))
x:quadraticCurveTo((wx + 72), (h - 180), (wx + 104), (h - 112))
x:lineTo((wx + 116), (h - 112))
x:lineTo((wx + 116), (h - 222))
fill(x)
end
if (not T(_M.rart)) then
local bx
bx = (190 + (R() * 60))
x.fillStyle = "#2a1820"
x:fillRect(bx, (h - 48), 128, 40)
x.fillStyle = "#6a4a5a"
x:fillRect(bx, (h - 60), 128, 18)
x.fillStyle = "#c9b8a8"
x:fillRect((bx + 6), (h - 68), 32, 12)
x.fillStyle = "#1c1018"
x:fillRect((bx - 5), (h - 88), 7, 88)
end
cx = (400 + (R() * 22))
wd = OR((OBJ({mart = "#2a5a50", metro = "#4a5a30", hospital = "#8fa8ae", police = "#2c4478", tower = "#5a2a2c"}, _K[42]))[zn], "#563430")
x.fillStyle = _M.shade(wd, (-0.4))
x:fillRect(cx, (h - 178), 84, 178)
x.fillStyle = wd
x:fillRect((cx + 4), (h - 173), 36, 166)
x:fillRect((cx + 44), (h - 173), 36, 166)
x.fillStyle = "#d9a860"
x:fillRect((cx + 35), (h - 96), 3, 14)
x:fillRect((cx + 46), (h - 96), 3, 14)
if ((zn == "alley") and (not T(_M.rart))) then
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
local px, py
px = ((180 + (k * 46)) + (R() * 14))
py = ((h - 206) + (R() * 40))
x:save()
x:translate(px, py)
x:rotate(((R() - 0.5) * 0.3))
x.fillStyle = "#c9a274"
x:fillRect((-15), (-12), 30, 24)
x.fillStyle = (ARR({[0] = "#8fb0c0", "#c08f8f", ("#a8b890")}, 3))[I0((R() * 3))]
x:fillRect((-12), (-9), 24, 18)
x.fillStyle = "#2a1a20"
x:beginPath()
x:arc((-3), (-1), 3.5, 0, _M.TAU)
x:arc(5, 0, 3, 0, _M.TAU)
fill(x)
x:restore()
end
k = k + 1
end
end
end
lx = (346 + (R() * 30))
x.strokeStyle = "#120a10"
x.lineWidth = 2
x:beginPath()
x:moveTo(lx, 0)
x:lineTo(lx, 184)
x:stroke()
x.fillStyle = "#e8b070"
x:beginPath()
x:moveTo((lx - 18), 198)
x:lineTo((lx - 7), 180)
x:lineTo((lx + 7), 180)
x:lineTo((lx + 18), 198)
fill(x)
_M.lampAt(x, lx, 204, 150, "#ffc888", 0.6)
_M.cone(x, (lx - 16), (lx + 16), 198, h, "255,200,130", 0.22)
end, roof = function(x, w_, h, R, wall)
local c, a, b
x:clearRect(0, 0, w_, h)
c = _M.th.wall[I0((R() * 3))]
x.fillStyle = _M.shade(c, 0.02)
x:fillRect(0, (h - 58), w_, 58)
x.fillStyle = _M.shade(c, 0.3)
x:fillRect(0, (h - 62), w_, 7)
x.strokeStyle = _M.shade(c, 0.24)
x.lineWidth = 3
do
local k
k = 8
while true do
if not LT(k, w_) then break end
do
x:beginPath()
x:moveTo(k, (h - 62))
x:lineTo(k, (h - 96))
x:stroke()
end
k = (k + 44)
end
end
x:beginPath()
x:moveTo(0, (h - 96))
x:lineTo(w_, (h - 96))
x:moveTo(0, (h - 80))
x:lineTo(w_, (h - 80))
x:stroke()
a = (30 + (R() * 80))
x.fillStyle = _M.shade(c, (-0.1))
do
local _t374, _t375 = ITER(ARR({[0] = (a + 8), ((a + 74))}, 2)), 0
while _t375 < _t374.n do
local k
k = _t374[_t375]
_t375 = _t375 + 1
do
x:fillRect(k, (h - 130), 6, 74)
end
end
end
x.fillStyle = _M.shade(_M.th.mid, 0.16)
x:beginPath()
x:roundRect(a, (h - 214), 90, 88, 8)
fill(x)
x.fillStyle = _M.shade(_M.th.mid, 0.34)
x:fillRect(a, (h - 206), 90, 5)
x:fillRect(a, (h - 150), 90, 5)
x:beginPath()
x:moveTo((a - 5), (h - 212))
x:lineTo((a + 45), (h - 236))
x:lineTo((a + 95), (h - 212))
fill(x)
b = (220 + (R() * 50))
if T(_M.rart) then
else
if LT(R(), 0.65) then
x.fillStyle = "#120a16"
do
local _t376, _t377 = ITER(ARR({[0] = (b + 16), ((b + 146))}, 2)), 0
while _t377 < _t376.n do
local k
k = _t376[_t377]
_t377 = _t377 + 1
do
x:fillRect(k, (h - 170), 7, 112)
end
end
end
_M.sign(x, b, (h - 236), 170, 66, (ARR({[0] = "살려 주세요", "드림빌 분양", "여기 사람 있음", ("행복 24시")}, 4))[I0((R() * 4))], true, R)
else
x.strokeStyle = "#120a16"
x.lineWidth = 4
x:beginPath()
x:moveTo((b + 60), (h - 58))
x:lineTo((b + 60), (h - 268))
x:moveTo((b + 24), (h - 230))
x:lineTo((b + 96), (h - 230))
x:moveTo((b + 34), (h - 210))
x:lineTo((b + 86), (h - 210))
x:stroke()
x.fillStyle = "#ff3b36"
x:beginPath()
x:arc((b + 60), (h - 270), 5, 0, _M.TAU)
fill(x)
_M.lampAt(x, (b + 60), (h - 270), 60, "#ff3b36", 0.8)
end
end
do
local k
k = 0
while true do
if not LT(k, 2) then break end
do
local q
q = (400 + (k * 58))
x.fillStyle = _M.shade(c, 0.16)
x:fillRect(q, (h - 100), 46, 40)
x.fillStyle = "#0c0812"
x:beginPath()
x:arc((q + 23), (h - 80), 14, 0, _M.TAU)
fill(x)
x.strokeStyle = _M.shade(c, 0.3)
x.lineWidth = 2
do
local z
z = 0
while true do
if not LT(z, 4) then break end
do
x:beginPath()
x:moveTo((q + 23), (h - 80))
x:lineTo(((q + 23) + (Mcos(((z * 1.57) + 0.4)) * 13)), ((h - 80) + (Msin(((z * 1.57) + 0.4)) * 13)))
x:stroke()
end
z = z + 1
end
end
end
k = k + 1
end
end
x.strokeStyle = "rgba(8,4,14,.8)"
x.lineWidth = 1.6
do
local k
k = 0
while true do
if not LT(k, 2) then break end
do
x:beginPath()
x:moveTo(0, (90 + (k * 22)))
x:quadraticCurveTo((w_ / 2), (140 + (k * 26)), w_, (90 + (k * 22)))
x:stroke()
end
k = k + 1
end
end
end, boiler = function(x, w_, h, R, wall)
local pipe, cx
x:fillRect(0, 0, w_, h)
x.fillStyle = "rgba(0,0,0,.4)"
x:fillRect(0, 0, w_, 140)
x.strokeStyle = "rgba(0,0,0,.25)"
x.lineWidth = 2
do
local y
y = 160
while true do
if not LT(y, h) then break end
do
x:beginPath()
x:moveTo(0, y)
x:lineTo(w_, y)
x:stroke()
do
local k
k = (TN(MOD((y / 26), 2)) and 0 or 30)
while true do
if not LT(k, w_) then break end
do
x:beginPath()
x:moveTo(k, y)
x:lineTo(k, (y + 26))
x:stroke()
end
k = (k + 60)
end
end
end
y = (y + 26)
end
end
pipe = function(y, r, c)
local p
p = x:createLinearGradient(0, (y - r), 0, (y + r))
p:addColorStop(0, _M.shade(c, 0.35))
p:addColorStop(0.4, c)
p:addColorStop(1, _M.shade(c, (-0.6)))
x.fillStyle = p
x:fillRect(0, (y - r), w_, (r * 2))
x.fillStyle = _M.shade(c, 0.12)
do
local k
k = (40 + (R() * 60))
while true do
if not LT(k, w_) then break end
do
x:fillRect(k, ((y - r) - 3), 12, ((r * 2) + 6))
end
k = (k + 130)
end
end
end
do
local P
do
local _t378 = (OBJ({mart = ARR({[0] = "#3a7a6c", ("#8a9a90")}, 2), metro = ARR({[0] = "#7a8a3a", "#5a6a5a", ("#c8a83a")}, 3), hospital = ARR({[0] = "#9ab4bc", ("#5a8a9a")}, 2), police = ARR({[0] = "#3a5494"}, 1), tower = ARR({[0] = "#8a2c30", "#4a3a40", "#c86a3a", ("#6a4a50")}, 4)}, _K[42]))[_M.th.zone]
if not T(_t378) then
_t378 = ARR({[0] = "#8a4a2a", "#5a6a6a", ("#a07a3a")}, 3)
end
P = _t378
end
forEach(P, function(c, i)
return pipe((160 + (T(i) and (14 + (i * 22)) or 0)), (T(i) and 7 or 13), c)
end)
end
if (_M.rart == "furnace") then
local bx, b
bx = (50 + (R() * 60))
b = x:createLinearGradient(bx, 0, (bx + 130), 0)
b:addColorStop(0, "#1a100c")
b:addColorStop(0.35, "#7a4228")
b:addColorStop(1, "#22120c")
x.fillStyle = b
x:beginPath()
x:roundRect(bx, (h - 184), 130, 184, 22)
fill(x)
x.fillStyle = "#0e0806"
x:beginPath()
x:arc((bx + 65), (h - 70), 30, 0, _M.TAU)
fill(x)
x.fillStyle = "#ff7a28"
x:beginPath()
x:arc((bx + 65), (h - 70), 21, 0, _M.TAU)
fill(x)
x.fillStyle = "#ffd97a"
x:beginPath()
x:arc((bx + 65), (h - 63), 11, 0, _M.TAU)
fill(x)
x.strokeStyle = "#0e0806"
x.lineWidth = 4
do
local k
k = (-14)
while true do
if not LT(k, 20) then break end
do
x:beginPath()
x:moveTo(((bx + 65) + k), (h - 94))
x:lineTo(((bx + 65) + k), (h - 46))
x:stroke()
end
k = (k + 9)
end
end
_M.lampAt(x, (bx + 65), (h - 70), 170, "#ff7a28", 0.8)
x.fillStyle = "#d8d0c0"
do
local _t379, _t380 = ITER(ARR({[0] = 36, (94)}, 2)), 0
while _t380 < _t379.n do
local k
k = _t379[_t380]
_t380 = _t380 + 1
do
x:beginPath()
x:arc((bx + k), (h - 140), 12, 0, _M.TAU)
fill(x)
end
end
end
x.strokeStyle = "#c0301a"
x.lineWidth = 2
x:beginPath()
x:moveTo((bx + 36), (h - 140))
x:lineTo((bx + 43), (h - 147))
x:moveTo((bx + 94), (h - 140))
x:lineTo((bx + 88), (h - 148))
x:stroke()
end
cx = (372 + (R() * 30))
x.fillStyle = "#20262a"
x:fillRect(cx, (h - 150), 92, 150)
x.fillStyle = "#343e44"
x:fillRect((cx + 5), (h - 145), 82, 90)
do
local q
q = 0
while true do
if not LT(q, 12) then break end
do
x.fillStyle = (LT(R(), 0.4) and "#ff4a30" or (LT(R(), 0.5) and "#ffc22e" or "#1a2024"))
x:fillRect(((cx + 12) + (MOD(q, 4) * 19)), ((h - 136) + (I0((q / 4)) * 22)), 10, 8)
end
q = q + 1
end
end
_M.lampAt(x, (cx + 46), (h - 110), 70, "#ff5a3c", 0.5)
_M.sign(x, (cx - 6), (h - 184), 104, 26, (ARR({[0] = "고압 주의", "출입 금지", ("점검 중")}, 3))[I0((R() * 3))], false, R)
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
local vx
vx = (210 + (R() * 280))
x.fillStyle = _M.shade("#6a3a24", ((R() - 0.5) * 0.3))
x:fillRect(vx, 170, 10, (60 + (R() * 110)))
end
k = k + 1
end
end
end, office = function(x, w_, h, R, wall)
local cx, dx
x:fillRect(0, 0, w_, h)
x.fillStyle = "rgba(0,0,0,.3)"
x:fillRect(0, 0, w_, 140)
x.fillStyle = _M.shade(wall, 0.16)
do
local k
k = 0
while true do
if not LT(k, w_) then break end
do
x:fillRect(k, 140, 1.5, h)
end
k = (k + 74)
end
end
x.fillStyle = _M.shade(wall, 0.24)
x:fillRect(0, 138, w_, 5)
do
local k
k = 40
while true do
if not LT(k, w_) then break end
do
local on
on = LT(R(), 0.7)
x.fillStyle = (on and "#fff" or "#2a3440")
x:fillRect(k, 143, 120, 6)
if on then
_M.lampAt(x, (k + 60), 150, 170, _M.th.lit, 0.5)
_M.cone(x, k, (k + 120), 149, h, _M.th.fog, 0.17)
end
end
k = (k + 210)
end
end
_M.view(x, (22 + (R() * 14)), (h - 220), 124, 104, R)
if (not T(_M.rart)) then
local bx
bx = (230 + (R() * 30))
x.fillStyle = "#dfe6ea"
x:fillRect(bx, (h - 214), 132, 84)
x.strokeStyle = "#7a8894"
x.lineWidth = 4
x:strokeRect(bx, (h - 214), 132, 84)
x.strokeStyle = "#c0392b"
x.lineWidth = 2.4
x:beginPath()
x:arc((bx + 40), (h - 178), 16, 0, _M.TAU)
x:moveTo((bx + 56), (h - 176))
x:lineTo((bx + 96), (h - 158))
x:stroke()
x.fillStyle = "#28425a"
x.font = "700 15px \"Black Han Sans\", sans-serif"
x.textAlign = "left"
x:fillText((ARR({[0] = "구조대 안 옴", "3층 봉쇄", "남은 물 4통", ("문 열지 말 것")}, 4))[I0((R() * 4))], (bx + 14), (h - 138))
end
cx = (410 + (R() * 20))
x.fillStyle = "#46525e"
x:fillRect(cx, (h - 150), 74, 150)
do
local q
q = 0
while true do
if not LT(q, 4) then break end
do
x.fillStyle = "#5a6874"
x:fillRect((cx + 4), ((h - 146) + (q * 37)), 66, 33)
x.fillStyle = "#c8d2da"
x:fillRect((cx + 28), ((h - 134) + (q * 37)), 18, 4)
end
q = q + 1
end
end
if T(_M.rart) then
do return end
end
dx = (200 + (R() * 60))
x.fillStyle = "#1e2832"
x:fillRect(dx, (h - 58), 150, 58)
x.fillStyle = "#3a4a58"
x:fillRect((dx - 6), (h - 64), 162, 8)
x.fillStyle = "#0c1218"
x:fillRect((dx + 24), (h - 106), 56, 36)
x.fillStyle = (LT(R(), 0.6) and "#5affc0" or "#24303a")
x:fillRect((dx + 28), (h - 102), 48, 28)
_M.lampAt(x, (dx + 52), (h - 88), 80, "#5affc0", 0.4)
x.fillStyle = "#0c1218"
x:fillRect((dx + 48), (h - 70), 8, 8)
end, depot = function(x, w_, h, R, wall)
local rk, k, door, lx
x:fillRect(0, 0, w_, h)
x.fillStyle = "rgba(0,0,0,.4)"
x:fillRect(0, 0, w_, 130)
x.strokeStyle = _M.shade(wall, 0.18)
x.lineWidth = 5
do
local k
k = 0
while true do
if not LT(k, w_) then break end
do
x:beginPath()
x:moveTo(k, 130)
x:lineTo((k + 52), 160)
x:lineTo((k + 104), 130)
x:stroke()
end
k = (k + 104)
end
end
x.fillStyle = _M.shade(wall, 0.22)
x:fillRect(0, 126, w_, 6)
x:fillRect(0, 158, w_, 4)
rk = OR((OBJ({mart = "#2f8a78", metro = "#8a9a3a", hospital = "#8fb0b8", police = "#3f62a8", tower = "#a03a30"}, _K[42]))[_M.th.zone], "#c9502a")
k = 16
door = (((not T(_M.rart)) and LT(R(), 0.45)) and 1 or 0)
if T(door) then
x.fillStyle = "#5c5a56"
x:fillRect(k, (h - 190), 150, 190)
x.fillStyle = "#6e6b66"
do
local y
y = (h - 188)
while true do
if not LT(y, h) then break end
do
x:fillRect(k, y, 150, 8)
end
y = (y + 13)
end
end
x.fillStyle = "#ffc22e"
x:save()
x:beginPath()
x:rect(k, (h - 24), 150, 16)
x:clip()
x:fillRect(k, (h - 24), 150, 16)
x.fillStyle = "#16120e"
do
local q
q = (-20)
while true do
if not LT(q, 160) then break end
do
x:beginPath()
x:moveTo((k + q), (h - 8))
x:lineTo(((k + q) + 14), (h - 24))
x:lineTo(((k + q) + 26), (h - 24))
x:lineTo(((k + q) + 12), (h - 8))
fill(x)
end
q = (q + 24)
end
end
x:restore()
x.font = "46px \"Black Han Sans\", sans-serif"
x.fillStyle = "rgba(255,240,210,.4)"
x.textAlign = "center"
x:fillText(("B" .. S((1 + I0((R() * 8))))), (k + 75), (h - 96))
k = (k + 172)
end
do
while true do
if not LT(k, (w_ - 110)) then break end
repeat
do
if ((T(_M.rart) and LT(60, k)) and LT(k, 340)) then
k = 200
do break end
end
x.fillStyle = rk
do
local _t381, _t382 = ITER(ARR({[0] = k, ((k + 136))}, 2)), 0
while _t382 < _t381.n do
local q
q = _t381[_t382]
_t382 = _t382 + 1
do
x:fillRect(q, (h - 232), 8, 232)
end
end
end
do
local y
y = (h - 176)
while true do
if not LT(y, (h + 4)) then break end
do
local q
x.fillStyle = _M.shade(rk, 0.22)
x:fillRect(k, (y - 4), 144, 7)
q = (k + 11)
while true do
if not LT(q, (k + 126)) then break end
do
local bw, bh
bw = (20 + (R() * 24))
bh = (18 + (R() * 26))
if (LT(R(), 0.72) and LT((q + bw), (k + 138))) then
local c
c = (ARR({[0] = "#a9804e", "#8f6a3e", "#b9925c", ("#7a6a58")}, 4))[I0((R() * 4))]
x.fillStyle = _M.shade(c, (-0.2))
x:fillRect(q, ((y - 4) - bh), bw, bh)
x.fillStyle = "rgba(255,240,200,.35)"
x:fillRect(((q + (bw / 2)) - 2), ((y - 4) - bh), 4, bh)
x.fillStyle = "rgba(0,0,0,.25)"
x:fillRect(((q + bw) - 4), ((y - 4) - bh), 4, bh)
end
q = (q + (bw + 3))
end
end
end
y = (y + 60)
end
end
end
until true
k = (k + 158)
end
end
lx = (T(_M.rart) and 352 or (120 + (R() * 280)))
x.strokeStyle = "#0c0a08"
x.lineWidth = 2
x:beginPath()
x:moveTo(lx, 130)
x:lineTo(lx, 176)
x:stroke()
x.fillStyle = "#3a4a44"
x:beginPath()
x:moveTo((lx - 24), 192)
x:lineTo((lx - 10), 174)
x:lineTo((lx + 10), 174)
x:lineTo((lx + 24), 192)
fill(x)
x.fillStyle = "#fff4d0"
x:fillRect((lx - 12), 191, 24, 4)
_M.lampAt(x, lx, 198, 170, "#ffe6a8", 0.6)
_M.cone(x, (lx - 20), (lx + 20), 194, h, _M.th.fog, 0.24)
end}, _K[43])
_M.txt = function(x, s, X, Y, sz, c, al, mw)
x.font = (S(sz) .. "px \"Black Han Sans\", sans-serif")
x.textAlign = OR(al, "center")
x.fillStyle = c
if T(mw) then
x:fillText(s, X, Y, mw)
else
x:fillText(s, X, Y)
end
x.textAlign = "left"
end
_M.cross = function(x, X, Y, r, c)
x.fillStyle = c
x:fillRect((X - r), (Y - (r / 3)), (r * 2), ((r * 2) / 3))
x:fillRect((X - (r / 3)), (Y - r), ((r * 2) / 3), (r * 2))
end
_M.starP = function(x, X, Y, r, c)
x.fillStyle = c
x:beginPath()
do
local k
k = 0
while true do
if not LT(k, 10) then break end
do
local q, a
q = (TN(MOD(k, 2)) and (r * 0.44) or r)
a = (((-math.pi) / 2) + ((k * math.pi) / 5))
x:lineTo((X + (Mcos(a) * q)), (Y + (Msin(a) * q)))
end
k = k + 1
end
end
fill(x)
end
_M.stripe = function(x, X, Y, w_, h, c1, c2, s)
x:save()
x:beginPath()
x:rect(X, Y, w_, h)
x:clip()
x.fillStyle = c1
x:fillRect(X, Y, w_, h)
x.fillStyle = c2
do
local k
k = (-h)
while true do
if not LT(k, (w_ + h)) then break end
do
x:beginPath()
x:moveTo((X + k), (Y + h))
x:lineTo(((X + k) + h), Y)
x:lineTo((((X + k) + h) + s), Y)
x:lineTo(((X + k) + s), (Y + h))
fill(x)
end
k = (k + (s * 2))
end
end
x:restore()
end
_M.ZART = OBJ({mart = function(x, w_, h, R, wall, v)
local B, gd
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect(a, b, ww, hh)
end
B(wall, 0, 0, w_, h)
B(_M.shade(wall, 0.3), 0, (h - 150), w_, 3)
B("#d82a22", 0, 0, w_, (h - 196))
B("#b01c18", 0, (h - 196), w_, 5)
B("#fff", 0, (h - 200), w_, 2)
gd = ARR({[0] = "#e8402c", "#1fa85e", "#2f7de0", "#ffffff", "#ff8a2a", ("#b04ad0")}, 6)
if (v == 0) then
do
local k
k = 14
while true do
if not LT(k, (w_ - 100)) then break end
do
B("#f4f0e6", k, (h - 158), 152, 158)
B("#d82a22", k, (h - 172), 152, 16)
_M.txt(x, (ARR({[0] = "라면", "과자", ("통조림")}, 3))[I0((k / 170))], (k + 76), (h - 159), 13, "#fff")
do
local y
y = (h - 118)
while true do
if not LT(y, (h + 2)) then break end
do
local q, c0
q = (k + 5)
c0 = I0((R() * 6))
while true do
if not LT(q, (k + 140)) then break end
do
local ww, hh, c
ww = (9 + (I0((R() * 3)) * 2))
hh = (18 + (R() * 12))
c = gd[MOD((c0 + I0((q / 40))), 6)]
if LT(R(), 0.66) then
B(c, q, ((y - 4) - hh), ww, hh)
B("rgba(255,255,255,.55)", (q + 2), (y - hh), (ww - 4), 4)
B("rgba(0,0,0,.18)", ((q + ww) - 2), ((y - 4) - hh), 2, hh)
end
q = (q + (ww + 2))
end
end
B("#c9c2b4", k, (y - 4), 152, 6)
do
local z
z = (k + 8)
while true do
if not LT(z, (k + 140)) then break end
do
B("#ffe24a", z, (y - 3), 14, 5)
end
z = (z + 30)
end
end
end
y = (y + 40)
end
end
B("#8f887a", (k - 3), (h - 160), 4, 160)
B("#8f887a", (k + 151), (h - 160), 4, 160)
_M.lampAt(x, (k + 76), (h - 100), 120, "#fff2c0", 0.35)
end
k = (k + 170)
end
end
else
if (v == 1) then
do
local k
k = 10
while true do
if not LT(k, (w_ - 110)) then break end
do
local q
B("#2a3a44", k, (h - 176), 120, 176)
B("#1f6fe0", k, (h - 176), 120, 20)
_M.txt(x, (ARR({[0] = "냉동", "유제품", "음료", ("빙과")}, 4))[I0((k / 126))], (k + 60), (h - 161), 13, "#fff")
q = x:createLinearGradient(0, (h - 154), 0, h)
q:addColorStop(0, "#eaffff")
q:addColorStop(1, "#6fc8e8")
x.fillStyle = q
x:fillRect((k + 5), (h - 152), 53, 140)
x:fillRect((k + 62), (h - 152), 53, 140)
do
local y
y = (h - 116)
while true do
if not LT(y, (h - 10)) then break end
do
B("rgba(40,90,120,.5)", (k + 5), y, 110, 3)
do
local z
z = (k + 9)
while true do
if not LT(z, (k + 110)) then break end
do
if (LT(R(), 0.7) and (Mabs(((z - k) - 56)) > 5)) then
local c, hh
c = gd[I0((R() * 6))]
hh = (16 + (R() * 10))
B(c, z, (y - hh), 8, hh)
B("#fff", (z + 2), ((y - hh) - 3), 4, 3)
end
end
z = (z + 12)
end
end
end
y = (y + 35)
end
end
B("rgba(255,255,255,.5)", (k + 10), (h - 150), 6, 130)
B("rgba(255,255,255,.35)", (k + 68), (h - 150), 6, 130)
B("#dfe8ec", (k + 53), (h - 110), 3, 44)
B("#dfe8ec", (k + 64), (h - 110), 3, 44)
_M.lampAt(x, (k + 60), (h - 80), 130, "#9fe8ff", 0.6)
end
k = (k + 126)
end
end
else
do
local k
k = 16
while true do
if not LT(k, (w_ - 150)) then break end
do
do
local q
q = 0
while true do
if not LT(q, 10) then break end
do
B((TN(MOD(q, 2)) and "#fff" or "#1f9a5a"), (k + (q * 22)), (h - 172), 22, 26)
x.fillStyle = (TN(MOD(q, 2)) and "#fff" or "#1f9a5a")
x:beginPath()
x:arc(((k + (q * 22)) + 11), (h - 146), 11, 0, math.pi)
fill(x)
end
q = q + 1
end
end
B("#6a4a2a", (k + 3), (h - 148), 6, 148)
B("#6a4a2a", (k + 211), (h - 148), 6, 148)
do
local y
y = 0
while true do
if not LT(y, 2) then break end
do
do
local q
q = 0
while true do
if not LT(q, 3) then break end
do
local X, Y, c
X = ((k + 8) + (q * 68))
Y = ((h - 74) + (y * 40))
c = (ARR({[0] = "#ff8a1e", "#e02a2a", "#4ab53a", "#ffd22a", "#8a3ab0", ("#ff5a3a")}, 6))[MOD(((q + (y * 3)) + I0((R() * 6))), 6)]
do
local n
n = 0
while true do
if not LT(n, 9) then break end
do
x.fillStyle = _M.shade(c, ((MOD(n, 3) * 0.12) - 0.1))
x:beginPath()
x:arc(((X + 9) + (MOD(n, 5) * 11)), ((Y - 3) - (I0((n / 5)) * 9)), 6.5, 0, _M.TAU)
fill(x)
end
n = n + 1
end
end
B("#b07a42", X, Y, 64, 24)
B("#8a5a2c", X, (Y + 11), 64, 2)
B("#fff", (X + 18), (Y + 5), 28, 13)
_M.txt(x, (ARR({[0] = "990", "1+1", ("반값")}, 3))[I0((R() * 3))], (X + 32), (Y + 16), 11, "#d82a22")
end
q = q + 1
end
end
end
y = y + 1
end
end
_M.lampAt(x, (k + 110), (h - 60), 150, "#fff2c0", 0.5)
end
k = (k + 246)
end
end
end
end
do
local _t383, _t384 = ITER(ARR({[0] = ARR({[0] = 60, ("특가")}, 2), (ARR({[0] = 330, ("1+1")}, 2))}, 2)), 0
while _t384 < _t383.n do
local k, t
local _t385 = _t383[_t384]
k = _t385[0]
t = _t385[1]
_t384 = _t384 + 1
do
x.strokeStyle = "#7a1410"
x.lineWidth = 1.5
x:beginPath()
x:moveTo((k + 12), 0)
x:lineTo((k + 12), (h - 214))
x:moveTo((k + 72), 0)
x:lineTo((k + 72), (h - 214))
x:stroke()
B("#fff", k, (h - 216), 84, 30)
B("#e0322a", (k + 3), (h - 213), 78, 24)
_M.txt(x, t, (k + 42), (h - 194), 19, "#ffe24a")
end
end
end
end, metro = function(x, w_, h, R, wall, v)
local B
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect(a, b, ww, hh)
end
B(wall, 0, 0, w_, h)
x.strokeStyle = "rgba(160,255,210,.10)"
x.lineWidth = 1
x:beginPath()
do
local y
y = (h - 210)
while true do
if not LT(y, h) then break end
do
x:moveTo(0, y)
x:lineTo(w_, y)
end
y = (y + 15)
end
end
do
local k
k = 0
while true do
if not LT(k, w_) then break end
do
x:moveTo(k, (h - 210))
x:lineTo(k, h)
end
k = (k + 20)
end
end
x:stroke()
B("#0c1c18", 0, 0, w_, (h - 206))
if (v == 0) then
B("#050b0a", 0, (h - 190), w_, 190)
B("#b8c4c4", 0, (h - 172), w_, 158)
B("#dfe8e6", 0, (h - 172), w_, 10)
B("#1fc46e", 0, (h - 74), w_, 13)
B("#8a9898", 0, (h - 60), w_, 3)
B("#3a4646", 0, (h - 16), w_, 16)
do
local k
k = 22
while true do
if not LT(k, w_) then break end
do
do
local _t386, _t387 = ITER(ARR({[0] = 0, (158)}, 2)), 0
while _t387 < _t386.n do
local q
q = _t386[_t387]
_t387 = _t387 + 1
do
local on
B("#1c2a2c", (k + q), (h - 146), 66, 56)
on = LT(R(), 0.6)
B((on and "#e8ffd8" or "#24383a"), ((k + q) + 4), (h - 142), 58, 48)
if on then
_M.lampAt(x, ((k + q) + 33), (h - 118), 90, "#d8ffc8", 0.8)
x.fillStyle = "#16302a"
if LT(R(), 0.7) then
x:beginPath()
x:arc(((k + q) + 20), (h - 116), 7, 0, _M.TAU)
fill(x)
B("#16302a", ((k + q) + 11), (h - 109), 18, 15)
end
B("#16302a", ((k + q) + 40), (h - 142), 3, 20)
x.lineWidth = 2
x.strokeStyle = "#16302a"
x:beginPath()
x:arc(((k + q) + 41.5), (h - 118), 5, 0, _M.TAU)
x:stroke()
end
end
end
end
B("#6f7e7e", (k + 76), (h - 152), 72, 140)
B("#98a6a6", (k + 79), (h - 149), 32, 134)
B("#98a6a6", (k + 114), (h - 149), 32, 134)
B("#1c2a2c", (k + 84), (h - 140), 22, 58)
B("#1c2a2c", (k + 119), (h - 140), 22, 58)
B("#ffd21f", (k + 76), (h - 156), 72, 4)
end
k = (k + 250)
end
end
_M.txt(x, "2호선 · 종착역까지 운행 중단", 260, (h - 180), 13, "#ff7a2a")
else
if (v == 1) then
do
local k
k = 8
while true do
if not LT(k, (w_ - 100)) then break end
do
local c, on
B("#0a1614", k, (h - 184), 160, 184)
B("#5a6c68", k, (h - 184), 160, 14)
_M.txt(x, (S((1 + I0((k / 170)))) .. "-" .. S((1 + I0((R() * 4))))), (k + 80), (h - 172), 12, "#ffd21f")
c = (ARR({[0] = "#ff6a4a", "#4a9aff", "#ffd24a", ("#c06aff")}, 4))[I0((R() * 4))]
on = LT(R(), 0.75)
do
local _t388
if on then
_t388 = c
else
_t388 = "#26403a"
end
B(_t388, (k + 8), (h - 162), 66, 128)
end
if on then
B("rgba(255,255,255,.9)", (k + 14), (h - 90), 54, 4)
B("rgba(255,255,255,.7)", (k + 14), (h - 82), 38, 3)
x.fillStyle = "rgba(255,255,255,.9)"
x:beginPath()
x:arc((k + 41), (h - 122), 19, 0, _M.TAU)
fill(x)
_M.txt(x, (ARR({[0] = "힘내요", "새봄", "휴가", ("치킨")}, 4))[I0((R() * 4))], (k + 41), (h - 116), 14, c)
_M.lampAt(x, (k + 41), (h - 100), 120, c, 0.9)
end
x.fillStyle = "rgba(150,230,210,.16)"
x:fillRect((k + 82), (h - 162), 70, 150)
B("rgba(220,255,240,.3)", (k + 90), (h - 158), 5, 140)
B("#ffd21f", (k + 82), (h - 60), 70, 5)
B("#1fc46e", (k + 8), (h - 28), 144, 7)
end
k = (k + 170)
end
end
else
x.fillStyle = "#040908"
x:beginPath()
x:moveTo(40, h)
x:lineTo(40, (h - 100))
x:quadraticCurveTo(170, (h - 236), 300, (h - 100))
x:lineTo(300, h)
fill(x)
x.strokeStyle = "#4a7a6a"
x.lineWidth = 9
x:beginPath()
x:moveTo(40, h)
x:lineTo(40, (h - 100))
x:quadraticCurveTo(170, (h - 236), 300, (h - 100))
x:lineTo(300, h)
x:stroke()
do
local k
k = 0
while true do
if not LT(k, 5) then break end
do
local m
x.strokeStyle = ("rgba(90,150,130," .. S((0.34 - (k * 0.06))) .. ")")
x.lineWidth = 2
m = (18 + (k * 19))
x:beginPath()
x:moveTo((40 + m), h)
x:lineTo((40 + m), ((h - 92) + (k * 9)))
x:quadraticCurveTo(170, ((h - 206) + (k * 27)), (300 - m), ((h - 92) + (k * 9)))
x:lineTo((300 - m), h)
x:stroke()
end
k = k + 1
end
end
do
local _t389, _t390 = ITER(ARR({[0] = 148, (192)}, 2)), 0
while _t390 < _t389.n do
local q
q = _t389[_t390]
_t390 = _t390 + 1
do
x.strokeStyle = "#8aa89c"
x.lineWidth = 3
x:beginPath()
x:moveTo((170 + ((q - 170) * 3)), h)
x:lineTo((170 + ((q - 170) * 0.5)), (h - 46))
x:stroke()
end
end
end
x.fillStyle = "#ff3b2e"
x:beginPath()
x:arc(74, (h - 92), 6, 0, _M.TAU)
fill(x)
_M.lampAt(x, 74, (h - 92), 70, "#ff3b2e", 1)
_M.lampAt(x, 170, (h - 50), 90, "#ffe08a", 0.7)
B("#ffe9a8", 163, (h - 58), 6, 5)
B("#ffe9a8", 172, (h - 58), 6, 5)
B("#0c1c18", 334, (h - 182), 172, 96)
B("#e8f4ec", 338, (h - 178), 164, 88)
_M.txt(x, "노선도", 420, (h - 162), 12, "#16302a")
x.lineWidth = 4
forEach(ARR({[0] = ARR({[0] = "#1fc46e", (20)}, 2), ARR({[0] = "#ff7a2a", (38)}, 2), (ARR({[0] = "#3a7bff", (56)}, 2))}, 3), function(_t391)
local c, y
c = _t391[0]
y = _t391[1]
x.strokeStyle = c
x:beginPath()
x:moveTo(346, ((h - 158) + y))
x:lineTo(384, ((h - 158) + y))
x:lineTo(402, ((h - 144) + (y * 0.6)))
x:lineTo(494, ((h - 144) + (y * 0.6)))
x:stroke()
x.fillStyle = "#fff"
do
local q
q = 0
while true do
if not LT(q, 4) then break end
do
x:beginPath()
x:arc((412 + (q * 24)), ((h - 144) + (y * 0.6)), 2.6, 0, _M.TAU)
fill(x)
end
q = q + 1
end
end
end)
_M.lampAt(x, 420, (h - 130), 130, "#e8fff0", 0.5)
end
end
B("#ffd21f", 0, (h - 206), w_, 13)
B("#0c1c18", 0, (h - 193), w_, 3)
do
local _t392, _t393 = ITER(ARR({[0] = 70, (330)}, 2)), 0
while _t393 < _t392.n do
local k
k = _t392[_t393]
_t393 = _t393 + 1
do
_M.txt(x, ((v == 2) and "나가는 곳 →" or (ARR({[0] = "갈아타는 곳 →", ("← 승강장")}, 2))[I0((R() * 2))]), (k + 60), (h - 195.5), 11, "#16241c")
end
end
end
end, hospital = function(x, w_, h, R, wall, v)
local B
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect(a, b, ww, hh)
end
B(wall, 0, 0, w_, h)
B("#8fe0d8", 0, (h - 82), w_, 82)
B("#10b5a4", 0, (h - 86), w_, 5)
B("#f8ffff", 0, (h - 60), w_, 4)
B("#5abab0", 0, (h - 56), w_, 3)
B("#fff", 0, (h - 206), w_, 4)
forEach(ARR({[0] = ARR({[0] = "#ff3b52", (0)}, 2), ARR({[0] = "#ffc22a", (6)}, 2), (ARR({[0] = "#2f8cff", (12)}, 2))}, 3), function(_t394)
local c, y
c = _t394[0]
y = _t394[1]
return B(c, 0, ((h - 112) + y), w_, 3.4)
end)
if (v == 0) then
do
local k
k = 10
while true do
if not LT(k, (w_ - 150)) then break end
do
B("#9ab8bc", k, (h - 186), 236, 4)
x.fillStyle = "#35c4b8"
do
local q
q = 0
while true do
if not LT(q, 6) then break end
do
x.fillStyle = (TN(MOD(q, 2)) and "#35c4b8" or "#5cd8cc")
x:fillRect(((k + 4) + (q * 12)), (h - 182), 12, 150)
end
q = q + 1
end
end
do
local q
q = 0
while true do
if not LT(q, 3) then break end
do
x.fillStyle = (TN(MOD(q, 2)) and "#35c4b8" or "#5cd8cc")
x:fillRect(((k + 200) + (q * 12)), (h - 182), 12, 150)
end
q = q + 1
end
end
B("#7a949a", (k + 84), (h - 40), 104, 5)
B("#7a949a", (k + 90), (h - 36), 4, 36)
B("#7a949a", (k + 178), (h - 36), 4, 36)
B("#fff", (k + 84), (h - 56), 104, 17)
B("#d4eaf0", (k + 88), (h - 66), 26, 12)
B("#7a949a", (k + 80), (h - 78), 5, 46)
if LT(R(), 0.6) then
B("#c02436", (k + 126), (h - 55), 34, 8)
B("#e8485a", (k + 132), (h - 47), 10, 6)
end
B("#8aa0a6", (k + 78), (h - 160), 3, 150)
B("#e8fbff", (k + 72), (h - 160), 14, 24)
B("#ff6a7a", (k + 74), (h - 150), 10, 13)
B("#22343a", (k + 146), (h - 128), 46, 34)
B("#04140c", (k + 149), (h - 125), 40, 28)
x.strokeStyle = "#3dff9a"
x.lineWidth = 1.8
x:beginPath()
x:moveTo((k + 151), (h - 110))
x:lineTo((k + 162), (h - 110))
x:lineTo((k + 166), (h - 121))
x:lineTo((k + 170), (h - 100))
x:lineTo((k + 174), (h - 110))
x:lineTo((k + 187), (h - 110))
x:stroke()
_M.lampAt(x, (k + 168), (h - 112), 70, "#3dff9a", 0.7)
end
k = (k + 250)
end
end
else
if (v == 1) then
B("#b8ccd0", 120, (h - 162), 184, 162)
do
local _t395, _t396 = ITER(ARR({[0] = 126, (214)}, 2)), 0
while _t396 < _t395.n do
local q
q = _t395[_t396]
_t396 = _t396 + 1
do
B("#eefafa", q, (h - 156), 84, 156)
B("#2a4a54", (q + 24), (h - 138), 36, 44)
B("rgba(160,240,250,.6)", (q + 27), (h - 135), 30, 38)
B("#10b5a4", q, (h - 78), 84, 12)
B("#8aa0a6", (q + (LT(q, 200) and 72 or 6)), (h - 98), 5, 34)
end
end
end
B("#5a0c18", 146, (h - 196), 132, 27)
B("#ff3b52", 149, (h - 193), 126, 21)
_M.txt(x, "수술 중", 212, (h - 176), 17, "#fff")
_M.lampAt(x, 212, (h - 182), 150, "#ff3b52", 1)
B("#fff", 352, (h - 186), 92, 70)
B("#ff3b52", 352, (h - 186), 92, 4)
_M.cross(x, 398, (h - 154), 18, "#ff3b52")
_M.lampAt(x, 398, (h - 154), 90, "#ff8a98", 0.5)
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
B("#ff9a3a", (340 + (k * 42)), (h - 44), 34, 8)
B("#ff9a3a", (340 + (k * 42)), (h - 72), 34, 24)
end
k = k + 1
end
end
B("#7a949a", 336, (h - 36), 130, 4)
do
local _t397, _t398 = ITER(ARR({[0] = 344, 398, (456)}, 3)), 0
while _t398 < _t397.n do
local q
q = _t397[_t398]
_t398 = _t398 + 1
do
B("#7a949a", q, (h - 34), 4, 34)
end
end
end
B("#8aa0a6", 24, (h - 156), 60, 80)
B("#e4f4f6", 28, (h - 152), 52, 72)
_M.txt(x, "손 씻기", 54, (h - 136), 12, "#10b5a4")
_M.cross(x, 54, (h - 108), 12, "#10b5a4")
else
B("#d4f2f0", 40, (h - 172), 300, 98)
x.strokeStyle = "#8ab8bc"
x.lineWidth = 3
x:strokeRect(40, (h - 172), 300, 98)
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
B("rgba(60,140,150,.35)", (46 + (k * 98)), (h - 166), 90, 88)
B("rgba(255,255,255,.6)", (54 + (k * 98)), (h - 162), 6, 78)
B("#22343a", (66 + (k * 98)), (h - 114), 40, 28)
B((LT(R(), 0.5) and "#6affd8" or "#183038"), (69 + (k * 98)), (h - 111), 34, 21)
B("#ff3b52", (62 + (k * 98)), (h - 190), 54, 17)
_M.txt(x, (ARR({[0] = "1 접수", "2 수납", ("3 약")}, 3))[k], (89 + (k * 98)), (h - 176), 12, "#fff")
end
k = k + 1
end
end
_M.lampAt(x, 190, (h - 120), 170, "#c8fff8", 0.5)
B("#fff", 30, (h - 76), 320, 14)
B("#c4e4e6", 34, (h - 62), 312, 62)
B("#10b5a4", 34, (h - 40), 312, 5)
B("#f4ffff", 382, (h - 178), 108, 92)
B("#10b5a4", 382, (h - 178), 108, 16)
_M.txt(x, "층별 안내", 436, (h - 165), 12, "#fff")
forEach(ARR({[0] = "4 병동", "3 수술실", "2 약국", ("1 응급실")}, 4), function(q, i)
return _M.txt(x, q, 392, ((h - 146) + (i * 15)), 11, ((i == 3) and "#ff3b52" or "#2a5a60"), "left")
end)
x.fillStyle = "#2f9a4a"
do
local q
q = 0
while true do
if not LT(q, 6) then break end
do
x:beginPath()
x:ellipse((430 + ((q - 2.5) * 9)), ((h - 56) - (MOD(q, 3) * 8)), 5, 18, ((q - 2.5) * 0.3), 0, _M.TAU)
fill(x)
end
q = q + 1
end
end
B("#d8d0c0", 414, (h - 34), 34, 34)
end
end
end, police = function(x, w_, h, R, wall, v)
local B
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect(a, b, ww, hh)
end
B(wall, 0, 0, w_, h)
B("#18306e", 0, (h - 64), w_, 64)
B("#ffcf3a", 0, (h - 68), w_, 4)
B("#18306e", 0, 0, w_, (h - 204))
if (v == 0) then
do
local _t399, _t400 = ITER(ARR({[0] = 14, (268)}, 2)), 0
while _t400 < _t399.n do
local k
k = _t399[_t400]
_t400 = _t400 + 1
do
local q
B("#0a1230", k, (h - 184), 236, 184)
q = x:createLinearGradient(k, 0, (k + 236), 0)
q:addColorStop(0, "rgba(90,130,230,.05)")
q:addColorStop(0.5, "rgba(120,160,255,.35)")
q:addColorStop(1, "rgba(90,130,230,.05)")
x.fillStyle = q
x:fillRect(k, (h - 184), 236, 184)
B("#9ab8ff", (k + 92), (h - 170), 52, 30)
B("#0a1230", (k + 116), (h - 170), 4, 30)
_M.lampAt(x, (k + 118), (h - 154), 90, "#9ab8ff", 0.7)
B("#4a5a8a", (k + 30), (h - 46), 130, 8)
B("#4a5a8a", (k + 36), (h - 38), 5, 38)
B("#4a5a8a", (k + 148), (h - 38), 5, 38)
if LT(R(), 0.7) then
B("#ff8a2a", (k + 64), (h - 72), 22, 28)
x.fillStyle = "#7f9a6a"
x:beginPath()
x:arc((k + 75), (h - 80), 9, 0, _M.TAU)
fill(x)
B("#ff8a2a", (k + 64), (h - 46), 40, 9)
end
do
local z
z = (k + 6)
while true do
if not LT(z, (k + 236)) then break end
do
B("#c0cce8", z, (h - 184), 5, 184)
B("#f4f8ff", (z + 1), (h - 184), 1.5, 184)
end
z = (z + 17)
end
end
B("#c0cce8", k, (h - 104), 236, 6)
B("#c0cce8", k, (h - 188), 236, 7)
B("#ffcf3a", (k + 200), (h - 112), 20, 22)
B("#2a2010", (k + 207), (h - 105), 6, 9)
end
end
end
else
if (v == 1) then
B("#e8eef8", 26, (h - 190), 150, 190)
do
local k
k = 0
while true do
if not LT(k, 7) then break end
do
B((TN(MOD(k, 2)) and "#2f7bff" or "#1a2a5a"), 26, ((h - 24) - (k * 26)), 150, 2)
_M.txt(x, S((130 + (k * 10))), 44, ((h - 27) - (k * 26)), 11, "#1a2a5a")
end
k = k + 1
end
end
x.fillStyle = "rgba(26,42,90,.24)"
x:beginPath()
x:arc(112, (h - 108), 16, 0, _M.TAU)
fill(x)
x:beginPath()
x:moveTo(82, h)
x:lineTo(88, (h - 82))
x:quadraticCurveTo(112, (h - 98), 136, (h - 82))
x:lineTo(142, h)
fill(x)
B("#7a5a34", 210, (h - 190), 204, 116)
B("#c89a5c", 214, (h - 186), 196, 108)
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
local X, Y
X = (222 + (k * 47))
Y = ((h - 178) + (MOD(k, 2) * 14))
B("#fff6e0", X, Y, 40, 54)
B("#d8242c", X, Y, 40, 12)
_M.txt(x, "수배", (X + 20), (Y + 10), 10, "#fff")
x.fillStyle = "#5a4a40"
x:beginPath()
x:arc((X + 20), (Y + 26), 8, 0, _M.TAU)
fill(x)
B("#5a4a40", (X + 9), (Y + 34), 22, 9)
B("#5a4a40", (X + 6), (Y + 47), 28, 2)
end
k = k + 1
end
end
x.strokeStyle = "#d8242c"
x.lineWidth = 1.6
x:beginPath()
x:moveTo(242, (h - 130))
x:lineTo(289, (h - 112))
x:lineTo(336, (h - 134))
x:lineTo(383, (h - 108))
x:stroke()
_M.lampAt(x, 312, (h - 130), 150, "#ffe8b0", 0.45)
_M.starP(x, 462, (h - 132), 30, "#ffcf3a")
_M.starP(x, 462, (h - 132), 17, "#fff4c0")
_M.lampAt(x, 462, (h - 132), 90, "#ffd86a", 0.6)
else
B("#ffcf3a", 130, (h - 196), 260, 24)
B("#101c4a", 133, (h - 193), 254, 18)
_M.txt(x, "무기고 · 허가자 외 출입 금지", 260, (h - 178), 14, "#ffcf3a")
do
local k
k = 24
while true do
if not LT(k, (w_ - 70)) then break end
do
B("#16245a", k, (h - 156), 74, 156)
B("#3a56a8", (k + 3), (h - 153), 68, 150)
if (MOD((k / 82), 2) < 1) then
x.fillStyle = "rgba(190,220,255,.55)"
x:beginPath()
x:roundRect((k + 14), (h - 142), 46, 104, 9)
fill(x)
x.strokeStyle = "#e8f2ff"
x.lineWidth = 2
x:stroke()
B("#0e1a48", (k + 16), (h - 100), 42, 17)
_M.txt(x, "경찰", (k + 37), (h - 87), 13, "#fff")
else
do
local q
q = 0
while true do
if not LT(q, 3) then break end
do
x:save()
x:translate(((k + 20) + (q * 17)), (h - 24))
B("#141a2c", (-3), (-106), 6, 78)
B("#6a4a2a", (-4), (-34), 8, 28)
B("#141a2c", (-5), (-62), 10, 7)
x:restore()
end
q = q + 1
end
end
B("#0e1a48", (k + 6), (h - 72), 62, 5)
end
end
k = (k + 82)
end
end
end
end
do
local _t401, _t402 = ITER(ARR({[0] = ARR({[0] = 4, ("#ff3540")}, 2), (ARR({[0] = 500, ("#2f7bff")}, 2))}, 2)), 0
while _t402 < _t401.n do
local k, c
local _t403 = _t401[_t402]
k = _t403[0]
c = _t403[1]
_t402 = _t402 + 1
do
B("#0a1230", k, (h - 204), 18, 5)
B(c, (k + 2), (h - 216), 14, 12)
_M.lampAt(x, (k + 9), (h - 208), 120, c, 1)
end
end
end
end, tower = function(x, w_, h, R, wall, v)
local T_
T_ = function(a, b, c, d, lw, n)
local L, k
L = Mhypot((c - a), (d - b))
k = Mmax(1, Mround((L / 34)))
x.lineCap = "butt"
do
local i
i = 0
while true do
if not LT(i, k) then break end
do
x.strokeStyle = (TN(MOD((i + n), 2)) and "#fff0e6" or "#e0382a")
x.lineWidth = lw
x:beginPath()
x:moveTo((a + (((c - a) * i) / k)), (b + (((d - b) * i) / k)))
x:lineTo((a + (((c - a) * (i + 1)) / k)), (b + (((d - b) * (i + 1)) / k)))
x:stroke()
end
i = i + 1
end
end
end
x:clearRect(0, 0, w_, h)
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
local X, Y
x.fillStyle = (TN(MOD(k, 2)) and "#ffc9b4" or "#f49a9c")
x:beginPath()
X = ((40 + (k * 140)) + (R() * 40))
Y = ((h - 74) - (R() * 22))
do
local q
q = 0
while true do
if not LT(q, 5) then break end
do
x:moveTo(((X + (q * 22)) + 20), Y)
x:arc((X + (q * 22)), Y, (14 + MOD((q * 7), 11)), 0, _M.TAU)
end
q = q + 1
end
end
fill(x)
end
k = k + 1
end
end
if (v == 0) then
do
local _t404, _t405 = ITER(ARR({[0] = 40, 220, (400)}, 3)), 0
while _t405 < _t404.n do
local a
a = _t404[_t405]
_t405 = _t405 + 1
do
T_(a, 0, a, h, 11, 0)
T_((a + 90), 0, (a + 90), h, 11, 1)
do
local y
y = (h - 210)
while true do
if not LT(y, (h - 10)) then break end
do
T_(a, y, (a + 90), (y + 66), 4, 0)
T_((a + 90), y, a, (y + 66), 4, 1)
x.fillStyle = "#7a2420"
x:fillRect((a - 2), (y - 2), 94, 5)
end
y = (y + 66)
end
end
end
end
end
x.fillStyle = "#ff2a1e"
x:beginPath()
x:arc(85, (h - 188), 7, 0, _M.TAU)
fill(x)
_M.lampAt(x, 85, (h - 188), 120, "#ff3b2e", 1)
else
if (v == 1) then
T_(120, 0, 120, h, 13, 0)
T_(400, 0, 400, h, 13, 1)
T_(120, (h - 190), 400, (h - 190), 6, 0)
T_(120, (h - 150), 400, (h - 150), 6, 1)
do
local k
k = 0
while true do
if not LT(k, 7) then break end
do
T_((120 + (k * 40)), (h - 190), (140 + (k * 40)), (h - 150), 3, k)
end
k = k + 1
end
end
do
local _t406, _t407 = ITER(ARR({[0] = ARR({[0] = 196, 42, ((-1))}, 3), (ARR({[0] = 320, 34, (1)}, 3))}, 2)), 0
while _t407 < _t406.n do
local X, r, d
local _t408 = _t406[_t407]
X = _t408[0]
r = _t408[1]
d = _t408[2]
_t407 = _t407 + 1
do
x.fillStyle = "#b8b0c4"
x:beginPath()
x:ellipse(X, (h - 106), (r * 0.62), r, (d * 0.3), 0, _M.TAU)
fill(x)
x.fillStyle = "#f4eef8"
x:beginPath()
x:ellipse((X + (d * 5)), (h - 108), (r * 0.5), (r * 0.86), (d * 0.3), 0, _M.TAU)
fill(x)
x.strokeStyle = "#5a4a68"
x.lineWidth = 3
x:beginPath()
x:moveTo(X, (h - 106))
x:lineTo((X + (d * 34)), (h - 118))
x:stroke()
x.fillStyle = "#ff3b2e"
x:fillRect(((X + (d * 34)) - 4), (h - 123), 8, 8)
_M.lampAt(x, (X + (d * 34)), (h - 119), 60, "#ff3b2e", 0.8)
end
end
end
else
T_(60, 0, 180, h, 12, 0)
T_(460, 0, 340, h, 12, 1)
do
local y
y = (h - 200)
while true do
if not LT(y, (h - 20)) then break end
do
local k
k = ((h - y) / h)
T_((60 + (120 * (1 - k))), y, (460 - (120 * (1 - k))), y, 4, 0)
end
y = (y + 44)
end
end
x.strokeStyle = "#2a1830"
x.lineWidth = 3
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
x:beginPath()
x:moveTo(0, ((h - 180) + (k * 12)))
x:quadraticCurveTo(260, ((h - 120) + (k * 16)), 520, ((h - 176) + (k * 12)))
x:stroke()
end
k = k + 1
end
end
x.fillStyle = "#ffd23a"
x:fillRect(214, (h - 176), 92, 44)
x.fillStyle = "#1a1018"
x:fillRect(218, (h - 172), 84, 36)
_M.txt(x, "고압 위험", 260, (h - 147), 18, "#ffd23a")
_M.lampAt(x, 260, (h - 154), 90, "#ffd23a", 0.6)
end
end
x.fillStyle = "#3a2038"
x:fillRect(0, (h - 44), w_, 4)
x:fillRect(0, (h - 24), w_, 3)
do
local k
k = 6
while true do
if not LT(k, w_) then break end
do
x:fillRect(k, (h - 46), 5, 46)
end
k = (k + 52)
end
end
_M.stripe(x, 0, (h - 12), w_, 12, "#ffd23a", "#1a1018", 12)
end}, _K[42])
Object_assign(_M.ZART, OBJ({tunnel = function(x, w_, h, R, wall, v)
local B, pipe
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect(a, b, ww, hh)
end
B(wall, 0, 0, w_, h)
do
local k
k = 0
while true do
if not LT(k, w_) then break end
do
B(_M.shade(wall, (-0.3)), k, 0, 5, h)
B(_M.shade(wall, 0.16), (k + 5), 0, 3, h)
do
local _t409, _t410 = ITER(ARR({[0] = (h - 206), (h - 120), ((h - 40))}, 3)), 0
while _t410 < _t409.n do
local y
y = _t409[_t410]
_t410 = _t410 + 1
do
x.fillStyle = _M.shade(wall, (-0.36))
x:beginPath()
x:arc((k + 16), y, 3, 0, _M.TAU)
fill(x)
end
end
end
end
k = (k + 130)
end
end
pipe = function(y, r, c)
local q
q = x:createLinearGradient(0, (y - r), 0, (y + r))
q:addColorStop(0, _M.shade(c, (-0.1)))
q:addColorStop(0.3, _M.shade(c, 0.35))
q:addColorStop(1, _M.shade(c, (-0.55)))
x.fillStyle = q
x:fillRect(0, (y - r), w_, (r * 2))
end
pipe((h - 196), 13, "#c8641e")
pipe((h - 166), 8, "#3a8a9c")
do
local k
k = 50
while true do
if not LT(k, w_) then break end
do
B("#2a3236", k, (h - 212), 12, 62)
B("#ffb45a", (k + 2), (h - 204), 8, 3)
end
k = (k + 170)
end
end
do
local k
k = 0
while true do
if not LT(k, 5) then break end
do
x.strokeStyle = (ARR({[0] = "#15191c", "#20262a", "#3a2a20", "#1a2a30", ("#15191c")}, 5))[k]
x.lineWidth = 5
x:beginPath()
x:moveTo(0, ((h - 142) + (k * 7)))
do
local q
q = 0
while true do
if not LT(q, 4) then break end
do
x:quadraticCurveTo(((q * 130) + 65), (((h - 134) + (k * 7)) + (R() * 6)), ((q * 130) + 130), ((h - 142) + (k * 7)))
end
q = q + 1
end
end
x:stroke()
end
k = k + 1
end
end
do
local k
k = 130
while true do
if not LT(k, w_) then break end
do
B("#6a767a", (k - 4), (h - 150), 8, 46)
end
k = (k + 130)
end
end
if (v == 0) then
B("#20282c", 250, (h - 100), 96, 100)
B("#e8a02a", 254, (h - 96), 88, 92)
B("#1a1f22", 262, (h - 86), 72, 32)
do
local q
q = 0
while true do
if not LT(q, 5) then break end
do
B((ARR({[0] = "#ff4a30", "#4ad07a", "#ffd23a", "#4ad07a", ("#3a4246")}, 5))[q], (266 + (q * 14)), (h - 80), 8, 8)
end
q = q + 1
end
end
_M.txt(x, "고압 6.6kV", 298, (h - 62), 11, "#ffd23a")
x.fillStyle = "#1a1f22"
x:beginPath()
x:moveTo(298, (h - 48))
x:lineTo(316, (h - 16))
x:lineTo(280, (h - 16))
fill(x)
_M.txt(x, "!", 298, (h - 20), 22, "#ffd23a")
else
if (v == 1) then
x.fillStyle = "#0a1012"
x:beginPath()
x:arc(270, (h - 62), 62, 0, _M.TAU)
fill(x)
x.strokeStyle = "#8a9a9e"
x.lineWidth = 9
x:stroke()
do
local k
k = 0
while true do
if not LT(k, 8) then break end
do
local a
a = ((k / 8) * _M.TAU)
x.fillStyle = "#2a3438"
x:beginPath()
x:arc((270 + (Mcos(a) * 62)), ((h - 62) + (Msin(a) * 62)), 3.4, 0, _M.TAU)
fill(x)
end
k = k + 1
end
end
x.strokeStyle = "#4a5a5e"
x.lineWidth = 5
x:beginPath()
do
local k
k = (-40)
while true do
if not LE(k, 40) then break end
do
x:moveTo((270 + k), ((h - 62) - Msqrt((3600 - (k * k)))))
x:lineTo((270 + k), ((h - 62) + Msqrt((3600 - (k * k)))))
end
k = (k + 20)
end
end
x:stroke()
x.fillStyle = "rgba(90,190,210,.4)"
x:fillRect(236, (h - 22), 70, 22)
else
B("#ff8a1e", 200, (h - 100), 210, 34)
B("#14181a", 203, (h - 97), 204, 28)
_M.txt(x, "한강 하저 구간  수심 14m", 305, (h - 77), 15, "#ffb45a", "center", 190)
do
local k
k = 40
while true do
if not LT(k, 170) then break end
do
B("#7a868a", k, (h - 128), 4, 128)
end
k = (k + 26)
end
end
do
local y
y = (h - 116)
while true do
if not LT(y, h) then break end
do
B("#7a868a", 40, y, 108, 4)
end
y = (y + 20)
end
end
end
end
B("rgba(20,50,56,.42)", 0, (h - 46), w_, 46)
B("rgba(190,220,220,.25)", 0, (h - 47), w_, 2)
_M.stripe(x, 0, (h - 12), w_, 12, "#ff9a2e", "#1a1f22", 13)
do
local _t411, _t412 = ITER(ARR({[0] = 100, (360)}, 2)), 0
while _t412 < _t411.n do
local k
k = _t411[_t412]
_t412 = _t412 + 1
do
B("#2a3236", k, 0, 4, (h - 226))
B("#ffe6b0", (k - 14), (h - 228), 32, 8)
_M.lampAt(x, (k + 2), (h - 220), 130, "#ffc070", 0.9)
end
end
end
end, pier = function(x, w_, h, R, wall, v)
local B, buoy, river
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect(a, b, ww, hh)
end
buoy = function(X, Y, r)
x.lineWidth = (r * 0.5)
do
local k
k = 0
while true do
if not LT(k, 8) then break end
do
x.strokeStyle = (TN(MOD(k, 2)) and "#fff" or "#e0452e")
x:beginPath()
x:arc(X, Y, r, ((k * _M.TAU) / 8), ((((k + 1) * _M.TAU) / 8) + 0.02))
x:stroke()
end
k = k + 1
end
end
end
x:clearRect(0, 0, w_, h)
river = function()
local q
q = x:createLinearGradient(0, (h - 96), 0, h)
q:addColorStop(0, "#7f9ea8")
q:addColorStop(1, "#3f6472")
x.fillStyle = q
x:fillRect(0, (h - 96), w_, 96)
do
local k
k = 0
while true do
if not LT(k, 22) then break end
do
x.fillStyle = (TN(MOD(k, 3)) and "rgba(255,255,255,.22)" or "rgba(20,50,64,.3)")
x:fillRect((R() * w_), ((h - 92) + (R() * 70)), (18 + (R() * 50)), 2)
end
k = k + 1
end
end
B("#6a7a80", 0, (h - 128), (w_ * 0.36), 9)
B("#6a7a80", (w_ * 0.7), (h - 128), (w_ * 0.3), 9)
do
local _t413, _t414 = ITER(ARR({[0] = 30, 150, (420)}, 3)), 0
while _t414 < _t413.n do
local k
k = _t413[_t414]
_t414 = _t414 + 1
do
B("#5a6a70", k, (h - 120), 14, 34)
end
end
end
B("#c0563a", (w_ * 0.36), (h - 126), 14, 4)
B("#c0563a", ((w_ * 0.7) - 16), (h - 124), 16, 4)
end
if (v == 0) then
B(wall, 0, (h - 232), w_, 232)
B(_M.shade(wall, 0.3), 0, (h - 236), w_, 6)
B("#1f5f98", 0, (h - 74), w_, 74)
B("#fff", 0, (h - 78), w_, 4)
do
local k
k = 40
while true do
if not LT(k, w_) then break end
do
x.fillStyle = "#8a969a"
x:beginPath()
x:arc(k, (h - 142), 30, 0, _M.TAU)
fill(x)
x.fillStyle = "#22343e"
x:beginPath()
x:arc(k, (h - 142), 23, 0, _M.TAU)
fill(x)
x.fillStyle = "rgba(180,215,225,.5)"
x:beginPath()
x:arc((k - 7), (h - 149), 10, 0, _M.TAU)
fill(x)
if LT(R(), 0.4) then
_M.lampAt(x, k, (h - 142), 100, "#ffdf9a", 0.8)
end
end
k = (k + 118)
end
end
B("rgba(150,80,40,.35)", 62, (h - 228), 7, 120)
B("rgba(150,80,40,.3)", 330, (h - 228), 5, 90)
buoy(396, (h - 40), 20)
else
if (v == 1) then
river()
B("#e8ebe6", 380, (h - 232), 140, 232)
B("#1f5f98", 380, (h - 74), 140, 74)
B("#7a4a2c", 410, (h - 158), 72, 158)
B("#5a3420", 416, (h - 150), 60, 146)
x.fillStyle = "#c8b070"
x:beginPath()
x:arc(424, (h - 74), 4, 0, _M.TAU)
fill(x)
B("#fff", 380, (h - 184), 140, 20)
_M.txt(x, "선상 식당", 446, (h - 168), 15, "#1f5f98")
buoy(120, (h - 56), 21)
else
river()
do
local _t415, _t416 = ITER(ARR({[0] = 70, (330)}, 2)), 0
while _t416 < _t415.n do
local k
k = _t415[_t416]
_t416 = _t416 + 1
do
B("#c8ced0", k, (h - 226), 9, 226)
B("#c8ced0", (k - 4), (h - 228), 60, 8)
x.strokeStyle = "#5a4a3a"
x.lineWidth = 3
x:beginPath()
x:moveTo((k + 50), (h - 222))
x:lineTo((k + 40), (h - 150))
x:stroke()
end
end
end
x.fillStyle = "#e0702e"
x:beginPath()
x:moveTo(78, (h - 150))
x:lineTo(410, (h - 150))
x:quadraticCurveTo(396, (h - 94), 340, (h - 92))
x:lineTo(146, (h - 92))
x:quadraticCurveTo(96, (h - 96), 78, (h - 150))
fill(x)
B("#fff", 80, (h - 154), 330, 8)
_M.txt(x, "정원 25명", 244, (h - 112), 19, "#fff")
end
end
if T(v) then
x.strokeStyle = "#eef0ec"
x.lineWidth = 5
do
local _t417, _t418 = ITER(ARR({[0] = (h - 66), ((h - 40))}, 2)), 0
while _t418 < _t417.n do
local y
y = _t417[_t418]
_t418 = _t418 + 1
do
x:beginPath()
x:moveTo(0, y)
x:lineTo(((v == 1) and 380 or w_), y)
x:stroke()
end
end
end
do
local k
k = 8
while true do
if not LT(k, ((v == 1) and 380 or w_)) then break end
do
B("#eef0ec", k, (h - 70), 6, 70)
end
k = (k + 58)
end
end
B("#c89a5a", 0, (h - 73), ((v == 1) and 380 or w_), 6)
end
x.strokeStyle = "rgba(60,40,30,.8)"
x.lineWidth = 2
x:beginPath()
x:moveTo(0, 40)
x:quadraticCurveTo((w_ / 2), 110, w_, 40)
x:stroke()
do
local k
k = 0
while true do
if not LT(k, 9) then break end
do
local X, Y
X = (26 + (k * 58))
Y = (42 + (34 * (1 - Mpow(((X - (w_ / 2)) / (w_ / 2)), 2))))
x.fillStyle = (ARR({[0] = "#e0452e", "#f0e6d0", ("#1f6fae")}, 3))[MOD(k, 3)]
x:beginPath()
x:moveTo((X - 12), Y)
x:lineTo((X + 12), Y)
x:lineTo(X, (Y + 22))
fill(x)
end
k = k + 1
end
end
end}, _K[44]))
Object_assign(_M.ZART, OBJ({span = function(x, w_, h, R, wall, v)
local B, q, cable
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect(a, b, ww, hh)
end
x:clearRect(0, 0, w_, h)
q = x:createLinearGradient(0, (h - 104), 0, h)
q:addColorStop(0, "#b08a80")
q:addColorStop(1, "#4a5468")
x.fillStyle = q
x:fillRect(0, (h - 104), w_, 104)
do
local k
k = 0
while true do
if not LT(k, 26) then break end
do
x.fillStyle = (TN(MOD(k, 3)) and "rgba(255,214,160,.32)" or "rgba(30,34,54,.3)")
x:fillRect((R() * w_), ((h - 100) + (R() * 70)), (14 + (R() * 46)), 2)
end
k = k + 1
end
end
do
local k
k = 0
while true do
if not LT(k, 9) then break end
do
B("#6a6274", ((k * 62) + (R() * 20)), (((h - 104) - 14) - (R() * 34)), (30 + (R() * 18)), 50)
end
k = k + 1
end
end
cable = function(a, b, c, d)
x.strokeStyle = "#2c2832"
x.lineWidth = 5
x:beginPath()
x:moveTo(a, b)
x:quadraticCurveTo(((a + c) / 2), (Mmax(b, d) - 6), c, d)
x:stroke()
end
if (v == 0) then
B("#2a262e", 206, 0, 104, h)
B("#a8543a", 212, 0, 30, h)
B("#a8543a", 274, 0, 30, h)
B("#c8694a", 212, 0, 7, h)
B("#c8694a", 274, 0, 7, h)
do
local y
y = 30
while true do
if not LT(y, (h - 60)) then break end
do
B("#8a4430", 212, y, 92, 14)
x.strokeStyle = "#8a4430"
x.lineWidth = 6
x:beginPath()
x:moveTo(242, (y + 14))
x:lineTo(274, (y + 74))
x:moveTo(274, (y + 14))
x:lineTo(242, (y + 74))
x:stroke()
end
y = (y + 74)
end
end
cable(0, (h - 150), 258, 10)
cable(258, 10, w_, (h - 150))
do
local k
k = 20
while true do
if not LT(k, w_) then break end
do
local d
d = (Mabs((k - 258)) / 262)
if (Mabs((k - 258)) > 56) then
B("rgba(44,40,50,.8)", k, (20 + ((h - 170) * d)), 2, ((h - 80) - ((h - 170) * d)))
end
end
k = (k + 36)
end
end
_M.lampAt(x, 258, (h - 330), 120, "#ff5a3a", 1)
else
if (v == 1) then
cable(0, (h - 176), w_, (h - 176))
do
local k
k = 14
while true do
if not LT(k, w_) then break end
do
B("rgba(44,40,50,.8)", k, (h - 172), 2, 104)
end
k = (k + 36)
end
end
do
local _t419, _t420 = ITER(ARR({[0] = ARR({[0] = 60, ("#4a5a6a")}, 2), (ARR({[0] = 300, ("#8a4a3a")}, 2))}, 2)), 0
while _t420 < _t419.n do
local k, c1
local _t421 = _t419[_t420]
k = _t421[0]
c1 = _t421[1]
_t420 = _t420 + 1
do
B("#16141a", (k - 4), (h - 74), 176, 70)
B(c1, k, (h - 58), 168, 44)
x.fillStyle = c1
x:beginPath()
x:moveTo((k + 28), (h - 56))
x:lineTo((k + 48), (h - 86))
x:lineTo((k + 116), (h - 86))
x:lineTo((k + 140), (h - 56))
fill(x)
B("#2a3440", (k + 52), (h - 80), 28, 22)
B("#2a3440", (k + 86), (h - 80), 28, 22)
do
local _t422, _t423 = ITER(ARR({[0] = 34, (134)}, 2)), 0
while _t423 < _t422.n do
local o
o = _t422[_t423]
_t423 = _t423 + 1
do
x.fillStyle = "#121014"
x:beginPath()
x:arc((k + o), (h - 12), 15, 0, _M.TAU)
fill(x)
end
end
end
B("rgba(255,120,60,.5)", (k + 158), (h - 48), 10, 8)
end
end
end
else
cable(0, (h - 176), w_, (h - 176))
do
local k
k = 14
while true do
if not LT(k, w_) then break end
do
B("rgba(44,40,50,.8)", k, (h - 172), 2, 100)
end
k = (k + 36)
end
end
B("#2a262e", 60, (h - 216), 8, 216)
B("#2a262e", 420, (h - 216), 8, 216)
B("#1f5a3e", 40, (h - 214), 410, 54)
x.strokeStyle = "#fff"
x.lineWidth = 3
x:strokeRect(46, (h - 208), 398, 42)
_M.txt(x, "북쪽 대피소  ↑  2.1km", 245, (h - 179), 24, "#fff", "center", 380)
do
local _t424, _t425 = ITER(ARR({[0] = 30, 200, (370)}, 3)), 0
while _t425 < _t424.n do
local k
k = _t424[_t425]
_t425 = _t425 + 1
do
_M.stripe(x, k, (h - 62), 130, 24, "#d8482e", "#f0e6d8", 14)
B("#4a4650", (k + 14), (h - 38), 8, 38)
B("#4a4650", (k + 108), (h - 38), 8, 38)
end
end
end
end
end
B("#d8c8a8", 0, (h - 74), w_, 5)
do
local k
k = 8
while true do
if not LT(k, w_) then break end
do
B("#8a7e76", k, (h - 72), 6, 72)
end
k = (k + 46)
end
end
B("#6a6068", 0, (h - 40), w_, 4)
end, flats = function(x, w_, h, R, wall, v)
local B, door, win
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect(a, b, ww, hh)
end
x:clearRect(0, 0, w_, h)
door = function(k, n)
B("#2a2622", (k - 5), (h - 176), 92, 176)
B("#5a7a6a", k, (h - 171), 82, 171)
B("#6f9080", (k + 4), (h - 167), 74, 4)
B("#4a6858", (k + 8), (h - 150), 66, 60)
B("#4a6858", (k + 8), (h - 80), 66, 60)
B("#c8c0a8", (k + 26), (h - 160), 30, 13)
_M.txt(x, S(n), (k + 41), (h - 149), 11, "#2a2622")
B("#d8c878", (k + 68), (h - 92), 5, 14)
if LT(R(), 0.6) then
B("#f0e4c4", (k + 14), (h - 128), 26, 34)
B("#c0402c", (k + 14), (h - 128), 26, 7)
end
if LT(R(), 0.4) then
x.strokeStyle = "rgba(150,34,40,.75)"
x.lineWidth = 6
x:beginPath()
x:moveTo((k + 14), (h - 140))
x:lineTo((k + 68), (h - 40))
x:moveTo((k + 68), (h - 140))
x:lineTo((k + 14), (h - 40))
x:stroke()
end
end
win = function(k)
B("#3a3630", (k - 4), (h - 168), 88, 74)
B("#1e2a32", k, (h - 164), 80, 66)
if LT(R(), 0.45) then
B("rgba(255,214,140,.75)", k, (h - 164), 80, 66)
_M.lampAt(x, (k + 40), (h - 130), 120, "#ffd890", 0.9)
x.fillStyle = "rgba(40,24,30,.8)"
x:beginPath()
x:arc((k + 50), (h - 120), 9, 0, _M.TAU)
fill(x)
x:fillRect((k + 38), (h - 112), 24, 16)
end
do
local q
q = 0
while true do
if not LT(q, 6) then break end
do
B("#a8aeb0", ((k + 6) + (q * 14)), (h - 164), 3, 66)
end
q = q + 1
end
end
end
if LT(v, 2) then
local n, f
B(wall, 0, (h - 236), w_, 236)
B(_M.shade(wall, 0.25), 0, (h - 240), w_, 6)
B(_M.shade(wall, (-0.24)), 0, (h - 60), w_, 60)
B(_M.shade(wall, (-0.4)), 0, (h - 64), w_, 4)
n = I0((R() * 10))
f = (9 + I0((R() * 6)))
if (v == 0) then
door(40, (S(f) .. "0" .. S((1 + MOD(n, 4)))))
win(170)
door(300, (S(f) .. "0" .. S((2 + MOD(n, 4)))))
win(424)
else
win(20)
door(140, (S(f) .. "0" .. S((3 + MOD(n, 4)))))
B("#8a6a48", 262, (h - 70), 60, 70)
B("#6a4e34", 266, (h - 66), 52, 30)
B("#3a6a9a", 336, (h - 44), 7, 44)
B("#1a1a20", 326, (h - 8), 34, 8)
win(384)
do
local q
q = 0
while true do
if not LT(q, 4) then break end
do
x.fillStyle = (ARR({[0] = "#c0563a", "#d8cbb4", "#a86a3a", ("#c0563a")}, 4))[q]
x:beginPath()
x:moveTo((232 + (q * 8)), h)
x:lineTo((236 + (q * 8)), (h - 16))
x:lineTo((250 + (q * 4)), (h - 16))
x:lineTo((252 + (q * 4)), h)
fill(x)
x.fillStyle = "#6a8a4a"
x:fillRect((236 + (q * 6)), (h - 30), 4, 14)
end
q = q + 1
end
end
end
do
local _t426, _t427 = ITER(ARR({[0] = 130, (390)}, 2)), 0
while _t427 < _t426.n do
local k
k = _t426[_t427]
_t427 = _t427 + 1
do
B("rgba(110,80,50,.3)", k, (h - 232), 6, 150)
end
end
end
else
do
local q
q = 0
while true do
if not LT(q, 2) then break end
do
local X, H0
X = (30 + (q * 250))
H0 = (232 - (q * 26))
B((T(q) and "#a89c88" or "#b8ac96"), X, (h - H0), 210, H0)
_M.txt(x, ("10" .. S((3 + q)) .. "동"), (X + 105), ((h - H0) + 26), 20, "#6a5a48")
do
local yy
yy = ((h - H0) + 40)
while true do
if not LT(yy, (h - 74)) then break end
do
do
local xx
xx = (X + 12)
while true do
if not LT(xx, (X + 194)) then break end
do
B((LT(R(), 0.16) and "#ffd890" or "#4a5862"), xx, yy, 22, 15)
if LT(R(), 0.12) then
B((ARR({[0] = "#c0563a", "#e8e0d0", ("#4a7aa0")}, 3))[I0((R() * 3))], (xx + 2), (yy + 13), 12, 10)
end
end
xx = (xx + 32)
end
end
end
yy = (yy + 26)
end
end
end
q = q + 1
end
end
x.strokeStyle = "#d8d0bc"
x.lineWidth = 5
do
local _t428, _t429 = ITER(ARR({[0] = (h - 72), ((h - 14))}, 2)), 0
while _t429 < _t428.n do
local y
y = _t428[_t429]
_t429 = _t429 + 1
do
x:beginPath()
x:moveTo(0, y)
x:lineTo(w_, y)
x:stroke()
end
end
end
do
local k
k = 6
while true do
if not LT(k, w_) then break end
do
B("#c8c0ac", k, (h - 72), 5, 62)
end
k = (k + 22)
end
end
x.strokeStyle = "#4a4038"
x.lineWidth = 2
x:beginPath()
x:moveTo(0, (h - 176))
x:quadraticCurveTo((w_ / 2), (h - 158), w_, (h - 176))
x:stroke()
do
local k
k = 0
while true do
if not LT(k, 6) then break end
do
local X
X = (40 + (k * 82))
x.fillStyle = (ARR({[0] = "#c8483a", "#e8e0d0", "#4a7aa0", "#d8a84a", "#e8e0d0", ("#6a8a5a")}, 6))[k]
x:fillRect(X, (h - 168), 34, (44 + (MOD(k, 3) * 8)))
end
k = k + 1
end
end
end
end, school = function(x, w_, h, R, wall, v)
local B
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect(a, b, ww, hh)
end
B(wall, 0, 0, w_, h)
B("#7fa88a", 0, (h - 74), w_, 74)
B("#5a8468", 0, (h - 78), w_, 5)
B(_M.shade(wall, (-0.2)), 0, (h - 212), w_, 5)
if (v == 0) then
B("#7a5030", 28, (h - 186), 236, 96)
B("#2f6a4a", 34, (h - 180), 224, 84)
_M.txt(x, "우리 반 그림", 146, (h - 164), 13, "#fff4d0")
do
local q
q = 0
while true do
if not LT(q, 6) then break end
do
local X, Y
X = (44 + (q * 36))
Y = ((h - 156) + (MOD(q, 2) * 6))
B("#fbf6e6", X, Y, 28, 36)
x.fillStyle = (ARR({[0] = "#e8a02a", "#d8482e", "#4a8ac0", "#6aa85a", "#c86aa0", ("#8a6ac0")}, 6))[q]
x:beginPath()
x:arc((X + 14), (Y + 13), 6, 0, _M.TAU)
fill(x)
x:fillRect((X + 9), (Y + 20), 10, 11)
end
q = q + 1
end
end
B("#8a5a34", 320, (h - 166), 80, 166)
B("#a8744a", 326, (h - 160), 68, 160)
B("#dfe8e8", 338, (h - 148), 44, 50)
B("#fff", 324, (h - 186), 72, 17)
_M.txt(x, (S((1 + I0((R() * 6)))) .. "학년 " .. S((1 + I0((R() * 4)))) .. "반"), 360, (h - 173), 13, "#2f6a4a")
else
if (v == 1) then
do
local k
k = 14
while true do
if not LT(k, (w_ - 90)) then break end
do
local g2
B("#6a4a30", k, (h - 196), 156, 104)
B("#8fc0d4", (k + 6), (h - 190), 144, 92)
g2 = x:createLinearGradient(0, (h - 190), 0, (h - 98))
g2:addColorStop(0, "rgba(255,255,255,.1)")
g2:addColorStop(1, "rgba(255,240,200,.7)")
x.fillStyle = g2
x:fillRect((k + 6), (h - 190), 144, 92)
B("#6a4a30", (k + 76), (h - 196), 5, 104)
B("#6a4a30", k, (h - 146), 156, 4)
B("#5a7a5a", (k + 20), (h - 112), 46, 14)
B("#5a7a5a", (k + 96), (h - 118), 40, 20)
_M.lampAt(x, (k + 78), (h - 140), 150, "#fff0c8", 0.6)
if LT(R(), 0.6) then
x.strokeStyle = "#c8b088"
x.lineWidth = 9
x:beginPath()
x:moveTo((k + 4), (h - 184))
x:lineTo((k + 150), (h - 104))
x:moveTo((k + 150), (h - 184))
x:lineTo((k + 4), (h - 108))
x:stroke()
end
end
k = (k + 172)
end
end
else
do
local r
r = 0
while true do
if not LT(r, 4) then break end
do
do
local q
q = 0
while true do
if not LT(q, 9) then break end
do
local X, Y
X = (20 + (q * 34))
Y = ((h - 150) + (r * 34))
B("#7a5030", X, Y, 34, 34)
B("#4a3020", (X + 3), (Y + 3), 28, 28)
if LT(R(), 0.55) then
B((ARR({[0] = "#e8e0d0", "#d8482e", "#4a8ac0", ("#e8a02a")}, 4))[I0((R() * 4))], (X + 6), (Y + 21), 19, 8)
end
end
q = q + 1
end
end
end
r = r + 1
end
end
B("#fff", 350, (h - 192), 150, 34)
B("#2f8a5a", 354, (h - 188), 142, 26)
_M.txt(x, "대피소 ←  조용히", 425, (h - 170), 14, "#fff", "center", 134)
B("#c8c8c0", 384, (h - 120), 80, 40)
do
local _t430, _t431 = ITER(ARR({[0] = 396, 424, (452)}, 3)), 0
while _t431 < _t430.n do
local k
k = _t430[_t431]
_t431 = _t431 + 1
do
B("#8a949a", (k - 2), (h - 142), 5, 22)
end
end
end
B("#9ab0b8", 380, (h - 126), 88, 7)
end
end
do
local _t432, _t433 = ITER(ARR({[0] = 90, (350)}, 2)), 0
while _t433 < _t432.n do
local k
k = _t432[_t433]
_t433 = _t433 + 1
do
B("#e8e4d4", k, 0, 60, (h - 226))
B("#fffbe8", (k + 4), (h - 228), 52, 7)
_M.lampAt(x, (k + 30), (h - 224), 140, "#fff2cc", 0.7)
end
end
end
end}, _K[45]))
_M.post = function(x, w_, h, z)
local B, X
B = function(c, a, b, ww, hh)
x.fillStyle = c
x:fillRect(a, b, ww, hh)
end
X = 4
if (z == "mart") then
do
local k
k = 0
while true do
if not LT(k, w_) then break end
do
B((TN(MOD((k / 16), 2)) and "#fff" or "#e0322a"), k, (h - 14), 16, 14)
end
k = (k + 16)
end
end
B("#ffe24a", X, 0, 26, h)
_M.stripe(x, X, (h - 210), 26, 196, "#e0322a", "#fff", 14)
else
if (z == "metro") then
B("#0c1c18", 0, (h - 16), w_, 16)
B("#ffd21f", 0, (h - 16), w_, 4)
B("#dfeee6", X, 0, 28, h)
do
local y
y = (h - 206)
while true do
if not LT(y, h) then break end
do
B("#8ab09c", X, y, 28, 1.4)
end
y = (y + 13)
end
end
B("#ffd21f", X, (h - 158), 28, 32)
x.fillStyle = "#1fa860"
x:beginPath()
x:arc((X + 14), (h - 142), 12, 0, _M.TAU)
fill(x)
_M.txt(x, "2", (X + 14), (h - 136), 17, "#fff")
else
if (z == "hospital") then
B("#10b5a4", 0, (h - 16), w_, 16)
B("#fff", 0, (h - 18), w_, 3)
B("#f4ffff", X, 0, 28, h)
B("#8fe0d8", (X + 23), 0, 5, h)
B("#ff3b52", X, (h - 168), 28, 28)
_M.cross(x, (X + 14), (h - 154), 9, "#fff")
else
if (z == "span") then
_M.stripe(x, 0, (h - 12), w_, 12, "#ffd23a", "#1a1018", 12)
B("#a8543a", X, 0, 28, h)
B("#c8694a", X, 0, 6, h)
do
local y
y = (h - 210)
while true do
if not LT(y, h) then break end
do
x.fillStyle = "#6a3424"
x:beginPath()
x:arc((X + 17), y, 3, 0, _M.TAU)
fill(x)
end
y = (y + 34)
end
end
else
if (z == "flats") then
B("#5a5448", 0, (h - 13), w_, 13)
B("#d8cbb4", X, 0, 28, h)
B("#b8aa90", (X + 22), 0, 6, h)
B("#3a7a5a", (X + 3), (h - 172), 19, 30)
_M.txt(x, "14", (X + 12), (h - 152), 12, "#fff")
else
if (z == "school") then
B("#5a8468", 0, (h - 15), w_, 15)
B("#ece4c6", X, 0, 28, h)
B("#7fa88a", X, (h - 74), 28, 74)
B("#e8a02a", (X + 4), (h - 168), 20, 20)
_M.starP(x, (X + 14), (h - 158), 8, "#fff")
else
if (z == "tunnel") then
_M.stripe(x, 0, (h - 12), w_, 12, "#ff9a2e", "#1a1f22", 13)
B("#4a5a5e", X, 0, 30, h)
B("#6a7c80", (X + 3), 0, 4, h)
B("#c8641e", (X + 11), 0, 11, h)
do
local y
y = (h - 206)
while true do
if not LT(y, h) then break end
do
B("#1a1f22", (X + 8), y, 17, 6)
end
y = (y + 58)
end
end
else
if (z == "pier") then
B("#1f5f98", 0, (h - 16), w_, 16)
B("#fff", 0, (h - 19), w_, 3)
B("#eef0ec", X, 0, 28, h)
B("#1f5f98", X, (h - 170), 28, 34)
B("#e0452e", (X + 11), (h - 164), 6, 22)
B("#e0452e", (X + 4), (h - 156), 20, 6)
else
if (z == "police") then
B("#101c4a", 0, (h - 16), w_, 16)
B("#ffcf3a", 0, (h - 18), w_, 3)
B("#1a2f74", X, 0, 28, h)
B("#4a6ccc", (X + 2), 0, 3, h)
_M.starP(x, (X + 14), (h - 152), 13, "#ffcf3a")
B("#ffcf3a", X, (h - 130), 28, 2)
else
if (z == "tower") then
_M.stripe(x, 0, (h - 12), w_, 12, "#ffd23a", "#1a1018", 12)
do
local y, k
y = 0
k = 0
while true do
if not LT(y, h) then break end
do
B((TN(MOD(k, 2)) and "#fff0e6" or "#e0382a"), X, y, 9, 34)
end
y = (y + 34)
k = k + 1
end
end
do
local y, k
y = 0
k = 1
while true do
if not LT(y, h) then break end
do
B((TN(MOD(k, 2)) and "#fff0e6" or "#e0382a"), (X + 20), y, 9, 34)
end
y = (y + 34)
k = k + 1
end
end
x.strokeStyle = "#a82a20"
x.lineWidth = 3
do
local y
y = (h - 210)
while true do
if not LT(y, h) then break end
do
x:beginPath()
x:moveTo((X + 8), y)
x:lineTo((X + 21), (y + 34))
x:moveTo((X + 21), y)
x:lineTo((X + 8), (y + 34))
x:stroke()
end
y = (y + 34)
end
end
else
do
local k
k = 0
while true do
if not LT(k, w_) then break end
do
B("#a8563c", k, (h - 14), 17, 6)
B("#8f4430", (k + 9), (h - 7), 17, 6)
end
k = (k + 18)
end
end
B("#b0603f", X, 0, 28, h)
do
local y, k
y = (h - 210)
k = 0
while true do
if not LT(y, h) then break end
do
B("#8a4530", X, y, 28, 1.4)
B("#8a4530", (X + (TN(MOD(k, 2)) and 9 or 19)), y, 1.4, 9)
end
y = (y + 9)
k = k + 1
end
end
end
end
end
end
end
end
end
end
end
end
end
_M.TAUx = 6.2832
_M.carBody = function(c1, open, lit, taxi)
local hi, lo, md
hi = _M.shade(c1, 0.32)
lo = _M.shade(c1, (-0.38))
md = _M.shade(c1, (-0.16))
_M.g.fillStyle = "rgba(0,0,0,.4)"
_M.g:fillRect((-56), (-4), 112, 4)
_M.g.fillStyle = c1
_M.g:beginPath()
_M.g:moveTo((-58), (-9))
_M.g:lineTo((-58), (-24))
_M.g:lineTo((-54), (-29))
_M.g:lineTo((-34), (-32))
_M.g:lineTo((-19), (-51))
_M.g:lineTo(22, (-51))
_M.g:lineTo(38, (-32))
_M.g:lineTo(54, (-28))
_M.g:lineTo(59, (-22))
_M.g:lineTo(59, (-9))
fill(_M.g)
_M.g.fillStyle = md
_M.g:fillRect((-58), (-19), 117, 10)
_M.g.fillStyle = lo
_M.g:fillRect((-58), (-12), 117, 4)
_M.g.fillStyle = hi
_M.g:fillRect((-19), (-51), 41, 2)
_M.g:fillRect((-52), (-29), 18, 1.6)
_M.g:fillRect(38, (-31), 15, 1.6)
_M.g:fillRect((-56), (-20), 113, 1.4)
_M.g.fillStyle = "#141824"
_M.g:beginPath()
_M.g:moveTo((-30), (-32))
_M.g:lineTo((-16), (-48))
_M.g:lineTo((-1), (-48))
_M.g:lineTo((-1), (-32))
_M.g:moveTo(3, (-32))
_M.g:lineTo(3, (-48))
_M.g:lineTo(20, (-48))
_M.g:lineTo(33, (-32))
fill(_M.g)
_M.g.fillStyle = "#3c5068"
_M.g:beginPath()
_M.g:moveTo((-20), (-40))
_M.g:lineTo((-13), (-48))
_M.g:lineTo((-7), (-48))
_M.g:lineTo((-17), (-36))
fill(_M.g)
_M.g:fillRect(6, (-46), 4, 5)
_M.g.fillStyle = "#8fb0c4"
_M.g:fillRect((-14), (-46), 3, 2)
_M.g.strokeStyle = lo
_M.g.lineWidth = 1.4
_M.g:beginPath()
_M.g:moveTo(1, (-32))
_M.g:lineTo(1, (-12))
_M.g:moveTo((-28), (-30))
_M.g:lineTo((-26), (-14))
_M.g:moveTo(32, (-30))
_M.g:lineTo(30, (-14))
_M.g:stroke()
_M.g.fillStyle = lo
_M.g:fillRect((-10), (-27), 7, 2)
_M.g:fillRect(20, (-27), 7, 2)
if T(taxi) then
_M.g.fillStyle = "#17131c"
do
local k
k = (-50)
while true do
if not LT(k, 50) then break end
do
_M.g:fillRect(k, (-24), 6, 3)
end
k = (k + 12)
end
end
_M.g.fillStyle = (T(lit) and "#fff3b0" or "#e9d9a0")
_M.g:fillRect((-8), (-57), 18, 6)
_M.g.fillStyle = "#17131c"
_M.g:fillRect((-8), (-52), 18, 1)
end
_M.g.fillStyle = (T(lit) and "#fff6c0" or "#c9c2a8")
_M.g:fillRect(54, (-26), 5, 5)
_M.g.fillStyle = (T(lit) and "#ff6a4a" or "#8a2a28")
_M.g:fillRect((-58), (-26), 4, 6)
_M.g.fillStyle = "#6b6672"
_M.g:fillRect((-60), (-13), 5, 3)
_M.g:fillRect(56, (-13), 5, 3)
_M.g.fillStyle = "#8a5a3a"
_M.g:fillRect((-46), (-16), 6, 2)
_M.g:fillRect((-42), (-14), 3, 3)
_M.g:fillRect(12, (-13), 7, 2)
if T(open) then
_M.g.fillStyle = "#0d0a12"
_M.g:beginPath()
_M.g:moveTo(38, (-31))
_M.g:lineTo(53, (-28))
_M.g:lineTo(53, (-25))
_M.g:lineTo(38, (-27))
fill(_M.g)
_M.g.fillStyle = md
_M.g:beginPath()
_M.g:moveTo(38, (-31))
_M.g:lineTo(52, (-54))
_M.g:lineTo(57, (-52))
_M.g:lineTo(45, (-29))
fill(_M.g)
end
do
local _t434, _t435 = ITER(ARR({[0] = (-37), (37)}, 2)), 0
while _t435 < _t434.n do
local k
k = _t434[_t435]
_t435 = _t435 + 1
do
_M.g.fillStyle = "#0c0a10"
_M.g:beginPath()
_M.g:arc(k, (-9), 11, 0, _M.TAUx)
fill(_M.g)
_M.g.fillStyle = "#26222c"
_M.g:beginPath()
_M.g:arc(k, (-9), 8, 0, _M.TAUx)
fill(_M.g)
_M.g.fillStyle = "#8c8794"
_M.g:beginPath()
_M.g:arc(k, (-9), 4.4, 0, _M.TAUx)
fill(_M.g)
_M.g.fillStyle = "#c9c4d0"
_M.g:fillRect((k - 2), (-12), 3, 2)
_M.g.fillStyle = "#2b2630"
_M.g:fillRect((k - 1), (-10), 2, 2)
end
end
end
end
_M.palLook = function(k)
local _t436
if T(_M.D.FOLK[k].past) then
_t436 = _M.V.kit(k)
else
_t436 = _M.D.FOLK[k].look
end
return _t436
end
_M.FKC = OBJ({guard = "#b9d6e6", haste = "#ffe14d", drain = "#ff8fb4", chain = "#7fd4ff", refund = "#c9a2ff", burn = "#ffa64a", echo = "#8df0c8"}, _K[46])
_M.limb = function(c, x1, y1, a1, l1, a2, l2, w_, col, col2)
local x2, y2, x3, y3
x2 = (x1 + (Msin(a1) * l1))
y2 = (y1 + (Mcos(a1) * l1))
x3 = (x2 + (Msin(a2) * l2))
y3 = (y2 + (Mcos(a2) * l2))
c.lineCap = "round"
c.lineJoin = "round"
c.lineWidth = w_
c.strokeStyle = col
c:beginPath()
c:moveTo(x1, y1)
c:lineTo(x2, y2)
c:stroke()
do
local _t437 = col2
if not T(_t437) then
_t437 = col
end
c.strokeStyle = _t437
end
c.lineWidth = (w_ * 0.8)
c:beginPath()
c:moveTo(x2, y2)
c:lineTo(x3, y3)
c:stroke()
do
return ARR({[0] = x3, (y3)}, 2)
end
end
_M.lg = function(c, x0, x1, l)
local q
q = c:createLinearGradient(x0, 0, x1, 0)
forEach(l, function(k, i)
return q:addColorStop((i / (LEN(l) - 1)), k)
end)
do
return q
end
end
_M.poly = function(c, col, l)
c.fillStyle = col
c:beginPath()
do
local i
i = 0
while true do
if not LT(i, LEN(l)) then break end
do
c:lineTo(l[i], l[(i + 1)])
end
i = (i + 2)
end
end
fill(c)
end
_M.V.decoOf = function(p)
local m, n
m = _M.E.gearOf(p, "melee")
n = _M.E.gearOf(p, "gun")
do
local _t441
if ((T(m) and T(m.fit)) or (T(n) and T(n.fit))) then
local _t438 = m
if T(_t438) then
_t438 = m.fit
end
local _t440 = _t438
local _t439 = n
if T(_t439) then
_t439 = n.fit
end
_t441 = OBJ({melee = _t440, gun = _t439}, _K[47])
else
_t441 = nil
end
return _t441
end
end
_M.FIT = OBJ({hardhat = ARR({[0] = ARR({[0] = "#f4f1e6", "#c9c2ac", ("#ff5a3c")}, 3), ARR({[0] = "#ffcf33", "#c9871a", ("#2a2430")}, 3), (ARR({[0] = "#3f8fd9", "#26598c", ("#ffffff")}, 3))}, 3), gasmask = ARR({[0] = ARR({[0] = "#39434a", "#1a2025", ("#9fe0ff")}, 3), ARR({[0] = "#4c4a34", "#26251a", ("#ffd06a")}, 3), (ARR({[0] = "#4a2f36", "#241519", ("#ff8f7a")}, 3))}, 3), goggles = ARR({[0] = ARR({[0] = "#20262e", "#3a4652", ("#7dff9a")}, 3), ARR({[0] = "#3a2a20", "#5a4232", ("#ffb43c")}, 3), (ARR({[0] = "#2a2040", "#483a68", ("#7fd0ff")}, 3))}, 3), beanie = ARR({[0] = ARR({[0] = "#b5423c", "#d9655a", ("#ffe0c8")}, 3), ARR({[0] = "#2f6f62", "#4a9a88", ("#ffe08a")}, 3), (ARR({[0] = "#4a4a7a", "#6e6ea6", ("#ffffff")}, 3))}, 3), jacket = ARR({[0] = ARR({[0] = "#e07a2c", "#a8521a", ("#fff0b0")}, 3), ARR({[0] = "#4a6a3a", "#33492a", ("#ffc25a")}, 3), (ARR({[0] = "#7a3040", "#561f2c", ("#f0dcc0")}, 3))}, 3), vest = ARR({[0] = ARR({[0] = "#2c3645", "#7488a0", ("#dce8f4")}, 3), ARR({[0] = "#5a6034", "#959c5c", ("#f0ecb8")}, 3), (ARR({[0] = "#4a2c30", "#8a565a", ("#ff7a5c")}, 3))}, 3), padding = ARR({[0] = ARR({[0] = "#d4d8e0", "#8d95a4", ("#ff4a30")}, 3), ARR({[0] = "#22242c", "#454a58", ("#ffd23c")}, 3), (ARR({[0] = "#2f5fc0", "#1c3a7a", ("#ffffff")}, 3))}, 3), raincoat = ARR({[0] = ARR({[0] = "#f0cc3a", "#b8941e", ("#4a4030")}, 3), ARR({[0] = "#3fae9a", "#26776a", ("#e8fff6")}, 3), (ARR({[0] = "#e2e6ea", "#9aa6b0", ("#ff5a48")}, 3))}, 3), work = ARR({[0] = ARR({[0] = "#e0a83c", "#8a5f1c", ("#fff2c8")}, 3), ARR({[0] = "#d8d2c4", "#8f8876", ("#ff5a3c")}, 3), (ARR({[0] = "#c0563a", "#7a3020", ("#ffd9a0")}, 3))}, 3), leather = ARR({[0] = ARR({[0] = "#7a4a2a", "#4a2a16", ("#d9a060")}, 3), ARR({[0] = "#2c2024", "#121014", ("#b0a0a8")}, 3), (ARR({[0] = "#a03a34", "#601e1c", ("#ffd0a0")}, 3))}, 3), tactical = ARR({[0] = ARR({[0] = "#4d5f45", "#2c3828", ("#a8c890")}, 3), ARR({[0] = "#3a4048", "#1c2026", ("#8fd0ff")}, 3), (ARR({[0] = "#8a7350", "#54442c", ("#f0dcb0")}, 3))}, 3), rubber = ARR({[0] = ARR({[0] = "#ff6a52", "#c23a28", ("#ffd0c8")}, 3), ARR({[0] = "#ffd23c", "#b88a10", ("#fff6c8")}, 3), (ARR({[0] = "#4ab8e8", "#22749c", ("#d8f4ff")}, 3))}, 3), cargo = ARR({[0] = ARR({[0] = "#6b6a42", "#4a4a2c", ("#8f8e5c")}, 3), ARR({[0] = "#8a7350", "#604e34", ("#b0966c")}, 3), (ARR({[0] = "#3d4650", "#272e36", ("#5c6874")}, 3))}, 3), knee = ARR({[0] = ARR({[0] = "#2c2e3a", "#8d97a5", ("#d8e0ea")}, 3), ARR({[0] = "#3a2c2c", "#ff7a3c", ("#ffd0a0")}, 3), (ARR({[0] = "#26382f", "#ffd23c", ("#fff4b8")}, 3))}, 3), denim = ARR({[0] = ARR({[0] = "#3d5f92", "#2a4468", ("#9dbbe4")}, 3), ARR({[0] = "#22314e", "#15203a", ("#6c86b8")}, 3), (ARR({[0] = "#8fb0d0", "#5e80a4", ("#ffffff")}, 3))}, 3), boots = ARR({[0] = ARR({[0] = "#8a5a30", "#4a2e18", ("#ffcf6a")}, 3), ARR({[0] = "#26222a", "#0e0c12", ("#c8c8d0")}, 3), (ARR({[0] = "#c98a3a", "#7a4e1c", ("#3a2a20")}, 3))}, 3), sneakers = ARR({[0] = ARR({[0] = "#f4f2fa", "#ff4a3c", ("#ffffff")}, 3), ARR({[0] = "#22242c", "#35f0c2", ("#ffffff")}, 3), (ARR({[0] = "#3f6ff0", "#ffd23c", ("#ffffff")}, 3))}, 3), hiking = ARR({[0] = ARR({[0] = "#6d7a3c", "#b03a2a", ("#e8d8a0")}, 3), ARR({[0] = "#8a4a34", "#3a5a6a", ("#f0c890")}, 3), (ARR({[0] = "#5a5a66", "#ff8a3c", ("#dcdce8")}, 3))}, 3), soft = ARR({[0] = ARR({[0] = "#4a5a78", "#2c3850", ("#a8bcd8")}, 3), ARR({[0] = "#3a3a40", "#1e1e24", ("#8a8a96")}, 3), (ARR({[0] = "#7a5a7a", "#4a344a", ("#d8b8d8")}, 3))}, 3), watch = ARR({[0] = ARR({[0] = "#d8dce4", "#3a2a24", ("#7fe8ff")}, 3)}, 1), photo = ARR({[0] = ARR({[0] = "#f4ead8", "#8fb0c0", ("#c97a6a")}, 3)}, 1), lighter = ARR({[0] = ARR({[0] = "#d9b45a", "#8a6a24", ("#ff8a2c")}, 3)}, 1), coin = ARR({[0] = ARR({[0] = "#ffcf3a", "#a87812", ("#fff4b0")}, 3)}, 1), whistle = ARR({[0] = ARR({[0] = "#ff4a3c", "#a01c14", ("#ffd0c8")}, 3)}, 1)}, _K[48])
_M.OWN = OBJ({scoot = ARR({[0] = "#ffd52e", "#1fb5a2", ("#bdf6ff")}, 3), courier = ARR({[0] = "#1fb5a2", "#0f4a48", ("#ffd52e")}, 3), halfg = ARR({[0] = "#23222e", "#1fb5a2", ("#ffd52e")}, 3), tights = ARR({[0] = "#23222e", "#15141c", ("#2fe0c0")}, 3), aircush = ARR({[0] = "#ffffff", "#ff5a36", ("#ffd52e")}, 3), invoice = ARR({[0] = "#fff6dc", "#c9b98c", ("#1fb5a2")}, 3), rescue = ARR({[0] = "#ffffff", "#e4332f", ("#fff3a8")}, 3), medcoat = ARR({[0] = "#f6f3ee", "#c9c6d2", ("#e4332f")}, 3), latex = ARR({[0] = "#5ad0e8", "#ffffff", ("#d8f7ff")}, 3), resq = ARR({[0] = "#1f2a48", "#e4332f", ("#e9eef6")}, 3), duty = ARR({[0] = "#e4332f", "#8f1a1a", ("#ffffff")}, 3), steth = ARR({[0] = "#39424e", "#d8dee8", ("#e4332f")}, 3), weld = ARR({[0] = "#39414b", "#1c2127", ("#7dff6a")}, 3), plate = ARR({[0] = "#6b7480", "#3c444e", ("#ff9a3c")}, 3), iron = ARR({[0] = "#8a93a0", "#4a525d", ("#ffb04a")}, 3), chaps = ARR({[0] = "#6a4426", "#3c444e", ("#a8b2be")}, 3), steelt = ARR({[0] = "#5a3a20", "#22252b", ("#c4ccd6")}, 3), tape = ARR({[0] = "#ffd23c", "#2a2430", ("#ffffff")}, 3)}, _K[49])
_M.PAL = OBJ({hajun = ARR({[0] = ARR({[0] = "#1fb5a2", "#0f4a48", ("#ffd52e")}, 3), ARR({[0] = "#ffd52e", "#1d6f68", ("#23222e")}, 3), (ARR({[0] = "#2b3440", "#1fb5a2", ("#ffd52e")}, 3))}, 3), soyul = ARR({[0] = ARR({[0] = "#f6f3ee", "#b8b6c6", ("#e4332f")}, 3), ARR({[0] = "#e4332f", "#f6f3ee", ("#ffffff")}, 3), (ARR({[0] = "#2c3b66", "#e4332f", ("#f6f3ee")}, 3))}, 3), taesik = ARR({[0] = ARR({[0] = "#d9641c", "#5a3218", ("#ffd08a")}, 3), ARR({[0] = "#6b7480", "#3a4048", ("#ff9a3c")}, 3), (ARR({[0] = "#7a5432", "#3e2a18", ("#e8c08a")}, 3))}, 3)}, _K[50])
_M.LEGP = OBJ({hajun = ARR({[0] = "#23222e", "#343446", ("#1f3f44")}, 3), soyul = ARR({[0] = "#1f2a48", "#34406a", ("#3a2436")}, 3), taesik = ARR({[0] = "#4a3a2c", "#5e4a34", ("#3a3a3e")}, 3)}, _K[50])
_M.KEEP = OBJ({watch = 1, photo = 1, lighter = 1, coin = 1, whistle = 1, gasmask = 1}, _K[51])
_M.fit = function(g, id)
local w_, l, n, c
w_ = _M.OWN[g.base]
l = (T(w_) and ARR({[0] = w_}, 1) or _M.FIT[g.base])
if (not T(l)) then
do
return nil
end
end
n = MOD(Mabs((g.id * 7)), 3)
c = l[MOD(n, LEN(l))]
if (((not T(w_)) and T(id)) and (not T(_M.KEEP[g.base]))) then
c = _M.PAL[id][n]
end
if (((not T(w_)) and T(id)) and (g.slot == "legs")) then
c = ARR({[0] = _M.LEGP[id][n], _M.shade(_M.LEGP[id][n], (-0.35)), (c[2])}, 3)
end
do
local _t443 = g.base
local _t444 = c[0]
local _t445 = c[1]
local _t446 = c[2]
local _t442
if LE(2, g.rar) then
_t442 = _M.D.RARITY[g.rar].color
else
_t442 = nil
end
return OBJ({k = _t443, a = _t444, b = _t445, c = _t446, r = _t442, hi = LE(3, g.rar)}, _K[52])
end
end
_M.STG = OBJ({gasmask = 2, raincoat = 2, tactical = 1, hardhat = 1, goggles = 1, vest = 1, padding = 1, knee = 1}, _K[53])
_M.stage = function(g)
return ((not T(g)) and 0 or Mmax((T(_M.OWN[g.base]) and 0 or OR(_M.STG[g.base], 0)), (LE(3, g.rar) and 2 or ((g.rar == 2) and 1 or 0))))
end
_M.V.look = function(p)
local L, w_, gun, mw, o
L = _M.D.CHARS[p.char].look
w_ = OBJ({}, nil)
do
local _t447, _t448 = ITER(ARR({[0] = "head", "armor", "hands", "legs", "feet", ("charm")}, 6)), 0
while _t448 < _t447.n do
local k
k = _t447[_t448]
_t448 = _t448 + 1
do
local q, f
q = _M.E.gearOf(p, k)
do
local _t449 = q
if T(_t449) then
_t449 = _M.fit(q, p.char)
end
f = _t449
end
if T(f) then
w_[k] = f
end
end
end
end
gun = _M.E.gearOf(p, "gun")
mw = _M.E.gearOf(p, "melee")
do
local _t457 = OBJ({}, nil)
local _t458 = L
local _t453 = w_
local _t454 = ARR({[0] = p.char, _M.stage(_M.E.gearOf(p, "head")), _M.stage(_M.E.gearOf(p, "armor")), ((((_M.stage(_M.E.gearOf(p, "legs")) == 1) or (_M.stage(_M.E.gearOf(p, "legs")) == 2)) and 1 or 0))}, 4)
local _t450
if T(gun) then
_t450 = _M.D.GUN[gun.base].look
else
_t450 = nil
end
local _t455 = _t450
local _t451
if (T(mw) and LE(2, mw.rar)) then
_t451 = _M.D.RARITY[mw.rar].color
else
_t451 = nil
end
local _t456 = _t451
local _t452 = mw
if T(_t452) then
_t452 = LE(3, mw.rar)
end
o = Object_assign(_t457, _t458, OBJ({w = _t453, pt = _t454, back = _t455, wr = _t456, wx = _t452}, _K[54]))
end
if T(w_.legs) then
o.pants = w_.legs.a
end
if (T(w_.armor) and ((w_.armor.k == "raincoat") or (w_.armor.k == "jacket"))) then
o.bare = 0
o.coat = w_.armor.a
o.coat2 = w_.armor.b
end
do
return o
end
end
_M.RDY = OBJ({one = OBJ({h = ARR({[0] = 10, (8)}, 2), w = 0.35, l = 0.1, p = ARR({[0] = 0, ((-30))}, 2), f = ARR({[0] = 8, (0)}, 2), r = ARR({[0] = (-9), (0)}, 2), t = 0, g = ARR({[0] = 13, (1)}, 2)}, _K[55]), two = OBJ({h = ARR({[0] = 6, (9)}, 2), w = (-0.25), l = 0.08, p = ARR({[0] = (-1), ((-29.6))}, 2), f = ARR({[0] = 8, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = (-0.2), g = ARR({[0] = 0, (0)}, 2)}, _K[55]), knife = OBJ({h = ARR({[0] = 12, (9)}, 2), w = 1.05, l = 0.16, p = ARR({[0] = 1, ((-29))}, 2), f = ARR({[0] = 9, (0)}, 2), r = ARR({[0] = (-9), (0)}, 2), t = 0.2, g = ARR({[0] = 10, ((-1))}, 2)}, _K[55])}, _K[56])
_M.FK = OBJ({one1 = ARR({[0] = ARR({[0] = 0, (0)}, 2), ARR({[0] = 0.2, (OBJ({h = ARR({[0] = (-9), ((-9))}, 2), w = (-0.95), l = (-0.14), p = ARR({[0] = (-4), ((-29.4))}, 2), f = ARR({[0] = 6, ((-3))}, 2), r = ARR({[0] = (-11), (0)}, 2), t = (-0.9), g = ARR({[0] = 14, (1)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.3, (OBJ({h = ARR({[0] = 4, ((-13))}, 2), w = 0.15, l = 0.06, p = ARR({[0] = 2, ((-28.6))}, 2), f = ARR({[0] = 14, (0)}, 2), r = ARR({[0] = (-11), (0)}, 2), t = 0, g = ARR({[0] = 8, (3)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = 20, ((-2))}, 2), w = 1.35, l = 0.22, p = ARR({[0] = 5, ((-27.6))}, 2), f = ARR({[0] = 15, (0)}, 2), r = ARR({[0] = (-11), ((-1))}, 2), t = 0.8, g = ARR({[0] = 0, (7)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 13, (14)}, 2), w = 2.5, l = 0.32, p = ARR({[0] = 6, ((-26.6))}, 2), f = ARR({[0] = 15, (0)}, 2), r = ARR({[0] = (-10), ((-2))}, 2), t = 1, g = ARR({[0] = (-4), (8)}, 2)}, _K[55]))}, 2), (ARR({[0] = 0.7, (OBJ({h = ARR({[0] = 6, (15)}, 2), w = 2.95, l = 0.26, p = ARR({[0] = 5, ((-27.4))}, 2), f = ARR({[0] = 15, (0)}, 2), r = ARR({[0] = (-10), ((-1))}, 2), t = 0.8, g = ARR({[0] = 2, (6)}, 2)}, _K[55]))}, 2))}, 6), one2 = ARR({[0] = ARR({[0] = 0, (OBJ({h = ARR({[0] = 4, (14)}, 2), w = 3.1, l = 0.2, p = ARR({[0] = 3, ((-28))}, 2), f = ARR({[0] = 13, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = 0.7, g = ARR({[0] = 4, (4)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.2, (OBJ({h = ARR({[0] = (-7), (12)}, 2), w = 3.75, l = 0.24, p = ARR({[0] = 0, ((-26.8))}, 2), f = ARR({[0] = 12, (0)}, 2), r = ARR({[0] = (-11), (0)}, 2), t = 1, g = ARR({[0] = 10, (0)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.3, (OBJ({h = ARR({[0] = 6, (13)}, 2), w = 2.7, l = 0.18, p = ARR({[0] = 3, ((-27))}, 2), f = ARR({[0] = 15, (0)}, 2), r = ARR({[0] = (-11), (0)}, 2), t = 0.5, g = ARR({[0] = 6, (2)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = 21, (2)}, 2), w = 1.45, l = 0.12, p = ARR({[0] = 5, ((-28))}, 2), f = ARR({[0] = 16, (0)}, 2), r = ARR({[0] = (-10), ((-2))}, 2), t = (-0.2), g = ARR({[0] = 0, (5)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 12, ((-12))}, 2), w = 0.25, l = (-0.06), p = ARR({[0] = 4, ((-30))}, 2), f = ARR({[0] = 16, (0)}, 2), r = ARR({[0] = (-9), ((-2))}, 2), t = (-0.9), g = ARR({[0] = (-6), (7)}, 2)}, _K[55]))}, 2), (ARR({[0] = 0.7, (OBJ({h = ARR({[0] = 3, ((-12))}, 2), w = (-0.45), l = (-0.1), p = ARR({[0] = 2, ((-30))}, 2), f = ARR({[0] = 15, (0)}, 2), r = ARR({[0] = (-9), (0)}, 2), t = (-0.8), g = ARR({[0] = 2, (5)}, 2)}, _K[55]))}, 2))}, 6), two1 = ARR({[0] = ARR({[0] = 0, (0)}, 2), ARR({[0] = 0.2, (OBJ({h = ARR({[0] = (-10), ((-1))}, 2), w = (-1.05), l = (-0.17), p = ARR({[0] = (-6), ((-28.4))}, 2), f = ARR({[0] = 5, ((-4))}, 2), r = ARR({[0] = (-13), (0)}, 2), t = (-1.2)}, _K[57]))}, 2), ARR({[0] = 0.3, (OBJ({h = ARR({[0] = 1, (1)}, 2), w = (-0.1), l = 0.02, p = ARR({[0] = 1, ((-27.8))}, 2), f = ARR({[0] = 15, (0)}, 2), r = ARR({[0] = (-13), (0)}, 2), t = (-0.2)}, _K[57]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = 17, (5)}, 2), w = 1.45, l = 0.17, p = ARR({[0] = 6, ((-26.8))}, 2), f = ARR({[0] = 17, (0)}, 2), r = ARR({[0] = (-12), ((-2))}, 2), t = 0.9}, _K[57]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 9, (8)}, 2), w = 2.75, l = 0.22, p = ARR({[0] = 7, ((-26.8))}, 2), f = ARR({[0] = 17, (0)}, 2), r = ARR({[0] = (-10), ((-4))}, 2), t = 1.3}, _K[57]))}, 2), (ARR({[0] = 0.7, (OBJ({h = ARR({[0] = 2, (6)}, 2), w = 3.6, l = 0.16, p = ARR({[0] = 6, ((-27.6))}, 2), f = ARR({[0] = 17, (0)}, 2), r = ARR({[0] = (-9), ((-3))}, 2), t = 1.2}, _K[57]))}, 2))}, 6), two2 = ARR({[0] = ARR({[0] = 0, (OBJ({h = ARR({[0] = 2, (9)}, 2), w = 3.4, l = 0.18, p = ARR({[0] = 4, ((-28))}, 2), f = ARR({[0] = 14, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = 1}, _K[57]))}, 2), ARR({[0] = 0.2, (OBJ({h = ARR({[0] = (-5), (13)}, 2), w = 3.9, l = 0.3, p = ARR({[0] = 0, ((-25.4))}, 2), f = ARR({[0] = 13, (0)}, 2), r = ARR({[0] = (-12), (0)}, 2), t = 1.1}, _K[57]))}, 2), ARR({[0] = 0.3, (OBJ({h = ARR({[0] = 7, (14)}, 2), w = 2.75, l = 0.24, p = ARR({[0] = 4, ((-25.8))}, 2), f = ARR({[0] = 15, (0)}, 2), r = ARR({[0] = (-12), (0)}, 2), t = 0.4}, _K[57]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = 19, (3)}, 2), w = 1.4, l = 0.08, p = ARR({[0] = 6, ((-28))}, 2), f = ARR({[0] = 16, (0)}, 2), r = ARR({[0] = (-11), ((-2))}, 2), t = (-0.3)}, _K[57]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 11, ((-13))}, 2), w = 0.2, l = (-0.16), p = ARR({[0] = 5, ((-30.4))}, 2), f = ARR({[0] = 16, (0)}, 2), r = ARR({[0] = (-9), ((-4))}, 2), t = (-1)}, _K[57]))}, 2), (ARR({[0] = 0.7, (OBJ({h = ARR({[0] = 1, ((-13))}, 2), w = (-0.7), l = (-0.18), p = ARR({[0] = 3, ((-30.4))}, 2), f = ARR({[0] = 15, (0)}, 2), r = ARR({[0] = (-9), ((-1))}, 2), t = (-1)}, _K[57]))}, 2))}, 6), chop = ARR({[0] = ARR({[0] = 0, (OBJ({h = ARR({[0] = 0, ((-10))}, 2), w = (-0.6), l = (-0.08), p = ARR({[0] = 0, ((-30))}, 2), f = ARR({[0] = 9, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = (-0.6)}, _K[57]))}, 2), ARR({[0] = 0.23, (OBJ({h = ARR({[0] = (-7), ((-17))}, 2), w = (-1.75), l = (-0.32), p = ARR({[0] = (-7), ((-30.6))}, 2), f = ARR({[0] = 4, ((-8))}, 2), r = ARR({[0] = (-12), (0)}, 2), t = (-0.8)}, _K[57]))}, 2), ARR({[0] = 0.31, (OBJ({h = ARR({[0] = 4, ((-19))}, 2), w = (-0.35), l = 0.04, p = ARR({[0] = 2, ((-28.6))}, 2), f = ARR({[0] = 18, ((-1))}, 2), r = ARR({[0] = (-12), (0)}, 2), t = 0}, _K[57]))}, 2), ARR({[0] = 0.37, (OBJ({h = ARR({[0] = 19, ((-1))}, 2), w = 1.45, l = 0.42, p = ARR({[0] = 9, ((-24.6))}, 2), f = ARR({[0] = 22, (0)}, 2), r = ARR({[0] = (-12), ((-1))}, 2), t = 0.7}, _K[57]))}, 2), ARR({[0] = 0.48, (OBJ({h = ARR({[0] = 15, (17)}, 2), w = 2.35, l = 0.62, p = ARR({[0] = 10, ((-21.6))}, 2), f = ARR({[0] = 22, (0)}, 2), r = ARR({[0] = (-12), ((-3))}, 2), t = 0.8}, _K[57]))}, 2), (ARR({[0] = 0.76, (OBJ({h = ARR({[0] = 14, (18)}, 2), w = 2.4, l = 0.6, p = ARR({[0] = 10, ((-21.8))}, 2), f = ARR({[0] = 22, (0)}, 2), r = ARR({[0] = (-12), ((-2))}, 2), t = 0.8}, _K[57]))}, 2))}, 6), drive = ARR({[0] = ARR({[0] = 0, (OBJ({h = ARR({[0] = 2, ((-11))}, 2), w = (-0.5), l = (-0.08), p = ARR({[0] = 0, ((-30))}, 2), f = ARR({[0] = 9, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = (-0.6)}, _K[57]))}, 2), ARR({[0] = 0.22, (OBJ({h = ARR({[0] = (-12), ((-2))}, 2), w = (-1.35), l = (-0.26), p = ARR({[0] = (-8), ((-28))}, 2), f = ARR({[0] = 3, ((-7))}, 2), r = ARR({[0] = (-13), (0)}, 2), t = (-1.5)}, _K[57]))}, 2), ARR({[0] = 0.31, (OBJ({h = ARR({[0] = 2, (1)}, 2), w = 0, l = 0.02, p = ARR({[0] = 3, ((-27))}, 2), f = ARR({[0] = 20, (0)}, 2), r = ARR({[0] = (-13), (0)}, 2), t = (-0.2)}, _K[57]))}, 2), ARR({[0] = 0.37, (OBJ({h = ARR({[0] = 19, (4)}, 2), w = 1.5, l = 0.24, p = ARR({[0] = 10, ((-25.4))}, 2), f = ARR({[0] = 22, (0)}, 2), r = ARR({[0] = (-12), ((-3))}, 2), t = 1.1}, _K[57]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 10, ((-3))}, 2), w = 3, l = 0.18, p = ARR({[0] = 12, ((-26))}, 2), f = ARR({[0] = 22, (0)}, 2), r = ARR({[0] = (-8), ((-6))}, 2), t = 1.6}, _K[57]))}, 2), (ARR({[0] = 0.76, (OBJ({h = ARR({[0] = (-2), ((-7))}, 2), w = 4.3, l = 0.06, p = ARR({[0] = 11, ((-27.6))}, 2), f = ARR({[0] = 22, (0)}, 2), r = ARR({[0] = (-6), ((-5))}, 2), t = 1.6}, _K[57]))}, 2))}, 6), bash = ARR({[0] = ARR({[0] = 0, (0)}, 2), ARR({[0] = 0.2, (OBJ({h = ARR({[0] = (-6), (11)}, 2), w = 0.5, l = (-0.04), p = ARR({[0] = (-5), ((-27.6))}, 2), f = ARR({[0] = 7, ((-2))}, 2), r = ARR({[0] = (-12), (0)}, 2), t = 0.8, g = ARR({[0] = 2, (9)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.3, (OBJ({h = ARR({[0] = (-5), (11)}, 2), w = 0.5, l = 0.16, p = ARR({[0] = 2, ((-26.6))}, 2), f = ARR({[0] = 16, (0)}, 2), r = ARR({[0] = (-12), (0)}, 2), t = 0, g = ARR({[0] = 14, (6)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = (-9), (10)}, 2), w = 0.4, l = 0.36, p = ARR({[0] = 9, ((-25))}, 2), f = ARR({[0] = 20, (0)}, 2), r = ARR({[0] = (-13), ((-2))}, 2), t = (-1), g = ARR({[0] = 24, (4)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.52, (OBJ({h = ARR({[0] = (-9), (10)}, 2), w = 0.4, l = 0.36, p = ARR({[0] = 9, ((-25))}, 2), f = ARR({[0] = 20, (0)}, 2), r = ARR({[0] = (-13), ((-2))}, 2), t = (-1), g = ARR({[0] = 24, (4)}, 2)}, _K[55]))}, 2), (ARR({[0] = 0.75, (OBJ({h = ARR({[0] = 2, (9)}, 2), w = 0.4, l = 0.16, p = ARR({[0] = 4, ((-28))}, 2), f = ARR({[0] = 16, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = 0, g = ARR({[0] = 12, (4)}, 2)}, _K[55]))}, 2))}, 6), stab = ARR({[0] = ARR({[0] = 0, (0)}, 2), ARR({[0] = 0.18, (OBJ({h = ARR({[0] = (-6), (9)}, 2), w = 1.35, l = 0.02, p = ARR({[0] = (-3), ((-28.6))}, 2), f = ARR({[0] = 6, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = (-0.9), g = ARR({[0] = 13, (0)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.3, (OBJ({h = ARR({[0] = 6, (7)}, 2), w = 1.5, l = 0.14, p = ARR({[0] = 2, ((-28))}, 2), f = ARR({[0] = 14, (0)}, 2), r = ARR({[0] = (-11), (0)}, 2), t = 0, g = ARR({[0] = 8, (2)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = 23, (3)}, 2), w = 1.57, l = 0.3, p = ARR({[0] = 6, ((-26.8))}, 2), f = ARR({[0] = 17, (0)}, 2), r = ARR({[0] = (-12), ((-1))}, 2), t = 1, g = ARR({[0] = 0, (5)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 22, (4)}, 2), w = 1.6, l = 0.3, p = ARR({[0] = 6, ((-26.8))}, 2), f = ARR({[0] = 17, (0)}, 2), r = ARR({[0] = (-12), ((-1))}, 2), t = 1, g = ARR({[0] = (-2), (6)}, 2)}, _K[55]))}, 2), (ARR({[0] = 0.72, (OBJ({h = ARR({[0] = 8, (8)}, 2), w = 1.3, l = 0.18, p = ARR({[0] = 3, ((-28))}, 2), f = ARR({[0] = 14, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = 0.3, g = ARR({[0] = 8, (1)}, 2)}, _K[55]))}, 2))}, 6), lunge = ARR({[0] = ARR({[0] = 0, (0)}, 2), ARR({[0] = 0.24, (OBJ({h = ARR({[0] = (-11), (8)}, 2), w = 1.4, l = (-0.12), p = ARR({[0] = (-7), ((-27.4))}, 2), f = ARR({[0] = 3, ((-5))}, 2), r = ARR({[0] = (-12), (0)}, 2), t = (-1.4), g = ARR({[0] = 15, ((-1))}, 2)}, _K[55]))}, 2), ARR({[0] = 0.31, (OBJ({h = ARR({[0] = 4, (6)}, 2), w = 1.52, l = 0.16, p = ARR({[0] = 3, ((-26.4))}, 2), f = ARR({[0] = 20, (0)}, 2), r = ARR({[0] = (-13), (0)}, 2), t = 0, g = ARR({[0] = 8, (2)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.37, (OBJ({h = ARR({[0] = 23.5, (2)}, 2), w = 1.57, l = 0.46, p = ARR({[0] = 11, ((-23.4))}, 2), f = ARR({[0] = 25, (0)}, 2), r = ARR({[0] = (-13), ((-2))}, 2), t = 1.3, g = ARR({[0] = (-8), (6)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.56, (OBJ({h = ARR({[0] = 23.5, (3)}, 2), w = 1.6, l = 0.48, p = ARR({[0] = 12, ((-23))}, 2), f = ARR({[0] = 25, (0)}, 2), r = ARR({[0] = (-13), ((-2))}, 2), t = 1.3, g = ARR({[0] = (-9), (7)}, 2)}, _K[55]))}, 2), (ARR({[0] = 0.8, (OBJ({h = ARR({[0] = 10, (9)}, 2), w = 1.2, l = 0.26, p = ARR({[0] = 7, ((-26))}, 2), f = ARR({[0] = 22, (0)}, 2), r = ARR({[0] = (-9), (0)}, 2), t = 0.4, g = ARR({[0] = 6, (3)}, 2)}, _K[55]))}, 2))}, 6), cut1 = ARR({[0] = ARR({[0] = 0, (0)}, 2), ARR({[0] = 0.18, (OBJ({h = ARR({[0] = (-4), ((-4))}, 2), w = (-0.35), l = 0, p = ARR({[0] = (-2), ((-29))}, 2), f = ARR({[0] = 8, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = (-0.8), g = ARR({[0] = 13, (0)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = 21, (1)}, 2), w = 1.45, l = 0.26, p = ARR({[0] = 5, ((-27.6))}, 2), f = ARR({[0] = 14, (0)}, 2), r = ARR({[0] = (-11), ((-1))}, 2), t = 0.8, g = ARR({[0] = 3, (3)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 8, (13)}, 2), w = 2.7, l = 0.28, p = ARR({[0] = 5, ((-27.6))}, 2), f = ARR({[0] = 14, (0)}, 2), r = ARR({[0] = (-11), ((-1))}, 2), t = 1.1, g = ARR({[0] = 6, (1)}, 2)}, _K[55]))}, 2), (ARR({[0] = 0.7, (OBJ({h = ARR({[0] = 2, (13)}, 2), w = 3, l = 0.22, p = ARR({[0] = 4, ((-28))}, 2), f = ARR({[0] = 13, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = 0.9, g = ARR({[0] = 10, (0)}, 2)}, _K[55]))}, 2))}, 5), cut2 = ARR({[0] = ARR({[0] = 0, (OBJ({h = ARR({[0] = 2, (12)}, 2), w = 3, l = 0.2, p = ARR({[0] = 3, ((-28.4))}, 2), f = ARR({[0] = 12, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = 0.8, g = ARR({[0] = 10, (0)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.18, (OBJ({h = ARR({[0] = (-5), (9)}, 2), w = 3.3, l = 0.22, p = ARR({[0] = 1, ((-28))}, 2), f = ARR({[0] = 11, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = 1.1, g = ARR({[0] = 12, ((-1))}, 2)}, _K[55]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = 21, (1)}, 2), w = 1.5, l = 0.2, p = ARR({[0] = 5, ((-28))}, 2), f = ARR({[0] = 14, (0)}, 2), r = ARR({[0] = (-11), ((-1))}, 2), t = 0, g = ARR({[0] = 3, (4)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 12, ((-8))}, 2), w = 0.4, l = 0.02, p = ARR({[0] = 4, ((-29.4))}, 2), f = ARR({[0] = 14, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = (-0.8), g = ARR({[0] = 2, (5)}, 2)}, _K[55]))}, 2), (ARR({[0] = 0.7, (OBJ({h = ARR({[0] = 4, ((-5))}, 2), w = 0.1, l = 0.02, p = ARR({[0] = 2, ((-29.4))}, 2), f = ARR({[0] = 13, (0)}, 2), r = ARR({[0] = (-9), (0)}, 2), t = (-0.6), g = ARR({[0] = 9, (1)}, 2)}, _K[55]))}, 2))}, 5)}, _K[58])
Object_assign(_M.FK, OBJ({slice = ARR({[0] = ARR({[0] = 0, (OBJ({h = ARR({[0] = 3, ((-12))}, 2), w = (-0.45), l = (-0.08), p = ARR({[0] = 1, ((-30))}, 2), f = ARR({[0] = 10, (0)}, 2), r = ARR({[0] = (-10), (0)}, 2), t = (-0.7), g = ARR({[0] = 4, (5)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.22, (OBJ({h = ARR({[0] = (-14), ((-5))}, 2), w = (-1.55), l = (-0.16), p = ARR({[0] = (-6), ((-28.6))}, 2), f = ARR({[0] = 4, ((-5))}, 2), r = ARR({[0] = (-13), (0)}, 2), t = (-1.5), g = ARR({[0] = 16, (0)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.31, (OBJ({h = ARR({[0] = 5, ((-5))}, 2), w = 0.15, l = 0.06, p = ARR({[0] = 4, ((-26.6))}, 2), f = ARR({[0] = 21, (0)}, 2), r = ARR({[0] = (-13), (0)}, 2), t = (-0.2), g = ARR({[0] = 10, (3)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.37, (OBJ({h = ARR({[0] = 23, (1)}, 2), w = 1.57, l = 0.26, p = ARR({[0] = 10, ((-25))}, 2), f = ARR({[0] = 23, (0)}, 2), r = ARR({[0] = (-13), ((-2))}, 2), t = 1, g = ARR({[0] = (-7), (3)}, 2)}, _K[55]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 8, (6)}, 2), w = 3.05, l = 0.2, p = ARR({[0] = 12, ((-25.6))}, 2), f = ARR({[0] = 23, (0)}, 2), r = ARR({[0] = (-9), ((-5))}, 2), t = 1.7, g = ARR({[0] = (-16), ((-2))}, 2)}, _K[55]))}, 2), (ARR({[0] = 0.76, (OBJ({h = ARR({[0] = (-8), (5)}, 2), w = 4.3, l = 0.1, p = ARR({[0] = 11, ((-27))}, 2), f = ARR({[0] = 23, (0)}, 2), r = ARR({[0] = (-7), ((-4))}, 2), t = 1.7, g = ARR({[0] = (-14), ((-5))}, 2)}, _K[55]))}, 2))}, 6), ax1 = ARR({[0] = ARR({[0] = 0, (0)}, 2), ARR({[0] = 0.2, (OBJ({h = ARR({[0] = (-9), ((-14))}, 2), w = (-1.7), l = (-0.26), p = ARR({[0] = (-6), ((-30))}, 2), f = ARR({[0] = 4, ((-6))}, 2), r = ARR({[0] = (-12), (0)}, 2), t = (-0.9)}, _K[57]))}, 2), ARR({[0] = 0.3, (OBJ({h = ARR({[0] = 2, ((-15))}, 2), w = (-0.5), l = 0, p = ARR({[0] = 1, ((-28.4))}, 2), f = ARR({[0] = 17, (0)}, 2), r = ARR({[0] = (-12), (0)}, 2), t = (-0.1)}, _K[57]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = 18, (1)}, 2), w = 1.3, l = 0.3, p = ARR({[0] = 7, ((-26.2))}, 2), f = ARR({[0] = 19, (0)}, 2), r = ARR({[0] = (-12), ((-1))}, 2), t = 0.8}, _K[57]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 10, (16)}, 2), w = 2.7, l = 0.46, p = ARR({[0] = 8, ((-24.4))}, 2), f = ARR({[0] = 19, (0)}, 2), r = ARR({[0] = (-11), ((-3))}, 2), t = 1.2}, _K[57]))}, 2), (ARR({[0] = 0.7, (OBJ({h = ARR({[0] = 5, (17)}, 2), w = 2.95, l = 0.4, p = ARR({[0] = 7, ((-25))}, 2), f = ARR({[0] = 19, (0)}, 2), r = ARR({[0] = (-11), ((-2))}, 2), t = 1.1}, _K[57]))}, 2))}, 6), ham1 = ARR({[0] = ARR({[0] = 0, (0)}, 2), ARR({[0] = 0.2, (OBJ({h = ARR({[0] = (-13), (11)}, 2), w = (-2.15), l = (-0.1), p = ARR({[0] = (-8), ((-25.6))}, 2), f = ARR({[0] = 4, ((-4))}, 2), r = ARR({[0] = (-15), (0)}, 2), t = (-1.5)}, _K[57]))}, 2), ARR({[0] = 0.3, (OBJ({h = ARR({[0] = (-1), (17)}, 2), w = (-3.5), l = 0.16, p = ARR({[0] = 0, ((-24.4))}, 2), f = ARR({[0] = 17, (0)}, 2), r = ARR({[0] = (-14), (0)}, 2), t = (-0.2)}, _K[57]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = 18, (6)}, 2), w = (-4.75), l = 0.06, p = ARR({[0] = 6, ((-27))}, 2), f = ARR({[0] = 18, (0)}, 2), r = ARR({[0] = (-12), ((-3))}, 2), t = 0.8}, _K[57]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 11, ((-14))}, 2), w = (-5.75), l = (-0.22), p = ARR({[0] = 6, ((-31))}, 2), f = ARR({[0] = 18, (0)}, 2), r = ARR({[0] = (-9), ((-6))}, 2), t = 0.4}, _K[57]))}, 2), (ARR({[0] = 0.7, (OBJ({h = ARR({[0] = 2, ((-15))}, 2), w = (-6.6), l = (-0.2), p = ARR({[0] = 4, ((-31))}, 2), f = ARR({[0] = 17, (0)}, 2), r = ARR({[0] = (-9), ((-2))}, 2), t = (-0.2)}, _K[57]))}, 2))}, 6), ham2 = ARR({[0] = ARR({[0] = 0, (OBJ({h = ARR({[0] = 2, ((-15))}, 2), w = (-0.32), l = (-0.2), p = ARR({[0] = 4, ((-31))}, 2), f = ARR({[0] = 17, (0)}, 2), r = ARR({[0] = (-9), ((-2))}, 2), t = (-0.2)}, _K[57]))}, 2), ARR({[0] = 0.2, (OBJ({h = ARR({[0] = (-5), ((-17))}, 2), w = (-1.9), l = (-0.34), p = ARR({[0] = (-4), ((-31))}, 2), f = ARR({[0] = 12, (0)}, 2), r = ARR({[0] = (-11), (0)}, 2), t = (-0.7)}, _K[57]))}, 2), ARR({[0] = 0.3, (OBJ({h = ARR({[0] = 5, ((-17))}, 2), w = (-0.35), l = 0.02, p = ARR({[0] = 3, ((-28.6))}, 2), f = ARR({[0] = 17, (0)}, 2), r = ARR({[0] = (-12), (0)}, 2), t = 0}, _K[57]))}, 2), ARR({[0] = 0.36, (OBJ({h = ARR({[0] = 19, (0)}, 2), w = 1.45, l = 0.38, p = ARR({[0] = 8, ((-25))}, 2), f = ARR({[0] = 20, (0)}, 2), r = ARR({[0] = (-12), ((-1))}, 2), t = 0.7}, _K[57]))}, 2), ARR({[0] = 0.5, (OBJ({h = ARR({[0] = 13, (16)}, 2), w = 2.35, l = 0.6, p = ARR({[0] = 9, ((-22))}, 2), f = ARR({[0] = 20, (0)}, 2), r = ARR({[0] = (-12), ((-3))}, 2), t = 0.8}, _K[57]))}, 2), (ARR({[0] = 0.72, (OBJ({h = ARR({[0] = 9, (14)}, 2), w = 2.2, l = 0.46, p = ARR({[0] = 8, ((-23.6))}, 2), f = ARR({[0] = 20, (0)}, 2), r = ARR({[0] = (-12), ((-2))}, 2), t = 0.7}, _K[57]))}, 2))}, 6), smash = ARR({[0] = ARR({[0] = 0, (OBJ({h = ARR({[0] = 9, (14)}, 2), w = 2.2, l = 0.4, p = ARR({[0] = 6, ((-24))}, 2), f = ARR({[0] = 15, (0)}, 2), r = ARR({[0] = (-12), (0)}, 2), t = 0.5}, _K[57]))}, 2), ARR({[0] = 0.23, (OBJ({h = ARR({[0] = (-5), ((-19))}, 2), w = (-2.5), l = (-0.42), p = ARR({[0] = (-5), ((-35))}, 2), f = ARR({[0] = 8, ((-14))}, 2), r = ARR({[0] = (-9), ((-7))}, 2), t = (-0.6)}, _K[57]))}, 2), ARR({[0] = 0.31, (OBJ({h = ARR({[0] = 7, ((-18))}, 2), w = (-0.4), l = 0.12, p = ARR({[0] = 4, ((-31))}, 2), f = ARR({[0] = 20, ((-4))}, 2), r = ARR({[0] = (-12), ((-2))}, 2), t = 0}, _K[57]))}, 2), ARR({[0] = 0.37, (OBJ({h = ARR({[0] = 19, (3)}, 2), w = 1.5, l = 0.56, p = ARR({[0] = 10, ((-22.4))}, 2), f = ARR({[0] = 25, (0)}, 2), r = ARR({[0] = (-14), (0)}, 2), t = 0.6}, _K[57]))}, 2), ARR({[0] = 0.46, (OBJ({h = ARR({[0] = 15, (18)}, 2), w = 2.2, l = 0.8, p = ARR({[0] = 11, ((-18.4))}, 2), f = ARR({[0] = 25, (0)}, 2), r = ARR({[0] = (-14), ((-1))}, 2), t = 0.7}, _K[57]))}, 2), (ARR({[0] = 0.82, (OBJ({h = ARR({[0] = 14, (18)}, 2), w = 2.24, l = 0.76, p = ARR({[0] = 11, ((-18.8))}, 2), f = ARR({[0] = 25, (0)}, 2), r = ARR({[0] = (-14), ((-1))}, 2), t = 0.7}, _K[57]))}, 2))}, 6)}, _K[59]))
_M.STY = OBJ({crowbar = ARR({[0] = "one", "one1", "one2", ("chop")}, 4), machete = ARR({[0] = "one", "cut1", "one2", ("slice")}, 4), bat = ARR({[0] = "two", "two1", "two2", ("drive")}, 4), axe = ARR({[0] = "two", "ax1", "two2", ("chop")}, 4), hammer = ARR({[0] = "two", "ham1", "ham2", ("smash")}, 4), knife = ARR({[0] = "knife", "cut1", "cut2", ("lunge")}, 4)}, _K[60])
_M.GRIP = OBJ({bat = 5, axe = 12, hammer = 12, crowbar = 8, machete = 6}, _K[61])
_M.TIP = OBJ({crowbar = 36, bat = 37, knife = 26, axe = 40, hammer = 44, machete = 36}, _K[62])
_M.mix = function(a, b, k)
local o
o = OBJ({}, nil)
do
local _t459 = Object_keys(a)
for _t460 = 0, _t459.n - 1 do
local n = _t459[_t460]
do
do
local _t461
if (TYPEOF(a[n]) == "number") then
_t461 = (a[n] + ((b[n] - a[n]) * k))
else
_t461 = ARR({[0] = (a[n][0] + ((b[n][0] - a[n][0]) * k)), ((a[n][1] + ((b[n][1] - a[n][1]) * k)))}, 2)
end
o[n] = _t461
end
end
end
end
do
return o
end
end
_M.ik = function(x1, y1, x2, y2, a, b, s)
local dx, dy, d, base, o, u, ex, ey, tx, ty
dx = (x2 - x1)
dy = (y2 - y1)
d = Mmax((Mabs((a - b)) + 0.5), Mmin(((a + b) - 0.05), Mhypot(dx, dy)))
base = Matan2(dx, dy)
o = Macos(Mmax((-1), Mmin(1, ((((a * a) + (d * d)) - (b * b)) / ((2 * a) * d)))))
u = (base + (s * o))
ex = (x1 + (Msin(u) * a))
ey = (y1 + (Mcos(u) * a))
tx = (x1 + (Msin(base) * d))
ty = (y1 + (Mcos(base) * d))
do
return ARR({[0] = u, (Matan2((tx - ex), (ty - ey)))}, 2)
end
end
_M.GP = root.GPART
_M.ZC = ARR({[0] = "#6f7f6a", "#7b6f84", "#83705c", "#5f7480", ("#8a6262")}, 5)
_M.RX0 = OBJ({v = 0, s = (-1), k = ""}, _K[63])
_M.cock = function(e)
local s
s = (e.tot - e.t)
do
return Mmin(1, ((0.62 * (1 - Mexp(((-s) / 0.07)))) + (0.38 * (s / e.tot))))
end
end
_M.tri = function(c, col, ...)
local p = PACK(...)
c.fillStyle = col
c:beginPath()
c:moveTo(p[0], p[1])
do
local i
i = 2
while true do
if not LT(i, LEN(p)) then break end
do
c:lineTo(p[i], p[(i + 1)])
end
i = (i + 2)
end
end
fill(c)
end
_M.orb = function(c, col, x, y, r, ry)
c.fillStyle = col
c:beginPath()
do
local _t463 = x
local _t464 = y
local _t465 = r
local _t462 = ry
if not T(_t462) then
_t462 = r
end
c:ellipse(_t463, _t464, _t465, _t462, 0, 0, _M.TAU)
end
fill(c)
end
_M.BSKIN = "#8d9c78"
_M.BA = OBJ({manager = function(c, e, t, A)
local roll, sq, ln, ar, h
roll = (e.walkT * 0.08)
sq = (Msin((t * 3)) * 0.8)
ln = ((((-A.w) * 0.32) + (A.a * 0.3)) + (A.rx * 0.25))
do
local _t466, _t467 = ITER(ARR({[0] = (-17), (15)}, 2)), 0
while _t467 < _t466.n do
local x
x = _t466[_t467]
_t467 = _t467 + 1
do
c:save()
c:translate(x, (-4.5))
c:rotate(roll)
_M.orb(c, "#2a2630", 0, 0, 5)
c.fillStyle = "#9aa4ae"
c:fillRect((-4), (-1), 8, 2)
c:fillRect((-1), (-4), 2, 8)
c:restore()
end
end
end
c.strokeStyle = "#b9c4cc"
c.lineWidth = 3
c:beginPath()
c:moveTo((-20), (-8))
c:lineTo(18, (-8))
c:lineTo(26, (-29))
c:lineTo((-24), (-29))
c:lineTo((-31), (-36))
c:stroke()
_M.tri(c, "rgba(185,196,204,.5)", (-21), (-27), 24, (-27), 18, (-10), (-18), (-10))
c.strokeStyle = "#d7e0e6"
c.lineWidth = 1.5
do
local i
i = (-14)
while true do
if not LT(i, 22) then break end
do
c:beginPath()
c:moveTo(i, (-28))
c:lineTo((i * 0.82), (-9))
c:stroke()
end
i = (i + 7)
end
end
do
local _t468, _t469 = ITER(ARR({[0] = (-23), ((-16))}, 2)), 0
while _t469 < _t468.n do
local y
y = _t468[_t469]
_t469 = _t469 + 1
do
c:beginPath()
c:moveTo((-20), y)
c:lineTo(22, y)
c:stroke()
end
end
end
_M.tri(c, "#c9433c", (-16), (-26), (-8), (-36), (-3), (-27))
_M.orb(c, "#e8b23a", 13, (-31), 5)
c.fillStyle = "#5f8fb0"
c:fillRect(17, (-39), 6, 12)
c:save()
c:translate((-1), (-28))
c:rotate(ln)
_M.limb(c, (-8), ((-20) + sq), (0.5 - (A.w * 0.4)), 13, 0.9, 12, 6, "#a88f55", _M.BSKIN)
_M.tri(c, "#f3ead2", (-12), 2, (-13), (-24), 12, (-25), 11, 2)
_M.tri(c, "#c8323a", (-12), 2, (-13), (-24), (-4), (-25), (-3), 2)
_M.tri(c, "#c8323a", 5, 2, 4, (-25), 12, (-25), 11, 2)
c.fillStyle = "#ffe14d"
c:fillRect(6, (-20), 5, 4)
_M.tri(c, "#1d1824", (-1), (-23), 2, (-23), 3, (-8), 0, (-5), (-2), (-8))
c:save()
c:translate(1, (-25))
c:rotate((((-ln) * 0.6) + (Msin((t * 2.2)) * 0.06)))
_M.head(c, 2, (-9), 9.5, _M.BSKIN, e, nil, A.w)
c.fillStyle = "#c8323a"
c:beginPath()
c:arc(2, (-13), 9.6, math.pi, 0)
fill(c)
c:fillRect(2, (-15), 16, 3.4)
c.fillStyle = "#fff"
c:fillRect((-1), (-20), 6, 4)
c:restore()
ar = (((1.35 + (A.w * 0.75)) - (A.a * 0.2)) + (Msin((t * 2)) * 0.05))
h = _M.limb(c, 9, ((-19) + sq), ar, 13, (ar + 0.12), 13, 6.6, "#f3ead2", _M.BSKIN)
c:save()
c:translate(h[0], h[1])
c:rotate((1.57 - ar))
c.fillStyle = "#26222e"
c:fillRect((-3), (-4), 16, 8)
c:fillRect((-2), 2, 5, 9)
c.fillStyle = ((e.atk == "scan") and "#ff2a1a" or "#ff8a70")
c:fillRect(13, (-3), 3, 6)
c:restore()
c:restore()
end, butcher = function(c, e, t, A)
local ph, st, br, ln, gone, ar, h
ph = (e.walkT * 0.045)
st = ((Msin(ph) * 0.45) * A.mv)
br = (Msin((t * 2.4)) * 0.9)
ln = ((((-A.w) * 0.28) + (A.a * 0.42)) + (A.rx * 0.2))
do
local _t470 = _M.run
if T(_t470) then
_t470 = _M.run.haz
end
local _t471 = _t470
if T(_t471) then
_t471 = some(_M.run.haz, function(h)
return ((h.k == "cleave") and (h.by == e))
end)
end
gone = _t471
end
_M.limb(c, (-9), (-20), (-st), 10, (-st), 10, 13, "#3c3034")
_M.limb(c, 9, (-20), st, 10, st, 10, 14, "#4a3b3e")
c.fillStyle = "#1b1518"
c:fillRect(((-17) - (st * 14)), (-5), 16, 5)
c:fillRect((3 + (st * 14)), (-5), 18, 5)
c:save()
c:translate(0, (-18))
c:rotate(ln)
do
local h
h = _M.limb(c, (-17), (-26), ((-0.5) - (A.w * 0.3)), 14, 0.2, 13, 10, "#b9aea4", _M.BSKIN)
c.strokeStyle = "#c9d2d6"
c.lineWidth = 2.6
c:beginPath()
c:moveTo(h[0], h[1])
c:lineTo((h[0] - 2), (h[1] + 10))
c:arc((h[0] + 3), (h[1] + 11), 5, math.pi, 0.6, true)
c:stroke()
end
_M.orb(c, "#d9cfc4", 0, (-14), (25 + (br * 0.5)), (23 + (br * 0.4)))
_M.tri(c, "#efe6dc", (-13), (-30), 17, (-31), 23, (-8), 16, 8, (-8), 8, (-17), (-8))
_M.orb(c, "#a3222a", 6, (-12), 9, 11)
_M.orb(c, "#b3262c", (-7), (-1), 6, 5)
_M.orb(c, "#8a1a22", 15, (-22), 4, 5)
c.strokeStyle = "#8a7f76"
c.lineWidth = 2
c:beginPath()
c:moveTo((-13), (-30))
c:lineTo((-6), (-38))
c:moveTo(17, (-31))
c:lineTo(11, (-38))
c:stroke()
_M.orb(c, "#c4b8ae", 2, (-34), 17, 9)
c:save()
c:translate(6, (-41))
_M.head(c, 2, (-3), 8, _M.BSKIN, e, nil, A.w)
_M.orb(c, "#fff", (-3), (-17), 6)
_M.orb(c, "#fff", 3, (-19), 6.5)
_M.orb(c, "#fff", 8, (-16), 5.4)
c.fillStyle = "#f4efe8"
c:fillRect((-6), (-14), 16, 6)
c:restore()
ar = (((0.55 + (A.w * 2.25)) + (A.a * 0.65)) + (br * 0.03))
h = _M.limb(c, 16, (-28), ar, 15, (ar + 0.2), 13, 13, "#d9cfc4", _M.BSKIN)
if (not T(gone)) then
c:save()
c:translate(h[0], h[1])
c:rotate((((-ar) - 0.2) + 0.25))
c.fillStyle = "#5a3a26"
c:fillRect((-3), (-4), 6, 13)
_M.tri(c, "#dfe6e8", (-8), 8, 15, 6, 17, 38, (-7), 36)
_M.tri(c, "#aeb9be", (-8), 8, (-4), 8, (-3), 36, (-7), 36)
_M.tri(c, "#a3222a", 9, 18, 16, 22, 17, 38, 8, 37)
_M.orb(c, "#3a2a2c", (-2), 14, 2)
c:restore()
end
c:restore()
end, driver = function(c, e, t, A)
local fast, ph, s, ln, stop, wv, hy, ar, h
fast = (T(e.run) and 1 or 0)
ph = (e.walkT * (T(fast) and 0.045 or 0.05))
s = ((Msin(ph) * (0.7 + (fast * 0.35))) * A.mv)
ln = ((((0.3 + (fast * 0.55)) - (A.w * 0.5)) + (A.a * 0.5)) + (A.rx * 0.3))
stop = (e.st == "rec")
wv = (Msin((t * (9 + (fast * 9)))) * (0.12 + (A.mv * 0.2)))
hy = ((-29) + ((Mabs(Mcos(ph)) * 2) * A.mv))
_M.limb(c, (-2), hy, (-s), 15, ((-s) - ((0.5 * A.mv) * Mmax(0, Mcos(ph)))), 15, 7, "#141a26")
_M.limb(c, 2, hy, s, 15, (s - ((0.5 * A.mv) * Mmax(0, (-Mcos(ph))))), 15, 7.6, "#1f2a3c")
c:save()
c:translate(0, hy)
c:rotate(ln)
do
local b
b = ((0.7 + (A.mv * 0.75)) + wv)
do
local _t472, _t473 = ITER(ARR({[0] = ARR({[0] = 0.25, ("#16233a")}, 2), (ARR({[0] = 0, ("#223a5c")}, 2))}, 2)), 0
while _t473 < _t472.n do
local k, col
local _t474 = _t472[_t473]
k = _t474[0]
col = _t474[1]
_t473 = _t473 + 1
do
local a, x, y
a = (b + k)
x = ((-Msin(a)) * 34)
y = (Mcos(a) * 30)
_M.tri(c, col, (-8), (-18), 6, (-4), (x + 9), (y + 6), x, (y - 2), (x - 5), (y + 9))
end
end
end
end
_M.limb(c, (-3), (-20), ((-0.7) - (A.w * 0.5)), 14, 0.1, 13, 5.6, "#1c2f4c", _M.BSKIN)
_M.tri(c, "#2c4a74", (-8), 3, (-11), (-24), 11, (-25), 9, 3)
c.fillStyle = "#e0b94b"
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
c:fillRect(1, ((-21) + (i * 6)), 3, 3)
end
i = i + 1
end
end
c:fillRect((-11), (-26), 8, 3.4)
c:fillRect(5, (-26), 7, 3.4)
c:save()
c:translate(2, (-25))
c:rotate(((-ln) * 0.75))
c.fillStyle = "#6a5a3c"
c:fillRect((-3), (-4), 6, 5)
c.fillStyle = "#39424e"
_M.rr(c, (-9), (-21), 17, 18, 5)
fill(c)
c.fillStyle = "#e0b94b"
c:fillRect(6, (-20), 4, 16)
_M.orb(c, "#fff3b8", 10, (-12), 4.5, 7)
_M.orb(c, (stop and "#ff5a3a" or "#fffdf0"), 11, (-12), 2.8, 5)
c.fillStyle = "#1b2638"
c:fillRect((-11), (-26), 21, 6)
c:fillRect(2, (-22), 13, 3)
c.fillStyle = "#e0b94b"
c:fillRect((-2), (-25), 5, 4)
c:restore()
ar = (T(fast) and (2.3 + (Msin(ph) * 0.3)) or ((0.6 + (A.w * 2)) + (A.a * 0.5)))
h = _M.limb(c, 7, (-20), ar, 14, (ar + 0.3), 14, 6, "#2c4a74", _M.BSKIN)
c:save()
c:translate(h[0], h[1])
c:rotate((-ar))
c.strokeStyle = "#c9d0d6"
c.lineWidth = 3.4
c:beginPath()
c:moveTo(0, (-6))
c:lineTo(0, 22)
c:stroke()
_M.orb(c, "#ff4b3c", 0, 24, 5)
c:restore()
c:restore()
end, nurse = function(c, e, t, A)
local fl, ln, w_, ar, h, h2
fl = ((-7) + (Msin((t * 2.3)) * 2.6))
ln = (((0.08 - (A.w * 0.25)) + (A.a * 0.4)) + (A.rx * 0.25))
c.globalAlpha = (c.globalAlpha * (T(e.tp) and 0.35 or 1))
c:save()
c:translate(0, fl)
w_ = function(i)
return ((Msin(((t * 3) + (i * 1.3))) * 3) - (e.vx * 0.02))
end
c:save()
c:translate(0, (-26))
c:rotate(ln)
do
local _t475, _t476 = ITER(ARR({[0] = ARR({[0] = 0, ((-1))}, 2), (ARR({[0] = 1, (1)}, 2))}, 2)), 0
while _t476 < _t475.n do
local i, k
local _t477 = _t475[_t476]
i = _t477[0]
k = _t477[1]
_t476 = _t476 + 1
do
local a, h
a = (LT(k, 0) and (((-1.15) - (A.w * 0.5)) + (Msin(((t * 2) + 1)) * 0.1)) or ((1.9 + (A.w * 0.6)) + (Msin((t * 2)) * 0.1)))
h = _M.limb(c, (k * 5), (-22), a, 13, (a + (0.5 * k)), 13, 3.8, "#a9c4c4", "#9fae8c")
_M.syr(c, h[0], h[1], (a + (0.5 * k)), (0.9 + (i * 0)))
end
end
end
c.fillStyle = "#cfe2e0"
c:beginPath()
c:moveTo((-6), (-24))
c:quadraticCurveTo((-13), 4, ((-15) + w_(0)), 24)
c:lineTo(((-8) + w_(1)), 18)
c:lineTo(((-3) + w_(2)), 27)
c:lineTo((3 + w_(3)), 18)
c:lineTo((9 + w_(4)), 26)
c:quadraticCurveTo(10, 2, 7, (-24))
fill(c)
_M.tri(c, "#f4fbfa", (-5), (-22), 6, (-22), 8, 4, (-7), 4)
c.fillStyle = "#e4505e"
c:fillRect((-0.5), (-16), 3, 10)
c:fillRect((-4), (-12.5), 10, 3)
_M.orb(c, "rgba(150,30,40,.6)", (-3), 10, 5, 7)
c:save()
c:translate(1, (-24))
c:rotate(((((-ln) * 0.5) + 0.2) + (Msin((t * 1.3)) * 0.1)))
c.fillStyle = "#1c1620"
c:beginPath()
c:moveTo((-1), (-20))
c:quadraticCurveTo((-15), (-16), ((-12) + (w_(5) * 0.6)), 16)
c:lineTo((-6), 6)
c:lineTo((-2), 12)
c:lineTo(2, (-4))
fill(c)
_M.head(c, 2, (-9), 7.6, "#b5bfa6", e, nil, (A.w * 1.4))
c.fillStyle = "#1c1620"
c:beginPath()
c:moveTo((-2), (-18))
c:lineTo(8, (-14))
c:lineTo(5, (-8))
c:lineTo(1, (-11))
c:lineTo((-3), 2)
c:lineTo((-7), (-8))
fill(c)
_M.tri(c, "#fff", (-8), (-17), 7, (-20), 9, (-13), (-6), (-12))
c.fillStyle = "#e4505e"
c:fillRect(0, (-18.6), 2, 5)
c:fillRect((-1.6), (-17), 5.2, 2)
c:restore()
ar = ((0.95 + (A.w * 1.6)) + (A.a * 0.4))
h = _M.limb(c, 6, (-20), ar, 14, (ar + 0.25), 14, 4.6, "#f4fbfa", "#b5bfa6")
_M.syr(c, h[0], h[1], (ar + 0.25), 1.35)
h2 = _M.limb(c, (-4), (-18), ((-0.3) + (Msin((t * 2.6)) * 0.1)), 13, 0.7, 12, 4.4, "#dff0ee", "#b5bfa6")
_M.syr(c, h2[0], h2[1], 0.9, 1)
c:restore()
c:restore()
end, captain = function(c, e, t, A)
local ph, s, low, ln
ph = (e.walkT * 0.045)
s = ((Msin(ph) * 0.4) * A.mv)
low = (((e.st == "rec") or LT(0, e.stagger)) or e.dead)
ln = (((0.06 - (A.w * 0.2)) + (A.a * 0.35)) + (A.rx * 0.15))
_M.limb(c, (-6), (-26), (-s), 13, (-s), 13, 11, "#10151f")
_M.limb(c, 6, (-26), s, 13, s, 13, 12, "#1b2330")
c.fillStyle = "#39465a"
_M.rr(c, (1 + (Msin(s) * 13)), (-17), 10, 8, 3)
fill(c)
c.fillStyle = "#0b0e15"
c:fillRect(((-14) - (s * 20)), (-5), 14, 5)
c:fillRect((0 + (s * 20)), (-5), 16, 5)
c:save()
c:translate(0, (-24))
c:rotate(ln)
do
local ar, h
ar = ((((-0.5) - (A.w * 2)) + (((e.atk == "swipe") or (e.atk == "slam")) and ((-A.w) * 0.6) or 0)) + (A.a * 2.2))
h = _M.limb(c, (-13), (-24), ar, 14, (ar + 0.3), 13, 9, "#232d3d", "#10151f")
c:save()
c:translate(h[0], h[1])
c:rotate(((-ar) + 0.5))
c.fillStyle = "#0d1016"
c:fillRect((-2.6), (-4), 5.2, 32)
c.fillStyle = "#ffcf3a"
c:fillRect((-2.6), 20, 5.2, 4)
c:restore()
end
_M.tri(c, "#1e2838", (-15), 4, (-19), (-20), (-12), (-32), 12, (-32), 18, (-20), 14, 4)
c.fillStyle = "#2f3d54"
_M.rr(c, (-20), (-33), 13, 11, 4)
fill(c)
_M.rr(c, 8, (-33), 13, 11, 4)
fill(c)
c.fillStyle = "#4b8dff"
c:fillRect((-14), (-13), 28, 3.4)
c.fillStyle = "#dfe8f5"
c:save()
c:translate(0, (-16))
if LT(e.dir, 0) then
c:scale((-1), 1)
end
c.font = "8px \"Black Han Sans\""
c.textAlign = "center"
c:fillText("진압", 0, 0)
c:restore()
c.fillStyle = "#0d1119"
do
local _t478, _t479 = ITER(ARR({[0] = (-11), (-3), (5)}, 3)), 0
while _t479 < _t478.n do
local x
x = _t478[_t479]
_t479 = _t479 + 1
do
c:fillRect(x, (-6), 6, 8)
end
end
end
c:save()
c:translate(1, (-32))
_M.head(c, 2, (-8), 8, _M.BSKIN, e, nil, A.w)
c.fillStyle = "#121923"
c:beginPath()
c:arc(1, (-10), 11.4, (math.pi * 0.88), (math.pi * 2.06))
fill(c)
c.fillStyle = "rgba(110,190,255,.6)"
_M.tri(c, "rgba(110,190,255,.62)", 3, (-13), 12, (-12), 12, (-3), 4, (-2))
c.fillStyle = "#ff3b30"
c:fillRect((-8), (-23), 5, 4)
c.fillStyle = "#3b7dff"
c:fillRect((-3), (-23), 5, 4)
c:restore()
if ((e.atk ~= "wall") and (e.atk ~= "shove")) then
c:save()
c:translate((T(low) and 17 or (21 + (A.a * 7))), (T(low) and 8 or 0))
if T(low) then
c:rotate(0.95)
end
_M.limb(c, (-8), (-20), 1.2, 8, 1.4, 6, 9, "#232d3d", "#10151f")
c.fillStyle = "#2b3a52"
_M.rr(c, (-3), (-36), 11, 58, 4)
fill(c)
c.fillStyle = "rgba(160,205,240,.85)"
_M.rr(c, 0, (-31), 6, 17, 2)
fill(c)
c.fillStyle = "#e9eef6"
c:fillRect((-1), (-8), 7, 4)
c:fillRect((-1), 0, 7, 4)
c.fillStyle = "#4b8dff"
c:fillRect((-3), 14, 11, 4)
c:restore()
end
c:restore()
end, chorus = function(c, e, t, A)
local fl, op, R, FS
fl = ((-4) + (Msin((t * 1.7)) * 2))
op = (A.w + A.a)
R = ((21 + (Msin((t * 3)) * 0.6)) + (op * 1.6))
c.lineCap = "round"
do
local i
i = 0
while true do
if not LT(i, 7) then break end
do
local x, w_, up
x = ((i - 3) * 6)
w_ = ((Msin(((t * 2) + (i * 1.7))) * 6) - (e.vx * 0.03))
up = ((MOD(i, 3) == 1) and (op * 16) or 0)
c.strokeStyle = (TN(MOD(i, 2)) and "#2a1a2e" or "#4a2036")
c.lineWidth = (4.6 - (Mabs((i - 3)) * 0.6))
c:beginPath()
c:moveTo(x, ((-22) + fl))
c:quadraticCurveTo(((x * 1.9) + w_), ((-12) - up), ((x * 1.6) + (w_ * 1.4)), ((-1) - (up * 1.3)))
c:stroke()
end
i = i + 1
end
end
c:save()
c:translate(0, fl)
do
local _t480, _t481 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t481 < _t480.n do
local s
s = _t480[_t481]
_t481 = _t481 + 1
do
local a, h
a = (s * ((1.35 + (A.w * 0.9)) + (Msin(((t * 1.6) + s)) * 0.1)))
h = _M.limb(c, (s * 15), (-34), a, 15, (a + (s * (0.6 - (A.w * 0.2)))), 15, 6.4, "#5a2038", "#8d6a6a")
_M.claw(c, h, (a + (s * 0.5)), "#8d6a6a")
end
end
end
c.strokeStyle = "#8a92a0"
c.lineWidth = 2
do
local q
q = (-3)
while true do
if not LT(q, 4) then break end
do
local x, y
x = (q * 7)
y = ((-72) + (Mabs(q) * 5))
c:beginPath()
c:moveTo((q * 4), (-50))
c:lineTo(x, y)
c:stroke()
if (MOD(q, 2) == 0) then
c:beginPath()
c:moveTo((x - 5), (y + 7))
c:lineTo((x + 5), (y + 5))
c:stroke()
end
_M.orb(c, (((Msin(((t * 8) + q)) > 0) or LT(0.2, op)) and "#ff4b4b" or "#6a1a1a"), x, y, 2.4)
end
q = q + 1
end
end
_M.orb(c, "#421a30", 0, (-36), R, (R * 0.95))
_M.orb(c, "#5a2038", 3, (-38), (R * 0.86), (R * 0.8))
FS = ARR({[0] = ARR({[0] = 7, (-40), (8.4)}, 3), ARR({[0] = (-9), (-44), (6.6)}, 3), ARR({[0] = (-6), (-28), (7.2)}, 3), ARR({[0] = 12, (-26), (6.2)}, 3), ARR({[0] = 2, (-54), (5.6)}, 3), (ARR({[0] = (-17), (-34), (5)}, 3))}, 6)
forEach(FS, function(_t482, i)
local x, y, r
x = _t482[0]
y = _t482[1]
r = _t482[2]
local sg, sk
sg = ((0.25 + (Mmax(0, Msin(((t * (4 + (i * 0.4))) + (i * 2)))) * 0.4)) + (op * 0.8))
sk = (ARR({[0] = "#a5a08a", "#8f9a7c", "#9c8878", "#87927e", "#a08f86", ("#7f8a74")}, 6))[i]
_M.orb(c, sk, x, y, r, (r * 1.12))
_M.orb(c, "#1a0610", (x + (r * 0.2)), (y + (r * 0.42)), (r * 0.34), ((r * 0.24) + ((r * 0.42) * sg)))
do
local _t483, _t484 = ITER(ARR({[0] = (-0.24), (0.52)}, 2)), 0
while _t484 < _t483.n do
local k
k = _t483[_t484]
_t484 = _t484 + 1
do
_M.orb(c, (LT(0.3, op) and "#ff6a58" or "#ffd36a"), (x + (r * k)), (y - (r * 0.24)), (r * 0.17))
end
end
end
end)
if LT(0.1, op) then
c.fillStyle = ("rgba(255,106,88," .. S((op * 0.35)) .. ")")
c:beginPath()
c:arc(3, (-38), R, 0, _M.TAU)
fill(c)
end
c:restore()
end}, _K[64])
Object_assign(_M.BA, OBJ({sump = function(c, e, t, A)
local ph, s, ln, br, ar, h
ph = (e.walkT * 0.045)
s = ((Msin(ph) * 0.4) * A.mv)
ln = (((0.16 - (A.w * 0.3)) + (A.a * 0.4)) + (A.rx * 0.2))
br = (Msin((t * 2.2)) * 0.7)
_M.limb(c, (-7), (-23), (-s), 11, (-s), 11, 12, "#1c2a26")
_M.limb(c, 7, (-23), s, 11, s, 11, 13, "#2a3c36")
c.fillStyle = "#0e1412"
c:fillRect(((-17) - (s * 18)), (-6), 17, 6)
c:fillRect((1 + (s * 18)), (-6), 18, 6)
c:save()
c:translate(0, (-21))
c:rotate(ln)
do
local h
h = _M.limb(c, (-14), (-26), ((-0.35) - (A.w * 0.4)), 14, 0.25, 13, 8, "#a8602a", "#7d9088")
_M.orb(c, "#1c2a26", h[0], h[1], 5)
end
_M.tri(c, "#c87a2e", (-17), 6, (-20), (-18), (-13), (-33), 13, (-34), 19, (-18), 15, 6)
_M.tri(c, "#9a5a22", (-17), 6, (-20), (-18), (-13), (-33), (-5), (-33), (-8), 6)
_M.tri(c, "#2e443c", (-16), 9, (-15), (-12), 14, (-13), 15, 9)
c.fillStyle = "#d8d4b0"
c:fillRect((-16), ((-20) + (br * 0.3)), 33, 3.4)
c.fillStyle = "#1c2a26"
c:fillRect((-11), (-32), 4, 22)
c:fillRect(7, (-33), 4, 22)
_M.orb(c, "#6a8a4a", (-10), 2, 5, 3)
_M.orb(c, "#54703a", 9, (-4), 4, 6)
c.strokeStyle = "#6a8a4a"
c.lineWidth = 2
c:beginPath()
c:moveTo((-6), 6)
c:quadraticCurveTo((-9), 14, (-5), 20)
c:moveTo(4, 7)
c:quadraticCurveTo(8, 13, 3, 18)
c:stroke()
c:save()
c:translate(2, (-32))
c:rotate(((-ln) * 0.5))
_M.head(c, 2, (-8), 8.6, "#7f948a", e, nil, A.w)
c.fillStyle = "#e0a02a"
c:beginPath()
c:arc(1, (-11), 10.6, math.pi, 0)
fill(c)
c:fillRect((-11), (-12), 25, 3.4)
c.fillStyle = "#b87a18"
c:fillRect((-2), (-22), 4, 10)
_M.orb(c, "#2a2a2a", 9, (-16), 4.4)
_M.orb(c, "#fff6cc", 10, (-16), 3)
c.fillStyle = "rgba(40,50,48,.95)"
c:fillRect(5, (-3), 8, 6)
c.strokeStyle = "#2a3432"
c.lineWidth = 3.4
c:beginPath()
c:moveTo(9, 2)
c:quadraticCurveTo(12, 14, 2, 16)
c:stroke()
c:restore()
ar = ((0.35 + (A.w * 2.3)) + (A.a * 0.7))
h = _M.limb(c, 14, (-27), ar, 14, (ar + 0.2), 13, 9.6, "#c87a2e", "#7d9088")
c:save()
c:translate(h[0], h[1])
c:rotate(((-ar) + 0.15))
c.fillStyle = "#0c0e10"
c:fillRect((-4.6), (-8), 9.2, 44)
c.fillStyle = "#b0402a"
c:fillRect((-2.8), (-7), 5.6, 34)
c.fillStyle = "#9aa6aa"
c:fillRect((-8), 27, 17, 7)
c:fillRect((-8), 32, 6, 12)
c:fillRect(4, 36, 6, 9)
c.fillStyle = "#5a666a"
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
c:fillRect((-1.4), (20 + (i * 3)), 3, 1.6)
end
i = i + 1
end
end
c:restore()
c:restore()
end, skipper = function(c, e, t, A)
local ph, s, ln, gone, wv, ar, h
ph = (e.walkT * 0.046)
s = ((Msin(ph) * 0.42) * A.mv)
ln = (((0.05 - (A.w * 0.28)) + (A.a * 0.42)) + (A.rx * 0.2))
do
local _t485 = _M.run
if T(_t485) then
_t485 = _M.run.haz
end
local _t486 = _t485
if T(_t486) then
_t486 = some(_M.run.haz, function(h)
return ((h.tk == "anchor") and (h.by == e))
end)
end
gone = _t486
end
_M.limb(c, (-5), (-27), (-s), 14, (-s), 13, 9, "#aeb0a8")
_M.limb(c, 5, (-27), s, 14, s, 13, 9.6, "#cfcfc4")
c.fillStyle = "#14161c"
c:fillRect(((-13) - (s * 22)), (-5), 14, 5)
c:fillRect(((-1) + (s * 22)), (-5), 15, 5)
c:save()
c:translate(0, (-26))
c:rotate(ln)
do
local h
h = _M.limb(c, (-11), (-22), ((-0.4) - (A.w * 0.5)), 14, 0.5, 12, 7, "#141f38", _M.BSKIN)
_M.orb(c, "#7f8c70", h[0], h[1], 3.4)
end
wv = ((Msin((t * 4)) * 0.8) - (A.mv * 2))
_M.tri(c, "#16233f", (-14), (14 + wv), (-16), (-18), (-10), (-30), 11, (-30), 16, (-16), 13, 12)
_M.tri(c, "#22355c", (-2), 13, (-4), (-30), 11, (-30), 16, (-16), 13, 12)
c.fillStyle = "#c8a040"
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
c:fillRect((-1), ((-24) + (i * 8)), 3, 3)
c:fillRect(6, ((-24) + (i * 8)), 3, 3)
end
i = i + 1
end
end
c:fillRect((-17), (-29), 10, 4)
c:fillRect(8, (-29), 10, 4)
_M.tri(c, "#e8e4d8", (-3), (-30), 6, (-30), 2, (-20))
_M.orb(c, "#8a3020", 8, (-2), 5, 7)
_M.orb(c, "#a8a89a", (-9), (-6), 3)
_M.orb(c, "#a8a89a", (-11), 0, 2.4)
_M.orb(c, "#a8a89a", (-7), 2, 2)
c:save()
c:translate(1, (-30))
c:rotate(((-ln) * 0.5))
_M.head(c, 2, (-8), 8.4, _M.BSKIN, e, nil, A.w)
_M.tri(c, "#c8c4b8", (-2), (-2), 9, (-3), 10, 6, 4, 11, (-3), 6)
c.fillStyle = "#14161c"
c:fillRect((-8), (-14), 21, 3.4)
c:fillRect(6, (-13), 10, 3)
_M.tri(c, "#ecebe2", (-11), (-21), 13, (-23), 12, (-13), (-8), (-13))
c.fillStyle = "#c8a040"
c:fillRect(2, (-20), 5, 5)
c:restore()
ar = ((0.7 + (A.w * 2)) + (A.a * 0.5))
h = _M.limb(c, 11, (-22), ar, 14, (ar + 0.25), 13, 8, "#22355c", _M.BSKIN)
if (not T(gone)) then
c:save()
c:translate(h[0], h[1])
c:rotate((((-ar) * 0.6) + (Msin((t * 2.4)) * 0.12)))
c.strokeStyle = "#6a767c"
c.lineWidth = 3
c:setLineDash(ARR({[0] = 4, (3)}, 2))
c:beginPath()
c:moveTo(0, 0)
c:lineTo(0, 13)
c:stroke()
c:setLineDash(ARR({}, 0))
c:translate(0, 22)
c:rotate(3.14)
c:scale(0.72, 0.72)
_M.anchor(c)
c:restore()
end
c:restore()
end, navigator = function(c, e, t, A)
local ph, s, ln, wv, ar, h
ph = (e.walkT * 0.055)
s = ((Msin(ph) * 0.5) * A.mv)
ln = ((((-0.04) - (A.w * 0.2)) + (A.a * 0.3)) + (A.rx * 0.25))
wv = (Msin((t * 5)) * 0.14)
_M.limb(c, (-3), (-28), (-s), 14, (-s), 14, 6.4, "#26303c")
_M.limb(c, 3, (-28), s, 14, s, 14, 7, "#34414f")
c.fillStyle = "#101418"
c:fillRect(((-9) - (s * 24)), (-4), 11, 4)
c:fillRect(((-1) + (s * 24)), (-4), 12, 4)
c:save()
c:translate(0, (-27))
c:rotate(ln)
do
local _t487, _t488 = ITER(ARR({[0] = ARR({[0] = 0.3, ("#8a2a1e")}, 2), (ARR({[0] = 0, ("#c0402c")}, 2))}, 2)), 0
while _t488 < _t487.n do
local k, col
local _t489 = _t487[_t488]
k = _t489[0]
col = _t489[1]
_t488 = _t488 + 1
do
local a
a = (((0.9 + k) + wv) + (A.mv * 0.4))
_M.tri(c, col, (-5), (-22), 4, (-10), (((-Msin(a)) * 26) + 6), 10, ((-Msin(a)) * 32), 8, (-10), 0)
end
end
end
_M.limb(c, (-6), (-20), ((-0.5) - (A.w * 0.6)), 13, 0.6, 12, 5, "#c8ccc8", _M.BSKIN)
_M.tri(c, "#dfe0d8", (-9), 3, (-10), (-24), 9, (-25), 9, 3)
c.fillStyle = "#c0402c"
c:fillRect((-10), (-15), 19, 3)
c:fillRect((-10), (-9), 19, 3)
c.strokeStyle = "#1a1410"
c.lineWidth = 2
c:beginPath()
c:moveTo((-9), (-24))
c:lineTo(8, 0)
c:stroke()
c.fillStyle = "#7a5a34"
c:fillRect(4, (-3), 9, 9)
_M.orb(c, "rgba(120,30,30,.6)", (-3), (-4), 4, 6)
c:save()
c:translate(1, (-25))
c:rotate((((-ln) * 0.6) + (Msin((t * 1.5)) * 0.08)))
_M.head(c, 1, (-8), 7.6, "#a0a890", e, nil, A.w)
c.fillStyle = "#15181c"
c:fillRect(3, (-13), 9, 8)
c:fillRect(10, (-12), 6, 6)
_M.orb(c, (T(e.mad) and "#ff4a30" or "#9fe0ff"), 16, (-9), 2.6, 3)
_M.tri(c, "#f0efe6", (-9), (-15), 7, (-17), 6, (-21), (-6), (-21))
c.fillStyle = "#26303c"
c:fillRect((-9), (-16), 16, 3)
c:restore()
ar = ((1.2 + (A.w * 0.9)) - (A.a * 0.2))
h = _M.limb(c, 7, (-20), ar, 13, (ar + 0.15), 13, 5.4, "#dfe0d8", _M.BSKIN)
c:save()
c:translate(h[0], h[1])
c:rotate((1.57 - ar))
c.fillStyle = "#e0702e"
c:fillRect((-2), (-4), 15, 7)
c.fillStyle = "#20242a"
c:fillRect((-3), 1, 5, 8)
c:fillRect(12, (-5), 4, 9)
c:restore()
c:restore()
end}, _K[65]))
Object_assign(_M.BA, OBJ({janitor = function(c, e, t, A)
local ph, s, ln, ar, h
ph = (e.walkT * 0.046)
s = ((Msin(ph) * 0.42) * A.mv)
ln = (((0.14 - (A.w * 0.3)) + (A.a * 0.42)) + (A.rx * 0.2))
_M.limb(c, (-5), (-26), (-s), 13, (-s), 13, 9, "#3c4038")
_M.limb(c, 5, (-26), s, 13, s, 13, 9.6, "#4c5046")
c.fillStyle = "#1a1614"
c:fillRect(((-13) - (s * 20)), (-5), 14, 5)
c:fillRect(((-1) + (s * 20)), (-5), 15, 5)
c:save()
c:translate(0, (-25))
c:rotate(ln)
do
local h
h = _M.limb(c, (-12), (-22), ((-0.45) - (A.w * 0.5)), 13, 0.4, 13, 7.4, "#54604a", _M.BSKIN)
_M.orb(c, "#8a9474", h[0], h[1], 3)
end
_M.tri(c, "#5e6a50", (-15), 8, (-17), (-16), (-11), (-30), 12, (-30), 17, (-15), 14, 8)
_M.tri(c, "#46503c", (-15), 8, (-17), (-16), (-11), (-30), (-4), (-30), (-5), 8)
c.fillStyle = "#c8c4ac"
c:fillRect((-1), (-29), 2, 36)
c:fillRect(4, (-18), 8, 9)
c.fillStyle = "#d8482e"
c:fillRect((-19), (-22), 8, 9)
c.fillStyle = "#fff"
c:fillRect((-18), (-19), 6, 2)
c.fillStyle = "#2a2620"
c:fillRect((-15), 2, 30, 4)
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
c:save()
c:translate(((-9) + (i * 1.2)), 6)
c:rotate((((-0.4) + (i * 0.22)) + (Msin(((t * 4) + i)) * 0.12)))
c.fillStyle = (TN(MOD(i, 2)) and "#e8c04a" or "#b8c0c4")
c:fillRect((-1), 0, 2.2, 11)
c:fillRect((-1), 8, 4, 3)
c:restore()
end
i = i + 1
end
end
_M.orb(c, "rgba(110,26,26,.7)", 7, (-6), 5, 7)
c:save()
c:translate(2, (-30))
c:rotate(((-ln) * 0.5))
_M.head(c, 2, (-8), 8.4, _M.BSKIN, e, nil, A.w)
_M.tri(c, "#c8c4b8", (-8), (-14), 8, (-17), 4, (-20), (-6), (-19))
c.fillStyle = "#4c5a42"
c:beginPath()
c:arc(1, (-12), 9.4, math.pi, 0)
fill(c)
c:fillRect(2, (-14), 14, 3)
c:restore()
c:save()
c:translate(9, (-17))
c:rotate(0.3)
c.fillStyle = "#120e10"
c:fillRect((-5), (-4), 8, 8)
_M.tri(c, "#e8e0d0", 2, (-4), 13, (-9), 13, 9, 2, 4)
c.fillStyle = ((e.atk == "notice") and "#ff4a30" or "#8a2a20")
c:fillRect(12, (-9), 3, 18)
c:restore()
ar = ((0.5 + (A.w * 2.1)) + (A.a * 0.6))
h = _M.limb(c, 13, (-23), ar, 13, (ar + 0.2), 13, 8, "#5e6a50", _M.BSKIN)
c:save()
c:translate(h[0], h[1])
c:rotate(((-ar) + 0.3))
c:translate(0, (-7))
c:scale(0.8, 0.8)
c.fillStyle = "#0c0a0c"
c:fillRect((-3.4), (-20), 6.8, 58)
c.fillStyle = "#b08a54"
c:fillRect((-2), (-19), 4, 55)
c.fillStyle = "#6a7478"
c:fillRect((-9), 33, 18, 5)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
c.fillStyle = (TN(MOD(i, 2)) and "#a8a290" or "#8a8472")
c:fillRect(((-9) + (i * 3)), 37, 3, ((12 + MOD((i * 7), 5)) + (Msin(((t * 6) + i)) * 1.5)))
end
i = i + 1
end
end
c:restore()
c:restore()
end, lunch = function(c, e, t, A)
local ph, s, ln, br, ar, h
ph = (e.walkT * 0.045)
s = ((Msin(ph) * 0.38) * A.mv)
ln = (((0.12 - (A.w * 0.3)) + (A.a * 0.42)) + (A.rx * 0.2))
br = (Msin((t * 2.4)) * 0.8)
_M.limb(c, (-8), (-21), (-s), 10, (-s), 10, 11, "#c8c8c0")
_M.limb(c, 8, (-21), s, 10, s, 10, 12, "#e0e0d8")
c.fillStyle = "#e8e4d0"
c:fillRect(((-17) - (s * 16)), (-7), 17, 7)
c:fillRect((1 + (s * 16)), (-7), 18, 7)
c:save()
c:translate(0, (-19))
c:rotate(ln)
c.fillStyle = "#0e1012"
_M.rr(c, (-31), (-44), 25, 40, 5)
fill(c)
c.fillStyle = "#9aa6aa"
_M.rr(c, (-29), (-42), 21, 36, 4)
fill(c)
c.fillStyle = "#c8d2d4"
c:fillRect((-27), (-40), 4, 32)
c.fillStyle = "#e07a2a"
c:fillRect((-29), (-43), 21, 4)
_M.limb(c, (-14), (-25), ((-0.4) - (A.w * 0.4)), 13, 0.4, 12, 9, "#d8d4c8", _M.BSKIN)
_M.orb(c, "#e4e0d4", 0, (-14), (21 + (br * 0.5)), (21 + (br * 0.4)))
_M.tri(c, "#f4f0e4", (-11), (-30), 14, (-31), 20, (-8), 15, 9, (-9), 9, (-15), (-8))
c.fillStyle = "#e8a02a"
c:fillRect((-12), (-9), 31, 4)
_M.orb(c, "#b8481e", 5, (-17), 6, 5)
_M.orb(c, "#8a1a22", (-4), (-2), 6, 7)
_M.orb(c, "#b8481e", 13, 1, 4, 5)
c.strokeStyle = "#5a5248"
c.lineWidth = 3
c:beginPath()
c:moveTo((-14), (-30))
c:lineTo((-4), (-14))
c:moveTo(14, (-31))
c:lineTo(10, (-16))
c:stroke()
c:save()
c:translate(4, (-33))
c:rotate(((-ln) * 0.5))
_M.head(c, 2, (-8), 8.6, _M.BSKIN, e, nil, A.w)
c.fillStyle = "rgba(244,246,240,.95)"
c:fillRect(4, (-5), 9, 8)
_M.orb(c, "#f8f6ee", 0, (-15), 11, 7)
c.fillStyle = "#4a8ac0"
c:fillRect((-10), (-12), 21, 3)
c:restore()
ar = ((0.5 + (A.w * 2.2)) + (A.a * 0.6))
h = _M.limb(c, 14, (-25), ar, 14, (ar + 0.2), 13, 10, "#e4e0d4", _M.BSKIN)
c:save()
c:translate(h[0], h[1])
c:rotate(((-ar) + 0.25))
c:translate(0, (-5))
c:scale(0.76, 0.76)
c.fillStyle = "#0c0e10"
c:fillRect((-3.4), (-8), 6.8, 40)
c.fillStyle = "#b8c2c6"
c:fillRect((-2), (-7), 4, 38)
_M.orb(c, "#0c0e10", 3, 37, 13, 10)
_M.orb(c, "#b8c2c6", 3, 37, 11, 8)
_M.orb(c, "#e07a2a", 3, 35, 8, 4.4)
c:restore()
c:restore()
end}, _K[66]))
Object_assign(_M.BA, OBJ({patient = function(c, e, t, A)
local ph, s, ln, n, hum, col, ar, h
ph = (e.walkT * 0.044)
s = ((Msin(ph) * 0.36) * A.mv)
ln = (((0.06 - (A.w * 0.25)) + (A.a * 0.42)) + (A.rx * 0.2))
n = OR(e.turnN, 0)
hum = (Msin((t * 9)) * (0.4 + (n * 0.4)))
col = (ARR({[0] = "#7fd0e0", "#e0b060", ("#ff5a48")}, 3))[n]
c.lineCap = "round"
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
local a, L2, wv
a = ((-0.5) - (i * 0.34))
L2 = (38 + (MOD(i, 2) * 10))
wv = (Msin(((t * 2) + (i * 1.4))) * 3)
c.strokeStyle = "#14121a"
c.lineWidth = 4
c:beginPath()
c:moveTo((-6), (-40))
c:quadraticCurveTo(((-6) + (Msin(a) * 20)), ((-48) + wv), ((-4) + (Msin(a) * L2)), (((-44) - ((Mcos(a) * L2) * 0.8)) + wv))
c:stroke()
do
local _t491 = c
local _t490
if (Msin(((t * 6) + i)) > 0) then
_t490 = col
else
_t490 = "#3a2a34"
end
_M.orb(_t491, _t490, ((-4) + (Msin(a) * L2)), (((-44) - ((Mcos(a) * L2) * 0.8)) + wv), 2.6)
end
end
i = i + 1
end
end
_M.limb(c, (-3), (-25), (-s), 13, (-s), 13, 5.4, "#8f9a92", "#9aa49a")
_M.limb(c, 3, (-25), s, 13, s, 13, 5.8, "#a8b2a8", "#a8b2a8")
c.fillStyle = "#7a857c"
c:fillRect(((-7) - (s * 22)), (-3.5), 9, 3.5)
c:fillRect((0 + (s * 22)), (-3.5), 10, 3.5)
c:save()
c:translate(0, (-24))
c:rotate(ln)
_M.limb(c, (-8), (-23), ((-0.3) - (A.w * 0.5)), 15, 0.3, 15, 4.6, "#a8c4c8", "#9aa49a")
c.fillStyle = "#b8d0d0"
c:beginPath()
c:moveTo((-7), (-28))
c:lineTo(8, (-28))
c:lineTo(13, (10 + hum))
c:lineTo(7, 7)
c:lineTo(2, (12 - hum))
c:lineTo((-4), 7)
c:lineTo((-11), (11 + hum))
fill(c)
c.fillStyle = "#8fb0b4"
_M.tri(c, "#8fb0b4", (-7), (-28), (-2), (-28), (-5), 8, (-11), 11)
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
_M.orb(c, "#5a8a98", ((-4) + MOD((i * 5), 13)), ((-22) + (i * 3.4)), 1)
end
i = i + 1
end
end
_M.orb(c, "rgba(120,30,40,.55)", 5, (-4), 5, 8)
c.fillStyle = "#fff"
c:fillRect((-9), 1, 6, 4)
c.fillStyle = "#d8482e"
c:fillRect((-8), 2, 4, 1)
c:save()
c:translate(1, (-29))
c:rotate((((-ln) * 0.6) + (Msin((t * 1.4)) * 0.09)))
c.fillStyle = "#16121a"
c:beginPath()
c:moveTo((-3), (-20))
c:quadraticCurveTo((-16), (-14), ((-13) + hum), 14)
c:lineTo((-7), 6)
c:lineTo((-3), 11)
c:lineTo(1, (-2))
fill(c)
_M.head(c, 2, (-9), 8.2, "#aab4a8", e, nil, (A.w * 1.3))
c.fillStyle = "#16121a"
c:beginPath()
c:moveTo((-3), (-19))
c:quadraticCurveTo(8, (-21), 10, (-12))
c:lineTo(6, (-10))
c:lineTo(4, (-13))
c:lineTo(1, (-9))
c:lineTo((-3), (-12))
c:lineTo((-6), 0)
fill(c)
c.strokeStyle = "#2a2632"
c.lineWidth = 3
c:beginPath()
c:arc(0, (-9), 11, (math.pi * 1.08), (math.pi * 1.86))
c:stroke()
c.fillStyle = "#2a2632"
_M.rr(c, (-7), (-13), 9, 11, 3)
fill(c)
_M.orb(c, col, (-2.5), (-7.5), (2.8 + (Mabs(hum) * 0.5)))
c:restore()
ar = ((0.6 + (A.w * 2.1)) + (A.a * 0.6))
h = _M.limb(c, 7, (-23), ar, 16, (ar + 0.2), 16, 5, "#b8d0d0", "#aab4a8")
_M.claw(c, h, (ar + 0.3), "#aab4a8")
c:restore()
end}, _K[67]))
_M.V.dexPic = function(cv, cat, id, dark)
local w_, h, d, c, b, e, s
w_ = OR(cv.clientWidth, 70)
h = OR(cv.clientHeight, 70)
d = Mmin(2, OR(root.devicePixelRatio, 1))
cv.width = (w_ * d)
cv.height = (h * d)
c = cv:getContext("2d")
do
local _t492
if (cat == "boss") then
_t492 = _M.D.BOSSES[id]
else
_t492 = _M.D.ENEMIES[id]
end
b = _t492
end
e = OBJ({b = b, type = id, h = b.h, w = b.w, id = 4, vx = 0, walkT = 4, st = "idle", aware = true, t = 0, tot = 1, charm = 0, stagger = 0, boss = (cat == "boss")}, _K[68])
s = ((h * (((id == "crawler") or (id == "drowned")) and 0.8 or 0.82)) / ((cat == "boss") and (b.h * 1.36) or (((id == "crawler") or (id == "drowned")) and 46 or 78)))
c:setTransform(d, 0, 0, d, 0, 0)
c:translate((w_ * 0.5), (h * 0.94))
c:scale(s, s)
_M.K2.sprite(c, (s * d), (b.h * ((cat == "boss") and 1.42 or 1.6)), (b.h * 1.75), 16, function(q)
local _t493
if (cat == "boss") then
_t493 = _M.boss(q, e, 1)
else
_t493 = _M.zombie(q, e, 1)
end
return _t493
end, OBJ({ink = "#08050d", r = 1.8, rim = "#ffb184", sh = "rgba(30,10,58,.6)", gr = 0.42}, _K[69]))
if T(dark) then
_M.K2.dark(cv, "#2c2438")
end
end
_M.V.bossSheet = function(cv)
local c
cv.width = 2200
cv.height = 1280
c = cv:getContext("2d")
forEach(Object_keys(_M.D.BOSSES), function(id, i)
return forEach(ARR({[0] = "idle", "wind", "act", ("rec")}, 4), function(st, j)
local b, e
b = _M.D.BOSSES[id]
do
local _t495 = b
local _t496 = b.h
local _t497 = b.w
local _t498 = ((j == 0) and 80 or 0)
local _t499 = st
local _t494
if (st == "wind") then
_t494 = b.moves[0]
else
_t494 = nil
end
e = OBJ({b = _t495, h = _t496, w = _t497, id = 1, vx = _t498, walkT = 30, st = _t499, atk = _t494, t = 0.05, tot = 0.8, aware = true, stagger = 0, run = (((id == "driver") and (j == 0)) and OBJ({}, nil) or nil)}, _K[70])
end
c:setTransform(2, 0, 0, 2, 0, 0)
c:translate((95 + (i * 182)), (150 + (j * 158)))
_M.K2.sprite(c, 2, (b.h * 1.42), (b.h * 1.95), 16, function(q)
return _M.boss(q, e, 1.3)
end, OBJ({ink = "#08050d", r = 2.3, rim = "#ffb184", sh = "rgba(30,10,58,.6)"}, _K[18]))
end)
end)
end
_M.spirit = function(c, t, hit)
local a
a = (LT(0, hit) and (1.9 - ((0.35 - hit) * 9)) or (2.5 + (Msin((t * 2)) * 0.12)))
c.fillStyle = "rgba(90,150,255,.55)"
c:beginPath()
c:moveTo((-26), 0)
c:quadraticCurveTo((-34), (-60), (-18), (-92))
c:lineTo(18, (-92))
c:quadraticCurveTo(36, (-56), (24 + (Msin((t * 6)) * 4)), 0)
c:lineTo(10, (-14))
c:lineTo(0, 0)
c:lineTo((-12), (-14))
fill(c)
c.fillStyle = "rgba(190,220,255,.9)"
c:fillRect((-20), (-92), 40, 7)
c:fillRect((-14), (-62), 28, 5)
c:beginPath()
c:arc(0, (-106), 14, 0, _M.TAU)
fill(c)
c.fillStyle = "#6f8fe8"
c:beginPath()
c:arc(0, (-110), 17, math.pi, 0)
fill(c)
c:fillRect((-20), (-112), 42, 5)
c:fillRect((-20), (-110), 8, 18)
c.fillStyle = "#ffd98a"
c:fillRect((-17), (-116), 34, 3)
c:fillRect((-1.5), (-142), 3, 18)
c.fillStyle = "#c58cff"
c:beginPath()
c:moveTo(1, (-142))
c:quadraticCurveTo((-20), ((-146) + (Msin((t * 5)) * 3)), (-26), ((-128) + (Msin((t * 5)) * 4)))
c:quadraticCurveTo((-12), (-134), 1, (-132))
fill(c)
c.fillStyle = "rgba(120,165,255,.95)"
c:beginPath()
c:ellipse((-22), (-84), 13, 10, (-0.4), 0, _M.TAU)
c:ellipse(20, (-84), 13, 10, 0.4, 0, _M.TAU)
fill(c)
c.fillStyle = "#10204a"
c:fillRect(1, (-109), 5, 4)
c:fillRect(9, (-109), 4, 4)
c:save()
c:translate(16, (-84))
c:rotate(((-a) + 1.57))
c.fillStyle = "rgba(150,190,255,.9)"
c:fillRect(0, (-5), 36, 10)
c.fillStyle = "#e6f0ff"
c:beginPath()
c:moveTo(34, (-9))
c:lineTo(92, (-13))
c:lineTo(104, 0)
c:lineTo(92, 9)
c:lineTo(34, 6)
fill(c)
c.fillStyle = "#c58cff"
c:fillRect(32, (-11), 5, 20)
c:restore()
end
_M.arc3 = function(c, R, s, e, q, a, w_, cols)
local en, tail
en = (s + ((e - s) * Mmin(1, (q * 1.7))))
tail = (s + ((en - s) * Mmax(0, ((q * 1.5) - 0.5))))
_M.K2.cres(c, (R + 3), tail, en, ((w_ * 5.4) + 7), "#0a0612", (a * 0.5))
do
local i
i = (LEN(cols) - 1)
while true do
if not LE(0, i) then break end
do
_M.K2.cres(c, R, tail, en, (w_ * (1.7 + (i * 1.7))), ("rgb(" .. S(cols[i]) .. ")"), (a * (0.98 - (i * 0.24))))
end
i = i - 1
end
end
end
_M.F = function(o)
return push(_M.fx, Object_assign(OBJ({t = 0, life = 0.25}, _K[71]), o))
end
_M.V.shake = function(n)
_M.shake = Mmin(16, Mmax(_M.shake, (T(_M.reduce_) and (n * 0.2) or n)))
end
_M.V.event = function(e)
repeat
do
local _t500 = e.t
if _t500 == "swing" then
if T(e.back) then
_M.F(OBJ({k = "slash", x = e.x, y = (e.y - 34), d = (-e.d), c = 2, life = 0.17, pl = 1}, _K[72]))
end
if T(e.cut) then
_M.F(OBJ({k = "cut", x = e.x, y = (e.y - 30), d = e.d, life = 0.3, x0 = e.x}, _K[73]))
end
_M.F((((T(e.mv) and (not T(e.cut))) and (not T(e.fast))) and OBJ({k = "move", mv = e.mv, n = e.n, fin = e.fin, d = e.d, t = ((-e.dur) * 0.2), life = Mmax(0.16, (e.dur * 0.55)), pl = (((e.mv == "runner") and T(e.fin)) and 0 or 1), x = e.x, y = (e.y - 34), go = ((e.mv == "runner") and e.fin)}, _K[74]) or OBJ({k = "slash", x = e.x, y = (e.y - 34), d = e.d, c = e.c, life = 0.17, pl = 1, fast = e.fast}, _K[75])))
do break end
elseif _t500 == "pass" then
_M.F(OBJ({k = "shade", x = e.x, x2 = e.x2, y = e.y, d = e.d, life = 0.36, c = "63,224,208"}, _K[76]))
do break end
elseif _t500 == "after" then
_M.F(OBJ({k = "after", x = e.x, y = (e.y - 34), d = e.d, r = e.r, life = 0.28}, _K[77]))
do break end
elseif _t500 == "fork" then
if (e.f ~= "echo") then
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
_M.P((e.x + _M.rnd((-24), 24)), (e.y - _M.rnd(0, 8)), OBJ({c = _M.FKC[e.f], vx = _M.rnd((-40), 40), vy = _M.rnd((-150), (-50)), g = 0, r = _M.rnd(1.6, 3), life = 0.4}, _K[7]))
end
i = i + 1
end
end
end
do break end
elseif _t500 == "forkHit" then
if (e.f == "drain") then
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
local l
l = 0.3
_M.P((e.x + _M.rnd((-8), 8)), (e.y + _M.rnd((-10), 10)), OBJ({c = _M.FKC.drain, vx = ((e.x2 - e.x) / l), vy = ((e.y2 - e.y) / l), g = 0, r = 3, life = l}, _K[7]))
end
i = i + 1
end
end
do break end
end
if (e.f == "burn") then
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
do
local _t503 = (e.x + _M.rnd((-8), 8))
local _t504 = (e.y + _M.rnd((-10), 10))
local _t502
if TN(MOD(i, 2)) then
_t502 = _M.FKC.burn
else
_t502 = "#ffd98a"
end
_M.P(_t503, _t504, OBJ({c = _t502, vx = _M.rnd((-90), 90), vy = _M.rnd((-190), (-40)), g = 260, r = _M.rnd(1.6, 3), life = 0.4}, _K[7]))
end
end
i = i + 1
end
end
do break end
end
if (e.f == "refund") then
_M.num_(e.x, (e.y - 24), "재사용 단축", _M.FKC.refund, 14)
do break end
end
if (e.f == "guard") then
_M.num_(e.x, (e.y - 30), "버팀", _M.FKC.guard, 15)
end
_M.F(OBJ({k = "spark", x = e.x, y = e.y, life = 0.16, r = ((e.f == "guard") and 34 or 20), c = OR(_M.FKC[e.f], "#ffffff")}, _K[78]))
do break end
elseif _t500 == "perk" then
_M.num_(e.x, (e.y - 14), "안전모", "#ffd98a", 15)
_M.F(OBJ({k = "spark", x = e.x, y = e.y, life = 0.16, r = 24, c = "#ffd98a"}, _K[78]))
do break end
elseif _t500 == "hitSoft" then
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
_M.P((e.x + _M.rnd((-8), 8)), (e.y + _M.rnd((-8), 8)), OBJ({c = "#b9a9a5", vx = _M.rnd((-90), 90), vy = _M.rnd((-110), 0), r = _M.rnd(2, 4), life = 0.35}, _K[79]))
end
i = i + 1
end
end
do break end
elseif _t500 == "blocked" then
_M.num_(e.x, (e.y - 34), "막음", "#e4eef5", 18)
_M.F(OBJ({k = "spark", x = (e.x + (_M.run.pl.dir * 8)), y = e.y, life = 0.2, r = 46, c = "#ffffff"}, _K[78]))
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = 44, c = "228,238,245", life = 0.22}, _K[80]))
_M.V.shake(3)
do break end
elseif _t500 == "deal" then
_M.num_((e.x + 20), (e.y - 14), ((e.k == 2) and "대박 ×2" or ("×" .. S(e.k))), ((e.k == 2) and "#ffcf3a" or (LT(1, e.k) and "#ffe9a0" or "#b9a9bf")), ((e.k == 2) and 21 or 14))
do break end
elseif _t500 == "cog" then
_M.F(OBJ({k = "cog", x = e.x, y = e.y, x2 = e.x2, y2 = e.y2, life = 0.22}, _K[81]))
do break end
elseif _t500 == "spread" then
do
local _t505, _t506 = ITER(e.l), 0
while _t506 < _t505.n do
local id
id = _t505[_t506]
_t506 = _t506 + 1
do
local f
f = find(_M.run.foes, function(q)
return (q.id == id)
end)
if T(f) then
_M.F(OBJ({k = "thread", x = e.x, y = e.y, x2 = f.x, y2 = (f.y - (f.h * 0.6)), life = 0.4}, _K[81]))
end
end
end
end
do break end
elseif _t500 == "room" then
_M.V.room(e.dir)
do break end
elseif _t500 == "locked" then
_M.num_(e.x, (e.y - 20), (T(e.n) and ("남은 적 " .. S(e.n)) or "잠겼다"), "#ff8f7a", 17)
_M.V.shake(2)
do break end
elseif _t500 == "clear" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y - 30), r = 170, c = "63,224,184", life = 0.55}, _K[80]))
do break end
elseif _t500 == "ambush" then
_M.flashA = 0.22
_M.flashC = "#ff3a2a"
_M.V.shake(7)
do break end
elseif _t500 == "wallHit" then
_M.F(OBJ({k = "thud", x = e.x, y = e.y, d = (-e.d), life = 0.2, r = 38}, _K[82]))
do
local i
i = 0
while true do
if not LT(i, 16) then break end
do
_M.P(e.x, (e.y + _M.rnd((-20), 20)), OBJ({c = (TN(MOD(i, 2)) and "#b8aa9c" or "#6a5c58"), vx = ((-e.d) * _M.rnd(40, 260)), vy = _M.rnd((-220), 40), r = _M.rnd(1.5, 4)}, _K[19]))
end
i = i + 1
end
end
_M.num_((e.x - (e.d * 16)), (e.y - 40), "벽꽝", "#ffcf8a", 17)
_M.kickX = (e.d * 7)
_M.V.shake(6)
do break end
elseif _t500 == "bossDown" then
_M.zoom = Mmax(_M.zoom, 0.18)
_M.zoomH = 0.5
do break end
elseif _t500 == "last" then
_M.zoom = Mmax(_M.zoom, 0.13)
_M.zoomH = 0.2
do break end
elseif _t500 == "lift" then
do
local i
i = 0
while true do
if not LT(i, 7) then break end
do
_M.P((e.x + _M.rnd((-12), 12)), (e.y - 4), OBJ({c = "#e6d6c8", vx = _M.rnd((-40), 40), vy = _M.rnd((-420), (-160)), r = _M.rnd(1.4, 3), life = 0.35}, _K[79]))
end
i = i + 1
end
end
do break end
elseif _t500 == "upper" then
_M.F(OBJ({k = "ring", x = (e.x + (e.d * 26)), y = (e.y - 40), r = 46, c = "255,226,150", life = 0.2}, _K[80]))
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
_M.P((e.x + (e.d * 24)), (e.y - 8), OBJ({c = "#ffe6a8", vx = (e.d * _M.rnd(0, 90)), vy = _M.rnd((-460), (-200)), r = _M.rnd(1.5, 3), life = 0.3}, _K[79]))
end
i = i + 1
end
end
do break end
elseif _t500 == "thump" then
do
local i
i = 0
while true do
if not LT(i, (T(e.big) and 16 or 7)) then break end
do
_M.P((e.x + _M.rnd((-18), 18)), (e.y - 2), OBJ({c = "#a89a90", vx = _M.rnd((-150), 150), vy = _M.rnd((-170), (-20)), r = _M.rnd(2, 4.6)}, _K[19]))
end
i = i + 1
end
end
if T(e.big) then
_M.F(OBJ({k = "wave", x = e.x, y = e.y, r = 74, life = 0.3, c = "255,226,170"}, _K[83]))
_M.kickY = 7
_M.V.shake(8)
else
_M.V.shake(2)
end
do break end
elseif _t500 == "spike" then
_M.F(OBJ({k = "thud", x = e.x, y = e.y, d = _M.run.pl.dir, a = 1.5, life = 0.2, r = 34}, _K[84]))
_M.num_(e.x, (e.y - 40), "내리꽂기", "#ffd98a", 17)
_M.kickY = 5
do break end
elseif _t500 == "bowl" then
_M.F(OBJ({k = "thud", x = e.x, y = e.y, d = e.d, life = 0.18, r = 32}, _K[82]))
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
_M.P(e.x, (e.y + _M.rnd((-10), 10)), OBJ({c = "#ffe0b0", vx = (e.d * _M.rnd(40, 300)), vy = _M.rnd((-160), 60), r = _M.rnd(1.5, 3), life = 0.3}, _K[79]))
end
i = i + 1
end
end
_M.num_(e.x, (e.y - 34), "꽝", "#ffcf8a", 17)
_M.kickX = (e.d * 4)
_M.V.shake(4)
do break end
elseif _t500 == "dive" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y - 30), r = 40, c = "255,240,210", life = 0.18}, _K[80]))
do break end
elseif _t500 == "diveLand" then
_M.diveT = _M.run.t
_M.F(OBJ({k = "wave", x = e.x, y = e.y, r = e.r, life = 0.34, c = "255,206,120"}, _K[83]))
do
local i
i = 0
while true do
if not LT(i, 22) then break end
do
_M.P((e.x + (_M.rnd((-e.r), e.r) * 0.7)), (e.y - 2), OBJ({c = (TN(MOD(i, 3)) and "#8c7c78" or "#d8c8b8"), vx = _M.rnd((-160), 160), vy = _M.rnd((-340), (-60)), r = _M.rnd(2, 5)}, _K[19]))
end
i = i + 1
end
end
_M.zoom = Mmax(_M.zoom, 0.05)
_M.kickY = 9
_M.V.shake(9)
do break end
elseif _t500 == "lunge" then
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
_M.P(e.x, (e.y - 3), OBJ({c = "#b9a9a5", vx = ((-e.d) * _M.rnd(40, 170)), vy = _M.rnd((-60), 0), g = 0, r = _M.rnd(2, 4.4), life = 0.3}, _K[7]))
end
i = i + 1
end
end
do break end
elseif _t500 == "grog" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y + 26), r = 44, c = "255,90,100", life = 0.3}, _K[80]))
do break end
elseif _t500 == "exeGo" then
_M.zoom = Mmax(_M.zoom, 0.1)
_M.zoomH = 0.3
do break end
elseif _t500 == "exe" then
_M.zoom = Mmax(_M.zoom, 0.16)
_M.zoomH = 0.16
_M.flashA = 0.16
_M.flashC = "#ffffff"
_M.F(OBJ({k = "thud", x = e.x, y = e.y, d = e.d, life = 0.26, r = 54, c = "#ffd23c"}, _K[85]))
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = 90, c = "255,120,110", life = 0.35}, _K[80]))
do
local i
i = 0
while true do
if not LT(i, 26) then break end
do
_M.P(e.x, (e.y + _M.rnd((-14), 14)), OBJ({c = (TN(MOD(i, 3)) and "#a3242f" or "#ff6a5a"), vx = (e.d * _M.rnd((-40), 460)), vy = _M.rnd((-330), 60), r = _M.rnd(1.6, 4.4), g = 900, life = _M.rnd(0.4, 0.8)}, _K[86]))
end
i = i + 1
end
end
_M.num_(_M.run.pl.x, (_M.run.pl.y - 88), (T(e.hp) and "처형! 체력 회복" or "처형! 탄약 +2"), (T(e.hp) and "#7dffb0" or "#ffd86a"), 19)
_M.kickX = ((-e.d) * 6)
_M.V.shake(10)
do break end
elseif _t500 == "grit" then
_M.num_(e.x, (e.y - 16), "버틴다", "#cfe4f8", 16)
do break end
elseif _t500 == "rush" then
_M.num_(e.x, (e.y - 12), "달려든다!", "#ff8f6a", 15)
do break end
elseif _t500 == "burst" then
do
local i
i = 0
while true do
if not LT(i, 16) then break end
do
do
local _t510 = (e.x + _M.rnd((-24), 24))
local _t511 = (T(e.up) and (-_M.rnd(180, 270)) or (-4))
local _t508 = (TN(MOD(i, 2)) and "#8c7c78" or "#5a4c4c")
local _t509 = _M.rnd((-160), 160)
local _t507
if T(e.up) then
_t507 = _M.rnd(0, 120)
else
_t507 = _M.rnd((-320), (-80))
end
_M.P(_t510, _t511, OBJ({c = _t508, vx = _t509, vy = _t507, r = _M.rnd(2, 6)}, _K[19]))
end
end
i = i + 1
end
end
_M.V.shake(6)
do break end
elseif _t500 == "crackHit" then
do
local i
i = 0
while true do
if not LT(i, 12) then break end
do
_M.P((e.x + _M.rnd((-14), 14)), (e.y + _M.rnd((-34), 34)), OBJ({c = (TN(MOD(i, 3)) and "#a89a8c" or "#ffe0a0"), vx = _M.rnd((-180), 180), vy = _M.rnd((-200), 0), r = _M.rnd(2, 5)}, _K[19]))
end
i = i + 1
end
end
_M.V.shake(4)
do break end
elseif _t500 == "secret" then
do
local i
i = 0
while true do
if not LT(i, 40) then break end
do
_M.P((e.x + _M.rnd((-22), 22)), (e.y + _M.rnd((-44), 44)), OBJ({c = (TN(MOD(i, 3)) and "#a89a8c" or "#ffe0a0"), vx = _M.rnd((-280), 280), vy = _M.rnd((-340), 0), r = _M.rnd(3, 8), life = 0.8}, _K[79]))
end
i = i + 1
end
end
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = 150, c = "255,215,130", life = 0.5}, _K[80]))
_M.num_(e.x, (e.y - 66), "비밀 방", "#ffcf4a", 23)
_M.V.shake(10)
_M.flashA = 0.2
_M.flashC = "#ffd98a"
do break end
elseif _t500 == "found" then
_M.num_(e.x, (e.y - 44), "숨긴 상자", "#ffe08a", 18)
do
local i
i = 0
while true do
if not LT(i, 12) then break end
do
_M.P(e.x, (e.y - 14), OBJ({c = "#ffe9a0", vy = _M.rnd((-220), (-40)), g = 300}, _K[87]))
end
i = i + 1
end
end
do break end
elseif _t500 == "boss" then
_M.cine = 2.3
_M.V.shake(6)
do break end
elseif _t500 == "hit" then
do
local f, d, me, w_, blade, wt, big, st, slam, n
if (not (T(_M.run.pl.exe) and (e.src == "melee"))) then
_M.dmgNum(e)
end
if (e.src == "dot") then
do break end
end
f = find(_M.run.foes, function(q)
return (q.id == e.id)
end)
do
local _t512 = Msign((e.x - _M.run.pl.x))
if not T(_t512) then
_t512 = _M.run.pl.dir
end
d = _t512
end
me = (e.src == "melee")
do
local _t513
if me then
_t513 = _M.D.MELEE[e.w]
else
_t513 = nil
end
w_ = _t513
end
blade = (me and w_.cut)
do
local _t514
if me then
_t514 = w_.wt
else
_t514 = ((e.src == "shot") and 0.8 or 0.9)
end
wt = _t514
end
do
local _t515 = e.fin
if not T(_t515) then
_t515 = e.crit
end
big = _t515
end
st = _M.run.pl.step
do
local _t516 = (me and e.fin)
if T(_t516) then
_t516 = includes(ARR({[0] = "crowbar", "axe", ("hammer")}, 3), e.w)
end
local _t517 = _t516
if T(_t517) then
_t517 = (not (T(st) and LT(3, st.pose)))
end
slam = _t517
end
if T(f) then
f.rx = OBJ({t = 0, n = ("r" .. S(MOD(I0((_M.time * 1000)), 997))), s = (d * f.dir), k = (T(slam) and "slam" or ""), p = (Mmin(1.5, (((0.55 + (0.4 * wt)) * (T(e.fin) and 1.35 or 1)) * (T(e.crit) and 1.15 or 1))) * (T(f.boss) and 0.55 or 1))}, _K[88])
f.die = OBJ({s = (d * f.dir), hard = (not (not (((T(e.fin) or T(e.crit)) or LT(1.25, wt)) or (e.src ~= "melee"))))}, _K[15])
end
n = Mround(((T(blade) and 9 or 5) * (T(big) and 1.4 or 1)))
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
local a, v
a = (((Mrandom() - 0.5) * (T(blade) and 0.7 or 1.5)) - (T(slam) and (-0.5) or 0.35))
v = (_M.rnd(120, (T(blade) and 520 or 340)) * (T(big) and 1.2 or 1))
_M.P((e.x + _M.rnd((-4), 4)), (e.y + _M.rnd((-6), 6)), OBJ({c = (TN(MOD(i, 3)) and "#a3242f" or "#5e1420"), vx = ((Mcos(a) * v) * d), vy = ((Msin(a) * v) - 40), r = _M.rnd(1.2, (T(blade) and 3 or 4)), g = 900, life = _M.rnd(0.35, 0.7)}, _K[86]))
end
i = i + 1
end
end
if (me and (not T(blade))) then
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
_M.P(e.x, e.y, OBJ({c = "#d8cbb8", vx = (d * _M.rnd(60, 260)), vy = _M.rnd((-200), 20), r = _M.rnd(1, 2.4), life = 0.4}, _K[79]))
end
i = i + 1
end
end
end
_M.F(OBJ({k = (T(blade) and "gash" or "thud"), x = (e.x - (d * 4)), y = e.y, d = d, a = (T(slam) and 1.1 or ((T(st) and (st.pose == 2)) and (-0.5) or 0.45)), life = ((T(big) or T(e.open)) and 0.2 or 0.13), r = ((T(e.open) and 32 or (T(big) and 26 or 19)) * (0.8 + (wt * 0.2))), c = (T(e.open) and "#2fffd0" or (T(e.crit) and "#ffd23c" or 0))}, _K[89]))
if me then
local k
k = (wt * (T(big) and 1.5 or 0.8))
_M.kickX = (((-d) * 3.4) * k)
_M.kickY = (T(slam) and (4 * k) or 0)
if T(big) then
_M.zoom = Mmax(_M.zoom, (0.02 + (0.014 * wt)))
end
_M.V.shake(((T(big) and 3.4 or 1.1) * wt))
else
_M.V.shake((T(e.crit) and 4 or 1.6))
end
do break end
end
elseif _t500 == "kill" then
do
local i
i = 0
while true do
if not LT(i, (T(e.boss) and 50 or 8)) then break end
do
_M.P((e.x + _M.rnd(((-e.w) / 2), (e.w / 2))), (e.y - _M.rnd(0, e.h)), OBJ({c = (ARR({[0] = "#8f1f2c", "#5e1420", ("#c23c44")}, 3))[MOD(i, 3)], vx = _M.rnd((-200), 200), vy = _M.rnd((-320), (-40)), r = _M.rnd(2, 5)}, _K[19]))
end
i = i + 1
end
end
_M.V.shake((T(e.boss) and 14 or 4))
do break end
elseif _t500 == "hurt" then
if T(e.blk) then
_M.num_((e.x - (_M.run.pl.dir * 34)), (e.y - 58), ("-" .. S(e.dmg)), "#ffb0a8", 14)
do break end
end
_M.num_((e.x - (_M.run.pl.dir * 34)), (e.y - 58), ("-" .. S(e.dmg)), "#ff5c5c", 21)
_M.flashA = 0.13
_M.flashC = "#c0101c"
_M.V.shake(7)
do
local d, f
do
local _t518 = Msign((e.from - _M.run.pl.x))
if not T(_t518) then
_t518 = _M.run.pl.dir
end
d = _t518
end
_M.bite = OBJ({t = _M.time, d = d}, _K[39])
f = sort(filter(_M.run.foes, function(q)
return ((not T(q.dead)) and (q.type == e.src))
end), function(a, b)
return (Mabs((a.x - e.from)) - Mabs((b.x - e.from)))
end)[0]
if (T(f) and (Mabs((f.x - e.from)) < 40)) then
f.bitAt = _M.time
end
end
do break end
elseif _t500 == "held" then
do
local f
f = find(_M.run.foes, function(q)
return (q.id == e.id)
end)
if T(f) then
f.heldAt = _M.time
end
_M.F(OBJ({k = "spark", x = e.x, y = (e.y + 26), life = 0.12, r = 15, c = "#dfe6ee"}, _K[78]))
do break end
end
elseif _t500 == "cut" then
_M.F(OBJ({k = "cutmark", x = e.x, y = (e.y - 25), life = 0.42}, _K[90]))
_M.num_(e.x, (e.y - 30), "끊었다", "#7dffe0", 15)
do break end
elseif _t500 == "gashed" then
do
local f, d
f = find(_M.run.foes, function(q)
return (q.id == e.id)
end)
d = _M.run.pl.dir
if T(f) then
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
_M.P(f.x, (f.y - (f.h * _M.rnd(0.25, 0.6))), OBJ({c = (TN(MOD(i, 2)) and "#b3202c" or "#7a121c"), vx = (d * _M.rnd((-30), 90)), vy = _M.rnd((-120), 10), r = _M.rnd(1.6, 3.4), g = 900, life = _M.rnd(0.4, 0.8)}, _K[86]))
end
i = i + 1
end
end
end
do break end
end
elseif _t500 == "heal" then
_M.num_(e.x, (e.y - 74), ("+" .. S(e.n)), "#7dffa8", 17)
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
_M.P((e.x + _M.rnd((-14), 14)), (e.y - _M.rnd(5, 55)), OBJ({c = "#7dffa8", vx = 0, vy = _M.rnd((-70), (-30)), g = 0, life = 0.7}, _K[91]))
end
i = i + 1
end
end
do break end
elseif _t500 == "perfect" then
_M.num_(e.x, (e.y - 92), "완벽 회피", "#8feaff", 19)
_M.F(OBJ({k = "ring", x = e.x, y = (e.y - 30), r = 90, c = "143,234,255", life = 0.4}, _K[80]))
_M.flashA = 0.14
_M.flashC = "#8feaff"
do break end
elseif _t500 == "counter" then
_M.num_(e.x, (e.y - 12), "반격", "#8feaff", 16)
do break end
elseif _t500 == "sneak" then
_M.num_(e.x, (e.y - 12), "기습", "#d7a6ff", 17)
do break end
elseif _t500 == "reap" then
_M.num_(e.x, (e.y - 34), "처형", "#ff4f6d", 22)
do break end
elseif _t500 == "block" then
_M.F(OBJ({k = "spark", x = e.x, y = e.y, life = 0.12, r = 14, c = "#9fd0ff"}, _K[78]))
do break end
elseif _t500 == "open" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y + 40), r = 80, c = "125,255,224", life = 0.35}, _K[80]))
do break end
elseif _t500 == "tele" then
do
local _t520 = T(e.chain)
if _t520 then
local _t519 = _M.D.BOSS_MOVES[e.m]
if not T(_t519) then
_t519 = OBJ({cd = 1}, _K[92])
end
_t520 = (not T(_t519.cd))
end
if _t520 then
_M.num_(_M.run.boss.x, ((_M.run.boss.y - _M.run.boss.h) - 36), "연속 공격", "#ff6a5c", 18)
end
end
do break end
elseif _t500 == "break" then
_M.num_(e.x, (e.y - 30), "자세 무너짐", "#ffd24d", 20)
do break end
elseif _t500 == "slam" then
_M.F(OBJ({k = "wave", x = e.x, y = e.y, r = e.r, life = 0.35, c = ((e.style == "steel") and "255,150,60" or (T(e.foe) and "255,90,70" or (T(e.soft) and "125,255,168" or "255,214,120")))}, _K[83]))
do
local i
i = 0
while true do
if not LT(i, 18) then break end
do
_M.P((e.x + (_M.rnd((-e.r), e.r) * 0.6)), e.y, OBJ({c = "#8c7c78", vy = _M.rnd((-260), (-60)), r = _M.rnd(2, 5)}, _K[93]))
end
i = i + 1
end
end
_M.V.shake(10)
do break end
elseif _t500 == "boom" then
if ((e.style == "pop") or (e.style == "crack")) then
do
local _t522 = ((e.style == "pop") and "boom" or "rubble")
local _t523 = e.x
local _t521
if (e.style == "pop") then
_t521 = e.y
else
_t521 = Mmin(e.y, (-15))
end
_M.F(OBJ({k = _t522, x = _t523, y = _t521, r = e.r, life = 0.26}, _K[94]))
end
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
_M.P(e.x, e.y, OBJ({c = ((e.style == "crack") and "#b9bcc0" or (TN(MOD(i, 2)) and "#ffb24a" or "#ff6a3a")), vx = _M.rnd((-240), 240), vy = _M.rnd((-240), 40), life = _M.rnd(0.2, 0.45)}, _K[95]))
end
i = i + 1
end
end
_M.V.shake(4)
do break end
end
if (((e.style == "parcel") or (e.style == "rubble")) or (e.style == "chain")) then
local cs
_M.F(OBJ({k = e.style, x = e.x, y = e.y, r = e.r, life = ((e.style == "parcel") and 0.45 or 0.5)}, _K[94]))
cs = (OBJ({parcel = ARR({[0] = "#fff4e0", "#d9a860", ("#ffe08a")}, 3), rubble = ARR({[0] = "#8d9096", "#b9bcc0", ("#5f6268")}, 3), chain = ARR({[0] = "#5fa8ff", "#ff5a5a", ("#dfe8f5")}, 3)}, _K[96]))[e.style]
do
local i
i = 0
while true do
if not LT(i, 16) then break end
do
_M.P((e.x + _M.rnd((-20), 20)), e.y, OBJ({c = cs[MOD(i, 3)], vx = _M.rnd((-200), 200), vy = _M.rnd((-300), (-40)), g = (((e.style == "parcel") and (MOD(i, 3) ~= 1)) and 160 or 700), r = _M.rnd(3, 7), life = _M.rnd(0.5, 0.9)}, _K[7]))
end
i = i + 1
end
end
_M.V.shake(9)
do break end
end
_M.F(OBJ({k = "boom", x = e.x, y = e.y, r = e.r, life = 0.38, gas = e.gas}, _K[97]))
do
local i
i = 0
while true do
if not LT(i, 18) then break end
do
_M.P(e.x, e.y, OBJ({c = (T(e.gas) and "#bfe25c" or (TN(MOD(i, 2)) and "#ffb24a" or "#ff6a3a")), vx = _M.rnd((-320), 320), vy = _M.rnd((-320), 60), life = _M.rnd(0.3, 0.8)}, _K[95]))
end
i = i + 1
end
end
_M.V.shake(9)
do break end
elseif _t500 == "zap" or _t500 == "blink" then
_M.F(OBJ({k = e.t, x = e.x, y = e.y, x2 = e.x2, y2 = e.y2, life = ((e.t == "zap") and 0.18 or 0.25)}, _K[81]))
do break end
elseif _t500 == "thunder" then
_M.F(OBJ({k = "thunder", x = e.x, y = e.y, life = 0.25}, _K[90]))
_M.flashA = 0.2
_M.flashC = "#cfe6ff"
_M.V.shake(8)
do break end
elseif _t500 == "shot" or _t500 == "tshot" then
do
local G, own, tip
do
local _t524 = _M.D.GUN[e.look]
if not T(_t524) then
_t524 = _M.D.GUN.pistol
end
G = _t524
end
own = (e.t == "shot")
tip = (T(G.long) and 25 or 13)
if (e.look == "crossbow") then
_M.kickX = ((-e.d) * 3)
do break end
end
do
local _t526 = (e.x + (own and (e.d * tip) or 0))
local _t527 = (e.y - (own and 6 or 0))
local _t528 = e.d
local _t529 = (T(G.auto) and 0.05 or 0.08)
local _t525
if own then
_t525 = G.mz
else
_t525 = 0.7
end
_M.F(OBJ({k = "muzzle", x = _t526, y = _t527, d = _t528, life = _t529, r = _t525}, _K[82]))
end
if own then
_M.kickX = ((-e.d) * G.kick)
if LT(6, G.kick) then
_M.V.shake((3 + (G.kick * 0.3)))
end
if (e.look ~= "nailgun") then
local sc
sc = ((G.cls == "산탄총") and "#c8342c" or ((e.look == "m79") and "#8d959c" or "#e8c25a"))
_M.P((e.x - (e.d * 20)), (e.y - 4), OBJ({c = sc, vx = ((-e.d) * _M.rnd(60, 130)), vy = _M.rnd((-260), (-190)), r = (((G.cal == "7.62mm") or (G.cls == "산탄총")) and 3 or 2.2), life = 0.9}, _K[79]))
do
local i
i = 0
while true do
if not LT(i, (T(G.auto) and 2 or 6)) then break end
do
_M.P((e.x + (e.d * (tip - 8))), e.y, OBJ({c = "#a8a0aa", vx = (e.d * _M.rnd(20, 130)), vy = _M.rnd((-60), 10), g = (-40), r = 3, life = 0.4}, _K[7]))
end
i = i + 1
end
end
end
end
do break end
end
elseif _t500 == "dodge" then
do
local i
i = 0
while true do
if not LT(i, 7) then break end
do
_M.P(e.x, (e.y - 3), OBJ({c = "#b9a9a5", vx = ((-e.d) * _M.rnd(30, 130)), vy = _M.rnd((-50), 0), g = 0, r = _M.rnd(2, 5)}, _K[98]))
end
i = i + 1
end
end
do break end
elseif _t500 == "land" then
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
_M.P((e.x + _M.rnd((-10), 10)), (e.y - 1), OBJ({c = "#b9a9a5", vx = _M.rnd((-60), 60), vy = _M.rnd((-40), 0), g = 0}, _K[99]))
end
i = i + 1
end
end
do break end
elseif _t500 == "alert" then
_M.F(OBJ({k = "alert", x = e.x, y = (e.y - 14), life = 0.7}, _K[90]))
do break end
elseif _t500 == "scream" then
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = 260, c = "255,120,140", life = 0.6}, _K[80]))
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = 170, c = "255,120,140", life = 0.5}, _K[80]))
_M.V.shake(6)
do break end
elseif _t500 == "noise" then
if LT(200, e.r) then
_M.F(OBJ({k = "ring", x = e.x, y = (-30), r = Mmin(320, (e.r * 0.6)), c = "255,255,255", life = 0.35, a = 0.25}, _K[100]))
end
do break end
elseif _t500 == "splash" then
do
local i
i = 0
while true do
if not LT(i, 12) then break end
do
_M.P(e.x, Mmin((-2), e.y), OBJ({c = e.color, vy = _M.rnd((-220), (-40))}, _K[101]))
end
i = i + 1
end
end
do break end
elseif _t500 == "snap" then
_M.num_(e.x, (e.y - 40), "걸렸다", "#ffd24d", 15)
do break end
elseif _t500 == "crash" then
_M.V.shake(12)
do
local i
i = 0
while true do
if not LT(i, 14) then break end
do
_M.P(e.x, (e.y - _M.rnd(0, 60)), OBJ({c = "#9a8f92"}, _K[102]))
end
i = i + 1
end
end
do break end
elseif _t500 == "rage" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y + 40), r = 240, c = "255,70,60", life = 0.7}, _K[80]))
_M.V.shake(9)
do break end
elseif _t500 == "gear" then
if LE(3, e.g.rar) then
_M.F(OBJ({k = "pillar", life = 0.8, pl = 1, c = _M.D.RARITY[e.g.rar].color}, _K[103]))
do
local i
i = 0
while true do
if not LT(i, 22) then break end
do
do
local _t531 = e.x
local _t532 = e.y
local _t530
if TN(MOD(i, 3)) then
_t530 = _M.D.RARITY[e.g.rar].color
else
_t530 = "#fff"
end
_M.P(_t531, _t532, OBJ({c = _t530, vx = _M.rnd((-200), 200), vy = _M.rnd((-420), (-60)), g = 300, life = _M.rnd(0.5, 1), r = _M.rnd(2, 6)}, _K[104]))
end
end
i = i + 1
end
end
end
do break end
elseif _t500 == "level" then
_M.F(OBJ({k = "levelup", life = 0.9, pl = 1, lv = e.lv}, _K[105]))
_M.flashA = 0.3
_M.flashC = "#ffe9a0"
do break end
elseif _t500 == "gearDrop" then
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = (60 + (e.rar * 22)), c = (LE(4, e.rar) and "255,177,61" or ((e.rar == 3) and "201,139,255" or "255,255,255")), life = 0.5}, _K[80]))
if LE(3, e.rar) then
_M.flashA = 0.25
_M.flashC = _M.D.RARITY[e.rar].color
_M.V.shake(6)
end
do break end
elseif _t500 == "xp" then
_M.num_((_M.run.pl.x - 34), (_M.run.pl.y - 78), ("경험치 " .. S(e.n)), "#b9a7ff", 14)
do break end
elseif _t500 == "mat" then
_M.num_(e.x, (e.y - 30), ((S(_M.D.MATS[e.id].name) .. " +") .. S(e.n)), _M.D.MATS[e.id].color, 13)
do break end
elseif _t500 == "loot" then
do
local i
i = 0
do
local _t533 = Object_keys(e.got)
for _t534 = 0, _t533.n - 1 do
local k = _t533[_t534]
do
do
local _t537 = e.x
local _t536 = (e.y - 58)
local _t535 = i
i = _t535 + 1
_M.num_(_t537, (_t536 - (_t535 * 16)), ((S(_M.D.MATS[k].name) .. " +") .. S(e.got[k])), _M.D.MATS[k].color, 14)
end
end
end
end
if T(e.dbl) then
do
local _t540 = e.x
local _t539 = (e.y - 60)
local _t538 = i
i = _t538 + 1
_M.num_(_t540, (_t539 - (_t538 * 16)), "대박! 두 배", "#ffe14d", 20)
end
end
if (not T(i)) then
_M.num_(e.x, (e.y - 58), (T(e.full) and "가방이 가득 찼다" or "비었다"), "#c8c0c4", 13)
end
do
local k
k = 0
while true do
if not LT(k, 9) then break end
do
_M.P(e.x, (e.y - 24), OBJ({c = "#ffe9b0", g = 300}, _K[106]))
end
k = k + 1
end
end
do break end
end
elseif _t500 == "halo" then
_M.F(OBJ({k = "halo", life = 1.1, pl = 1}, _K[107]))
do break end
elseif _t500 == "chain" then
_M.F(OBJ({k = "links", x = e.x, y = e.y, l = e.l, life = 0.34}, _K[108]))
do break end
elseif _t500 == "ward" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y - 30), r = 46, c = "120,210,255", life = 0.4}, _K[80]))
do break end
elseif _t500 == "wardHit" then
_M.num_(e.x, (e.y - 84), "보호막", "#7fd6ff", 16)
do break end
elseif _t500 == "charged" then
_M.num_(e.x, (e.y - 88), "한 발 공짜", "#ffe14d", 15)
do break end
elseif _t500 == "focus" then
_M.num_(e.x, (e.y - 100), ("기술 -" .. S(e.n) .. "초"), "#8feaff", 16)
do break end
elseif _t500 == "carAlarm" then
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = 300, c = "255,200,80", life = 0.6}, _K[80]))
_M.num_(e.x, (e.y - 40), "경보", "#ffd45e", 20)
_M.V.shake(4)
do break end
elseif _t500 == "wobble" then
_M.V.shake(2)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
_M.P((e.x + _M.rnd((-18), 18)), e.y, OBJ({c = "#f0d9a8"}, _K[102]))
end
i = i + 1
end
end
do break end
elseif _t500 == "tilt" then
_M.num_(e.x, (e.y - 34), "기운다", "#ff8f6a", 18)
do break end
elseif _t500 == "rackDown" then
_M.V.shake(12)
_M.num_(e.x, (e.y - 70), "와르르", "#ffd45e", 22)
do
local i
i = 0
while true do
if not LT(i, 34) then break end
do
_M.P((e.x + _M.rnd((-70), 70)), (e.y - _M.rnd(0, 30)), OBJ({c = (ARR({[0] = "#e0705d", "#f0c65e", "#84c6a4", ("#8c7c78")}, 4))[MOD(i, 4)], vy = _M.rnd((-300), (-60)), vx = _M.rnd((-180), 180), r = _M.rnd(3, 7)}, _K[109]))
end
i = i + 1
end
end
do break end
elseif _t500 == "cartGo" then
_M.V.shake(5)
do break end
elseif _t500 == "wire" then
_M.flashA = 0.22
_M.flashC = "#ff3a30"
_M.V.shake(5)
do break end
elseif _t500 == "fixed" then
_M.num_(e.x, (e.y - 74), ((e.k == "mailbox") and "배달 완료" or "연결됨"), "#3fe0b8", 18)
do break end
elseif _t500 == "fell" then
_M.num_(e.x, (e.y - 16), "추락", "#ffb27a", 17)
_M.V.shake(4)
do break end
elseif _t500 == "sealed" then
_M.num_(e.x, (e.y - 20), "닿지 않는다", "#c8c0c4", 15)
do break end
elseif _t500 == "crackWarn" then
_M.V.shake(2)
do break end
elseif _t500 == "holeOpen" then
do
local i
i = 0
while true do
if not LT(i, 26) then break end
do
_M.P((e.x + _M.rnd(((-e.w) / 2), (e.w / 2))), 4, OBJ({c = (TN(MOD(i, 2)) and "#8a8078" or "#4a4650"), vx = _M.rnd((-60), 60), vy = _M.rnd((-90), 260), r = _M.rnd(3, 8)}, _K[19]))
end
i = i + 1
end
end
_M.V.shake(8)
do break end
elseif _t500 == "relay" then
_M.flashA = 0.3
_M.flashC = "#fff"
_M.V.shake(6)
do break end
elseif _t500 == "potFall" then
do
local i
i = 0
while true do
if not LT(i, 22) then break end
do
_M.P((e.x + _M.rnd((-14), 14)), (-6), OBJ({c = (((e.v == 1) and ARR({[0] = "#d8dcd8", ("#6a7478")}, 2) or ((e.v == 2) and ARR({[0] = "#5a3a24", ("#c8483a")}, 2) or ARR({[0] = "#c0563a", ("#6a8a4a")}, 2))))[MOD(i, 2)], vx = _M.rnd((-240), 240), vy = _M.rnd((-300), (-40)), r = _M.rnd(3, 7)}, _K[19]))
end
i = i + 1
end
end
_M.V.shake(7)
do break end
elseif _t500 == "classHit" then
_M.V.shake(3)
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
_M.P((e.x + _M.rnd((-24), 24)), e.y, OBJ({c = "#a8744a", vx = _M.rnd((-160), 160), vy = _M.rnd((-160), 0), r = _M.rnd(2, 5)}, _K[19]))
end
i = i + 1
end
end
do break end
elseif _t500 == "classSafe" then
_M.num_(e.x, (e.y - 70), "교실을 지켰다", "#3fe0b8", 20)
do break end
elseif _t500 == "classLost" then
_M.num_(e.x, (e.y - 60), "문이 부서졌다", "#ff6a5a", 20)
_M.V.shake(8)
do break end
elseif _t500 == "called" then
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = 260, c = "255,180,80", life = 0.5}, _K[80]))
do break end
elseif _t500 == "fedBoss" then
_M.num_(e.x, (e.y - 20), (S(e.n) .. "명을 먹었다"), "#ff9a5a", 19)
do break end
elseif _t500 == "dropOff" then
_M.num_(e.x, (e.y - 14), "뛰어내렸다", "#ffb27a", 16)
do break end
elseif _t500 == "tagIn" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y - 30), r = 90, c = "120,255,220", life = 0.35}, _K[80]))
do
local i
i = 0
while true do
if not LT(i, 22) then break end
do
_M.P((e.x + _M.rnd((-14), 14)), (e.y - _M.rnd(0, 60)), OBJ({c = (TN(MOD(i, 2)) and "#c8fff0" or "#3fe0b8"), vx = ((-e.d) * _M.rnd(40, 340)), vy = _M.rnd((-120), 40), r = _M.rnd(2, 5)}, _K[19]))
end
i = i + 1
end
end
_M.V.shake(5)
do break end
elseif _t500 == "geyser" or _t500 == "plunge" then
do
local i
i = 0
while true do
if not LT(i, 34) then break end
do
_M.P((e.x + _M.rnd((-34), 34)), (e.y - _M.rnd(0, 20)), OBJ({c = (TN(MOD(i, 3)) and "#a8e0ec" or "#ffffff"), vx = _M.rnd((-160), 160), vy = _M.rnd((-520), (-120)), r = _M.rnd(2, 5)}, _K[19]))
end
i = i + 1
end
end
_M.V.shake(((e.t == "plunge") and 3 or 8))
do break end
elseif _t500 == "flood" then
_M.V.shake(4)
do break end
elseif _t500 == "drain" then
do
local i
i = 0
while true do
if not LT(i, 18) then break end
do
_M.P((e.x + _M.rnd((-10), 10)), e.y, OBJ({c = (TN(MOD(i, 2)) and "#c8f0ff" or "#ff9a5a"), vx = _M.rnd((-220), 220), vy = _M.rnd((-260), 0), r = _M.rnd(2, 4)}, _K[19]))
end
i = i + 1
end
end
_M.num_(e.x, (e.y - 40), "배수", "#8fe0ff", 18)
_M.V.shake(4)
do break end
elseif _t500 == "heel" then
_M.V.shake(5)
do break end
elseif _t500 == "snare" then
_M.num_(e.x, (e.y - 74), "붙잡힘", "#8fe0ff", 17)
do break end
elseif _t500 == "vanish" then
do
local i
i = 0
while true do
if not LT(i, 26) then break end
do
_M.P((e.x + _M.rnd((-30), 30)), (e.y - _M.rnd(0, 90)), OBJ({c = (TN(MOD(i, 2)) and "#1b2c30" or "#4a7a78"), vx = _M.rnd((-200), 200), g = 0, r = _M.rnd(3, 8)}, _K[110]))
end
i = i + 1
end
end
do break end
elseif _t500 == "hook" then
_M.F(OBJ({k = "hook", x = e.x, y = e.y, d = e.d, len = e.len, life = 0.28}, _K[111]))
_M.V.shake(5)
do break end
elseif _t500 == "tillBreak" then
do
local i
i = 0
while true do
if not LT(i, 26) then break end
do
_M.P(e.x, (e.y - _M.rnd(0, 30)), OBJ({c = (ARR({[0] = "#8b98a6", "#e8655a", ("#ffe08a")}, 3))[MOD(i, 3)], vx = _M.rnd((-300), 300), vy = _M.rnd((-380), (-60)), r = _M.rnd(3, 8), life = 0.8}, _K[79]))
end
i = i + 1
end
end
_M.V.shake(9)
do break end
elseif _t500 == "boxFall" then
_M.F(OBJ({k = "parcel", x = e.x, y = (-14), r = e.r, life = 0.4}, _K[94]))
do
local i
i = 0
while true do
if not LT(i, 14) then break end
do
_M.P(e.x, (-6), OBJ({c = (TN(MOD(i, 2)) and "#d9a860" or "#ffdf3a"), vx = _M.rnd((-220), 220), vy = _M.rnd((-300), (-40)), r = _M.rnd(3, 7)}, _K[19]))
end
i = i + 1
end
end
_M.V.shake(7)
do break end
elseif _t500 == "gasPop" then
do
local i
i = 0
while true do
if not LT(i, 16) then break end
do
_M.P(e.x, e.y, OBJ({c = "#e8e2d0", vx = _M.rnd((-160), 160), vy = _M.rnd((-120), 0), g = (-40), r = _M.rnd(5, 11), life = 0.8}, _K[7]))
end
i = i + 1
end
end
do break end
elseif _t500 == "ivBreak" then
_M.num_(e.x, (e.y - 30), "부서짐", "#9fffd0", 16)
do
local i
i = 0
while true do
if not LT(i, 16) then break end
do
_M.P(e.x, e.y, OBJ({c = (TN(MOD(i, 2)) and "#a0ffd0" or "#fff"), r = _M.rnd(2, 6)}, _K[112]))
end
i = i + 1
end
end
_M.V.shake(5)
do break end
elseif _t500 == "voice" then
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = 60, c = (T(e.lo) and "255,214,60" or "190,110,255"), life = 0.3}, _K[80]))
do break end
elseif _t500 == "sick" then
_M.num_(e.x, (e.y - 92), "회복 절반", "#9fe07a", 16)
do break end
elseif _t500 == "pillar" then
_M.F(OBJ({k = "holy", x = e.x, y = e.y, r = e.r, life = 0.34}, _K[94]))
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
_M.P((e.x + (_M.rnd((-e.r), e.r) * 0.6)), (e.y - 4), OBJ({c = "#ffe9a0", vx = _M.rnd((-50), 50), vy = _M.rnd((-260), (-80)), g = 0, r = _M.rnd(2, 4)}, _K[98]))
end
i = i + 1
end
end
_M.V.shake(2)
do break end
elseif _t500 == "wispPop" then
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = 34, c = "110,180,255", life = 0.25}, _K[80]))
do
local i
i = 0
while true do
if not LT(i, 7) then break end
do
_M.P(e.x, e.y, OBJ({c = (TN(MOD(i, 2)) and "#7fc4ff" or "#e0f4ff"), g = 0, life = 0.35}, _K[113]))
end
i = i + 1
end
end
do break end
elseif _t500 == "snipe" then
_M.F(OBJ({k = "snipe", x = e.x, y = e.y, d = e.d, life = 0.4, len = e.len}, _K[114]))
_M.flashA = 0.18
_M.flashC = "#dff0ff"
_M.V.shake(11)
_M.kickX = ((-e.d) * 9)
do break end
elseif _t500 == "aimed" then
_M.num_(e.x, (e.y - 80), "숨을 골랐다", "#a8d8ff", 14)
do break end
elseif _t500 == "hexed" then
_M.num_(e.x, (e.y - 8), "저주", "#c58cff", 14)
do break end
elseif _t500 == "trick" then
_M.num_(e.x, (e.y - 24), e.k, "#7fc4ff", 19)
do break end
elseif _t500 == "ring" then
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = e.r, c = "255,200,110", life = 0.3}, _K[80]))
do break end
elseif _t500 == "summoned" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y - 40), r = 160, c = "197,140,255", life = 0.6}, _K[80]))
_M.V.shake(6)
do break end
elseif _t500 == "grab" then
_M.F(OBJ({k = "spark", x = e.x, y = (e.y - 34), life = 0.18, r = 30, c = "#ffd98a"}, _K[78]))
do break end
elseif _t500 == "rooted" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y - 6), r = 24, c = "140,220,120", life = 0.35}, _K[80]))
do break end
elseif _t500 == "blood" then
do
local i
i = 0
while true do
if not LT(i, 10) then break end
do
_M.P(e.x, e.y, OBJ({c = "#d02a3a", r = _M.rnd(2, 4)}, _K[112]))
end
i = i + 1
end
end
do break end
elseif _t500 == "shade" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y - 30), r = 60, c = "183,154,255", life = 0.35}, _K[80]))
do break end
elseif _t500 == "flashPop" then
_M.flashA = (T(e.hit) and 0.95 or 0.4)
_M.flashC = "#ffffff"
_M.F(OBJ({k = "ring", x = e.x, y = e.y, r = 260, c = "255,255,255", life = 0.5}, _K[80]))
_M.V.shake(8)
if (not T(e.hit)) then
_M.num_(_M.run.pl.x, (_M.run.pl.y - 84), "등졌다", "#7dffe0", 17)
end
do break end
elseif _t500 == "beamHit" then
if (LT((_M.run.pl.x - 500), e.x) and LT(e.x, (_M.run.pl.x + 500))) then
_M.V.shake(4)
end
do break end
elseif _t500 == "fade" or _t500 == "horn" then
_M.F(OBJ({k = "ring", x = e.x, y = (e.y - 20), r = 150, c = ((e.t == "horn") and "255,220,120" or "170,230,225"), life = 0.5}, _K[80]))
do break end
elseif _t500 == "mastery" then
if T(e.perk) then
_M.num_(_M.run.pl.x, (_M.run.pl.y - 104), e.perk.name, _M.D.CLASS[e.c].color, 22)
_M.F(OBJ({k = "ring", x = _M.run.pl.x, y = (_M.run.pl.y - 30), r = 110, c = "255,240,190", life = 0.5}, _K[80]))
end
do break end
elseif _t500 == "sklv" then
_M.num_(_M.run.pl.x, (_M.run.pl.y - 96), (S(_M.D.SKILLS[e.id].name) .. " Lv " .. S(e.l)), "#35f0c2", 17)
do break end
elseif _t500 == "fort" then
_M.num_(e.x, (e.y - 74), "막음", "#9fd0ff", 19)
do break end
end
end
until true
end
_M.V.draw = function(dt, alpha)
local p, vw, vh, tx, cx, wantY, sky, dl, day, nt, wantN, sm, gy, sh, mk2, zm, ox, oy, L, sunX, sunY, K, out, lit, gb, gr, vis, chs, od2, order
local dark, fl, dk, hp
if (not T(_M.run)) then
do return end
end
_M.time = (_M.time + dt)
_M.K2.tick()
if (LT(0, dt) and (not T(_M.V.pin))) then
_M.slowN = _M.slowN + 1
if LT(0.027, dt) then
_M.slow = _M.slow + 1
end
if LE(90, _M.slowN) then
if LT(45, _M.slow) then
if LT(1, _M.V.DU) then
_M.V.dens(1)
else
if (not T(_M.K2.low)) then
_M.K2.low = true
end
end
end
do
_M.slowN = 0
local _t541 = _M.slowN
_M.slow = _t541
end
end
end
p = _M.run.pl
vw = (_M.W / _M.S_)
vh = (_M.H / _M.S_)
tx = ((p.x + (T(_M.coarseLand) and (vw * 0.12) or (p.dir * (T(_M.port) and 75 or 46)))) + (p.vx * 0.12))
_M.cam.x = (_M.cam.x + ((tx - _M.cam.x) * Mmin(1, (dt * 5))))
cx = Mmax(((vw / 2) - 46), Mmin(((_M.run.len - (vw / 2)) + 46), _M.cam.x))
if LT((_M.run.len + 92), vw) then
cx = (_M.run.len / 2)
end
wantY = Mmin(0, (p.y + (vh * 0.32)))
_M.cam.y = (_M.cam.y + ((wantY - _M.cam.y) * Mmin(1, (dt * 4))))
_M.g:setTransform(_M.dpr, 0, 0, _M.dpr, 0, 0)
sky = _M.g:createLinearGradient(0, 0, 0, _M.H)
dl = (_M.D.RULES.dusk * 1.9)
day = (T(_M.run.night) and 0 or Mmax(0, Mmin(1, ((dl - _M.run.time) / dl))))
nt = _M.run.night
wantN = (T(nt) and 1 or 0)
_M.nk = (_M.nk + ((wantN - _M.nk) * Mmin(1, (dt * 1.6))))
if LT(_M.run.t, 0.2) then
_M.nk = wantN
end
sm = function(a, b, c)
return _M.hexMix(_M.hexMix(a, b, Mmin(1, (day * 1.25))), c, _M.nk)
end
sky:addColorStop(0, sm(_M.th.sky[0], "#4a4488", "#0a1030"))
sky:addColorStop(0.55, sm(_M.th.sky[1], "#f0826a", "#1a2450"))
sky:addColorStop(0.95, sm(_M.th.sky[2], "#ffd07a", "#3c4a80"))
_M.g.fillStyle = sky
_M.g:fillRect(0, 0, _M.W, _M.H)
gy = Mround((vh * (T(_M.coarseLand) and 0.72 or 0.8)))
sh = (T(_M.V.calm) and (_M.shake * 0.15) or _M.shake)
_M.shake = (_M.shake * Mpow(0.002, dt))
_M.ddt = dt
if LT(0, _M.zoomH) then
_M.zoomH = (_M.zoomH - dt)
else
if (not (LT(0, _M.run.stop) or LT(0, p.hold))) then
_M.kickX = (_M.kickX * Mpow(0.00002, dt))
_M.kickY = (_M.kickY * Mpow(0.00002, dt))
_M.zoom = (_M.zoom * Mpow(0.0006, dt))
end
end
mk2 = ((T(_M.reduce_) or T(_M.V.calm)) and 0.2 or 1)
zm = (((_M.zoom * mk2) > 0.002) and (1 + (_M.zoom * mk2)) or 1)
_M.V.zm = zm
_M.V.rot = ((((_M.run.rule.id == "heel") and (not T(_M.V.calm))) and (not LT(0, _M.cine))) and (OR(_M.run.rs.a, 0) * 0.026) or 0)
ox = ((_M.rnd((-sh), sh) * 0.6) + (_M.kickX * mk2))
oy = ((_M.rnd((-sh), sh) * 0.6) + (_M.kickY * mk2))
L = (cx - (vw / 2))
_M.run.view = ARR({[0] = L, ((L + vw))}, 2)
_M.g:scale(_M.S_, _M.S_)
sunX = ((vw * 0.74) - MOD((L * 0.02), (vw * 1.4)))
sunY = (((gy - 176) - (_M.cam.y * 0.1)) - ((58 * (1 - day)) * ((_M.th.wx == "leaf") and 1 or 0)))
if (((T(_M.th.open) and (not T(nt))) and LT(day, 0.35)) and (_M.th.wx == "leaf")) then
_M.g.globalCompositeOperation = "lighter"
_M.g.globalAlpha = 0.5
_M.g:drawImage(_M.K2.glow("#fff3c0"), (sunX - 110), (sunY - 110), 220, 220)
_M.g.globalAlpha = 1
_M.g.globalCompositeOperation = "source-over"
_M.g.fillStyle = "#fffbe2"
_M.g:beginPath()
_M.g:arc(sunX, sunY, 19, 0, _M.TAU)
fill(_M.g)
else
if (T(_M.th.open) and (not T(nt))) then
_M.g.globalCompositeOperation = "lighter"
_M.g:drawImage(_M.K2.glow(("rgb(" .. S(_M.th.fog) .. ")")), (sunX - 260), (sunY - 260), 520, 520)
_M.g.globalCompositeOperation = "source-over"
_M.g.fillStyle = _M.shade(_M.th.sky[2], 0.55)
_M.g:beginPath()
_M.g:arc(sunX, sunY, 40, 0, _M.TAU)
fill(_M.g)
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
_M.g.fillStyle = _M.th.sky[1]
_M.g:fillRect((sunX - 46), ((sunY + 2) + (i * 10)), 92, (1.6 + (i * 1.5)))
end
i = i + 1
end
end
else
if T(_M.th.open) then
_M.g.fillStyle = "#d7e2ff"
_M.g.globalAlpha = 0.9
_M.g:beginPath()
_M.g:arc(sunX, (sunY - 30), 22, 0, _M.TAU)
fill(_M.g)
_M.g.globalAlpha = 1
end
end
end
if (T(_M.th.open) and LT(_M.nk, 0.6)) then
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local w_, x, y
w_ = (70 + MOD((i * 37), 60))
x = (MOD(((MOD((((i * 190) + (_M.time * (3 + (MOD(i, 3) * 2)))) - (L * 0.05)), (vw + 240)) + vw) + 240), (vw + 240)) - 140)
y = (((gy - 300) + MOD((i * 53), 90)) - (_M.cam.y * 0.05))
_M.g.fillStyle = (LT(0.4, day) and "rgba(255,206,170,.8)" or "rgba(255,255,255,.88)")
do
local _t542, _t543 = ITER(ARR({[0] = ARR({[0] = 0, 10, w_, (9)}, 4), ARR({[0] = (w_ * 0.14), 3, (w_ * 0.5), (9)}, 4), (ARR({[0] = (w_ * 0.34), (-5), (w_ * 0.34), (10)}, 4))}, 3)), 0
while _t543 < _t542.n do
local q
q = _t542[_t543]
_t543 = _t543 + 1
do
_M.g:fillRect(Mround((x + q[0])), (y + q[1]), q[2], q[3])
end
end
end
_M.g.fillStyle = (LT(0.4, day) and "rgba(210,130,140,.5)" or "rgba(168,200,224,.6)")
_M.g:fillRect(Mround((x + 4)), (y + 17), (w_ - 12), 3)
end
i = i + 1
end
end
end
K = (_M.S_ * _M.dpr)
if T(_M.th.open) then
do
local _t544, _t545 = ITER(ARR({[0] = ARR({[0] = 0, (0.12)}, 2), (ARR({[0] = 1, (0.3)}, 2))}, 2)), 0
while _t545 < _t544.n do
local d, par
local _t546 = _t544[_t545]
d = _t546[0]
par = _t546[1]
_t545 = _t545 + 1
do
local c, sx
c = _M.skyline(d)
sx = (-MOD((L * par), 1400))
if LT(0, sx) then
sx = (sx - 1400)
end
_M.g:setTransform(1, 0, 0, 1, 0, 0)
do
while true do
if not LT(sx, vw) then break end
do
_M.g:drawImage(c, Mround((sx * K)), Mround((((gy - 390) - (_M.cam.y * par)) * K)))
end
sx = (sx + 1400)
end
end
_M.g:setTransform(K, 0, 0, K, 0, 0)
end
end
end
end
_M.g:translate(((-L) + ox), ((gy - _M.cam.y) + oy))
do
local i
i = Mfloor(((L - 10) / 520))
while true do
if not ((i * 520) < ((L + vw) + 10)) then break end
do
local c
c = _M.tile(i)
_M.g:setTransform(1, 0, 0, 1, 0, 0)
_M.g:drawImage(c, Mround(((((i * 520) - L) + ox) * K)), Mround(((((gy - _M.cam.y) + oy) - 420) * K)))
_M.g:setTransform(K, 0, 0, K, ((ox - L) * K), (((gy - _M.cam.y) + oy) * K))
end
i = i + 1
end
end
if (not T(_M.th.open)) then
_M.g.fillStyle = _M.shade(_M.th.wall[0], (-0.4))
_M.g:fillRect((L - 20), (-1200), (vw + 40), 781)
end
out = (LT(0, _M.run.rs.dark) or LT(0, _M.run.blind))
lit = ARR({}, 0)
_M.g.globalCompositeOperation = "lighter"
do
local i
i = Mfloor(((L - 180) / 520))
while true do
if not ((i * 520) < ((L + vw) + 180)) then break end
do
local T_
T_ = _M.tiles[i]
if (T(T_) and (not T(out))) then
do
local _t547, _t548 = ITER(T_.L), 0
while _t548 < _t547.n do
local q
q = _t547[_t548]
_t548 = _t548 + 1
repeat
do
local x, f, lk
x = ((i * 520) + q.x)
if (LT(x, (L - q.w)) or LT(((L + vw) + q.w), x)) then
do break end
end
f = (T(q.f) and (((Msin(((_M.time * 23) + q.f)) * Msin(((_M.time * 7.3) + (q.f * 3)))) > 0.35) and 0.25 or 1) or (0.9 + (0.1 * Msin(((_M.time * 2) + x)))))
lk = (T(_M.th.day) and (0.07 + (0.35 * Mmax(_M.nk, (day * 0.6)))) or 0.26)
_M.g.globalAlpha = ((lk * q.k) * f)
_M.g:drawImage(_M.K2.glow(q.c), (x - (q.w * 1.15)), (q.y - (q.w * 0.9)), (q.w * 2.3), (q.w * 1.8))
if (q.k == 1) then
_M.g.globalAlpha = ((lk * 0.8) * f)
_M.g:drawImage(_M.K2.glow(q.c), (x - (q.w * 1.2)), (-13), (q.w * 2.4), 34)
push(lit, ARR({[0] = x, q.y, (q.w * 1.5), (f)}, 4))
end
end
until true
end
end
end
end
i = i + 1
end
end
if (((T(_M.th.open) and (not T(nt))) and (not T(_M.K2.low))) and LT(0.3, day)) then
local ry
_M.g:save()
_M.g:translate(((sunX + L) - ox), ((sunY + _M.cam.y) - gy))
ry = _M.g:createRadialGradient(0, 0, 20, 0, 0, 560)
ry:addColorStop(0, ("rgba(" .. S(_M.th.fog) .. ",.34)"))
ry:addColorStop(1, ("rgba(" .. S(_M.th.fog) .. ",0)"))
_M.g.fillStyle = ry
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local a, w_
a = ((1.15 + (i * 0.36)) + (Msin(((_M.time * 0.16) + (i * 2))) * 0.05))
w_ = (0.05 + (MOD(i, 3) * 0.025))
_M.g.globalAlpha = ((0.3 + (0.15 * Msin(((_M.time * 0.5) + (i * 1.7))))) * day)
_M.g:beginPath()
_M.g:moveTo(0, 0)
_M.g:lineTo((Mcos((a - w_)) * 600), (Msin((a - w_)) * 600))
_M.g:lineTo((Mcos((a + w_)) * 600), (Msin((a + w_)) * 600))
fill(_M.g)
end
i = i + 1
end
end
_M.g:restore()
end
_M.g.globalAlpha = 1
_M.g.globalCompositeOperation = "source-over"
do
local hz
hz = _M.g:createLinearGradient(0, (-230), 0, 0)
hz:addColorStop(0, ("rgba(" .. S(_M.th.fog) .. ",0)"))
hz:addColorStop(1, ("rgba(" .. S((T(nt) and "60,80,170" or _M.th.fog)) .. "," .. S((T(out) and 0 or 0.09)) .. ")"))
_M.g.fillStyle = hz
_M.g:fillRect((L - 20), (-230), (vw + 40), 230)
end
if (LE(_M.prep, (_M.run.len / 520)) and (LT((_M.prep * 0.06), _M.run.t) or (dt == 0))) then
do
local _t549 = _M.prep
_M.prep = _t549 + 1
_M.tile(_t549)
end
end
_M.ends(L, vw)
gb = Mmax(60, (vh * 0.3))
gr = _M.g:createLinearGradient(0, 0, 0, gb)
gr:addColorStop(0, _M.shade(_M.th.ground, 0.16))
gr:addColorStop(0.34, _M.th.ground)
gr:addColorStop(1, _M.shade(_M.th.ground, (-0.42)))
_M.g.fillStyle = gr
_M.g:fillRect((L - 20), 0, (vw + 40), 460)
_M.g.fillStyle = _M.shade(_M.th.ground, 0.42)
_M.g:fillRect((L - 20), 0, (vw + 40), 4)
_M.g.fillStyle = _M.th.edge
_M.g.globalAlpha = 0.95
_M.g:fillRect((L - 20), (-1), (vw + 40), 1.8)
_M.g.globalAlpha = 1
if (T(_M.th.open) and (_M.tn == "alley")) then
local a, b
a = _M.shade(_M.th.ground, (-0.2))
b = _M.shade(_M.th.ground, 0.24)
do
local y, q
y = 4
q = 0
while true do
if not LT(y, 24) then break end
do
_M.g.fillStyle = a
_M.g:fillRect((L - 20), (y + 9), (vw + 40), 1)
do
local x
x = ((Mfloor(((L - 30) / 24)) * 24) + (MOD(q, 2) * 12))
while true do
if not LT(x, ((L + vw) + 20)) then break end
do
_M.g:fillRect(x, y, 1, 9)
if (MOD((((x / 12) * 7) + (q * 3)), 11) == 0) then
_M.g.fillStyle = b
_M.g:fillRect((x + 1), y, 23, 9)
_M.g.fillStyle = a
end
end
x = (x + 24)
end
end
end
y = (y + 10)
q = q + 1
end
end
_M.g.fillStyle = b
_M.g:fillRect((L - 20), 24, (vw + 40), 5)
_M.g.fillStyle = _M.shade(_M.th.ground, (-0.3))
_M.g:fillRect((L - 20), 29, (vw + 40), 4)
_M.g.fillStyle = _M.shade(_M.th.ground, (-0.48))
_M.g:fillRect((L - 20), 33, (vw + 40), 430)
_M.g.fillStyle = "rgba(250,240,214,.62)"
do
local x
x = (Mfloor(((L - 80) / 92)) * 92)
while true do
if not LT(x, (L + vw)) then break end
do
_M.g:fillRect(x, 50, 50, 4)
end
x = (x + 92)
end
end
else
_M.floorArt(L, vw)
end
do
local i
i = (Mfloor((L / 130)) - 1)
while true do
if not ((i * 130) < (L + vw)) then break end
do
local r
r = _M.E.rng(((i * 77) + _M.zi))
r()
if LT(r(), 0.6) then
local x
_M.g.fillStyle = _M.shade(_M.th.wall[0], (-0.2))
x = ((i * 130) + (r() * 100))
_M.g:beginPath()
_M.g:moveTo(x, 3)
_M.g:lineTo((x + 5), ((-4) - (r() * 4)))
_M.g:lineTo((x + 12), (-2))
_M.g:lineTo((x + 17), 3)
fill(_M.g)
_M.g.fillStyle = _M.shade(_M.th.wall[0], 0.2)
_M.g:fillRect((x + 5), (-4), 4, 1.4)
end
if ((((T(_M.th.open) and (_M.tn ~= "pier")) and (_M.tn ~= "flats")) and (_M.tn ~= "span")) and LT(r(), 0.5)) then
local x
x = ((i * 130) + (r() * 110))
_M.g.fillStyle = "#5f8a4a"
do
local k
k = 0
while true do
if not LT(k, 5) then break end
do
_M.g:beginPath()
_M.g:moveTo((x + (k * 3)), 1)
_M.g:lineTo(((x + (k * 3)) + ((k - 2) * 1.6)), ((-6) - (r() * 7)))
_M.g:lineTo(((x + (k * 3)) + 2), 1)
fill(_M.g)
end
k = k + 1
end
end
end
end
i = i + 1
end
end
do
local n
n = (1 - _M.nk)
if LT(1, _M.V.DU) then
_M.g.fillStyle = ("rgba(104,94,84," .. S((0.2 * n)) .. ")")
_M.g:fillRect((L - 60), (-1300), (vw + 120), 1900)
end
_M.g.globalCompositeOperation = "multiply"
_M.g.fillStyle = ("rgb(" .. S(Mround((255 - (60 * n)))) .. "," .. S(Mround((255 - (72 * n)))) .. "," .. S(Mround((255 - (90 * n)))) .. ")")
_M.g:fillRect((L - 60), (-1300), (vw + 120), 1900)
_M.g.globalCompositeOperation = "source-over"
end
do
local _t550, _t551 = ITER(_M.decal), 0
while _t551 < _t550.n do
local q
q = _t550[_t551]
_t551 = _t551 + 1
do
if (LT((L - 9), q.x) and LT(q.x, ((L + vw) + 9))) then
_M.g.fillStyle = "rgba(120,12,26,.8)"
_M.g:beginPath()
_M.g:ellipse(q.x, 3.4, (q.r * 1.7), (q.r * 0.5), 0, 0, _M.TAU)
fill(_M.g)
end
end
end
end
vis = function(x, m)
return (LT((L - m), x) and LT(x, ((L + vw) + m)))
end
do
local _t552, _t553 = ITER(_M.run.plats), 0
while _t553 < _t552.n do
local q
q = _t552[_t553]
_t553 = _t553 + 1
do
if T(vis((q.x + (q.w / 2)), q.w)) then
_M.plat(q)
end
end
end
end
do
local _t554, _t555 = ITER(_M.run.plats), 0
while _t555 < _t554.n do
local q
q = _t554[_t555]
_t555 = _t555 + 1
do
if (T(q.line) and T(vis((q.x + (q.w / 2)), 160))) then
_M.g.strokeStyle = "rgba(240,230,220,.6)"
_M.g.lineWidth = 1.5
_M.g:beginPath()
_M.g:moveTo(q.x, (q.y - 40))
_M.g:quadraticCurveTo((q.x + (q.w / 2)), (q.y - 28), (q.x + q.w), (q.y - 40))
_M.g:stroke()
do
local k
k = 0
while true do
if not LT(k, 3) then break end
do
local x
_M.g.fillStyle = (ARR({[0] = "#d9705f", "#e8e2d4", ("#6aa0b8")}, 3))[MOD((k + I0(q.x)), 3)]
x = ((q.x + 12) + ((k * (q.w - 34)) / 2))
_M.g:fillRect(x, ((q.y - 34) + Msin(((_M.time * 1.5) + k))), 13, 19)
end
k = k + 1
end
end
end
end
end
end
do
local _t556, _t557 = ITER(_M.run.exits), 0
while _t557 < _t556.n do
local x
x = _t556[_t557]
_t557 = _t557 + 1
do
if T(vis(x.x, 90)) then
_M.exit(x)
end
end
end
end
do
local _t558, _t559 = ITER(_M.run.props), 0
while _t559 < _t558.n do
local q
q = _t558[_t559]
_t559 = _t559 + 1
do
if T(vis(q.x, 180)) then
_M.prop(q)
end
end
end
end
do
local _t560, _t561 = ITER(_M.run.wires), 0
while _t561 < _t560.n do
local w_
w_ = _t560[_t561]
_t561 = _t561 + 1
do
if T(vis(w_.x, 40)) then
_M.wire(w_)
end
end
end
end
do
local _t562, _t563 = ITER(_M.run.conts), 0
while _t563 < _t562.n do
local c
c = _t562[_t563]
_t563 = _t563 + 1
do
if T(vis(c.x, 80)) then
_M.cont(c, (_M.run.near == c))
end
end
end
end
do
local _t565 = (T(_M.run.boss) and (not T(_M.run.boss.dead)))
if _t565 then
local _t564
if T(_M.run.gate) then
_t564 = _M.run.arena
else
_t564 = _M.run:gateX()
end
_t565 = T(vis(_t564, 140))
end
if _t565 then
local ln
do
local _t566
if T(_M.run.gate) then
_t566 = _M.run.arena
else
_t566 = _M.run:gateX()
end
ln = _t566
end
_M.g.fillStyle = "rgba(255,60,50,.85)"
do
local y
y = (-156)
while true do
if not LT(y, 0) then break end
do
_M.g:save()
_M.g:translate(ln, y)
_M.g:rotate(0.5)
_M.g:fillRect((-3), 0, 6, 15)
_M.g:restore()
end
y = (y + 22)
end
end
_M.g.font = "15px \"Black Han Sans\", sans-serif"
_M.g.textAlign = "center"
if ((not T(_M.run.gate)) and (not (T(_M.run.first) and LT(_M.run.room.t, 3.3)))) then
_M.g.lineWidth = 4
_M.g.strokeStyle = "#0a0612"
_M.g:strokeText("넘으면 못 나간다", ln, (-172))
_M.g.fillStyle = "#ff6a52"
_M.g:fillText("넘으면 못 나간다", ln, (-172))
end
end
end
do
local _t567, _t568 = ITER(_M.run.clouds), 0
while _t568 < _t567.n do
local c
c = _t567[_t568]
_t568 = _t568 + 1
do
_M.cloud(c)
end
end
end
do
local _t569, _t570 = ITER(_M.run.traps), 0
while _t570 < _t569.n do
local t
t = _t569[_t570]
_t570 = _t570 + 1
do
_M.g.strokeStyle = "#d5dadf"
_M.g.lineWidth = 3
_M.g:beginPath()
_M.g:arc(t.x, (t.y - 2), 14, math.pi, 0)
_M.g:stroke()
do
local k
k = (-2)
while true do
if not LT(k, 3) then break end
do
_M.g:beginPath()
_M.g:moveTo((t.x + (k * 6)), (t.y - 3))
_M.g:lineTo((t.x + (k * 6)), (t.y - 11))
_M.g:stroke()
end
k = k + 1
end
end
end
end
end
_M.forkFx(p)
do
local _t571, _t572 = ITER(_M.run.turrets), 0
while _t572 < _t571.n do
local t
t = _t571[_t572]
_t572 = _t572 + 1
do
_M.turret(t)
end
end
end
do
local _t573, _t574 = ITER(_M.run.haz), 0
while _t574 < _t573.n do
local h
h = _t573[_t574]
_t574 = _t574 + 1
do
if ((h.k ~= "ring") and (h.k ~= "train")) then
_M.haz(h, (L - 20), (vw + 40))
end
end
end
end
if (T(_M.run.boss) and T(_M.run.gate)) then
_M.sigTell(_M.run.boss, L, vw)
end
chs = ((not T(_M.run.gate)) and find(_M.run.foes, function(q)
local _t575 = q.chaser
if T(_t575) then
_t575 = (not T(q.dead))
end
local _t576 = _t575
if T(_t576) then
_t576 = (LT(q.x, L) or LT((L + vw), q.x))
end
return _t576
end))
if T(chs) then
_M.edge(L, vw, (LT(chs.x, L) and (-1) or 1))
end
od2 = function(e)
return (T(e.dead) and 0 or ((e.st == "wind") and 2 or 1))
end
order = sort(slice(_M.run.foes), function(a, b)
return (od2(a) - od2(b))
end)
do
local _t577, _t578 = ITER(order), 0
while _t578 < _t577.n do
local e
e = _t577[_t578]
_t578 = _t578 + 1
do
if T(vis(e.x, 90)) then
_M.foe(e)
end
end
end
end
_M.plusFx(L, vw, 1)
_M.omen()
if (T(_M.run.pal) and LT(0, _M.run.pal.hp)) then
_M.pal(_M.run.pal)
end
_M.player(p)
_M.plusFx(L, vw, 0)
do
local _t579, _t580 = ITER(_M.run.haz), 0
while _t580 < _t579.n do
local h
h = _t579[_t580]
_t580 = _t580 + 1
do
if ((h.k == "ring") or (h.k == "train")) then
_M.haz(h, L, vw)
end
end
end
end
if (_M.run.rule.id == "cart") then
_M.cart((L - 20), (vw + 40))
end
do
local _t581, _t582 = ITER(_M.run.foes), 0
while _t582 < _t581.n do
local e
e = _t581[_t582]
_t582 = _t582 + 1
do
if ((LT(0, e.calling) and (not T(e.dead))) and T(vis(e.x, 160))) then
_M.callFx(e)
end
end
end
end
if (_M.run.rule.id == "gust") then
_M.windFx(L, vw, vh)
end
_M.water(L, vw)
do
local _t583, _t584 = ITER(_M.run.drops), 0
while _t584 < _t583.n do
local d
d = _t583[_t584]
_t584 = _t584 + 1
do
_M.drop(d)
end
end
end
do
local _t585, _t586 = ITER(_M.run.shots), 0
while _t586 < _t585.n do
local s
s = _t585[_t586]
_t586 = _t586 + 1
do
_M.shot(s)
end
end
end
do
local _t587, _t588 = ITER(_M.run.bombs), 0
while _t588 < _t587.n do
local b
b = _t587[_t588]
_t588 = _t588 + 1
do
if ((b.style == "parcel") and LT(b.t, 0.32)) then
_M.g:save()
_M.g:translate(b.x, (b.y - (b.t * 1500)))
_M.g:rotate((b.t * 5))
_M.g.fillStyle = "#c08a4e"
_M.g:fillRect((-15), (-12), 30, 24)
_M.g.fillStyle = "#f2dfb4"
_M.g:fillRect((-3), (-12), 6, 24)
_M.g:restore()
else
if (T(b.fuse) or T(b.gas)) then
_M.g.fillStyle = ((Msin((_M.time * 40)) > 0) and "#ff4b3a" or "#3a2226")
_M.g:beginPath()
_M.g:arc(b.x, b.y, (T(b.gas) and 12 or 8), 0, _M.TAU)
fill(_M.g)
_M.g.strokeStyle = "rgba(255,90,60,.5)"
_M.g.lineWidth = 2
_M.g:beginPath()
_M.g:arc(b.x, b.y, b.r, 0, _M.TAU)
_M.g:stroke()
end
end
end
end
end
do
local _t589, _t590 = ITER(_M.parts), 0
while _t590 < _t589.n do
local q
q = _t589[_t590]
_t590 = _t590 + 1
do
local l
q.t = (q.t + dt)
q.vy = (q.vy + (q.g * dt))
q.x = (q.x + (q.vx * dt))
q.y = (q.y + (q.vy * dt))
if LT(0, q.y) then
q.y = 0
q.vx = (q.vx * 0.5)
q.vy = 0
end
_M.g.globalAlpha = Mmax(0, (1 - (q.t / q.life)))
if ((((((LE(0, q.y) and (not T(q.set))) and (q.c[1] ~= "f")) and LT(500, q.g)) and (((q.c == "#a3242f") or (q.c == "#8f1f2c")) or (q.c == "#5e1420"))) and (LEN(_M.decal) < 60)) and (Mrandom() < 0.35)) then
push(_M.decal, OBJ({x = q.x, r = (q.r * (1 + (Mrandom() * 2.2)))}, _K[115]))
end
if LE(0, q.y) then
q.set = 1
end
l = Mmin(0.045, (0.02 + (q.r * 0.006)))
_M.g.strokeStyle = q.c
_M.g.lineCap = "round"
_M.g.lineWidth = q.r
_M.g:beginPath()
_M.g:moveTo(q.x, q.y)
_M.g:lineTo(((q.x - (q.vx * l)) + 0.1), (q.y - (T(q.set) and 0 or (q.vy * l))))
_M.g:stroke()
end
end
end
_M.g.globalAlpha = 1
_M.parts = filter(_M.parts, function(q)
return LT(q.t, q.life)
end)
do
local _t591, _t592 = ITER(_M.fx), 0
while _t592 < _t591.n do
local f
f = _t591[_t592]
_t592 = _t592 + 1
do
f.t = (f.t + dt)
if (LT(f.t, f.life) and LE(0, f.t)) then
_M.drawFx(f)
end
end
end
end
_M.fx = filter(_M.fx, function(f)
return LT(f.t, f.life)
end)
_M.g:save()
if (not T(_M.K2.low)) then
local Gy, y0
Gy = Mround((((gy - _M.cam.y) + oy) * K))
_M.K2.wet(_M.g, _M.cv, Gy, (T(out) and 0.1 or (0.07 + (0.3 * _M.nk))))
_M.g:setTransform(K, 0, 0, K, 0, 0)
y0 = (Gy / K)
_M.g.fillStyle = "rgba(4,2,8,.5)"
if LT(0.5, _M.nk) then
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
local y, x
y = (((y0 + 9) + ((i * i) * 1.5)) + (i * 3))
x = (MOD(((MOD(((i * 137) - (L * 1)), (vw + 200)) + vw) + 200), (vw + 200)) - 100)
_M.g:fillRect((x - 90), y, (180 + (i * 16)), (1.3 + (i * 0.16)))
_M.g:fillRect((x - (vw * 0.7)), (y + 3), 120, 1.2)
end
i = i + 1
end
end
end
end
_M.g:setTransform(K, 0, 0, K, 0, 0)
_M.air(L, vw, vh, (gy - _M.cam.y), nt, out)
if LT(0.5, _M.nk) then
local f, sc, wd, hh, x
f = _M.front()
sc = Mmin(0.95, ((vh - gy) / 92))
wd = (1500 * sc)
hh = (110 * sc)
x = (-MOD((L * 1.38), wd))
if LT(0, x) then
x = (x - wd)
end
_M.g.globalAlpha = (0.9 * _M.nk)
do
while true do
if not LT(x, vw) then break end
do
_M.g:drawImage(f, x, ((vh - hh) + 2), (wd + 1), hh)
end
x = (x + wd)
end
end
_M.g.globalAlpha = 1
end
_M.g:restore()
if (LT(0, day) and (not T(_M.run.night))) then
_M.g.fillStyle = ("rgba(255,96,40," .. S((((T(_M.th.day) and 0.3 or 0.1) * day) * day)) .. ")")
_M.g:fillRect((L - 20), ((-vh) * 2), (vw + 40), (vh * 4))
end
dark = (T(_M.th.day) and ((0.64 * _M.nk) + (((0.16 * day) * day) * (1 - _M.nk))) or (0.08 + (0.5 * _M.nk)))
do
local _t593 = ((not T(out)) and _M.run.rs.w)
if T(_t593) then
_t593 = (not T(_M.run.gate))
end
local _t594 = _t593
if T(_t594) then
_t594 = ((Msin((_M.time * 31)) * Msin((_M.time * 13))) > 0.1)
end
fl = _t594
end
dk = (T(out) and 0.94 or (T(fl) and 0.6 or dark))
if LT(0.02, dk) then
local lw, lh, c, k, hole
lw = Mceil((_M.W / 5))
lh = Mceil((_M.H / 5))
if ((_M.light.width ~= lw) or (_M.light.height ~= lh)) then
_M.light.width = lw
_M.light.height = lh
end
c = _M.light:getContext("2d")
k = (_M.S_ / 5)
c.globalCompositeOperation = "source-over"
c:clearRect(0, 0, lw, lh)
c.fillStyle = ("rgba(" .. (T(out) and "7,3,16" or (LT(0.4, _M.nk) and "8,14,56" or "40,16,50")) .. "," .. S(dk) .. ")")
c:fillRect(0, 0, lw, lh)
c.globalCompositeOperation = "destination-out"
hole = function(x, y, r, a)
local X, Y, q
X = ((x - L) * k)
Y = (((y + gy) - _M.cam.y) * k)
q = c:createRadialGradient(X, Y, 0, X, Y, (r * k))
q:addColorStop(0, ("rgba(0,0,0," .. S(a) .. ")"))
q:addColorStop(1, "rgba(0,0,0,0)")
c.fillStyle = q
c:fillRect((X - (r * k)), (Y - (r * k)), ((2 * r) * k), ((2 * r) * k))
end
hole(p.x, (p.y - 34), (T(out) and 175 or 210), 1)
if (not T(out)) then
local X, Y, ln
do
local _t595, _t596 = ITER(lit), 0
while _t596 < _t595.n do
local q
q = _t595[_t596]
_t596 = _t596 + 1
do
hole(q[0], q[1], q[2], (0.75 * q[3]))
end
end
end
X = (((p.x + (p.dir * 6)) - L) * k)
Y = ((((p.y - 40) + gy) - _M.cam.y) * k)
ln = (340 * k)
do
local _t597, _t598 = ITER(ARR({[0] = ARR({[0] = 0.42, (0.25)}, 2), ARR({[0] = 0.34, (0.3)}, 2), ARR({[0] = 0.26, (0.35)}, 2), ARR({[0] = 0.18, (0.4)}, 2), (ARR({[0] = 0.1, (0.5)}, 2))}, 5)), 0
while _t598 < _t597.n do
local sp, al
local _t599 = _t597[_t598]
sp = _t599[0]
al = _t599[1]
_t598 = _t598 + 1
do
local q
q = c:createRadialGradient(X, Y, 0, X, Y, ln)
q:addColorStop(0, ("rgba(0,0,0," .. S(al) .. ")"))
q:addColorStop(0.55, ("rgba(0,0,0," .. S((al * 0.8)) .. ")"))
q:addColorStop(1, "rgba(0,0,0,0)")
c.fillStyle = q
c:beginPath()
c:moveTo(X, Y)
c:lineTo((X + (p.dir * ln)), (Y + (ln * (0.1 - sp))))
c:lineTo((X + (p.dir * ln)), (Y + (ln * (0.1 + sp))))
fill(c)
end
end
end
end
do
local _t600, _t601 = ITER(_M.run.clouds), 0
while _t601 < _t600.n do
local q
q = _t600[_t601]
_t601 = _t601 + 1
do
if T(q.fire) then
hole(q.x, (-30), (q.r * 1.7), 1)
end
end
end
end
do
local _t602, _t603 = ITER(_M.fx), 0
while _t603 < _t602.n do
local f
f = _t602[_t603]
_t603 = _t603 + 1
do
if ((f.k == "boom") or (f.k == "muzzle")) then
hole(f.x, f.y, 240, 1)
end
end
end
end
do
local _t604, _t605 = ITER(_M.run.foes), 0
while _t605 < _t604.n do
local e
e = _t604[_t605]
_t605 = _t605 + 1
do
if (LT(0, e.burn) and (not T(e.dead))) then
hole(e.x, (e.y - 30), 90, 0.9)
end
end
end
end
_M.g:save()
_M.g:setTransform(_M.dpr, 0, 0, _M.dpr, 0, 0)
_M.g.imageSmoothingEnabled = true
_M.g:drawImage(_M.light, 0, 0, _M.W, _M.H)
_M.g:restore()
if ((not T(out)) and LT(0.18, dk)) then
local X, Y, q, al
_M.g:save()
_M.g.globalCompositeOperation = "lighter"
X = (p.x + (p.dir * 10))
Y = (p.y - 40)
q = _M.g:createRadialGradient(X, Y, 0, X, Y, 330)
al = Mmin(0.3, (dk * 0.42))
q:addColorStop(0, ("rgba(255,226,170," .. S(al) .. ")"))
q:addColorStop(1, "rgba(255,200,130,0)")
_M.g.fillStyle = q
_M.g.globalAlpha = 0.3
do
local _t606, _t607 = ITER(ARR({[0] = 0.09, 0.14, 0.19, 0.24, (0.29)}, 5)), 0
while _t607 < _t606.n do
local w_
w_ = _t606[_t607]
_t607 = _t607 + 1
do
_M.g:beginPath()
_M.g:moveTo(X, (Y - 3))
_M.g:lineTo((X + (p.dir * 340)), (Y + (340 * (0.06 - w_))))
_M.g:lineTo((X + (p.dir * 340)), (Y + (340 * (0.06 + w_))))
_M.g:lineTo(X, (Y + 3))
fill(_M.g)
end
end
end
_M.g:restore()
end
end
if T(out) then
_M.eyes()
if (LT(0, _M.run.blind) and T(_M.run.boss)) then
local b
b = _M.run.boss
if ((b.atk == "needle") and (b.st == "wind")) then
_M.g.fillStyle = ("rgba(255,50,34," .. S((0.3 + (0.4 * (1 - (b.t / b.tot))))) .. ")")
do
local _t608
if LT(0, b.dir) then
_t608 = b.x
else
_t608 = (b.x - 170)
end
_M.g:fillRect(_t608, (-11), 170, 11)
end
end
_M.sigTell(b, L, vw)
end
end
if ((T(_M.run.order) and (not T(_M.run.order.done))) and (not T(_M.run.gate))) then
local o, t0, rid, here, w_, dr, t
o = _M.run.order
t0 = concat(filter(o.pts, function(q)
return (not T(q.done))
end), ((T(o.foe) and (not T(o.foe.dead))) and ARR({[0] = o.foe}, 1) or ARR({}, 0)))
rid = _M.run.room.id
here = sort(filter(t0, function(q)
return ((q.room == rid) or ((q == o.foe) and includes(_M.run.foes, q)))
end), function(a, b)
return (Mabs((a.x - p.x)) - Mabs((b.x - p.x)))
end)[0]
do
local _t609 = ((not T(here)) and t0[0])
if T(_t609) then
_t609 = _M.run:path(t0[0].room, true)
end
w_ = _t609
end
do
local _t610 = w_
if T(_t610) then
_t610 = find(_M.run.exits, function(e)
return (e.to == w_[0])
end)
end
dr = _t610
end
do
local _t612 = here
if not T(_t612) then
local _t611 = dr
if T(_t611) then
_t611 = OBJ({x = dr.x, y = (-70), h = 40}, _K[116])
end
_t612 = _t611
end
t = _t612
end
if T(t) then
local s
s = (LT(t.x, (L + 10)) and (-1) or (LT(((L + vw) - 10), t.x) and 1 or 0))
_M.g.fillStyle = "#ffd45e"
_M.g.strokeStyle = "rgba(15,8,18,.8)"
_M.g.lineWidth = 3
_M.g:beginPath()
if T(s) then
local x, y, b
x = (LT(s, 0) and (L + 22) or ((L + vw) - 22))
y = (-118)
b = (Msin((_M.time * 5)) * 3)
_M.g:moveTo((x + (s * (12 + b))), y)
_M.g:lineTo((x - (s * (8 - b))), (y - 13))
_M.g:lineTo((x - (s * (8 - b))), (y + 13))
else
local y
y = (((t.y - OR(t.h, 84)) - 40) + (Msin((_M.time * 5)) * 3))
_M.g:moveTo(t.x, (y + 12))
_M.g:lineTo((t.x - 10), (y - 4))
_M.g:lineTo((t.x + 10), (y - 4))
end
_M.g:closePath()
_M.g:stroke()
fill(_M.g)
end
end
if (not T(_M.K2.low)) then
_M.K2.bloom(_M.g, _M.cv, 1)
end
_M.g.textAlign = "center"
do
local _t613, _t614 = ITER(_M.nums), 0
while _t614 < _t613.n do
local n
n = _t613[_t614]
_t614 = _t614 + 1
repeat
do
local q, s, y
n.t = (n.t + dt)
q = (n.t / 0.95)
if (q >= 1) then
do break end
end
_M.g.globalAlpha = ((q < 0.7) and 1 or ((1 - q) / 0.3))
s = n.sz
_M.g.font = (S(s) .. "px \"Black Han Sans\", sans-serif")
_M.g.lineWidth = 3.4
_M.g.strokeStyle = "rgba(15,8,18,.85)"
_M.g.lineJoin = "round"
y = (n.y - (50 * q))
_M.g:save()
_M.g:transform(1, 0, (-0.2), 1, n.x, y)
_M.g.lineWidth = (3 + (s * 0.14))
_M.g.strokeStyle = "#0a0612"
_M.g:strokeText(n.s, 0, 0)
_M.g.fillStyle = n.c
_M.g:fillText(n.s, 0, 0)
_M.g:restore()
end
until true
end
end
_M.g.globalAlpha = 1
_M.nums = filter(_M.nums, function(n)
return LT(n.t, 0.95)
end)
_M.tells(L, vw)
do
local _t615, _t616 = ITER(_M.run.foes), 0
while _t616 < _t615.n do
local e
e = _t615[_t616]
_t616 = _t616 + 1
do
if (((not T(e.dead)) and T(e.aware)) and (not T(e.charm))) then
local s
s = (LT(e.x, L) and (-1) or (LT((L + vw), e.x) and 1 or 0))
if (T(s) and (Mabs((e.x - p.x)) < 620)) then
local x, y
x = (LT(s, 0) and (L + 16) or ((L + vw) - 16))
y = Mmin((-20), (e.y - 34))
_M.g.fillStyle = "rgba(255,90,70,.85)"
_M.g:beginPath()
_M.g:moveTo((x + (s * 9)), y)
_M.g:lineTo((x - (s * 6)), (y - 9))
_M.g:lineTo((x - (s * 6)), (y + 9))
fill(_M.g)
end
end
end
end
end
_M.g:setTransform(_M.dpr, 0, 0, _M.dpr, 0, 0)
_M.g:setTransform(1, 0, 0, 1, 0, 0)
_M.g.globalAlpha = (T(_M.th.day) and (0.22 + (0.6 * _M.nk)) or 0.6)
_M.g:drawImage(_M.vgn, 0, 0)
_M.g.globalAlpha = 1
_M.g:setTransform(_M.dpr, 0, 0, _M.dpr, 0, 0)
if LT(0, _M.cine) then
local q, bh
_M.cine = (_M.cine - dt)
q = MminV(1, ((2.3 - _M.cine) * 5), (_M.cine * 4))
bh = ((_M.H * 0.085) * Mmax(0, q))
_M.g.fillStyle = "#000"
_M.g:fillRect(0, 0, _M.W, bh)
_M.g:fillRect(0, (_M.H - bh), _M.W, bh)
end
hp = (p.hp / _M.run.st.hp)
if ((hp < 0.3) and (not T(_M.run.over))) then
_M.g.fillStyle = ("rgba(170,10,24," .. S((0.12 + (0.08 * Msin((_M.time * 6))))) .. ")")
_M.g:fillRect(0, 0, _M.W, _M.H)
end
if LT(0.01, _M.flashA) then
_M.g.globalAlpha = _M.flashA
_M.g.fillStyle = _M.flashC
_M.g:fillRect(0, 0, _M.W, _M.H)
_M.g.globalAlpha = 1
_M.flashA = (_M.flashA * Mpow(0.004, dt))
end
_M.V.wipe(dt)
_M.V.glare = (T(_M.th.day) and (0.12 + (0.6 * _M.nk)) or 0.6)
end
_M.V.wipe = function(dt)
local q, e, d, k
if (not T(_M.trans)) then
do return end
end
_M.trans.t = (_M.trans.t + dt)
q = Mmin(1, (_M.trans.t / 0.38))
e = (1 - Mpow((1 - q), 2))
d = _M.trans.d
if (q >= 1) then
_M.trans = nil
do return end
end
_M.g:setTransform(_M.dpr, 0, 0, _M.dpr, 0, 0)
_M.g.fillStyle = "#050308"
_M.g.globalAlpha = 1
k = 60
if (d == "l") then
_M.g:beginPath()
_M.g:moveTo((_M.W * e), 0)
_M.g:lineTo((_M.W + k), 0)
_M.g:lineTo((_M.W + k), _M.H)
_M.g:lineTo(((_M.W * e) + k), _M.H)
fill(_M.g)
else
if (d == "r") then
_M.g:beginPath()
_M.g:moveTo((-k), 0)
_M.g:lineTo((_M.W * (1 - e)), 0)
_M.g:lineTo(((_M.W * (1 - e)) - k), _M.H)
_M.g:lineTo((-k), _M.H)
fill(_M.g)
else
if (d == "u") then
_M.g:fillRect(0, 0, _M.W, (_M.H * (1 - e)))
else
_M.g:fillRect(0, (_M.H * e), _M.W, _M.H)
end
end
end
end
_M.mps = OBJ({}, nil)
_M.MP = function(m)
local _t618 = _M.mps[m]
if not T(_t618) then
_M.mps[m] = NewPath2D(_M.D.MICON[m])
local _t617 = _M.mps[m]
_t618 = _t617
end
return _t618
end
_M.dps = OBJ({}, nil)
_M.hx = function(h)
local n
n = parseInt(slice(h, 1), 16)
do
return (S(SAR(n, 16)) .. "," .. S(BAND(SAR(n, 8), 255)) .. "," .. S(BAND(n, 255)))
end
end
_M.heroMem = OBJ({}, nil)
_M.diveT = (-9)
_M.zoomH = 0
_M.ddt = 0
_M.zoom = 0
_M.kickX = 0
_M.kickY = 0
_M.ink = function(c, k, id, o, x)
local L
do
local _t619 = x
if T(_t619) then
_t619 = x.look
end
local _t620 = _t619
if not T(_t620) then
_t620 = _M.D.CHARS[id].look
end
L = _t620
end
_M.K2.sprite(c, k, 84, 118, 14, function(q)
return _M.hero(q, L, o)
end, Object_assign(OBJ({ink = "#08050d", r = 1.7, rim = "#ffb184", sh = "rgba(30,10,58,.6)"}, _K[18]), x))
end
_M.V.portrait = function(canvas, id, o, x)
local w_, h, d, c, s
w_ = OR(canvas.clientWidth, 160)
h = OR(canvas.clientHeight, 200)
d = Mmin(2, OR(root.devicePixelRatio, 1))
if ((canvas.width ~= Mround((w_ * d))) or (canvas.height ~= Mround((h * d)))) then
canvas.width = Mround((w_ * d))
canvas.height = Mround((h * d))
end
c = canvas:getContext("2d")
c:setTransform(d, 0, 0, d, 0, 0)
c:clearRect(0, 0, w_, h)
s = ((T(x) and T(x.face)) and (h / 34) or Mmin((h / 92), (w_ / 66)))
c:translate((w_ * ((T(x) and T(x.face)) and 0.34 or 0.43)), ((T(x) and T(x.face)) and ((h * 0.62) + (66 * s)) or (h * 0.95)))
c:scale(s, s)
do
local _t623 = c
local _t624 = (s * d)
local _t625 = id
local _t622 = (G_performance.now() / 1000)
local _t621
if (T(x) and T(x.face)) then
_t621 = nil
else
_t621 = _M.D.MELEE[_M.D.CHARS[id].weapon].look
end
_M.ink(_t623, _t624, _t625, Object_assign(OBJ({ph = 0, run = 0, t = _t622, wep = _t621}, _K[17]), o), x)
end
end
_M.POSE = OBJ({hajun = OBJ({gun = "pistol", gunA = 0}, _K[117]), soyul = OBJ({ready = 1, wep = "knife"}, _K[118]), taesik = OBJ({ready = 1, wep = "hammer"}, _K[118])}, _K[50])
_M.TF = OBJ({}, nil)
_M.techFoe = function(st)
local cv, c, b, e
if T(_M.TF[st]) then
do
return _M.TF[st]
end
end
cv = _M.K2.cv(160, 200)
c = cv:getContext("2d")
b = _M.D.ENEMIES.walker
e = OBJ({b = b, type = "walker", h = b.h, w = b.w, id = 4, vx = 0, walkT = 4, st = st, aware = true, t = ((st == "wind") and 0.12 or 0), tot = 0.5, charm = 0, stagger = ((st == "hit") and 0.3 or 0)}, _K[119])
c:translate(80, 180)
c:scale(2, 2)
_M.K2.sprite(c, 2, (b.h * 1.6), (b.h * 1.75), 16, function(q)
return _M.zombie(q, e, 1)
end, OBJ({ink = "#08050d", r = 1.8, rim = "#ffb184", sh = "rgba(30,10,58,.6)", gr = 0.42}, _K[69]))
do
_M.TF[st] = cv
local _t626 = _M.TF[st]
return _t626
end
end
_M.V.tech = function(canvas, id, char, look, t)
local w_, h, c, B, G, P2, q, cl, seg, m, hx, hy, hd, o, fs, F0, fx, at, arc
w_ = canvas.width
h = canvas.height
c = canvas:getContext("2d")
B = function(x, y, a, b, q)
c.fillStyle = q
c:fillRect(Mround(x), Mround(y), Mround(a), Mround(b))
end
c:setTransform(1, 0, 0, 1, 0, 0)
c.globalAlpha = 1
B(0, 0, w_, h, "#5a4a78")
B(0, (h * 0.5), w_, (h * 0.5), "#7a5a80")
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
local bh
bh = (26 + MOD((i * 37), 34))
B(((i * (w_ / 8)) + 4), ((h - 14) - bh), ((w_ / 8) - 6), bh, "#463a62")
end
i = i + 1
end
end
G = (h - 14)
B(0, G, w_, 14, "#35293f")
B(0, G, w_, 2, "#9b86a4")
P2 = (OBJ({combo = 1.9, lunge = 1.5, dodge = 2.1, upper = 2, air = 2.6, dive = 1.7, bowl = 2, exe = 2, sneak = 2.2, open = 2.2}, _K[120]))[id]
q = MOD(t, P2)
cl = function(a)
return Mmax(0, Mmin(1, a))
end
seg = function(a, b)
return cl(((q - a) / (b - a)))
end
m = (w_ / 2)
hx = (m - 34)
hy = 0
hd = 1
o = OBJ({ph = 0, run = 0}, _K[121])
fs = ARR({[0] = OBJ({x = (m + 14), y = 0, r = 0, st = "idle", d = (-1)}, _K[122])}, 1)
F0 = fs[0]
fx = ARR({}, 0)
at = function(k, a, d)
if (LE(a, q) and LT(q, (a + d))) then
o.atk = OBJ({c = k, q = ((q - a) / d)}, _K[10])
do
return true
end
end
do
return false
end
end
arc = function(a, d, H)
local k
k = seg(a, (a + d))
do
return ((LT(0, k) and LT(k, 1)) and (((H * 4) * k) * (1 - k)) or 0)
end
end
if (id == "combo") then
local k
forEach(ARR({[0] = ARR({[0] = 1, 0.2, (0.3)}, 3), ARR({[0] = 2, 0.55, (0.3)}, 3), (ARR({[0] = 3, 0.95, (0.45)}, 3))}, 3), function(a, i)
local k
at(a[0], a[1], a[2])
k = ((q - a[1]) - (a[2] * 0.45))
if ((k > 0) and (k < 0.14)) then
F0.st = "hit"
F0.x = (F0.x + (LT(i, 2) and 3 or 0))
push(fx, ARR({[0] = (m + 12), (G - 34), (LT(i, 2) and 14 or 26), ((k / 0.14))}, 4))
end
end)
k = seg(1.15, 1.6)
F0.x = (F0.x + (k * 60))
F0.y = arc(1.15, 0.45, 26)
F0.r = (k * 1.4)
if LT(0, k) then
F0.st = "hit"
end
end
if (id == "lunge") then
local k
k = seg(0.35, 0.5)
hx = ((m - 96) + (k * 58))
if (LT(0, k) and LT(k, 1)) then
o.run = 1
o.ph = 1.2
push(fx, ARR({[0] = "line", (hx - 30), (G - 30), (34)}, 4))
end
at(1, 0.4, 0.4)
if ((q > 0.6) and (q < 0.78)) then
F0.st = "hit"
F0.x = (F0.x + 5)
push(fx, ARR({[0] = (m + 12), (G - 34), 18, (((q - 0.6) / 0.18))}, 4))
end
end
if (id == "dodge") then
local k
if ((q > 0.25) and (q < 0.8)) then
F0.st = "wind"
end
k = seg(0.62, 0.95)
hx = ((m - 30) + (k * 84))
if (LT(0, k) and LT(k, 1)) then
o.dodge = (1 - k)
end
if LE(1, k) then
hd = (-1)
end
if ((q > 0.7) and (q < 1.1)) then
push(fx, ARR({[0] = "txt", "완벽 회피", m, 20, ("#8feaff")}, 5))
end
at(3, 1.2, 0.45)
if ((q > 1.4) and (q < 1.6)) then
F0.st = "hit"
F0.x = (F0.x - 6)
push(fx, ARR({[0] = (m + 8), (G - 34), 26, (((q - 1.4) / 0.2))}, 4))
push(fx, ARR({[0] = "txt", "반격", m, 34, ("#8feaff")}, 5))
end
end
if (id == "upper") then
local k, y
k = seg(0.2, 0.5)
hx = ((m - 90) + (k * 58))
if (LT(0, k) and LT(k, 1)) then
o.dodge = (1 - k)
end
at(2, 0.6, 0.4)
y = arc(0.76, 0.95, 52)
F0.y = y
if LT(0, y) then
F0.st = "hit"
F0.r = (0.3 + (seg(0.76, 1.7) * 1.1))
else
if (q > 1.7) then
F0.r = 1.4
F0.st = "hit"
end
end
if ((q > 0.76) and (q < 0.95)) then
push(fx, ARR({[0] = (m + 10), (G - 34), 24, (((q - 0.76) / 0.19))}, 4))
end
end
if (id == "air") then
local up, dn, Y
up = seg(0.2, 0.55)
dn = seg(1.75, 2)
Y = (((34 * up) * (2 - up)) * (1 - (dn * dn)))
hx = (m - 24)
hy = Y
o.air = (Y > 1)
F0.x = (m + 18)
F0.st = "hit"
F0.r = 0.35
F0.y = (Y + 4)
forEach(ARR({[0] = 0.6, 0.9, 1.2, (1.5)}, 4), function(a, i)
local k
at(((i == 3) and 3 or (1 + MOD(i, 2))), a, 0.29)
k = ((q - a) - 0.13)
if ((k > 0) and (k < 0.13)) then
push(fx, ARR({[0] = (m + 14), ((G - 34) - Y), ((i == 3) and 26 or 15), ((k / 0.13))}, 4))
end
end)
if (q > 1.63) then
local k
k = seg(1.63, 1.75)
F0.y = (38 * (1 - k))
F0.r = 1.4
if (LE(1, k) and (q < 2)) then
push(fx, ARR({[0] = "wave", (m + 18), G, 40, (seg(1.75, 2))}, 5))
end
end
if (q < 0.2) then
F0.st = "idle"
F0.r = 0
F0.y = 0
end
end
if (id == "dive") then
local up, dn
up = seg(0.15, 0.5)
dn = seg(0.62, 0.74)
hx = m
hy = (((27 * up) * (2 - up)) * (1 - dn))
o.air = LT(1, hy)
if ((q > 0.55) and (q < 0.74)) then
o.atk = OBJ({c = 3, q = 0.3}, _K[10])
else
if (LE(1, dn) and (q < 1.05)) then
o.atk = OBJ({c = 3, q = 0.52}, _K[10])
end
end
F0.x = (m + 40)
push(fs, OBJ({x = (m - 40), y = 0, r = 0, st = "idle", d = 1}, _K[122]))
if LE(1, dn) then
local k
k = seg(0.74, 1.3)
forEach(fs, function(f, i)
local s
s = (T(i) and (-1) or 1)
f.x = (f.x + ((s * k) * 26))
f.y = arc(0.74, 0.5, 24)
f.r = (((-k) * 1.4) * (-1))
f.st = "hit"
end)
if (q < 1.05) then
push(fx, ARR({[0] = "wave", m, G, 74, (seg(0.74, 1.05))}, 5))
end
end
if ((q > 0.6) and (q < 0.74)) then
push(fx, ARR({[0] = "drop", m, ((G - 60))}, 3))
end
end
if (id == "bowl") then
local k
hx = (m - 70)
F0.x = (m - 26)
push(fs, OBJ({x = (m + 44), y = 0, r = 0, st = "idle", d = (-1)}, _K[122]))
at(3, 0.3, 0.45)
k = seg(0.5, 0.78)
F0.x = (F0.x + (k * 54))
F0.y = arc(0.5, 0.7, 20)
if LT(0, k) then
F0.st = "hit"
F0.r = (0.3 + (seg(0.5, 1.2) * 1.1))
end
if (q > 0.78) then
local j
j = seg(0.78, 1.3)
fs[1].x = (fs[1].x + (j * 34))
fs[1].y = arc(0.78, 0.5, 16)
fs[1].r = (j * 1.4)
fs[1].st = "hit"
if (q < 0.98) then
push(fx, ARR({[0] = (m + 38), (G - 34), 28, (((q - 0.78) / 0.2))}, 4))
end
if (q < 1.2) then
push(fx, ARR({[0] = "txt", "꽝", (m + 40), 24, ("#ffcf8a")}, 5))
end
end
end
if (id == "exe") then
local k
hx = ((m - 80) + (seg(0.7, 0.88) * 48))
F0.st = "hit"
if (q < 1.05) then
push(fx, ARR({[0] = "txt", "처형", (m + 14), (G - 82), (((Msin((t * 16)) > 0) and "#ffffff" or "#ff4f5f"))}, 5))
end
if (q > 0.7) then
o.atk = OBJ({c = 3, q = Mmin(0.95, (0.12 + ((q - 0.7) * 0.9)))}, _K[10])
end
k = seg(1.05, 1.5)
F0.x = (F0.x + (k * 66))
F0.y = arc(1.05, 0.45, 22)
F0.r = (k * 1.5)
if ((q > 1.05) and (q < 1.3)) then
push(fx, ARR({[0] = (m + 14), (G - 34), 40, (((q - 1.05) / 0.25))}, 4))
end
if (q > 1.1) then
push(fx, ARR({[0] = "txt", "체력 회복", (m - 34), 22, ("#7dffb0")}, 5))
end
end
if (id == "sneak") then
local k
F0.d = 1
F0.x = (m + 30)
k = seg(0.1, 0.9)
hx = ((m - 100) + (k * 88))
if LT(k, 1) then
o.run = 0.5
o.ph = (q * 7)
end
at(3, 1, 0.45)
if (q > 1.2) then
F0.st = "hit"
F0.x = (F0.x + (seg(1.2, 1.5) * 30))
F0.r = (seg(1.2, 1.6) * 1.4)
if (q < 1.42) then
push(fx, ARR({[0] = (m + 28), (G - 34), 30, (((q - 1.2) / 0.22))}, 4))
end
if (q < 1.9) then
push(fx, ARR({[0] = "txt", "기습", (m + 26), 24, ("#d7a6ff")}, 5))
end
end
end
if (id == "open") then
local st, b, K, cv, z
SETLEN(fs, 0)
hx = (m - 46)
st = ((q < 0.8) and "wind" or "rec")
b = _M.D.BOSSES.manager
K = ("B" .. S(st))
if (not T(_M.TF[K])) then
local cv, e, z
cv = _M.K2.cv(260, 260)
e = OBJ({b = b, type = "manager", h = b.h, w = b.w, id = 4, vx = 0, walkT = 4, st = st, atk = "slam", aware = true, t = 0.2, tot = 0.8, charm = 0, stagger = 0, boss = true, phase = 1}, _K[123])
z = cv:getContext("2d")
z:translate(130, 236)
z:scale(1.6, 1.6)
_M.K2.sprite(z, 1.6, (b.h * 1.42), (b.h * 1.75), 16, function(v)
return _M.boss(v, e, 1)
end, OBJ({ink = "#08050d", r = 1.8, rim = "#ffb184", sh = "rgba(30,10,58,.6)", gr = 0.42}, _K[69]))
_M.TF[K] = cv
end
cv = _M.TF[K]
z = 0.56
c:save()
c:translate((m + 34), G)
c:scale((-z), z)
c:drawImage(cv, (-130), (-236))
c:restore()
if (q < 0.8) then
hx = (m - 90)
push(fx, ARR({[0] = "txt", "피한다", (m - 88), 24, ("#ffb0a0")}, 5))
else
hx = ((m - 90) + (seg(0.8, 0.95) * 44))
do
local _t627, _t628 = ITER(ARR({[0] = 0.95, 1.3, (1.65)}, 3)), 0
while _t628 < _t627.n do
local a
a = _t627[_t628]
_t628 = _t628 + 1
do
local k
at((LT(1.5, a) and 3 or 1), a, 0.32)
k = ((q - a) - 0.14)
if ((k > 0) and (k < 0.15)) then
push(fx, ARR({[0] = (m + 10), (G - 34), 20, ((k / 0.15))}, 4))
end
end
end
end
push(fx, ARR({[0] = "txt", "빈틈!", (m + 40), 14, ("#7dffe0")}, 5))
end
end
do
local _t629, _t630 = ITER(fs), 0
while _t630 < _t629.n do
local f
f = _t629[_t630]
_t630 = _t630 + 1
do
c.fillStyle = "rgba(0,0,0,.35)"
c:beginPath()
c:ellipse(f.x, (G + 2), 15, 3, 0, 0, _M.TAU)
fill(c)
c:save()
c:translate(f.x, (G - f.y))
c:scale((-f.d), 1)
if T(f.r) then
c:translate(0, (-24))
do
local _t631
if LT(f.d, 0) then
_t631 = f.r
else
_t631 = (-f.r)
end
c:rotate(_t631)
end
c:translate(0, (24 - (Mmin(1, f.r) * 0)))
end
c:scale((f.d * f.d), 1)
c:scale((-1), 1)
c:drawImage(_M.techFoe(f.st), (-40), (-90), 80, 100)
c:restore()
end
end
end
c.fillStyle = "rgba(0,0,0,.35)"
c:beginPath()
c:ellipse(hx, (G + 2), 15, 3, 0, 0, _M.TAU)
fill(c)
c:save()
c:translate(hx, (G - hy))
c:scale(hd, 1)
_M.V.hero(c, char, 0, 0, 1, t, o, look)
c:restore()
do
local _t632, _t633 = ITER(fx), 0
while _t633 < _t632.n do
local f
f = _t632[_t633]
_t633 = _t633 + 1
do
if (f[0] == "txt") then
c.font = "16px \"Black Han Sans\", sans-serif"
c.textAlign = "center"
c.lineWidth = 4
c.strokeStyle = "rgba(15,8,18,.95)"
c:strokeText(f[1], f[2], f[3])
c.fillStyle = f[4]
c:fillText(f[1], f[2], f[3])
else
if (f[0] == "line") then
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
B((f[1] - (i * 8)), ((f[2] + (i * 9)) - 12), f[3], 2, "rgba(255,240,220,.55)")
end
i = i + 1
end
end
else
if (f[0] == "drop") then
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
B(((f[1] - 14) + (i * 9)), ((f[2] - 24) + (MOD(i, 2) * 8)), 2, 40, "rgba(255,240,220,.55)")
end
i = i + 1
end
end
else
if (f[0] == "wave") then
c.strokeStyle = ("rgba(255,214,120," .. S((1 - f[4])) .. ")")
c.lineWidth = 3
c:beginPath()
c:ellipse(f[1], f[2], (10 + (f[3] * f[4])), (3 + (7 * f[4])), 0, 0, _M.TAU)
c:stroke()
else
local r
r = (f[2] * (0.5 + (f[3] * 0.7)))
c.strokeStyle = ("rgba(255,244,214," .. S((1 - f[3])) .. ")")
c.lineWidth = 3
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local a
a = ((i * 1.047) + 0.4)
c:beginPath()
c:moveTo((f[0] + ((Mcos(a) * r) * 0.4)), (f[1] + ((Msin(a) * r) * 0.4)))
c:lineTo((f[0] + (Mcos(a) * r)), (f[1] + (Msin(a) * r)))
c:stroke()
end
i = i + 1
end
end
end
end
end
end
end
end
end
end
_M.V.hero = function(c, id, x, y, s, t, o, look)
c:save()
c:translate(x, y)
c:scale(s, s)
do
local _t636 = c
local _t637 = s
local _t638 = id
local _t635 = OBJ({ph = 0, run = 0, t = t, wep = _M.D.MELEE[_M.D.CHARS[id].weapon].look}, _K[17])
local _t634 = o
if not T(_t634) then
_t634 = _M.POSE[id]
end
_M.ink(_t636, _t637, _t638, Object_assign(_t635, _t634), Object_assign(OBJ({r = 1.4, rim = "#ffe2c0", sh = "rgba(24,10,54,.5)"}, _K[124]), (T(look) and OBJ({look = look}, _K[125]) or nil)))
end
c:restore()
end
_M.kits = OBJ({}, nil)
_M.V.kit = function(id)
if (not T(_M.kits[id])) then
local C, w_
C = _M.D.CHARS[id]
w_ = OBJ({}, nil)
do
local _t639, _t640 = ITER(C.kit), 0
while _t640 < _t639.n do
local k
k = _t639[_t640]
_t640 = _t640 + 1
do
local sl, f
sl = (T(_M.D.HEAD[k]) and "head" or (T(_M.D.ARMOR[k]) and "armor" or (T(_M.D.HANDS[k]) and "hands" or "feet")))
f = _M.fit(OBJ({base = k, slot = sl, id = 0, rar = 0}, _K[126]), id)
w_[sl] = f
end
end
end
_M.kits[id] = Object_assign(OBJ({}, nil), C.look, OBJ({w = w_}, _K[12]))
end
do
return _M.kits[id]
end
end
_M.V.card = function(canvas, id, t, on)
local w_, h, c, B
w_ = canvas.width
h = canvas.height
c = canvas:getContext("2d")
B = function(x, y, a, b, q)
c.fillStyle = q
c:fillRect(x, y, a, b)
end
c:clearRect(0, 0, w_, h)
if (id == "hajun") then
local g
g = c:createLinearGradient(0, 0, 0, h)
g:addColorStop(0, "#48b9e8")
g:addColorStop(1, "#ffe9b8")
c.fillStyle = g
c:fillRect(0, 0, w_, h)
c:drawImage(_M.skyline(0), (-60), (h - 200), 700, 210)
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
B((MOD(((i * 61) + (t * 90)), (w_ + 60)) - 60), (26 + (i * 21)), 44, 2, "rgba(255,255,255,.75)")
end
i = i + 1
end
end
B(0, (h - 14), w_, 14, "#5b6068")
B(0, (h - 14), w_, 2, "#ffd52e")
else
if (id == "soyul") then
local g, k
g = c:createLinearGradient(0, 0, 0, h)
g:addColorStop(0, "#3a1622")
g:addColorStop(1, "#a8303a")
c.fillStyle = g
c:fillRect(0, 0, w_, h)
k = (Msin((t * 4)) > 0)
c.globalAlpha = 0.5
c:drawImage(_M.K2.glow((k and "rgb(255,60,60)" or "rgb(80,140,255)")), ((w_ * 0.5) - 110), (-40), 220, 220)
c.globalAlpha = 1
B(((w_ * 0.5) - 9), 18, 18, 66, "rgba(255,255,255,.16)")
B(((w_ * 0.5) - 33), 42, 66, 18, "rgba(255,255,255,.16)")
B(0, (h - 14), w_, 14, "#241420")
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
B(((i * 28) - 6), (h - 9), 16, 3, "#e8e4de")
end
i = i + 1
end
end
else
local g
g = c:createLinearGradient(0, 0, 0, h)
g:addColorStop(0, "#2a2420")
g:addColorStop(1, "#c46a22")
c.fillStyle = g
c:fillRect(0, 0, w_, h)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
B(((i * 42) - 8), 0, 5, h, "rgba(20,14,12,.5)")
B(0, (14 + (i * 26)), w_, 4, "rgba(20,14,12,.4)")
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
local a, y
a = (MOD((i * 37), 50) / 50)
y = MOD(((t * (60 + (i * 9))) + (i * 40)), h)
B(((w_ * 0.72) + (Msin((i * 7)) * 34)), y, 2, 2, ((a > 0.5) and "#ffe08a" or "#ff9a3c"))
end
i = i + 1
end
end
B(0, (h - 14), w_, 14, "#1c1714")
do
local i
i = 0
while true do
if not LT(i, 12) then break end
do
c.fillStyle = "#ffcf33"
c:beginPath()
c:moveTo((i * 24), (h - 14))
c:lineTo(((i * 24) + 12), (h - 14))
c:lineTo(((i * 24) + 6), (h - 8))
c:lineTo(((i * 24) - 6), (h - 8))
fill(c)
end
i = i + 1
end
end
end
end
_M.ash(c, w_, h, 0.26)
do
local _t642 = c
local _t643 = id
local _t644 = (w_ * ((id == "hajun") and 0.62 or 0.66))
local _t645 = (h - 8)
local _t646 = ((h - 16) / ((id == "taesik") and 104 or 92))
local _t641
if T(on) then
_t641 = t
else
_t641 = 1.2
end
_M.V.hero(_t642, _t643, _t644, _t645, _t646, _t641, nil, _M.V.kit(id))
end
if (not T(on)) then
c.fillStyle = "rgba(12,8,20,.42)"
c:fillRect(0, 0, w_, h)
end
end
_M.ghoul = function(c, x, y, s, t, col)
local k
c:save()
c:translate(x, y)
c:scale(s, s)
k = Msin(((t * 2) + x))
c.fillStyle = col
c:beginPath()
c:arc((2 + k), (-53), 7, 0, _M.TAU)
fill(c)
c:fillRect((-6), (-46), 13, 24)
c:fillRect((-6), (-24), 5, 24)
c:fillRect((2 + (k * 2)), (-24), 5, 24)
c:fillRect(4, ((-42) + (k * 2)), 20, 4)
c:fillRect(4, ((-36) - k), 17, 4)
c:restore()
end
_M.V.scene = function(canvas, k, id, t)
local w_, h, c, B, G, gy, L, R, glow, g
w_ = canvas.width
h = canvas.height
c = canvas:getContext("2d")
B = function(x, y, a, b, q)
c.fillStyle = q
c:fillRect(Mround(x), Mround(y), Mround(a), Mround(b))
end
G = function(l)
local g
g = c:createLinearGradient(0, 0, 0, (h * 0.75))
forEach(l, function(q, i)
return g:addColorStop((i / (LEN(l) - 1)), q)
end)
c.fillStyle = g
c:fillRect(0, 0, w_, h)
end
gy = (h * 0.6)
L = _M.V.kit(id)
R = _M.E.rng(77)
glow = function(x, y, r, col, a)
c:save()
c.globalCompositeOperation = "lighter"
c.globalAlpha = a
c:drawImage(_M.K2.glow(col), (x - r), (y - r), (r * 2), (r * 2))
c:restore()
end
if (k == "fall") then
local x
G(ARR({[0] = "#2a1c4a", "#a8385a", ("#ffb05a")}, 3))
c:drawImage(_M.skyline(0), (-40), (gy - 250), 1120, 336)
do
local _t647, _t648 = ITER(ARR({[0] = 0.22, 0.58, (0.83)}, 3)), 0
while _t648 < _t647.n do
local x
x = _t647[_t648]
_t648 = _t648 + 1
do
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
c.fillStyle = ("rgba(30,18,40," .. S((0.42 - (i * 0.04))) .. ")")
c:beginPath()
c:arc((((w_ * x) + (Msin(((i * 1.3) + (t * 0.6))) * (4 + (i * 2)))) + (i * 5)), ((gy - 70) - (i * 20)), (9 + (i * 3.4)), 0, _M.TAU)
fill(c)
end
i = i + 1
end
end
end
end
end
x = (-14)
while true do
if not LT(x, w_) then break end
do
local bw, bh
bw = (44 + (R() * 40))
bh = (70 + (R() * 76))
B(x, (gy - bh), bw, bh, "#241636")
do
local yy
yy = ((gy - bh) + 8)
while true do
if not LT(yy, (gy - 10)) then break end
do
do
local xx
xx = (x + 7)
while true do
if not LT(xx, ((x + bw) - 9)) then break end
do
local z
z = R()
if LT(z, 0.62) then
B(xx, yy, 6, 7, (LT(t, (z * 6)) and "#ffd98a" or "#38264c"))
end
end
xx = (xx + 13)
end
end
end
yy = (yy + 13)
end
end
x = (x + (bw + 3))
end
end
B(0, gy, w_, h, "#37303f")
B(0, gy, w_, 2, "#ffb878")
do
local i
i = 0
while true do
if not LT(i, 12) then break end
do
B(((i * 70) - 10), (gy + 34), 34, 3, "#d8cdb8")
end
i = i + 1
end
end
forEach(ARR({[0] = ARR({[0] = "#c8433a", (0.12)}, 2), ARR({[0] = "#3f7fb8", (0.36)}, 2), ARR({[0] = "#e0b03a", (0.7)}, 2), (ARR({[0] = "#8c94a0", (0.9)}, 2))}, 4), function(_t649, i)
local q, x0
q = _t649[0]
x0 = _t649[1]
local X, y
X = (w_ * x0)
y = ((gy + 12) + (MOD(i, 2) * 12))
B((X - 34), y, 68, 14, q)
B((X - 20), (y - 12), 38, 13, _M.shade(q, (-0.3)))
B((X - 16), (y - 9), 13, 9, "#9fd0e8")
B((X + 1), (y - 9), 13, 9, "#9fd0e8")
B((X - 25), (y + 11), 11, 8, "#15101c")
B((X + 14), (y + 11), 11, 8, "#15101c")
if (Msin(((t * 5) + i)) > 0) then
B((X + 31), (y + 3), 4, 5, "#ff9a2c")
glow((X + 33), (y + 5), 16, "rgb(255,140,40)", 0.6)
end
end)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
_M.ghoul(c, (MOD(((w_ * ((i * 0.19) + 0.06)) + (t * (5 + i))), (w_ + 40)) - 20), ((gy + 20) + (MOD(i, 3) * 13)), (0.72 + (MOD(i, 3) * 0.16)), t, "#120a1c")
end
i = i + 1
end
end
else
if (k == "radio") then
local X, sig
B(0, 0, w_, h, "#1d1626")
do
local y
y = 0
while true do
if not LT(y, gy) then break end
do
do
local x
x = (TN(MOD((y / 16), 2)) and (-14) or 0)
while true do
if not LT(x, w_) then break end
do
B(x, y, 27, 15, ((MOD(((x * 7) + (y * 3)), 5) < 2) and "#2b2136" or "#271d31"))
end
x = (x + 28)
end
end
end
y = (y + 16)
end
end
B(0, gy, w_, h, "#3a2a28")
B(0, gy, w_, 2, "#6a4a3c")
do
local i
i = 0
while true do
if not LT(i, 41) then break end
do
local g5, q, X, Y
g5 = Mfloor((i / 5))
q = MOD(i, 5)
X = ((w_ * 0.09) + (MOD(g5, 5) * 34))
Y = (46 + (Mfloor((g5 / 5)) * 26))
if (q < 4) then
B((X + (q * 6)), Y, 2, 17, "#c9b8a8")
else
do
local j
j = 0
while true do
if not LT(j, 12) then break end
do
B(((X - 4) + (j * 2.4)), ((Y + 14) - j), 2, 2, "#c9b8a8")
end
j = j + 1
end
end
end
end
i = i + 1
end
end
X = (w_ * 0.68)
sig = (MOD(t, 3) < 1.7)
glow(X, (gy - 70), 150, "rgb(255,190,110)", 0.55)
B((X - 80), (gy - 34), 172, 7, "#7a5238")
B((X - 72), (gy - 28), 7, 40, "#5a3a28")
B((X + 78), (gy - 28), 7, 40, "#5a3a28")
B((X - 24), (gy - 70), 66, 36, "#4d6a52")
B((X - 24), (gy - 70), 66, 4, "#6d9072")
B((X - 18), (gy - 60), 24, 20, "#22302a")
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
B((X - 16), ((gy - 57) + (i * 4)), 20, 1, "#3f5648")
end
i = i + 1
end
end
B((X + 12), (gy - 60), 24, 9, (sig and "#7dffb0" or "#2a4034"))
B((X + 12), (gy - 46), 6, 6, "#e0c070")
B((X + 24), (gy - 46), 6, 6, "#e0c070")
B((X + 34), (gy - 112), 2, 42, "#c8ccd4")
if sig then
glow((X + 24), (gy - 56), 30, "rgb(110,255,170)", 0.6)
c.strokeStyle = "#7dffb0"
c.lineWidth = 2
do
local i
i = 1
while true do
if not LT(i, 4) then break end
do
local r
r = ((i * 11) + MOD((t * 20), 11))
c.globalAlpha = Mmax(0, (1 - (r / 48)))
c:beginPath()
c:arc((X + 35), (gy - 112), r, (-1.2), 0.5)
c:stroke()
end
i = i + 1
end
end
c.globalAlpha = 1
end
B((X + 54), (gy - 50), 10, 16, "#c9a45a")
_M.V.hero(c, id, (w_ * 0.44), (gy + 34), 1.75, t, OBJ({run = 0, wep = "none"}, _K[127]), L)
else
if ((k == "why") and (id == "hajun")) then
local X, Y, a, bx, by
G(ARR({[0] = "#4fb4e6", "#a8dcee", ("#ffe6b0")}, 3))
c:drawImage(_M.skyline(0), (-80), (gy - 230), 1120, 336)
B(0, gy, w_, h, "#8a8488")
B(0, gy, w_, 2, "#fff0cc")
X = (w_ * 0.6)
Y = (gy - 156)
B((X - 12), (Y - 10), 210, 170, "#178a7c")
B(X, Y, 184, 146, "#1a2430")
B((X - 12), (Y - 10), 210, 5, "#ffd52e")
B((X - 6), (gy + 4), 28, 14, "#15121a")
B((X + 160), (gy + 4), 28, 14, "#15121a")
do
local r
r = 0
while true do
if not LT(r, 3) then break end
do
B(X, ((Y + 46) + (r * 48)), 184, 4, "#4a5560")
do
local q
q = 0
while true do
if not LT(q, 5) then break end
repeat
do
local bh
if ((r == 1) and (q == 2)) then
do break end
end
bh = (24 + (MOD(((r * 5) + (q * 3)), 4) * 4))
B(((X + 5) + (q * 36)), (((Y + 46) + (r * 48)) - bh), 30, bh, (ARR({[0] = "#c89a5c", "#b8864a", ("#d8ac6c")}, 3))[MOD((r + q), 3)])
B(((X + 18) + (q * 36)), (((Y + 46) + (r * 48)) - bh), 5, bh, "#e8d0a0")
end
until true
q = q + 1
end
end
end
r = r + 1
end
end
a = (0.55 + (0.45 * Msin((t * 4))))
bx = (X + 77)
by = (Y + 64)
glow((bx + 15), (by + 15), 40, "rgb(255,220,110)", (a * 0.9))
c.strokeStyle = "#ffe14d"
c.lineWidth = 2
c:strokeRect(bx, by, 30, 29)
c.font = "24px \"Black Han Sans\", sans-serif"
c.textAlign = "center"
c.fillStyle = "#ffe14d"
c:fillText("?", (bx + 15), (by + 23))
_M.V.hero(c, id, (w_ * 0.34), (gy + 26), 2.1, t, OBJ({ready = 0}, _K[128]), L)
else
if ((k == "why") and (id == "soyul")) then
local bl, X, m, sg
G(ARR({[0] = "#0d1430", "#2a2a54", ("#6a3a5a")}, 3))
c:drawImage(_M.skyline(0), (-80), (gy - 230), 1120, 336)
c.fillStyle = "rgba(8,8,26,.5)"
c:fillRect(0, 0, w_, gy)
B(0, gy, w_, h, "#2a2838")
B(0, gy, w_, 2, "#7a88b0")
bl = (Msin((t * 7)) > 0)
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
local X, q
X = ((w_ * 0.7) + (i * 74))
q = (ARR({[0] = "#5a5a6a", "#7a3a3a", "#3a5a7a", "#6a6a4a", ("#4a4a5a")}, 5))[i]
B((X - 32), (gy - 10), 64, 20, q)
B((X - 20), (gy - 24), 40, 15, _M.shade(q, (-0.3)))
B((X - 34), (gy - 4), 4, 6, "#ff4030")
end
i = i + 1
end
end
X = (w_ * 0.53)
B((X - 62), (gy - 62), 96, 64, "#f2efe8")
B((X + 34), (gy - 40), 24, 42, "#f2efe8")
B((X + 38), (gy - 36), 16, 16, "#86c0e0")
B((X - 62), (gy - 28), 120, 8, "#e4332f")
B((X - 24), (gy - 56), 7, 22, "#e4332f")
B((X - 32), (gy - 48), 23, 7, "#e4332f")
B((X - 48), (gy - 4), 20, 15, "#14101c")
B((X + 26), (gy - 4), 20, 15, "#14101c")
B((X - 14), (gy - 69), 14, 7, (bl and "#ff4040" or "#5a1a1a"))
B((X + 2), (gy - 69), 14, 7, (bl and "#1a2a5a" or "#5a90ff"))
glow(X, (gy - 66), 74, (bl and "rgb(255,60,60)" or "rgb(80,130,255)"), 0.8)
m = Mmax(0, (420 - Mfloor((t * 47))))
sg = S(MOD(m, 60))
B(((w_ * 0.5) - 62), 20, 124, 46, "#12070a")
c.font = "36px \"Black Han Sans\", sans-serif"
c.textAlign = "center"
c.fillStyle = (TN(m) and "#ff5148" or "#8a2a28")
c:fillText((S(Mfloor((m / 60))) .. ":" .. S(((LEN(sg) < 2) and ("0" .. S(sg)) or sg))), (w_ * 0.5), 55)
_M.V.hero(c, id, ((w_ * 0.27) + Mmin(30, (t * 7))), (gy + 26), 2.05, t, OBJ({run = 1, ph = (t * 9)}, _K[129]), L)
else
if (k == "why") then
local y, ex
G(ARR({[0] = "#20242e", "#5a4650", ("#d88a4a")}, 3))
c:drawImage(_M.skyline(1), (-200), (gy - 250), 1400, 420)
c.fillStyle = "rgba(40,24,34,.45)"
c:fillRect(0, 0, w_, gy)
B(0, gy, w_, h, "#1f3a52")
do
local i
i = 0
while true do
if not LT(i, 26) then break end
do
B(MOD(((i * 53) + (t * 12)), w_), ((gy + 8) + MOD((i * 17), 80)), 26, 2, "rgba(160,210,230,.35)")
end
i = i + 1
end
end
y = (gy - 26)
do
local _t650, _t651 = ITER(ARR({[0] = ARR({[0] = (-10), ((w_ * 0.46))}, 2), (ARR({[0] = (w_ * 0.8), ((w_ * 0.3))}, 2))}, 2)), 0
while _t651 < _t650.n do
local x, a
local _t652 = _t650[_t651]
x = _t652[0]
a = _t652[1]
_t651 = _t651 + 1
do
B(x, y, a, 13, "#6a6470")
B(x, (y - 3), a, 4, "#a8a0a4")
do
local q
q = (x + 18)
while true do
if not LT(q, (x + a)) then break end
do
B(q, (y - 26), 4, 24, "#8a4a34")
B(q, (y + 12), 12, 70, "#4c4854")
end
q = (q + 46)
end
end
B(x, (y - 27), a, 4, "#b05a3a")
end
end
end
ex = ((w_ * 0.46) - 10)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
B(((ex - 4) + (i * 5)), ((y - 3) + (i * 7)), 12, 8, "#5a5460")
B((ex + (i * 3)), ((y + 10) + (i * 9)), 2, 12, "#c06a3a")
B(((w_ * 0.8) - (i * 5)), (y + (i * 7)), 11, 8, "#5a5460")
end
i = i + 1
end
end
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
c.fillStyle = ("rgba(60,50,56," .. S((0.5 - (i * 0.05))) .. ")")
c:beginPath()
c:arc(((w_ * 0.63) + (Msin((i + (t * 0.7))) * 10)), (gy - (i * 19)), (16 + (i * 4)), 0, _M.TAU)
fill(c)
end
i = i + 1
end
end
if ((MOD(Mfloor((t * 2.2)), 5) < 3) and (MOD(Mfloor((t * 4.4)), 2) == 0)) then
B((w_ * 0.93), (y - 34), 5, 6, "#fff3b0")
glow(((w_ * 0.93) + 2), (y - 31), 34, "rgb(255,240,160)", 0.95)
end
_M.V.hero(c, id, (w_ * 0.27), (y + 4), 2, t, OBJ({ready = 1}, _K[128]), L)
else
local X, Y
G(ARR({[0] = "#141a3e", "#4a3a78", ("#ff9a6a")}, 3))
c.fillStyle = "#fff"
do
local i
i = 0
while true do
if not LT(i, 40) then break end
do
c:fillRect((R() * w_), ((R() * h) * 0.36), 1.5, 1.5)
end
i = i + 1
end
end
c:drawImage(_M.skyline(1), (-120), (gy - 250), 1400, 420)
c.fillStyle = "#241a38"
c:beginPath()
c:moveTo(0, h)
c:lineTo(0, (gy + 10))
c:quadraticCurveTo((w_ * 0.5), (gy + 10), (w_ * 0.72), (gy - 60))
c:quadraticCurveTo((w_ * 0.82), (gy - 84), w_, (gy - 20))
c:lineTo(w_, h)
fill(c)
X = (w_ * 0.76)
Y = (gy - 70)
c.strokeStyle = "#120c20"
c.lineWidth = 4
c:beginPath()
c:moveTo((X - 24), Y)
c:lineTo((X - 3), (Y - 146))
c:lineTo((X + 3), (Y - 146))
c:lineTo((X + 24), Y)
c:stroke()
c.lineWidth = 2
do
local i
i = 0
while true do
if not LT(i, 7) then break end
do
local a, b, y0
a = (24 - (i * 3))
b = (21 - (i * 3))
y0 = (Y - (i * 21))
c:beginPath()
c:moveTo((X - a), y0)
c:lineTo((X + b), (y0 - 21))
c:moveTo((X + a), y0)
c:lineTo((X - b), (y0 - 21))
c:stroke()
end
i = i + 1
end
end
B((X - 1), (Y - 170), 3, 26, "#120c20")
glow(X, (Y - 170), 36, "rgb(255,80,60)", (0.5 + (0.4 * Msin((t * 4)))))
B((X - 2), (Y - 173), 5, 5, "#ff5a48")
c.lineWidth = 2
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
local r
r = MOD(((t * 26) + (i * 30)), 120)
c.strokeStyle = ("rgba(125,255,200," .. S((0.7 * (1 - (r / 120)))) .. ")")
c:beginPath()
c:arc(X, (Y - 170), r, 0, _M.TAU)
c:stroke()
end
i = i + 1
end
end
c.strokeStyle = "#ffcf4a"
c.lineWidth = 3
do
local _t653, _t654 = ITER(ARR({[0] = ARR({[0] = 0.42, ((-30))}, 2), (ARR({[0] = 0.52, (26)}, 2))}, 2)), 0
while _t654 < _t653.n do
local q
q = _t653[_t654]
_t654 = _t654 + 1
do
do
local i
i = 0
while true do
if not LT(i, 22) then break end
do
local a, x, yy
a = (i / 21)
x = ((w_ * 0.3) + ((X - (w_ * 0.3)) * a))
yy = (((gy + 22) + ((((Y - gy) - 22) * a) * a)) + (Msin((a * math.pi)) * q[1]))
if TN(MOD((i + Mfloor((t * 6))), 3)) then
B(x, yy, 6, 3, (LT(q[1], 0) and "#ffcf4a" or "#35f0c2"))
end
end
i = i + 1
end
end
end
end
end
_M.V.hero(c, id, (w_ * 0.24), (gy + 30), 1.95, t, OBJ({ready = 0}, _K[128]), L)
end
end
end
end
end
g = c:createLinearGradient(0, (h * 0.66), 0, h)
g:addColorStop(0, "rgba(8,5,14,0)")
g:addColorStop(0.2, "rgba(8,5,14,.9)")
g:addColorStop(1, "rgba(8,5,14,.98)")
c.fillStyle = g
c:fillRect(0, (h * 0.66), w_, (h * 0.34))
end
_M.V.spot = function(canvas, k, id, t)
local w_, h, c, B, gy, ug, nt, g, S3, wheel
w_ = canvas.width
h = canvas.height
c = canvas:getContext("2d")
B = function(x, y, a, b, q)
c.fillStyle = q
c:fillRect(x, y, a, b)
end
gy = (h - 34)
ug = ((k == "stairs") or (k == "flood"))
nt = (k == "van")
g = c:createLinearGradient(0, 0, 0, gy)
S3 = (T(ug) and ARR({[0] = "#0c1420", ("#1c3040")}, 2) or (nt and ARR({[0] = "#1a1838", ("#b8506a")}, 2) or ((k == "roof") and ARR({[0] = "#5ac0ee", ("#fff0c0")}, 2) or ((k == "heli") and ARR({[0] = "#3a5a9a", ("#ffc890")}, 2) or ((k == "truck") and ARR({[0] = "#6a4a5a", ("#f0a060")}, 2) or ARR({[0] = "#4aa8dc", ("#ffe0a8")}, 2))))))
g:addColorStop(0, S3[0])
g:addColorStop(1, S3[1])
c.fillStyle = g
c:fillRect(0, 0, w_, h)
if (not T(ug)) then
c:drawImage(_M.skyline(((k == "heli") and 1 or 0)), (-70), (gy - 190), 700, 210)
end
wheel = function(x, y)
B((x - 9), (y - 6), 18, 15, "#17131c")
B((x - 4), (y - 1), 8, 6, "#8a8c94")
end
B(0, gy, w_, 34, (T(ug) and "#26303a" or "#6a656e"))
B(0, gy, w_, 2, "rgba(255,240,210,.6)")
if (k == "gas") then
B(20, (gy - 112), (w_ - 60), 20, "#e4483f")
B(20, (gy - 97), (w_ - 60), 5, "#fff4e0")
B(36, (gy - 92), 8, 92, "#c8c4c0")
B((w_ - 64), (gy - 92), 8, 92, "#c8c4c0")
do
local _t655, _t656 = ITER(ARR({[0] = (w_ * 0.48), ((w_ * 0.66))}, 2)), 0
while _t656 < _t655.n do
local x
x = _t655[_t656]
_t656 = _t656 + 1
do
B(x, (gy - 50), 24, 50, "#f0c23a")
B((x + 4), (gy - 44), 16, 13, "#22303a")
B((x + 24), (gy - 36), 3, 24, "#1a1a20")
end
end
end
else
if (k == "bus") then
B((w_ * 0.34), (gy - 88), (w_ * 0.62), 82, "#ffc21a")
B((w_ * 0.34), (gy - 88), (w_ * 0.62), 6, "#ffe07a")
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
B(((w_ * 0.38) + (i * 33)), (gy - 74), 25, 24, (TN(MOD(i, 2)) and "#3a4a58" or "#7fb0c8"))
end
i = i + 1
end
end
B((w_ * 0.34), (gy - 38), (w_ * 0.62), 5, "#22202a")
wheel((w_ * 0.46), (gy - 6))
wheel((w_ * 0.84), (gy - 6))
else
if (k == "stairs") then
B((w_ * 0.42), 20, (w_ * 0.5), 40, "#8a929c")
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
B((w_ * 0.42), (24 + (i * 6)), (w_ * 0.5), 2, "#5c646e")
end
i = i + 1
end
end
B((w_ * 0.42), 60, (w_ * 0.5), (gy - 60), "#05090f")
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
B(((w_ * 0.42) + (i * 6)), ((gy - 10) - (i * 10)), ((w_ * 0.5) - (i * 12)), 3, "#5a7a8c")
end
i = i + 1
end
end
c.globalAlpha = 0.7
c:drawImage(_M.K2.glow("rgb(90,220,230)"), (w_ * 0.5), (gy - 90), 110, 110)
c.globalAlpha = 1
else
if (k == "roof") then
B((w_ * 0.3), (gy - 10), (w_ * 0.7), 10, "#8a5a3a")
do
local i
i = 0
while true do
if not LT(i, 7) then break end
do
local x
x = ((w_ * 0.33) + (i * 19))
B(x, ((gy - 24) - (MOD(i, 3) * 5)), 12, (16 + (MOD(i, 3) * 5)), (TN(MOD(i, 2)) and "#5cb04a" or "#8ad05a"))
B((x + 4), ((gy - 30) - (MOD(i, 3) * 5)), 4, 5, "#ff5a48")
end
i = i + 1
end
end
B((w_ * 0.76), (gy - 84), 40, 44, "#3a8fd0")
B((w_ * 0.76), (gy - 84), 40, 5, "#8ad0ff")
B((w_ * 0.78), (gy - 40), 4, 30, "#5a5a62")
B((w_ * 0.92), (gy - 40), 4, 30, "#5a5a62")
else
if (k == "bridge") then
B(0, (gy - 6), w_, 8, "#b8b0a8")
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
B((i * 40), (gy - 22), 4, 18, "#8a8488")
end
i = i + 1
end
end
B((w_ * 0.6), (gy - 78), 52, 74, "#5a7050")
B(((w_ * 0.6) + 8), (gy - 68), 36, 22, "#a8d8e0")
B((w_ * 0.36), (gy - 40), 62, 7, "#fff")
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
B(((w_ * 0.36) + (i * 16)), (gy - 40), 8, 7, "#e4332f")
end
i = i + 1
end
end
B(((w_ * 0.6) + 24), (gy - 110), 3, 32, "#c8ccd4")
else
if (k == "flood") then
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
B((i * 60), 0, 10, h, "#22384a")
end
i = i + 1
end
end
B(0, (gy - 30), w_, 66, "#1f6a8a")
do
local i
i = 0
while true do
if not LT(i, 12) then break end
do
B(MOD(((i * 31) + (t * 14)), w_), ((gy - 26) + MOD((i * 7), 46)), 18, 2, "rgba(180,240,255,.5)")
end
i = i + 1
end
end
B((w_ * 0.76), 40, 14, 10, "#4a90ff")
c.globalAlpha = (0.5 + (0.4 * Msin((t * 5))))
c:drawImage(_M.K2.glow("rgb(80,150,255)"), ((w_ * 0.76) - 48), 0, 110, 110)
c.globalAlpha = 1
else
if (k == "heli") then
B((w_ * 0.4), (gy - 58), 74, 38, "#f2efe8")
B((w_ * 0.4), (gy - 42), 74, 7, "#e4332f")
B(((w_ * 0.4) + 48), (gy - 54), 24, 18, "#7ac0e0")
B(((w_ * 0.4) - 42), (gy - 50), 44, 9, "#e0dcd4")
B(((w_ * 0.4) - 46), (gy - 66), 7, 24, "#e4332f")
B(((w_ * 0.4) + 32), (gy - 70), 4, 12, "#4a4a54")
B(((w_ * 0.4) - 26), (gy - 72), 122, 3, "#4a4a54")
B(((w_ * 0.4) + 4), (gy - 14), 66, 3, "#4a4a54")
B((w_ * 0.88), (gy - 128), 3, 76, "#241a38")
B(((w_ * 0.88) - 1), (gy - 131), 5, 5, "#ff5a48")
else
if (k == "van") then
B((w_ * 0.4), (gy - 70), 88, 64, "#7a5ac8")
B(((w_ * 0.4) + 88), (gy - 46), 24, 40, "#7a5ac8")
B(((w_ * 0.4) + 92), (gy - 42), 16, 15, "#bfe0f0")
B((w_ * 0.4), (gy - 34), 112, 5, "#ffcf4a")
wheel(((w_ * 0.4) + 20), (gy - 6))
wheel(((w_ * 0.4) + 90), (gy - 6))
B(((w_ * 0.4) + 40), (gy - 100), 3, 30, "#d8dce4")
c.strokeStyle = "#ffcf4a"
c.lineWidth = 2
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local r
r = MOD(((t * 18) + (i * 14)), 42)
c.globalAlpha = (1 - (r / 42))
c:beginPath()
c:arc(((w_ * 0.4) + 41), (gy - 100), r, 0, _M.TAU)
c:stroke()
end
i = i + 1
end
end
c.globalAlpha = 1
else
B((w_ * 0.36), (gy - 78), 92, 70, "#4a5a40")
B((w_ * 0.36), (gy - 78), 92, 5, "#7a8c68")
B(((w_ * 0.36) + 26), (gy - 56), 38, 24, "#2c3626")
B(((w_ * 0.36) + 42), (gy - 48), 7, 9, "#ffcf4a")
B(((w_ * 0.36) + 92), (gy - 52), 30, 44, "#5a6c4e")
B(((w_ * 0.36) + 98), (gy - 47), 18, 16, "#a8c8d0")
wheel(((w_ * 0.36) + 20), (gy - 6))
wheel(((w_ * 0.36) + 100), (gy - 6))
B((w_ * 0.9), (gy - 118), 7, 120, "#6a4a34")
end
end
end
end
end
end
end
end
do
local _t658 = c
local _t659 = id
local _t660 = (w_ * 0.2)
local _t661 = (h - 14)
local _t662 = t
local _t663 = OBJ({ready = 0}, _K[128])
local _t657 = _M.V.nowLook
if not T(_t657) then
_t657 = _M.V.kit(id)
end
_M.V.hero(_t658, _t659, _t660, _t661, 1.15, _t662, _t663, _t657)
end
end
_M.V.northPaper = function(canvas)
local w_, h, c
_M.V.paper(canvas)
w_ = canvas.width
h = canvas.height
c = canvas:getContext("2d")
c.fillStyle = "rgba(70,120,140,.4)"
c:beginPath()
c:moveTo(0, (h * 0.86))
do
local i
i = 0
while true do
if not LE(i, 12) then break end
do
c:lineTo(((w_ * i) / 12), (h * (0.86 + (Msin((i * 1.3)) * 0.03))))
end
i = i + 1
end
end
c:lineTo(w_, h)
c:lineTo(0, h)
fill(c)
c.strokeStyle = "rgba(50,90,110,.6)"
c.lineWidth = 1.5
do
local k
k = 0
while true do
if not LT(k, 9) then break end
do
local x, y
x = (w_ * (0.05 + (k * 0.11)))
y = (h * (0.93 + (MOD(k, 2) * 0.03)))
c:beginPath()
c:moveTo(x, y)
c:quadraticCurveTo((x + 9), (y - 5), (x + 18), y)
c:stroke()
end
k = k + 1
end
end
end
_M.V.bridge = function(canvas, n)
local w_, h, c, B, y, u5
w_ = canvas.width
h = canvas.height
c = canvas:getContext("2d")
B = function(x, y, a, b, q)
c.fillStyle = q
c:fillRect(Mround(x), Mround(y), Mround(a), Mround(b))
end
B(0, 0, w_, h, "#1c2a38")
B(0, (h * 0.72), w_, (h * 0.28), "#2f5a6c")
do
local i
i = 0
while true do
if not LT(i, 14) then break end
do
B(MOD((i * 71), w_), (h * (0.78 + (MOD(i, 3) * 0.06))), 16, 1, "rgba(255,255,255,.3)")
end
i = i + 1
end
end
y = (h * 0.42)
u5 = (w_ / 5)
B(0, y, (u5 * 0.3), 5, "#8a96a0")
B((w_ - (u5 * 0.3)), y, (u5 * 0.3), 5, "#8a96a0")
do
local _t664, _t665 = ITER(ARR({[0] = u5, (u5 * 2), (u5 * 3), ((u5 * 4))}, 4)), 0
while _t665 < _t664.n do
local x
x = _t664[_t665]
_t665 = _t665 + 1
do
B((x - 4), (y + 3), 8, h, "#56626c")
end
end
end
c.strokeStyle = (LT(0, n) and "#e0b060" or "rgba(255,255,255,.18)")
c.lineWidth = 2
c:beginPath()
c:moveTo(0, (y - 7))
c:quadraticCurveTo((w_ / 2), (y + 4), w_, (y - 7))
c:stroke()
if LT(2, n) then
do
local _t666, _t667 = ITER(ARR({[0] = (u5 * 1.5), ((u5 * 3.5))}, 2)), 0
while _t667 < _t666.n do
local x
x = _t666[_t667]
_t667 = _t667 + 1
do
B((x - 2), (y - 22), 4, 22, "#8a5a34")
B((x - 10), (y - 23), 20, 4, "#a8744a")
end
end
end
end
if LT(3, n) then
B(0, (y - 11), w_, 2, "#c8d2d4")
do
local x
x = 6
while true do
if not LT(x, w_) then break end
do
B(x, (y - 11), 2, 11, "#c8d2d4")
end
x = (x + 16)
end
end
end
if LT(4, n) then
do
local _t668, _t669 = ITER(ARR({[0] = (u5 * 0.5), ((u5 * 4.5))}, 2)), 0
while _t669 < _t668.n do
local x
x = _t668[_t669]
_t669 = _t669 + 1
do
B(x, (y - 24), 3, 24, "#d8482e")
end
end
end
do
local x
x = 0
while true do
if not LT(x, w_) then break end
do
B(x, (y - 13), 3, 3, "#ffe08a")
end
x = (x + 22)
end
end
end
if LT(1, n) then
do
local x
x = 4
while true do
if not LT(x, (w_ - 6)) then break end
do
B(x, ((y - 1) + (Msin(x) * 1.2)), 9, 4, "#b8854e")
end
x = (x + 12)
end
end
end
end
_M.V.paper = function(canvas)
local w_, h, c, R, B, e
w_ = canvas.width
h = canvas.height
c = canvas:getContext("2d")
R = _M.E.rng(9)
B = function(x, y, a, b, q)
c.fillStyle = q
c:fillRect(Mround(x), Mround(y), Mround(a), Mround(b))
end
B(0, 0, w_, h, "#d8c8a2")
do
local i
i = 0
while true do
if not LT(i, 90) then break end
do
local x, y
x = (R() * w_)
y = (R() * h)
B(((Mfloor((x / 22)) * 22) + 3), ((Mfloor((y / 18)) * 18) + 3), 16, 12, (ARR({[0] = "#cbb98f", "#c6b48c", "#d0bf98", ("#bfc79a")}, 4))[I0((R() * 4))])
end
i = i + 1
end
end
c.strokeStyle = "#8fb8c0"
c.lineWidth = 15
c:beginPath()
c:moveTo((w_ * 0.79), (-10))
c:quadraticCurveTo((w_ * 0.72), (h * 0.3), (w_ * 0.79), (h * 0.55))
c:quadraticCurveTo((w_ * 0.85), (h * 0.8), (w_ * 0.78), (h + 10))
c:stroke()
c.strokeStyle = "#a8ccd0"
c.lineWidth = 6
c:stroke()
do
local _t670, _t671 = ITER(ARR({[0] = 0.25, 0.5, (0.75)}, 3)), 0
while _t671 < _t670.n do
local x
x = _t670[_t671]
_t671 = _t671 + 1
do
B((w_ * x), 0, 1, h, "rgba(90,60,30,.28)")
B(((w_ * x) + 1), 0, 2, h, "rgba(255,250,230,.35)")
end
end
end
B(0, (h * 0.5), w_, 1, "rgba(90,60,30,.22)")
e = c:createRadialGradient((w_ / 2), (h / 2), (h * 0.4), (w_ / 2), (h / 2), (w_ * 0.62))
e:addColorStop(0, "rgba(70,40,20,0)")
e:addColorStop(1, "rgba(70,40,20,.42)")
c.fillStyle = e
c:fillRect(0, 0, w_, h)
end
_M.V.mineLook = function()
local id, L
id = _M.run.cp.char
L = _M.V.kit(id)
do
return Object_assign(OBJ({}, nil), L, OBJ({skin = "#8fae7a", coat = (OBJ({hajun = "#2a6a5e", soyul = "#a89c94", taesik = "#7a4024"}, _K[50]))[id], hair = "#2a2c28"}, _K[130]))
end
end
_M.FC = OBJ({k = "#1c1420", w = "#ffffff", r = "#e8402c", R = "#a81f1c", o = "#ff9a3c", y = "#ffd23f", Y = "#d89a1c", g = "#6cc04a", G = "#3a8a34", b = "#4a90e0", B = "#24508f", n = "#8a5230", N = "#5a3420", p = "#ff9ab8", P = "#e0608a", s = "#c8d0da", S = "#8490a0", c = "#fff0cc", m = "#6a7a44", M = "#46522c"}, _K[131])
_M.FA = OBJ({ramen = ARR({[0] = "................", "...rrrrrrrrrr...", "..rrwwrrrrwwrr..", "..rrrrrrrrrrrr..", "..RyyyyyyyyyyR..", "..RyoyyoyyoyyR..", "..RyyoyyoyyoyR..", "..RrrrrrrrrrrR..", "...RrwwwwwwrR...", "...RrwrwwrwrR...", "...RrwwwwwwrR...", "....RrrrrrrR....", "....RrrrrrrR....", (".....RRRRRR.....")}, 14), kimchi = ARR({[0] = "................", "....wwwwwwww....", "....wsssssww....", "...rrrrrrrrrr...", "..rroorrcrroor..", "..rcrrorrrrcrr..", "..rrrcrroorrrr..", "..roorrrrcrror..", "..rrrrcrrrrrrr..", "..RrorrroocrrR..", "..RrrrcrrrrrrR..", "...RRrrrrrrRR...", (".....RRRRRR.....")}, 13), ham = ARR({[0] = "................", "...ssssssssss...", "..swwwwwwwwwws..", "..bbbbbbbbbbbb..", "..byyyyyyyyyyb..", "..bppPppppPppb..", "..bpppppPppppb..", "..bpPppppppPpb..", "..byyyyyyyyyyb..", "..BbbbbbbbbbbB..", "..SssssssssssS..", ("...SSSSSSSSSS...")}, 12), egg = ARR({[0] = "................", "......cccc......", ".....cwwccc.....", "....cwwccccc....", "....cwcccccc....", "...cwcccccccc...", "...cccccccccc...", "...cccccccccY...", "...ccccccccYY...", "....ccccccYY....", (".....cYYYYY.....")}, 11), rice = ARR({[0] = "................", "................", "....wwwwwwww....", "..wwwwcwwwcwww..", "..wcwwwwwwwwcw..", "..rrrrrrrrrrrr..", "..rwwrwwwwrwwr..", "..rwwrwrrwrwwr..", "..RrrrrrrrrrrR..", "...RrrrrrrrrR...", ("....RRRRRRRR....")}, 11), tuna = ARR({[0] = "................", "................", "...ssssssssss...", "..swwsssssswws..", "..ssssSSSSssss..", "..bbbbbbbbbbbb..", "..bwwbbbbbwybb..", "..bbwwwwwwwwyb..", "..bwwbbbbbwybb..", "..BBBBBBBBBBBB..", ("...SSSSSSSSSS...")}, 11), coffee = ARR({[0] = ".....ssssss.....", "....ssssssss....", "....nnnnnnnn....", "....nNNNNNNn....", "....nNccccNn....", "....nNcNNcNn....", "....nNccccNn....", "....nyyyyyyn....", "....nNNNNNNn....", "....nNNNNNNn....", "....nnnnnnnn....", "....SssssssS....", (".....SSSSSS.....")}, 13), choco = ARR({[0] = "................", "..yy............", "..yyyrrrrrrrr...", "...yrrwwrwwrrr..", "...rrwrrwrrwrr..", "...rrrwwrwwrrr..", "...RrrrrrrrrrNN.", "....RRRRRRRRnNn.", ".........NnNnNN.", ("..........NNNN..")}, 10), milk = ARR({[0] = "......wwww......", ".....wwwwww.....", "....pppppppp....", "...pppppppppp...", "...pwwwwwwwwp...", "...pwrrwwrrwp...", "...pwrrrrrrwp...", "...pwwrrrrwwp...", "...pwwwrrwwwp...", "...pppppppppp...", "...pwpwpwpwpp...", "...PppppppppP...", ("...PPPPPPPPPP...")}, 13), mre = ARR({[0] = "................", "..mmmmmmmmmmmm..", "..mMmMmMmMmMmm..", "..mmmmmmmmmmmm..", "..mccccccccccm..", "..mckkckkckkcm..", "..mccccccccccm..", "..mckkkkkkckcm..", "..mccccccccccm..", "..mmmmmmmmmmmm..", "..MmMmMmMmMmMm..", ("..MMMMMMMMMMMM..")}, 12), lettuce = ARR({[0] = "................", ".....gggggg.....", "...ggggcggggg...", "..ggGggcggGggg..", "..gggGgcgGgggg..", ".gggggGcGgggggg.", ".ggGgggcgggGggg.", "..gggGgcgGgggg..", "..GgggGcGgggGG..", "...GGggcggGGG...", ".....GGcGG......", (".......c........")}, 12)}, _K[132])
_M.V.food = function(canvas, k)
local a, c, z, ox, oy, at
a = _M.FA[k]
if (not T(a)) then
do return end
end
c = canvas:getContext("2d")
z = Mmax(1, Mfloor((canvas.width / 16)))
ox = Mfloor(((canvas.width - (16 * z)) / 2))
oy = Mfloor(((canvas.height - (LEN(a) * z)) / 2))
at = function(x, y)
local _t672
if (((LE(0, y) and LT(y, LEN(a))) and LE(0, x)) and LT(x, 16)) then
_t672 = slice(a[y], x, (x + 1))
else
_t672 = "."
end
return _t672
end
do
local y
y = (-1)
while true do
if not LE(y, LEN(a)) then break end
do
do
local x
x = 0
while true do
if not LT(x, 16) then break end
do
local h
h = at(x, y)
if (h ~= ".") then
c.fillStyle = _M.FC[h]
c:fillRect((ox + (x * z)), (oy + (y * z)), z, z)
else
if ((((at((x - 1), y) ~= ".") or (at((x + 1), y) ~= ".")) or (at(x, (y - 1)) ~= ".")) or (at(x, (y + 1)) ~= ".")) then
c.fillStyle = "#0a0710"
c:fillRect((ox + (x * z)), (oy + (y * z)), z, z)
end
end
end
x = x + 1
end
end
end
y = y + 1
end
end
end
_M.folkLook = function(k)
local _t674
if T(_M.D.FOLK[k]) then
_t674 = _M.palLook(k)
else
local _t673 = _M.V.nowLook
if not T(_t673) then
_t673 = _M.V.kit("hajun")
end
_t674 = _t673
end
return _t674
end
_M.V.folk = function(c, k, x, y, s, t, o)
local _t677 = c
local _t678 = x
local _t679 = y
local _t680 = s
local _t681 = t
local _t676 = OBJ({ph = 0, run = 0, wep = "none", ready = 0}, _K[133])
local _t675
if ((k == "okja") or (k == "none")) then
_t675 = nil
else
_t675 = OR(o, nil)
end
return _M.V.hero(_t677, "hajun", _t678, _t679, _t680, _t681, Object_assign(_t676, _t675), _M.folkLook(k))
end
_M.V.den = function(canvas, k, l, ks, t, me)
local w_, h, c, B, out, gy, lit, G
w_ = canvas.width
h = canvas.height
c = canvas:getContext("2d")
B = function(x, y, a, b, q)
c.fillStyle = q
c:fillRect(Mround(x), Mround(y), Mround(a), Mround(b))
end
out = (((k == "farm") or (k == "rain")) or (k == "radio"))
gy = (h - 7)
lit = (LT(0, l) or (k == "home"))
G = function(x, y, r, col, a)
c:save()
c.globalCompositeOperation = "lighter"
c.globalAlpha = a
c:drawImage(_M.K2.glow(col), (x - r), (y - r), (r * 2), (r * 2))
c:restore()
end
if T(out) then
local g
g = c:createLinearGradient(0, 0, 0, h)
g:addColorStop(0, "#2c2a5e")
g:addColorStop(1, "#e8845a")
c.fillStyle = g
c:fillRect(0, 0, w_, h)
c:drawImage(_M.skyline(0), (OBJ({farm = (-20), rain = (-200), radio = (-380)}, _K[134]))[k], (h - 104), 520, 156)
B(0, gy, w_, 7, "#6a5a5c")
B(0, gy, w_, 2, "#a88a7c")
else
local q
q = (OBJ({bed = "#4a3a5e", clinic = "#3a5a62", kitchen = "#6a4a34", bench = "#46423e", door = "#3a3440", home = "#54403c"}, _K[135]))[k]
do
local _t683 = w_
local _t684 = h
local _t682
if T(lit) then
_t682 = q
else
_t682 = _M.shade(q, (-0.4))
end
B(0, 0, _t683, _t684, _t682)
end
do
local y
y = 0
while true do
if not LT(y, h) then break end
do
do
local x
x = (TN(MOD((y / 12), 2)) and (-10) or 0)
while true do
if not LT(x, w_) then break end
do
B(x, y, 21, 1, "rgba(0,0,0,.16)")
end
x = (x + 22)
end
end
end
y = (y + 12)
end
end
B(0, gy, w_, 7, "#5a4030")
B(0, gy, w_, 2, "#8a6448")
if T(lit) then
B(((w_ * 0.5) - 1), 0, 2, 6, "#1a1218")
B(((w_ * 0.5) - 4), 6, 8, 4, "#ffe9a0")
G((w_ * 0.5), 12, (h * 0.9), "rgb(255,200,120)", 0.5)
end
end
if (k == "farm") then
local n
n = (ARR({[0] = 0, 2, 3, (4)}, 4))[l]
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
local x
x = (8 + (i * ((w_ - 40) / 4)))
B(x, (gy - 9), ((w_ - 52) / 4), 9, "#7a4a2c")
do
local j
j = 0
while true do
if not LT(j, 4) then break end
do
local sw
sw = ((Msin((((t * 2) + i) + j)) > 0) and 1 or 0)
B((((x + 3) + (j * 5)) + sw), (((gy - 14) - (MOD(j, 2) * 3)) - l), 3, ((6 + (MOD(j, 2) * 3)) + l), (TN(MOD(j, 2)) and "#7fd05a" or "#4a9a3c"))
if (LT(1, l) and (j == 1)) then
B(((x + 3) + (j * 5)), ((gy - 17) - l), 3, 3, "#ff5a48")
end
end
j = j + 1
end
end
end
i = i + 1
end
end
if (not T(l)) then
B(14, (gy - 5), 22, 5, "#7a4a2c")
B(46, (gy - 4), 16, 4, "#5a3a24")
end
end
if (k == "rain") then
local n
n = Mmax(1, l)
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
local x
x = (14 + (i * 34))
B(x, (gy - 24), 24, 24, (T(l) and "#3a80c0" or "#4a5a68"))
B(x, (gy - 24), 24, 3, "#8ac8f0")
B((x + 2), ((gy - 15) + Msin(((t * 2) + i))), 20, 2, "#a8e0ff")
end
i = i + 1
end
end
if T(l) then
c.fillStyle = "#c8d8e0"
c:beginPath()
c:moveTo(6, (gy - 44))
c:lineTo((20 + (n * 34)), (gy - 36))
c:lineTo((20 + (n * 34)), (gy - 33))
c:lineTo(6, (gy - 41))
fill(c)
if TN(MOD(I0((t * 3)), 3)) then
B(26, ((gy - 32) + MOD((t * 20), 8)), 2, 3, "#a8e0ff")
end
end
end
if (k == "radio") then
local x, H
x = (w_ * 0.42)
H = (ARR({[0] = 22, 32, 40, (48)}, 4))[l]
c.strokeStyle = "#1a1424"
c.lineWidth = 2
c:beginPath()
c:moveTo((x - 9), gy)
c:lineTo(x, (gy - H))
c:lineTo((x + 9), gy)
c:moveTo((x - 6), (gy - (H * 0.35)))
c:lineTo((x + 6), (gy - (H * 0.35)))
c:moveTo((x - 3), (gy - (H * 0.65)))
c:lineTo((x + 3), (gy - (H * 0.65)))
c:stroke()
B((x - 1), ((gy - H) - 3), 3, 3, ((Msin((t * 5)) > 0) and "#ff5a48" or "#7a2a24"))
if T(l) then
c.strokeStyle = "#7dffb0"
do
local i
i = 0
while true do
if not LT(i, l) then break end
do
local r
r = MOD(((t * 12) + (i * 10)), 30)
c.globalAlpha = (1 - (r / 30))
c:beginPath()
c:arc(x, (gy - H), r, (-0.9), 0.7)
c:stroke()
end
i = i + 1
end
end
c.globalAlpha = 1
end
B((x + 20), (gy - 13), 22, 13, "#4d6a52")
B((x + 24), (gy - 10), 8, 5, (T(l) and "#7dffb0" or "#22302a"))
end
if (k == "bed") then
do
local i
i = 0
while true do
if not LE(i, l) then break end
do
local x, y
x = (8 + (MOD(i, 2) * 48))
y = (gy - (LT(1, i) and 24 or 0))
B(x, (y - 9), 40, 6, (ARR({[0] = "#c85a5a", "#5a8ac8", "#d8a84a", ("#7fb06a")}, 4))[i])
B(x, (y - 12), 10, 5, "#f4eee2")
B(x, (y - 4), 40, 2, "#3a2418")
B(x, (y - 14), 2, 14, "#6a4430")
B((x + 38), (y - 10), 2, 10, "#6a4430")
end
i = i + 1
end
end
end
if (k == "clinic") then
B(8, (gy - 15), 42, 5, "#e8f4f4")
B(10, (gy - 10), 3, 10, "#8aa0a8")
B(45, (gy - 10), 3, 10, "#8aa0a8")
if T(l) then
B((w_ - 38), (gy - 36), 28, 36, "#dfeef0")
B((w_ - 27), (gy - 32), 6, 16, "#e4332f")
B((w_ - 32), (gy - 27), 16, 6, "#e4332f")
end
if LT(1, l) then
B(56, (gy - 34), 2, 34, "#c0ccd4")
B(52, (gy - 34), 9, 12, "#a8e0f0")
end
if LT(2, l) then
B(10, (gy - 40), 34, 14, "#16343a")
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
B((12 + (i * 4)), ((gy - 33) + ((MOD((i + I0((t * 6))), 4) == 0) and (-4) or 0)), 3, 2, "#5affc0")
end
i = i + 1
end
end
end
end
if (k == "kitchen") then
B(6, (gy - 17), 52, 17, "#8a5a3a")
B(6, (gy - 19), 52, 3, "#d8b48a")
B(16, (gy - 27), 16, 8, "#5a6470")
B(14, (gy - 27), 20, 2, "#a8b0ba")
if T(l) then
local f
f = MOD(I0((t * 8)), 2)
B(19, (gy - 19), 3, (3 + f), "#ff9a3c")
B(25, (gy - 19), 3, (4 - f), "#ffd23f")
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
c.fillStyle = ("rgba(255,255,255," .. S((0.4 - (i * 0.12))) .. ")")
c:beginPath()
c:arc((24 + (Msin(((t * 2) + i)) * 3)), (((gy - 32) - (i * 6)) - MOD((t * 5), 5)), (3 + i), 0, _M.TAU)
fill(c)
end
i = i + 1
end
end
B(42, (gy - 26), 5, 7, "#e8402c")
end
if LT(1, l) then
B((w_ - 32), (gy - 38), 24, 38, "#d8dee4")
B((w_ - 32), (gy - 24), 24, 2, "#8a94a0")
B((w_ - 13), (gy - 34), 2, 7, "#8a94a0")
end
if LT(2, l) then
B(8, (gy - 44), 44, 3, "#c89a6a")
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
B((11 + (i * 8)), (gy - 50), 5, 6, (ARR({[0] = "#e8402c", "#ffd23f", "#6cc04a", "#4a90e0", ("#ff9ab8")}, 5))[i])
end
i = i + 1
end
end
end
end
if (k == "bench") then
B(8, (gy - 16), 58, 4, "#a87a4a")
B(12, (gy - 12), 4, 12, "#6a4a2c")
B(58, (gy - 12), 4, 12, "#6a4a2c")
B(18, (gy - 21), 13, 5, "#5a6470")
B(20, (gy - 24), 5, 3, "#8a94a0")
if T(l) then
B(8, (gy - 42), 56, 18, "#5a4a38")
do
local i
i = 0
while true do
if not LT(i, (2 + (l * 2))) then break end
do
B((12 + (i * 7)), (gy - 39), 2, 11, "#c0c8d0")
B((11 + (i * 7)), (gy - 39), 4, 3, (TN(MOD(i, 2)) and "#e8402c" or "#ffb84a"))
end
i = i + 1
end
end
if (MOD(I0((t * 6)), 7) < 2) then
G(36, (gy - 19), 14, "rgb(255,190,90)", 0.9)
B(35, (gy - 21), 3, 3, "#fff0b0")
end
end
if LT(1, l) then
B((w_ - 30), (gy - 24), 20, 24, "#d08a2c")
B((w_ - 27), (gy - 20), 14, 4, "#7a4a14")
B((w_ - 27), (gy - 12), 14, 4, "#7a4a14")
end
end
if (k == "door") then
B((w_ - 40), (gy - 44), 32, 44, "#5a3a2a")
B((w_ - 37), (gy - 41), 26, 41, "#7a5238")
B((w_ - 16), (gy - 22), 3, 4, "#ffd23f")
do
local i
i = 0
while true do
if not LT(i, l) then break end
do
B((w_ - 44), ((gy - 14) - (i * 12)), 40, 5, ((i == 2) and "#9aa4b0" or "#b08050"))
B((w_ - 42), ((gy - 13) - (i * 12)), 2, 2, "#2a1a14")
B((w_ - 8), ((gy - 13) - (i * 12)), 2, 2, "#2a1a14")
end
i = i + 1
end
end
if LT(1, l) then
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
B((6 + (i * 13)), ((gy - 7) - (MOD(i, 2) * 5)), 12, 7, "#b8a478")
B((6 + (i * 13)), ((gy - 7) - (MOD(i, 2) * 5)), 12, 2, "#d8c898")
end
i = i + 1
end
end
end
if (T(me) and T(me.bar)) then
c.fillStyle = "#8a94a0"
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
c:beginPath()
c:moveTo((w_ - 58), (gy - (i * 9)))
c:lineTo((w_ - 46), ((gy - 4) - (i * 9)))
c:lineTo((w_ - 58), ((gy - 8) - (i * 9)))
fill(c)
end
i = i + 1
end
end
end
end
if (k == "home") then
B(8, (gy - 9), 36, 9, "#a85a3c")
B(8, (gy - 19), 7, 12, "#8a4430")
B(37, (gy - 15), 7, 8, "#8a4430")
B(12, (gy - 12), 26, 4, "#d87a50")
B((w_ - 34), (gy - 13), 24, 13, "#6a4a34")
B((w_ - 32), (gy - 27), 18, 14, "#4d6a52")
B((w_ - 29), (gy - 24), 7, 5, ((Msin((t * 3)) > 0) and "#7dffb0" or "#3a7a5a"))
B((w_ - 15), (gy - 41), 1, 16, "#c8ccd4")
B(52, 12, 26, 16, "#e8dcc0")
B(54, 14, 22, 12, "#9ab8a8")
end
forEach(ks, function(q, i)
return _M.V.folk(c, q, ((w_ * 0.56) + (i * 20)), (gy + 1), ((h - 14) / 92), (t + (i * 1.7)), ((k == "bench") and OBJ({ready = ((Msin((t * 4)) > 0.4) and 1 or 0), wep = "hammer"}, _K[118]) or nil))
end)
if (not T(lit)) then
c.fillStyle = "rgba(8,5,16,.45)"
c:fillRect(0, 0, w_, h)
end
end
_M.V.gearPic = function(canvas, g0, id)
local w_, c, f, L, look, cx, cy, z
w_ = canvas.width
c = canvas:getContext("2d")
f = _M.fit(g0, id)
if (not T(f)) then
do
return false
end
end
f.r = nil
L = _M.D.CHARS[id].look
do
local _t691 = OBJ({}, nil)
local _t692 = L
local _t685 = OBJ({}, nil)
_t685[g0.slot] = f
local _t690 = _t685
local _t688 = id
local _t686
if (g0.slot == "head") then
_t686 = _M.stage(g0)
else
_t686 = 0
end
local _t689 = _t686
local _t687
if (g0.slot == "armor") then
_t687 = _M.stage(g0)
else
_t687 = 0
end
look = Object_assign(_t691, _t692, OBJ({w = _t690, pt = ARR({[0] = _t688, _t689, _t687, ((((g0.slot == "legs") and T(_M.stage(g0))) and 1 or 0))}, 4), pack = "", build = ARR({[0] = 1, L.build[1], (L.build[2])}, 3), scarf = "#3a3248"}, _K[136]))
end
if ((g0.slot == "armor") and ((g0.base == "jacket") or (g0.base == "raincoat"))) then
look.coat = f.a
look.coat2 = f.b
look.bare = 0
end
if (g0.slot == "legs") then
look.pants = f.a
end
do
local _t693 = (OBJ({head = ARR({[0] = 1, (-70), (31)}, 3), armor = ARR({[0] = 0, (-38), (44)}, 3), hands = ARR({[0] = 13, (-36), (21)}, 3), legs = ARR({[0] = 0, (-16), (38)}, 3), feet = ARR({[0] = 3, (-3), (30)}, 3), charm = ARR({[0] = (-15), (-40), (26)}, 3)}, _K[137]))[g0.slot]
if not T(_t693) then
_t693 = ARR({[0] = 0, (-40), (60)}, 3)
end
cx = _t693[0]
cy = _t693[1]
z = _t693[2]
end
c:save()
c:beginPath()
c:rect(0, 0, w_, w_)
c:clip()
c:translate((w_ / 2), (w_ / 2))
c:scale((w_ / z), (w_ / z))
if (((g0.slot == "charm") and (f.k ~= "steth")) and (f.k ~= "watch")) then
c:scale(1.4, 1.4)
c:translate(17, (-7))
_M.charm(c, f, 0, 0)
else
c:translate((-cx), (-cy))
_M.ink(c, (w_ / z), id, OBJ({ph = 0, run = 0, t = 0, wep = nil, ready = 0}, _K[9]), OBJ({look = look}, _K[125]))
end
c:restore()
do
return true
end
end
_M.thumbs = OBJ({}, nil)
_M.V.thumb = function(canvas, z)
local w_, h, d, key
w_ = OR(canvas.clientWidth, 340)
h = OR(canvas.clientHeight, 120)
d = Mmin(2, OR(root.devicePixelRatio, 1))
key = ((S(z) .. ":") .. S(w_))
if (not T(_M.thumbs[key])) then
local t, c
t = _M.K2.cv((w_ * d), (h * d))
c = t:getContext("2d")
_M.borrow(z, (h / 210), d, function()
local k, vw, bt, sk, b, e, sd
k = (_M.S_ * d)
vw = (w_ / _M.S_)
bt = sort(map(ARR({[0] = 2, 3, 4, 5, 6, 7, (8)}, 7), function(i)
return ARR({[0] = i, (reduce(_M.tile(i).L, function(a, q)
local _t695 = a
local _t694
if LT(q.x, 330) then
_t694 = q.k
else
_t694 = 0
end
return (_t695 + _t694)
end, 0))}, 2)
end), function(a, b)
return (b[1] - a[1])
end)[0][0]
c:scale(k, k)
sk = c:createLinearGradient(0, 0, 0, 200)
forEach(_M.th.sky, function(q, i)
return sk:addColorStop((i / 2), q)
end)
c.fillStyle = sk
c:fillRect(0, 0, vw, 210)
if T(_M.th.open) then
c.globalCompositeOperation = "lighter"
c:drawImage(_M.K2.glow(("rgb(" .. S(_M.th.fog) .. ")")), ((vw * 0.3) - 150), (-60), 300, 300)
c.globalCompositeOperation = "source-over"
c:drawImage(_M.skyline(0), 0, (-200), 1400, 420)
c:drawImage(_M.skyline(1), (-200), (-206), 1400, 420)
end
c:drawImage(_M.tile(bt), 0, (-232), 520, 420)
if (vw > 520) then
c:drawImage(_M.tile((bt + 1)), 520, (-232), 520, 420)
end
c.globalCompositeOperation = "lighter"
do
local _t696, _t697 = ITER(_M.tile(bt).L), 0
while _t697 < _t696.n do
local q
q = _t696[_t697]
_t697 = _t697 + 1
do
c.globalAlpha = (0.5 * q.k)
c:drawImage(_M.K2.glow(q.c), (q.x - q.w), ((q.y + 188) - (q.w * 0.8)), (q.w * 2), (q.w * 1.6))
end
end
end
c.globalAlpha = 1
c.globalCompositeOperation = "source-over"
c.fillStyle = "#07040a"
c:fillRect(0, 188, vw, 30)
c.fillStyle = _M.th.edge
c:fillRect(0, 187, vw, 1.6)
b = _M.D.BOSSES[_M.D.ZONES[z].boss]
e = OBJ({b = b, h = b.h, w = b.w, id = 1, vx = 0, walkT = 0, st = "idle", aware = true, t = 0, tot = 1}, _K[138])
c:save()
c:translate((vw - 86), 190)
_M.K2.sprite(c, (k * 1.25), (b.h * 1.42), (b.h * 1.95), 16, function(q)
q:scale((-1), 1)
_M.boss(q, e, 1)
end, OBJ({ink = "#08050d", r = 2.4, rim = _M.th.rim, rx = 3, sh = _M.th.sh}, _K[139]))
c:restore()
sd = c:createLinearGradient(0, 0, (vw * 0.62), 0)
sd:addColorStop(0, "rgba(8,5,13,.62)")
sd:addColorStop(1, "rgba(8,5,13,0)")
c.fillStyle = sd
c:fillRect(0, 0, vw, 210)
end)
_M.thumbs[key] = t
end
canvas.width = Mround((w_ * d))
canvas.height = Mround((h * d))
local _ = (canvas:getContext("2d")):drawImage(_M.thumbs[key], 0, 0)
end
_M.kb = nil
_M.kk = ""
_M.V.key = function(canvas, id, t)
local w_, h, d, c, port2, gy, hs, hx, o
w_ = canvas.clientWidth
h = canvas.clientHeight
d = Mmin(2, OR(root.devicePixelRatio, 1))
if ((not T(w_)) or (not T(h))) then
do return end
end
if ((canvas.width ~= Mround((w_ * d))) or (canvas.height ~= Mround((h * d)))) then
canvas.width = Mround((w_ * d))
canvas.height = Mround((h * d))
end
c = canvas:getContext("2d")
port2 = LT(w_, h)
gy = (port2 and (h * 0.6) or (h * 0.9))
hs = (port2 and (Mmin((h * 0.36), (w_ * 0.86)) / 74) or ((h * 0.62) / 74))
hx = (port2 and (w_ * 0.6) or (w_ * 0.72))
_M.borrow(0, (gy / 430), d, function()
local k, kw
k = (_M.S_ * d)
kw = ((S(w_) .. "x") .. S(h))
if (_M.kk ~= kw) then
local x, vw, sk, sx, sy, gg, nx, ny
_M.kk = kw
_M.kb = _M.K2.cv((w_ * d), (h * d))
x = _M.kb:getContext("2d")
x:scale(k, k)
vw = (w_ / _M.S_)
sk = x:createLinearGradient(0, 0, 0, 430)
sk:addColorStop(0, "#2f8fdc")
sk:addColorStop(0.45, "#7cc8f0")
sk:addColorStop(0.8, "#ffe2b0")
sk:addColorStop(1, "#ffc88a")
x.fillStyle = sk
x:fillRect(0, 0, vw, (h / _M.S_))
sx = ((hx / _M.S_) - 34)
sy = 268
x.globalCompositeOperation = "lighter"
x.globalAlpha = 0.6
x:drawImage(_M.K2.glow("rgb(255,220,150)"), (sx - 300), (sy - 300), 600, 600)
x.globalAlpha = 1
x.globalCompositeOperation = "source-over"
x.fillStyle = "#fff6d2"
x:beginPath()
x:arc(sx, sy, 92, 0, _M.TAU)
fill(x)
do
local _t698, _t699 = ITER(ARR({[0] = ARR({[0] = (vw * 0.44), 70, (120)}, 3), ARR({[0] = (vw * 0.86), 120, (90)}, 3), (ARR({[0] = (vw * 0.6), 160, (80)}, 3))}, 3)), 0
while _t699 < _t698.n do
local cx0, cy0, cw
local _t700 = _t698[_t699]
cx0 = _t700[0]
cy0 = _t700[1]
cw = _t700[2]
_t699 = _t699 + 1
do
x.fillStyle = "rgba(255,255,255,.92)"
x:fillRect(cx0, cy0, cw, 13)
x:fillRect((cx0 + (cw * 0.15)), (cy0 - 9), (cw * 0.5), 12)
x:fillRect((cx0 + (cw * 0.34)), (cy0 - 18), (cw * 0.28), 12)
x.fillStyle = "rgba(160,196,222,.7)"
x:fillRect((cx0 + 5), (cy0 + 10), (cw - 16), 4)
end
end
end
x:drawImage(_M.skyline(0), (-120), 24, 1400, 420)
x:drawImage(_M.skyline(1), (-330), 74, 1400, 420)
gg = x:createLinearGradient(0, 428, 0, (h / _M.S_))
gg:addColorStop(0, "#a39c98")
gg:addColorStop(0.35, "#77727a")
gg:addColorStop(1, "#4c4854")
x.fillStyle = gg
x:fillRect(0, 430, vw, h)
x.fillStyle = "#fff0cc"
x:fillRect(0, 429, vw, 3)
do
local _t701, _t702 = ITER(ARR({[0] = ARR({[0] = (-30), 150, (300)}, 3), (ARR({[0] = (vw - 74), 160, (356)}, 3))}, 2)), 0
while _t702 < _t701.n do
local bx, bw, bh
local _t703 = _t701[_t702]
bx = _t703[0]
bw = _t703[1]
bh = _t703[2]
_t702 = _t702 + 1
do
x.fillStyle = "#b9826a"
x:fillRect(bx, (430 - bh), bw, bh)
x.fillStyle = "rgba(80,30,40,.2)"
do
local yy
yy = (430 - bh)
while true do
if not LT(yy, 430) then break end
do
x:fillRect(bx, yy, bw, 1)
end
yy = (yy + 9)
end
end
x.fillStyle = "#ffe0b0"
x.globalAlpha = 0.5
x:fillRect((LT(bx, 0) and ((bx + bw) - 2) or bx), (430 - bh), 2, bh)
x.globalAlpha = 1
do
local yy
yy = ((430 - bh) + 24)
while true do
if not LT(yy, 390) then break end
do
do
local q
q = 14
while true do
if not LT(q, (bw - 24)) then break end
do
x.fillStyle = ((LT(0, bx) and (MOD(((yy * 7) + (q * 3)), 11) < 3)) and "#ffe9b0" or "#46657e")
x:fillRect((bx + q), yy, 18, 24)
end
q = (q + 34)
end
end
end
yy = (yy + 40)
end
end
end
end
end
x:save()
nx = (vw - 62)
ny = 150
x.fillStyle = "#138a70"
x:fillRect((nx - 12), (ny - 38), 52, 130)
x.fillStyle = "#fffdf0"
x.font = "34px \"Black Han Sans\", sans-serif"
x.textAlign = "center"
forEach(ARR({[0] = "편", "의", ("점")}, 3), function(q, i)
return x:fillText(q, (nx + 14), (ny + (i * 38)))
end)
x.strokeStyle = "#7fe0c4"
x.lineWidth = 3
x:strokeRect((nx - 10), (ny - 36), 48, 126)
x:restore()
end
end)
c:setTransform(1, 0, 0, 1, 0, 0)
c:drawImage(_M.kb, 0, 0)
c:setTransform(d, 0, 0, d, 0, 0)
_M.ash(c, w_, h, 0.34)
do
local _t704
if (id == "all") then
_t704 = nil
else
_t704 = OBJ({ph = 0, run = 0, t = t, wep = _M.D.MELEE[_M.D.CHARS[id].weapon].look}, _K[17])
end
o = _t704
end
if (id == "all") then
forEach(ARR({[0] = ARR({[0] = "hajun", (0.54)}, 2), ARR({[0] = "taesik", (0.72)}, 2), (ARR({[0] = "soyul", (0.88)}, 2))}, 3), function(_t705)
local q, x
q = _t705[0]
x = _t705[1]
return _M.V.hero(c, q, (w_ * x), (gy + 6), (hs * 0.92), t, nil, _M.V.kit(q))
end)
else
c:save()
c:translate(hx, (gy + 6))
c:scale(hs, hs)
c:save()
c:scale(1, (-0.5))
c.globalAlpha = 0.28
_M.ink(c, ((hs * d) * 0.4), id, o)
c:restore()
_M.ink(c, (hs * d), id, o, OBJ({r = 1.5, rim = "#fff2cc", rx = 1.6, sh = "rgba(46,30,90,.42)", sh0 = "rgba(60,14,50,.12)"}, _K[140]))
c:restore()
end
do
local i
i = 0
while true do
if not LT(i, 22) then break end
do
local a, b, y, z
a = Mabs(MOD((Msin((i * 91.7)) * 43758.5), 1))
b = Mabs(MOD((Msin((i * 47.3)) * 23421.6), 1))
y = MOD((((b * h) * 2) + (t * (12 + (a * 18)))), h)
if LT(y, 0) then
y = (y + h)
end
c.globalAlpha = (0.25 + (0.6 * Mabs(Msin(((t * (1 + (a * 3))) + i)))))
c.fillStyle = (TN(MOD(i, 3)) and "#e09a3a" or "#a8b84a")
z = (2 + a)
c:fillRect(MOD(((((a * w_) * 1.7) + (t * 11)) + (Msin((t + i)) * 12)), w_), y, z, z)
end
i = i + 1
end
end
c.globalAlpha = 1
c.globalCompositeOperation = "source-over"
end
_M.V.lowfx = function(v)
if (v ~= nil) then
_M.K2.low = (not (not T(v)))
_M.V.pin = true
end
do
return (not (not T(_M.K2.low)))
end
end
_M.V.W = _M.weapon
_M.V.H = _M.hero
_M.V.F = _M.fight
_M.V.weaponIcon = function(canvas, look, fit)
_M.V.deco = (T(fit) and OBJ({melee = fit, gun = fit}, _K[47]) or nil)
_M.V.icon0(canvas, look)
_M.V.deco = nil
end
_M.V.icon0 = function(canvas, look)
local d, w_, c, gun
d = 2
w_ = 44
canvas.width = (w_ * d)
canvas.height = (w_ * d)
c = canvas:getContext("2d")
c:scale(d, d)
gun = (not (not T(_M.D.GUN[look])))
if gun then
local gx, gy, gs, ga
do
local _t706 = (OBJ({pistol = ARR({[0] = 9, 21, (1.6)}, 3), glock = ARR({[0] = 10, 21, (1.6)}, 3), deagle = ARR({[0] = 9, 21, (1.35)}, 3), shotgun = ARR({[0] = 16, 27, (0.72)}, 3), crossbow = ARR({[0] = 16, 25, (0.8)}, 3), nailgun = ARR({[0] = 10, 26, (1.3)}, 3), mp5 = ARR({[0] = 17, 24, (0.82)}, 3), k1a = ARR({[0] = 17, 24, (0.78)}, 3), k2 = ARR({[0] = 16, 25, (0.68)}, 3), m4 = ARR({[0] = 16, 26, (0.72)}, 3), ak47 = ARR({[0] = 16, 25, (0.68)}, 3), benelli = ARR({[0] = 16, 26, (0.72)}, 3), k14 = ARR({[0] = 17, 27, (0.58)}, 3), k3 = ARR({[0] = 15, 26, (0.6)}, 3), m79 = ARR({[0] = 18, 26, (0.9)}, 3)}, _K[141]))[look]
gx = _t706[0]
gy = _t706[1]
gs = _t706[2]
end
c:translate(gx, gy)
c:scale(gs, gs)
ga = ((math.pi / 2) - 0.2)
c.shadowColor = "#fff3d6"
do
local _t707, _t708 = ITER(ARR({[0] = ARR({[0] = (-3), (0)}, 2), ARR({[0] = 3, (0)}, 2), ARR({[0] = 0, ((-3))}, 2), (ARR({[0] = 0, (3)}, 2))}, 4)), 0
while _t708 < _t707.n do
local x, y
local _t709 = _t707[_t708]
x = _t709[0]
y = _t709[1]
_t708 = _t708 + 1
do
c.shadowOffsetX = x
c.shadowOffsetY = y
_M.weapon(c, look, 0, 0, ga)
end
end
end
c.shadowColor = "transparent"
_M.weapon(c, look, 0, 0, ga)
do return end
end
do
local k
k = ((look == "knife") and 1.25 or ((look == "machete") and 1.05 or 0.92))
c:translate(13, 33)
c:scale(k, k)
_M.weapon(c, look, 0, 0, 0.75)
end
end
_M.V.jobStage = function(canvas, char, jobs, t)
local w_, h, d, c, J, M, tw, gl, tot, u, i, S_, q, last, s, slip, hit, f
w_ = OR(canvas.clientWidth, 300)
h = OR(canvas.clientHeight, 160)
d = Mmin(2, OR(root.devicePixelRatio, 1))
if (canvas.width ~= Mround((w_ * d))) then
canvas.width = Mround((w_ * d))
canvas.height = Mround((h * d))
end
c = canvas:getContext("2d")
J = _M.D.JOBS[jobs[(LEN(jobs) - 1)]]
M = _M.D.MOVES[_M.D.JOBS[jobs[0]].move]
do
local _t710 = jobs[1]
if T(_t710) then
_t710 = _M.D.JOBS[jobs[1]].twist
end
tw = _t710
end
c:setTransform(d, 0, 0, d, 0, 0)
c.fillStyle = "#0d0815"
c:fillRect(0, 0, w_, h)
gl = c:createRadialGradient((w_ * 0.42), (h * 0.55), 4, (w_ * 0.42), (h * 0.55), (w_ * 0.55))
gl:addColorStop(0, (S(J.color) .. "66"))
gl:addColorStop(1, (S(J.color) .. "00"))
c.fillStyle = gl
c:fillRect(0, 0, w_, h)
c.fillStyle = "rgba(255,255,255,.12)"
c:fillRect(0, (h * 0.9), w_, 2)
tot = (reduce(M.steps, function(a, s)
return (a + (s.t * 1.45))
end, 0) + 0.55)
u = MOD(t, tot)
i = 0
while true do
if not (LT(i, LEN(M.steps)) and LT((M.steps[i].t * 1.45), u)) then break end
do
do
local _t712 = M.steps
local _t711 = i
i = _t711 + 1
u = (u - (_t712[_t711].t * 1.45))
end
end
end
S_ = M.steps[i]
q = (T(S_) and (u / (S_.t * 1.45)) or 1)
last = M.steps[(LEN(M.steps) - 1)]
s = (h / 120)
slip = ((T(J) and T(M.steps[2].pass)) and ((T(S_) and T(S_.fin)) and (Mmin(1, (q / 0.56)) * 78) or ((not T(S_)) and 78 or 0)) or 0)
c:translate((w_ * 0.38), (h * 0.9))
c:scale(s, s)
c.fillStyle = "#2b2136"
hit = (((T(S_) and LT(0.36, q)) and LT(q, 0.6)) and 3 or 0)
c:beginPath()
c:arc((46 + hit), (-53), 9, 0, _M.TAU)
fill(c)
_M.rr(c, (37 + hit), (-45), 18, 27, 5)
fill(c)
c:fillRect((38 + hit), (-20), 6, 20)
c:fillRect((48 + hit), (-20), 6, 20)
if T(M.tox) then
c.fillStyle = "#b8f04a"
do
local k
k = 0
while true do
if not LE(k, Mmin(2, i)) then break end
do
c:beginPath()
c:arc((38 + (k * 9)), (-72), 3.4, 0, _M.TAU)
fill(c)
end
k = k + 1
end
end
end
c:save()
c:translate(slip, 0)
if ((not T(S_)) and T(slip)) then
c:scale((-1), 1)
end
do
local _t717 = c
local _t718 = (s * d)
local _t719 = char
local _t714 = t
local _t715 = _M.D.MELEE[_M.D.CHARS[char].weapon].look
local _t716 = _M.D.JOBS[jobs[0]].color
local _t713 = jobs[1]
if T(_t713) then
_t713 = J.color
end
_M.ink(_t717, _t718, _t719, OBJ({ph = 0, run = 0, t = _t714, wep = _t715, job = _t716, job2 = _t713, atk = (T(S_) and OBJ({c = S_.pose, q = q}, _K[10]) or nil)}, _K[142]), OBJ({rim = J.color}, _K[143]))
end
c:restore()
f = (T(S_) and ((q - 0.2) / 0.55) or (-1))
if (LE(0, f) and LT(f, 1)) then
c:save()
c:translate((10 + (T(slip) and 26 or 0)), (-34))
do
local _t722 = c
local _t720 = _M.D.JOBS[jobs[0]].tier
if T(_t720) then
_t720 = jobs[0]
end
local _t723 = _t720
local _t724 = (i + 1)
local _t725 = S_.fin
local _t726 = f
local _t721
if T(S_.fin) then
_t721 = OR(S_.rng, 1.15)
else
_t721 = 1
end
_M.moveFx(_t722, _t723, _t724, _t725, _t726, (50 * _t721), nil)
end
c:restore()
if ((T(S_.fin) and T(M.blast)) and LT(0.4, f)) then
local z
z = ((f - 0.4) / 0.6)
c.fillStyle = ("rgba(255,170,70," .. S(((1 - z) * 0.7)) .. ")")
c:beginPath()
c:arc(46, (-30), (12 + (34 * Msqrt(z))), 0, _M.TAU)
fill(c)
end
end
if T(tw) then
local k
k = ((T(S_) and T(S_.fin)) and ((q - 0.45) / 0.9) or ((not T(S_)) and (0.61 + ((u / 0.55) * 0.4)) or (-1)))
do
local _t727
if (tw.id == "accel") then
_t727 = S_
else
_t727 = (LT(0, k) and LT(k, 1))
end
if T(_t727) then
c:save()
c:translate(0, (-34))
_M.twistFx(c, tw.id, Mmax(0, Mmin(1, k)), (50 * OR(last.rng, 1.15)), t)
c:restore()
end
end
end
end
_M.V.ending = function(canvas, char, t)
local w_, h, d, c, L, sky, R, cx, ty, on, tw, bw, s, br, up
w_ = canvas.clientWidth
h = canvas.clientHeight
d = Mmin(2, OR(root.devicePixelRatio, 1))
if ((canvas.width ~= Mround((w_ * d))) or (canvas.height ~= Mround((h * d)))) then
canvas.width = Mround((w_ * d))
canvas.height = Mround((h * d))
end
c = canvas:getContext("2d")
L = _M.D.CHARS[char].look
c:setTransform(d, 0, 0, d, 0, 0)
sky = c:createLinearGradient(0, 0, 0, h)
sky:addColorStop(0, "#0b1030")
sky:addColorStop(0.55, "#33305e")
sky:addColorStop(0.85, "#c06a62")
sky:addColorStop(1, "#f2b070")
c.fillStyle = sky
c:fillRect(0, 0, w_, h)
R = _M.E.rng(41)
c.fillStyle = "#fff"
do
local i
i = 0
while true do
if not LT(i, 46) then break end
do
c.globalAlpha = (0.25 + (0.5 * R()))
c:fillRect((R() * w_), ((R() * h) * 0.45), 1.6, 1.6)
end
i = i + 1
end
end
c.globalAlpha = 1
cx = (w_ * 0.5)
ty = (h * 0.46)
on = Mmax(0, (t - 2.2))
do
local k
k = 0
while true do
if not LT(k, 5) then break end
do
local q
q = MOD(((on * 0.42) - (k * 0.5)), 2.5)
if ((on > 0) and (q > 0)) then
c.strokeStyle = ("rgba(63,224,184," .. S(Mmax(0, (0.75 - (q * 0.34)))) .. ")")
c.lineWidth = 3
c:beginPath()
c:arc(cx, (ty - 78), ((q * Mmax(w_, h)) * 0.36), 0, _M.TAU)
c:stroke()
end
end
k = k + 1
end
end
do
local l
l = 0
while true do
if not LT(l, 2) then break end
do
local x
x = (-20)
while true do
if not LT(x, (w_ + 20)) then break end
do
local bw, bh, y
bw = (34 + (R() * 48))
bh = ((h * (T(l) and 0.16 or 0.27)) + ((R() * h) * 0.13))
y = (h - bh)
c.fillStyle = (T(l) and "#150d22" or "#271a3a")
c:fillRect(x, y, (bw + 1), bh)
do
local yy
yy = (y + 10)
while true do
if not LT(yy, (h - 6)) then break end
do
do
local xx
xx = (x + 7)
while true do
if not LT(xx, ((x + bw) - 8)) then break end
do
local z, D2, at
z = R()
D2 = (Mhypot((xx - cx), (yy - ty)) / Mmax(w_, h))
at = ((2.6 + (D2 * 8)) + (z * 2.4))
if (LT(z, 0.55) and LT(at, t)) then
c.globalAlpha = Mmin(1, ((t - at) * 3))
c.fillStyle = (LT(z, 0.12) and "#fff3c4" or "#ffcf6a")
c:fillRect(xx, yy, 6, 8)
c.globalAlpha = 1
end
end
xx = (xx + 12)
end
end
end
yy = (yy + 15)
end
end
x = (x + bw)
end
end
end
l = l + 1
end
end
c.strokeStyle = "#0c0716"
c.lineWidth = 6
tw = 30
bw = 86
c:beginPath()
c:moveTo((cx - tw), ty)
c:lineTo((cx - bw), h)
c:moveTo((cx + tw), ty)
c:lineTo((cx + bw), h)
c:stroke()
c.lineWidth = 3
do
local y, i
y = ty
i = 0
while true do
if not LT(y, h) then break end
do
local a, b
a = (tw + (((bw - tw) * (y - ty)) / (h - ty)))
b = (tw + (((bw - tw) * ((y + 42) - ty)) / (h - ty)))
c:beginPath()
c:moveTo((cx - a), y)
c:lineTo((cx + b), (y + 42))
c:moveTo((cx + a), y)
c:lineTo((cx - b), (y + 42))
c:stroke()
end
y = (y + 42)
i = i + 1
end
end
c.fillStyle = "#0c0716"
c:fillRect((cx - 58), (ty - 4), 116, 9)
c:fillRect((cx + 34), (ty - 92), 4, 90)
c.fillStyle = ((Msin((t * 4)) > 0) and "#ff4a3a" or "#5a1a1a")
c:beginPath()
c:arc((cx + 36), (ty - 95), 5, 0, _M.TAU)
fill(c)
c:save()
c:translate((cx - 6), (ty - 4))
s = Mmin(1.35, (h / 560))
c:scale(s, s)
br = (Msin((t * 1.6)) * 0.7)
c.fillStyle = L.pants
c:fillRect((-9), (-30), 8, 30)
c:fillRect(2, (-30), 8, 30)
c.fillStyle = "#120b1a"
c:fillRect((-11), (-4), 11, 5)
c:fillRect(1, (-4), 11, 5)
c.fillStyle = L.coat
_M.rr(c, (-13), ((-58) + br), 26, 32, 6)
fill(c)
c.strokeStyle = L.coat
c.lineWidth = 7
c.lineCap = "round"
c:beginPath()
c:moveTo((-11), ((-52) + br))
c:lineTo((-17), (-34))
c:stroke()
c:beginPath()
c:moveTo(11, ((-52) + br))
up = Mmin(1, Mmax(0, (t - 0.8)))
c:lineTo(17, ((-44) - (up * 4)))
c:lineTo(12, ((-38) - (up * 26)))
c:stroke()
c.fillStyle = _M.shade(L.coat2, (-0.15))
_M.rr(c, (-10), ((-55) + br), 20, 25, 5)
fill(c)
c.fillStyle = _M.shade(L.coat2, 0.2)
c:fillRect((-7), ((-45) + br), 14, 3)
c.fillStyle = L.hair
c:beginPath()
c:arc(0, ((-68) + br), 9.5, 0, _M.TAU)
fill(c)
if (L.extra == "cap") then
c.fillStyle = L.coat2
c:beginPath()
c:arc(0, ((-70) + br), 10, math.pi, 0)
fill(c)
end
if (L.extra == "helmet") then
c.fillStyle = "#ffd23c"
c:beginPath()
c:arc(0, ((-70) + br), 11, math.pi, 0)
fill(c)
c:fillRect((-13), ((-71) + br), 26, 3)
end
if (L.extra == "pony") then
c:beginPath()
c:ellipse((Msin((t * 1.5)) * 2), ((-55) + br), 4, 12, 0, 0, _M.TAU)
fill(c)
end
c.fillStyle = "#1b1426"
c:fillRect(8, ((-76) + br), 7, 13)
c:fillRect(13, ((-90) + br), 1.8, 16)
c:restore()
end
_M.V.ending2 = function(canvas, char, t)
local w_, h, d, c, k, gy, B, sk, sy, R, go2, e2, ks, run2, S0, cf
w_ = canvas.clientWidth
h = canvas.clientHeight
d = Mmin(2, OR(root.devicePixelRatio, 1))
if ((canvas.width ~= Mround((w_ * d))) or (canvas.height ~= Mround((h * d)))) then
canvas.width = Mround((w_ * d))
canvas.height = Mround((h * d))
end
c = canvas:getContext("2d")
k = Mmin(1, (t / 7))
gy = (h * 0.74)
B = function(x, y, a, b, q)
c.fillStyle = q
c:fillRect(x, y, a, b)
end
c:setTransform(d, 0, 0, d, 0, 0)
sk = c:createLinearGradient(0, 0, 0, h)
sk:addColorStop(0, _M.hexMix("#1a2040", "#6aa4cc", k))
sk:addColorStop(0.45, _M.hexMix("#4a3a60", "#f0c8a0", k))
sk:addColorStop(0.75, _M.hexMix("#a05a5a", "#fff0c8", k))
c.fillStyle = sk
c:fillRect(0, 0, w_, h)
sy = ((gy - 20) - ((k * h) * 0.3))
c.globalCompositeOperation = "lighter"
c.globalAlpha = 0.8
c:drawImage(_M.K2.glow("#ffd890"), ((w_ / 2) - 210), (sy - 210), 420, 420)
c.globalAlpha = 1
c.globalCompositeOperation = "source-over"
c.fillStyle = "#fffbe2"
c:beginPath()
c:arc((w_ / 2), sy, 26, 0, _M.TAU)
fill(c)
R = _M.E.rng(17)
do
local x
x = (-10)
while true do
if not LT(x, w_) then break end
do
local bw, mid
bw = (24 + (R() * 40))
mid = (Mabs(((x + (bw / 2)) - (w_ / 2))) < (w_ * 0.17))
if (not mid) then
B(x, ((gy - 40) - ((R() * h) * 0.16)), (bw + 1), h, _M.hexMix("#2a2440", "#8a9ab0", k))
end
x = (x + bw)
end
end
end
B(0, (gy + 8), w_, h, _M.hexMix("#2a3454", "#5a94ac", k))
do
local i
i = 0
while true do
if not LT(i, 40) then break end
do
c.fillStyle = ("rgba(255,236,190," .. S((0.25 + (0.3 * k))) .. ")")
c:fillRect((MOD(((i * 97) + (t * 6)), (w_ + 60)) - 30), ((gy + 20) + MOD((i * 29), Mmax(1, ((h - gy) - 20)))), (14 + (MOD(i, 4) * 9)), 1.6)
end
i = i + 1
end
end
do
local _t728, _t729 = ITER(ARR({[0] = (w_ * 0.2), ((w_ * 0.8))}, 2)), 0
while _t729 < _t728.n do
local X
X = _t728[_t729]
_t729 = _t729 + 1
do
B((X - 13), (h * 0.12), 9, (gy - (h * 0.12)), "#8a4430")
B((X + 4), (h * 0.12), 9, (gy - (h * 0.12)), "#a8543a")
do
local y
y = (h * 0.16)
while true do
if not LT(y, gy) then break end
do
B((X - 13), y, 26, 6, "#a8543a")
end
y = (y + 44)
end
end
B((X - 6), gy, 12, h, "#6a3a2c")
end
end
end
c.strokeStyle = "#3a2a30"
c.lineWidth = 3
c:beginPath()
c:moveTo((w_ * 0.2), (h * 0.13))
c:quadraticCurveTo((w_ / 2), (gy + 6), (w_ * 0.8), (h * 0.13))
c:moveTo(0, (gy - 30))
c:quadraticCurveTo((w_ * 0.1), (gy - 40), (w_ * 0.2), (h * 0.13))
c:moveTo(w_, (gy - 30))
c:quadraticCurveTo((w_ * 0.9), (gy - 40), (w_ * 0.8), (h * 0.13))
c:stroke()
c.lineWidth = 1.2
do
local x
x = (w_ * 0.24)
while true do
if not LT(x, (w_ * 0.78)) then break end
do
local q, y
q = ((x - (w_ * 0.2)) / (w_ * 0.6))
y = ((((((1 - q) * (1 - q)) * h) * 0.13) + (((2 * q) * (1 - q)) * (gy + 6))) + (((q * q) * h) * 0.13))
c:beginPath()
c:moveTo(x, y)
c:lineTo(x, gy)
c:stroke()
end
x = (x + 22)
end
end
B(0, gy, w_, 11, "#4a3a3a")
B(0, gy, w_, 3, "#d8b088")
do
local x
x = 0
while true do
if not LT(x, w_) then break end
do
B(x, (gy + 11), 14, 5, "#3a2c2e")
end
x = (x + 30)
end
end
go2 = Mmin(1, (t / 6))
e2 = ((go2 * go2) * (3 - (2 * go2)))
ks = concat(filter(Object_keys(_M.D.CHARS), function(q)
return (q ~= char)
end), char)
run2 = ((go2 < 1) and 1 or 0)
S0 = Mmin(1.05, (h / 380))
forEach(ks, function(q, i)
local X
X = (((-40) + ((((w_ * 0.44) - ((2 - i) * 40)) + 40) * e2)) - (((1 - e2) * (2 - i)) * 20))
_M.V.hero(c, q, X, gy, S0, (t + i), OBJ({ph = (X * 0.06), run = (run2 * 0.7), wep = "none", ready = 0}, _K[133]), _M.V.kit(q))
end)
cf = ARR({[0] = "#5a7a8a", "#a86a4a", "#6a7a4a", "#8a5a6a", "#c8a05a", ("#4a5a7a")}, 6)
do
local i
i = 0
while true do
if not LT(i, 16) then break end
repeat
do
local kid, X, z, bob, wave, st
kid = (MOD(i, 4) == 1)
X = (((w_ + 40) - ((((w_ * 0.47) - (i * 21)) + 40) * e2)) + (((1 - e2) * i) * 6))
z = (S0 * (kid and 0.62 or (0.92 + (MOD(i, 3) * 0.05))))
bob = (T(run2) and (Mabs(Msin(((t * 6) + i))) * 2) or 0)
wave = (((go2 >= 1) and (MOD(i, 3) == 0)) and (Msin(((t * 7) + i)) * 0.4) or 0)
if LT((w_ + 40), X) then
do break end
end
c:save()
c:translate(X, (gy - bob))
c:scale((-z), z)
c.fillStyle = "#2a2430"
st = (T(run2) and (Msin(((t * 6) + i)) * 5) or 0)
c:fillRect(((-6) + st), (-24), 5, 24)
c:fillRect((1 - st), (-24), 5, 24)
c.fillStyle = _M.shade(cf[MOD(i, 6)], (-0.12))
_M.rr(c, (-9), (-52), 18, 31, 5)
fill(c)
c.fillStyle = cf[MOD(i, 6)]
_M.rr(c, (-5), (-52), 14, 29, 5)
fill(c)
c.strokeStyle = cf[MOD(i, 6)]
c.lineWidth = 5
c.lineCap = "round"
c:beginPath()
c:moveTo(5, (-46))
if T(wave) then
c:lineTo((12 + (wave * 8)), (-64))
else
c:lineTo(9, (-30))
end
c:stroke()
_M.orb(c, "#e0b898", 1, (-60), 7.4)
c.fillStyle = (ARR({[0] = "#2a2024", "#5a3a28", "#8a8a88", ("#1a1a20")}, 4))[MOD(i, 4)]
c:beginPath()
c:arc((-0.5), (-62), 7.8, (math.pi * 0.9), (math.pi * 2.05))
fill(c)
c:restore()
end
until true
i = i + 1
end
end
if LT(6, t) then
do
local i
i = 0
while true do
if not LT(i, 30) then break end
do
local q
q = MOD((((t - 6) * 0.12) + (i * 0.137)), 1)
c.fillStyle = (ARR({[0] = "#ffd86a", "#ff9a6a", "#8fe0d0", ("#fff")}, 4))[MOD(i, 4)]
c.globalAlpha = (Mmin(1, ((t - 6) * 0.6)) * (1 - q))
c:fillRect(MOD(((i * 83) + (Msin((t + i)) * 22)), w_), (q * gy), 4, 4)
end
i = i + 1
end
end
end
c.globalAlpha = 1
end
_M.V.map = function(canvas, r)
local w_, h, d, c, all, vis, C, r0, Rn, pw, ph, ox, oy, bw, bh, X, Y, t, goal
w_ = canvas.clientWidth
h = canvas.clientHeight
d = Mmin(2, OR(root.devicePixelRatio, 1))
if (not T(w_)) then
do return end
end
if ((canvas.width ~= Mround((w_ * d))) or (canvas.height ~= Mround((h * d)))) then
canvas.width = Mround((w_ * d))
canvas.height = Mround((h * d))
end
c = canvas:getContext("2d")
c:setTransform(d, 0, 0, d, 0, 0)
c:clearRect(0, 0, w_, h)
c.fillStyle = "rgba(5,3,8,.72)"
c:fillRect(0, 0, w_, h)
all = (not (not T(r.p.tree.l3)))
vis = filter(r.rooms, function(q)
local _t730 = (all or r:known(q.id))
if not T(_t730) then
_t730 = (q.kind == "boss")
end
local _t731 = _t730
if not T(_t731) then
_t731 = (q.kind == "exit")
end
return _t731
end)
C = (MmaxV(UNPACK(map(r.rooms, function(q)
return q.c
end))) + 1)
r0 = MminV(UNPACK(map(r.rooms, function(q)
return q.r
end)))
Rn = ((MmaxV(UNPACK(map(r.rooms, function(q)
return q.r
end))) - r0) + 1)
pw = Mmin(30, ((w_ - 8) / C))
ph = Mmin(17, ((h - 6) / Rn))
ox = ((w_ - (pw * C)) / 2)
oy = ((h - (ph * Rn)) / 2)
bw = (pw - 6)
bh = (ph - 5)
X = function(q)
return ((ox + (q.c * pw)) + 3)
end
Y = function(q)
return ((oy + ((q.r - r0) * ph)) + 2.5)
end
t = (G_performance.now() / 1000)
c.lineWidth = 2
do
local _t732, _t733 = ITER(r.links), 0
while _t733 < _t732.n do
local l
l = _t732[_t733]
_t733 = _t733 + 1
repeat
do
local a, b
a = r.rooms[l.a]
b = r.rooms[l.b]
if (((T(l.hid) and (not all)) or (not includes(vis, a))) or (not includes(vis, b))) then
do break end
end
c.strokeStyle = ((T(a.visited) or T(b.visited)) and "#9b8fb0" or "#4a4258")
c:beginPath()
c:moveTo((X(a) + (bw / 2)), (Y(a) + (bh / 2)))
c:lineTo((X(b) + (bw / 2)), (Y(b) + (bh / 2)))
c:stroke()
end
until true
end
end
do
local _t734
if (T(r.order) and (not T(r.order.done))) then
_t734 = concat(map(filter(r.order.pts, function(a)
return (not T(a.done))
end), function(a)
return a.room
end), ((T(r.order.foe) and (not T(r.order.foe.dead))) and ARR({[0] = r.order.foe.room}, 1) or ARR({}, 0)))
else
_t734 = ARR({}, 0)
end
goal = _t734
end
do
local _t735, _t736 = ITER(vis), 0
while _t736 < _t735.n do
local q
q = _t735[_t736]
_t736 = _t736 + 1
do
local me, x, y, col
me = (q == r.room)
x = X(q)
y = Y(q)
col = ((q.kind == "boss") and "#ff4b36" or (((q.kind == "exit") or (q.kind == "start")) and "#39e08c" or ((q.kind == "secret") and "#ffcf4a" or "#d8cde0")))
c.fillStyle = "#0a0710"
c:fillRect((x - 1), (y - 1), (bw + 2), (bh + 2))
if me then
local px
c.fillStyle = (T(r.room.hot) and "#ff6a4a" or "#35f0c2")
c:fillRect((x - 1.5), (y - 1.5), (bw + 3), (bh + 3))
c.fillStyle = "#08130e"
px = ((x + 2) + ((bw - 4) * Mmax(0, Mmin(1, (r.pl.x / r.len)))))
c:fillRect((px - 1.8), (y + 1.5), 3.6, (bh - 3))
else
if T(q.visited) then
local n
c.fillStyle = col
c.globalAlpha = 0.85
c:fillRect(x, y, bw, bh)
c.globalAlpha = 1
n = some(q.conts, function(a)
return ((not T(a.done)) and (not T(a.hid)))
end)
if T(n) then
c.fillStyle = "#c0561a"
c:fillRect(((x + (bw / 2)) - 2), ((y + (bh / 2)) - 2), 4, 4)
end
else
c.strokeStyle = col
c.globalAlpha = 0.75
c.lineWidth = 1.5
c:strokeRect((x + 0.75), (y + 0.75), (bw - 1.5), (bh - 1.5))
c.globalAlpha = 1
if T(q.goods) then
forEach(q.goods, function(m, i)
c.fillStyle = _M.D.MATS[m].color
c:fillRect((((x + (bw / 2)) - 5) + (i * 6)), ((y + (bh / 2)) - 2), 4, 4)
end)
end
end
end
if includes(goal, q.id) then
local k
c.strokeStyle = "#ffcf4a"
c.lineWidth = 2
k = (2 + Msin((t * 5)))
c:strokeRect((x - k), (y - k), (bw + (k * 2)), (bh + (k * 2)))
end
end
end
end
end
root.GV = _M.V
return _M
