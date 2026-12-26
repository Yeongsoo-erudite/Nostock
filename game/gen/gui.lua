-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"face"}),
KEYS({"c", "sz"}),
KEYS({"head", "text"}),
KEYS({"sk", "fd"}),
KEYS({"c", "dot"}),
KEYS({"c", "ed"}),
KEYS({"gun", "blade", "blunt"}),
KEYS({"c", "off"}),
KEYS({"c"}),
KEYS({"off"}),
KEYS({"c", "k"}),
KEYS({"c", "sub", "stc"}),
KEYS({"pick"}),
KEYS({"t"}),
KEYS({"fist", "swift", "eye", "skull", "heart", "shield", "boot", "lung", "box", "clover", "bag", "drop", "moon", "swap", "fire", "bolt", "bomb", "gun", "clock", "phantomist", "racer", "tinker", "dealer", "surgeon", "savior", "plaguedoc", "immune", "castle", "jailer", "razer", "pyro", "arc"}),
KEYS({"fist", "swift", "eye", "skull", "heart", "shield", "boot", "lung", "box", "clover", "bag", "drop", "moon", "swap", "fire", "bolt", "bomb", "gun", "clock", "arc"}),
KEYS({"rush", "patch", "smash"}),
KEYS({"runner", "scav", "medic", "toxic", "guard", "blaster"}),
KEYS({"fanfire", "pillars", "wisps", "snipe", "bullethell", "sanct", "judgment", "toss", "guardian"}),
KEYS({"head", "armor", "hands", "legs", "feet", "charm", "melee", "gun"}),
KEYS({"spd", "sneak", "crit", "luck", "bag", "search", "hpPct", "leech", "aspd", "cdr", "atk", "armor", "boom", "cdmg", "shock", "gun", "reach", "burn", "skl"}),
KEYS({"atk", "jump", "dodge", "heal", "bomb", "gun"}),
KEYS({"runner", "scav", "medic", "toxic", "guard", "blaster", "gunner", "oath", "goblin", "sniper", "tempest", "paladin", "judge", "wrestler", "shaman"}),
KEYS({"x", "y", "w", "h", "fn", "id", "c"}),
KEYS({"x", "y", "w", "h", "c"}),
KEYS({"v", "max"}),
KEYS({"x", "y", "w", "h"}),
KEYS({"x", "y", "w", "h", "q"}),
KEYS({"draw", "at"}),
KEYS({"solid"}),
KEYS({"gear", "tree", "dex", "fac"}),
KEYS({"cloth"}),
KEYS({"deep"}),
KEYS({"go", "gear", "tree", "dex", "fac", "craft", "me"}),
KEYS({"off", "c"}),
KEYS({"wep", "job", "job2"}),
KEYS({"look"}),
KEYS({"c", "sub", "sz"}),
KEYS({"rar"}),
KEYS({"echo", "guard", "haste", "drain", "chain", "refund", "burn"}),
KEYS({"sword", "might", "aim", "live", "shade", "element", "loot"}),
KEYS({"atk", "aspd", "crit", "cdmg", "hp", "armor", "spd", "streg", "stam", "search", "sxp", "luck", "bag", "leech", "hush", "sneak", "counter", "burn", "shock", "cdr", "skl", "fin"}),
KEYS({"ward", "cut", "charge", "focus", "boom"}),
KEYS({"c", "sz", "off"}),
KEYS({"order", "up"}),
KEYS({"off", "c", "sub"}),
KEYS({"off", "sub", "sz"}),
KEYS({"mx", "down", "held", "press"}),
KEYS({"a", "b", "cls"}),
KEYS({"s", "c"}),
KEYS({"s", "c", "t"}),
KEYS({"mx", "down", "jumpHeld", "gun", "atk", "jump", "dodge", "q", "e", "r", "use", "heal", "bomb", "swap"}),
KEYS({"s", "t"}),
KEYS({"name", "t"}),
KEYS({"t", "f"}),
KEYS({"g", "t"}),
KEYS({"note", "room", "wound", "ambush", "clear", "secret", "saved", "wind2", "steps", "chaser", "worn", "deny", "mastery", "sklv", "dex", "alert", "ult", "hit", "hurt", "order", "broken", "wire", "armory", "boss", "dusk", "night", "swap", "tired", "bossDown", "gear", "full", "dry", "sealed", "over"}),
KEYS({"a", "b", "bad"}),
KEYS({"g"}),
KEYS({"a", "b"}),
KEYS({"esc"}),
KEYS({"solid", "kit", "esc"}),
KEYS({"off", "sub"}),
KEYS({"atk", "dodge", "jump", "q", "e", "r", "bomb", "gun", "heal", "use"}),
KEYS({"q", "e", "r", "gun", "heal", "bomb"}),
KEYS({"ic", "cd", "c"}),
KEYS({"ic", "n", "off", "c"}),
KEYS({"ic", "c"}),
KEYS({"t", "c"}),
KEYS({"k", "x", "y", "r"}),
KEYS({"face", "look"}),
KEYS({"ed"}),
KEYS({"ic", "tc", "dot"}),
KEYS({"space", "w", "up", "j", "z", "k", "x", "lshift", "l", "c", "u", 1, "i", 2, "o", 3, "e", "q", "f", "r"}),
KEYS({"left", "a", "right", "d", "down", "s"}),
KEYS({"id", "x", "y", "mv"}),
KEYS({"id", "x", "y", "kx", "ky"}),
KEYS({"id", "x", "y", "mv", "q", "v0"}),
KEYS({1, 2, 3}),
KEYS({"run", "P", "S", "modal", "scene", "hits", "regs", "tab", "inp", "E", "D", "W", "H", "scr", "go", "home", "win", "result", "growth", "kit", "pause", "crate", "orders", "event", "setTab", "setSub", "setGs", "setCat", "setP", "closeM", "radio", "title", "touch"}),
KEYS({"init", "resize", "frame", "game", "ui", "down", "move", "up", "wheel", "key", "blur", "quit", "back", "dbg"})
}
_M.drawTitle = function()
local c, s, x, y
_M.pic((("key" .. S(_M.sel)) .. S(_M.W)), 0, 0, _M.W, _M.H, function(c)
return _M.V.key(c, _M.sel, _M.clock)
end, true)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
_M.R(0, 0, (_M.W * (0.47 - (i * 0.02))), _M.H, "rgba(18,14,34,.13)")
end
i = i + 1
end
end
_M.tx("멸망", 22, 12, 60, "#fff", "left", "#c51f1a")
_M.tx("41일째", 22, 78, 36, "#ffcf4a", "left", "#3a1420")
_M.pa("무전기 부품 다섯 개.\n도시에 살아 있다고 말하자.", 24, 124, 260, 12, "#fff", "left")
c = _M.D.CHARS[_M.sel]
s = _M.load()
x = 20
do
local _t1 = Object_keys(_M.D.CHARS)
for _t2 = 0, _t1.n - 1 do
local k = _t1[_t2]
do
local C, on, p
C = _M.D.CHARS[k]
on = (k == _M.sel)
p = _M.S_.slots[k]
_M.box(x, 160, 92, 58, (on and _M.CORAL or "rgba(12,8,18,.92)"), (on and "#ffd9c9" or "#4a4058"))
_M.pic(("mini" .. S(k)), (x + 1), 164, 34, 50, function(cc)
return _M.V.portrait(cc, k, OBJ({}, nil), OBJ({face = 1}, _K[1]))
end)
_M.tx(C.name, (x + 40), 166, 12, (on and _M.INK or _M.FG))
_M.tx((S(_M.D.CLASS[C.spec].name) .. " 전문"), (x + 40), 182, 10, (on and "#4d0d08" or _M.DIM))
_M.tx((T(p) and ("Lv " .. S(p.lv) .. " " .. S((p.day + 40)) .. "일") or "새로 시작"), (x + 40), 197, 10, (on and "#4d0d08" or (T(p) and _M.MINT or _M.DIM)))
_M.hit(x, 160, 92, 58, function()
_M.sel = k
_M.A.play("ui")
end)
x = (x + 97)
end
end
end
_M.box(20, 224, 286, 84, "rgba(12,8,18,.92)", "#4a4058")
y = _M.pa(("“" .. S(c.line) .. "”"), 28, 230, 270, 12, _M.FG)
y = _M.pa(c.trait, 28, (y + 1), 270, 10, "#ffb8a6")
_M.pa(join(map(c.jobs, function(j)
return _M.D.JOBS[j].name
end), " · "), 28, (y + 1), 270, 10, _M.DIM)
if T(s) then
_M.btn("이어서 하기", 20, 316, 196, 34, function()
return _M.cont()
end, OBJ({c = _M.CORAL, sz = 15}, _K[2]))
_M.btn("처음부터", 222, 316, 84, 34, function()
return _M.ask("처음부터 다시 할까?", (S(c.name) .. "의 기록만 지워진다. 다른 사람은 그대로다."), "지우고 다시", function()
_M.S_.slots[_M.sel] = nil
if (_M.S_.last == _M.sel) then
_M.S_.last = nil
end
root.STORE.wr(_M.E.KEY2, _M.E.dumpStore(_M.S_))
end)
end)
else
_M.btn("이 사람으로 시작", 20, 316, 286, 34, function()
_M.P = _M.E.startSlot(_M.S_, _M.sel)
_M.run = nil
_M.save()
_M.tab = "go"
_M.P.intro = true
_M.radio(OBJ({head = "도시가 멈춘 지 41일째", text = _M.D.INTRO[_M.P.char]}, _K[3]), function()
return _M.go_(0)
end)
end, OBJ({c = _M.CORAL, sz = 15}, _K[2]))
end
_M.btn((T(_M.A.mute) and "소리 켜기" or "소리 끄기"), (_M.W - 90), 8, 80, 26, function()
_M.A.toggle()
root.STORE.wr("mute", (T(_M.A.mute) and "1" or "0"))
end)
end
_M.drawHome = function()
local x, it, st
_M.R(0, 0, _M.W, _M.H, _M.INK)
_M.pic((("hk" .. S(_M.P.char)) .. S(_M.W)), 0, 0, _M.W, 90, function(c)
return _M.V.key(c, _M.P.char, 1.4)
end)
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
_M.R(0, (38 + (i * 6)), _M.W, 60, "rgba(10,8,16,.32)")
end
i = i + 1
end
end
_M.calcDots()
_M.R(0, 0, 70, _M.H, "#0d0a14")
_M.R(70, 0, 1, _M.H, "#2d2440")
forEach(_M.TABS, function(_t3, j)
local k, n, i
k = _t3[0]
n = _t3[1]
i = _t3[2]
local y, on
y = (4 + (j * 50))
on = (_M.tab == k)
if on then
_M.R(0, y, 70, 48, _M.PAN2)
_M.R(0, y, 3, 48, _M.CORAL)
end
_M.ic(i, 23, (y + 6), 24, (on and _M.CORAL or "#8f8499"))
_M.tx(n, 35, (y + 32), 12, (on and "#fff" or "#8f8499"), "center")
if T(_M.dots[k]) then
_M.box(48, (y + 5), 6, 6, _M.CORAL)
end
_M.hit(0, y, 70, 49, function()
_M.tab = k
_M.A.play("ui")
end)
end)
_M.tx((S((_M.P.day + 40)) .. "일째 은신처"), _M.CX(), 5, 15, "#fff", "left", "#c51f1a")
do
local _t5 = _M.D.CHARS[_M.P.char].name
local _t6 = _M.P.lv
local _t4
if TN(LEN(_M.P.jobs)) then
_t4 = _M.D.JOBS[_M.P.jobs[(LEN(_M.P.jobs) - 1)]].name
else
_t4 = _M.D.CHARS[_M.P.char].role
end
_M.tx((S(_t5) .. " · Lv " .. S(_t6) .. " " .. S(_t4) .. (T(_M.P.hungry) and " · 굶주림: 체력 -20%" or "") .. (T(_M.P.items.meal) and " · 든든함" or "")), (_M.CX() + 104), 8, 12, "#ffe9d2", "left", _M.INK)
end
x = _M.CX()
it = concat(map(Object_entries(_M.D.MATS), function(_t7)
local k, m
k = _t7[0]
m = _t7[1]
return ARR({[0] = _M.D.MICON[k], m.color, (OR(_M.P.mats[k], 0))}, 3)
end), ARR({[0] = ARR({[0] = _M.ICON.heart, "#ff6a62", (_M.P.items.bandage)}, 3), (ARR({[0] = _M.ICON.bomb, "#ffb052", (_M.P.items.molotov)}, 3))}, 2))
_M.box(x, 24, _M.CW(), 18, "rgba(18,14,26,.94)")
st = (_M.CW() / LEN(it))
forEach(it, function(_t8, j)
local i, c, n
i = _t8[0]
c = _t8[1]
n = _t8[2]
_M.ic(i, ((x + 5) + (j * st)), 26, 14, c)
_M.tx(S(n), ((x + 22) + (j * st)), 28, 12, _M.FG)
end)
_M.region(("t" .. S(_M.tab)), _M.CX(), 47, _M.CW(), (_M.H - 49), function(y)
return _M.PANE[_M.tab](_M.CX(), y, (_M.CW() - 6))
end)
end
_M.grow = function(x, y, w_, free)
local d, sp, cl
d = OBJ({sk = (LEN(_M.E.twPend(_M.P)) > 0), fd = _M.canUp()}, _K[4])
forEach(ARR({[0] = ARR({[0] = "sk", ("스킬")}, 2), ARR({[0] = "fd", ("분야")}, 2), (ARR({[0] = "ms", ("숙련")}, 2))}, 3), function(_t9, i)
local k, n
k = _t9[0]
n = _t9[1]
return _M.btn(n, (x + ((i * w_) / 3)), y, ((w_ / 3) - 4), 24, function()
_M.sub = k
_M.A.play("ui")
end, OBJ({c = ((_M.sub == k) and _M.PAPER or nil), dot = d[k]}, _K[5]))
end)
y = (y + 32)
if (_M.sub == "sk") then
local ids
ids = _M.E.skillsOf(_M.P)
_M.tx("쓰고 맞힐수록 스킬 레벨이 오른다. 변형은 언제든 바꿀 수 있다", x, y, 10, _M.DIM)
y = (y + 16)
forEach(ids, function(id, i)
local K, q, k, set_, c, s
K = _M.D.SKILLS[id]
q = _M.E.sk(_M.P, id)
k = _M.E.skill(_M.P, i)
set_ = _M.E.twOf(_M.P, id)
c = _M.KC[i]
_M.box(x, y, w_, 158, _M.PAN, _M.mix(c, _M.INK, 0.55))
_M.box((x + 8), (y + 8), 34, 34, c)
_M.ic(OR(_M.SIC[id], "arc"), (x + 13), (y + 13), 24, _M.INK)
_M.tx(K.name, (x + 50), (y + 7), 15, _M.FG)
_M.tx(("Lv " .. S(q.lv) .. (T(q.need) and "" or " 최고")), ((x + 58) + _M.tw(K.name, 15)), (y + 9), 12, c)
_M.gauge((x + 50), (y + 26), 130, 4, (T(q.need) and (q.xp / q.need) or 1), c)
_M.pa(K.desc, (x + 190), (y + 7), (w_ - 200), 10, _M.DIM)
_M.tx(((T(k.mul) and ("피해 " .. S(_M.pc(k.mul)) .. " · ") or (T(k.pct) and ("회복 " .. S(_M.pc(k.pct)) .. " · ") or "")) .. "재사용 " .. toFixed(k.cd, 1) .. "초"), (x + 50), (y + 34), 10, _M.DIM)
forEach(_M.D.SKLV.tiers, function(lv, t)
local on, o, Y, bw
on = LE(lv, q.lv)
o = _M.E.twOpts(id, t)
Y = ((y + 48) + (t * 26))
bw = ((w_ - 36) / LEN(o))
do
local _t11 = S(lv)
local _t12 = (x + 14)
local _t13 = (Y + 5)
local _t10
if on then
_t10 = c
else
_t10 = "#6d6379"
end
_M.tx(_t11, _t12, _t13, 12, _t10, "center")
end
forEach(o, function(v, j)
local X, s, tc
X = ((x + 26) + (j * bw))
s = (set_[t] == v)
do
local _t17 = X
local _t18 = Y
local _t19 = (bw - 4)
local _t14
if s then
_t14 = c
else
_t14 = nil
end
local _t16 = _t14
local _t15
if (on and (not T(set_[t]))) then
_t15 = c
else
_t15 = ((_M.seeT[id] == (t + v)) and "#fff" or nil)
end
_M.btn("", _t17, _t18, _t19, 22, function()
_M.seeT[id] = (t + v)
if T(_M.E.twSet(_M.P, id, t, v)) then
_M.A.play("level")
_M.save()
else
_M.A.play("ui")
end
end, OBJ({c = _t16, ed = _t15}, _K[6]))
end
tc = (s and _M.INK or (on and _M.FG or "#6d6379"))
_M.ic(_M.twI(t, v), (X + 5), (Y + 4), 14, tc)
_M.tx(_M.E.twName(id, t, v), (X + 23), (Y + 5), 12, tc)
end)
end)
s = _M.seeT[id]
if T(s) then
local t, v
t = TONUM(slice(s, 0, 1))
v = slice(s, 1)
_M.pa((S(_M.E.twName(id, t, v)) .. ": " .. S(_M.E.twDesc(id, t, v)) .. (LT(q.lv, _M.D.SKLV.tiers[t]) and (" (스킬 " .. S(_M.D.SKLV.tiers[t]) .. "레벨에 열린다)") or "")), (x + 12), (y + 128), (w_ - 24), 10, "#ffe9d2")
end
y = (y + 163)
end)
do
local i
i = LEN(ids)
while true do
if not LT(i, 3) then break end
do
_M.tx((S(_M.D.JOB_LV[(i - 1)]) .. "레벨에 " .. ((i == 1) and "첫" or "두 번째") .. " 직업을 고르면 스킬을 하나 더 얻는다"), (x + 8), (y + 2), 10, "#6d6379")
y = (y + 16)
end
i = i + 1
end
end
do
return y
end
end
if (_M.sub == "fd") then
local pts, f, fs, bw, ch, px, py, pos, n, N, full
pts = _M.E.treePts(_M.P)
if (not T(_M.fd)) then
_M.fd = (OBJ({gun = "aim", blade = "sword", blunt = "might"}, _K[7]))[_M.D.CHARS[_M.P.char].spec]
end
f = _M.D.FIELDS[_M.fd]
if ((not T(_M.nd)) or (_M.D.NODE[_M.nd].f ~= _M.fd)) then
_M.nd = f.nodes[0].id
end
fs = Object_entries(_M.D.FIELDS)
bw = (w_ / LEN(fs))
forEach(fs, function(_t20, i)
local k, q
k = _t20[0]
q = _t20[1]
local X, on, n
X = (x + (i * bw))
on = (k == _M.fd)
n = _M.E.treeUsed(_M.P, k)
do
local _t23 = X
local _t24 = y
local _t25 = (bw - 3)
local _t21
if on then
_t21 = _M.mix(q.color, _M.INK, 0.65)
else
_t21 = _M.PAN
end
local _t26 = _t21
local _t22
if on then
_t22 = q.color
else
_t22 = "#2a2433"
end
_M.box(_t23, _t24, _t25, 36, _t26, _t22)
end
_M.ic(q.icon, ((X + (bw / 2)) - 10), (y + 3), 17, q.color)
_M.tx(q.name, ((X + (bw / 2)) - 1), (y + 21), 10, (on and "#fff" or _M.DIM), "center")
if T(n) then
_M.tx(S(n), ((X + bw) - 7), (y + 3), 10, q.color, "right")
end
_M.hit(X, y, (bw - 3), 36, function()
_M.fd = k
_M.nd = nil
_M.A.play("ui")
end)
end)
y = (y + 41)
ch = 172
_M.box(x, y, w_, ch, "#0b0915", _M.mix(f.color, _M.INK, 0.6))
do
local i
i = 0
while true do
if not LT(i, 26) then break end
do
local a, b
a = MOD(Mabs((Msin((i * 91.7)) * 43758.5)), 1)
b = MOD(Mabs((Msin((i * 47.3)) * 23421.6)), 1)
_M.R(((x + 6) + (a * (w_ - 12))), ((y + 5) + (b * (ch - 12))), 1, 1, ("rgba(255,255,255," .. S((0.25 + (0.5 * Mabs(Msin((_M.clock + i)))))) .. ")"))
end
i = i + 1
end
end
_M.tx(f.name, (x + 10), (y + 8), 15, f.color)
_M.tx(f.tag, ((x + 16) + _M.tw(f.name, 15)), (y + 11), 10, _M.DIM)
_M.tx(("성장 점수 " .. S(pts)), ((x + w_) - 10), (y + 8), 15, _M.GOLD, "right")
px = function(q)
return ((x + 60) + ((q[0] / 100) * (w_ - 120)))
end
py = function(q)
return ((y + 36) + ((q[1] / 100) * (ch - 76)))
end
pos = _M.POS[_M.fd]
forEach(_M.LK, function(_t27)
local a, b
a = _t27[0]
b = _t27[1]
local on
do
local _t28 = _M.P.tree[f.nodes[a].id]
if T(_t28) then
_t28 = _M.P.tree[f.nodes[b].id]
end
on = _t28
end
do
local _t29
if T(on) then
_t29 = f.color
else
_t29 = "#453a5c"
end
_M.u.strokeStyle = _t29
end
_M.u.lineWidth = (T(on) and 2 or 1)
_M.u:beginPath()
_M.u:moveTo(px(pos[a]), py(pos[a]))
_M.u:lineTo(px(pos[b]), py(pos[b]))
_M.u:stroke()
end)
forEach(f.nodes, function(q, i)
local m, X, Y, full, can, c, r, poly, on, tl
m = _M.E.treeNode(_M.P, q.id)
X = px(pos[i])
Y = py(pos[i])
full = LE(m.max, m.rank)
do
local _t30 = m.open
if T(_t30) then
_t30 = (not full)
end
local _t31 = _t30
if T(_t31) then
_t31 = LE(m.cost, pts)
end
can = _t31
end
do
local _t32
if (T(m.rank) or T(can)) then
_t32 = f.color
else
_t32 = "#574a70"
end
c = _t32
end
r = (T(q.key) and 11 or (T(q.big) and 9 or 7))
poly = function(R0, col)
_M.u.fillStyle = col
_M.u:beginPath()
if T(q.key) then
do
local k
k = 0
while true do
if not LT(k, 10) then break end
do
local a, z
a = ((-1.571) + (k * 0.6283))
z = (TN(MOD(k, 2)) and (R0 * 0.5) or R0)
_M.u:lineTo((X + (Mcos(a) * z)), (Y + (Msin(a) * z)))
end
k = k + 1
end
end
else
if T(q.big) then
_M.u:moveTo(X, (Y - R0))
_M.u:lineTo((X + R0), Y)
_M.u:lineTo(X, (Y + R0))
_M.u:lineTo((X - R0), Y)
else
_M.u:arc(X, Y, R0, 0, 6.2832)
end
end
fill(_M.u)
end
if T(can) then
poly(((r + 3) + Msin((_M.clock * 5))), _M.mix(f.color, _M.INK, 0.55))
end
poly((r + 1), c)
if (not full) then
do
local _t34 = (r - 2)
local _t33
if T(m.rank) then
_t33 = _M.mix(f.color, _M.INK, 0.5)
else
_t33 = "#17121f"
end
poly(_t34, _t33)
end
end
on = (_M.nd == q.id)
tl = _M.tw(q.name, 10)
if on then
_M.box(((X - (tl / 2)) - 3), ((Y + r) + 3), (tl + 6), 13, "#fff")
end
_M.tx(q.name, X, ((Y + r) + 4), 10, (on and _M.INK or (T(m.open) and _M.FG or "#7b708a")), "center")
if LT(1, m.max) then
_M.tx((S(m.rank) .. "/" .. S(m.max)), ((X + r) + 4), (Y - 5), 10, f.color)
end
_M.hit((X - 34), (Y - 16), 68, 40, function()
_M.nd = q.id
_M.A.play("ui")
end)
end)
y = (y + (ch + 5))
n = _M.E.treeNode(_M.P, _M.nd)
N = _M.D.NODE[_M.nd]
full = LE(n.max, n.rank)
_M.box(x, y, w_, 54, _M.PAN2, _M.GOLD)
_M.tx(N.name, (x + 10), (y + 6), 12, _M.FG)
_M.tx((T(N.key) and "핵심 능력" or (T(N.big) and "큰 능력" or (S(n.rank) .. "/" .. S(n.max)))), ((x + 18) + _M.tw(N.name, 12)), (y + 7), 10, _M.GOLD)
_M.pa((S(N.desc) .. ((T(n.why) and (not full)) and ("\n" .. S(n.why)) or "")), (x + 10), (y + 22), (w_ - 130), 10, ((T(n.why) and (not full)) and "#ff9d88" or _M.DIM))
_M.btn((full and "배웠다" or (S(n.cost) .. "점 쓰기")), ((x + w_) - 108), (y + 11), 98, 30, function()
if T(_M.E.treeUp(_M.P, _M.nd)) then
_M.A.play("level")
_M.save()
if T(_M.run) then
_M.run:refresh()
end
end
end, OBJ({c = _M.CORAL, off = (not ((T(n.open) and (not full)) and LE(n.cost, pts)))}, _K[8]))
y = (y + 60)
if T(free) then
_M.btn("모두 되돌리기", x, y, 110, 22, function()
_M.E.treeReset(_M.P)
_M.A.play("swing", OBJ({c = 1}, _K[9]))
_M.save()
end, OBJ({off = (not TN(LEN(Object_keys(_M.P.tree))))}, _K[10]))
end
do
return (y + 26)
end
end
sp = _M.D.CHARS[_M.P.char].spec
_M.tx("그 무기로 때리고 쓰러뜨릴수록 숙련이 오른다", x, y, 10, _M.DIM)
y = (y + 16)
cl = sort(Object_keys(_M.D.CLASS), function(a, b)
return ((b == sp) - (a == sp))
end)
do
local _t35, _t36 = ITER(cl), 0
while _t36 < _t35.n do
local c
c = _t35[_t36]
_t36 = _t36 + 1
do
local C, q
C = _M.D.CLASS[c]
q = _M.E.ms(_M.P, c)
_M.box(x, y, w_, 90, _M.PAN, _M.mix(C.color, _M.INK, 0.55))
_M.box((x + 8), (y + 8), 30, 30, C.color)
_M.ic(C.icon, (x + 12), (y + 12), 22, _M.INK)
_M.tx(C.name, (x + 46), (y + 7), 15, _M.FG)
_M.tx(("숙련 " .. S(q.lv)), ((x + 54) + _M.tw(C.name, 15)), (y + 9), 12, C.color)
_M.gauge((x + 46), (y + 26), 130, 4, (T(q.need) and (q.xp / q.need) or 1), C.color)
do
local _t38 = ("피해 +" .. S(_M.pc(((q.lv - 1) * _M.D.MASTER.dmg))) .. ((c == sp) and (" · 전문가: 숙련 " .. S(_M.D.MASTER.spec) .. "배, 피해 +" .. S(_M.pc(_M.D.MASTER.specDmg))) or ""))
local _t39 = (x + 186)
local _t40 = (y + 10)
local _t37
if (c == sp) then
_t37 = C.color
else
_t37 = _M.DIM
end
_M.tx(_t38, _t39, _t40, 10, _t37)
end
_M.tx(C.list, (x + 186), (y + 23), 10, _M.DIM)
forEach(C.perks, function(k, i)
local on
on = LE(k.lv, q.lv)
do
local _t42 = S(k.lv)
local _t43 = (x + 20)
local _t44 = ((y + 43) + (i * 14))
local _t41
if on then
_t41 = C.color
else
_t41 = "#6d6379"
end
_M.tx(_t42, _t43, _t44, 10, _t41, "center")
end
_M.tx((S(k.name) .. "  " .. S(k.desc)), (x + 34), ((y + 43) + (i * 14)), 10, (on and _M.FG or "#7b708a"))
end)
y = (y + 95)
end
end
end
do
return y
end
end
_M.dexP = function(x, y, w_)
local tot, rd, nx, C, ks, cs, bw, n, gw
tot = _M.E.dexTotal(_M.P)
rd = _M.E.dexReady(_M.P)
nx = find(_M.D.DEXREW, function(q, i)
return (not includes(_M.P.dexGot, i))
end)
C = _M.D.DEX[_M.cat]
ks = keys(C)
if ((not T(_M.pk)) or (_M.pk.c ~= _M.cat)) then
do
local _t46 = _M.cat
local _t45 = find(ks, function(k)
return _M.seen(_M.cat, k)
end)
if not T(_t45) then
_t45 = ks[0]
end
_M.pk = OBJ({c = _t46, k = _t45}, _K[11])
end
end
_M.box(x, y, w_, 40, _M.PAN, _M.GOLD)
_M.stars((x + 10), (y + 16), 1, 1)
_M.tx(S(tot), (x + 24), (y + 9), 24, _M.GOLD)
if T(nx) then
_M.gauge((x + 90), (y + 24), (w_ - 210), 6, (tot / nx.at), _M.GOLD)
_M.tx(("별 " .. S(nx.at) .. "개 보상: " .. S(nx.name)), (x + 90), (y + 7), 12, _M.FG)
_M.btn((TN(LEN(rd)) and "받기" or (S((nx.at - tot)) .. "개 더")), ((x + w_) - 106), (y + 7), 96, 26, function()
local i, r
i = indexOf(_M.D.DEXREW, nx)
r = _M.E.dexClaim(_M.P, i)
if (not T(r)) then
do return end
end
_M.save()
_M.A.play("level")
if T(r.g) then
_M.crate(r.g, "도감 보상", nx.name)
else
_M.tell(nx.name, "도감 보상을 받았다", nil, "확인")
end
end, OBJ({c = _M.CORAL, off = (not TN(LEN(rd)))}, _K[8]))
else
_M.tx("보상을 모두 받았다", (x + 90), (y + 14), 12, _M.MINT)
end
y = (y + 45)
cs = Object_entries(_M.D.DEX)
bw = (w_ / LEN(cs))
forEach(cs, function(_t47, i)
local k, c
k = _t47[0]
c = _t47[1]
local a, b
a = 0
b = 0
do
local _t48, _t49 = ITER(keys(c)), 0
while _t49 < _t48.n do
local q
q = _t48[_t49]
_t49 = _t49 + 1
do
a = (a + _M.E.dexStar(_M.P, k, q))
b = (b + LEN(c.tiers))
end
end
end
_M.btn(c.name, (x + (i * bw)), y, (bw - 3), 30, function()
_M.cat = k
_M.pk = nil
_M.A.play("ui")
end, OBJ({c = ((k == _M.cat) and _M.PAPER or nil), sub = (S(a) .. "/" .. S(b)), stc = ((k == _M.cat) and "#5a4a5c" or _M.DIM)}, _K[12]))
end)
y = (y + 37)
_M.tx(C.per, x, y, 10, _M.DIM)
y = (y + 15)
do
local k, n, s, o, nt, t, nm, h, Y
k = _M.pk.k
n = _M.E.dexN(_M.P, _M.cat, k)
s = _M.E.dexStar(_M.P, _M.cat, k)
o = C.of(k)
nt = C.tiers[s]
t = ""
do
local _t50
if T(n) then
_t50 = o.name
else
_t50 = "아직 모른다"
end
nm = _t50
end
if (not T(n)) then
t = ((_M.cat == "skill") and "이 스킬을 가진 직업을 골라 쓰면 적힌다" or (((_M.cat == "foe") or (_M.cat == "boss")) and "만나서 쓰러뜨리면 적힌다" or ((_M.cat == "secret") and "벽의 금 간 곳을 부수면 찾을 수 있다" or "손에 넣으면 적힌다")))
else
do
local _t51 = _M.D.LORE[k]
if not T(_t51) then
_t51 = o.desc
end
t = OR(_t51, "")
end
if (_M.cat == "arm") then
local m
m = _M.D.CLASS[_M.D.CLS[k]]
t = (T(_M.D.GUN[k]) and (S(o.cls) .. " · " .. S(o.cal) .. " · " .. S(o.mode) .. ". " .. S(o.tip)) or (S(m.name) .. " · 피해 " .. S(o.dmg) .. " · 속도 " .. S(o.spd)))
end
if (_M.cat == "wear") then
t = OR(_M.D.PERK[k], "몸을 지킨다")
end
if (_M.cat == "secret") then
t = "벽 뒤에서 찾아냈다"
end
if (_M.cat == "boss") then
t = (S(o.title) .. ". " .. S(t))
end
end
h = (34 + _M.ph(t, (w_ - 90), 12))
_M.box(x, y, w_, Mmax(76, (h + 14)), _M.PAN2, _M.GOLD)
_M.dpic(_M.cat, k, (x + 6), (y + 4), 66)
_M.tx(nm, (x + 80), (y + 7), 15, _M.FG)
if T(n) then
_M.stars(((x + 90) + _M.tw(nm, 15)), (y + 11), s, LEN(C.tiers))
end
Y = _M.pa(t, (x + 80), (y + 28), (w_ - 90), 12, _M.DIM)
if T(n) then
_M.tx((S(C.unit) .. " " .. S(n) .. (T(nt) and (" · 다음 별까지 " .. S((nt - n))) or " · 다 모았다")), (x + 80), (Y + 2), 10, _M.GOLD)
end
y = (y + (Mmax(76, (h + 14)) + 6))
end
n = Mmax(1, Mfloor((w_ / 82)))
gw = (w_ / n)
forEach(ks, function(k, i)
local X, Y, ok, on, nm
X = (x + (MOD(i, n) * gw))
Y = (y + (Mfloor((i / n)) * 92))
ok = _M.seen(_M.cat, k)
on = (_M.pk.k == k)
_M.box(X, Y, (gw - 4), 88, (on and _M.PAN2 or _M.PAN), (on and "#fff" or "#2a2433"))
_M.dpic(_M.cat, k, ((X + ((gw - 4) / 2)) - 29), (Y + 3), 58)
do
local _t52
if T(ok) then
_t52 = C.of(k).name
else
_t52 = "???"
end
nm = _t52
end
_M.tx((LT((gw - 8), _M.tw(nm, 10)) and (S(slice(nm, 0, 6)) .. "…") or nm), (X + ((gw - 4) / 2)), (Y + 62), 10, (T(ok) and _M.FG or "#6d6379"), "center")
_M.stars(((X + ((gw - 4) / 2)) - (LEN(C.tiers) * 5)), (Y + 76), _M.E.dexStar(_M.P, _M.cat, k), LEN(C.tiers))
_M.hit(X, Y, (gw - 4), 88, function()
_M.pk = OBJ({c = _M.cat, k = k}, _K[11])
_M.scr.tdex.v = 0
_M.A.play("ui")
end)
end)
do
return (y + (Mceil((LEN(ks) / n)) * 92))
end
end
_M.growth = function(done)
if T(_M.E.jobPending(_M.P)) then
do
return _M.jobs(done)
end
end
if T(_M.E.minorPend(_M.P)) then
do
return _M.minor(done)
end
end
do
local l
l = _M.E.twPend(_M.P)
if (TN(LEN(l)) and (LEN(l) < 3)) then
do
return _M.twist(l[0], done)
end
end
end
if LT(0, _M.P.pend) then
local c
c = _M.E.rollCards(_M.P, function()
return Mrandom()
end)
if (not TN(LEN(c))) then
_M.P.pend = 0
_M.closeM()
do
return done()
end
end
_M.open(function()
local y, w_, x0
y = _M.head("능력 하나를 고른다", ("Lv " .. S(_M.P.lv) .. (LT(1, _M.P.pend) and (" · " .. S(_M.P.pend) .. "번 남음") or "")), 14)
w_ = Mmin(190, ((_M.W - 40) / 3))
x0 = ((_M.W / 2) - (((w_ * LEN(c)) + (8 * (LEN(c) - 1))) / 2))
forEach(c, function(q, i)
local pick, X
pick = function()
_M.E.pickCard(_M.P, q)
if T(q.evo) then
_M.evoSay = _M.D.EVOS[q.evo]
_M.A.play("evo")
else
_M.A.play((LE(2, q.gr) and "evo" or "loot"))
end
_M.save()
_M.growth(done)
end
X = (x0 + (i * (w_ + 8)))
if T(q.evo) then
_M.card(X, (y + 4), w_, 232, _M.GOLD, _M.D.EVOS[q.evo].icon, _M.D.EVOS[q.evo].name, _M.D.EVOS[q.evo].desc, "진화 완성", pick)
else
_M.gradeCard(X, (y + 4), w_, 232, q, pick)
end
end)
_M.btn(("다시 뽑기 (" .. S(_M.P.rerolls) .. ")"), ((_M.W / 2) - 65), (_M.H - 38), 130, 28, _M.guard(function()
_M.P.rerolls = _M.P.rerolls - 1
_M.save()
_M.growth(done)
end), OBJ({off = LE(_M.P.rerolls, 0)}, _K[10]))
end, OBJ({pick = 1}, _K[13]))
do return end
end
_M.closeM()
_M.save()
done()
if ((T(_M.run) and (not T(_M.run.over))) and T(_M.canUp())) then
_M.toast(("성장 점수 " .. S(_M.E.treePts(_M.P)) .. ". 가방의 성장에서 쓴다"), _M.GOLD)
end
if (T(_M.evoSay) and T(_M.run)) then
_M.say(_M.evoSay.name, _M.evoSay.desc)
_M.V.event(OBJ({t = "level"}, _K[14]))
end
_M.evoSay = nil
end
_M.D = root.GD
_M.E = root.GE
_M.V = root.GV
_M.A = root.GA
_M.ICON = OBJ({fist = "M8 20h22v12a6 6 0 0 1-6 6H14a6 6 0 0 1-6-6zM10 10h5v9h-5zM17 8h5v11h-5zM24 10h5v9h-5z", swift = "M6 14h22l-6-7h9l11 12-11 12h-9l6-7H6z", eye = "M3 23C12 9 34 9 43 23 34 37 12 37 3 23zm20-8a8 8 0 1 0 0 16 8 8 0 0 0 0-16z", skull = "M23 5c11 0 17 7 17 16 0 6-3 9-7 11v7H13v-7c-4-2-7-5-7-11C6 12 12 5 23 5zM15 18a5 5 0 1 0 .1 0zM31 18a5 5 0 1 0 .1 0z", heart = "M23 41S5 29 5 17C5 6 19 4 23 14 27 4 41 6 41 17c0 12-18 24-18 24z", shield = "M23 4l16 6v12c0 11-8 17-16 20C15 39 7 33 7 22V10z", boot = "M12 5h13v19l15 7v8H8V31z", lung = "M21 6h4v12c4-6 14-2 15 14 0 8-14 8-15 0v-6h-4v6c-1 8-15 8-15 0C7 16 17 12 21 18z", box = "M5 15l18-9 18 9v17l-18 9-18-9zm18 8l14-7-14-7-14 7z", clover = "M23 22c-14 6-18-12-6-12C15-1 31-1 29 10c12 0 8 18-6 12 0 8 2 13 6 17h-6c-3-4-4-9-4-13z", bag = "M10 17a13 13 0 0 1 26 0v23H10zm6 9h14v9H16zM18 5h10v5H18z", drop = "M23 4c9 13 13 19 13 25a13 13 0 0 1-26 0C10 23 14 17 23 4z", moon = "M29 5A19 19 0 1 0 41 31 16 16 0 0 1 29 5z", swap = "M6 13h22V6l13 12-13 11v-8H6zM40 40H18v5L6 35l12-9v7h22z", fire = "M24 3c2 10 14 14 14 26a15 15 0 0 1-30 0c0-7 4-11 7-14 0 5 2 7 4 8 2-7-1-13 5-20z", bolt = "M27 3L8 26h12l-3 17 21-25H25z", bomb = "M20 14a14 14 0 1 0 .1 0zM27 14l6-7 5 1-1 4-5 5z", gun = "M4 12h36v9H26l-2 6h-7l-3 13H5l4-19H4z", clock = "M23 4a19 19 0 1 0 .1 0zM21 11h4v12l8 5-2 4-10-7z", phantomist = "M23 4c10 0 15 8 15 17v21l-6-5-5 5-4-5-4 5-5-5-6 5V21C8 12 13 4 23 4zM16 18a4 4 0 1 0 .1 0zM30 18a4 4 0 1 0 .1 0z", racer = "M4 12h14v5H4zM1 21h13v5H1zM4 30h14v5H4zM21 6l21 17-21 17V29h-3V17h3z", tinker = "M20 3h6l1 6 5 2 5-4 4 4-4 5 2 5 5 1v6l-5 1-2 5 4 5-4 4-5-4-5 2-1 4h-6l-1-4-5-2-5 4-4-4 4-5-2-5-5-1v-6l5-1 2-5-4-5 4-4 5 4 5-2zM23 17a8 8 0 1 0 .1 0z", dealer = "M5 5h18l19 19-17 17L5 23zM13 9a4 4 0 1 0 .1 0z", surgeon = "M5 41l21-21 6 6-15 15zM28 17L39 4c5 7 3 14-5 19z", savior = "M18 15h10v9h9v10h-9v9H18v-9H9V24h9zM23 1c8 0 14 2 14 5s-6 5-14 5S9 9 9 6s6-5 14-5zm0 3c-6 0-10 1-10 2s4 2 10 2 10-1 10-2-4-2-10-2z", plaguedoc = "M12 6c12-4 22 2 23 13l9 19c-12-1-18-5-22-10-8 2-14-3-14-10 0-5 1-9 4-12zM20 12a5 5 0 1 0 .1 0z", immune = "M23 3l17 6v13c0 11-8 17-17 21C14 39 6 33 6 22V9zM20 12v8h-8v6h8v8h6v-8h8v-6h-8v-8z", castle = "M5 7h7v6h6V7h10v6h6V7h7v35H28V31a5 5 0 0 0-10 0v11H5z", jailer = "M13 20v-6a10 10 0 0 1 20 0v6h5v23H8V20zm5 0h10v-6a5 5 0 0 0-10 0zM23 27a4 4 0 1 0 .1 0z", razer = "M4 42V20l9-7v9l9-6v9l8-5v22zM33 4l9 7-9 12-7-5zM34 28h8v14h-8z", pyro = "M14 4c6 5 4 9 8 12 3-3 2-7 1-10 9 6 17 14 17 24a17 14 0 0 1-34 0c0-8 5-12 8-17zM23 26c-5 5-6 8-6 11a6 6 0 0 0 12 0c0-3-2-7-6-11z", arc = "M6 34C8 14 26 4 42 8 28 12 18 20 16 38z"}, _K[15])
_M.KCOL = OBJ({fist = "#ff5a3c", swift = "#5fe0ff", eye = "#ffd23f", skull = "#ff4d6d", heart = "#6df2a0", shield = "#8fb8ff", boot = "#5fe0ff", lung = "#8ff0d8", box = "#ffb45a", clover = "#7df06a", bag = "#ffb45a", drop = "#ff6a7d", moon = "#b79aff", swap = "#5cffdc", fire = "#ff8a2e", bolt = "#7fe4ff", bomb = "#ff7a3a", gun = "#ffd98a", clock = "#c6b3ff", arc = "#ffd23f"}, _K[16])
_M.SIC = OBJ({rush = "swift", patch = "heart", smash = "arc"}, _K[17])
do
local _t53 = Object_keys(_M.D.JOBS)
for _t54 = 0, _t53.n - 1 do
local j = _t53[_t54]
do
do
local _t55 = (OBJ({runner = "moon", scav = "bag", medic = "drop", toxic = "drop", guard = "shield", blaster = "bomb"}, _K[18]))[j]
if not T(_t55) then
_t55 = j
end
_M.SIC[_M.D.JOBS[j].skill] = _t55
end
end
end
end
Object_assign(_M.SIC, OBJ({fanfire = "gun", pillars = "arc", wisps = "fire", snipe = "eye", bullethell = "swift", sanct = "shield", judgment = "skull", toss = "fist", guardian = "moon"}, _K[19]))
_M.GIC = OBJ({head = "M5 28C5 12 13 6 23 6s18 6 18 22h3v6H2v-6zM20 8h6v18h-6z", armor = "M12 5l6 4h10l6-4 8 7-5 9-3-2v23H12V19l-3 2-5-9zM21 13v27h4V13z", hands = "M13 22V9c0-4 5-4 5 0v9V5c0-4 5-4 5 0v13V7c0-4 5-4 5 0v13-8c0-4 5-4 5 0v18c0 8-4 13-10 13-7 0-10-3-13-9L5 25c-2-4 3-6 5-3z", legs = "M10 4h26l3 38H27l-4-22-4 22H7z", feet = "M10 5h13v18l15 7c4 2 5 5 5 9H10z", charm = "M12 4l11 16L34 4h6L26 24a10 10 0 1 1-6 0L6 4zM23 28a5 5 0 1 0 .1 0z", melee = "M38 4l4 4-20 24 4 4-3 3-5-4-7 8-5-5 8-7-4-5 3-3 4 4z", gun = "M4 12h36v9H26l-2 6h-7l-3 13H5l4-19H4z"}, _K[20])
_M.PARTS = ARR({[0] = "M23 44V22M23 22l-9-17M23 22l9-17M10 8c4-5 22-5 26 0", "M13 12h20v28H13zM19 7h8v5h-8zM18 26h10M23 21v10", "M14 40V18a9 12 0 0 1 18 0v22zM18 40v5M28 40v5M19 30l4-9 4 9", "M6 23h9l16-13v26L15 23M36 14c5 5 5 13 0 18", ("M9 8h28v32H9zM14 16h18M14 23h12M14 30h15")}, 5)
_M.STN = OBJ({spd = "이동", sneak = "기습", crit = "치명타", luck = "행운", bag = "가방", search = "수색", hpPct = "체력", leech = "처치 회복", aspd = "공격 속도", cdr = "재사용 감소", atk = "공격력", armor = "피해 감소", boom = "폭발", cdmg = "치명 피해", shock = "감전", gun = "총 피해", reach = "사거리", burn = "발화", skl = "스킬 피해"}, _K[21])
_M.BIC = OBJ({atk = "M38 4l4 4-20 24 4 4-3 3-5-4-7 8-5-5 8-7-4-5 3-3 4 4z", jump = "M23 5l16 17H29v8H17v-8H7zM9 35h28v6H9z", dodge = "M5 12h16l-5-6h9l11 11-11 11h-9l5-6H5zM5 32h23v6H5z", heal = "M18 6h10v12h12v10H28v12H18V28H6V18h12z", bomb = "M20 4h7v9l5 7v21H14V20l6-7zM18 26v9h10v-9z", gun = "M4 12h36v9H26l-2 6h-7l-3 13H5l4-19H4z"}, _K[22])
_M.JIC = OBJ({runner = "moon", scav = "bag", medic = "heart", toxic = "drop", guard = "shield", blaster = "bomb", gunner = "gun", oath = "arc", goblin = "fire", sniper = "eye", tempest = "swift", paladin = "shield", judge = "skull", wrestler = "fist", shaman = "moon"}, _K[23])
root.GICON = _M.GIC
_M.W = 640
_M.H = 360
_M.cv = nil
_M.uc = nil
_M.u = nil
_M.scene = "title"
_M.P = nil
_M.run = nil
_M.tab = "go"
_M.modal = nil
_M.sel = "hajun"
_M.paused = false
_M.clock = 0
_M.touch = false
_M.S_ = nil
_M.confirmed = 0
_M.INK = "#0a0810"
_M.PAN = "#17121f"
_M.PAN2 = "#241d31"
_M.DIM = "#a99fb2"
_M.FG = "#f7efe3"
_M.MINT = "#35f0c2"
_M.CORAL = "#ff4b36"
_M.GOLD = "#ffcf4a"
_M.PAPER = "#f2eadb"
_M.pc = function(v)
return (S(Mround((v * 100))) .. "%")
end
_M.save = function()
if (not T(_M.P)) then
do return end
end
do
local _t56
if (T(_M.run) and (not T(_M.run.over))) then
_t56 = _M.run:sack()
else
_t56 = nil
end
_M.P.away = _t56
end
_M.S_.slots[_M.P.char] = _M.P
_M.S_.last = _M.P.char
root.STORE.wr(_M.E.KEY2, _M.E.dumpStore(_M.S_))
end
_M.load = function()
return OR(_M.S_.slots[_M.sel], nil)
end
_M.R = function(x, y, w_, h, c)
_M.u.fillStyle = c
_M.u:fillRect(x, y, w_, h)
end
_M.F = function(s)
_M.u.font = (S(s) .. "px x")
end
_M.ASC = function(s)
return (LE(s, 10) and 9 or (LE(s, 12) and 11 or (LE(s, 15) and 14 or (LE(s, 24) and 21 or Mround((s * 0.9))))))
end
_M.tx = function(s, x, y, sz, c, al, ol)
_M.F(OR(sz, 12))
_M.u.textAlign = OR(al, "left")
if T(ol) then
_M.u.strokeStyle = ol
_M.u:strokeText(s, x, (y + _M.ASC(OR(sz, 12))))
end
do
local _t57 = c
if not T(_t57) then
_t57 = _M.FG
end
_M.u.fillStyle = _t57
end
_M.u:fillText(s, x, (y + _M.ASC(OR(sz, 12))))
_M.u.textAlign = "left"
end
_M.tw = function(s, sz)
_M.F(OR(sz, 12))
do
return _M.u:measureText(s).width
end
end
_M.wc = NewMap()
_M.wrap = function(s, w_, sz)
local k, o, out
k = ((((S(sz) .. "|") .. S(Mround(w_))) .. "|") .. S(s))
o = get(_M.wc, k)
if T(o) then
do
return o
end
end
if LT(1500, _M.wc.size) then
clear(_M.wc)
end
out = ARR({}, 0)
do
local _t58, _t59 = ITER(split(s, "\n")), 0
while _t59 < _t58.n do
local para
para = _t58[_t59]
_t59 = _t59 + 1
do
local ln
ln = ""
do
local _t60, _t61 = ITER(split(para, " ")), 0
while _t61 < _t60.n do
local wd
wd = _t60[_t61]
_t61 = _t61 + 1
repeat
do
local t
t = (T(ln) and (S(ln) .. " " .. S(wd)) or wd)
if LE(_M.tw(t, sz), w_) then
ln = t
do break end
end
if T(ln) then
push(out, ln)
end
if LE(_M.tw(wd, sz), w_) then
ln = wd
else
ln = ""
do
local _t62, _t63 = ITER(split(wd, "")), 0
while _t63 < _t62.n do
local ch
ch = _t62[_t63]
_t63 = _t63 + 1
do
if LT(w_, _M.tw((S(ln) .. S(ch)), sz)) then
push(out, ln)
ln = ""
end
ln = (S(ln) .. S(ch))
end
end
end
end
end
until true
end
end
push(out, ln)
end
end
end
set(_M.wc, k, out)
do
return out
end
end
_M.LHT = function(s)
return (LE(s, 10) and 13 or (LE(s, 12) and 16 or (LE(s, 15) and 19 or (s + 5))))
end
_M.pa = function(s, x, y, w_, sz, c, al)
do
local _t64, _t65 = ITER(_M.wrap(s, w_, OR(sz, 12))), 0
while _t65 < _t64.n do
local l
l = _t64[_t65]
_t65 = _t65 + 1
do
do
local _t67 = l
local _t66
if (al == "center") then
_t66 = (x + (w_ / 2))
else
_t66 = x
end
_M.tx(_t67, _t66, y, sz, c, al)
end
y = (y + _M.LHT(OR(sz, 12)))
end
end
end
do
return y
end
end
_M.ph = function(s, w_, sz)
return (LEN(_M.wrap(s, w_, OR(sz, 12))) * _M.LHT(OR(sz, 12)))
end
_M.box = function(x, y, w_, h, c, ed)
x = Mround(x)
y = Mround(y)
w_ = Mround(w_)
h = Mround(h)
if T(ed) then
_M.R((x + 2), y, (w_ - 4), h, ed)
_M.R(x, (y + 2), w_, (h - 4), ed)
_M.R((x + 1), (y + 1), (w_ - 2), (h - 2), ed)
x = x + 1
y = y + 1
w_ = (w_ - 2)
h = (h - 2)
end
_M.R((x + 2), y, (w_ - 4), h, c)
_M.R(x, (y + 2), w_, (h - 4), c)
_M.R((x + 1), (y + 1), (w_ - 2), (h - 2), c)
end
_M.mix = function(a, b, k)
local h
h = function(s, i)
return parseInt(slice(s, i, (i + 2)), 16)
end
do
return ("rgb(" .. join(map(ARR({[0] = 1, 3, (5)}, 3), function(i)
return Mround((h(a, i) + ((h(b, i) - h(a, i)) * k)))
end), ",") .. ")")
end
end
_M.ICP = NewMap()
_M.ic = function(k, x, y, s, c)
local key, q
key = ((k + OR(c, "")) + s)
q = get(_M.ICP, key)
if (not T(q)) then
local z
q = G_document.createElement("canvas")
q.width = s
q.height = s
z = q:getContext("2d")
z:scale((s / 46), (s / 46))
do
local _t68 = c
if not T(_t68) then
_t68 = _M.FG
end
z.fillStyle = _t68
end
do
local _t69 = _M.ICON[k]
if not T(_t69) then
_t69 = _M.GIC[k]
end
local _t70 = _t69
if not T(_t70) then
_t70 = _M.BIC[k]
end
local _t71 = _t70
if not T(_t71) then
_t71 = k
end
fill(z, NewPath2D(_t71))
end
set(_M.ICP, key, q)
end
_M.u:drawImage(q, Mround(x), Mround(y))
end
_M.PIC = NewMap()
_M.pic = function(key, x, y, w_, h, fn, dyn)
local q, nw
q = get(_M.PIC, key)
nw = (not T(q))
if (not T(q)) then
if LT(160, _M.PIC.size) then
clear(_M.PIC)
end
q = G_document.createElement("canvas")
q.width = w_
q.height = h
q.clientWidth = w_
q.clientHeight = h
set(_M.PIC, key, q)
end
if (nw or T(dyn)) then
fn(q)
end
_M.u:drawImage(q, 0, 0, q.width, q.height, Mround(x), Mround(y), w_, h)
end
_M.hits = ARR({}, 0)
_M.regs = ARR({}, 0)
_M.press = nil
_M.clip = nil
_M.offy = 0
_M.scr = OBJ({}, nil)
_M.hit = function(x, y, w_, h, fn, id)
local y0
y0 = (y + _M.offy)
if (T(_M.clip) and (LT((y0 + h), _M.clip.y) or LT((_M.clip.y + _M.clip.h), y0))) then
do return end
end
push(_M.hits, OBJ({x = x, y = y0, w = w_, h = h, fn = fn, id = id, c = _M.clip}, _K[24]))
end
_M.inside = function(q, x, y)
return ((((LE(q.x, x) and LT(x, (q.x + q.w))) and LE(q.y, y)) and LT(y, (q.y + q.h))) and ((not T(q.c)) or (LE(q.c.y, y) and LT(y, (q.c.y + q.c.h)))))
end
_M.down = function(x, y, w_, h)
local _t72 = _M.press
if T(_t72) then
_t72 = (not T(_M.press.mv))
end
local _t73 = _t72
if T(_t73) then
_t73 = _M.inside(OBJ({x = x, y = (y + _M.offy), w = w_, h = h, c = _M.clip}, _K[25]), _M.press.x, _M.press.y)
end
return _t73
end
_M.btn = function(s, x, y, w_, h, fn, o)
local off, d, c, tc, sz, n, th, ty
do
local _t74 = o
if not T(_t74) then
_t74 = OBJ({}, nil)
end
o = _t74
end
off = o.off
d = ((not T(off)) and _M.down(x, y, w_, h))
do
local _t76
if T(off) then
_t76 = "#2a2433"
else
local _t75 = o.c
if not T(_t75) then
_t75 = _M.PAN2
end
_t76 = _t75
end
c = _t76
end
do
local _t78
if T(off) then
_t78 = "#6f667b"
else
local _t77 = o.tc
if not T(_t77) then
_t77 = (((((o.c == _M.CORAL) or (o.c == _M.MINT)) or (o.c == _M.GOLD)) or (o.c == _M.PAPER)) and _M.INK or _M.FG)
end
_t78 = _t77
end
tc = _t78
end
if (not T(d)) then
_M.box(x, (y + 2), w_, h, "#050308")
end
do
local _t82 = x
local _t83 = (y + (T(d) and 2 or 0))
local _t84 = w_
local _t85 = h
local _t86 = c
local _t81 = o.ed
if not T(_t81) then
local _t80
if T(off) then
_t80 = "#2a2433"
else
local _t79
if T(o.c) then
_t79 = c
else
_t79 = "#4a4058"
end
_t80 = _t79
end
_t81 = _t80
end
_M.box(_t82, _t83, _t84, _t85, _t86, _t81)
end
if ((not T(off)) and (not T(d))) then
_M.R((x + 3), (y + 1), (w_ - 6), 1, "rgba(255,255,255,.28)")
end
sz = OR(o.sz, 12)
n = (T(o.sub) and 2 or 1)
do
local _t87
if LT(1, n) then
_t87 = (_M.LHT(sz) + 12)
else
_t87 = (_M.LHT(sz) - 3)
end
th = _t87
end
ty = ((y + (T(d) and 2 or 0)) + Mround(((h - th) / 2)))
if T(o.ic) then
_M.ic(o.ic, (x + (T(s) and 7 or ((w_ - 20) / 2))), ((y + ((h - 20) / 2)) + (T(d) and 2 or 0)), 20, tc)
end
_M.tx(s, ((x + (w_ / 2)) + ((T(o.ic) and T(s)) and 11 or 0)), ty, sz, tc, "center")
if T(o.sub) then
do
local _t90 = o.sub
local _t91 = (x + (w_ / 2))
local _t92 = (ty + _M.LHT(sz))
local _t89
if T(off) then
_t89 = "#6f667b"
else
local _t88 = o.stc
if not T(_t88) then
_t88 = tc
end
_t89 = _t88
end
_M.tx(_t90, _t91, _t92, 10, _t89, "center")
end
end
if T(o.dot) then
_M.box(((x + w_) - 9), (y + 3), 6, 6, _M.CORAL)
end
if ((not T(off)) and T(fn)) then
_M.hit(x, y, w_, h, fn)
end
end
_M.region = function(id, x, y, w_, h, draw)
local q, c0, o0, end_
do
local _t94 = _M.scr[id]
if not T(_t94) then
_M.scr[id] = OBJ({v = 0, max = 0}, _K[26])
local _t93 = _M.scr[id]
_t94 = _t93
end
q = _t94
end
q.v = Mmax(0, Mmin(q.max, q.v))
c0 = _M.clip
o0 = _M.offy
_M.clip = OBJ({x = x, y = y, w = w_, h = h}, _K[27])
_M.offy = Mround((-q.v))
_M.u:save()
_M.u:beginPath()
_M.u:rect(x, y, w_, h)
_M.u:clip()
_M.u:translate(0, _M.offy)
end_ = draw(y)
_M.u:restore()
q.max = Mmax(0, (((end_ - y) - h) + 6))
_M.clip = c0
_M.offy = o0
push(_M.regs, OBJ({x = x, y = y, w = w_, h = h, q = q}, _K[28]))
if LT(0, q.max) then
local bh
bh = Mmax(18, ((h * h) / (h + q.max)))
_M.R(((x + w_) - 3), y, 2, h, "rgba(255,255,255,.08)")
_M.R(((x + w_) - 3), (y + (((h - bh) * q.v) / q.max)), 2, bh, "#7b708a")
end
end
_M.gauge = function(x, y, w_, h, k, c, bg)
_M.R(x, y, w_, h, OR(bg, "#2d2539"))
_M.R(x, y, Mmax(0, Mmin(w_, Mround((w_ * k)))), h, c)
end
_M.STAR = ARR({[0] = "...#...", "..###..", "#######", ".#####.", ".##.##.", (".#...#.")}, 6)
_M.stars = function(x, y, n, m)
do
local i
i = 0
while true do
if not LT(i, m) then break end
do
local c
c = (LT(i, n) and _M.GOLD or "#41384f")
do
local r
r = 0
while true do
if not LT(r, 6) then break end
do
local q, a
q = _M.STAR[r]
a = (-1)
do
local k
k = 0
while true do
if not LT(k, 8) then break end
do
local on
on = (LT(k, 7) and (q[k] == "#"))
if (T(on) and LT(a, 0)) then
a = k
end
if ((not T(on)) and LE(0, a)) then
_M.R(((x + (i * 10)) + a), (y + r), (k - a), 1, c)
a = (-1)
end
end
k = k + 1
end
end
end
r = r + 1
end
end
end
i = i + 1
end
end
end
_M.cost = function(c, x, y, col)
do
local _t95 = Object_keys(c)
for _t96 = 0, _t95.n - 1 do
local k = _t95[_t96]
repeat
do
if (not T(c[k])) then
do break end
end
_M.ic(_M.D.MICON[k], x, (y - 1), 14, _M.D.MATS[k].color)
do
local _t99 = S(c[k])
local _t100 = (x + 15)
local _t101 = (y + 1)
local _t98
if LE(c[k], OR(_M.P.mats[k], 0)) then
local _t97 = col
if not T(_t97) then
_t97 = _M.FG
end
_t98 = _t97
else
_t98 = "#ff8f7a"
end
_M.tx(_t99, _t100, _t101, 12, _t98)
end
x = (x + ((19 + _M.tw(S(c[k]), 12)) + 5))
end
until true
end
end
do
return x
end
end
_M.costW = function(c)
local w_
w_ = 0
do
local _t102 = Object_keys(c)
for _t103 = 0, _t102.n - 1 do
local k = _t102[_t103]
do
if T(c[k]) then
w_ = (w_ + (24 + _M.tw(S(c[k]), 12)))
end
end
end
end
do
return w_
end
end
_M.cbtn = function(s, c, x, y, w_, h, fn, off)
local ok, sw, t, X, d
ok = ((not T(off)) and _M.E.canPay(_M.P, c))
_M.btn("", x, y, w_, h, fn, OBJ({c = (T(ok) and _M.CORAL or nil), off = (not T(ok))}, _K[8]))
sw = _M.tw(s, 12)
t = ((sw + 8) + _M.costW(c))
X = (x + Mmax(4, ((w_ - t) / 2)))
d = ((T(ok) and T(_M.down(x, y, w_, h))) and 2 or 0)
_M.tx(s, X, ((y + ((h - 13) / 2)) + d), 12, (T(ok) and _M.INK or "#8a8096"))
X = (X + (sw + 8))
do
local _t104 = Object_keys(c)
for _t105 = 0, _t104.n - 1 do
local k = _t104[_t105]
repeat
do
if (not T(c[k])) then
do break end
end
_M.ic(_M.D.MICON[k], X, ((y + ((h - 14) / 2)) + d), 14, (T(ok) and "#2a0d08" or "#8a8096"))
X = (X + 15)
_M.tx(S(c[k]), X, ((y + ((h - 13) / 2)) + d), 12, (LE(c[k], OR(_M.P.mats[k], 0)) and (T(ok) and _M.INK or "#8a8096") or "#ff8f7a"))
X = (X + (_M.tw(S(c[k]), 12) + 6))
end
until true
end
end
end
_M.uname = function(g)
return (S(_M.D[_M.E.SLOTS[g.slot]][g.base].name) .. (T(g.u) and (" ‘" .. S(_M.D.UNIQUES[g.u].name) .. "’") or ""))
end
_M.gname = function(g)
return _M.D[_M.E.SLOTS[g.slot]][g.base].name
end
_M.affT = function(a)
local d
d = find(_M.D.AFFIX, function(q)
return (q.id == a.id)
end)
do
local _t107 = d.name
local _t106
if T(d.pct) then
_t106 = _M.pc(a.v)
else
_t106 = a.v
end
return (S(_t107) .. " +" .. S(_t106))
end
end
_M.gearLine = function(g)
local m, st
m = _M.E.gearPower(g)
if (g.slot == "melee") then
local b
b = _M.D.MELEE[g.base]
do
return ("피해 " .. S(Mround((b.dmg * m))) .. " · 속도 " .. toFixed(b.spd, 2))
end
end
if (g.slot == "gun") then
local b
b = _M.D.GUN[g.base]
do
return (S(b.mode) .. " · 피해 " .. S(Mround((b.dmg * m))) .. (((b.pellets * OR(b.burst, 1)) > 1) and ("×" .. S((b.pellets * OR(b.burst, 1)))) or "") .. (T(b.boom) and " 폭발" or "") .. " · 초당 " .. toFixed((OR(b.burst, 1) / b.cd), 1) .. "발")
end
end
if (g.slot == "armor") then
local b
b = _M.D.ARMOR[g.base]
do
return ("체력 +" .. S(Mround((b.hp * m))) .. " · 피해 감소 " .. S(_M.pc((b.armor * Mmin(2, Msqrt(m))))))
end
end
st = _M.E.gearSt(g)
do
return join(map(Object_keys(st), function(k)
local _t108 = _M.D.STAT[k]
if not T(_t108) then
_t108 = k
end
return (S(_t108) .. " +" .. S(((((k == "hp") or (k == "bag")) or (k == "stam")) and Mround(st[k]) or _M.pc(st[k]))))
end), " · ")
end
end
_M.gainN = function(g)
return Mround((_M.E.gain(_M.P, g) * 100))
end
_M.gainTx = function(g)
local v
v = _M.gainN(g)
do
return (T(_M.E.gearOf(_M.P, g.slot)) and (T(v) and ("전투력 " .. (LT(0, v) and "+" or "") .. S(v) .. "%") or "전투력 비슷") or "빈 자리")
end
end
_M.gi = function(g, x, y, s)
local w_
do
local _t110
if (g.slot == "melee") then
_t110 = _M.D.MELEE[g.base].look
else
local _t109
if (g.slot == "gun") then
_t109 = _M.D.GUN[g.base].look
else
_t109 = nil
end
_t110 = _t109
end
w_ = _t110
end
_M.box(x, y, s, s, "#0d0a14", _M.D.RARITY[g.rar].color)
if T(w_) then
_M.pic((("w" .. S(w_)) .. S(s)), (x + 2), (y + 2), (s - 4), (s - 4), function(c)
return _M.V.weaponIcon(c, w_)
end)
else
_M.ic(g.slot, ((x + (s / 2)) - 11), ((y + (s / 2)) - 11), 22, _M.D.RARITY[g.rar].color)
end
end
_M.josa = function(w_, a, b)
local c
c = (charCodeAt(w_, (LEN(w_) - 1)) - 44032)
do
local _t112 = w_
local _t111
if ((c >= 0) and TN(MOD(c, 28))) then
_t111 = a
else
_t111 = b
end
return (_t112 + _t111)
end
end
_M.open = function(draw, o)
do
local _t114 = OBJ({draw = draw, at = _M.clock}, _K[29])
local _t113 = o
if not T(_t113) then
_t113 = OBJ({}, nil)
end
_M.modal = Object_assign(_t114, _t113)
end
_M.scr.m = nil
_M.press = nil
end
_M.closeM = function()
_M.modal = nil
_M.press = nil
end
_M.ready = function()
return ((_M.clock - _M.modal.at) > 0.3)
end
_M.guard = function(fn)
return function()
if (T(_M.modal) and T(_M.ready())) then
fn()
end
end
end
_M.head = function(h, s, y)
_M.tx(h, (_M.W / 2), y, 24, _M.FG, "center", "#c51f1a")
y = (y + 32)
if T(s) then
y = (_M.pa(s, ((_M.W / 2) - 250), y, 500, 12, _M.DIM, "center") + 2)
end
do
return y
end
end
_M.ask = function(h, s, ok, fn, no)
return _M.open(function()
local y
_M.box(((_M.W / 2) - 160), 100, 320, 150, _M.PAN, "#4a4058")
y = _M.head(h, "", 112)
_M.pa(s, ((_M.W / 2) - 145), (y + 2), 290, 12, _M.DIM, "center")
_M.btn(OR(no, "취소"), ((_M.W / 2) - 145), 206, 138, 34, _M.guard(_M.closeM))
_M.btn(ok, ((_M.W / 2) + 7), 206, 138, 34, _M.guard(function()
_M.closeM()
fn()
end), OBJ({c = _M.CORAL}, _K[9]))
end)
end
_M.tell = function(h, s, next, ok)
return _M.open(function()
local n, y
n = _M.ph(s, 330, 12)
_M.box(((_M.W / 2) - 180), 90, 360, (104 + n), _M.PAN, "#4a4058")
y = _M.head(h, "", 102)
_M.pa(s, ((_M.W / 2) - 165), (y + 2), 330, 12, _M.DIM, "center")
_M.btn(OR(ok, "알겠다"), ((_M.W / 2) - 70), ((y + n) + 14), 140, 32, _M.guard(function()
_M.closeM()
if T(next) then
next()
end
end), OBJ({c = _M.CORAL}, _K[9]))
end)
end
_M.face = function(id, x, y, w_, h, o, key)
return _M.pic(((((("f" .. S(id)) .. S(w_)) .. "x") .. S(h)) .. S(OR(key, ""))), x, y, w_, h, function(c)
local _t116 = c
local _t117 = id
local _t115 = o
if not T(_t115) then
_t115 = OBJ({}, nil)
end
return _M.V.portrait(_t116, _t117, _t115, nil)
end)
end
_M.radio = function(o, next)
_M.A.play("radio")
_M.open(function(t)
local x, n, c, y
_M.R(0, 0, _M.W, _M.H, "#0b0712")
x = ((_M.W / 2) - 200)
_M.box(x, 60, 92, 120, "#3a2850", _M.D.CHARS[_M.P.char].look.coat)
_M.face(_M.P.char, (x + 4), 64, 84, 112, OBJ({}, nil))
_M.tx(_M.D.CHARS[_M.P.char].name, (x + 106), 64, 15, _M.FG)
_M.tx(o.head, (x + 106), 86, 12, _M.DIM)
_M.u.fillStyle = _M.MINT
do
local i
i = 0
while true do
if not LT(i, 290) then break end
do
local q, a
q = (i / 290)
a = (((Msin((q * math.pi)) * (0.25 + (0.75 * Mabs(Msin(((t * 2.3) + (q * 5))))))) * Mexp(((-Mmax(0, (t - 5))) * 0.4))) + 0.05)
_M.u:fillRect(((x + 106) + i), (118 + Mround((((Msin(((q * 46) + (t * 13))) * Msin(((q * 17) - (t * 6)))) * a) * 14))), 2, 2)
end
i = (i + 2)
end
end
n = Mfloor((t * 34))
c = 0
y = 196
do
local _t118, _t119 = ITER(_M.wrap(o.text, 400, 15)), 0
while _t119 < _t118.n do
local l
l = _t118[_t119]
_t119 = _t119 + 1
do
local cut
cut = Mmax(0, Mmin(LEN(l), (n - c)))
_M.tx(slice(l, 0, cut), x, y, 15, _M.FG)
c = (c + LEN(l))
y = (y + 22)
end
end
end
_M.tx("누르면 넘어간다", (_M.W - 12), (_M.H - 18), 10, _M.DIM, "right")
_M.hit(0, 0, _M.W, _M.H, _M.guard(function()
_M.closeM()
next()
end))
end, OBJ({solid = 1}, _K[30]))
end
_M.title = function()
_M.scene = "title"
_M.run = nil
_M.A.ambient(false)
end
_M.cont = function()
local a
_M.P = _M.load()
if (not T(_M.P)) then
do return end
end
_M.run = nil
do
local _t120 = _M.P.away
if T(_t120) then
_t120 = _M.E.settleAway(_M.P)
end
a = _t120
end
_M.home()
if (not T(a)) then
do
return _M.after()
end
end
_M.tell("무전이 끊겼다 돌아왔다", ("정신을 차리니 은신처였다. " .. ((a.how == "dead") and "싸우거나 쫓기던 중이라 쓰러진 것으로 친다. 짐은 절반도 남지 않았다." or "조용할 때라 무사히 돌아왔다. 짐은 모두 그대로다.")), _M.after, "일어난다")
end
_M.story = function(next)
local z
z = find(_M.D.ZONES, function(q)
local _t121 = _M.P.zones[q.id].boss
if T(_t121) then
_t121 = (not T(_M.P.heard[q.id]))
end
return _t121
end)
if (not T(z)) then
do
return next()
end
end
_M.P.heard[z.id] = 1
_M.save()
_M.radio(OBJ({head = (S(_M.D.STORY[_M.P.char].name) .. " · " .. S(z.name)), text = _M.D.STORY[_M.P.char][z.id]}, _K[3]), function()
return _M.story(next)
end)
end
_M.after = function()
_M.home()
if T(_M.P.moved) then
_M.P.moved = nil
end
_M.growth(function()
_M.home()
_M.story(function()
if (T(_M.P.won) and (not T(_M.P.ended))) then
_M.win()
end
end)
end)
end
_M.home = function()
_M.scene = "home"
_M.run = nil
_M.A.ambient(false)
_M.save()
end
_M.TABS = ARR({[0] = ARR({[0] = "go", "탐사", ("boot")}, 3), ARR({[0] = "gear", "장비", ("bag")}, 3), ARR({[0] = "tree", "성장", ("bolt")}, 3), ARR({[0] = "dex", "도감", ("eye")}, 3), ARR({[0] = "fac", "시설", ("box")}, 3), ARR({[0] = "craft", "제작", ("fire")}, 3), (ARR({[0] = "me", "나", ("fist")}, 3))}, 7)
_M.canUp = function()
local n
n = _M.E.treePts(_M.P)
do
return (LT(0, n) and some(Object_values(_M.D.FIELDS), function(f)
return some(f.nodes, function(q)
local m
m = _M.E.treeNode(_M.P, q.id)
do
local _t122 = m.open
if T(_t122) then
_t122 = LT(m.rank, m.max)
end
local _t123 = _t122
if T(_t123) then
_t123 = LE(m.cost, n)
end
return _t123
end
end)
end))
end
end
_M.gdot = function()
return ((LEN(_M.E.twPend(_M.P)) > 0) or _M.canUp())
end
_M.dots = OBJ({}, nil)
_M.dotAt = (-9)
_M.calcDots = function()
if ((_M.clock - _M.dotAt) < 0.7) then
do return end
end
_M.dotAt = _M.clock
_M.dots = OBJ({gear = some(Object_keys(_M.D.SLOT), function(s)
local c
c = _M.E.gearOf(_M.P, s)
do
return some(_M.P.gear, function(g)
return (((g.slot == s) and (g ~= c)) and _M.E.better(_M.P, g))
end)
end
end), tree = _M.gdot(), dex = (LEN(_M.E.dexReady(_M.P)) > 0), fac = some(Object_keys(_M.D.FACILITIES), function(f)
return (LT(_M.P.fac[f], _M.D.FACILITIES[f].max) and _M.E.canPay(_M.P, _M.D.FACILITIES[f].cost[_M.P.fac[f]]))
end)}, _K[31])
end
_M.CX = function()
return 78
end
_M.CW = function()
return (_M.W - 86)
end
_M.PANE = OBJ({go = function(x, y, w_)
local aid, cw, zs
aid = (LT(0, _M.P.items.bandage) and 0 or MminV(3, _M.E.itemMax(_M.P, "bandage"), Mfloor((OR(_M.P.mats.cloth, 0) / 2))))
if T(aid) then
_M.box(x, y, w_, 34, _M.PAN, _M.CORAL)
_M.tx("붕대가 없다. 다쳐도 회복할 수 없다", (x + 10), (y + 11), 12, "#ffb8a6")
_M.cbtn(("붕대 " .. S(aid) .. "개"), OBJ({cloth = (aid * 2)}, _K[32]), ((x + w_) - 126), (y + 4), 120, 25, function()
do
local i
i = 0
while true do
if not LT(i, aid) then break end
do
_M.E.craft(_M.P, "bandage")
end
i = i + 1
end
end
_M.A.play("loot")
_M.save()
end)
y = (y + 39)
end
if (not T(_M.P.ended)) then
local n, nx
n = LEN(filter(_M.D.ZONES, function(z)
local _t124 = z.part
if T(_t124) then
_t124 = _M.P.zones[z.id].boss
end
return _t124
end))
nx = find(_M.D.ZONES, function(z)
local _t125 = z.part
if T(_t125) then
_t125 = (not T(_M.P.zones[z.id].boss))
end
return _t125
end)
_M.box(x, y, w_, 36, "#0d0a14", "#2f6a5c")
forEach(_M.PARTS, function(d, i)
local h
h = _M.P.zones[_M.D.ZONES[i].id].boss
_M.box(((x + 6) + (i * 27)), (y + 6), 24, 24, (T(h) and "#1d3a34" or "#17121f"), (T(h) and _M.MINT or "#41384f"))
if T(h) then
_M.partIc(i, ((x + 9) + (i * 27)), (y + 9), 18)
end
end)
_M.pa((T(nx) and ("무전기 " .. S(n) .. "/5. 다음은 " .. S(nx.part) .. ", " .. S(nx.name) .. "에 있다") or "무전기가 다 모였다. 이제 송신탑이다"), (x + 150), (y + 11), (w_ - 160), 12, _M.FG)
y = (y + 41)
else
local n, ms, T_, h
n = _M.P.deep.cur
ms = _M.E.deepMods(n)
T_ = _M.D.DEEP
h = (72 + (LEN(ms) * 14))
_M.box(x, y, w_, h, "#0c1030", "#7d92ff")
_M.btn("◀", (x + 8), (y + 7), 28, 24, function()
_M.P.deep.cur = Mmax(1, (n - 1))
end, OBJ({off = LE(n, 1)}, _K[10]))
_M.tx(("깊은 밤 " .. S(n)), (x + 92), (y + 11), 15, "#c9d4ff", "center")
_M.btn("▶", (x + 148), (y + 7), 28, 24, function()
_M.P.deep.cur = Mmin((_M.P.deep.best + 1), (n + 1))
end, OBJ({off = LT(_M.P.deep.best, n)}, _K[10]))
_M.tx(("되살아난 우두머리. 적 레벨 " .. S(Mround((T_.lv + (T_.lvUp * n)))) .. " · 최고 " .. S(OR(_M.P.deep.best, "없음"))), (x + 190), (y + 13), 12, _M.DIM)
forEach(ms, function(k, i)
return _M.tx((S(_M.D.DEEP_MODS[k].name) .. "  " .. S(_M.D.DEEP_MODS[k].desc)), (x + 10), ((y + 37) + (i * 14)), 10, "#ffb0a0")
end)
forEach(_M.E.deepZones(_M.P, n), function(z, i)
return _M.btn(_M.D.ZONES[z].name, ((x + 8) + (i * ((w_ - 8) / 2))), ((y + h) - 32), ((w_ - 24) / 2), 26, function()
return _M.go_(z, OBJ({deep = _M.P.deep.cur}, _K[33]))
end, OBJ({c = _M.CORAL}, _K[9]))
end)
y = (y + (h + 5))
end
cw = ((w_ - 6) / 2)
zs = sort(map(_M.D.ZONES, function(z, i)
return i
end), function(a, b)
local _t126 = (_M.E.zoneOpen(_M.P, b) - _M.E.zoneOpen(_M.P, a))
if not T(_t126) then
_t126 = (T(_M.E.zoneOpen(_M.P, a)) and (b - a) or (a - b))
end
return _t126
end)
forEach(zs, function(i, j)
local z, o, s, X, Y, r, m
z = _M.D.ZONES[i]
o = _M.E.zoneOpen(_M.P, i)
s = _M.P.zones[z.id]
X = (x + (MOD(j, 2) * (cw + 6)))
Y = (y + (Mfloor((j / 2)) * 128))
r = (z.lv - _M.P.lv)
_M.box(X, Y, cw, 123, _M.PAN, (T(o) and "#4a4058" or "#2a2433"))
_M.u.globalAlpha = (T(o) and 1 or 0.35)
_M.pic((("z" .. S(i)) .. S(Mround(cw))), (X + 2), (Y + 2), (cw - 4), 72, function(c)
return _M.V.thumb(c, i)
end)
_M.u.globalAlpha = 1
_M.box((X + 7), (Y + 7), 40, 15, "#fff")
_M.tx(("Lv " .. S(z.lv)), (X + 27), (Y + 9), 12, _M.INK, "center")
if (r > 0) then
_M.box((X + 51), (Y + 7), ((r > 2) and 58 or 32), 15, _M.CORAL)
_M.tx(((r > 2) and "매우 위험" or "위험"), ((X + 51) + ((r > 2) and 29 or 16)), (Y + 9), 12, _M.INK, "center")
end
_M.tx(z.name, (X + 9), (Y + 50), 24, "#fff", "left", "#c51f1a")
_M.tx((T(s.boss) and "확보함 · 정예가 지킨다" or ("우두머리 " .. S(_M.D.BOSSES[z.boss].name))), (X + 9), (Y + 79), 12, (T(s.boss) and _M.MINT or "#ffb8a6"))
m = slice(sort(Object_entries(z.loot), function(a, b)
return (b[1] - a[1])
end), 0, 3)
forEach(m, function(q, k)
return _M.ic(_M.D.MICON[q[0]], (((X + cw) - 22) - (k * 18)), (Y + 77), 14, _M.D.MATS[q[0]].color)
end)
_M.btn((T(o) and "출발" or (S(_M.D.ZONES[Mmax(0, (i - 1))].name) .. " 우두머리 먼저")), (X + 7), (Y + 95), (cw - 14), 22, function()
return _M.orders(i)
end, OBJ({c = (T(o) and _M.CORAL or nil), off = (not T(o))}, _K[8]))
end)
do
return (y + (3 * 128))
end
end, gear = function(x, y, w_)
local X, bw, Y, cur, rest
_M.doll(x, y, 180, _M.P.gear)
X = (x + 188)
bw = (w_ - 188)
_M.btn("가장 강한 것 착용", X, y, ((bw / 2) - 3), 24, function()
do
local _t127 = Object_keys(_M.D.SLOT)
for _t128 = 0, _t127.n - 1 do
local s = _t127[_t128]
do
local q
q = _M.E.bestOf(_M.P, s)[0]
if T(q) then
_M.E.equip(_M.P, q)
end
end
end
end
_M.A.play("gear")
_M.save()
end)
_M.btn("낮은 등급 분해", ((X + (bw / 2)) + 3), y, ((bw / 2) - 3), 24, function()
do
local _t129, _t130 = ITER(slice(_M.P.gear)), 0
while _t130 < _t129.n do
local q
q = _t129[_t130]
_t130 = _t130 + 1
do
local c
c = _M.E.gearOf(_M.P, q.slot)
if (((LT(q.rar, 2) and T(c)) and (c ~= q)) and (not T(_M.E.better(_M.P, q)))) then
_M.E.salvage(_M.P, q)
end
end
end
end
_M.A.play("loot")
_M.save()
end)
Y = (y + 30)
cur = _M.E.gearOf(_M.P, _M.gs)
rest = filter(_M.E.bestOf(_M.P, _M.gs), function(g)
return (g ~= cur)
end)
_M.tx((S(_M.D.SLOT[_M.gs].name) .. " · 보관 " .. S(LEN(rest)) .. "개"), X, Y, 12, _M.DIM)
Y = (Y + 16)
if T(cur) then
Y = _M.gcard(cur, X, Y, bw, 1)
end
do
local _t131, _t132 = ITER(rest), 0
while _t132 < _t131.n do
local g
g = _t131[_t132]
_t132 = _t132 + 1
do
Y = _M.gcard(g, X, Y, bw, 0)
end
end
end
if ((not T(cur)) and (not TN(LEN(rest)))) then
Y = _M.pa("이 부위에 찰 것이 없다. 사물함과 금고에서 잘 나온다.", X, Y, bw, 12, _M.DIM)
end
do
return Mmax(Y, (y + 270))
end
end, tree = function(x, y, w_)
return _M.grow(x, y, w_, true)
end, dex = function(x, y, w_)
return _M.dexP(x, y, w_)
end, fac = function(x, y, w_)
local cw
cw = ((w_ - 6) / 2)
forEach(Object_entries(_M.D.FACILITIES), function(_t133, i)
local k, f
k = _t133[0]
f = _t133[1]
local l, X, Y
l = _M.P.fac[k]
X = (x + (MOD(i, 2) * (cw + 6)))
Y = (y + (Mfloor((i / 2)) * 97))
_M.box(X, Y, cw, 92, _M.PAN, "#3a3248")
_M.tx(f.name, (X + 10), (Y + 8), 15, _M.FG)
do
local j
j = 0
while true do
if not LT(j, f.max) then break end
do
_M.R((((X + cw) - 14) - (((f.max - 1) - j) * 11)), (Y + 12), 8, 8, (LT(j, l) and _M.MINT or "#41384f"))
end
j = j + 1
end
end
_M.tx(("지금: " .. S(f.desc[l])), (X + 10), (Y + 29), 12, _M.DIM)
if LT(l, f.max) then
_M.tx(("다음: " .. S(f.desc[(l + 1)])), (X + 10), (Y + 44), 12, "#d8f5ec")
_M.cbtn("높이기", f.cost[l], (X + 8), (Y + 62), (cw - 16), 24, function()
if T(_M.E.upgradeFacility(_M.P, k)) then
_M.A.play("level")
_M.save()
end
end)
else
_M.tx("다 갖췄다", (X + 10), (Y + 66), 12, _M.MINT)
end
end)
do
return (y + (3 * 97))
end
end, craft = function(x, y, w_)
local cw, Y, X
cw = ((w_ - 6) / 2)
forEach(Object_entries(_M.D.CRAFTS), function(_t134, i)
local k, c
k = _t134[0]
c = _t134[1]
local m, have, full, X, Y
do
local _t135
if T(c.max) then
_t135 = _M.E.itemMax(_M.P, k)
else
_t135 = 0
end
m = _t135
end
do
local _t138
if (k == "mind") then
_t138 = _M.P.rerolls
else
local _t137 = _M.P.items
local _t136 = c.as
if not T(_t136) then
_t136 = k
end
_t138 = _t137[_t136]
end
have = _t138
end
full = ((not (not T(m))) and LE(m, have))
X = (x + (MOD(i, 2) * (cw + 6)))
Y = (y + (Mfloor((i / 2)) * 82))
_M.box(X, Y, cw, 77, _M.PAN, "#3a3248")
_M.tx((S(c.name) .. (T(m) and (" " .. S(have) .. "/" .. S(m)) or ((k == "crate") and (" 보장까지 " .. S((7 - _M.P.pity))) or ""))), (X + 10), (Y + 7), 15, _M.FG)
do
local _t140 = ((k == "crate") and "무작위 장비 1개. 7번 안에 걸작 이상이 나온다" or c.desc)
local _t139 = c.as
if not T(_t139) then
_t139 = k
end
_M.pa(((S(_t140) .. ((_t139 == "bandage") and (" (" .. S(_M.E.healAmt(_M.P)) .. ")") or "")) .. ""), (X + 10), (Y + 25), (cw - 20), 10, _M.DIM)
end
if T(full) then
_M.btn("가득 참", (X + 8), (Y + 50), (cw - 16), 22, nil, OBJ({off = 1}, _K[10]))
else
_M.cbtn("만들기", c.cost, (X + 8), (Y + 50), (cw - 16), 22, function()
local r
r = _M.E.craft(_M.P, k)
if (T(r) and (k == "crate")) then
_M.crate(r)
else
if T(r) then
_M.A.play("loot")
end
end
_M.save()
end)
end
end)
Y = (y + (82 * 3))
X = ((x + cw) + 6)
_M.trade(X, Y, cw)
do
return ((y + (82 * 4)) + 20)
end
end, me = function(x, y, w_)
local s, c, cw, X, rows, Y, cs, q, Z, M, job, ds, dh, can, lg
s = _M.E.stats(_M.P)
c = _M.E.respecCost(_M.P)
cw = ((w_ - 6) / 2)
X = ((x + cw) + 6)
rows = ARR({[0] = ARR({[0] = "체력", (s.hp)}, 2), ARR({[0] = "공격력", (_M.pc(s.atk))}, 2), ARR({[0] = "공격 속도", (_M.pc(s.aspd))}, 2), ARR({[0] = "치명타", (_M.pc(s.crit))}, 2), ARR({[0] = "치명 피해", (("+" .. S(_M.pc(s.cdmg))))}, 2), ARR({[0] = "피해 감소", (_M.pc(s.armor))}, 2), ARR({[0] = "이동 속도", (_M.pc(s.spd))}, 2), ARR({[0] = "행운", (_M.pc(s.luck))}, 2), ARR({[0] = "가방", ((S(s.bag) .. "칸"))}, 2), (ARR({[0] = "발화 / 감전", (((S(_M.pc(s.burn)) .. " / ") .. S(_M.pc(s.shock))))}, 2))}, 10)
_M.box(x, y, cw, (26 + (LEN(rows) * 14)), _M.PAN, "#3a3248")
_M.tx("능력치", (x + 10), (y + 7), 15, _M.FG)
forEach(rows, function(r, i)
_M.tx(r[0], (x + 10), ((y + 26) + (i * 14)), 10, _M.DIM)
_M.tx(S(r[1]), ((x + cw) - 10), ((y + 26) + (i * 14)), 10, _M.FG, "right")
end)
Y = ((y + 32) + (LEN(rows) * 14))
cs = Object_entries(_M.P.cards)
_M.box(x, Y, cw, (28 + (Mmax(1, (LEN(cs) + LEN(_M.P.evos))) * 14)), _M.PAN, "#3a3248")
_M.tx("능력 카드", (x + 10), (Y + 7), 15, _M.FG)
q = (Y + 26)
do
local _t141, _t142 = ITER(cs), 0
while _t142 < _t141.n do
local k, n
local _t143 = _t141[_t142]
k = _t143[0]
n = _t143[1]
_t142 = _t142 + 1
do
local bn, gc
do
local _t144 = _M.P.cg
if T(_t144) then
_t144 = _M.P.cg[k]
end
bn = OR(_t144, 0)
end
gc = _M.D.GRADE[(((bn / n) >= 1.4) and 3 or (((bn / n) >= 0.8) and 2 or (LT(0, bn) and 1 or 0)))].color
_M.tx(_M.D.CARDS[k].name, (x + 10), q, 10, gc)
_M.tx(join(slice(map(_M.cardRows(k, 0, _M.E.cardN(_M.P, k)), function(r)
return r[2]
end), 0, 2), " "), (x + 82), q, 10, _M.DIM)
_M.tx((S(n) .. "/" .. S(_M.D.CARDS[k].max)), ((x + cw) - 10), q, 10, _M.FG, "right")
q = (q + 14)
end
end
end
do
local _t145, _t146 = ITER(_M.P.evos), 0
while _t146 < _t145.n do
local k
k = _t145[_t146]
_t146 = _t146 + 1
do
_M.tx(_M.D.EVOS[k].name, (x + 10), q, 10, _M.GOLD)
_M.tx("진화", ((x + cw) - 10), q, 10, _M.GOLD, "right")
q = (q + 14)
end
end
end
if (not TN(LEN(cs))) then
_M.tx("레벨이 오르면 고른다", (x + 10), q, 10, _M.DIM)
q = (q + 14)
end
Y = (q + 8)
Z = y
do
local _t147
if T(_M.P.jobs[0]) then
_t147 = _M.D.MOVES[_M.D.JOBS[_M.P.jobs[0]].move]
else
_t147 = _M.D.MOVES.base
end
M = _t147
end
job = OR(join(map(_M.P.jobs, function(j)
return _M.D.JOBS[j].name
end), " → "), "5레벨에 첫 직업을 고른다")
ds = (S(M.name) .. ". " .. S(M.tip) .. (T(_M.P.jobs[1]) and (". " .. S(_M.D.JOBS[_M.P.jobs[1]].tip)) or "") .. (T(_M.P.minor) and ("\n부전공 " .. S(_M.D.MINOR[_M.P.minor].name) .. ". " .. S(_M.D.MINOR[_M.P.minor].desc)) or ""))
dh = _M.ph(ds, (cw - 20), 10)
_M.box(X, Z, cw, (46 + dh), _M.PAN, "#3a3248")
_M.tx("직업", (X + 10), (Z + 7), 15, _M.FG)
_M.tx(job, (X + 10), (Z + 25), 12, _M.GOLD)
_M.pa(ds, (X + 10), (Z + 41), (cw - 20), 10, _M.DIM)
Z = (Z + (52 + dh))
_M.box(X, Z, cw, (24 + (LEN(Object_keys(_M.D.EVOS)) * 14)), _M.PAN, "#3a3248")
_M.tx("진화 조합", (X + 10), (Z + 6), 12, _M.FG)
forEach(Object_entries(_M.D.EVOS), function(_t148, i)
local k, v
k = _t148[0]
v = _t148[1]
_M.tx(v.name, (X + 10), ((Z + 23) + (i * 14)), 10, (includes(_M.P.evos, k) and _M.GOLD or _M.FG))
_M.tx(join(map(v.from, function(f)
return (S(_M.D.CARDS[f].name) .. " " .. S(OR(_M.P.cards[f], 0)) .. "/" .. S(v.need))
end), " + "), ((X + cw) - 8), ((Z + 23) + (i * 14)), 10, _M.DIM, "right")
end)
Z = (Z + (30 + (LEN(Object_keys(_M.D.EVOS)) * 14)))
_M.box(X, Z, cw, 78, _M.PAN, "#3a3248")
_M.tx("다시 고르기", (X + 10), (Z + 7), 12, _M.FG)
can = (LEN(Object_keys(_M.P.cards)) > 0)
_M.cbtn("카드만", c, (X + 8), (Z + 23), (cw - 16), 23, function()
if T(_M.E.respec(_M.P, false)) then
_M.save()
_M.growth(_M.home)
end
end, (not can))
_M.cbtn("직업까지", c, (X + 8), (Z + 49), (cw - 16), 23, function()
if T(_M.E.respec(_M.P, true)) then
_M.save()
_M.growth(_M.home)
end
end, (not TN(LEN(_M.P.jobs))))
Z = (Z + 84)
_M.btn((T(_M.A.mute) and "소리 켜기" or "소리 끄기"), X, Z, ((cw / 2) - 3), 26, function()
_M.A.toggle()
root.STORE.wr("mute", (T(_M.A.mute) and "1" or "0"))
end)
_M.btn("전체 화면", ((X + (cw / 2)) + 3), Z, ((cw / 2) - 3), 26, function()
return root.FULL()
end)
Z = (Z + 31)
_M.btn("사람 바꾸기", X, Z, cw, 26, function()
_M.save()
_M.sel = _M.P.char
_M.title()
end)
Z = (Z + 32)
lg = filter(_M.D.ZONES, function(z)
return _M.P.heard[z.id]
end)
do
local _t149, _t150 = ITER(lg), 0
while _t150 < _t149.n do
local z
z = _t149[_t150]
_t150 = _t150 + 1
do
local t, h, T_
t = _M.D.STORY[_M.P.char][z.id]
h = _M.ph(t, (w_ - 20), 10)
T_ = Mmax(Y, Z)
_M.box(x, T_, w_, (h + 24), _M.PAN, "#3a3248")
_M.tx(("무전 기록 · " .. S(z.name)), (x + 10), (T_ + 5), 10, _M.MINT)
_M.pa(t, (x + 10), (T_ + 19), (w_ - 20), 10, _M.DIM)
do
Z = ((T_ + h) + 29)
local _t151 = Z
Y = _t151
end
end
end
end
do
return Mmax(Y, Z)
end
end}, _K[34])
_M.partIc = function(i, x, y, s)
_M.u:save()
_M.u:translate(x, y)
_M.u:scale((s / 46), (s / 46))
_M.u.strokeStyle = _M.MINT
_M.u.lineWidth = 4
_M.u:beginPath()
local _ = (NewPath2D(_M.PARTS[i])).svg(_M.u)
_M.u:stroke()
_M.u:restore()
end
_M.tg = nil
_M.tt = "cloth"
_M.trade = function(x, y, w_)
local ks, s, row
ks = Object_keys(_M.D.MATS)
if ((not T(_M.tg)) or LT(OR(_M.P.mats[_M.tg], 0), _M.D.TRADE)) then
_M.tg = sort(slice(ks), function(a, b)
return (OR(_M.P.mats[b], 0) - OR(_M.P.mats[a], 0))
end)[0]
end
if (_M.tt == _M.tg) then
_M.tt = filter(ks, function(k)
return (k ~= _M.tg)
end)[0]
end
_M.box(x, y, w_, 100, _M.PAN, "#3a3248")
_M.tx("이웃과 바꾸기", (x + 10), (y + 7), 12, _M.FG)
s = ((w_ - 16) / 8)
row = function(Y, cur, set_, dis)
return forEach(ks, function(k, i)
local X, on, d
X = ((x + 8) + (i * s))
on = (k == cur)
d = dis(k)
_M.box(X, Y, (s - 2), 22, (on and _M.PAN2 or "#100c17"), (on and _M.GOLD or "#2a2433"))
_M.ic(_M.D.MICON[k], (X + ((s - 16) / 2)), (Y + 4), 14, (T(d) and "#4a4058" or _M.D.MATS[k].color))
if (not T(d)) then
_M.hit(X, Y, (s - 2), 22, function()
return set_(k)
end)
end
end)
end
row((y + 23), _M.tg, function(k)
_M.tg = k
local _t152 = _M.tg
return _t152
end, function(k)
return LT(OR(_M.P.mats[k], 0), _M.D.TRADE)
end)
row((y + 48), _M.tt, function(k)
_M.tt = k
local _t153 = _M.tt
return _t153
end, function(k)
return (k == _M.tg)
end)
do
local _t156 = (S(_M.D.MATS[_M.tg].name) .. " " .. S(_M.D.TRADE) .. " → " .. S(_M.D.MATS[_M.tt].name) .. " 1")
local _t157 = (x + 8)
local _t158 = (y + 74)
local _t159 = (w_ - 16)
local _t155 = LT(OR(_M.P.mats[_M.tg], 0), _M.D.TRADE)
local _t154
if LT(OR(_M.P.mats[_M.tg], 0), _M.D.TRADE) then
_t154 = nil
else
_t154 = _M.CORAL
end
_M.btn(_t156, _t157, _t158, _t159, 21, function()
if T(_M.E.trade(_M.P, _M.tg, _M.tt)) then
_M.A.play("loot")
_M.save()
end
end, OBJ({off = _t155, c = _t154}, _K[35]))
end
end
_M.gs = "melee"
_M.LEFT = ARR({[0] = "head", "armor", "hands", ("melee")}, 4)
_M.RIGHT = ARR({[0] = "charm", "legs", "feet", ("gun")}, 4)
_M.doll = function(x, y, w_, pool)
local k
_M.box(x, y, w_, 262, "#1b1428", "#3a3248")
k = (JSON_stringify(_M.P.eq) + LEN(_M.P.jobs))
_M.pic((("doll" .. S(k)) .. S(w_)), (x + 44), (y + 44), (w_ - 88), 180, function(c)
local q
q = _M.E.gearOf(_M.P, "melee")
do
local _t164 = c
local _t165 = _M.P.char
local _t162 = _M.D.MELEE[q.base].look
local _t160 = _M.P.jobs[0]
if T(_t160) then
_t160 = _M.D.JOBS[_M.P.jobs[0]].color
end
local _t163 = _t160
local _t161 = _M.P.jobs[1]
if T(_t161) then
_t161 = _M.D.JOBS[_M.P.jobs[1]].color
end
_M.V.portrait(_t164, _t165, OBJ({wep = _t162, job = _t163, job2 = _t161}, _K[36]), OBJ({look = _M.V.look(_M.P)}, _K[37]))
end
end)
forEach(ARR({[0] = _M.LEFT, (_M.RIGHT)}, 2), function(l, c)
return forEach(l, function(s, i)
local X, Y, g, on
X = (x + (T(c) and (w_ - 46) or 4))
Y = ((y + 5) + (i * 64))
g = _M.E.gearOf(_M.P, s)
on = (_M.gs == s)
if T(g) then
_M.gi(g, X, Y, 42)
else
_M.box(X, Y, 42, 42, "#0d0a14", "#41384f")
_M.ic(s, (X + 10), (Y + 10), 22, "#41384f")
end
if on then
_M.R((X - 1), (Y - 1), 44, 2, "#fff")
_M.R((X - 1), (Y + 41), 44, 2, "#fff")
_M.R((X - 1), (Y - 1), 2, 44, "#fff")
_M.R((X + 41), (Y - 1), 2, 44, "#fff")
end
if (T(g) and T(g.plus)) then
_M.tx(("+" .. S(g.plus)), (X + 39), (Y + 29), 10, _M.GOLD, "right", _M.INK)
end
_M.tx(_M.D.SLOT[s].name, (X + 21), (Y + 45), 10, (on and "#fff" or _M.DIM), "center")
if some(pool, function(q)
return ((q.slot == s) and _M.E.better(_M.P, q))
end) then
_M.box((X + 34), (Y + 2), 6, 6, _M.CORAL)
end
_M.hit(X, Y, 42, 58, function()
_M.gs = s
_M.A.play("ui")
end)
end)
end)
end
_M.diffs = function(g, x, y, w_)
local d, q, dn, X
d = _M.E.diff(_M.P, _M.E.withGear(_M.P, g))
q = slice(d, 0, 4)
dn = find(d, function(a)
return (not T(a.up))
end)
if (T(dn) and (not includes(q, dn))) then
q = concat(slice(q, 0, 3), dn)
end
X = x
do
local _t166, _t167 = ITER(q), 0
while _t167 < _t166.n do
local a
a = _t166[_t167]
_t167 = _t167 + 1
do
local s, l
s = (S(a.name) .. " " .. S(a.a) .. "→" .. S(a.b))
l = (_M.tw(s, 10) + 10)
if (LT((x + w_), (X + l)) and LT(x, X)) then
X = x
y = (y + 13)
end
_M.tx(s, X, y, 10, (T(a.up) and "#7fe08a" or "#ff8a78"))
X = (X + l)
end
end
end
do
local _t168
if TN(LEN(q)) then
_t168 = (y + 13)
else
_t168 = y
end
return _t168
end
end
_M.gcard = function(g, x, y, w_, eq, field)
local r, gd, A0, pk, uq, iw, h, Y, by, bw
r = _M.D.RARITY[g.rar]
do
local _t169
if (g.slot == "gun") then
_t169 = _M.D.GUN[g.base]
else
_t169 = nil
end
gd = _t169
end
A0 = join(map(g.aff, _M.affT), " · ")
pk = (T(gd) and (S(gd.cls) .. " " .. S(gd.cal) .. ". " .. S(gd.tip)) or _M.D.PERK[g.base])
do
local _t170
if T(g.u) then
_t170 = _M.D.UNIQUES[g.u].desc
else
_t170 = ""
end
uq = _t170
end
iw = (w_ - 58)
do
local _t171
if T(A0) then
_t171 = _M.ph(A0, iw, 10)
else
_t171 = 0
end
local _t173 = (34 + _t171)
local _t172
if T(pk) then
_t172 = _M.ph(pk, iw, 10)
else
_t172 = 0
end
local _t175 = (_t173 + _t172)
local _t174
if T(uq) then
_t174 = _M.ph(uq, iw, 10)
else
_t174 = 0
end
h = ((_t175 + _t174) + (T(eq) and 0 or 27))
end
h = (Mmax(50, h) + ((T(field) and T(eq)) and 2 or 30))
do
local _t177 = x
local _t178 = y
local _t179 = w_
local _t180 = h
local _t181 = (T(eq) and "#1f1a2b" or _M.PAN)
local _t176
if T(eq) then
_t176 = r.color
else
_t176 = "#3a3248"
end
_M.box(_t177, _t178, _t179, _t180, _t181, _t176)
end
_M.gi(g, (x + 8), (y + 8), 38)
Y = (y + 6)
_M.tx((S(_M.uname(g)) .. (T(g.plus) and (" +" .. S(g.plus)) or "")), (x + 52), Y, 12, r.color)
if T(eq) then
_M.tx("착용 중", ((x + w_) - 8), Y, 10, _M.MINT, "right")
else
local v
v = _M.gainN(g)
_M.tx(_M.gainTx(g), ((x + w_) - 8), Y, 10, (LT(0, v) and _M.MINT or _M.DIM), "right")
end
Y = (Y + 15)
_M.tx((S(r.name) .. " · " .. S(_M.gearLine(g))), (x + 52), Y, 10, _M.DIM)
Y = (Y + 13)
if T(A0) then
Y = _M.pa(A0, (x + 52), Y, iw, 10, "#cfc4d8")
end
if T(pk) then
Y = _M.pa(pk, (x + 52), Y, iw, 10, "#ffd98a")
end
if T(uq) then
Y = _M.pa(uq, (x + 52), Y, iw, 10, "#ffb13d")
end
if (not T(eq)) then
_M.diffs(g, (x + 52), Y, iw)
end
by = ((y + h) - 28)
bw = ((w_ - 22) / 2)
if T(field) then
if (not T(eq)) then
_M.btn("착용", (x + 8), by, (w_ - 16), 22, function()
if T(_M.run:wear(g)) then
_M.A.play("gear")
end
end, OBJ({c = (LE(0, _M.gainN(g)) and _M.CORAL or nil)}, _K[9]))
end
do
return ((y + h) + 5)
end
end
if T(eq) then
if LT(g.plus, _M.E.plusMax(_M.P)) then
_M.cbtn("강화", _M.E.plusCost(g), (x + 8), by, bw, 22, function()
if T(_M.E.enhance(_M.P, g)) then
_M.A.play("loot")
_M.save()
end
end)
else
_M.btn((LT(_M.P.fac.bench, 3) and "작업대가 낮다" or "최대 강화"), (x + 8), by, bw, 22, nil, OBJ({off = 1}, _K[10]))
end
if TN(LEN(g.aff)) then
_M.btn((T(_M.P.fac.bench) and "한 줄 바꾸기" or "작업대 1부터"), ((x + 14) + bw), by, bw, 22, function()
return _M.modify(g)
end, OBJ({off = (not T(_M.P.fac.bench))}, _K[10]))
end
else
_M.btn("착용", (x + 8), by, bw, 22, function()
_M.E.equip(_M.P, g)
_M.A.play("gear")
_M.save()
end, OBJ({c = (LE(0, _M.gainN(g)) and _M.CORAL or nil)}, _K[9]))
_M.btn("분해", ((x + 14) + bw), by, bw, 22, function()
local f
f = function()
_M.E.salvage(_M.P, g)
_M.A.play("loot")
_M.save()
end
if LE(3, g.rar) then
_M.ask("분해할까?", (S(_M.uname(g)) .. ". 되돌릴 수 없다"), "분해", f)
else
f()
end
end)
end
do
return ((y + h) + 5)
end
end
_M.modify = function(g)
return _M.open(function()
local y, a, c
y = _M.head("한 줄 바꾸기", _M.gname(g), 40)
do
local _t182 = g.mod
if T(_t182) then
_t182 = g.mod.a
end
a = _t182
end
c = _M.E.modCost(g)
if T(a) then
forEach(ARR({[0] = ARR({[0] = g.aff[g.mod.i], "지금", (false)}, 3), (ARR({[0] = a, "새로 뽑은 줄", (true)}, 3))}, 2), function(_t183, i)
local q, l, v
q = _t183[0]
l = _t183[1]
v = _t183[2]
return _M.btn(_M.affT(q), (((_M.W / 2) - 205) + (i * 210)), (y + 10), 200, 60, _M.guard(function()
_M.E.modPick(g, v)
_M.A.play("gear")
_M.save()
end), OBJ({c = (T(v) and _M.GOLD or nil), sub = l, sz = 15}, _K[38]))
end)
do return end
end
forEach(g.aff, function(q, i)
_M.btn(_M.affT(q), ((_M.W / 2) - 130), ((y + 4) + (i * 30)), 260, 26, _M.guard(function()
if T(_M.E.modRoll(_M.P, g, i)) then
_M.A.play("loot")
_M.save()
end
end), OBJ({off = (not (T(_M.E.modCan(_M.P, g, i)) and T(_M.E.canPay(_M.P, c))))}, _K[10]))
end)
y = (y + ((LEN(g.aff) * 30) + 10))
_M.tx("드는 재료", ((_M.W / 2) - 60), y, 12, _M.DIM)
_M.cost(c, ((_M.W / 2) + 6), y)
_M.btn("닫기", ((_M.W / 2) - 60), (y + 22), 120, 28, _M.guard(_M.closeM))
end)
end
_M.crate = function(g, h, extra, then_)
local all, last, nm, cl
all = flatMap(Object_values(_M.E.SLOTS), function(s)
return Object_values(_M.D[s])
end)
last = (-1)
nm = ""
cl = _M.FG
_M.open(function(t)
local r, end_, k, y, on
_M.R(0, 0, _M.W, _M.H, "rgba(8,5,13,.9)")
r = _M.D.RARITY[g.rar]
end_ = (0.9 + (g.rar * 0.25))
k = Mfloor((Mpow((Mmin(t, end_) / end_), 0.6) * (14 + (g.rar * 3))))
_M.head(OR(h, "수상한 상자"), OR(extra, ""), 44)
if LT(t, end_) then
if (k ~= last) then
last = k
nm = all[Mfloor((Mrandom() * LEN(all)))].name
cl = _M.D.RARITY[Mfloor((Mrandom() * 5))].color
_M.A.play("dry")
end
_M.tx(nm, (_M.W / 2), 140, 30, cl, "center", _M.INK)
do return end
end
if LE(0, last) then
last = (-2)
_M.A.play("gearDrop", OBJ({rar = g.rar}, _K[39]))
end
_M.gi(g, ((_M.W / 2) - 24), 96, 48)
_M.tx(_M.uname(g), (_M.W / 2), 152, 24, r.color, "center", _M.INK)
y = 184
_M.tx((S(r.name) .. " · " .. S(_M.gearLine(g))), (_M.W / 2), y, 12, _M.FG, "center")
y = (y + 18)
if TN(LEN(g.aff)) then
y = _M.pa(join(map(g.aff, _M.affT), " · "), ((_M.W / 2) - 220), y, 440, 12, _M.DIM, "center")
end
if T(g.u) then
y = _M.pa(_M.D.UNIQUES[g.u].desc, ((_M.W / 2) - 220), y, 440, 12, "#ffb13d", "center")
end
_M.tx(_M.gainTx(g), (_M.W / 2), y, 12, _M.MINT, "center")
on = (_M.E.gearOf(_M.P, g.slot) == g)
_M.btn((on and "끼고 있음" or "끼기"), ((_M.W / 2) - 150), 290, 145, 34, function()
_M.E.equip(_M.P, g)
_M.A.play("gear")
_M.save()
end, OBJ({off = on}, _K[10]))
_M.btn("받기", ((_M.W / 2) + 5), 290, 145, 34, function()
_M.closeM()
do
local _t184 = then_
if not T(_t184) then
_t184 = function()

end
end
_t184()
end
end, OBJ({c = _M.CORAL}, _K[9]))
end, OBJ({solid = 1}, _K[30]))
end
_M.sub = "sk"
_M.fd = nil
_M.nd = nil
_M.seeT = OBJ({}, nil)
_M.FI = OBJ({echo = "bomb", guard = "shield", haste = "swift", drain = "heart", chain = "bolt", refund = "clock", burn = "fire"}, _K[40])
_M.twI = function(t, w_)
local _t185
if LT(t, 2) then
_t185 = _M.D.TWIST[w_].icon
else
_t185 = _M.FI[w_]
end
return _t185
end
_M.KC = ARR({[0] = _M.MINT, "#ff9a3c", (_M.GOLD)}, 3)
_M.POS = OBJ({sword = ARR({[0] = ARR({[0] = 8, (88)}, 2), ARR({[0] = 32, (62)}, 2), ARR({[0] = 56, (30)}, 2), ARR({[0] = 86, (50)}, 2), (ARR({[0] = 78, (4)}, 2))}, 5), might = ARR({[0] = ARR({[0] = 50, (88)}, 2), ARR({[0] = 16, (58)}, 2), ARR({[0] = 84, (58)}, 2), ARR({[0] = 30, (18)}, 2), (ARR({[0] = 70, (12)}, 2))}, 5), aim = ARR({[0] = ARR({[0] = 6, (50)}, 2), ARR({[0] = 34, (50)}, 2), ARR({[0] = 62, (14)}, 2), ARR({[0] = 62, (84)}, 2), (ARR({[0] = 92, (50)}, 2))}, 5), live = ARR({[0] = ARR({[0] = 50, (90)}, 2), ARR({[0] = 12, (52)}, 2), ARR({[0] = 88, (52)}, 2), ARR({[0] = 30, (12)}, 2), (ARR({[0] = 70, (12)}, 2))}, 5), shade = ARR({[0] = ARR({[0] = 76, (88)}, 2), ARR({[0] = 38, (78)}, 2), ARR({[0] = 16, (42)}, 2), ARR({[0] = 42, (10)}, 2), (ARR({[0] = 78, (6)}, 2))}, 5), element = ARR({[0] = ARR({[0] = 50, (92)}, 2), ARR({[0] = 18, (66)}, 2), ARR({[0] = 80, (56)}, 2), ARR({[0] = 32, (24)}, 2), (ARR({[0] = 58, (2)}, 2))}, 5), loot = ARR({[0] = ARR({[0] = 8, (22)}, 2), ARR({[0] = 34, (80)}, 2), ARR({[0] = 52, (32)}, 2), ARR({[0] = 80, (82)}, 2), (ARR({[0] = 92, (16)}, 2))}, 5)}, _K[41])
_M.LK = ARR({[0] = ARR({[0] = 0, (1)}, 2), ARR({[0] = 1, (2)}, 2), ARR({[0] = 1, (3)}, 2), ARR({[0] = 2, (4)}, 2), (ARR({[0] = 3, (4)}, 2))}, 5)
_M.cat = "foe"
_M.pk = nil
_M.seen = function(c, k)
return LT(0, _M.E.dexN(_M.P, c, k))
end
_M.dpic = function(c, k, x, y, s)
local ok, col, i
ok = _M.seen(c, k)
if ((c == "foe") or (c == "boss")) then
do
return _M.pic(((("d" .. S(c)) .. S(k)) .. S(ok)), x, y, s, s, function(q)
return _M.V.dexPic(q, c, k, (not T(ok)))
end)
end
end
col = (T(ok) and ((c == "uniq") and "#ffb13d" or _M.FG) or "#3a3148")
if (c == "arm") then
if T(ok) then
_M.pic(("da" .. S(k)), ((x + (s / 2)) - 22), ((y + (s / 2)) - 22), 44, 44, function(q)
local _t187 = q
local _t186 = _M.D.MELEE[k]
if not T(_t186) then
_t186 = _M.D.GUN[k]
end
return _M.V.weaponIcon(_t187, _t186.look)
end)
else
_M.ic((T(_M.D.MELEE[k]) and "melee" or "gun"), ((x + (s / 2)) - 14), ((y + (s / 2)) - 14), 28, col)
end
do return end
end
do
local _t190
if (c == "skill") then
_t190 = OR(_M.SIC[k], "arc")
else
local _t189
if (c == "secret") then
_t189 = "eye"
else
local _t188
if (c == "uniq") then
_t188 = _M.D.UNIQUES[k].slot
else
_t188 = find(ARR({[0] = "head", "armor", "hands", "legs", "feet", ("charm")}, 6), function(q)
return _M.D[_M.E.SLOTS[q]][k]
end)
end
_t189 = _t188
end
_t190 = _t189
end
i = _t190
end
_M.ic(i, ((x + (s / 2)) - 14), ((y + (s / 2)) - 14), 28, col)
end
_M.card = function(x, y, w_, h, c, i, nm, ds, ft, fn, tag)
local d, k, Y, q
do
local _t191 = _M.down(x, y, w_, h)
if T(_t191) then
_t191 = _M.ready()
end
d = _t191
end
k = Mmin(1, ((_M.clock - _M.modal.at) * 6))
Y = ((y + Mround(((1 - k) * 30))) + (T(d) and 2 or 0))
_M.box(x, (Y + 3), w_, h, "#050308")
_M.box(x, Y, w_, h, _M.PAN, c)
_M.R((x + 2), (Y + 2), (w_ - 4), 50, c)
do
local a
a = 0
while true do
if not LT(a, (w_ - 8)) then break end
do
do
local b
b = 0
while true do
if not LT(b, 48) then break end
do
if (MOD(((a / 6) + (b / 6)), 2) == 0) then
_M.R(((x + 4) + a), ((Y + 4) + b), 1, 1, "rgba(0,0,0,.22)")
end
end
b = (b + 6)
end
end
end
a = (a + 6)
end
end
_M.ic(i, ((x + (w_ / 2)) - 18), (Y + 9), 36, _M.INK)
_M.tx(nm, (x + (w_ / 2)), (Y + 58), 15, _M.FG, "center")
q = _M.pa(ds, (x + 9), (Y + 79), (w_ - 18), 12, "#cfc4d8")
if T(ft) then
_M.pa(ft, (x + 9), (((Y + h) - 6) - _M.ph(ft, (w_ - 18), 10)), (w_ - 18), 10, _M.DIM)
end
if T(tag) then
_M.box((x + 6), (Y + 40), (w_ - 12), 15, _M.GOLD)
_M.tx(tag, (x + (w_ / 2)), (Y + 42), 10, _M.INK, "center")
end
_M.hit(x, y, w_, h, _M.guard(fn))
do
return q
end
end
_M.GL = OBJ({atk = ARR({[0] = "공격력", (1)}, 2), aspd = ARR({[0] = "공격 속도", (1)}, 2), crit = ARR({[0] = "치명타 확률", (1)}, 2), cdmg = ARR({[0] = "치명타 피해", (1)}, 2), hp = ARR({[0] = "최대 체력", (0)}, 2), armor = ARR({[0] = "피해 감소", (1)}, 2), spd = ARR({[0] = "이동 속도", (1)}, 2), streg = ARR({[0] = "기력 회복", (1)}, 2), stam = ARR({[0] = "최대 기력", (0)}, 2), search = ARR({[0] = "수색 속도", (1)}, 2), sxp = ARR({[0] = "수색 경험치", (1)}, 2), luck = ARR({[0] = "행운", (1)}, 2), bag = ARR({[0] = "가방 칸", (0)}, 2), leech = ARR({[0] = "처치 회복", (0)}, 2), hush = ARR({[0] = "소음 감소", (1)}, 2), sneak = ARR({[0] = "기습 피해", (1)}, 2), counter = ARR({[0] = "반격 피해", (1)}, 2), burn = ARR({[0] = "불붙일 확률", (1)}, 2), shock = ARR({[0] = "번개 확률", (1)}, 2), cdr = ARR({[0] = "재사용 감소", (1)}, 2), skl = ARR({[0] = "스킬 피해", (1)}, 2), fin = ARR({[0] = "마무리 피해", (1)}, 2)}, _K[42])
_M.GV = OBJ({ward = ARR({[0] = "보호막", "ward", ("%")}, 3), cut = ARR({[0] = "돌진 베기", "cut", ("%")}, 3), charge = ARR({[0] = "공짜 탄 피해", "charge", ("%")}, 3), focus = ARR({[0] = "스킬 단축", "focus", ("초")}, 3), boom = ARR({[0] = "폭발 확률", "boom", ("%")}, 3)}, _K[43])
_M.n1 = function(v)
return S((Mround((v * 10)) / 10))
end
_M.cardRows = function(c, a, b)
local st, o
st = _M.D.CARDS[c].st
o = ARR({}, 0)
do
local _t192 = Object_keys(st)
for _t193 = 0, _t192.n - 1 do
local k = _t192[_t193]
do
if T(_M.GV[k]) then
do
local _t195 = _M.GV[k][0]
local _t194
if LT(0, a) then
_t194 = (_M.n1(_M.D.CARD_VAL[_M.GV[k][1]](a)) + _M.GV[k][2])
else
_t194 = "없음"
end
push(o, ARR({[0] = _t195, _t194, ((_M.n1(_M.D.CARD_VAL[_M.GV[k][1]](b)) + _M.GV[k][2]))}, 3))
end
else
if T(_M.GL[k]) then
local f
f = function(n)
return (T(_M.GL[k][1]) and ("+" .. S(_M.n1(((st[k] * n) * 100))) .. "%") or ("+" .. S(_M.n1((st[k] * n)))))
end
do
local _t197 = _M.GL[k][0]
local _t196
if LT(0, a) then
_t196 = f(a)
else
_t196 = "0"
end
push(o, ARR({[0] = _t197, _t196, (f(b))}, 3))
end
end
end
end
end
end
do
return o
end
end
_M.gradeCard = function(x, y, w_, h, q, fn)
local c, G, Z, K, n, a, b, ev, d, k, Y, hi, yy
c = q.card
G = _M.D.GRADE[OR(q.gr, 0)]
Z = _M.D.CARDS[c]
K = _M.D.CARDK[c]
n = OR(_M.P.cards[c], 0)
a = _M.E.cardN(_M.P, c)
b = ((a + 1) + G.b)
ev = _M.E.evoHints(_M.P, c)[0]
do
local _t198 = _M.down(x, y, w_, h)
if T(_t198) then
_t198 = _M.ready()
end
d = _t198
end
k = Mmin(1, ((_M.clock - _M.modal.at) * 6))
Y = ((y + Mround(((1 - k) * 30))) + (T(d) and 2 or 0))
hi = LE(2, q.gr)
_M.box(x, (Y + 3), w_, h, "#050308")
if hi then
do
local _t200 = (x - 2)
local _t201 = (Y - 2)
local _t202 = (w_ + 4)
local _t203 = (h + 4)
local _t199
if (Msin((_M.clock * 6)) > 0) then
_t199 = G.color
else
_t199 = "#fff"
end
_M.box(_t200, _t201, _t202, _t203, _t199)
end
end
_M.box(x, Y, w_, h, _M.PAN, G.color)
_M.R((x + 2), (Y + 2), (w_ - 4), 46, G.color)
do
local i
i = 0
while true do
if not LT(i, (w_ - 8)) then break end
do
do
local j
j = 0
while true do
if not LT(j, 44) then break end
do
if (MOD(((i / 6) + (j / 6)), 2) == 0) then
_M.R(((x + 4) + i), ((Y + 4) + j), 1, 1, "rgba(0,0,0,.2)")
end
end
j = (j + 6)
end
end
end
i = (i + 6)
end
end
_M.ic(Z.icon, (x + 10), (Y + 7), 34, _M.INK)
_M.tx(G.name, ((x + w_) - 9), (Y + 7), 15, _M.INK, "right")
_M.stars((((x + w_) - 9) - ((q.gr + 1) * 10)), (Y + 32), 0, 0)
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
_M.box((((x + w_) - 48) + (i * 10)), (Y + 30), 8, 8, (LE(i, q.gr) and _M.INK or "rgba(0,0,0,.18)"))
end
i = i + 1
end
end
_M.tx(Z.name, (x + 10), (Y + 54), 15, _M.FG)
_M.tx(K[0], ((x + w_) - 9), (Y + 57), 10, G.color, "right")
yy = (Y + 76)
if T(K[1]) then
yy = (_M.pa(K[1], (x + 10), yy, (w_ - 20), 10, "#cfc4d8") + 3)
end
do
local _t204, _t205 = ITER(_M.cardRows(c, a, b)), 0
while _t205 < _t204.n do
local r
r = _t204[_t205]
_t205 = _t205 + 1
do
_M.tx(r[0], (x + 10), yy, 10, _M.DIM)
yy = (yy + 13)
_M.tx(r[1], (x + 14), yy, 12, "#8f8499")
_M.tx("→", (((x + 14) + _M.tw(r[1], 12)) + 5), yy, 12, _M.DIM)
do
local _t207 = r[2]
local _t208 = (((x + 14) + _M.tw(r[1], 12)) + 22)
local _t209 = yy
local _t206
if T(q.gr) then
_t206 = G.color
else
_t206 = _M.FG
end
_M.tx(_t207, _t208, _t209, 15, _t206)
end
yy = (yy + 20)
end
end
end
if (T(ev) and LE(ev.left, 1)) then
_M.box((x + 6), ((Y + h) - 36), (w_ - 12), 15, _M.GOLD)
_M.tx((S(_M.D.EVOS[ev.evo].name) .. " 진화 " .. (T(ev.left) and "1장 남음" or "준비 끝")), (x + (w_ / 2)), ((Y + h) - 34), 10, _M.INK, "center")
end
_M.tx((S((n + 1)) .. " / " .. S(Z.max) .. "번째"), (x + 10), ((Y + h) - 17), 10, _M.DIM)
_M.hit(x, y, w_, h, _M.guard(fn))
end
_M.evoSay = nil
_M.twist = function(q, done)
local o
_M.A.play("level")
o = _M.E.twOpts(q.id, q.t)
_M.open(function()
local y, w_, x0
y = _M.head((S(_M.D.SKILLS[q.id].name) .. " Lv " .. S(_M.D.SKLV.tiers[q.t])), "이 스킬을 어떻게 바꿀까. 성장에서 언제든 바꾼다", 30)
w_ = Mmin(190, ((_M.W - 40) / 3))
x0 = ((_M.W / 2) - (((w_ * LEN(o)) + (8 * (LEN(o) - 1))) / 2))
forEach(o, function(v, i)
return _M.card((x0 + (i * (w_ + 8))), (y + 6), w_, 190, (ARR({[0] = "#ff9a3c", "#7fd0ff", (_M.GOLD)}, 3))[i], _M.twI(q.t, v), _M.E.twName(q.id, q.t, v), _M.E.twDesc(q.id, q.t, v), "", function()
_M.E.twSet(_M.P, q.id, q.t, v)
_M.A.play("loot")
_M.save()
_M.growth(done)
end)
end)
end, OBJ({pick = 1}, _K[13]))
end
_M.flash = function(nm, s, c, i, next)
_M.A.play("job")
_M.open(function(t)
_M.R(0, 0, _M.W, _M.H, "#0b0712")
if LT(t, 0.25) then
_M.R(0, 0, _M.W, _M.H, ("rgba(255,255,255," .. S((1 - (t * 4))) .. ")"))
end
_M.ic(i, ((_M.W / 2) - 30), 90, 60, c)
_M.tx(nm, (_M.W / 2), 166, 48, c, "center", _M.INK)
_M.tx(s, (_M.W / 2), 228, 15, _M.FG, "center")
_M.hit(0, 0, _M.W, _M.H, _M.guard(next))
if LT(1.4, t) then
next()
end
end, OBJ({solid = 1}, _K[30]))
end
_M.minor = function(done)
_M.A.play("level")
_M.open(function()
local y, w_
y = _M.head("부전공", (S(_M.D.JOBS[_M.P.jobs[0]].name) .. "의 길에 다른 힘 하나를 섞는다"), 14)
w_ = Mmin(196, ((_M.W - 34) / 3))
forEach(Object_entries(_M.D.MINOR), function(_t210, i)
local k, m
k = _t210[0]
m = _t210[1]
local X, Y, d
X = (((_M.W / 2) - (((w_ * 3) + 14) / 2)) + (MOD(i, 3) * (w_ + 7)))
Y = ((y + 6) + (Mfloor((i / 3)) * 132))
d = ((T(_M.down(X, Y, w_, 126)) and T(_M.ready())) and 2 or 0)
_M.box(X, (Y + d), w_, 126, _M.PAN, m.color)
_M.R((X + 2), ((Y + 2) + d), (w_ - 4), 34, m.color)
_M.ic(m.icon, (X + 10), ((Y + 6) + d), 26, _M.INK)
_M.tx(m.name, (X + 44), ((Y + 12) + d), 15, _M.INK)
_M.pa(m.desc, (X + 9), ((Y + 44) + d), (w_ - 18), 12, "#cfc4d8")
_M.hit(X, Y, w_, 126, _M.guard(function()
_M.P.minor = k
_M.save()
_M.flash(m.name, (S(_M.D.JOBS[_M.P.jobs[0]].name) .. ", " .. S(m.name) .. "의 힘"), m.color, m.icon, function()
return _M.growth(done)
end)
end))
end)
end)
end
_M.jobs = function(done)
local c, pick
_M.A.play("level")
c = _M.E.jobChoices(_M.P)
pick = nil
_M.open(function(t)
local n, w_, x0
_M.R(0, 0, _M.W, _M.H, "#0b0712")
_M.head("어떻게 살아남을까", "", 8)
n = LEN(c)
w_ = Mmin(290, (((_M.W - 16) - ((n - 1) * 6)) / n))
x0 = ((_M.W / 2) - (((w_ * n) + (6 * (n - 1))) / 2))
forEach(c, function(j, i)
local J, K, M, X, on, y, st
J = _M.D.JOBS[j]
K = _M.D.SKILLS[J.skill]
do
local _t211
if T(J.move) then
_t211 = _M.D.MOVES[J.move]
else
_t211 = nil
end
M = _t211
end
X = (x0 + (i * (w_ + 6)))
on = (pick == j)
_M.box(X, 40, w_, 270, (on and _M.PAN2 or "#120e1a"), (on and "#fff" or J.color))
_M.pic((("job" .. S(j)) .. S(Mround(w_))), (X + 3), 43, (w_ - 6), 92, function(q)
return _M.V.jobStage(q, _M.P.char, concat(_M.P.jobs, j), t)
end, true)
_M.R((X + 3), 135, (w_ - 6), 2, J.color)
_M.ic(OR(_M.JIC[j], "arc"), (X + 8), 141, 20, J.color)
_M.tx(J.name, (X + 32), 143, 15, J.color)
if T(J.path) then
local l
l = (_M.tw(J.path, 10) + 8)
_M.box((((X + w_) - l) - 7), 144, l, 14, J.color)
_M.tx(J.path, (((X + w_) - 7) - (l / 2)), 145, 10, _M.INK, "center")
end
do
local _t212
if T(M) then
_t212 = M.tip
else
_t212 = J.tip
end
y = _M.pa(_t212, (X + 9), 165, (w_ - 18), 10, _M.FG)
end
y = _M.pa(("[" .. S(K.name) .. "] " .. S(K.desc)), (X + 9), (y + 4), (w_ - 18), 10, J.color)
st = join(filter(map(slice(Object_entries(J.st), 0, 3), function(_t213)
local k, v
k = _t213[0]
v = _t213[1]
local _t216
if T(_M.STN[k]) then
local _t215 = _M.STN[k]
local _t214
if LT(v, 1) then
_t214 = _M.pc(v)
else
_t214 = v
end
_t216 = (S(_t215) .. " +" .. S(_t214))
else
_t216 = ""
end
return _t216
end), G_Boolean), " · ")
_M.pa((S(st) .. (T(J.next) and ("\n12레벨: " .. join(map(J.next, function(q)
return _M.D.JOBS[q].name
end), " / ")) or "")), (X + 9), (y + 4), (w_ - 18), 10, _M.DIM)
_M.hit(X, 40, w_, 270, _M.guard(function()
pick = j
_M.A.play("ui")
end))
end)
_M.btn((T(pick) and (S(_M.D.JOBS[pick].name) .. "의 길로 간다") or "하나를 고른다"), ((_M.W / 2) - 120), 318, 240, 34, _M.guard(function()
local J, k
J = _M.D.JOBS[pick]
k = pick
_M.E.chooseJob(_M.P, k)
_M.save()
_M.flash(J.name, (S(_M.D.CHARS[_M.P.char].name) .. ", " .. S(J.name)), J.color, OR(_M.JIC[k], "arc"), function()
return _M.growth(done)
end)
end), OBJ({c = _M.CORAL, sz = 15, off = (not T(pick))}, _K[44]))
end, OBJ({solid = 1}, _K[30]))
end
_M.payT = function(n)
local w_
w_ = _M.D.ORDER_REWARD[n]
do
return ((T(w_.gear) and (S(_M.D.RARITY[w_.gear].name) .. " 이상 장비") or "장비") .. " 1개 · 경험치" .. (T(w_.reroll) and " · 다시 뽑기 1" or "") .. (T(w_.ammo) and (" · 탄약 " .. S(w_.ammo)) or ""))
end
end
_M.orders = function(zi)
local os, fee, up
os = _M.E.offers(_M.P, zi)
if (not TN(LEN(os))) then
do
return _M.go_(zi)
end
end
fee = _M.D.ORDER_FEE[zi]
up = false
_M.open(function()
local y, w_, can, Y
y = _M.head("오늘의 의뢰", (S(_M.D.ZONES[zi].name) .. ". 별이 많을수록 어렵고 보상이 좋다"), 14)
w_ = Mmin(200, ((_M.W - 34) / 3))
can = LE(fee, OR(_M.P.mats.parts, 0))
forEach(os, function(o, i)
local X, d, Y, q, pt
X = (((_M.W / 2) - (((w_ * 3) + 14) / 2)) + (i * (w_ + 7)))
d = ((T(_M.down(X, (y + 6), w_, 200)) and T(_M.ready())) and 2 or 0)
Y = ((y + 6) + d)
_M.box(X, Y, w_, 200, _M.PAPER, "#a8979f")
do
local k
k = 4
while true do
if not LT(k, (w_ - 4)) then break end
do
_M.R((X + k), (Y + 197), 4, 3, "#a8979f")
end
k = (k + 8)
end
end
q = _M.pa(_M.D.ORDERS[o.id].name, (X + 10), (Y + 9), (w_ - 20), 15, "#2a1d2c")
_M.stars((X + 10), (q + 1), o.star, 3)
q = _M.pa(("“" .. S(_M.E.orderText(o, zi, "say")) .. "”"), (X + 10), (q + 16), (w_ - 20), 12, "#6a5564")
_M.pa(_M.E.orderText(o, zi, "desc"), (X + 10), (q + 5), (w_ - 20), 12, "#2a1d2c")
pt = _M.payT((o.star + (T(up) and 1 or 0)))
_M.pa(pt, (X + 10), ((Y + 190) - _M.ph(pt, (w_ - 20), 10)), (w_ - 20), 10, "#b5342a")
_M.hit(X, (y + 6), w_, 200, _M.guard(function()
_M.closeM()
_M.go_(zi, OBJ({order = o, up = up}, _K[45]))
end))
end)
Y = (_M.H - 44)
_M.btn((T(up) and "웃돈 얹음" or "웃돈 얹기"), ((_M.W / 2) - 230), Y, 150, 36, function()
up = (not T(up))
_M.A.play("ui")
end, OBJ({off = (not can), c = (T(up) and _M.GOLD or nil), sub = (can and ("부품 " .. S(fee) .. " · 보상이 한 단계 오른다") or ("부품 " .. S(fee) .. "개 필요"))}, _K[46]))
_M.btn("의뢰 없이 간다", ((_M.W / 2) - 74), Y, 150, 36, _M.guard(function()
_M.closeM()
_M.go_(zi)
end))
_M.btn("돌아가기", ((_M.W / 2) + 82), Y, 150, 36, _M.guard(_M.closeM))
end)
end
_M.event = function(ev)
local v
v = _M.D.EVENTS[ev]
_M.open(function()
local eh, y
eh = (150 + _M.ph(v.text, 308, 12))
_M.box(((_M.W / 2) - 170), 76, 340, (eh + 12), _M.PAPER, "#a8979f")
y = _M.pa(v.name, ((_M.W / 2) - 154), 88, 308, 15, "#2a1d2c")
y = (_M.pa(v.text, ((_M.W / 2) - 154), (y + 4), 308, 12, "#6a5564") + 8)
forEach(ARR({[0] = "a", ("b")}, 2), function(k, i)
local o, ok
o = v[k]
ok = ((not T(o.cost)) or _M.E.canPay(_M.P, o.cost))
do
local _t221 = o.label
local _t222 = ((_M.W / 2) - 154)
local _t223 = (y + (i * 56))
local _t224 = _M.guard(function()
local s
if (not T(_M.run.evt)) then
do return end
end
s = _M.run:choose(k)
if (s == nil) then
do return end
end
_M.closeM()
_M.A.play("loot")
_M.say("", s, 2.2)
end)
local _t220 = (not T(ok))
local _t219 = (T(o.cost) and (join(map(Object_entries(o.cost), function(_t217)
local m, n
m = _t217[0]
n = _t217[1]
return (S(_M.D.MATS[m].name) .. " " .. S(n))
end), " ") .. " · ") or "")
local _t218
if T(ok) then
_t218 = o.note
else
_t218 = "모자란다"
end
_M.btn(_t221, _t222, _t223, 308, 48, _t224, OBJ({off = _t220, sub = (_t219 .. S(_t218)), sz = 15}, _K[47]))
end
end)
end)
end
_M.win = function()
local first, skip
_M.A.start()
_M.A.play("ending")
first = sort(filter(Object_keys(_M.S_.meta.cleared), function(k)
return (k ~= _M.P.char)
end), function(a, b)
return (_M.S_.meta.cleared[a] - _M.S_.meta.cleared[b])
end)[0]
if (not T(_M.S_.meta.cleared[_M.P.char])) then
_M.S_.meta.cleared[_M.P.char] = (_M.E.clearedN(_M.S_) + 1)
end
skip = 0
_M.open(function(t0)
local t, y
t = (t0 + skip)
_M.pic((("end" .. S(_M.P.char)) .. S(_M.W)), 0, 0, _M.W, _M.H, function(c)
return _M.V.ending(c, _M.P.char, t)
end, true)
_M.u.globalAlpha = Mmax(0, Mmin(1, ((t - 6.5) / 1.2)))
y = (LT(12, t) and 30 or 236)
do
local _t225, _t226 = ITER(_M.wrap(_M.D.ENDING[_M.P.char], (_M.W - 120), 15)), 0
while _t226 < _t225.n do
local l
l = _t225[_t226]
_t226 = _t226 + 1
do
_M.tx(l, (_M.W / 2), y, 15, "#fff", "center", _M.INK)
y = (y + 20)
end
end
end
_M.u.globalAlpha = Mmax(0, Mmin(1, (t - 8.6)))
if T(first) then
do
local _t227, _t228 = ITER(_M.wrap((S(_M.D.CHARS[first].name) .. " " .. S(_M.D.REPLY[first])), (_M.W - 120), 12)), 0
while _t228 < _t227.n do
local l
l = _t227[_t228]
_t228 = _t228 + 1
do
_M.tx(l, (_M.W / 2), (y + 4), 12, "#ffe9d2", "center", _M.INK)
y = (y + 16)
end
end
end
end
_M.u.globalAlpha = 1
if LE(t, 12) then
_M.tx("누르면 넘어간다", (_M.W - 10), (_M.H - 16), 10, _M.DIM, "right", _M.INK)
_M.hit(0, 0, _M.W, _M.H, function()
if LT(0.7, t0) then
skip = 20
end
end)
do return end
end
y = Mmax((y + 12), 130)
_M.box(((_M.W / 2) - 110), y, 220, 104, _M.PAPER, "#a8979f")
forEach(ARR({[0] = ARR({[0] = _M.D.CHARS[_M.P.char].name, ((S((_M.P.day + 40)) .. "일째"))}, 2), ARR({[0] = "탐사", ((S(_M.P.stats.runs) .. "회"))}, 2), ARR({[0] = "처치", (_M.P.stats.kills)}, 2), ARR({[0] = "쓰러짐", ((S(_M.P.stats.deaths) .. "회"))}, 2), (ARR({[0] = "걸린 시간", ((S(Mround((_M.P.stats.time / 60))) .. "분"))}, 2))}, 5), function(r, i)
_M.tx(r[0], ((_M.W / 2) - 98), ((y + 9) + (i * 18)), 12, "#6a5564")
_M.tx(S(r[1]), ((_M.W / 2) + 98), ((y + 9) + (i * 18)), 12, "#2a1d2c", "right")
end)
_M.btn("계속 살아가기", ((_M.W / 2) - 80), (y + 114), 160, 32, function()
_M.P.ended = true
_M.save()
_M.closeM()
_M.growth(_M.home)
end, OBJ({c = _M.CORAL}, _K[9]))
end, OBJ({solid = 1}, _K[30]))
end
_M.inp = OBJ({mx = 0, down = false, held = OBJ({}, nil), press = OBJ({}, nil)}, _K[48])
_M.dirs = OBJ({}, nil)
_M.acc = 0
_M.riseT = (-1)
_M.overT = (-1)
_M.saveT = 0
_M.safeS = false
_M.calm = 0
_M.stick = nil
_M.ptr = OBJ({}, nil)
_M.co = nil
_M.coT = 0
_M.coGap = 0
_M.coF = OBJ({}, nil)
_M.msg = nil
_M.msgT = 0
_M.fade = 0
_M.hold = false
_M.notes = ARR({}, 0)
_M.wait = ARR({}, 0)
_M.find_ = nil
_M.part = nil
_M.cast = nil
_M.later = ARR({}, 0)
_M.deny = OBJ({}, nil)
_M.tired = 0
_M.big = function()
return (LT(0, _M.msgT) or LT(0, _M.fade))
end
_M.say = function(a, b, sec, h, cls)
_M.msg = OBJ({a = a, b = OR(b, ""), cls = cls}, _K[49])
_M.msgT = OR(sec, 1.9)
_M.fade = 0
_M.hold = (not (not T(h)))
end
_M.msgOff = function()
do
_M.fade = 0
local _t229 = _M.fade
_M.msgT = _t229
end
_M.msg = nil
end
_M.toast = function(s, c)
local o
o = find(_M.notes, function(n)
return (n.s == s)
end)
if T(o) then
o.t = 2.6
do return end
end
if ((T(_M.hold) or T(_M.big())) or (LEN(_M.notes) >= (T(_M.co) and 1 or 2))) then
if (not some(_M.wait, function(w_)
return (w_.s == s)
end)) then
push(_M.wait, OBJ({s = s, c = c}, _K[50]))
end
if (LEN(_M.wait) > 5) then
shift(_M.wait)
end
do return end
end
push(_M.notes, OBJ({s = s, c = OR(c, "#ffe3c8"), t = 2.6}, _K[51]))
end
_M.go_ = function(i, opt)
local o, md
do
local _t230 = opt
if not T(_t230) then
_t230 = OBJ({}, nil)
end
o = _t230
end
_M.run = NEW(_M.E.Run, _M.P, i, Mfloor((Mrandom() * 1000000000)), o)
_M.save()
_M.saveT = 0
_M.scene = "play"
_M.V.setRun(_M.run)
_M.paused = false
_M.acc = 0
do
_M.overT = (-1)
local _t231 = _M.overT
_M.riseT = _t231
end
_M.A.start()
_M.A.ambient(true)
_M.inp.press = OBJ({}, nil)
_M.inp.held = OBJ({}, nil)
_M.inp.mx = 0
_M.stick = nil
_M.notes = ARR({}, 0)
_M.wait = ARR({}, 0)
_M.later = ARR({}, 0)
do
_M.cast = nil
local _t232 = _M.cast
_M.part = _t232
local _t233 = _M.part
_M.find_ = _t233
end
_M.hold = false
_M.msgOff()
md = (T(_M.run.deep) and join(map(_M.E.deepMods(_M.run.deep), function(k)
return _M.D.DEEP_MODS[k].name
end), ", ") or "")
_M.say((T(_M.run.deep) and ("깊은 밤 " .. S(_M.run.deep)) or _M.run.z.name), (T(_M.run.deep) and (S(_M.run.z.name) .. (T(md) and (" · " .. S(md)) or "")) or (T(_M.run.first) and "우두머리가 무전기 부품을 가졌다. 먼저 방을 뒤져 대비하자" or _M.run.rule.tip)), (T(_M.run.first) and 3.4 or 2.2))
_M.co = nil
_M.coGap = 0
_M.coF = OBJ({}, nil)
end
_M.coEnd = function()
if (not T(_M.co)) then
do return end
end
_M.co = nil
_M.coGap = 1.5
end
_M.coach = function(dt)
local p, seen2, c, now
p = _M.run.pl
do
local _t235 = _M.P.coach
if not T(_t235) then
_M.P.coach = OBJ({}, nil)
local _t234 = _M.P.coach
_t235 = _t234
end
seen2 = _t235
end
do
local _t236
if (T(p.ground) and LT(p.y, (-40))) then
_t236 = (OR(_M.run.platT, 0) + dt)
else
_t236 = 0
end
_M.run.platT = _t236
end
if T(_M.run.over) then
do
return _M.coEnd()
end
end
if T(_M.co) then
if (not T(_M.big())) then
_M.coT = (_M.coT + dt)
end
if ((T(_M.co.done(_M.run, _M.coF)) or LT(OR(_M.co.sec, 6), _M.coT)) or (T(_M.run.gate) and (not T(_M.co.boss)))) then
_M.coEnd()
end
end
_M.coGap = (_M.coGap - dt)
c = nil
do
local _t237, _t238 = ITER(_M.D.COACH), 0
while _t238 < _t237.n do
local q
q = _t237[_t238]
_t238 = _t238 + 1
do
if (((((T(q.when) and (not T(seen2[q.id]))) and (q ~= _M.co)) and ((not T(_M.run.gate)) or T(q.boss))) and ((not T(c)) or LT(c.pri, q.pri))) and T(q.when(_M.run))) then
c = q
end
end
end
end
do
local _t239 = c
if T(_t239) then
_t239 = c.now
end
local _t240 = _t239
if T(_t240) then
_t240 = c.now(_M.run)
end
now = _t240
end
if ((((not T(c)) or T(_M.hold)) or (LT(c.pri, 9) and (T(_M.big()) or ((not T(now)) and (T(_M.co) or LT(0, _M.coGap)))))) or (T(_M.co) and LE(9, _M.co.pri))) then
do return end
end
if (T(_M.co) and LT(_M.coT, 2)) then
seen2[_M.co.id] = nil
end
_M.coEnd()
_M.co = c
_M.coT = 0
_M.coF = OBJ({}, nil)
seen2[c.id] = 1
if T(_M.big()) then
_M.msgOff()
end
while true do
if not (LEN(_M.notes) > 1) then break end
do
local n
n = pop(_M.notes)
unshift(_M.wait, OBJ({s = n.s, c = n.c}, _K[50]))
end
end
if ((c.id == "alarm") or (c.id == "radio")) then
do
seen2.radio = 1
local _t241 = seen2.radio
seen2.alarm = _t241
end
end
if ((c.id == "dodge") and T(_M.run.first)) then
_M.run.slow = Mmax(_M.run.slow, 0.6)
end
end
_M.tickNotes = function(dt)
if LT(0, _M.fade) then
_M.fade = (_M.fade - dt)
if LE(_M.fade, 0) then
_M.msg = nil
end
end
if LT(0, _M.msgT) then
_M.msgT = (_M.msgT - dt)
if LE(_M.msgT, 0) then
_M.fade = 0.32
_M.hold = false
end
end
if T(_M.find_) then
_M.find_.t = (_M.find_.t - dt)
if LE(_M.find_.t, 0) then
_M.find_ = nil
end
end
if T(_M.part) then
_M.part.t = (_M.part.t + dt)
if LT(2.5, _M.part.t) then
_M.part = nil
end
end
if T(_M.cast) then
_M.cast.t = (_M.cast.t + dt)
if LT(1.1, _M.cast.t) then
_M.cast = nil
end
end
if T(_M.big()) then
do return end
end
if (TN(LEN(_M.wait)) and (LEN(_M.notes) < (T(_M.co) and 1 or 2))) then
local w_
w_ = shift(_M.wait)
_M.toast(w_.s, w_.c)
end
do
local _t242, _t243 = ITER(_M.notes), 0
while _t243 < _t242.n do
local n
n = _t242[_t243]
_t243 = _t243 + 1
do
n.t = (n.t - dt)
end
end
end
_M.notes = filter(_M.notes, function(n)
return LT(0, n.t)
end)
end
_M.pump = function()
local evs
evs = slice(_M.run.ev)
SETLEN(_M.run.ev, 0)
do
local _t244, _t245 = ITER(evs), 0
while _t245 < _t244.n do
local e
e = _t244[_t245]
_t245 = _t245 + 1
do
_M.V.event(e)
_M.A.event(e)
_M.onEv(e)
end
end
end
end
_M.tick = function(dt)
if (not T(_M.run)) then
do return end
end
if LT(0, _M.riseT) then
_M.riseT = (_M.riseT - dt)
if LE(_M.riseT, 0) then
_M.riseT = (-1)
if (not T(_M.run.over)) then
_M.growth(function()
return _M.run:refresh()
end)
end
end
_M.V.draw(dt)
do return end
end
if (T(_M.paused) or T(_M.modal)) then
do return end
end
_M.acc = (_M.acc + dt)
while true do
if not LE(_M.E.STEP, _M.acc) then break end
do
local i, tn
_M.acc = (_M.acc - _M.E.STEP)
i = OBJ({mx = _M.inp.mx, down = _M.inp.down, jumpHeld = (not (not T(_M.inp.held.jump))), gun = (not (not T(_M.inp.held.gun))), atk = ((not (not T(_M.inp.press.atk))) or (not (not T(_M.inp.held.atk)))), jump = (not (not T(_M.inp.press.jump))), dodge = (not (not T(_M.inp.press.dodge))), q = (not (not T(_M.inp.press.q))), e = (not (not T(_M.inp.press.e))), r = (not (not T(_M.inp.press.r))), use = (not (not T(_M.inp.press.use))), heal = (not (not T(_M.inp.press.heal))), bomb = (not (not T(_M.inp.press.bomb))), swap = (not (not T(_M.inp.press.swap)))}, _K[52])
_M.inp.press = OBJ({}, nil)
_M.run:step(i)
do
local _t246, _t247 = ITER(slice(_M.run.ev)), 0
while _t247 < _t246.n do
local e
e = _t246[_t247]
_t247 = _t247 + 1
do
_M.V.event(e)
_M.A.event(e)
_M.onEv(e)
end
end
end
if (T(_M.run.over) or T(_M.modal)) then
do break end
end
if T(_M.run.evt) then
_M.event(_M.run.evt.ev)
do break end
end
tn = LEN(_M.E.twPend(_M.P))
if (((LT(0, _M.P.pend) or T(_M.E.jobPending(_M.P))) or T(_M.E.minorPend(_M.P))) or (T(tn) and LT(tn, 3))) then
_M.riseT = 0.6
do break end
end
end
end
if LT(0.2, _M.acc) then
_M.acc = 0
end
if LT(0, _M.overT) then
_M.overT = (_M.overT - dt)
if LE(_M.overT, 0) then
_M.result(_M.run.over)
do return end
end
end
_M.coach(dt)
_M.tickNotes(dt)
do
local _t248, _t249 = ITER(_M.later), 0
while _t249 < _t248.n do
local q
q = _t248[_t249]
_t249 = _t249 + 1
do
q.t = (q.t - dt)
end
end
end
do
local _t250, _t251 = ITER(filter(_M.later, function(x)
return LE(x.t, 0)
end)), 0
while _t251 < _t250.n do
local q
q = _t250[_t251]
_t251 = _t251 + 1
do
q.f()
end
end
end
_M.later = filter(_M.later, function(q)
return LT(0, q.t)
end)
_M.V.draw(dt)
if (not T(_M.run.over)) then
local ok
ok = _M.run:isSafe()
if (not T(ok)) then
_M.calm = 0
if T(_M.safeS) then
_M.safeS = false
_M.saveT = 0
_M.save()
end
else
if (not T(_M.safeS)) then
_M.calm = (_M.calm + dt)
if LT(1, _M.calm) then
_M.safeS = true
_M.saveT = 0
_M.save()
end
end
end
_M.saveT = (_M.saveT + dt)
if LT(20, _M.saveT) then
_M.saveT = 0
_M.save()
_M.safeS = ok
end
end
end
_M.traitTip = function()
do
local _t252, _t253 = ITER(_M.run.foes), 0
while _t253 < _t252.n do
local f
f = _t252[_t253]
_t253 = _t253 + 1
do
if (((T(f.tr) and (not T(f.dead))) and T(f.aware)) and (Mabs((f.x - _M.run.pl.x)) < 260)) then
do
local _t254 = Object_keys(f.tr)
for _t255 = 0, _t254.n - 1 do
local k = _t254[_t255]
do
if (not T(_M.P.coach[("t_" .. S(k))])) then
_M.P.coach[("t_" .. S(k))] = 1
_M.toast((S(_M.D.TRAITS[k].name) .. " 감염자. " .. S(_M.D.TRAITS[k].tip)), _M.D.TRAITS[k].color)
do return end
end
end
end
end
end
end
end
end
end
_M.matN = function(l)
return join(map(l, function(k)
return _M.D.MATS[k].name
end), "·")
end
_M.ONEV = OBJ({note = function(e)
local h
_M.A.play("radio")
h = _M.ph(e.text, 316, 12)
_M.open(function()
local y
_M.box(((_M.W / 2) - 176), 60, 352, (116 + h), _M.PAPER, "#a8979f")
_M.tx("벽 뒤에 살던 사람", ((_M.W / 2) - 158), 72, 15, "#2a1d2c")
y = _M.pa(e.text, ((_M.W / 2) - 158), 96, 316, 12, "#4a3a4a")
if T(e.neu) then
_M.tx("잊지 않기로 했다. 다시 뽑기 +1", ((_M.W / 2) - 158), (y + 4), 10, "#b5342a")
end
_M.btn("주머니에 넣는다", ((_M.W / 2) - 80), (y + 30), 160, 32, _M.guard(_M.closeM), OBJ({c = _M.CORAL}, _K[9]))
end)
end, room = function(e)
if ((e.kind == "secret") and T(e.neu)) then
_M.say(_M.run.room.name, _M.D.SECRETS[_M.run.room.sec].name, 1.6)
end
if ((((e.kind == "boss") and T(_M.run.first)) and T(_M.run.boss)) and (not T(_M.run.boss.dead))) then
_M.say("우두머리의 방", "무전기 부품이 여기 있다\n붉은 선을 넘으면 이길 때까지 못 나간다", 3, true, "gate")
end
end, wound = function()
if (not T(_M.P.coach.wound)) then
_M.P.coach.wound = 1
_M.toast("깊은 상처. 은신처에서 쉬어야 낫는다", "#ff8f7a")
end
end, ambush = function(e)
return _M.say((T(e.wave) and "또 온다" or "습격"), "", 1)
end, clear = function(e)
return _M.toast((T(e.left) and ("방을 비웠다. 상자 " .. S(e.left) .. "개") or "방을 비웠다"), "#3fe0b8")
end, secret = function()
return _M.toast("벽 뒤에 방이 있다", "#ffcf4a")
end, saved = function()
return _M.toast("파손 주의. 간신히 버텼다", "#ffb13d")
end, wind2 = function()
return _M.say("두 번째 숨", "아직 끝나지 않았다", 1.6)
end, steps = function()
return _M.toast("발소리가 따라온다", "#ff8f7a")
end, chaser = function()
return _M.toast("추격자다", "#ff8f7a")
end, worn = function(e)
do
local _t256, _t257 = ITER(_M.notes), 0
while _t257 < _t256.n do
local n
n = _t256[_t257]
_t257 = _t257 + 1
do
if includes(n.s, (S(_M.gname(e.g)) .. " 획득")) then
n.t = 0
end
end
end
end
_M.toast((S(_M.josa(_M.gname(e.g), "을", "를")) .. " " .. (((e.g.slot == "melee") or (e.g.slot == "gun")) and "챙겨 들었다" or "착용했다")), _M.D.RARITY[e.g.rar].color)
end, deny = function(e)
_M.deny[e.k] = _M.clock
end, mastery = function(e)
local C
C = _M.D.CLASS[e.c]
_M.A.play("level")
_M.toast((S(C.name) .. " 숙련 " .. S(e.l) .. (T(e.perk) and (" · " .. S(e.perk.name)) or (" · 피해 +" .. S(Mround((((e.l - 1) * _M.D.MASTER.dmg) * 100))) .. "%"))), C.color)
end, sklv = function(e)
return _M.toast((S(_M.D.SKILLS[e.id].name) .. " Lv " .. S(e.l)), _M.MINT)
end, dex = function(e)
if ((e.c ~= "arm") and (e.c ~= "wear")) then
_M.toast(("도감 별 획득 · " .. S(_M.D.DEX[e.c].of(e.k).name)), _M.GOLD)
end
end, alert = function()
return _M.traitTip()
end, ult = function(e)
_M.cast = OBJ({s = e.name, t = 0}, _K[53])
end, hit = function(e)
if T(e.open) then
_M.coF.openHit = 1
end
_M.traitTip()
if ((T(_M.touch) and (e.src == "melee")) and (T(e.fin) or T(e.crit))) then
root.VIB(0.018)
end
end, hurt = function()
if T(_M.touch) then
root.VIB(0.045)
end
end, order = function(e)
if T(e.done) then
_M.toast("의뢰 끝. 이제 살아서 나가자", "#3fe0b8")
_M.A.play("level")
else
_M.toast(("의뢰 " .. S(e.n) .. "/" .. S(e.need)), "#ffd45e")
end
end, broken = function()
return _M.toast("소포가 찌그러졌다", "#ff8f7a")
end, wire = function()
local _t258
if (_M.run.log.ruleHit == 1) then
_t258 = _M.run.rule.on
else
_t258 = "경보"
end
return _M.toast(_t258, "#ff8f7a")
end, armory = function()
return _M.toast("무기고가 열렸다. 탄약 +6", "#3fe0b8")
end, boss = function(e)
do
local _t259, _t260 = ITER(_M.notes), 0
while _t260 < _t259.n do
local n
n = _t259[_t260]
_t260 = _t260 + 1
do
push(_M.wait, OBJ({s = n.s, c = n.c}, _K[50]))
end
end
end
_M.notes = ARR({}, 0)
_M.say(e.name, ("“" .. S(e.title) .. "”"), 2.1, true, "boss")
end, dusk = function(e)
if ((not T(e.gate)) and LT(1, _M.run.t)) then
_M.say("해가 진다", "15초 뒤 밤. 나갈까, 더 뒤질까")
end
end, night = function(e)
if ((not T(e.gate)) and LT(1, _M.run.t)) then
_M.say("해가 졌다", "감염자가 쫓아온다. 대신 상자에 좋은 물건")
end
end, swap = function(e)
return _M.toast((S(_M.matN(Object_keys(e.out))) .. " 버리고 " .. S(_M.matN(filter(e.ids, function(k)
return LT(1, _M.D.MATS[k].val)
end))) .. " 챙김"))
end, tired = function()
_M.tired = _M.clock
end, bossDown = function(e)
if T(e.dark) then
push(_M.wait, OBJ({s = "그사이 해가 졌다", c = "#ffc44d"}, _K[50]))
end
_M.say("쓰러뜨렸다", (T(e.part) and "" or "모든 주파수가 조용해졌다"), ((T(e.part) and T(e.first)) and 3.6 or 2), true)
if (T(e.part) and T(e.first)) then
push(_M.later, OBJ({t = 1, f = function()
_M.msg = nil
_M.find_ = nil
_M.part = OBJ({name = e.part, t = 0}, _K[54])
_M.A.play("part")
end}, _K[55]))
end
end, gear = function(e)
local g, r
g = e.g
r = _M.D.RARITY[g.rar]
if LE(3, g.rar) then
if T(_M.msg) then
do
_M.msg.b = ""
local _t261 = _M.msg.b
_M.msg.a = _t261
end
end
_M.find_ = OBJ({g = g, t = 1.6}, _K[56])
else
if (not includes(_M.run.worn, g.id)) then
_M.toast((S(r.name) .. " " .. S(_M.gname(g)) .. " 획득"), r.color)
end
end
end, full = function()
return _M.toast("가방이 가득 찼다", "#ff8f7a")
end, dry = function()
return _M.toast("탄약이 없다", "#ff8f7a")
end, sealed = function()
return _M.toast("문 안에서만 통한다", "#ff8f7a")
end, over = function(e)
_M.save()
_M.overT = ((e.how ~= "extract") and 0.9 or 0.3)
end}, _K[57])
_M.onEv = function(e)
local f
_M.coF[e.t] = (OR(_M.coF[e.t], 0) + 1)
f = _M.ONEV[e.t]
if T(f) then
f(e)
end
end
_M.result = function(r)
local L, rows, h, z, st
if T(r.shown) then
do return end
end
r.shown = true
_M.A.ambient(false)
_M.save()
L = r.log
rows = ARR({}, 0)
h = (T(_M.run.quit) and "포기하고 돌아왔다" or ((r.how == "escape") and "간신히 빠져나왔다" or ((r.how == "dead") and "쓰러졌다" or (T(r.deep) and (T(r.deep.win) and ("깊은 밤 " .. S(r.deep.n) .. " 통과") or "우두머리를 두고 나왔다") or (T(r.boss) and "구역 확보" or "무사 탈출")))))
z = _M.run.z.name
do
local _t262 = Object_keys(r.mats)
for _t263 = 0, _t262.n - 1 do
local k = _t262[_t263]
do
if (T(r.mats[k]) or T(r.lost[k])) then
push(rows, OBJ({a = _M.D.MATS[k].name, b = (S(r.mats[k]) .. (T(r.lost[k]) and ("  잃음 " .. S(r.lost[k])) or "")), bad = (not (not T(r.lost[k])))}, _K[58]))
end
end
end
end
do
local _t264, _t265 = ITER(r.gear), 0
while _t265 < _t264.n do
local g
g = _t264[_t265]
_t265 = _t265 + 1
do
push(rows, OBJ({g = g}, _K[59]))
end
end
end
if (not TN(LEN(rows))) then
push(rows, OBJ({a = "챙긴 물건 없음", b = ""}, _K[60]))
end
st = ARR({[0] = ARR({[0] = "처치", (L.kills)}, 2), ARR({[0] = "최고 연속 처치", (r.streak)}, 2), ARR({[0] = "완벽 회피", (L.perfect)}, 2), ARR({[0] = "경험치", (L.xp)}, 2), (ARR({[0] = "레벨", ((S(r.lv) .. (T(L.levels) and (" (+" .. S(L.levels) .. ")") or "")))}, 2))}, 5)
_M.open(function()
local x, y0, bx, ob
_M.R(0, 0, _M.W, _M.H, "rgba(8,5,13,.82)")
x = ((_M.W / 2) - 200)
_M.box(x, 12, 400, 292, _M.PAPER, "#a8979f")
do
local k
k = 4
while true do
if not LT(k, 396) then break end
do
_M.R((x + k), 301, 4, 3, "#a8979f")
end
k = (k + 8)
end
end
_M.tx(h, (_M.W / 2), 20, 24, "#2a1d2c", "center")
_M.tx((S(z) .. " · " .. S(Mfloor((r.t / 60))) .. "분 " .. S(Mfloor(MOD(r.t, 60))) .. "초"), (_M.W / 2), 48, 12, "#6a5564", "center")
y0 = 66
if (r.how == "escape") then
_M.tx("첫 탐사라 물건은 모두 지켰다. 다음부터 쓰러지면 60%를 잃는다", (_M.W / 2), y0, 10, "#6a5564", "center")
y0 = (y0 + 15)
end
if T(_M.P.hungry) then
_M.tx("식량이나 물이 떨어져 굶주린 상태로 하루를 맞는다", (_M.W / 2), y0, 10, "#b5342a", "center")
y0 = (y0 + 15)
end
if T(r.order) then
_M.tx((S(_M.D.ORDERS[r.order.id].name) .. " · " .. (T(r.order.ok) and "의뢰 완료" or "의뢰 미완료") .. (T(r.order.broken) and " · 소포 파손" or "")), (_M.W / 2), y0, 12, (T(r.order.ok) and "#1b7a5a" or "#b5342a"), "center")
y0 = (y0 + 17)
end
_M.R((x + 12), (y0 + 1), 376, 1, "#c9b8ae")
y0 = (y0 + 6)
_M.region("res", (x + 10), y0, 224, (298 - y0), function(Y)
local y
y = Y
do
local _t266, _t267 = ITER(rows), 0
while _t267 < _t266.n do
local q
q = _t266[_t267]
_t267 = _t267 + 1
do
if T(q.g) then
local g, on, up
g = q.g
on = (_M.E.gearOf(_M.P, g.slot) == g)
up = (((not on) and includes(_M.P.gear, g)) and _M.E.better(_M.P, g))
_M.box((x + 12), (y + 1), 5, 12, _M.D.RARITY[g.rar].color)
_M.tx((S(_M.D.RARITY[g.rar].name) .. " " .. S(_M.gname(g))), (x + 22), (y + 2), 12, "#2a1d2c")
if T(up) then
_M.btn("끼기", (x + 180), (y - 1), 44, 18, function()
_M.E.equip(_M.P, g)
_M.save()
_M.A.play("gear")
end, OBJ({c = _M.CORAL}, _K[9]))
else
if on then
_M.tx("끼고 있음", (x + 224), (y + 3), 10, "#1b7a5a", "right")
end
end
y = (y + 21)
else
_M.tx(q.a, (x + 14), y, 12, "#6a5564")
_M.tx(q.b, (x + 224), y, 12, (T(q.bad) and "#b5342a" or "#2a1d2c"), "right")
y = (y + 17)
end
end
end
end
do
return y
end
end)
_M.R((x + 244), y0, 1, (290 - y0), "#c9b8ae")
forEach(st, function(q, i)
_M.tx(q[0], (x + 254), ((y0 + 2) + (i * 19)), 12, "#6a5564")
_M.tx(S(q[1]), (x + 386), ((y0 + 2) + (i * 19)), 12, "#2a1d2c", "right")
end)
do
local _t268 = r.deep
if T(_t268) then
_t268 = r.deep.got
end
bx = _t268
end
do
local _t269 = r.order
if T(_t269) then
_t269 = r.order.ok
end
ob = _t269
end
_M.btn((T(bx) and "보수 상자 열기" or (T(ob) and "의뢰 상자 열기" or "은신처로")), ((_M.W / 2) - 110), 314, 220, 36, _M.guard(function()
_M.tab = "go"
if T(bx) then
_M.crate(bx, ("깊은 밤 " .. S(r.deep.n)), (T(r.deep.first) and "새 기록" or ""), function()
if T(r.deep.say) then
_M.radio(OBJ({head = ("깊은 밤 " .. S(r.deep.n) .. " · 어딘가의 목소리"), text = r.deep.say}, _K[3]), _M.after)
else
_M.after()
end
end)
else
if T(ob) then
local w_
w_ = r.order.got
_M.crate(w_.g, "이번 보수", ("경험치 +" .. S(w_.xp) .. (T(w_.reroll) and (" · 다시 뽑기 +" .. S(w_.reroll)) or "") .. (T(w_.ammo) and (" · 탄약 +" .. S(w_.ammo)) or "")), _M.after)
else
_M.closeM()
_M.after()
end
end
end), OBJ({c = _M.CORAL, sz = 15}, _K[2]))
end, OBJ({solid = 1}, _K[30]))
end
_M.resume = function()
_M.closeM()
_M.paused = false
end
_M.pause = function()
if (((T(_M.modal) or (not T(_M.run))) or T(_M.run.over)) or LT(0, _M.riseT)) then
do return end
end
_M.paused = true
_M.open(function()
local x, y, dn
x = ((_M.W / 2) - 170)
_M.box(x, 54, 340, (T(_M.touch) and 226 or 250), _M.PAN, "#4a4058")
_M.head("잠시 멈춤", "", 62)
y = (_M.pa((T(_M.touch) and "왼쪽을 끌면 이동, 아래로 끌고 점프하면 발판에서 내려온다" or "이동 ←→ · 점프 Space · 공격 J · 회피 K · 총 L · 스킬 U I O · 뒤지기 E · 붕대 Q · 화염병 F · 바꿔 들기 R · 가방 B · 스킬 T · 지도 M"), (x + 16), 94, 308, 12, _M.DIM) + 8)
_M.btn((T(_M.A.mute) and "소리 켜기" or "소리 끄기"), (x + 16), y, 150, 30, function()
_M.A.toggle()
root.STORE.wr("mute", (T(_M.A.mute) and "1" or "0"))
end)
_M.btn((T(_M.V.lowfx()) and "화면 효과 높이기" or "화면 효과 줄이기"), (x + 174), y, 150, 30, function()
_M.V.lowfx((not T(_M.V.lowfx())))
root.STORE.wr("fx", (T(_M.V.lowfx()) and "0" or "1"))
end)
do
local _t270 = _M.run.boss
if T(_t270) then
_t270 = _M.run.boss.dead
end
dn = _t270
end
_M.btn((T(dn) and "마무리하고 돌아가기" or ("포기하고 돌아가기" .. (T(_M.run.first) and "" or " (물건 60% 잃음)"))), (x + 16), (y + 38), 308, 32, function()
_M.closeM()
_M.paused = false
if (not T(dn)) then
_M.run.quit = 1
end
_M.run:finish((T(_M.run.quit) and "dead" or "extract"))
SETLEN(_M.run.ev, 0)
_M.result(_M.run.over)
end)
_M.btn("계속", (x + 16), (y + 78), 308, 38, _M.resume, OBJ({c = _M.CORAL, sz = 15}, _K[2]))
end, OBJ({esc = _M.resume}, _K[61]))
end
_M.kt = "bag"
_M.bs = nil
_M.mr = nil
_M.kit = function(t)
local shut
if ((((not T(_M.run)) or T(_M.run.over)) or LT(0, _M.riseT)) or (T(_M.modal) and (not T(_M.modal.kit)))) then
do return end
end
do
local _t271 = t
if not T(_t271) then
_t271 = _M.kt
end
_M.kt = _t271
end
_M.paused = true
_M.mr = nil
shut = function()
_M.closeM()
_M.paused = false
_M.run:refresh()
end
_M.open(function()
_M.R(0, 0, _M.W, _M.H, "rgba(10,8,16,.96)")
forEach(ARR({[0] = ARR({[0] = "bag", ("가방")}, 2), ARR({[0] = "tree", ("성장")}, 2), (ARR({[0] = "map", ("지도")}, 2))}, 3), function(_t272, i)
local k, n
k = _t272[0]
n = _t272[1]
return _M.btn(n, (8 + (i * 96)), 6, 92, 28, function()
_M.kt = k
_M.A.play("ui")
end, OBJ({c = ((_M.kt == k) and _M.PAPER or nil), dot = ((k == "tree") and _M.gdot())}, _K[5]))
end)
_M.btn("닫기", (_M.W - 100), 6, 92, 28, shut, OBJ({c = _M.CORAL}, _K[9]))
_M.region(("k" .. S(_M.kt)), 8, 42, (_M.W - 16), (_M.H - 44), function(y)
local _t274
if (_M.kt == "bag") then
_t274 = _M.bagP(8, y, (_M.W - 22))
else
local _t273
if (_M.kt == "tree") then
_t273 = _M.grow(8, y, (_M.W - 22), false)
else
_t273 = _M.mapP(8, y, (_M.W - 22))
end
_t274 = _t273
end
return _t274
end)
end, OBJ({solid = 1, kit = 1, esc = shut}, _K[62]))
end
_M.bagP = function(x, y, w_)
local r, pool, cur, opt, X, bw, n, Y, cells, per, tot, fr, fw
r = _M.run
pool = r:carried()
cur = _M.E.gearOf(_M.P, _M.gs)
opt = filter(_M.E.bestOf(_M.P, _M.gs, pool), function(g)
return (g ~= cur)
end)
_M.doll(x, y, 180, pool)
X = (x + 188)
bw = (w_ - 188)
n = r.st.bag
Y = y
_M.tx(("가방 " .. S(r.bagN) .. "/" .. S(n)), X, Y, 12, (LE(n, r.bagN) and "#ff8f7a" or _M.FG))
_M.tx("물건을 누르면 버릴 수 있다", (X + bw), (Y + 1), 10, _M.DIM, "right")
Y = (Y + 16)
cells = ARR({}, 0)
do
local _t275 = Object_keys(_M.D.MATS)
for _t276 = 0, _t275.n - 1 do
local k = _t275[_t276]
do
do
local i
i = 0
while true do
if not LT(i, OR(r.bag[k], 0)) then break end
do
push(cells, k)
end
i = i + 1
end
end
end
end
end
if (T(_M.bs) and (not T(r.bag[_M.bs]))) then
_M.bs = nil
end
per = Mfloor((bw / 27))
tot = Mmax(n, LEN(cells))
do
local i
i = 0
while true do
if not LT(i, tot) then break end
do
local a, b, k
a = (X + (MOD(i, per) * 27))
b = (Y + (Mfloor((i / per)) * 27))
k = cells[i]
_M.box(a, b, 25, 25, ((T(k) and (_M.bs == k)) and _M.PAN2 or "#0d0a14"), ((T(k) and (_M.bs == k)) and "#fff" or "#3a3248"))
if T(k) then
_M.ic(_M.D.MICON[k], (a + 4), (b + 4), 17, _M.D.MATS[k].color)
_M.hit(a, b, 26, 26, function()
do
local _t277
if (_M.bs == k) then
_t277 = nil
else
_t277 = k
end
_M.bs = _t277
end
_M.A.play("ui")
end)
end
end
i = i + 1
end
end
Y = (Y + ((Mceil((tot / per)) * 27) + 3))
if T(_M.bs) then
_M.tx((S(_M.D.MATS[_M.bs].name) .. " " .. S(r.bag[_M.bs]) .. "개"), X, (Y + 6), 12, _M.D.MATS[_M.bs].color)
_M.btn("1개 버리기", (X + 90), Y, 84, 22, function()
r:toss(_M.bs, 1)
_M.A.play("land")
end)
_M.btn("모두 버리기", (X + 180), Y, 84, 22, function()
r:toss(_M.bs, 99)
_M.A.play("land")
end)
Y = (Y + 28)
end
fr = Object_entries(r.free)
if TN(LEN(fr)) then
Y = (_M.pa(("우두머리 전리품(칸을 쓰지 않음): " .. join(map(fr, function(_t278)
local k, v
k = _t278[0]
v = _t278[1]
return (S(_M.D.MATS[k].name) .. " " .. S(v))
end), ", ")), X, Y, bw, 10, _M.DIM) + 3)
end
_M.tx(("바로 쓰기 · 붕대 " .. S(_M.P.items.bandage) .. " · 화염병 " .. S(_M.P.items.molotov) .. " · 탄약 " .. S(_M.P.mats.ammo)), X, Y, 10, _M.DIM)
Y = (Y + 15)
fw = ((bw - 5) / 2)
forEach(r:fieldList(), function(q, i)
local a, b
a = (X + (MOD(i, 2) * (fw + 5)))
b = (Y + (Mfloor((i / 2)) * 39))
do
local _t284 = q.f.name
local _t285 = a
local _t286 = b
local _t287 = fw
local _t283 = (not T(q.ok))
local _t282
if T(q.why) then
_t282 = q.why
else
_t282 = (join(map(Object_entries(q.f.cost), function(_t281)
local k, v
k = _t281[0]
v = _t281[1]
return (S(_M.D.MATS[k].name) .. " " .. S(v))
end), " ") .. " · " .. S(q.f.desc) .. (((q.left == nil) or (q.left == nil)) and "" or (" · " .. S(q.left) .. "번")))
end
_M.btn(_t284, _t285, _t286, _t287, 34, function()
local ev
if T(r:field(q.k)) then
_M.A.play((T(_M.D.FIELD[q.k].heal) and "heal" or "loot"))
end
ev = filter(r.ev, function(e)
return (e.t ~= "field")
end)
SETLEN(r.ev, 0)
do
local _t279, _t280 = ITER(ev), 0
while _t280 < _t279.n do
local e
e = _t279[_t280]
_t280 = _t280 + 1
do
_M.V.event(e)
_M.onEv(e)
end
end
end
_M.coF.field = 1
_M.save()
end, OBJ({off = _t283, sub = _t282}, _K[63]))
end
end)
Y = (Y + ((3 * 39) + 4))
if T(cur) then
Y = _M.gcard(cur, X, Y, bw, 1, true)
else
Y = (_M.pa((S(_M.D.SLOT[_M.gs].name) .. " 부위가 비어 있다"), X, Y, bw, 12, _M.DIM) + 4)
end
do
local _t288, _t289 = ITER(opt), 0
while _t289 < _t288.n do
local g
g = _t288[_t289]
_t289 = _t289 + 1
do
Y = _M.gcard(g, X, Y, bw, 0, true)
end
end
end
do
return Mmax(Y, (y + 268))
end
end
_M.mapP = function(x, y, w_)
local r, all, vis, r0, cn, rn, PW, PH, ox, goal, cx, cy, s, nm, bx, bw, bh, Y, n, c, sr_, vn
r = _M.run
all = (not (not T(_M.P.tree.l3)))
vis = filter(r.rooms, function(q)
local _t290 = (all or r:known(q.id))
if not T(_t290) then
_t290 = (q.kind == "boss")
end
local _t291 = _t290
if not T(_t291) then
_t291 = (q.kind == "exit")
end
return _t291
end)
r0 = MminV(UNPACK(map(r.rooms, function(q)
return q.r
end)))
cn = (MmaxV(UNPACK(map(r.rooms, function(q)
return q.c
end))) + 1)
rn = ((MmaxV(UNPACK(map(r.rooms, function(q)
return q.r
end))) - r0) + 1)
PW = Mmin(100, (w_ / cn))
PH = Mmin(56, (190 / rn))
ox = (x + ((w_ - (PW * cn)) / 2))
do
local _t292
if (T(r.order) and (not T(r.order.done))) then
_t292 = concat(map(filter(r.order.pts, function(a)
return (not T(a.done))
end), function(a)
return a.room
end), ((T(r.order.foe) and (not T(r.order.foe.dead))) and ARR({[0] = r.order.foe.room}, 1) or ARR({}, 0)))
else
_t292 = ARR({}, 0)
end
goal = _t292
end
cx = function(q)
return ((ox + (q.c * PW)) + (PW / 2))
end
cy = function(q)
return ((y + ((q.r - r0) * PH)) + (PH / 2))
end
do
local _t293
if (((_M.mr ~= nil) and T(r.rooms[_M.mr])) and includes(vis, r.rooms[_M.mr])) then
_t293 = r.rooms[_M.mr]
else
_t293 = r.room
end
s = _t293
end
nm = function(q)
local _t294
if (T(q.visited) or all) then
_t294 = q.name
else
_t294 = _M.D.HINT[q.kind]
end
return _t294
end
bx = function(q)
return (T(q.visited) and LEN(filter(q.conts, function(c)
return (((not T(c.done)) and (not T(c.hid))) and (not T(c.lock)))
end)) or 0)
end
do
local _t295, _t296 = ITER(r.links), 0
while _t296 < _t295.n do
local l
l = _t295[_t296]
_t296 = _t296 + 1
repeat
do
local a, b
a = r.rooms[l.a]
b = r.rooms[l.b]
if (((T(l.hid) and (not all)) or (not includes(vis, a))) or (not includes(vis, b))) then
do break end
end
_M.u.strokeStyle = ((T(a.visited) or T(b.visited)) and "#9b8fb0" or "#4a4258")
_M.u.lineWidth = 2
_M.u:beginPath()
_M.u:moveTo(cx(a), cy(a))
_M.u:lineTo(cx(b), cy(b))
_M.u:stroke()
end
until true
end
end
bw = (PW - 8)
bh = Mmin(38, (PH - 8))
do
local _t297, _t298 = ITER(vis), 0
while _t298 < _t297.n do
local q
q = _t297[_t298]
_t298 = _t298 + 1
do
local X, Y, me, col, nt, ln
X = (cx(q) - (bw / 2))
Y = (cy(q) - (bh / 2))
me = (q == r.room)
col = ((q.kind == "boss") and _M.CORAL or (((q.kind == "exit") or (q.kind == "start")) and "#39e08c" or ((q.kind == "secret") and _M.GOLD or "#d8cde0")))
nt = nm(q)
_M.box(X, Y, bw, bh, (me and (T(r.room.hot) and "#7a2415" or "#14564a") or (T(q.visited) and "#3b3150" or "#17121f")), ((q == s) and "#fff" or (me and _M.MINT or col)))
ln = _M.wrap(nt, (bw - 4), 10)
_M.tx(ln[0], (X + (bw / 2)), (Y + 4), 10, ((T(q.visited) or me) and "#fff" or col), "center")
if (T(q.goods) and (bh > 24)) then
forEach(q.goods, function(m, i)
return _M.ic(_M.D.MICON[m], ((X + 5) + (i * 14)), ((Y + bh) - 16), 12, _M.D.MATS[m].color)
end)
end
if T(bx(q)) then
_M.box(((X + bw) - 14), ((Y + bh) - 14), 13, 13, "#c0561a")
_M.tx(S(bx(q)), ((X + bw) - 7), ((Y + bh) - 12), 10, "#fff", "center")
end
if includes(goal, q.id) then
_M.box((X - 3), (Y - 3), 7, 7, _M.GOLD)
end
_M.hit(X, Y, bw, bh, function()
_M.mr = q.id
_M.A.play("ui")
end)
end
end
end
Y = ((y + (PH * rn)) + 8)
n = r:canTravel(s.id)
c = (Mmax(0, (n - 1)) * _M.D.TRAVEL)
_M.box(x, Y, w_, 60, _M.PAN2, "#4a4058")
_M.tx(nm(s), (x + 12), (Y + 7), 15, _M.FG)
_M.tx((((s == r.room) and (T(r.room.hot) and ("남은 감염자 " .. S(r:left())) or "지금 있는 방") or (T(s.visited) and ((T(s.need) and (not T(s.cleared))) and "감염자가 남아 있다" or "안전하다") or "아직 안 가 봤다")) .. (T(s.visited) and (" · 남은 상자 " .. S(bx(s))) or "") .. (includes(goal, s.id) and " · 의뢰 목표" or "")), (x + 12), (Y + 26), 12, _M.DIM)
if T(s.goods) then
_M.tx(("잘 나오는 것: " .. S(_M.matN(s.goods))), (x + 12), (Y + 42), 10, _M.DIM)
end
if (s ~= r.room) then
_M.btn("이동", ((x + w_) - 112), (Y + 12), 100, 34, function()
if T(r:travel(s.id)) then
local ev
_M.A.play("land")
ev = slice(r.ev)
SETLEN(r.ev, 0)
_M.closeM()
_M.paused = false
do
local _t299, _t300 = ITER(ev), 0
while _t300 < _t299.n do
local e
e = _t299[_t300]
_t300 = _t300 + 1
do
_M.V.event(e)
_M.onEv(e)
end
end
end
r:refresh()
end
end, OBJ({off = (not T(n)), c = _M.CORAL, sub = (TN(c) and (S(c) .. "초") or "")}, _K[46]))
end
sr_ = function(k)
return filter(r.rooms, function(q)
return ((q.kind == "secret") == k)
end)
end
vn = function(l)
return LEN(filter(l, function(q)
return q.visited
end))
end
do
return _M.pa((T(r.room.hot) and "문이 잠겨 있다. 감염자를 모두 잡아야 움직일 수 있다" or (T(r.gate) and "우두머리와 싸우는 중이다" or (((s ~= r.room) and (not T(n))) and "아직 가는 길을 모른다. 이어진 방부터 가 보자" or (S(r.z.name) .. " · 방 " .. S(vn(sr_(false))) .. "/" .. S(LEN(sr_(false))) .. " · 비밀 방 " .. S(vn(sr_(true))) .. "/" .. S(LEN(sr_(true))))))), x, (Y + 66), w_, 12, _M.DIM)
end
end
_M.LAND = OBJ({atk = ARR({[0] = 84, 52, (52)}, 3), dodge = ARR({[0] = 64, 134, (40)}, 3), jump = ARR({[0] = 60, 204, (36)}, 3), q = ARR({[0] = 54, 270, (34)}, 3), e = ARR({[0] = 54, 330, (34)}, 3), r = ARR({[0] = 54, 390, (34)}, 3), bomb = ARR({[0] = 44, 445, (30)}, 3), gun = ARR({[0] = 48, 44, (202)}, 3), heal = ARR({[0] = 46, 44, (258)}, 3), use = ARR({[0] = 64, 50, (134)}, 3)}, _K[64])
_M.KEYN = OBJ({q = "U", e = "I", r = "O", gun = "L", heal = "Q", bomb = "F"}, _K[65])
_M.pads = ARR({}, 0)
_M.disc = function(x, y, r, c)
_M.u.fillStyle = c
_M.u:beginPath()
_M.u:arc(x, y, r, 0, 6.2832)
fill(_M.u)
end
_M.useT = function()
local _t301
if T(_M.run.near) then
_t301 = OR(_M.D.CONTAINERS[_M.run.near.k].label, "뒤지기")
else
_t301 = ((T(_M.run.nearExit) and (_M.run.nearExit.kind == "door")) and ((not T(_M.run:canPass(_M.run.nearExit))) and "" or (T(_M.run.room.hot) and "물러나기" or ((_M.run.nearExit.dir == "u") and "올라가기" or ((_M.run.nearExit.dir == "d") and "내려가기" or "들어가기")))) or ((T(_M.run.nearExit) and ((_M.run.nearExit.kind ~= "start") or LT(4, _M.run.t))) and "탈출" or ""))
end
return _t301
end
_M.drawPads = function()
local p, s, ids, ut, free, info, l, x0
p = _M.run.pl
s = _M.run.st
ids = _M.E.skillsOf(_M.P)
ut = (T(p.search) and "" or _M.useT())
do
local _t302 = s.charge
if T(_t302) then
_t302 = LE(3, p.chg)
end
free = _t302
end
info = OBJ({}, nil)
forEach(ARR({[0] = "q", "e", ("r")}, 3), function(k, i)
if T(ids[i]) then
info[k] = OBJ({ic = OR(_M.SIC[ids[i]], "arc"), cd = Mmax(0, (p.cds[i] / _M.run:cdMax(i))), c = _M.KC[i]}, _K[66])
end
end)
if T(_M.run.gun) then
info.gun = OBJ({ic = "gun", n = _M.P.mats.ammo, off = (LE(_M.P.mats.ammo, 0) and (not T(free))), c = (T(free) and _M.GOLD or "#d8cde0")}, _K[67])
end
info.heal = OBJ({ic = "heal", n = _M.P.items.bandage, off = (not T(_M.P.items.bandage)), c = ((((LT(p.hp, (s.hp * 0.35)) and LT(0, _M.P.items.bandage)) and LE(p.use, 0)) and (Msin((_M.clock * 12)) > 0)) and "#fff" or "#ff6a62")}, _K[67])
info.bomb = OBJ({ic = "bomb", n = _M.P.items.molotov, off = (not T(_M.P.items.molotov)), c = "#ffb052"}, _K[67])
_M.pads = ARR({}, 0)
if T(_M.touch) then
local sx, sy
info.atk = OBJ({ic = "atk", c = _M.CORAL}, _K[68])
info.dodge = OBJ({ic = "dodge", c = "#d8cde0"}, _K[68])
info.jump = OBJ({ic = "jump", c = "#d8cde0"}, _K[68])
if T(ut) then
info.use = OBJ({t = ut, c = _M.GOLD}, _K[69])
end
do
local _t303 = Object_keys(_M.LAND)
for _t304 = 0, _t303.n - 1 do
local k = _t303[_t304]
repeat
do
local q, d, rx, by, x, y, r, on, hint, no, z
q = info[k]
if (not T(q)) then
do break end
end
do
local _t305 = _M.LAND[k]
d = _t305[0]
rx = _t305[1]
by = _t305[2]
end
x = (_M.W - rx)
y = (_M.H - by)
r = (d / 2)
on = (not (not T(_M.inp.held[k])))
do
local _t306 = _M.co
if T(_t306) then
_t306 = (_M.co.bt == k)
end
local _t307 = _t306
if T(_t307) then
_t307 = (Msin((_M.clock * 10)) > 0)
end
hint = _t307
end
do
local _t308 = _M.deny[k]
if T(_t308) then
_t308 = ((_M.clock - _M.deny[k]) < 0.25)
end
no = _t308
end
push(_M.pads, OBJ({k = k, x = x, y = y, r = r}, _K[70]))
_M.u.globalAlpha = (T(q.off) and 0.45 or 0.86)
_M.disc(x, y, r, (T(hint) and "#fff" or (T(no) and _M.CORAL or (LT(0, q.cd) and "#5a5068" or q.c))))
_M.disc(x, y, (r - 2), (on and "#4a3f5e" or ((k == "use") and _M.GOLD or "#17121f")))
if LT(0, q.cd) then
_M.u:save()
_M.u:beginPath()
_M.u:rect((x - r), ((y + r) - ((2 * r) * q.cd)), (2 * r), ((2 * r) * q.cd))
_M.u:clip()
_M.disc(x, y, (r - 2), "rgba(255,255,255,.2)")
_M.u:restore()
end
z = Mround((r * ((k == "atk") and 0.95 or 1)))
if T(q.t) then
_M.tx(q.t, x, (y - 6), 12, _M.INK, "center")
else
_M.ic(q.ic, (x - (z / 2)), (y - (z / 2)), z, (LT(0, q.cd) and "#8f8499" or q.c))
end
if (q.n ~= nil) then
_M.tx(S(q.n), ((x + r) - 4), ((y + r) - 14), 12, "#fff", "right", _M.INK)
end
_M.u.globalAlpha = 1
end
until true
end
end
do
local _t309
if T(_M.stick) then
_t309 = _M.stick.x
else
_t309 = 78
end
sx = _t309
end
do
local _t310
if T(_M.stick) then
_t310 = _M.stick.y
else
_t310 = (_M.H - 74)
end
sy = _t310
end
_M.u.globalAlpha = (T(_M.stick) and 0.7 or 0.4)
_M.disc(sx, sy, 42, "rgba(216,205,224,.5)")
_M.disc(sx, sy, 40, "rgba(18,14,26,.7)")
do
local _t312 = sx
local _t311
if T(_M.stick) then
_t311 = _M.stick.kx
else
_t311 = 0
end
local _t315 = (_t312 + _t311)
local _t314 = sy
local _t313
if T(_M.stick) then
_t313 = _M.stick.ky
else
_t313 = 0
end
_M.disc(_t315, (_t314 + _t313), 18, "#d8cde0")
end
_M.u.globalAlpha = 1
do return end
end
l = filter(ARR({[0] = "q", "e", "r", "gun", "heal", ("bomb")}, 6), function(k)
return info[k]
end)
x0 = ((_M.W / 2) - ((LEN(l) * 36) / 2))
forEach(l, function(k, i)
local q, x, y, no, hint
q = info[k]
x = (x0 + (i * 36))
y = (_M.H - 40)
do
local _t316 = _M.deny[k]
if T(_t316) then
_t316 = ((_M.clock - _M.deny[k]) < 0.25)
end
no = _t316
end
do
local _t317 = _M.co
if T(_t317) then
_t317 = (_M.co.bt == k)
end
local _t318 = _t317
if T(_t318) then
_t318 = (Msin((_M.clock * 10)) > 0)
end
hint = _t318
end
_M.u.globalAlpha = (T(q.off) and 0.5 or 0.95)
_M.box(x, y, 32, 32, "#17121f", (T(hint) and "#fff" or (T(no) and _M.CORAL or (LT(0, q.cd) and "#5a5068" or q.c))))
_M.ic(q.ic, (x + 6), (y + 5), 20, (LT(0, q.cd) and "#8f8499" or q.c))
if LT(0, q.cd) then
_M.R((x + 2), ((y + 30) - (28 * q.cd)), 28, (28 * q.cd), "rgba(255,255,255,.16)")
end
_M.u.globalAlpha = 1
_M.tx(_M.KEYN[k], (x + 3), (y - 3), 10, "#fff", "left", _M.INK)
if (q.n ~= nil) then
_M.tx(S(q.n), (x + 30), (y + 21), 10, "#fff", "right", _M.INK)
end
end)
if T(ut) then
local t, n
t = ("E " .. S(ut))
n = (_M.tw(t, 12) + 18)
_M.box(((_M.W / 2) - (n / 2)), (_M.H - 66), n, 20, _M.GOLD)
_M.tx(t, (_M.W / 2), (_M.H - 62), 12, _M.INK, "center")
end
end
_M.hud = function()
local p, s, b, hk, full, t, M, cxm, cw, y, bossOn, o
p = _M.run.pl
s = _M.run.st
b = _M.run.boss
if LT(0, p.daze) then
_M.R(0, 0, _M.W, _M.H, ("rgba(255,255,255," .. S(Mmin(0.6, (p.daze * 0.5))) .. ")"))
end
_M.box(6, 6, 42, 50, "#7a1420", "#0a0710")
_M.pic((("hf" .. S(_M.P.char)) .. S(JSON_stringify(_M.P.eq))), 8, 8, 38, 46, function(c)
return _M.V.portrait(c, _M.P.char, OBJ({}, nil), OBJ({face = 1, look = _M.V.look(_M.P)}, _K[71]))
end)
do
local _t320 = _M.P.lv
local _t319
if TN(LEN(_M.P.jobs)) then
_t319 = _M.D.JOBS[_M.P.jobs[(LEN(_M.P.jobs) - 1)]].name
else
_t319 = _M.D.CHARS[_M.P.char].role
end
_M.tx(("Lv " .. S(_t320) .. " " .. S(_t319)), 53, 6, 12, _M.FG, "left", _M.INK)
end
hk = (p.hp / s.hp)
_M.box(52, 21, 146, 13, "#0a0710")
_M.gauge(54, 23, 142, 9, hk, ((hk < 0.3) and ((Msin((_M.clock * 10)) > 0) and "#ff8f7a" or "#ff3b22") or "#e8402c"), "#3a1a22")
_M.R(54, 23, (142 * Mmin(1, hk)), 2, "rgba(255,255,255,.35)")
if LT(0, p.wound) then
_M.R((196 - (142 * Mmin(1, (p.wound / s.hp)))), 23, (142 * Mmin(1, (p.wound / s.hp))), 9, "#5b2a5e")
end
if LT(0, p.ward) then
_M.R(54, 30, (142 * Mmin(1, (p.ward / s.hp))), 2, "#9fd0ff")
end
_M.tx((S(Mceil(p.hp)) .. "/" .. S(s.hp)), 125, 22, 10, "#fff", "center", _M.INK)
_M.box(52, 35, 116, 8, "#0a0710")
_M.gauge(54, 37, 112, 4, (p.stam / s.stam), (((_M.clock - _M.tired) < 0.4) and _M.CORAL or _M.MINT), "#173a34")
_M.box(52, 44, 116, 6, "#0a0710")
_M.gauge(54, 46, 112, 2, (_M.P.xp / _M.E.xpNeed(_M.P.lv)), _M.GOLD, "#3a3018")
if (not T(_M.run.gate)) then
local n, y, o, q
_M.pic("mini", 6, 60, 150, 42, function(c)
return _M.V["map"](c, _M.run)
end, true)
_M.hit(6, 60, 150, 42, function()
return _M.kit("map")
end)
n = _M.run:left()
_M.tx(_M.run.room.name, 8, 105, 12, (T(_M.run.room.hot) and "#ff8f7a" or _M.FG), "left", _M.INK)
if T(n) then
_M.tx(("남은 적 " .. S(n)), (14 + _M.tw(_M.run.room.name, 12)), 105, 12, "#ff8f7a", "left", _M.INK)
end
y = 121
o = _M.run.order
q = _M.run.ruleUi
if T(o) then
_M.tx((T(o.done) and "의뢰 끝" or ("의뢰 · " .. S(_M.E.orderText(o, _M.run.zi, "short")) .. (LT(1, o.need) and (" " .. S(Mfloor(o.n)) .. "/" .. S(o.need)) or ""))), 8, y, 12, (T(o.done) and _M.MINT or (T(o.broken) and "#ff8f7a" or _M.GOLD)), "left", _M.INK)
y = (y + 16)
end
if T(q) then
_M.tx((S(q.text) .. (T(q.n) and (" " .. S(q.n) .. "초") or "")), 8, y, 10, (T(q.warn) and "#ff8f7a" or _M.DIM), "left", _M.INK)
end
end
_M.btn("", (_M.W - 38), 6, 32, 26, _M.pause, OBJ({ed = "#4a4058"}, _K[72]))
_M.R((_M.W - 27), 12, 3, 12, _M.FG)
_M.R((_M.W - 21), 12, 3, 12, _M.FG)
full = LE(s.bag, _M.run.bagN)
_M.btn((S(_M.run.bagN) .. "/" .. S(s.bag)), (_M.W - 118), 6, 76, 26, function()
return _M.kit("bag")
end, OBJ({ic = "bag", tc = (full and "#ff8f7a" or _M.FG), dot = _M.canUp()}, _K[73]))
t = Mmax(0, Mceil(_M.run.time))
_M.tx((T(_M.run.night) and "밤" or (S(Mfloor((t / 60))) .. ":" .. padStart(S(MOD(t, 60)), 2, "0"))), (_M.W - 126), 11, 15, (T(_M.run.night) and "#ff8f7a" or (LE(t, _M.D.RULES.dusk) and "#ffc44d" or _M.FG)), "right", _M.INK)
if LT(1, _M.run.streak) then
_M.tx((S(_M.run.streak) .. " 연속"), (_M.W - 8), 40, 24, "#ffd23f", "right", "#8a1a14")
end
M = (LT(700, _M.W) and 200 or 212)
cxm = ((_M.W / 2) + (LT(700, _M.W) and 0 or 12))
cw = (_M.W - (2 * M))
y = ((T(_M.run.night) and (not T(b))) and 8 or 10)
do
local _t321 = b
if T(_t321) then
_t321 = b.aware
end
local _t322 = _t321
if T(_t322) then
_t322 = (not T(b.dead))
end
local _t323 = _t322
if T(_t323) then
_t323 = (not ((T(_M.hold) and T(_M.msg)) and (_M.msg.cls == "boss")))
end
bossOn = _t323
end
if T(bossOn) then
local bw, k
bw = Mmin(320, cw)
k = Mmax(0, (b.hp / b.max))
_M.tx(b.b.name, cxm, 5, 12, "#fff", "center", "#c51f1a")
_M.box((cxm - (bw / 2)), 20, bw, 13, "#0a0710")
_M.gauge(((cxm - (bw / 2)) + 2), 22, (bw - 4), 9, k, "#ff3b22", "#3a1a22")
_M.R(((cxm - (bw / 2)) + 2), 22, ((bw - 4) * k), 2, "#ff9a52")
y = 40
if T(b.say) then
local q, t2, hd, n
q = b.say
t2 = ("“" .. S(q.text) .. "”")
do
local _t324
if T(q.show) then
_t324 = (T(q.from) and (S(q.from) .. "의 " .. S(q.name)) or q.name)
else
_t324 = ""
end
hd = _t324
end
do
local _t326 = _M.tw(t2, 12)
local _t325
if T(hd) then
_t325 = _M.tw(hd, 10)
else
_t325 = 0
end
n = (Mmax(_t326, _t325) + 16)
end
_M.box((cxm - (n / 2)), y, n, (T(hd) and 33 or 20), "rgba(5,3,8,.92)", _M.CORAL)
if T(hd) then
_M.tx(hd, cxm, (y + 4), 10, "#ff9a88", "center")
end
_M.tx(t2, cxm, (y + (T(hd) and 17 or 4)), 12, "#fff", "center")
y = (y + (T(hd) and 38 or 25))
end
end
if (T(_M.big()) and T(_M.msg)) then
if T(_M.msg.a) then
local sz, y0, q
_M.u.globalAlpha = (LT(0, _M.fade) and (_M.fade / 0.32) or 1)
sz = ((_M.msg.cls == "gate") and 24 or 36)
y0 = Mmax((y + 4), (T(bossOn) and 70 or 60))
_M.tx(_M.msg.a, (_M.W / 2), y0, sz, "#fff", "center", "#c51f1a")
q = ((y0 + sz) + 6)
do
local _t327, _t328 = ITER(_M.wrap(_M.msg.b, (_M.W - 60), 12)), 0
while _t328 < _t327.n do
local l
l = _t327[_t328]
_t328 = _t328 + 1
do
_M.tx(l, (_M.W / 2), q, 12, "#ffe9d2", "center", _M.INK)
q = (q + 16)
end
end
end
_M.u.globalAlpha = 1
end
else
if T(_M.co) then
local t2, l, n
do
local _t329
if (T(_M.touch) or (not T(_M.co.key))) then
_t329 = _M.co.text
else
_t329 = _M.co.key
end
t2 = _t329
end
l = _M.wrap(t2, (cw - 16), 12)
n = (MmaxV(UNPACK(map(l, function(q)
return _M.tw(q, 12)
end))) + 20)
_M.box((cxm - (n / 2)), y, n, ((LEN(l) * 16) + 6), "rgba(12,8,18,.94)", _M.MINT)
forEach(l, function(q, i)
return _M.tx(q, cxm, ((y + 5) + (i * 16)), 12, "#fff", "center")
end)
y = (y + ((LEN(l) * 16) + 11))
end
forEach(_M.notes, function(n)
_M.u.globalAlpha = Mmin(1, (n.t * 4))
do
local _t330, _t331 = ITER(_M.wrap(n.s, cw, 12)), 0
while _t331 < _t330.n do
local l
l = _t330[_t331]
_t331 = _t331 + 1
do
local lw
lw = (_M.tw(l, 12) + 12)
_M.R((cxm - (lw / 2)), (y - 1), lw, 15, "rgba(8,5,13,.72)")
_M.tx(l, cxm, (y + 1), 12, n.c, "center", _M.INK)
y = (y + 16)
end
end
end
_M.u.globalAlpha = 1
end)
end
if T(_M.find_) then
local g, r, w_, x, l, h
g = _M.find_.g
r = _M.D.RARITY[g.rar]
w_ = Mmin(300, (_M.W - 330))
x = ((_M.W / 2) - (w_ / 2))
do
local _t333
if T(g.u) then
_t333 = _M.D.UNIQUES[g.u].desc
else
local _t332
if (g.slot == "gun") then
_t332 = _M.D.GUN[g.base].tip
else
_t332 = _M.gearLine(g)
end
_t333 = _t332
end
l = _t333
end
h = Mmax(48, (36 + _M.ph(l, (w_ - 60), 10)))
_M.box(x, 44, w_, h, "rgba(12,8,18,.94)", r.color)
_M.gi(g, (x + 6), 50, 36)
_M.tx((S(r.name) .. " " .. S(_M.gname(g))), (x + 50), 49, 15, r.color)
_M.pa(l, (x + 50), 69, (w_ - 58), 10, "#cfc4d8")
end
if T(_M.part) then
local k, n
k = findIndex(_M.D.ZONES, function(z)
return (z.part == _M.part.name)
end)
n = Mmin(5, LEN(filter(_M.D.ZONES, function(z)
local _t334 = z.part
if T(_t334) then
_t334 = _M.P.zones[z.id].boss
end
return _t334
end)))
_M.box(((_M.W / 2) - 130), 96, 260, 92, "rgba(12,8,18,.95)", _M.MINT)
forEach(_M.PARTS, function(d, i)
local has_, nw, j
has_ = ((i == k) or _M.P.zones[_M.D.ZONES[i].id].boss)
nw = (i == k)
j = (nw and (Mmax(0, (1 - (_M.part.t * 3))) * 30) or 0)
_M.box((((_M.W / 2) - 117) + (i * 48)), 106, 42, 42, (T(has_) and "#1d3a34" or "#17121f"), (nw and "#fff" or (T(has_) and _M.MINT or "#41384f")))
if T(has_) then
_M.partIc(i, (((_M.W / 2) - 112) + (i * 48)), (111 - j), 32)
end
end)
_M.tx((S(_M.part.name) .. ". 무전기 " .. S(n) .. "/5"), (_M.W / 2), 160, 15, "#fff", "center")
end
if T(_M.cast) then
local k
k = Mmin(1, (_M.cast.t * 8))
_M.u.globalAlpha = Mmax(0, Mmin(1, ((1.1 - _M.cast.t) * 4)))
_M.tx(_M.cast.s, ((_M.W / 2) - ((1 - k) * 90)), 196, 30, _M.GOLD, "center", "#8a1a14")
_M.u.globalAlpha = 1
end
_M.drawPads()
o = _M.run.offer
if ((((T(o) and (not T(_M.run.near))) and (not T(_M.run.nearExit))) and (not T(p.search))) and (not T(_M.run.over))) then
local r, l, w_, Y, v
r = _M.D.RARITY[o.g.rar]
l = (T(_M.touch) and 176 or ((_M.W / 2) - 160))
w_ = (T(_M.touch) and Mmin(300, ((_M.W - 176) - 96)) or 320)
Y = (_M.H - (T(_M.touch) and 104 or 86))
_M.box(l, Y, w_, 36, "rgba(12,8,18,.95)", r.color)
_M.tx((S(r.name) .. " " .. S(_M.gname(o.g))), (l + 8), (Y + 4), 12, r.color)
v = _M.gainTx(o.g)
_M.tx(v, (l + 8), (Y + 21), 10, "#cfc4d8")
_M.box(((l + w_) - 86), (Y + 5), 80, 26, _M.PAN2, "#4a4058")
_M.tx((T(_M.touch) and "바꿔 들기" or "R 바꿔 들기"), ((l + w_) - 46), (Y + 11), 12, _M.FG, "center")
_M.hit(l, Y, w_, 36, function()
_M.inp.press.swap = 1
end)
end
if (((not T(_M.touch)) and LT(_M.P.stats.runs, 3)) and (not T(_M.run.near))) then
_M.tx("이동 ←→  점프 Space  공격 J  회피 K  뒤지기 E  가방 B", (_M.W / 2), ((_M.H - 12) + 2), 10, "rgba(255,255,255,.55)", "center", _M.INK)
end
end
_M.KM = OBJ({space = "jump", w = "jump", up = "jump", j = "atk", z = "atk", k = "dodge", x = "dodge", lshift = "dodge", l = "gun", c = "gun", u = "q", [1] = "q", i = "e", [2] = "e", o = "r", [3] = "r", e = "use", q = "heal", f = "bomb", r = "swap"}, _K[74])
_M.DK = OBJ({left = "l", a = "l", right = "r", d = "r", down = "d", s = "d"}, _K[75])
_M.setDir = function()
_M.inp.mx = ((T(_M.dirs.r) and 1 or 0) - (T(_M.dirs.l) and 1 or 0))
_M.inp.down = (not (not T(_M.dirs.d)))
end
_M.UI = OBJ({init = function(w_, h, t)
local f
_M.touch = t
_M.cv = G_document.createElement("canvas")
_M.uc = G_document.createElement("canvas")
_M.u = _M.uc:getContext("2d")
_M.V.init(_M.cv)
_M.UI.resize(w_, h)
_M.S_ = _M.E.loadStore(function(k)
return root.STORE.rd(k)
end)
if T(_M.S_.last) then
_M.sel = _M.S_.last
end
if T(_M.S_.bad) then
root.STORE.wr((S(_M.E.KEY2) .. "_bad"), _M.S_.bad)
_M.S_.bad = nil
end
if (root.STORE.rd("mute") == "1") then
_M.A.toggle()
end
f = root.STORE.rd("fx")
if T(f) then
_M.V.lowfx((f == "0"))
end
_M.A.start()
_M.title()
end, resize = function(w_, h)
clear(_M.ICP)
clear(_M.PIC)
_M.W = w_
_M.H = h
_M.uc.width = w_
_M.uc.height = h
_M.V.resize(w_, h, true)
if T(_M.run) then
local c
c = _M.run
_M.V.setRun(c)
_M.V.draw(0)
end
end, frame = function(dt)
_M.clock = (_M.clock + dt)
if (_M.scene == "play") then
_M.tick(dt)
end
_M.u:setTransform(1, 0, 0, 1, 0, 0)
_M.u:clearRect(0, 0, _M.W, _M.H)
_M.hits = ARR({}, 0)
_M.regs = ARR({}, 0)
_M.clip = nil
_M.offy = 0
if (not (T(_M.modal) and T(_M.modal.solid))) then
if (_M.scene == "title") then
_M.drawTitle()
else
if (_M.scene == "home") then
_M.drawHome()
else
if T(_M.run) then
_M.hud()
end
end
end
end
if T(_M.modal) then
local m
_M.hits = ARR({}, 0)
_M.regs = ARR({}, 0)
if (not T(_M.modal.solid)) then
_M.R(0, 0, _M.W, _M.H, "rgba(8,5,13,.84)")
end
m = _M.modal
m.draw((_M.clock - m.at))
end
end, game = function()
do
local _t335
if ((_M.scene == "play") and (not ((T(_M.modal) and T(_M.modal.solid)) and (not T(_M.modal.kit))))) then
_t335 = _M.cv
else
_t335 = nil
end
return _t335
end
end, ui = function()
do
return _M.uc
end
end, down = function(id, x, y, t)
local q
if T(t) then
_M.touch = true
end
if (((_M.scene == "play") and (not T(_M.modal))) and T(_M.run)) then
do
local i
i = (LEN(_M.hits) - 1)
while true do
if not LE(0, i) then break end
do
if T(_M.inside(_M.hits[i], x, y)) then
_M.press = OBJ({id = id, x = x, y = y, mv = false}, _K[76])
do return end
end
end
i = i - 1
end
end
if T(_M.touch) then
local b, bd
b = nil
bd = 1000000000
do
local _t336, _t337 = ITER(_M.pads), 0
while _t337 < _t336.n do
local q
q = _t336[_t337]
_t337 = _t337 + 1
do
local d
d = (Mhypot((q.x - x), (q.y - y)) - q.r)
if ((d < 9) and LT(d, bd)) then
b = q
bd = d
end
end
end
end
if T(b) then
_M.inp.press[b.k] = 1
_M.inp.held[b.k] = 1
_M.ptr[id] = b.k
do return end
end
if (LT(x, (_M.W * 0.5)) and (not T(_M.stick))) then
_M.stick = OBJ({id = id, x = x, y = y, kx = 0, ky = 0}, _K[77])
do return end
end
do return end
end
_M.inp.press.atk = 1
do return end
end
q = nil
do
local _t338, _t339 = ITER(_M.regs), 0
while _t339 < _t338.n do
local g
g = _t338[_t339]
_t339 = _t339 + 1
do
if (((LE(g.x, x) and LT(x, (g.x + g.w))) and LE(g.y, y)) and LT(y, (g.y + g.h))) then
q = g.q
end
end
end
end
do
local _t341 = id
local _t342 = x
local _t343 = y
local _t344 = q
local _t340
if T(q) then
_t340 = q.v
else
_t340 = 0
end
_M.press = OBJ({id = _t341, x = _t342, y = _t343, mv = false, q = _t344, v0 = _t340}, _K[78])
end
end, move = function(id, x, y)
if (T(_M.stick) and (_M.stick.id == id)) then
local dx, dy, l, m
dx = (x - _M.stick.x)
dy = (y - _M.stick.y)
l = OR(Mhypot(dx, dy), 1)
m = Mmin(30, l)
_M.inp.mx = ((Mabs(dx) < 8) and 0 or Mmax((-1), Mmin(1, (dx / 28))))
_M.inp.down = (dy > 22)
_M.stick.kx = ((dx / l) * m)
_M.stick.ky = ((dy / l) * m)
if LT(56, l) then
_M.stick.x = (x - ((dx / l) * 56))
_M.stick.y = (y - ((dy / l) * 56))
end
do return end
end
if (T(_M.press) and (_M.press.id == id)) then
local dy
dy = (y - _M.press.y)
if ((Mabs(dy) > 6) or (Mabs((x - _M.press.x)) > 12)) then
_M.press.mv = true
end
if (T(_M.press.mv) and T(_M.press.q)) then
_M.press.q.v = Mmax(0, Mmin(_M.press.q.max, (_M.press.v0 - dy)))
end
end
end, up = function(id, x, y)
if (T(_M.stick) and (_M.stick.id == id)) then
_M.stick = nil
_M.inp.mx = 0
_M.inp.down = false
_M.setDir()
do return end
end
if T(_M.ptr[id]) then
_M.inp.held[_M.ptr[id]] = 0
_M.ptr[id] = nil
do return end
end
if (T(_M.press) and (_M.press.id == id)) then
local p
p = _M.press
_M.press = nil
if T(p.mv) then
do return end
end
do
local i
i = (LEN(_M.hits) - 1)
while true do
if not LE(0, i) then break end
do
if T(_M.inside(_M.hits[i], p.x, p.y)) then
local h
h = _M.hits[i]
h.fn()
do return end
end
end
i = i - 1
end
end
end
end, wheel = function(dy, x, y)
do
local _t345, _t346 = ITER(_M.regs), 0
while _t346 < _t345.n do
local g
g = _t345[_t346]
_t346 = _t346 + 1
do
if (((LE(g.x, x) and LT(x, (g.x + g.w))) and LE(g.y, y)) and LT(y, (g.y + g.h))) then
g.q.v = Mmax(0, Mmin(g.q.max, (g.q.v - (dy * 36))))
end
end
end
end
end, key = function(k, dn)
if T(_M.DK[k]) then
_M.dirs[_M.DK[k]] = (T(dn) and 1 or 0)
_M.setDir()
if ((_M.scene == "play") and (not T(_M.modal))) then
do return end
end
end
if (not T(dn)) then
if T(_M.KM[k]) then
_M.inp.held[_M.KM[k]] = 0
end
do return end
end
if T(_M.modal) then
local n
n = (OBJ({[1] = 0, [2] = 1, [3] = 2}, _K[79]))[k]
if (T(_M.modal.pick) and (n ~= nil)) then
if T(_M.hits[n]) then
_M.hits[n].fn()
end
do return end
end
if (T(_M.modal.esc) and ((k == "escape") or (T(_M.modal.kit) and ((((k == "b") or (k == "tab")) or (k == "m")) or (k == "t"))))) then
do
return _M.modal.esc()
end
end
if ((((((k == "return") or (k == "escape")) and (not T(_M.modal.pick))) and (not T(_M.modal.kit))) and TN(LEN(_M.hits))) and T(_M.ready())) then
local _ = (_M.hits[(LEN(_M.hits) - 1)]).fn()
end
do return end
end
if (_M.scene == "home") then
local i
i = (TONUM(k) - 1)
if ((i >= 0) and (i < LEN(_M.TABS))) then
_M.tab = _M.TABS[i][0]
end
if (k == "escape") then
_M.save()
_M.sel = _M.P.char
_M.title()
end
do return end
end
if (_M.scene ~= "play") then
do return end
end
if ((k == "escape") or (k == "p")) then
do
return _M.pause()
end
end
if ((k == "b") or (k == "tab")) then
do
return _M.kit("bag")
end
end
if (k == "t") then
do
return _M.kit("tree")
end
end
if (k == "m") then
do
return _M.kit("map")
end
end
if T(_M.KM[k]) then
_M.inp.press[_M.KM[k]] = 1
_M.inp.held[_M.KM[k]] = 1
end
end, blur = function()
do
_M.dirs.d = 0
local _t347 = _M.dirs.d
_M.dirs.r = _t347
local _t348 = _M.dirs.r
_M.dirs.l = _t348
end
_M.inp.held = OBJ({}, nil)
_M.stick = nil
_M.setDir()
if (T(_M.run) and (not T(_M.run.over))) then
_M.save()
if ((_M.scene == "play") and (not T(_M.modal))) then
_M.pause()
end
end
end, quit = function()
_M.save()
end, back = function()
_M.UI.key("escape", true)
end, dbg = function()
do
return OBJ({run = _M.run, P = _M.P, S = _M.S_, modal = _M.modal, scene = _M.scene, hits = _M.hits, regs = _M.regs, tab = _M.tab, inp = _M.inp, E = _M.E, D = _M.D, W = _M.W, H = _M.H, scr = _M.scr, go = _M.go_, home = _M.home, win = _M.win, result = _M.result, growth = _M.growth, kit = _M.kit, pause = _M.pause, crate = _M.crate, orders = _M.orders, event = _M.event, setTab = function(t)
_M.tab = t
local _t349 = _M.tab
return _t349
end, setSub = function(t)
_M.sub = t
local _t350 = _M.sub
return _t350
end, setGs = function(t)
_M.gs = t
local _t351 = _M.gs
return _t351
end, setCat = function(t)
_M.cat = t
local _t352 = _M.cat
return _t352
end, setP = function(p)
_M.P = p
_M.S_.slots[p.char] = p
end, closeM = _M.closeM, radio = _M.radio, title = _M.title, touch = function(t)
_M.touch = t
local _t353 = _M.touch
return _t353
end}, _K[80])
end
end}, _K[81])
root.UI = _M.UI
return _M
