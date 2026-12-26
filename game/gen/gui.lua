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
KEYS({"solid", "end"}),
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
KEYS({"ic"}),
KEYS({"esc"}),
KEYS({"solid", "kit", "esc"}),
KEYS({"off", "sub"}),
KEYS({"atk", "dodge", "jump", "q", "e", "r", "bomb", "gun", "heal", "use"}),
KEYS({"atk", "dodge", "jump", "q", "e", "r", "bomb", "gun", "heal", "use", "stick"}),
KEYS({"pad", "hud", "pa", "ac", "pn", "mv", "cam", "shake", "vib", "num", "mus", "sfx", "keys"}),
KEYS({"a", "x", "y", "s"}),
KEYS({"x", "y", "r", "off"}),
KEYS({"n", "a", "b"}),
KEYS({"stat", "map", "top", "streak", "note", "offer", "bar"}),
KEYS({"x", "y", "bx", "by", "s"}),
KEYS({"a", "x", "y", "s", "off"}),
KEYS({"space", "w", "up", "j", "z", "k", "x", "lshift", "l", "c", "u", "1", "i", "2", "o", "3", "e", "q", "f", "r", "b", "tab", "t", "m", "left", "a", "right", "d", "down", "s"}),
KEYS({"space", "lshift", "rshift", "lctrl", "rctrl", "lalt", "left", "right", "up", "down", "tab", "return", "backspace"}),
KEYS({"k", "x", "y", "r", "dir"}),
KEYS({"ic", "cd", "c"}),
KEYS({"ic", "n", "off", "c"}),
KEYS({"ic", "c"}),
KEYS({"t", "c"}),
KEYS({"k", "x", "y", "r"}),
KEYS({"face", "look"}),
KEYS({"ed"}),
KEYS({"ic", "tc", "dot"}),
KEYS({"tc", "c", "ed"}),
KEYS({"w"}),
KEYS({"solid", "esc"}),
KEYS({"solid", "key"}),
KEYS({"k", "g", "px", "py", "fold"}),
KEYS({"k", "t", "x", "y", "w", "h", "s", "off", "n"}),
KEYS({"atk", "dodge", "jump", "heal", "bomb", "gun", "q", "e", "r"}),
KEYS({"sz"}),
KEYS({"id", "pan", "ox", "oy"}),
KEYS({"id", "q", "ox", "oy"}),
KEYS({"edit", "esc", "grab", "drag", "drop"}),
KEYS({"id", "x", "y", "mv"}),
KEYS({"id", "x", "y", "kx", "ky", "fix"}),
KEYS({"id", "x", "y", "kx", "ky"}),
KEYS({"id", "x", "y", "mv", "q", "v0"}),
KEYS({"run", "P", "S", "modal", "scene", "hits", "regs", "tab", "inp", "E", "D", "W", "H", "scr", "go", "home", "win", "result", "growth", "kit", "pause", "crate", "orders", "event", "setTab", "setSub", "setGs", "setCat", "setP", "closeM", "radio", "title", "settings", "editor", "keysM", "preset", "CFG", "padAt", "grpAt", "saveCfg", "touch"}),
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
do
local _t4 = x
local _t3
if on then
_t3 = _M.CORAL
else
_t3 = "rgba(12,8,18,.92)"
end
_M.box(_t4, 160, 92, 58, _t3, (on and "#ffd9c9" or "#4a4058"))
end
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
_M.btn("화면·조작", (_M.W - 176), 8, 80, 26, function()
return _M.settings(_M.closeM)
end)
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
forEach(_M.TABS, function(_t5, j)
local k, n, i
k = _t5[0]
n = _t5[1]
i = _t5[2]
local y, on
y = (4 + (j * 50))
on = (_M.tab == k)
if on then
_M.R(0, y, 70, 48, _M.PAN2)
_M.R(0, y, 3, 48, _M.CORAL)
end
do
local _t7 = i
local _t8 = (y + 6)
local _t6
if on then
_t6 = _M.CORAL
else
_t6 = "#8f8499"
end
_M.ic(_t7, 23, _t8, 24, _t6)
end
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
local _t10 = _M.D.CHARS[_M.P.char].name
local _t11 = _M.P.lv
local _t9
if TN(LEN(_M.P.jobs)) then
_t9 = _M.D.JOBS[_M.P.jobs[(LEN(_M.P.jobs) - 1)]].name
else
_t9 = _M.D.CHARS[_M.P.char].role
end
_M.tx((S(_t10) .. " · Lv " .. S(_t11) .. " " .. S(_t9) .. (T(_M.P.hungry) and " · 굶주림: 체력 -20%" or "") .. (T(_M.P.items.meal) and " · 든든함" or "")), (_M.CX() + 104), 8, 12, "#ffe9d2", "left", _M.INK)
end
x = _M.CX()
it = concat(map(Object_entries(_M.D.MATS), function(_t12)
local k, m
k = _t12[0]
m = _t12[1]
return ARR({[0] = _M.D.MICON[k], m.color, (OR(_M.P.mats[k], 0))}, 3)
end), ARR({[0] = ARR({[0] = _M.ICON.heart, "#ff6a62", (_M.P.items.bandage)}, 3), (ARR({[0] = _M.ICON.bomb, "#ffb052", (_M.P.items.molotov)}, 3))}, 2))
_M.box(x, 24, _M.CW(), 18, "rgba(18,14,26,.94)")
st = (_M.CW() / LEN(it))
forEach(it, function(_t13, j)
local i, c, n
i = _t13[0]
c = _t13[1]
n = _t13[2]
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
forEach(ARR({[0] = ARR({[0] = "sk", ("스킬")}, 2), ARR({[0] = "fd", ("분야")}, 2), (ARR({[0] = "ms", ("숙련")}, 2))}, 3), function(_t14, i)
local k, n
k = _t14[0]
n = _t14[1]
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
local _t16 = S(lv)
local _t17 = (x + 14)
local _t18 = (Y + 5)
local _t15
if on then
_t15 = c
else
_t15 = "#6d6379"
end
_M.tx(_t16, _t17, _t18, 12, _t15, "center")
end
forEach(o, function(v, j)
local X, s, tc
X = ((x + 26) + (j * bw))
s = (set_[t] == v)
do
local _t22 = X
local _t23 = Y
local _t24 = (bw - 4)
local _t19
if s then
_t19 = c
else
_t19 = nil
end
local _t21 = _t19
local _t20
if (on and (not T(set_[t]))) then
_t20 = c
else
_t20 = ((_M.seeT[id] == (t + v)) and "#fff" or nil)
end
_M.btn("", _t22, _t23, _t24, 22, function()
_M.seeT[id] = (t + v)
if T(_M.E.twSet(_M.P, id, t, v)) then
_M.A.play("level")
_M.save()
else
_M.A.play("ui")
end
end, OBJ({c = _t21, ed = _t20}, _K[6]))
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
forEach(fs, function(_t25, i)
local k, q
k = _t25[0]
q = _t25[1]
local X, on, n
X = (x + (i * bw))
on = (k == _M.fd)
n = _M.E.treeUsed(_M.P, k)
do
local _t28 = X
local _t29 = y
local _t30 = (bw - 3)
local _t26
if on then
_t26 = _M.mix(q.color, _M.INK, 0.65)
else
_t26 = _M.PAN
end
local _t31 = _t26
local _t27
if on then
_t27 = q.color
else
_t27 = "#2a2433"
end
_M.box(_t28, _t29, _t30, 36, _t31, _t27)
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
forEach(_M.LK, function(_t32)
local a, b
a = _t32[0]
b = _t32[1]
local on
do
local _t33 = _M.P.tree[f.nodes[a].id]
if T(_t33) then
_t33 = _M.P.tree[f.nodes[b].id]
end
on = _t33
end
do
local _t34
if T(on) then
_t34 = f.color
else
_t34 = "#453a5c"
end
_M.u.strokeStyle = _t34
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
local _t35 = m.open
if T(_t35) then
_t35 = (not full)
end
local _t36 = _t35
if T(_t36) then
_t36 = LE(m.cost, pts)
end
can = _t36
end
do
local _t37
if (T(m.rank) or T(can)) then
_t37 = f.color
else
_t37 = "#574a70"
end
c = _t37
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
local _t39 = (r - 2)
local _t38
if T(m.rank) then
_t38 = _M.mix(f.color, _M.INK, 0.5)
else
_t38 = "#17121f"
end
poly(_t39, _t38)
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
local _t40, _t41 = ITER(cl), 0
while _t41 < _t40.n do
local c
c = _t40[_t41]
_t41 = _t41 + 1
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
local _t43 = ("피해 +" .. S(_M.pc(((q.lv - 1) * _M.D.MASTER.dmg))) .. ((c == sp) and (" · 전문가: 숙련 " .. S(_M.D.MASTER.spec) .. "배, 피해 +" .. S(_M.pc(_M.D.MASTER.specDmg))) or ""))
local _t44 = (x + 186)
local _t45 = (y + 10)
local _t42
if (c == sp) then
_t42 = C.color
else
_t42 = _M.DIM
end
_M.tx(_t43, _t44, _t45, 10, _t42)
end
_M.tx(C.list, (x + 186), (y + 23), 10, _M.DIM)
forEach(C.perks, function(k, i)
local on
on = LE(k.lv, q.lv)
do
local _t47 = S(k.lv)
local _t48 = (x + 20)
local _t49 = ((y + 43) + (i * 14))
local _t46
if on then
_t46 = C.color
else
_t46 = "#6d6379"
end
_M.tx(_t47, _t48, _t49, 10, _t46, "center")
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
local _t51 = _M.cat
local _t50 = find(ks, function(k)
return _M.seen(_M.cat, k)
end)
if not T(_t50) then
_t50 = ks[0]
end
_M.pk = OBJ({c = _t51, k = _t50}, _K[11])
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
forEach(cs, function(_t52, i)
local k, c
k = _t52[0]
c = _t52[1]
local a, b
a = 0
b = 0
do
local _t53, _t54 = ITER(keys(c)), 0
while _t54 < _t53.n do
local q
q = _t53[_t54]
_t54 = _t54 + 1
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
local _t55
if T(n) then
_t55 = o.name
else
_t55 = "아직 모른다"
end
nm = _t55
end
if (not T(n)) then
t = ((_M.cat == "skill") and "이 스킬을 가진 직업을 골라 쓰면 적힌다" or (((_M.cat == "foe") or (_M.cat == "boss")) and "만나서 쓰러뜨리면 적힌다" or ((_M.cat == "secret") and "벽의 금 간 곳을 부수면 찾을 수 있다" or "손에 넣으면 적힌다")))
else
do
local _t56 = _M.D.LORE[k]
if not T(_t56) then
_t56 = o.desc
end
t = OR(_t56, "")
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
do
local _t58 = X
local _t59 = Y
local _t60 = (gw - 4)
local _t57
if on then
_t57 = _M.PAN2
else
_t57 = _M.PAN
end
_M.box(_t58, _t59, _t60, 88, _t57, (on and "#fff" or "#2a2433"))
end
_M.dpic(_M.cat, k, ((X + ((gw - 4) / 2)) - 29), (Y + 3), 58)
do
local _t61
if T(ok) then
_t61 = C.of(k).name
else
_t61 = "???"
end
nm = _t61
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
local _t62 = Object_keys(_M.D.JOBS)
for _t63 = 0, _t62.n - 1 do
local j = _t62[_t63]
do
do
local _t64 = (OBJ({runner = "moon", scav = "bag", medic = "drop", toxic = "drop", guard = "shield", blaster = "bomb"}, _K[18]))[j]
if not T(_t64) then
_t64 = j
end
_M.SIC[_M.D.JOBS[j].skill] = _t64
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
_M.PAN = "#17121f"
_M.PAN2 = "#241d31"
_M.CORAL = "#ff4b36"
_M.INK = "#0a0810"
_M.DIM = "#a99fb2"
_M.FG = "#f7efe3"
_M.MINT = "#35f0c2"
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
local _t65
if (T(_M.run) and (not T(_M.run.over))) then
_t65 = _M.run:sack()
else
_t65 = nil
end
_M.P.away = _t65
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
local _t66 = c
if not T(_t66) then
_t66 = _M.FG
end
_M.u.fillStyle = _t66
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
local _t67, _t68 = ITER(split(s, "\n")), 0
while _t68 < _t67.n do
local para
para = _t67[_t68]
_t68 = _t68 + 1
do
local ln
ln = ""
do
local _t69, _t70 = ITER(split(para, " ")), 0
while _t70 < _t69.n do
local wd
wd = _t69[_t70]
_t70 = _t70 + 1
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
local _t71, _t72 = ITER(split(wd, "")), 0
while _t72 < _t71.n do
local ch
ch = _t71[_t72]
_t72 = _t72 + 1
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
local _t73, _t74 = ITER(_M.wrap(s, w_, OR(sz, 12))), 0
while _t74 < _t73.n do
local l
l = _t73[_t74]
_t74 = _t74 + 1
do
do
local _t76 = l
local _t75
if (al == "center") then
_t75 = (x + (w_ / 2))
else
_t75 = x
end
_M.tx(_t76, _t75, y, sz, c, al)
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
local _t77 = c
if not T(_t77) then
_t77 = _M.FG
end
z.fillStyle = _t77
end
do
local _t78 = _M.ICON[k]
if not T(_t78) then
_t78 = _M.GIC[k]
end
local _t79 = _t78
if not T(_t79) then
_t79 = _M.BIC[k]
end
local _t80 = _t79
if not T(_t80) then
_t80 = k
end
fill(z, NewPath2D(_t80))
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
_M.GT = nil
_M.hit = function(x, y, w_, h, fn, id)
local y0
if T(_M.GT) then
x = (_M.GT.x + ((x - _M.GT.bx) * _M.GT.s))
y = (_M.GT.y + ((y - _M.GT.by) * _M.GT.s))
w_ = (w_ * _M.GT.s)
h = (h * _M.GT.s)
end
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
if T(_M.GT) then
x = (_M.GT.x + ((x - _M.GT.bx) * _M.GT.s))
y = (_M.GT.y + ((y - _M.GT.by) * _M.GT.s))
w_ = (w_ * _M.GT.s)
h = (h * _M.GT.s)
end
do
return _M.down0(x, y, w_, h)
end
end
_M.down0 = function(x, y, w_, h)
local _t81 = _M.press
if T(_t81) then
_t81 = (not T(_M.press.mv))
end
local _t82 = _t81
if T(_t82) then
_t82 = _M.inside(OBJ({x = x, y = (y + _M.offy), w = w_, h = h, c = _M.clip}, _K[25]), _M.press.x, _M.press.y)
end
return _t82
end
_M.btn = function(s, x, y, w_, h, fn, o)
local off, d, c, tc, sz, n, th, ty
do
local _t83 = o
if not T(_t83) then
_t83 = OBJ({}, nil)
end
o = _t83
end
off = o.off
d = ((not T(off)) and _M.down(x, y, w_, h))
do
local _t85
if T(off) then
_t85 = "#2a2433"
else
local _t84 = o.c
if not T(_t84) then
_t84 = _M.PAN2
end
_t85 = _t84
end
c = _t85
end
do
local _t87
if T(off) then
_t87 = "#6f667b"
else
local _t86 = o.tc
if not T(_t86) then
_t86 = (((((o.c == _M.CORAL) or (o.c == _M.MINT)) or (o.c == _M.GOLD)) or (o.c == _M.PAPER)) and _M.INK or _M.FG)
end
_t87 = _t86
end
tc = _t87
end
if (not T(d)) then
_M.box(x, (y + 2), w_, h, "#050308")
end
do
local _t91 = x
local _t92 = (y + (T(d) and 2 or 0))
local _t93 = w_
local _t94 = h
local _t95 = c
local _t90 = o.ed
if not T(_t90) then
local _t89
if T(off) then
_t89 = "#2a2433"
else
local _t88
if T(o.c) then
_t88 = c
else
_t88 = "#4a4058"
end
_t89 = _t88
end
_t90 = _t89
end
_M.box(_t91, _t92, _t93, _t94, _t95, _t90)
end
if ((not T(off)) and (not T(d))) then
_M.R((x + 3), (y + 1), (w_ - 6), 1, "rgba(255,255,255,.28)")
end
sz = OR(o.sz, 12)
n = (T(o.sub) and 2 or 1)
do
local _t96
if LT(1, n) then
_t96 = (_M.LHT(sz) + 12)
else
_t96 = (_M.LHT(sz) - 3)
end
th = _t96
end
ty = ((y + (T(d) and 2 or 0)) + Mround(((h - th) / 2)))
if T(o.ic) then
_M.ic(o.ic, (x + (T(s) and 7 or ((w_ - 20) / 2))), ((y + ((h - 20) / 2)) + (T(d) and 2 or 0)), 20, tc)
end
_M.tx(s, ((x + (w_ / 2)) + ((T(o.ic) and T(s)) and 11 or 0)), ty, sz, tc, "center")
if T(o.sub) then
do
local _t99 = o.sub
local _t100 = (x + (w_ / 2))
local _t101 = (ty + _M.LHT(sz))
local _t98
if T(off) then
_t98 = "#6f667b"
else
local _t97 = o.stc
if not T(_t97) then
_t97 = tc
end
_t98 = _t97
end
_M.tx(_t99, _t100, _t101, 10, _t98, "center")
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
local _t103 = _M.scr[id]
if not T(_t103) then
_M.scr[id] = OBJ({v = 0, max = 0}, _K[26])
local _t102 = _M.scr[id]
_t103 = _t102
end
q = _t103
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
local _t104 = Object_keys(c)
for _t105 = 0, _t104.n - 1 do
local k = _t104[_t105]
repeat
do
if (not T(c[k])) then
do break end
end
_M.ic(_M.D.MICON[k], x, (y - 1), 14, _M.D.MATS[k].color)
do
local _t108 = S(c[k])
local _t109 = (x + 15)
local _t110 = (y + 1)
local _t107
if LE(c[k], OR(_M.P.mats[k], 0)) then
local _t106 = col
if not T(_t106) then
_t106 = _M.FG
end
_t107 = _t106
else
_t107 = "#ff8f7a"
end
_M.tx(_t108, _t109, _t110, 12, _t107)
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
local _t111 = Object_keys(c)
for _t112 = 0, _t111.n - 1 do
local k = _t111[_t112]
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
do
local _t114 = x
local _t115 = y
local _t116 = w_
local _t117 = h
local _t118 = fn
local _t113
if T(ok) then
_t113 = _M.CORAL
else
_t113 = nil
end
_M.btn("", _t114, _t115, _t116, _t117, _t118, OBJ({c = _t113, off = (not T(ok))}, _K[8]))
end
sw = _M.tw(s, 12)
t = ((sw + 8) + _M.costW(c))
X = (x + Mmax(4, ((w_ - t) / 2)))
d = ((T(ok) and T(_M.down(x, y, w_, h))) and 2 or 0)
_M.tx(s, X, ((y + ((h - 13) / 2)) + d), 12, (T(ok) and _M.INK or "#8a8096"))
X = (X + (sw + 8))
do
local _t119 = Object_keys(c)
for _t120 = 0, _t119.n - 1 do
local k = _t119[_t120]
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
local _t122 = d.name
local _t121
if T(d.pct) then
_t121 = _M.pc(a.v)
else
_t121 = a.v
end
return (S(_t122) .. " +" .. S(_t121))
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
local _t123 = _M.D.STAT[k]
if not T(_t123) then
_t123 = k
end
return (S(_t123) .. " +" .. S(((((k == "hp") or (k == "bag")) or (k == "stam")) and Mround(st[k]) or _M.pc(st[k]))))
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
local _t125
if (g.slot == "melee") then
_t125 = _M.D.MELEE[g.base].look
else
local _t124
if (g.slot == "gun") then
_t124 = _M.D.GUN[g.base].look
else
_t124 = nil
end
_t125 = _t124
end
w_ = _t125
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
local _t127 = w_
local _t126
if ((c >= 0) and TN(MOD(c, 28))) then
_t126 = a
else
_t126 = b
end
return (_t127 + _t126)
end
end
_M.open = function(draw, o)
do
local _t129 = OBJ({draw = draw, at = _M.clock}, _K[29])
local _t128 = o
if not T(_t128) then
_t128 = OBJ({}, nil)
end
_M.modal = Object_assign(_t129, _t128)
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
local _t131 = c
local _t132 = id
local _t130 = o
if not T(_t130) then
_t130 = OBJ({}, nil)
end
return _M.V.portrait(_t131, _t132, _t130, nil)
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
local _t133, _t134 = ITER(_M.wrap(o.text, 400, 15)), 0
while _t134 < _t133.n do
local l
l = _t133[_t134]
_t134 = _t134 + 1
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
local _t135 = _M.P.away
if T(_t135) then
_t135 = _M.E.settleAway(_M.P)
end
a = _t135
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
local _t136 = _M.P.zones[q.id].boss
if T(_t136) then
_t136 = (not T(_M.P.heard[q.id]))
end
return _t136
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
local _t137 = m.open
if T(_t137) then
_t137 = LT(m.rank, m.max)
end
local _t138 = _t137
if T(_t138) then
_t138 = LE(m.cost, n)
end
return _t138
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
local _t139 = z.part
if T(_t139) then
_t139 = _M.P.zones[z.id].boss
end
return _t139
end))
nx = find(_M.D.ZONES, function(z)
local _t140 = z.part
if T(_t140) then
_t140 = (not T(_M.P.zones[z.id].boss))
end
return _t140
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
local _t141 = (_M.E.zoneOpen(_M.P, b) - _M.E.zoneOpen(_M.P, a))
if not T(_t141) then
_t141 = (T(_M.E.zoneOpen(_M.P, a)) and (b - a) or (a - b))
end
return _t141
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
do
local _t143 = (T(o) and "출발" or (S(_M.D.ZONES[Mmax(0, (i - 1))].name) .. " 우두머리 먼저"))
local _t144 = (X + 7)
local _t145 = (Y + 95)
local _t146 = (cw - 14)
local _t142
if T(o) then
_t142 = _M.CORAL
else
_t142 = nil
end
_M.btn(_t143, _t144, _t145, _t146, 22, function()
return _M.orders(i)
end, OBJ({c = _t142, off = (not T(o))}, _K[8]))
end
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
local _t147 = Object_keys(_M.D.SLOT)
for _t148 = 0, _t147.n - 1 do
local s = _t147[_t148]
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
local _t149, _t150 = ITER(slice(_M.P.gear)), 0
while _t150 < _t149.n do
local q
q = _t149[_t150]
_t150 = _t150 + 1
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
local _t151, _t152 = ITER(rest), 0
while _t152 < _t151.n do
local g
g = _t151[_t152]
_t152 = _t152 + 1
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
forEach(Object_entries(_M.D.FACILITIES), function(_t153, i)
local k, f
k = _t153[0]
f = _t153[1]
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
forEach(Object_entries(_M.D.CRAFTS), function(_t154, i)
local k, c
k = _t154[0]
c = _t154[1]
local m, have, full, X, Y
do
local _t155
if T(c.max) then
_t155 = _M.E.itemMax(_M.P, k)
else
_t155 = 0
end
m = _t155
end
do
local _t158
if (k == "mind") then
_t158 = _M.P.rerolls
else
local _t157 = _M.P.items
local _t156 = c.as
if not T(_t156) then
_t156 = k
end
_t158 = _t157[_t156]
end
have = _t158
end
full = ((not (not T(m))) and LE(m, have))
X = (x + (MOD(i, 2) * (cw + 6)))
Y = (y + (Mfloor((i / 2)) * 82))
_M.box(X, Y, cw, 77, _M.PAN, "#3a3248")
_M.tx((S(c.name) .. (T(m) and (" " .. S(have) .. "/" .. S(m)) or ((k == "crate") and (" 보장까지 " .. S((7 - _M.P.pity))) or ""))), (X + 10), (Y + 7), 15, _M.FG)
do
local _t160 = ((k == "crate") and "무작위 장비 1개. 7번 안에 걸작 이상이 나온다" or c.desc)
local _t159 = c.as
if not T(_t159) then
_t159 = k
end
_M.pa(((S(_t160) .. ((_t159 == "bandage") and (" (" .. S(_M.E.healAmt(_M.P)) .. ")") or "")) .. ""), (X + 10), (Y + 25), (cw - 20), 10, _M.DIM)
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
local _t161, _t162 = ITER(cs), 0
while _t162 < _t161.n do
local k, n
local _t163 = _t161[_t162]
k = _t163[0]
n = _t163[1]
_t162 = _t162 + 1
do
local bn, gc
do
local _t164 = _M.P.cg
if T(_t164) then
_t164 = _M.P.cg[k]
end
bn = OR(_t164, 0)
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
local _t165, _t166 = ITER(_M.P.evos), 0
while _t166 < _t165.n do
local k
k = _t165[_t166]
_t166 = _t166 + 1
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
local _t167
if T(_M.P.jobs[0]) then
_t167 = _M.D.MOVES[_M.D.JOBS[_M.P.jobs[0]].move]
else
_t167 = _M.D.MOVES.base
end
M = _t167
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
forEach(Object_entries(_M.D.EVOS), function(_t168, i)
local k, v
k = _t168[0]
v = _t168[1]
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
_M.btn("화면·조작 바꾸기", X, Z, cw, 26, function()
return _M.settings(_M.closeM)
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
local _t169, _t170 = ITER(lg), 0
while _t170 < _t169.n do
local z
z = _t169[_t170]
_t170 = _t170 + 1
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
local _t171 = Z
Y = _t171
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
do
local _t173 = X
local _t174 = Y
local _t175 = (s - 2)
local _t172
if on then
_t172 = _M.PAN2
else
_t172 = "#100c17"
end
_M.box(_t173, _t174, _t175, 22, _t172, (on and _M.GOLD or "#2a2433"))
end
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
local _t176 = _M.tg
return _t176
end, function(k)
return LT(OR(_M.P.mats[k], 0), _M.D.TRADE)
end)
row((y + 48), _M.tt, function(k)
_M.tt = k
local _t177 = _M.tt
return _t177
end, function(k)
return (k == _M.tg)
end)
do
local _t180 = (S(_M.D.MATS[_M.tg].name) .. " " .. S(_M.D.TRADE) .. " → " .. S(_M.D.MATS[_M.tt].name) .. " 1")
local _t181 = (x + 8)
local _t182 = (y + 74)
local _t183 = (w_ - 16)
local _t179 = LT(OR(_M.P.mats[_M.tg], 0), _M.D.TRADE)
local _t178
if LT(OR(_M.P.mats[_M.tg], 0), _M.D.TRADE) then
_t178 = nil
else
_t178 = _M.CORAL
end
_M.btn(_t180, _t181, _t182, _t183, 21, function()
if T(_M.E.trade(_M.P, _M.tg, _M.tt)) then
_M.A.play("loot")
_M.save()
end
end, OBJ({off = _t179, c = _t178}, _K[35]))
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
local _t188 = c
local _t189 = _M.P.char
local _t186 = _M.D.MELEE[q.base].look
local _t184 = _M.P.jobs[0]
if T(_t184) then
_t184 = _M.D.JOBS[_M.P.jobs[0]].color
end
local _t187 = _t184
local _t185 = _M.P.jobs[1]
if T(_t185) then
_t185 = _M.D.JOBS[_M.P.jobs[1]].color
end
_M.V.portrait(_t188, _t189, OBJ({wep = _t186, job = _t187, job2 = _t185}, _K[36]), OBJ({look = _M.V.look(_M.P)}, _K[37]))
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
local _t190, _t191 = ITER(q), 0
while _t191 < _t190.n do
local a
a = _t190[_t191]
_t191 = _t191 + 1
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
local _t192
if TN(LEN(q)) then
_t192 = (y + 13)
else
_t192 = y
end
return _t192
end
end
_M.gcard = function(g, x, y, w_, eq, field)
local r, gd, A0, pk, uq, iw, h, Y, by, bw
r = _M.D.RARITY[g.rar]
do
local _t193
if (g.slot == "gun") then
_t193 = _M.D.GUN[g.base]
else
_t193 = nil
end
gd = _t193
end
A0 = join(map(g.aff, _M.affT), " · ")
pk = (T(gd) and (S(gd.cls) .. " " .. S(gd.cal) .. ". " .. S(gd.tip)) or _M.D.PERK[g.base])
do
local _t194
if T(g.u) then
_t194 = _M.D.UNIQUES[g.u].desc
else
_t194 = ""
end
uq = _t194
end
iw = (w_ - 58)
do
local _t195
if T(A0) then
_t195 = _M.ph(A0, iw, 10)
else
_t195 = 0
end
local _t197 = (34 + _t195)
local _t196
if T(pk) then
_t196 = _M.ph(pk, iw, 10)
else
_t196 = 0
end
local _t199 = (_t197 + _t196)
local _t198
if T(uq) then
_t198 = _M.ph(uq, iw, 10)
else
_t198 = 0
end
h = ((_t199 + _t198) + (T(eq) and 0 or 27))
end
h = (Mmax(50, h) + ((T(field) and T(eq)) and 2 or 30))
do
local _t201 = x
local _t202 = y
local _t203 = w_
local _t204 = h
local _t205 = (T(eq) and "#1f1a2b" or _M.PAN)
local _t200
if T(eq) then
_t200 = r.color
else
_t200 = "#3a3248"
end
_M.box(_t201, _t202, _t203, _t204, _t205, _t200)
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
do
local _t207 = (x + 8)
local _t208 = by
local _t209 = (w_ - 16)
local _t206
if LE(0, _M.gainN(g)) then
_t206 = _M.CORAL
else
_t206 = nil
end
_M.btn("착용", _t207, _t208, _t209, 22, function()
if T(_M.run:wear(g)) then
_M.A.play("gear")
end
end, OBJ({c = _t206}, _K[9]))
end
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
do
local _t211 = (x + 8)
local _t212 = by
local _t213 = bw
local _t210
if LE(0, _M.gainN(g)) then
_t210 = _M.CORAL
else
_t210 = nil
end
_M.btn("착용", _t211, _t212, _t213, 22, function()
_M.E.equip(_M.P, g)
_M.A.play("gear")
_M.save()
end, OBJ({c = _t210}, _K[9]))
end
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
local _t214 = g.mod
if T(_t214) then
_t214 = g.mod.a
end
a = _t214
end
c = _M.E.modCost(g)
if T(a) then
forEach(ARR({[0] = ARR({[0] = g.aff[g.mod.i], "지금", (false)}, 3), (ARR({[0] = a, "새로 뽑은 줄", (true)}, 3))}, 2), function(_t215, i)
local q, l, v
q = _t215[0]
l = _t215[1]
v = _t215[2]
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
local _t216 = then_
if not T(_t216) then
_t216 = function()

end
end
_t216()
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
local _t217
if LT(t, 2) then
_t217 = _M.D.TWIST[w_].icon
else
_t217 = _M.FI[w_]
end
return _t217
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
local _t219 = q
local _t218 = _M.D.MELEE[k]
if not T(_t218) then
_t218 = _M.D.GUN[k]
end
return _M.V.weaponIcon(_t219, _t218.look)
end)
else
_M.ic((T(_M.D.MELEE[k]) and "melee" or "gun"), ((x + (s / 2)) - 14), ((y + (s / 2)) - 14), 28, col)
end
do return end
end
do
local _t222
if (c == "skill") then
_t222 = OR(_M.SIC[k], "arc")
else
local _t221
if (c == "secret") then
_t221 = "eye"
else
local _t220
if (c == "uniq") then
_t220 = _M.D.UNIQUES[k].slot
else
_t220 = find(ARR({[0] = "head", "armor", "hands", "legs", "feet", ("charm")}, 6), function(q)
return _M.D[_M.E.SLOTS[q]][k]
end)
end
_t221 = _t220
end
_t222 = _t221
end
i = _t222
end
_M.ic(i, ((x + (s / 2)) - 14), ((y + (s / 2)) - 14), 28, col)
end
_M.card = function(x, y, w_, h, c, i, nm, ds, ft, fn, tag)
local d, k, Y, q
do
local _t223 = _M.down(x, y, w_, h)
if T(_t223) then
_t223 = _M.ready()
end
d = _t223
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
local _t224 = Object_keys(st)
for _t225 = 0, _t224.n - 1 do
local k = _t224[_t225]
do
if T(_M.GV[k]) then
do
local _t227 = _M.GV[k][0]
local _t226
if LT(0, a) then
_t226 = (_M.n1(_M.D.CARD_VAL[_M.GV[k][1]](a)) + _M.GV[k][2])
else
_t226 = "없음"
end
push(o, ARR({[0] = _t227, _t226, ((_M.n1(_M.D.CARD_VAL[_M.GV[k][1]](b)) + _M.GV[k][2]))}, 3))
end
else
if T(_M.GL[k]) then
local f
f = function(n)
return (T(_M.GL[k][1]) and ("+" .. S(_M.n1(((st[k] * n) * 100))) .. "%") or ("+" .. S(_M.n1((st[k] * n)))))
end
do
local _t229 = _M.GL[k][0]
local _t228
if LT(0, a) then
_t228 = f(a)
else
_t228 = "0"
end
push(o, ARR({[0] = _t229, _t228, (f(b))}, 3))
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
local _t230 = _M.down(x, y, w_, h)
if T(_t230) then
_t230 = _M.ready()
end
d = _t230
end
k = Mmin(1, ((_M.clock - _M.modal.at) * 6))
Y = ((y + Mround(((1 - k) * 30))) + (T(d) and 2 or 0))
hi = LE(2, q.gr)
_M.box(x, (Y + 3), w_, h, "#050308")
if hi then
do
local _t232 = (x - 2)
local _t233 = (Y - 2)
local _t234 = (w_ + 4)
local _t235 = (h + 4)
local _t231
if (Msin((_M.clock * 6)) > 0) then
_t231 = G.color
else
_t231 = "#fff"
end
_M.box(_t232, _t233, _t234, _t235, _t231)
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
local _t236, _t237 = ITER(_M.cardRows(c, a, b)), 0
while _t237 < _t236.n do
local r
r = _t236[_t237]
_t237 = _t237 + 1
do
_M.tx(r[0], (x + 10), yy, 10, _M.DIM)
yy = (yy + 13)
_M.tx(r[1], (x + 14), yy, 12, "#8f8499")
_M.tx("→", (((x + 14) + _M.tw(r[1], 12)) + 5), yy, 12, _M.DIM)
do
local _t239 = r[2]
local _t240 = (((x + 14) + _M.tw(r[1], 12)) + 22)
local _t241 = yy
local _t238
if T(q.gr) then
_t238 = G.color
else
_t238 = _M.FG
end
_M.tx(_t239, _t240, _t241, 15, _t238)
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
forEach(Object_entries(_M.D.MINOR), function(_t242, i)
local k, m
k = _t242[0]
m = _t242[1]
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
local _t243
if T(J.move) then
_t243 = _M.D.MOVES[J.move]
else
_t243 = nil
end
M = _t243
end
X = (x0 + (i * (w_ + 6)))
on = (pick == j)
do
local _t245 = X
local _t246 = w_
local _t244
if on then
_t244 = _M.PAN2
else
_t244 = "#120e1a"
end
_M.box(_t245, 40, _t246, 270, _t244, (on and "#fff" or J.color))
end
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
local _t247
if T(M) then
_t247 = M.tip
else
_t247 = J.tip
end
y = _M.pa(_t247, (X + 9), 165, (w_ - 18), 10, _M.FG)
end
y = _M.pa(("[" .. S(K.name) .. "] " .. S(K.desc)), (X + 9), (y + 4), (w_ - 18), 10, J.color)
st = join(filter(map(slice(Object_entries(J.st), 0, 3), function(_t248)
local k, v
k = _t248[0]
v = _t248[1]
local _t251
if T(_M.STN[k]) then
local _t250 = _M.STN[k]
local _t249
if LT(v, 1) then
_t249 = _M.pc(v)
else
_t249 = v
end
_t251 = (S(_t250) .. " +" .. S(_t249))
else
_t251 = ""
end
return _t251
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
local _t256 = o.label
local _t257 = ((_M.W / 2) - 154)
local _t258 = (y + (i * 56))
local _t259 = _M.guard(function()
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
local _t255 = (not T(ok))
local _t254 = (T(o.cost) and (join(map(Object_entries(o.cost), function(_t252)
local m, n
m = _t252[0]
n = _t252[1]
return (S(_M.D.MATS[m].name) .. " " .. S(n))
end), " ") .. " · ") or "")
local _t253
if T(ok) then
_t253 = o.note
else
_t253 = "모자란다"
end
_M.btn(_t256, _t257, _t258, 308, 48, _t259, OBJ({off = _t255, sub = (_t254 .. S(_t253)), sz = 15}, _K[47]))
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
local _t260, _t261 = ITER(_M.wrap(_M.D.ENDING[_M.P.char], (_M.W - 120), 15)), 0
while _t261 < _t260.n do
local l
l = _t260[_t261]
_t261 = _t261 + 1
do
_M.tx(l, (_M.W / 2), y, 15, "#fff", "center", _M.INK)
y = (y + 20)
end
end
end
_M.u.globalAlpha = Mmax(0, Mmin(1, (t - 8.6)))
if T(first) then
do
local _t262, _t263 = ITER(_M.wrap((S(_M.D.CHARS[first].name) .. " " .. S(_M.D.REPLY[first])), (_M.W - 120), 12)), 0
while _t263 < _t262.n do
local l
l = _t262[_t263]
_t263 = _t263 + 1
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
end, OBJ({solid = 1, ["end"] = 1}, _K[48]))
end
_M.inp = OBJ({mx = 0, down = false, held = OBJ({}, nil), press = OBJ({}, nil)}, _K[49])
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
_M.msg = OBJ({a = a, b = OR(b, ""), cls = cls}, _K[50])
_M.msgT = OR(sec, 1.9)
_M.fade = 0
_M.hold = (not (not T(h)))
end
_M.msgOff = function()
do
_M.fade = 0
local _t264 = _M.fade
_M.msgT = _t264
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
push(_M.wait, OBJ({s = s, c = c}, _K[51]))
end
if (LEN(_M.wait) > 5) then
shift(_M.wait)
end
do return end
end
push(_M.notes, OBJ({s = s, c = OR(c, "#ffe3c8"), t = 2.6}, _K[52]))
end
_M.go_ = function(i, opt)
local o, md
do
local _t265 = opt
if not T(_t265) then
_t265 = OBJ({}, nil)
end
o = _t265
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
local _t266 = _M.overT
_M.riseT = _t266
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
local _t267 = _M.cast
_M.part = _t267
local _t268 = _M.part
_M.find_ = _t268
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
local _t270 = _M.P.coach
if not T(_t270) then
_M.P.coach = OBJ({}, nil)
local _t269 = _M.P.coach
_t270 = _t269
end
seen2 = _t270
end
do
local _t271
if (T(p.ground) and LT(p.y, (-40))) then
_t271 = (OR(_M.run.platT, 0) + dt)
else
_t271 = 0
end
_M.run.platT = _t271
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
local _t272, _t273 = ITER(_M.D.COACH), 0
while _t273 < _t272.n do
local q
q = _t272[_t273]
_t273 = _t273 + 1
do
if (((((T(q.when) and (not T(seen2[q.id]))) and (q ~= _M.co)) and ((not T(_M.run.gate)) or T(q.boss))) and ((not T(c)) or LT(c.pri, q.pri))) and T(q.when(_M.run))) then
c = q
end
end
end
end
do
local _t274 = c
if T(_t274) then
_t274 = c.now
end
local _t275 = _t274
if T(_t275) then
_t275 = c.now(_M.run)
end
now = _t275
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
unshift(_M.wait, OBJ({s = n.s, c = n.c}, _K[51]))
end
end
if ((c.id == "alarm") or (c.id == "radio")) then
do
seen2.radio = 1
local _t276 = seen2.radio
seen2.alarm = _t276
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
local _t277, _t278 = ITER(_M.notes), 0
while _t278 < _t277.n do
local n
n = _t277[_t278]
_t278 = _t278 + 1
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
local _t279, _t280 = ITER(evs), 0
while _t280 < _t279.n do
local e
e = _t279[_t280]
_t280 = _t280 + 1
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
i = OBJ({mx = _M.inp.mx, down = _M.inp.down, jumpHeld = (not (not T(_M.inp.held.jump))), gun = (not (not T(_M.inp.held.gun))), atk = ((not (not T(_M.inp.press.atk))) or (not (not T(_M.inp.held.atk)))), jump = (not (not T(_M.inp.press.jump))), dodge = (not (not T(_M.inp.press.dodge))), q = (not (not T(_M.inp.press.q))), e = (not (not T(_M.inp.press.e))), r = (not (not T(_M.inp.press.r))), use = (not (not T(_M.inp.press.use))), heal = (not (not T(_M.inp.press.heal))), bomb = (not (not T(_M.inp.press.bomb))), swap = (not (not T(_M.inp.press.swap)))}, _K[53])
_M.inp.press = OBJ({}, nil)
_M.run:step(i)
do
local _t281, _t282 = ITER(slice(_M.run.ev)), 0
while _t282 < _t281.n do
local e
e = _t281[_t282]
_t282 = _t282 + 1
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
local _t283, _t284 = ITER(_M.later), 0
while _t284 < _t283.n do
local q
q = _t283[_t284]
_t284 = _t284 + 1
do
q.t = (q.t - dt)
end
end
end
do
local _t285, _t286 = ITER(filter(_M.later, function(x)
return LE(x.t, 0)
end)), 0
while _t286 < _t285.n do
local q
q = _t285[_t286]
_t286 = _t286 + 1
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
local _t287, _t288 = ITER(_M.run.foes), 0
while _t288 < _t287.n do
local f
f = _t287[_t288]
_t288 = _t288 + 1
do
if (((T(f.tr) and (not T(f.dead))) and T(f.aware)) and (Mabs((f.x - _M.run.pl.x)) < 260)) then
do
local _t289 = Object_keys(f.tr)
for _t290 = 0, _t289.n - 1 do
local k = _t289[_t290]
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
local _t291, _t292 = ITER(_M.notes), 0
while _t292 < _t291.n do
local n
n = _t291[_t292]
_t292 = _t292 + 1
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
_M.cast = OBJ({s = e.name, t = 0}, _K[54])
end, hit = function(e)
if T(e.open) then
_M.coF.openHit = 1
end
_M.traitTip()
if (((T(_M.touch) and T(_M.CFG.vib)) and (e.src == "melee")) and (T(e.fin) or T(e.crit))) then
root.VIB(0.018)
end
end, hurt = function()
if (T(_M.touch) and T(_M.CFG.vib)) then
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
local _t293
if (_M.run.log.ruleHit == 1) then
_t293 = _M.run.rule.on
else
_t293 = "경보"
end
return _M.toast(_t293, "#ff8f7a")
end, armory = function()
return _M.toast("무기고가 열렸다. 탄약 +6", "#3fe0b8")
end, boss = function(e)
do
local _t294, _t295 = ITER(_M.notes), 0
while _t295 < _t294.n do
local n
n = _t294[_t295]
_t295 = _t295 + 1
do
push(_M.wait, OBJ({s = n.s, c = n.c}, _K[51]))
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
push(_M.wait, OBJ({s = "그사이 해가 졌다", c = "#ffc44d"}, _K[51]))
end
_M.say("쓰러뜨렸다", (T(e.part) and "" or "모든 주파수가 조용해졌다"), ((T(e.part) and T(e.first)) and 3.6 or 2), true)
if (T(e.part) and T(e.first)) then
push(_M.later, OBJ({t = 1, f = function()
_M.msg = nil
_M.find_ = nil
_M.part = OBJ({name = e.part, t = 0}, _K[55])
_M.A.play("part")
end}, _K[56]))
end
end, gear = function(e)
local g, r
g = e.g
r = _M.D.RARITY[g.rar]
if LE(3, g.rar) then
if T(_M.msg) then
do
_M.msg.b = ""
local _t296 = _M.msg.b
_M.msg.a = _t296
end
end
_M.find_ = OBJ({g = g, t = 1.6}, _K[57])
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
end}, _K[58])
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
local _t297 = Object_keys(r.mats)
for _t298 = 0, _t297.n - 1 do
local k = _t297[_t298]
do
if (T(r.mats[k]) or T(r.lost[k])) then
push(rows, OBJ({a = _M.D.MATS[k].name, b = (S(r.mats[k]) .. (T(r.lost[k]) and ("  잃음 " .. S(r.lost[k])) or "")), bad = (not (not T(r.lost[k])))}, _K[59]))
end
end
end
end
do
local _t299, _t300 = ITER(r.gear), 0
while _t300 < _t299.n do
local g
g = _t299[_t300]
_t300 = _t300 + 1
do
push(rows, OBJ({g = g}, _K[60]))
end
end
end
if (not TN(LEN(rows))) then
push(rows, OBJ({a = "챙긴 물건 없음", b = ""}, _K[61]))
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
local _t301, _t302 = ITER(rows), 0
while _t302 < _t301.n do
local q
q = _t301[_t302]
_t302 = _t302 + 1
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
local _t303 = r.deep
if T(_t303) then
_t303 = r.deep.got
end
bx = _t303
end
do
local _t304 = r.order
if T(_t304) then
_t304 = r.order.ok
end
ob = _t304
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
_M.box(x, 30, 340, (T(_M.touch) and 254 or 274), _M.PAN, "#4a4058")
_M.head("잠시 멈춤", "", 36)
y = (_M.pa((T(_M.touch) and (S(_M.moveTx()) .. ". 아래를 누른 채 점프하면 발판에서 내려온다") or ("이동 ←→ · " .. join(map(slice(_M.ACTS, 3), function(q)
return (S(q[1]) .. " " .. S(_M.keyNm(q[0])))
end), " · "))), (x + 16), 66, 308, 12, _M.DIM) + 6)
_M.btn("화면·조작 바꾸기", (x + 16), (y + 34), 308, 30, function()
return _M.settings(function()
_M.closeM()
_M.pause()
end)
end, OBJ({ic = "swap"}, _K[62]))
_M.btn((T(_M.A.mute) and "소리 켜기" or "소리 끄기"), (x + 16), y, 150, 30, function()
_M.A.toggle()
root.STORE.wr("mute", (T(_M.A.mute) and "1" or "0"))
end)
_M.btn((T(_M.V.lowfx()) and "화면 효과 높이기" or "화면 효과 줄이기"), (x + 174), y, 150, 30, function()
_M.V.lowfx((not T(_M.V.lowfx())))
root.STORE.wr("fx", (T(_M.V.lowfx()) and "0" or "1"))
end)
do
local _t305 = _M.run.boss
if T(_t305) then
_t305 = _M.run.boss.dead
end
dn = _t305
end
_M.btn((T(dn) and "마무리하고 돌아가기" or ("포기하고 돌아가기" .. (T(_M.run.first) and "" or " (물건 60% 잃음)"))), (x + 16), (y + 68), 308, 32, function()
_M.closeM()
_M.paused = false
if (not T(dn)) then
_M.run.quit = 1
end
_M.run:finish((T(_M.run.quit) and "dead" or "extract"))
SETLEN(_M.run.ev, 0)
_M.result(_M.run.over)
end)
_M.btn("계속", (x + 16), (y + 106), 308, 38, _M.resume, OBJ({c = _M.CORAL, sz = 15}, _K[2]))
end, OBJ({esc = _M.resume}, _K[63]))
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
local _t306 = t
if not T(_t306) then
_t306 = _M.kt
end
_M.kt = _t306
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
forEach(ARR({[0] = ARR({[0] = "bag", ("가방")}, 2), ARR({[0] = "tree", ("성장")}, 2), (ARR({[0] = "map", ("지도")}, 2))}, 3), function(_t307, i)
local k, n
k = _t307[0]
n = _t307[1]
return _M.btn(n, (8 + (i * 96)), 6, 92, 28, function()
_M.kt = k
_M.A.play("ui")
end, OBJ({c = ((_M.kt == k) and _M.PAPER or nil), dot = ((k == "tree") and _M.gdot())}, _K[5]))
end)
_M.btn("닫기", (_M.W - 100), 6, 92, 28, shut, OBJ({c = _M.CORAL}, _K[9]))
_M.region(("k" .. S(_M.kt)), 8, 42, (_M.W - 16), (_M.H - 44), function(y)
local _t309
if (_M.kt == "bag") then
_t309 = _M.bagP(8, y, (_M.W - 22))
else
local _t308
if (_M.kt == "tree") then
_t308 = _M.grow(8, y, (_M.W - 22), false)
else
_t308 = _M.mapP(8, y, (_M.W - 22))
end
_t309 = _t308
end
return _t309
end)
end, OBJ({solid = 1, kit = 1, esc = shut}, _K[64]))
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
local _t310 = Object_keys(_M.D.MATS)
for _t311 = 0, _t310.n - 1 do
local k = _t310[_t311]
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
do
local _t313 = a
local _t314 = b
local _t312
if (T(k) and (_M.bs == k)) then
_t312 = _M.PAN2
else
_t312 = "#0d0a14"
end
_M.box(_t313, _t314, 25, 25, _t312, ((T(k) and (_M.bs == k)) and "#fff" or "#3a3248"))
end
if T(k) then
_M.ic(_M.D.MICON[k], (a + 4), (b + 4), 17, _M.D.MATS[k].color)
_M.hit(a, b, 26, 26, function()
do
local _t315
if (_M.bs == k) then
_t315 = nil
else
_t315 = k
end
_M.bs = _t315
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
Y = (_M.pa(("우두머리 전리품(칸을 쓰지 않음): " .. join(map(fr, function(_t316)
local k, v
k = _t316[0]
v = _t316[1]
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
local _t322 = q.f.name
local _t323 = a
local _t324 = b
local _t325 = fw
local _t321 = (not T(q.ok))
local _t320
if T(q.why) then
_t320 = q.why
else
_t320 = (join(map(Object_entries(q.f.cost), function(_t319)
local k, v
k = _t319[0]
v = _t319[1]
return (S(_M.D.MATS[k].name) .. " " .. S(v))
end), " ") .. " · " .. S(q.f.desc) .. (((q.left == nil) or (q.left == nil)) and "" or (" · " .. S(q.left) .. "번")))
end
_M.btn(_t322, _t323, _t324, _t325, 34, function()
local ev
if T(r:field(q.k)) then
_M.A.play((T(_M.D.FIELD[q.k].heal) and "heal" or "loot"))
end
ev = filter(r.ev, function(e)
return (e.t ~= "field")
end)
SETLEN(r.ev, 0)
do
local _t317, _t318 = ITER(ev), 0
while _t318 < _t317.n do
local e
e = _t317[_t318]
_t318 = _t318 + 1
do
_M.V.event(e)
_M.onEv(e)
end
end
end
_M.coF.field = 1
_M.save()
end, OBJ({off = _t321, sub = _t320}, _K[65]))
end
end)
Y = (Y + ((3 * 39) + 4))
if T(cur) then
Y = _M.gcard(cur, X, Y, bw, 1, true)
else
Y = (_M.pa((S(_M.D.SLOT[_M.gs].name) .. " 부위가 비어 있다"), X, Y, bw, 12, _M.DIM) + 4)
end
do
local _t326, _t327 = ITER(opt), 0
while _t327 < _t326.n do
local g
g = _t326[_t327]
_t327 = _t327 + 1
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
local _t328 = (all or r:known(q.id))
if not T(_t328) then
_t328 = (q.kind == "boss")
end
local _t329 = _t328
if not T(_t329) then
_t329 = (q.kind == "exit")
end
return _t329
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
local _t330
if (T(r.order) and (not T(r.order.done))) then
_t330 = concat(map(filter(r.order.pts, function(a)
return (not T(a.done))
end), function(a)
return a.room
end), ((T(r.order.foe) and (not T(r.order.foe.dead))) and ARR({[0] = r.order.foe.room}, 1) or ARR({}, 0)))
else
_t330 = ARR({}, 0)
end
goal = _t330
end
cx = function(q)
return ((ox + (q.c * PW)) + (PW / 2))
end
cy = function(q)
return ((y + ((q.r - r0) * PH)) + (PH / 2))
end
do
local _t331
if (((_M.mr ~= nil) and T(r.rooms[_M.mr])) and includes(vis, r.rooms[_M.mr])) then
_t331 = r.rooms[_M.mr]
else
_t331 = r.room
end
s = _t331
end
nm = function(q)
local _t332
if (T(q.visited) or all) then
_t332 = q.name
else
_t332 = _M.D.HINT[q.kind]
end
return _t332
end
bx = function(q)
return (T(q.visited) and LEN(filter(q.conts, function(c)
return (((not T(c.done)) and (not T(c.hid))) and (not T(c.lock)))
end)) or 0)
end
do
local _t333, _t334 = ITER(r.links), 0
while _t334 < _t333.n do
local l
l = _t333[_t334]
_t334 = _t334 + 1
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
local _t335, _t336 = ITER(vis), 0
while _t336 < _t335.n do
local q
q = _t335[_t336]
_t336 = _t336 + 1
do
local X, Y, me, col, nt, ln
X = (cx(q) - (bw / 2))
Y = (cy(q) - (bh / 2))
me = (q == r.room)
do
local _t337
if (q.kind == "boss") then
_t337 = _M.CORAL
else
_t337 = (((q.kind == "exit") or (q.kind == "start")) and "#39e08c" or ((q.kind == "secret") and _M.GOLD or "#d8cde0"))
end
col = _t337
end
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
local _t338, _t339 = ITER(ev), 0
while _t339 < _t338.n do
local e
e = _t338[_t339]
_t339 = _t339 + 1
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
_M.LAND = OBJ({atk = ARR({[0] = 84, 52, (52)}, 3), dodge = ARR({[0] = 64, 134, (40)}, 3), jump = ARR({[0] = 60, 204, (36)}, 3), q = ARR({[0] = 54, 270, (34)}, 3), e = ARR({[0] = 54, 330, (34)}, 3), r = ARR({[0] = 54, 390, (34)}, 3), bomb = ARR({[0] = 44, 445, (30)}, 3), gun = ARR({[0] = 48, 44, (202)}, 3), heal = ARR({[0] = 46, 44, (258)}, 3), use = ARR({[0] = 64, 50, (134)}, 3)}, _K[66])
_M.BIG = OBJ({atk = ARR({[0] = 100, 60, (60)}, 3), dodge = ARR({[0] = 76, 158, (48)}, 3), jump = ARR({[0] = 72, 240, (44)}, 3), q = ARR({[0] = 64, 316, (42)}, 3), e = ARR({[0] = 64, 388, (42)}, 3), r = ARR({[0] = 64, 460, (42)}, 3), bomb = ARR({[0] = 54, 114, (200)}, 3), gun = ARR({[0] = 58, 48, (218)}, 3), heal = ARR({[0] = 54, 48, (282)}, 3), use = ARR({[0] = 72, 130, (134)}, 3)}, _K[66])
_M.PADN = OBJ({atk = "공격", dodge = "회피", jump = "점프", q = "스킬 1", e = "스킬 2", r = "스킬 3", bomb = "화염병", gun = "총", heal = "붕대", use = "뒤지기", stick = "이동"}, _K[67])
_M.MUST = ARR({[0] = "atk", "dodge", "jump", "use", "stick", "top", "note", ("offer")}, 8)
_M.CFG = OBJ({pad = OBJ({}, nil), hud = OBJ({}, nil), pa = 0.86, ac = 0, pn = 0, mv = "float", cam = 1, shake = 1, vib = 1, num = 1, mus = 1, sfx = 1, keys = OBJ({}, nil)}, _K[68])
_M.pads = ARR({}, 0)
_M.ACC = ARR({[0] = ARR({[0] = "주황", ("#ff4b36")}, 2), ARR({[0] = "노랑", ("#ffb52e")}, 2), ARR({[0] = "초록", ("#4fd06a")}, 2), ARR({[0] = "청록", ("#2fd6c0")}, 2), ARR({[0] = "파랑", ("#4f9dff")}, 2), (ARR({[0] = "분홍", ("#ff6fae")}, 2))}, 6)
_M.PNS = ARR({[0] = ARR({[0] = "보라", "#17121f", ("#241d31")}, 3), ARR({[0] = "먹색", "#141518", ("#24272c")}, 3), ARR({[0] = "남색", "#0f1728", ("#1b2843")}, 3), (ARR({[0] = "풀색", "#101c18", ("#1b3029")}, 3))}, 4)
_M.applyCfg = function()
_M.CORAL = _M.ACC[_M.CFG.ac][1]
_M.PAN = _M.PNS[_M.CFG.pn][1]
_M.PAN2 = _M.PNS[_M.CFG.pn][2]
_M.V.calm = (not T(_M.CFG.shake))
_M.V.numOff = (not T(_M.CFG.num))
root.SYN.mv = _M.CFG.mus
root.SYN.sv = _M.CFG.sfx
if (_M.V.zoomK ~= _M.CFG.cam) then
_M.V.zoomK = _M.CFG.cam
_M.V.resize(_M.W, _M.H, true)
if T(_M.run) then
_M.V.setRun(_M.run)
_M.V.draw(0)
end
end
end
_M.saveCfg = function()
_M.applyCfg()
root.STORE.wr("ui", JSON_stringify(_M.CFG))
end
_M.loadCfg = function()
local t, o
t = root.STORE.rd("ui")
if (not T(t)) then
do return end
end
o = nil
do
local _t340, _t341, _t342 = pcall(function()
o = JSON_parse(t)
end)
if _t340 and _t341 == RET then return _t342 end
if not _t340 then
local e = _t341
do return end
end
end
if ((((not T(o)) or (not T(o.pad))) or (not T(o.hud))) or (not T(o.keys))) then
do return end
end
do
local _t343 = Object_keys(_M.CFG)
for _t344 = 0, _t343.n - 1 do
local k = _t343[_t344]
do
if ((o[k] ~= nil) and (o[k] ~= nil)) then
_M.CFG[k] = o[k]
end
end
end
end
if (not T(_M.ACC[_M.CFG.ac])) then
_M.CFG.ac = 0
end
if (not T(_M.PNS[_M.CFG.pn])) then
_M.CFG.pn = 0
end
_M.applyCfg()
end
_M.padDef = function(k)
return ((k == "stick") and OBJ({a = "l", x = 78, y = 74, s = 84}, _K[69]) or OBJ({a = "r", x = _M.LAND[k][1], y = _M.LAND[k][2], s = _M.LAND[k][0]}, _K[69]))
end
_M.padAt = function(k)
local c, r
do
local _t345 = _M.CFG.pad[k]
if not T(_t345) then
_t345 = _M.padDef(k)
end
c = _t345
end
r = (c.s / 2)
do
local _t348 = r
local _t347 = (_M.W - r)
local _t346
if (c.a == "l") then
_t346 = c.x
else
_t346 = (_M.W - c.x)
end
return OBJ({x = Mmax(_t348, Mmin(_t347, _t346)), y = Mmax(r, Mmin((_M.H - r), (_M.H - c.y))), r = r, off = c.off}, _K[70])
end
end
_M.mid = function()
local M
M = (LT(700, _M.W) and 200 or 212)
do
return ARR({[0] = ((_M.W / 2) + (LT(700, _M.W) and 0 or 12)), ((_M.W - (2 * M)))}, 2)
end
end
_M.GRP = OBJ({stat = OBJ({n = "체력·레벨", a = "l", b = function()
return ARR({[0] = 6, 6, 192, (50)}, 4)
end}, _K[71]), map = OBJ({n = "지도·방 이름", a = "l", b = function()
return ARR({[0] = 6, 60, 150, (62)}, 4)
end}, _K[71]), top = OBJ({n = "시간·가방·멈춤", a = "r", b = function()
return ARR({[0] = (_M.W - 172), 6, 166, (28)}, 4)
end}, _K[71]), streak = OBJ({n = "연속 처치", a = "r", b = function()
return ARR({[0] = (_M.W - 92), 40, 84, (26)}, 4)
end}, _K[71]), note = OBJ({n = "안내·우두머리", a = "c", b = function()
local c, w_
do
local _t349 = _M.mid()
c = _t349[0]
w_ = _t349[1]
end
do
return ARR({[0] = (c - (w_ / 2)), 4, w_, (50)}, 4)
end
end}, _K[71]), offer = OBJ({n = "장비 바꿔 들기", a = "c", b = function()
local l, w_
l = (T(_M.touch) and 176 or ((_M.W / 2) - 160))
w_ = (T(_M.touch) and Mmin(300, ((_M.W - 176) - 96)) or 320)
do
return ARR({[0] = l, (_M.H - (T(_M.touch) and 104 or 86)), w_, (36)}, 4)
end
end}, _K[71]), bar = OBJ({n = "스킬 줄", a = "c", b = function()
return ARR({[0] = ((_M.W / 2) - 108), (_M.H - 44), 216, (36)}, 4)
end}, _K[71])}, _K[72])
_M.grpAt = function(k)
local G, b, c, w_, h, x
G = _M.GRP[k]
b = G.b()
c = _M.CFG.hud[k]
if (not T(c)) then
do
return ARR({[0] = b[0], b[1], b[2], b[3], 1, (false)}, 6)
end
end
w_ = (b[2] * c.s)
h = (b[3] * c.s)
do
local _t350
if (c.a == "l") then
_t350 = c.x
else
_t350 = ((c.a == "r") and ((_M.W - c.x) - w_) or (((_M.W / 2) + c.x) - (w_ / 2)))
end
x = _t350
end
do
return ARR({[0] = Mmax(0, Mmin((_M.W - w_), x)), Mmax(0, Mmin((_M.H - h), c.y)), w_, h, c.s, ((not (not T(c.off))))}, 6)
end
end
_M.grp = function(k, fn)
local q, b
q = _M.grpAt(k)
b = _M.GRP[k].b()
if T(q[5]) then
do return end
end
if (not T(_M.CFG.hud[k])) then
do
return fn()
end
end
_M.u:save()
_M.u:translate(Mround(q[0]), Mround(q[1]))
_M.u:scale(q[4], q[4])
_M.u:translate((-b[0]), (-b[1]))
_M.GT = OBJ({x = Mround(q[0]), y = Mround(q[1]), bx = b[0], by = b[1], s = q[4]}, _K[73])
fn()
_M.GT = nil
_M.u:restore()
end
_M.setGrp = function(k, x, y, sc)
local b, w_, c, m, a
b = _M.GRP[k].b()
w_ = (b[2] * sc)
do
local _t351 = _M.CFG.hud[k]
if not T(_t351) then
_t351 = OBJ({}, nil)
end
c = _t351
end
m = (x + (w_ / 2))
a = (LT(m, (_M.W * 0.36)) and "l" or (LT((_M.W * 0.64), m) and "r" or "c"))
do
local _t353 = a
local _t352
if (a == "l") then
_t352 = x
else
_t352 = ((a == "r") and ((_M.W - x) - w_) or (m - (_M.W / 2)))
end
_M.CFG.hud[k] = OBJ({a = _t353, x = Mround(_t352), y = Mround(y), s = sc, off = (not (not T(c.off)))}, _K[74])
end
end
_M.setPad = function(k, x, y, sc)
local c, a
do
local _t354 = _M.CFG.pad[k]
if not T(_t354) then
_t354 = OBJ({}, nil)
end
c = _t354
end
a = (LT(x, (_M.W / 2)) and "l" or "r")
do
local _t356 = a
local _t355
if (a == "l") then
_t355 = x
else
_t355 = (_M.W - x)
end
_M.CFG.pad[k] = OBJ({a = _t356, x = Mround(_t355), y = Mround((_M.H - y)), s = sc, off = (not (not T(c.off)))}, _K[74])
end
end
_M.flip = function()
do
local _t357 = Object_keys(_M.PADN)
for _t358 = 0, _t357.n - 1 do
local k = _t357[_t358]
do
local c
do
local _t359 = _M.CFG.pad[k]
if not T(_t359) then
_t359 = _M.padDef(k)
end
c = _t359
end
_M.CFG.pad[k] = OBJ({a = ((c.a == "l") and "r" or "l"), x = c.x, y = c.y, s = c.s, off = (not (not T(c.off)))}, _K[74])
end
end
end
do
local _t360 = Object_keys(_M.GRP)
for _t361 = 0, _t360.n - 1 do
local k = _t360[_t361]
do
if (k ~= "bar") then
local q
q = _M.grpAt(k)
_M.setGrp(k, ((_M.W - q[0]) - q[2]), q[1], q[4])
end
end
end
end
end
_M.preset = function(n)
_M.CFG.pad = OBJ({}, nil)
_M.CFG.hud = OBJ({}, nil)
_M.CFG.pa = 0.86
if (n == "left") then
_M.flip()
end
if (n == "big") then
do
local _t362 = Object_keys(_M.BIG)
for _t363 = 0, _t362.n - 1 do
local k = _t362[_t363]
do
_M.CFG.pad[k] = OBJ({a = "r", x = _M.BIG[k][1], y = _M.BIG[k][2], s = _M.BIG[k][0], off = false}, _K[74])
end
end
end
_M.CFG.pad.stick = OBJ({a = "l", x = 86, y = 84, s = 104, off = false}, _K[74])
end
if (n == "mini") then
_M.CFG.pa = 0.5
do
local _t364, _t365 = ITER(ARR({[0] = "map", ("streak")}, 2)), 0
while _t365 < _t364.n do
local k
k = _t364[_t365]
_t365 = _t365 + 1
do
local q
q = _M.grpAt(k)
_M.setGrp(k, q[0], q[1], 1)
_M.CFG.hud[k].off = true
end
end
end
do
local _t366 = Object_keys(_M.PADN)
for _t367 = 0, _t366.n - 1 do
local k = _t366[_t367]
do
local c
c = _M.padDef(k)
_M.CFG.pad[k] = OBJ({a = c.a, x = c.x, y = c.y, s = Mround((c.s * 0.85)), off = false}, _K[74])
end
end
end
end
_M.saveCfg()
end
_M.ACTS = ARR({[0] = ARR({[0] = "left", "왼쪽", ("left")}, 3), ARR({[0] = "right", "오른쪽", ("right")}, 3), ARR({[0] = "down", "아래", ("down")}, 3), ARR({[0] = "jump", "점프", ("space")}, 3), ARR({[0] = "atk", "공격", ("j")}, 3), ARR({[0] = "dodge", "회피", ("k")}, 3), ARR({[0] = "gun", "총", ("l")}, 3), ARR({[0] = "q", "스킬 1", ("u")}, 3), ARR({[0] = "e", "스킬 2", ("i")}, 3), ARR({[0] = "r", "스킬 3", ("o")}, 3), ARR({[0] = "use", "뒤지기", ("e")}, 3), ARR({[0] = "heal", "붕대", ("q")}, 3), ARR({[0] = "bomb", "화염병", ("f")}, 3), ARR({[0] = "swap", "바꿔 들기", ("r")}, 3), ARR({[0] = "bag", "가방", ("b")}, 3), ARR({[0] = "tree", "성장", ("t")}, 3), (ARR({[0] = "map", "지도", ("m")}, 3))}, 17)
_M.DEFK = OBJ({space = "jump", w = "jump", up = "jump", j = "atk", z = "atk", k = "dodge", x = "dodge", lshift = "dodge", l = "gun", c = "gun", u = "q", ["1"] = "q", i = "e", ["2"] = "e", o = "r", ["3"] = "r", e = "use", q = "heal", f = "bomb", r = "swap", b = "bag", tab = "bag", t = "tree", m = "map", left = "left", a = "left", right = "right", d = "right", down = "down", s = "down"}, _K[75])
_M.KNM = OBJ({space = "Space", lshift = "Shift", rshift = "오른쪽 Shift", lctrl = "Ctrl", rctrl = "오른쪽 Ctrl", lalt = "Alt", left = "←", right = "→", up = "↑", down = "↓", tab = "Tab", ["return"] = "Enter", backspace = "⌫"}, _K[76])
_M.actOf = function(k)
local d
do
local _t368 = Object_keys(_M.CFG.keys)
for _t369 = 0, _t368.n - 1 do
local a = _t368[_t369]
do
if (_M.CFG.keys[a] == k) then
do
return a
end
end
end
end
end
d = _M.DEFK[k]
do
local _t370
if (T(d) and (((((not T(_M.CFG.keys[d])) or (k == "left")) or (k == "right")) or (k == "down")) or (k == "up"))) then
_t370 = d
else
_t370 = nil
end
return _t370
end
end
_M.keyOf = function(a)
local _t371 = _M.CFG.keys[a]
if not T(_t371) then
_t371 = find(_M.ACTS, function(q)
return (q[0] == a)
end)[2]
end
return _t371
end
_M.keyNm = function(a)
local k
k = _M.keyOf(a)
do
local _t372 = _M.KNM[k]
if not T(_t372) then
_t372 = toUpperCase(k)
end
return _t372
end
end
_M.disc = function(x, y, r, c)
_M.u.fillStyle = c
_M.u:beginPath()
_M.u:arc(x, y, r, 0, 6.2832)
fill(_M.u)
end
_M.useT = function()
local _t373
if T(_M.run.near) then
_t373 = OR(_M.D.CONTAINERS[_M.run.near.k].label, "뒤지기")
else
_t373 = ((T(_M.run.nearExit) and (_M.run.nearExit.kind == "door")) and ((not T(_M.run:canPass(_M.run.nearExit))) and "" or (T(_M.run.room.hot) and "물러나기" or ((_M.run.nearExit.dir == "u") and "올라가기" or ((_M.run.nearExit.dir == "d") and "내려가기" or "들어가기")))) or ((T(_M.run.nearExit) and ((_M.run.nearExit.kind ~= "start") or LT(4, _M.run.t))) and "탈출" or ""))
end
return _t373
end
_M.moveTx = function()
return ((_M.CFG.mv == "btn") and "화살표 단추로 움직인다" or ((LT(_M.padAt("stick").x, (_M.W / 2)) and "왼쪽" or "오른쪽") .. "을 끌어 움직인다"))
end
_M.drawMove = function()
local g, k, sx, sy
g = _M.padAt("stick")
k = (g.r / 42)
if (_M.CFG.mv == "btn") then
do
local _t374, _t375 = ITER(ARR({[0] = ARR({[0] = "left", (-34), 0, 29, (3.1416)}, 5), ARR({[0] = "right", 34, 0, 29, (0)}, 5), (ARR({[0] = "down", 0, 44, 18, (1.5708)}, 5))}, 3)), 0
while _t375 < _t374.n do
local n, dx, dy, r, a
local _t376 = _t374[_t375]
n = _t376[0]
dx = _t376[1]
dy = _t376[2]
r = _t376[3]
a = _t376[4]
_t375 = _t375 + 1
do
local x, y, R0, on
x = (g.x + (dx * k))
y = Mmin((_M.H - (r * k)), (g.y + (dy * k)))
R0 = (r * k)
on = (not (not T(_M.dirs[n])))
push(_M.pads, OBJ({k = n, x = x, y = y, r = R0, dir = 1}, _K[77]))
_M.u.globalAlpha = _M.CFG.pa
_M.disc(x, y, R0, "#d8cde0")
_M.disc(x, y, (R0 - 2), (on and "#4a3f5e" or "#17121f"))
_M.u.fillStyle = "#d8cde0"
_M.u:beginPath()
do
local _t377, _t378 = ITER(ARR({[0] = ARR({[0] = 0, (0.5)}, 2), ARR({[0] = 2.3, (0.45)}, 2), (ARR({[0] = 3.98, (0.45)}, 2))}, 3)), 0
while _t378 < _t377.n do
local q, z
local _t379 = _t377[_t378]
q = _t379[0]
z = _t379[1]
_t378 = _t378 + 1
do
_M.u:lineTo((x + ((Mcos((a + q)) * R0) * z)), (y + ((Msin((a + q)) * R0) * z)))
end
end
end
fill(_M.u)
end
end
end
_M.u.globalAlpha = 1
do return end
end
do
local _t380
if T(_M.stick) then
_t380 = _M.stick.x
else
_t380 = g.x
end
sx = _t380
end
do
local _t381
if T(_M.stick) then
_t381 = _M.stick.y
else
_t381 = g.y
end
sy = _t381
end
_M.u.globalAlpha = (T(_M.stick) and 0.7 or (_M.CFG.pa * 0.48))
_M.disc(sx, sy, g.r, "rgba(216,205,224,.5)")
_M.disc(sx, sy, (g.r - 2), "rgba(18,14,26,.7)")
do
local _t383 = sx
local _t382
if T(_M.stick) then
_t382 = _M.stick.kx
else
_t382 = 0
end
local _t386 = (_t383 + _t382)
local _t385 = sy
local _t384
if T(_M.stick) then
_t384 = _M.stick.ky
else
_t384 = 0
end
_M.disc(_t386, (_t385 + _t384), (18 * k), "#d8cde0")
end
_M.u.globalAlpha = 1
end
_M.drawPads = function()
local p, s, ids, ut, free, info
p = _M.run.pl
s = _M.run.st
ids = _M.E.skillsOf(_M.P)
ut = (T(p.search) and "" or _M.useT())
do
local _t387 = s.charge
if T(_t387) then
_t387 = LE(3, p.chg)
end
free = _t387
end
info = OBJ({}, nil)
forEach(ARR({[0] = "q", "e", ("r")}, 3), function(k, i)
if T(ids[i]) then
info[k] = OBJ({ic = OR(_M.SIC[ids[i]], "arc"), cd = Mmax(0, (p.cds[i] / _M.run:cdMax(i))), c = _M.KC[i]}, _K[78])
end
end)
if T(_M.run.gun) then
info.gun = OBJ({ic = "gun", n = _M.P.mats.ammo, off = (LE(_M.P.mats.ammo, 0) and (not T(free))), c = (T(free) and _M.GOLD or "#d8cde0")}, _K[79])
end
info.heal = OBJ({ic = "heal", n = _M.P.items.bandage, off = (not T(_M.P.items.bandage)), c = ((((LT(p.hp, (s.hp * 0.35)) and LT(0, _M.P.items.bandage)) and LE(p.use, 0)) and (Msin((_M.clock * 12)) > 0)) and "#fff" or "#ff6a62")}, _K[79])
info.bomb = OBJ({ic = "bomb", n = _M.P.items.molotov, off = (not T(_M.P.items.molotov)), c = "#ffb052"}, _K[79])
_M.pads = ARR({}, 0)
if T(_M.touch) then
info.atk = OBJ({ic = "atk", c = _M.CORAL}, _K[80])
info.dodge = OBJ({ic = "dodge", c = "#d8cde0"}, _K[80])
info.jump = OBJ({ic = "jump", c = "#d8cde0"}, _K[80])
if T(ut) then
info.use = OBJ({t = ut, c = _M.GOLD}, _K[81])
end
do
local _t388 = Object_keys(_M.LAND)
for _t389 = 0, _t388.n - 1 do
local k = _t388[_t389]
repeat
do
local q, g, x, y, r, on, hint, no, z
q = info[k]
g = _M.padAt(k)
if ((not T(q)) or T(g.off)) then
do break end
end
x = g.x
y = g.y
r = g.r
on = (not (not T(_M.inp.held[k])))
do
local _t390 = _M.co
if T(_t390) then
_t390 = (_M.co.bt == k)
end
local _t391 = _t390
if T(_t391) then
_t391 = (Msin((_M.clock * 10)) > 0)
end
hint = _t391
end
do
local _t392 = _M.deny[k]
if T(_t392) then
_t392 = ((_M.clock - _M.deny[k]) < 0.25)
end
no = _t392
end
push(_M.pads, OBJ({k = k, x = x, y = y, r = r}, _K[82]))
_M.u.globalAlpha = (_M.CFG.pa * (T(q.off) and 0.52 or 1))
do
local _t395 = x
local _t396 = y
local _t397 = r
local _t394
if T(hint) then
_t394 = "#fff"
else
local _t393
if T(no) then
_t393 = _M.CORAL
else
_t393 = (LT(0, q.cd) and "#5a5068" or q.c)
end
_t394 = _t393
end
_M.disc(_t395, _t396, _t397, _t394)
end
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
_M.drawMove()
do return end
end
_M.grp("bar", function()
local l, x0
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
local _t398 = _M.deny[k]
if T(_t398) then
_t398 = ((_M.clock - _M.deny[k]) < 0.25)
end
no = _t398
end
do
local _t399 = _M.co
if T(_t399) then
_t399 = (_M.co.bt == k)
end
local _t400 = _t399
if T(_t400) then
_t400 = (Msin((_M.clock * 10)) > 0)
end
hint = _t400
end
_M.u.globalAlpha = (T(q.off) and 0.5 or 0.95)
do
local _t403 = x
local _t404 = y
local _t402
if T(hint) then
_t402 = "#fff"
else
local _t401
if T(no) then
_t401 = _M.CORAL
else
_t401 = (LT(0, q.cd) and "#5a5068" or q.c)
end
_t402 = _t401
end
_M.box(_t403, _t404, 32, 32, "#17121f", _t402)
end
_M.ic(q.ic, (x + 6), (y + 5), 20, (LT(0, q.cd) and "#8f8499" or q.c))
if LT(0, q.cd) then
_M.R((x + 2), ((y + 30) - (28 * q.cd)), 28, (28 * q.cd), "rgba(255,255,255,.16)")
end
_M.u.globalAlpha = 1
_M.tx(_M.keyNm(k), (x + 3), (y - 3), 10, "#fff", "left", _M.INK)
if (q.n ~= nil) then
_M.tx(S(q.n), (x + 30), (y + 21), 10, "#fff", "right", _M.INK)
end
end)
end)
if T(ut) then
local t, n
t = (S(_M.keyNm("use")) .. " " .. S(ut))
n = (_M.tw(t, 12) + 18)
_M.box(((_M.W / 2) - (n / 2)), (_M.H - 66), n, 20, _M.GOLD)
_M.tx(t, (_M.W / 2), (_M.H - 62), 12, _M.INK, "center")
end
end
_M.hud = function()
local p, s, b, o
p = _M.run.pl
s = _M.run.st
b = _M.run.boss
if LT(0, p.daze) then
_M.R(0, 0, _M.W, _M.H, ("rgba(255,255,255," .. S(Mmin(0.6, (p.daze * 0.5))) .. ")"))
end
_M.grp("stat", function()
local hk
_M.box(6, 6, 42, 50, "#7a1420", "#0a0710")
_M.pic((("hf" .. S(_M.P.char)) .. S(JSON_stringify(_M.P.eq))), 8, 8, 38, 46, function(c)
return _M.V.portrait(c, _M.P.char, OBJ({}, nil), OBJ({face = 1, look = _M.V.look(_M.P)}, _K[83]))
end)
do
local _t406 = _M.P.lv
local _t405
if TN(LEN(_M.P.jobs)) then
_t405 = _M.D.JOBS[_M.P.jobs[(LEN(_M.P.jobs) - 1)]].name
else
_t405 = _M.D.CHARS[_M.P.char].role
end
_M.tx(("Lv " .. S(_t406) .. " " .. S(_t405)), 53, 6, 12, _M.FG, "left", _M.INK)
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
do
local _t408 = (p.stam / s.stam)
local _t407
if ((_M.clock - _M.tired) < 0.4) then
_t407 = _M.CORAL
else
_t407 = _M.MINT
end
_M.gauge(54, 37, 112, 4, _t408, _t407, "#173a34")
end
_M.box(52, 44, 116, 6, "#0a0710")
_M.gauge(54, 46, 112, 2, (_M.P.xp / _M.E.xpNeed(_M.P.lv)), _M.GOLD, "#3a3018")
end)
if (not T(_M.run.gate)) then
_M.grp("map", function()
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
end)
end
_M.grp("top", function()
local full, t
_M.btn("", (_M.W - 38), 6, 32, 26, _M.pause, OBJ({ed = "#4a4058"}, _K[84]))
_M.R((_M.W - 27), 12, 3, 12, _M.FG)
_M.R((_M.W - 21), 12, 3, 12, _M.FG)
full = LE(s.bag, _M.run.bagN)
_M.btn((S(_M.run.bagN) .. "/" .. S(s.bag)), (_M.W - 118), 6, 76, 26, function()
return _M.kit("bag")
end, OBJ({ic = "bag", tc = (full and "#ff8f7a" or _M.FG), dot = _M.canUp()}, _K[85]))
t = Mmax(0, Mceil(_M.run.time))
_M.tx((T(_M.run.night) and "밤" or (S(Mfloor((t / 60))) .. ":" .. padStart(S(MOD(t, 60)), 2, "0"))), (_M.W - 126), 11, 15, (T(_M.run.night) and "#ff8f7a" or (LE(t, _M.D.RULES.dusk) and "#ffc44d" or _M.FG)), "right", _M.INK)
end)
if LT(1, _M.run.streak) then
_M.grp("streak", function()
return _M.tx((S(_M.run.streak) .. " 연속"), (_M.W - 8), 40, 24, "#ffd23f", "right", "#8a1a14")
end)
end
_M.grp("note", function()
local cxm, cw, y, bossOn
do
local _t409 = _M.mid()
cxm = _t409[0]
cw = _t409[1]
end
y = ((T(_M.run.night) and (not T(b))) and 8 or 10)
do
local _t410 = b
if T(_t410) then
_t410 = b.aware
end
local _t411 = _t410
if T(_t411) then
_t411 = (not T(b.dead))
end
local _t412 = _t411
if T(_t412) then
_t412 = (not ((T(_M.hold) and T(_M.msg)) and (_M.msg.cls == "boss")))
end
bossOn = _t412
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
local _t413
if T(q.show) then
_t413 = (T(q.from) and (S(q.from) .. "의 " .. S(q.name)) or q.name)
else
_t413 = ""
end
hd = _t413
end
do
local _t415 = _M.tw(t2, 12)
local _t414
if T(hd) then
_t414 = _M.tw(hd, 10)
else
_t414 = 0
end
n = (Mmax(_t415, _t414) + 16)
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
local _t416, _t417 = ITER(_M.wrap(_M.msg.b, (_M.W - 60), 12)), 0
while _t417 < _t416.n do
local l
l = _t416[_t417]
_t417 = _t417 + 1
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
local _t419
if (T(_M.touch) and (_M.co.id == "move")) then
_t419 = _M.moveTx()
else
local _t418
if (T(_M.touch) or (not T(_M.co.key))) then
_t418 = _M.co.text
else
_t418 = ((T(_M.co.bt) and T(_M.CFG.keys[_M.co.bt])) and (S(_M.co.text) .. " (" .. S(_M.keyNm(_M.co.bt)) .. ")") or _M.co.key)
end
_t419 = _t418
end
t2 = _t419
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
local _t420, _t421 = ITER(_M.wrap(n.s, cw, 12)), 0
while _t421 < _t420.n do
local l
l = _t420[_t421]
_t421 = _t421 + 1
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
end)
if T(_M.find_) then
local g, r, w_, x, l, h
g = _M.find_.g
r = _M.D.RARITY[g.rar]
w_ = Mmin(300, (_M.W - 330))
x = ((_M.W / 2) - (w_ / 2))
do
local _t423
if T(g.u) then
_t423 = _M.D.UNIQUES[g.u].desc
else
local _t422
if (g.slot == "gun") then
_t422 = _M.D.GUN[g.base].tip
else
_t422 = _M.gearLine(g)
end
_t423 = _t422
end
l = _t423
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
local _t424 = z.part
if T(_t424) then
_t424 = _M.P.zones[z.id].boss
end
return _t424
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
_M.grp("offer", function()
local r, l, Y, w_, v
r = _M.D.RARITY[o.g.rar]
do
local _t425 = _M.GRP.offer.b()
l = _t425[0]
Y = _t425[1]
w_ = _t425[2]
end
_M.box(l, Y, w_, 36, "rgba(12,8,18,.95)", r.color)
_M.tx((S(r.name) .. " " .. S(_M.gname(o.g))), (l + 8), (Y + 4), 12, r.color)
v = _M.gainTx(o.g)
_M.tx(v, (l + 8), (Y + 21), 10, "#cfc4d8")
_M.box(((l + w_) - 86), (Y + 5), 80, 26, _M.PAN2, "#4a4058")
_M.tx((T(_M.touch) and "바꿔 들기" or (S(_M.keyNm("swap")) .. " 바꿔 들기")), ((l + w_) - 46), (Y + 11), 12, _M.FG, "center")
_M.hit(l, Y, w_, 36, function()
_M.inp.press.swap = 1
end)
end)
end
if (((not T(_M.touch)) and LT(_M.P.stats.runs, 3)) and (not T(_M.run.near))) then
_M.tx(("이동 ←→  점프 " .. S(_M.keyNm("jump")) .. "  공격 " .. S(_M.keyNm("atk")) .. "  회피 " .. S(_M.keyNm("dodge")) .. "  뒤지기 " .. S(_M.keyNm("use")) .. "  가방 " .. S(_M.keyNm("bag"))), (_M.W / 2), ((_M.H - 12) + 2), 10, "rgba(255,255,255,.55)", "center", _M.INK)
end
end
_M.settings = function(back)
_M.scr.set = nil
_M.open(function()
_M.R(0, 0, _M.W, _M.H, _M.INK)
_M.tx("화면·조작 바꾸기", 14, 9, 24, _M.FG, "left", "#3a1420")
_M.btn("다 됐다", (_M.W - 104), 8, 92, 28, back, OBJ({c = _M.CORAL}, _K[9]))
_M.region("set", 10, 42, (_M.W - 20), (_M.H - 44), function(y0)
local y, x, w_, row, pr, bw
y = y0
x = 10
w_ = (_M.W - 28)
row = function(n, d, opts, cur, set_, o)
local e, h, lw, bw, X
do
local _t426 = o
if not T(_t426) then
_t426 = OBJ({}, nil)
end
e = _t426
end
h = (T(d) and 42 or 34)
lw = 118
_M.box(x, y, w_, h, _M.PAN, "#3a3248")
_M.tx(n, (x + 10), (y + (T(d) and 7 or 10)), 12, _M.FG)
if T(d) then
_M.tx(d, (x + 10), (y + 24), 10, _M.DIM)
end
bw = Mmin(OR(e.w, 104), ((((w_ - lw) - 14) - (T(d) and 60 or 0)) / LEN(opts)))
X = (((x + w_) - 8) - (bw * LEN(opts)))
forEach(opts, function(q, i)
local _t429 = q[1]
local _t430 = (X + (i * bw))
local _t431 = (y + ((h - 26) / 2))
local _t432 = (bw - 5)
local _t428 = (T(q[2]) and _M.INK or nil)
local _t427 = q[2]
if not T(_t427) then
_t427 = ((cur == q[0]) and _M.PAPER or nil)
end
return _M.btn(_t429, _t430, _t431, _t432, 26, function()
set_(q[0])
_M.A.play("ui")
end, OBJ({tc = _t428, c = _t427, ed = ((T(q[2]) and (cur == q[0])) and "#fff" or nil)}, _K[86]))
end)
y = (y + (h + 5))
end
_M.box(x, y, w_, 76, _M.PAN, _M.CORAL)
_M.tx("단추와 표시 배치", (x + 10), (y + 7), 15, _M.FG)
_M.tx("끌어서 옮기고 크기를 바꾼다", (x + 134), (y + 11), 10, _M.DIM)
_M.btn("직접 옮기기", ((x + w_) - 132), (y + 7), 124, 28, function()
return _M.editor(function()
return _M.settings(back)
end)
end, OBJ({c = _M.CORAL}, _K[9]))
pr = ARR({[0] = ARR({[0] = "base", ("기본")}, 2), ARR({[0] = "left", ("왼손잡이")}, 2), ARR({[0] = "big", ("큰 단추")}, 2), (ARR({[0] = "mini", ("간단히")}, 2))}, 4)
bw = ((w_ - 16) / 4)
forEach(pr, function(q, i)
return _M.btn(q[1], ((x + 8) + (i * bw)), (y + 42), (bw - 5), 26, function()
_M.preset(q[0])
_M.A.play("level")
_M.said = q[1]
end, OBJ({c = ((_M.said == q[1]) and _M.PAPER or nil)}, _K[9]))
end)
y = (y + 81)
row("이동 방식", "", ARR({[0] = ARR({[0] = "float", ("따라오는 스틱")}, 2), ARR({[0] = "fix", ("고정 스틱")}, 2), (ARR({[0] = "btn", ("화살표 단추")}, 2))}, 3), _M.CFG.mv, function(v)
_M.CFG.mv = v
_M.saveCfg()
end)
row("단추 진하기", "", ARR({[0] = ARR({[0] = 0.35, ("연하게")}, 2), ARR({[0] = 0.6, ("보통")}, 2), ARR({[0] = 0.86, ("진하게")}, 2), (ARR({[0] = 1, ("꽉 차게")}, 2))}, 4), _M.CFG.pa, function(v)
_M.CFG.pa = v
_M.saveCfg()
end, OBJ({w = 84}, _K[87]))
row("강조 색", "", map(_M.ACC, function(q, i)
return ARR({[0] = i, q[0], (q[1])}, 3)
end), _M.CFG.ac, function(v)
_M.CFG.ac = v
_M.saveCfg()
end, OBJ({w = 66}, _K[87]))
row("창 색", "", map(_M.PNS, function(q, i)
return ARR({[0] = i, (q[0])}, 2)
end), _M.CFG.pn, function(v)
_M.CFG.pn = v
_M.saveCfg()
end, OBJ({w = 84}, _K[87]))
row("음악 크기", "", ARR({[0] = ARR({[0] = 0, ("끔")}, 2), ARR({[0] = 0.5, ("작게")}, 2), ARR({[0] = 1, ("보통")}, 2), (ARR({[0] = 1.7, ("크게")}, 2))}, 4), _M.CFG.mus, function(v)
_M.CFG.mus = v
_M.saveCfg()
end, OBJ({w = 84}, _K[87]))
row("효과음 크기", "", ARR({[0] = ARR({[0] = 0, ("끔")}, 2), ARR({[0] = 0.5, ("작게")}, 2), (ARR({[0] = 1, ("크게")}, 2))}, 3), _M.CFG.sfx, function(v)
_M.CFG.sfx = v
_M.saveCfg()
_M.A.play("gear")
end, OBJ({w = 84}, _K[87]))
row("화면 거리", "", ARR({[0] = ARR({[0] = 1.18, ("가까이")}, 2), ARR({[0] = 1, ("보통")}, 2), (ARR({[0] = 0.84, ("멀리")}, 2))}, 3), _M.CFG.cam, function(v)
_M.CFG.cam = v
_M.saveCfg()
end)
row("화면 흔들림", "", ARR({[0] = ARR({[0] = 1, ("켬")}, 2), (ARR({[0] = 0, ("줄임")}, 2))}, 2), _M.CFG.shake, function(v)
_M.CFG.shake = v
_M.saveCfg()
end)
row("피해 숫자", "", ARR({[0] = ARR({[0] = 1, ("보임")}, 2), (ARR({[0] = 0, ("숨김")}, 2))}, 2), _M.CFG.num, function(v)
_M.CFG.num = v
_M.saveCfg()
end)
row("진동", "", ARR({[0] = ARR({[0] = 1, ("켬")}, 2), (ARR({[0] = 0, ("끔")}, 2))}, 2), _M.CFG.vib, function(v)
_M.CFG.vib = v
_M.saveCfg()
end)
row("키보드", "", ARR({[0] = ARR({[0] = "k", ("키 바꾸기")}, 2)}, 1), "", function()
return _M.keysM(function()
return _M.settings(back)
end)
end)
_M.btn("모든 설정을 처음으로", x, y, 170, 26, function()
_M.CFG = OBJ({pad = OBJ({}, nil), hud = OBJ({}, nil), pa = 0.86, ac = 0, pn = 0, mv = "float", cam = 1, shake = 1, vib = 1, num = 1, mus = 1, sfx = 1, keys = OBJ({}, nil)}, _K[68])
_M.said = ""
_M.saveCfg()
_M.A.play("swing", OBJ({c = 1}, _K[9]))
end)
do
return (y + 32)
end
end)
end, OBJ({solid = 1, esc = back}, _K[88]))
end
_M.said = ""
_M.keysM = function(back)
local wt, note
wt = nil
note = ""
_M.open(function()
local cw
_M.R(0, 0, _M.W, _M.H, _M.INK)
_M.tx("키 바꾸기", 14, 9, 24, _M.FG, "left", "#3a1420")
do
local _t433 = note
if not T(_t433) then
_t433 = (T(wt) and "새로 쓸 키를 누른다. Esc 는 취소" or "바꿀 동작을 누른 뒤 새 키를 누른다")
end
_M.tx(_t433, 128, 17, 12, (T(wt) and _M.GOLD or _M.DIM))
end
_M.btn("다 됐다", (_M.W - 104), 8, 92, 28, back, OBJ({c = _M.CORAL}, _K[9]))
cw = ((_M.W - 24) / 3)
forEach(_M.ACTS, function(a, i)
local X, Y, on
X = (12 + (MOD(i, 3) * cw))
Y = (46 + (Mfloor((i / 3)) * 42))
on = (wt == a[0])
_M.box(X, Y, (cw - 6), 37, _M.PAN, (on and _M.GOLD or "#3a3248"))
_M.tx(a[1], (X + 10), (Y + 12), 12, _M.FG)
_M.btn((on and "…" or _M.keyNm(a[0])), ((X + cw) - 98), (Y + 6), 84, 25, function()
do
local _t434
if on then
_t434 = nil
else
_t434 = a[0]
end
wt = _t434
end
note = ""
_M.A.play("ui")
end, OBJ({c = (on and _M.GOLD or nil)}, _K[9]))
end)
_M.btn("기본 키로", 12, (_M.H - 36), 110, 28, function()
_M.CFG.keys = OBJ({}, nil)
wt = nil
note = "기본 키로 돌렸다"
_M.saveCfg()
end)
end, OBJ({solid = 1, key = function(k)
local old
if (not T(wt)) then
if (k == "escape") then
back()
end
do return end
end
if (k == "escape") then
wt = nil
do return end
end
if ((k == "p") or (k == "f11")) then
note = "이 키는 쓸 수 없다"
do return end
end
old = _M.actOf(k)
if (T(old) and (old ~= wt)) then
local mine
mine = _M.keyOf(wt)
_M.CFG.keys[old] = mine
note = (S(find(_M.ACTS, function(q)
return (q[0] == old)
end)[1]) .. " 키와 서로 바꿨다")
else
note = ""
end
_M.CFG.keys[wt] = k
wt = nil
_M.saveCfg()
_M.A.play("gear")
end}, _K[89]))
end
_M.editor = function(back)
local was, ed, items, cur, size, touchCfg
was = JSON_stringify(_M.CFG)
ed = OBJ({k = nil, g = nil, px = ((_M.W / 2) - 150), py = ((_M.H / 2) - 62), fold = false}, _K[90])
items = function()
local o
o = ARR({}, 0)
do
local _t435 = Object_keys(_M.GRP)
for _t436 = 0, _t435.n - 1 do
local k = _t435[_t436]
repeat
do
local q
do
local _t437
if (k == "bar") then
_t437 = _M.touch
else
_t437 = false
end
if T(_t437) then
do break end
end
end
q = _M.grpAt(k)
push(o, OBJ({k = k, t = "h", x = q[0], y = q[1], w = q[2], h = q[3], s = q[4], off = q[5], n = _M.GRP[k].n}, _K[91]))
end
until true
end
end
if T(_M.touch) then
do
local _t438 = Object_keys(_M.PADN)
for _t439 = 0, _t438.n - 1 do
local k = _t438[_t439]
do
local q
q = _M.padAt(k)
push(o, OBJ({k = k, t = "p", x = (q.x - q.r), y = (q.y - q.r), w = (q.r * 2), h = (q.r * 2), s = (q.r * 2), off = q.off, n = _M.PADN[k]}, _K[91]))
end
end
end
end
do
return o
end
end
cur = function()
return find(items(), function(q)
return (q.k == ed.k)
end)
end
size = function(d)
local q
q = cur()
if (not T(q)) then
do return end
end
if (q.t == "p") then
local c
c = _M.padAt(q.k)
_M.setPad(q.k, c.x, c.y, Mmax(32, Mmin(140, (Mround(q.s) + (d * 6)))))
else
_M.setGrp(q.k, q.x, q.y, Mmax(0.7, Mmin(2, (Mround(((q.s + (d * 0.1)) * 10)) / 10))))
end
_M.A.play("ui")
end
touchCfg = function(q)
if (q.t == "p") then
local c
c = _M.padAt(q.k)
if (not T(_M.CFG.pad[q.k])) then
_M.setPad(q.k, c.x, c.y, Mround(q.s))
end
do
return _M.CFG.pad[q.k]
end
end
if (not T(_M.CFG.hud[q.k])) then
_M.setGrp(q.k, q.x, q.y, q.s)
end
do
return _M.CFG.hud[q.k]
end
end
_M.open(function()
local X, Y, q
if (_M.scene ~= "play") then
_M.R(0, 0, _M.W, _M.H, "#5f8fb0")
_M.R(0, (_M.H * 0.72), _M.W, _M.H, "#7d7a80")
_M.R(0, (_M.H * 0.72), _M.W, 3, "#f7e9c4")
end
_M.u.fillStyle = "rgba(8,5,13,.42)"
_M.u:fillRect(0, 0, _M.W, _M.H)
do
local i
i = 20
while true do
if not LT(i, _M.W) then break end
do
_M.R(i, 0, 1, _M.H, ((i == (Mround((_M.W / 40)) * 20)) and "rgba(255,255,255,.2)" or "rgba(255,255,255,.05)"))
end
i = (i + 20)
end
end
do
local i
i = 20
while true do
if not LT(i, _M.H) then break end
do
_M.R(0, i, _M.W, 1, "rgba(255,255,255,.05)")
end
i = (i + 20)
end
end
do
local _t440, _t441 = ITER(items()), 0
while _t441 < _t440.n do
local q
q = _t440[_t441]
_t441 = _t441 + 1
do
local on, c
on = (q.k == ed.k)
c = (on and _M.GOLD or ((q.t == "p") and "#d8cde0" or _M.MINT))
_M.u.globalAlpha = (T(q.off) and 0.3 or 1)
if (q.t == "p") then
local X, Y, r, z, I
X = (q.x + (q.w / 2))
Y = (q.y + (q.h / 2))
r = (q.w / 2)
_M.u.globalAlpha = (T(q.off) and 0.25 or Mmax(0.5, _M.CFG.pa))
_M.disc(X, Y, r, c)
_M.disc(X, Y, (r - (on and 3 or 2)), "#17121f")
z = Mround((r * 0.9))
I = (OBJ({atk = "atk", dodge = "dodge", jump = "jump", heal = "heal", bomb = "bomb", gun = "gun", q = _M.SIC.rush, e = "arc", r = "fire"}, _K[92]))[q.k]
if (T(I) and (r > 20)) then
_M.ic(I, (X - (z / 2)), ((Y - (z / 2)) - 5), z, c)
_M.tx(q.n, X, ((Y + r) - 17), 10, "#fff", "center", _M.INK)
else
_M.tx(q.n, X, (Y - 6), 10, "#fff", "center", _M.INK)
end
else
_M.box(q.x, q.y, q.w, q.h, "rgba(12,8,18,.72)", c)
_M.tx(q.n, (q.x + (q.w / 2)), ((q.y + (q.h / 2)) - 7), (LT(q.w, 70) and 10 or 12), "#fff", "center", _M.INK)
end
_M.u.globalAlpha = 1
if T(q.off) then
_M.tx("숨김", (q.x + (q.w / 2)), ((q.y + (q.h / 2)) + 6), 10, "#ff8f7a", "center", _M.INK)
end
end
end
end
X = ed.px
Y = ed.py
q = cur()
if (T(ed.g) and (not T(ed.g.pan))) then
do return end
end
if T(ed.fold) then
_M.btn("메뉴 펴기", (X + 100), Y, 100, 26, function()
ed.fold = false
end, OBJ({c = _M.PAPER}, _K[9]))
do return end
end
_M.box(X, Y, 300, 124, "rgba(18,14,26,.97)", "#7b708a")
_M.R((X + 120), (Y + 5), 60, 3, "#7b708a")
do
local _t442
if T(q) then
_t442 = q.n
else
_t442 = "옮길 것을 끌어 보세요"
end
_M.tx(_t442, (X + 12), (Y + 13), 15, (T(q) and _M.GOLD or _M.FG))
end
_M.btn("접기", (X + 246), (Y + 10), 46, 22, function()
ed.fold = true
end)
if T(q) then
_M.btn("작게", (X + 10), (Y + 38), 52, 26, function()
return size((-1))
end)
_M.tx(((q.t == "p") and S(Mround(q.s)) or (S(Mround((q.s * 100))) .. "%")), (X + 84), (Y + 45), 12, _M.FG, "center")
_M.btn("크게", (X + 106), (Y + 38), 52, 26, function()
return size(1)
end)
_M.btn((T(q.off) and "보이기" or "숨기기"), (X + 164), (Y + 38), 62, 26, function()
local c
c = touchCfg(q)
c.off = (not T(c.off))
_M.A.play("ui")
end, OBJ({off = includes(_M.MUST, q.k)}, _K[10]))
_M.btn("원래대로", (X + 230), (Y + 38), 62, 26, function()
if (q.t == "p") then
_M.CFG.pad[q.k] = nil
else
_M.CFG.hud[q.k] = nil
end
_M.A.play("ui")
end)
else
_M.tx("단추나 네모를 누르면 크기와 숨기기를 고른다", (X + 12), (Y + 44), 10, _M.DIM)
end
_M.btn("좌우 뒤집기", (X + 10), (Y + 72), 88, 20, function()
_M.flip()
_M.A.play("ui")
end, OBJ({sz = 10}, _K[93]))
_M.btn("모두 기본으로", (X + 104), (Y + 72), 92, 20, function()
_M.CFG.pad = OBJ({}, nil)
_M.CFG.hud = OBJ({}, nil)
_M.A.play("ui")
end, OBJ({sz = 10}, _K[93]))
_M.btn("취소", (X + 10), (Y + 97), 88, 22, function()
_M.CFG = JSON_parse(was)
_M.applyCfg()
back()
end)
_M.btn("저장", (X + 104), (Y + 97), 188, 22, function()
_M.saveCfg()
_M.A.play("level")
back()
end, OBJ({c = _M.CORAL}, _K[9]))
_M.hit(X, Y, 0, 0, function()
return 0
end)
end, OBJ({edit = 1, esc = function()
_M.CFG = JSON_parse(was)
_M.applyCfg()
back()
end, grab = function(id, x, y)
local b, bd
if (((((not T(ed.fold)) and LE(ed.px, x)) and LT(x, (ed.px + 300))) and LE(ed.py, y)) and LT(y, (ed.py + 124))) then
ed.g = OBJ({id = id, pan = 1, ox = (x - ed.px), oy = (y - ed.py)}, _K[94])
do return end
end
b = nil
bd = 1000000000
do
local _t443, _t444 = ITER(items()), 0
while _t444 < _t443.n do
local q
q = _t443[_t444]
_t444 = _t444 + 1
do
local cx, cy, ins, d
cx = (q.x + (q.w / 2))
cy = (q.y + (q.h / 2))
ins = (((LE((q.x - 4), x) and LE(x, ((q.x + q.w) + 4))) and LE((q.y - 4), y)) and LE(y, ((q.y + q.h) + 4)))
d = (Mhypot((cx - x), (cy - y)) + ((q.t == "h") and 30 or 0))
if (T(ins) and LT(d, bd)) then
bd = d
b = q
end
end
end
end
if (not T(b)) then
ed.k = nil
do return end
end
ed.k = b.k
ed.g = OBJ({id = id, q = b, ox = (x - b.x), oy = (y - b.y)}, _K[95])
_M.A.play("ui")
end, drag = function(id, x, y)
local g, q, sn, nx, ny
g = ed.g
if ((not T(g)) or (g.id ~= id)) then
do return end
end
if T(g.pan) then
ed.px = Mmax((-200), Mmin((_M.W - 100), (x - g.ox)))
ed.py = Mmax(0, Mmin((_M.H - 30), (y - g.oy)))
do return end
end
q = g.q
sn = function(v)
return (Mround((v / 2)) * 2)
end
nx = Mmax(0, Mmin((_M.W - q.w), sn((x - g.ox))))
ny = Mmax(0, Mmin((_M.H - q.h), sn((y - g.oy))))
if (q.t == "p") then
_M.setPad(q.k, (nx + (q.w / 2)), (ny + (q.h / 2)), Mround(q.s))
else
_M.setGrp(q.k, nx, ny, q.s)
end
end, drop = function()
local g, q
g = ed.g
ed.g = nil
if ((not T(g)) or T(g.pan)) then
do return end
end
q = cur()
if ((((T(q) and LT(q.x, (ed.px + 300))) and LT(ed.px, (q.x + q.w))) and LT(q.y, (ed.py + 124))) and LT(ed.py, (q.y + q.h))) then
ed.px = (LT((q.x + (q.w / 2)), (_M.W / 2)) and Mmax(0, (_M.W - 310)) or 10)
end
end}, _K[96]))
end
_M.setDir = function()
_M.inp.mx = ((T(_M.dirs.right) and 1 or 0) - (T(_M.dirs.left) and 1 or 0))
_M.inp.down = (not (not T(_M.dirs.down)))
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
_M.loadCfg()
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
local boss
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
if (not (T(_M.modal) and (T(_M.modal.solid) or T(_M.modal.edit)))) then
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
if ((not T(_M.modal.solid)) and (not T(_M.modal.edit))) then
_M.R(0, 0, _M.W, _M.H, "rgba(8,5,13,.84)")
end
m = _M.modal
m.draw((_M.clock - m.at))
end
do
local _t445 = _M.run
if T(_t445) then
_t445 = _M.run.gate
end
local _t446 = _t445
if T(_t446) then
_t446 = (not T(_M.run.over))
end
boss = _t446
end
root.SYN.music(((T(_M.modal) and T(_M.modal["end"])) and "end" or ((_M.scene ~= "play") and "home" or (T(boss) and "boss" or ((T(_M.run) and T(_M.run.night)) and "night" or "day")))))
do
local _t450 = root.SYN
local _t449 = dt
local _t448 = _M.paused
if not T(_t448) then
local _t447 = _M.run
if T(_t447) then
_t447 = _M.run.over
end
_t448 = _t447
end
_t450.update(_t449, _t448)
end
end, game = function()
do
local _t451
if ((_M.scene == "play") and (not ((T(_M.modal) and T(_M.modal.solid)) and (not T(_M.modal.kit))))) then
_t451 = _M.cv
else
_t451 = nil
end
return _t451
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
if (T(_M.modal) and T(_M.modal.edit)) then
do
local i
i = (LEN(_M.hits) - 1)
while true do
if not LE(0, i) then break end
do
if T(_M.inside(_M.hits[i], x, y)) then
_M.press = OBJ({id = id, x = x, y = y, mv = false}, _K[97])
do return end
end
end
i = i - 1
end
end
_M.modal.grab(id, x, y)
do return end
end
if (((_M.scene == "play") and (not T(_M.modal))) and T(_M.run)) then
do
local i
i = (LEN(_M.hits) - 1)
while true do
if not LE(0, i) then break end
do
if T(_M.inside(_M.hits[i], x, y)) then
_M.press = OBJ({id = id, x = x, y = y, mv = false}, _K[97])
do return end
end
end
i = i - 1
end
end
if T(_M.touch) then
local b, bd, g, near
b = nil
bd = 1000000000
do
local _t452, _t453 = ITER(_M.pads), 0
while _t453 < _t452.n do
local q
q = _t452[_t453]
_t453 = _t453 + 1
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
if T(b.dir) then
_M.dirs[b.k] = 1
_M.setDir()
_M.ptr[id] = b.k
do return end
end
_M.inp.press[b.k] = 1
_M.inp.held[b.k] = 1
_M.ptr[id] = b.k
do return end
end
g = _M.padAt("stick")
near = (Mhypot((g.x - x), (g.y - y)) < (g.r * 1.3))
if (((_M.CFG.mv == "fix") and near) and (not T(_M.stick))) then
_M.stick = OBJ({id = id, x = g.x, y = g.y, kx = 0, ky = 0, fix = 1}, _K[98])
_M.UI.move(id, x, y)
do return end
end
if (((_M.CFG.mv == "float") and (LT(x, (_M.W * 0.5)) == LT(g.x, (_M.W * 0.5)))) and (not T(_M.stick))) then
_M.stick = OBJ({id = id, x = x, y = y, kx = 0, ky = 0}, _K[99])
do return end
end
do return end
end
_M.inp.press.atk = 1
do return end
end
q = nil
do
local _t454, _t455 = ITER(_M.regs), 0
while _t455 < _t454.n do
local g
g = _t454[_t455]
_t455 = _t455 + 1
do
if (((LE(g.x, x) and LT(x, (g.x + g.w))) and LE(g.y, y)) and LT(y, (g.y + g.h))) then
q = g.q
end
end
end
end
do
local _t457 = id
local _t458 = x
local _t459 = y
local _t460 = q
local _t456
if T(q) then
_t456 = q.v
else
_t456 = 0
end
_M.press = OBJ({id = _t457, x = _t458, y = _t459, mv = false, q = _t460, v0 = _t456}, _K[100])
end
end, move = function(id, x, y)
if ((T(_M.modal) and T(_M.modal.edit)) and (not T(_M.press))) then
_M.modal.drag(id, x, y)
do return end
end
if (((T(_M.ptr[id]) and (_M.dirs[_M.ptr[id]] ~= nil)) and (_M.CFG.mv == "btn")) and includes(ARR({[0] = "left", "right", ("down")}, 3), _M.ptr[id])) then
local b, bd
b = nil
bd = 1000000000
do
local _t461, _t462 = ITER(_M.pads), 0
while _t462 < _t461.n do
local q
q = _t461[_t462]
_t462 = _t462 + 1
do
if T(q.dir) then
local d
d = Mhypot((q.x - x), (q.y - y))
if LT(d, bd) then
bd = d
b = q
end
end
end
end
end
if (T(b) and (b.k ~= _M.ptr[id])) then
_M.dirs[_M.ptr[id]] = 0
_M.dirs[b.k] = 1
_M.ptr[id] = b.k
_M.setDir()
end
do return end
end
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
if (LT(56, l) and (not T(_M.stick.fix))) then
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
if ((T(_M.modal) and T(_M.modal.edit)) and (not T(_M.press))) then
_M.modal.drop()
do return end
end
if (T(_M.stick) and (_M.stick.id == id)) then
_M.stick = nil
_M.inp.mx = 0
_M.inp.down = false
_M.setDir()
do return end
end
if T(_M.ptr[id]) then
if includes(ARR({[0] = "left", "right", ("down")}, 3), _M.ptr[id]) then
_M.dirs[_M.ptr[id]] = 0
_M.setDir()
else
_M.inp.held[_M.ptr[id]] = 0
end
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
local _t463, _t464 = ITER(_M.regs), 0
while _t464 < _t463.n do
local g
g = _t463[_t464]
_t464 = _t464 + 1
do
if (((LE(g.x, x) and LT(x, (g.x + g.w))) and LE(g.y, y)) and LT(y, (g.y + g.h))) then
g.q.v = Mmax(0, Mmin(g.q.max, (g.q.v - (dy * 36))))
end
end
end
end
end, key = function(k, dn)
local act
if (T(_M.modal) and T(_M.modal.key)) then
if T(dn) then
_M.modal.key(k)
end
do return end
end
act = _M.actOf(k)
if (((act == "left") or (act == "right")) or (act == "down")) then
_M.dirs[act] = (T(dn) and 1 or 0)
_M.setDir()
if ((_M.scene == "play") and (not T(_M.modal))) then
do return end
end
end
if (not T(dn)) then
if T(act) then
_M.inp.held[act] = 0
end
do return end
end
if T(_M.modal) then
local n
n = indexOf(ARR({[0] = "1", "2", ("3")}, 3), k)
if (T(_M.modal.pick) and LE(0, n)) then
if T(_M.hits[n]) then
_M.hits[n].fn()
end
do return end
end
if (T(_M.modal.esc) and ((k == "escape") or (T(_M.modal.kit) and (((act == "bag") or (act == "map")) or (act == "tree"))))) then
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
i = indexOf(ARR({[0] = "1", "2", "3", "4", "5", "6", ("7")}, 7), k)
if LE(0, i) then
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
if (act == "bag") then
do
return _M.kit("bag")
end
end
if (act == "tree") then
do
return _M.kit("tree")
end
end
if (act == "map") then
do
return _M.kit("map")
end
end
if T(act) then
_M.inp.press[act] = 1
_M.inp.held[act] = 1
end
end, blur = function()
do
_M.dirs.down = 0
local _t465 = _M.dirs.down
_M.dirs.right = _t465
local _t466 = _M.dirs.right
_M.dirs.left = _t466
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
local _t467 = _M.tab
return _t467
end, setSub = function(t)
_M.sub = t
local _t468 = _M.sub
return _t468
end, setGs = function(t)
_M.gs = t
local _t469 = _M.gs
return _t469
end, setCat = function(t)
_M.cat = t
local _t470 = _M.cat
return _t470
end, setP = function(p)
_M.P = p
_M.S_.slots[p.char] = p
end, closeM = _M.closeM, radio = _M.radio, title = _M.title, settings = _M.settings, editor = _M.editor, keysM = _M.keysM, preset = _M.preset, CFG = _M.CFG, padAt = _M.padAt, grpAt = _M.grpAt, saveCfg = _M.saveCfg, touch = function(t)
_M.touch = t
local _t471 = _M.touch
return _t471
end}, _K[101])
end
end}, _K[102])
root.UI = _M.UI
return _M
