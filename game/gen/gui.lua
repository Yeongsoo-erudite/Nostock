-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"c", "sz", "sub"}),
KEYS({"c", "sz"}),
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
KEYS({"home", "bowl", "fist", "swift", "eye", "skull", "heart", "shield", "boot", "lung", "box", "clover", "bag", "drop", "moon", "swap", "fire", "bolt", "bomb", "gun", "clock", "phantomist", "racer", "tinker", "dealer", "surgeon", "savior", "plaguedoc", "immune", "castle", "jailer", "razer", "pyro", "arc"}),
KEYS({"fist", "swift", "eye", "skull", "heart", "shield", "boot", "lung", "box", "clover", "bag", "drop", "moon", "swap", "fire", "bolt", "bomb", "gun", "clock", "arc"}),
KEYS({"rush", "patch", "smash"}),
KEYS({"runner", "scav", "medic", "toxic", "guard", "blaster"}),
KEYS({"fanfire", "pillars", "wisps", "snipe", "bullethell", "sanct", "judgment", "toss", "guardian"}),
KEYS({"head", "armor", "hands", "legs", "feet", "charm", "melee", "gun"}),
KEYS({"spd", "sneak", "crit", "luck", "bag", "search", "hpPct", "leech", "aspd", "cdr", "atk", "armor", "boom", "cdmg", "shock", "gun", "reach", "burn", "skl"}),
KEYS({"tag", "atk", "jump", "dodge", "heal", "bomb", "gun"}),
KEYS({"runner", "scav", "medic", "toxic", "guard", "blaster", "gunner", "oath", "goblin", "sniper", "tempest", "paladin", "judge", "wrestler", "shaman"}),
KEYS({"x", "y", "w", "h", "fn", "id", "c"}),
KEYS({"x", "y", "w", "h", "c"}),
KEYS({"v", "max"}),
KEYS({"x", "y", "w", "h"}),
KEYS({"x", "y", "w", "h", "q"}),
KEYS({"draw", "at"}),
KEYS({"solid"}),
KEYS({"hajun", "soyul", "taesik"}),
KEYS({"sub", "sz", "c"}),
KEYS({"sub", "sz"}),
KEYS({"atk", "dodge", "jump", "down"}),
KEYS({"sz"}),
KEYS({"solid", "esc"}),
KEYS({"P", "one", "back", "cue", "fl"}),
KEYS({"head", "text"}),
KEYS({"gear", "tree", "tech", "grow", "dex", "cook", "camp"}),
KEYS({"cloth"}),
KEYS({"deep"}),
KEYS({"c", "tc"}),
KEYS({"go", "gear", "tree", "dex", "cook", "camp", "craft", "itemz", "me"}),
KEYS({"rar"}),
KEYS({"knife", "bat", "crowbar", "machete", "axe", "hammer"}),
KEYS({"off", "c"}),
KEYS({"scrap"}),
KEYS({"off", "sub", "c"}),
KEYS({"off", "c", "sz"}),
KEYS({"sub"}),
KEYS({"c", "off", "sz"}),
KEYS({"re", "daily", "mods"}),
KEYS({"re"}),
KEYS({"off", "sub", "sz"}),
KEYS({"mini"}),
KEYS({"face", "look"}),
KEYS({"wep", "job", "job2"}),
KEYS({"look"}),
KEYS({"c", "sub", "sz"}),
KEYS({"echo", "guard", "haste", "drain", "chain", "refund", "burn"}),
KEYS({"sword", "might", "aim", "live", "shade", "element", "loot"}),
KEYS({"atk", "aspd", "crit", "cdmg", "hp", "armor", "spd", "streg", "stam", "search", "sxp", "luck", "bag", "leech", "hush", "sneak", "counter", "burn", "shock", "cdr", "skl", "fin"}),
KEYS({"ward", "cut", "charge", "focus", "boom"}),
KEYS({"c", "sz", "off"}),
KEYS({"order", "up"}),
KEYS({"off", "c", "sub"}),
KEYS({"solid", "end"}),
KEYS({"mx", "down", "held", "press"}),
KEYS({"a", "b", "cls"}),
KEYS({"s", "c"}),
KEYS({"s", "c", "t"}),
KEYS({"mx", "down", "jumpHeld", "gun", "atk", "jump", "dodge", "q", "e", "r", "use", "heal", "bomb", "swap", "tag"}),
KEYS({"s", "t"}),
KEYS({"name", "t"}),
KEYS({"t", "f"}),
KEYS({"g", "t"}),
KEYS({"tagIn", "snare", "flood", "floodWarn", "drain", "heelWarn", "crackWarn", "relay", "potWarn", "classOn", "classSafe", "classLost", "callWind", "serve", "hangWarn", "pairDown", "drill", "lull", "bell", "palSave", "palHurt", "habit", "ate", "grub", "goal", "goalBad", "crack", "grave", "aid", "note", "room", "wound", "ambush", "clear", "secret", "saved", "wind2", "steps", "chaser", "worn", "deny", "mastery", "sklv", "dex", "alert", "ult", "hit", "hurt", "order", "broken", "wire", "armory", "boss", "dusk", "night", "swap", "tired", "bossDown", "gear", "full", "dry", "sealed", "over"}),
KEYS({"a", "b", "bad"}),
KEYS({"a", "b"}),
KEYS({"f"}),
KEYS({"g"}),
KEYS({"ic"}),
KEYS({"esc"}),
KEYS({"solid", "kit", "esc"}),
KEYS({"k", "d"}),
KEYS({"off", "sub"}),
KEYS({"atk", "dodge", "jump", "q", "e", "r", "bomb", "gun", "heal", "use", "tag"}),
KEYS({"atk", "dodge", "jump", "q", "e", "r", "bomb", "gun", "heal", "use", "tag", "stick"}),
KEYS({"pad", "hud", "pa", "ac", "pn", "mv", "cam", "shake", "vib", "num", "mus", "sfx", "keys"}),
KEYS({"a", "x", "y", "s"}),
KEYS({"x", "y", "r", "off"}),
KEYS({"n", "a", "b"}),
KEYS({"stat", "map", "top", "streak", "note", "offer", "bar"}),
KEYS({"x", "y", "bx", "by", "s"}),
KEYS({"a", "x", "y", "s", "off"}),
KEYS({"space", "w", "up", "j", "z", "k", "x", "lshift", "l", "c", "u", "1", "i", "2", "o", "3", "e", "q", "f", "r", "g", "b", "tab", "t", "m", "left", "a", "right", "d", "down", "s"}),
KEYS({"space", "lshift", "rshift", "lctrl", "rctrl", "lalt", "left", "right", "up", "down", "tab", "return", "backspace"}),
KEYS({"k", "x", "y", "r", "dir"}),
KEYS({"ic", "cd", "c"}),
KEYS({"ic", "n", "off", "c"}),
KEYS({"ic", "face", "hp", "off", "cd", "c"}),
KEYS({"ic", "c"}),
KEYS({"t", "c"}),
KEYS({"k", "x", "y", "r"}),
KEYS({"ed"}),
KEYS({"ic", "tc", "dot"}),
KEYS({"tc", "c", "ed"}),
KEYS({"w"}),
KEYS({"solid", "key"}),
KEYS({"k", "g", "px", "py", "fold"}),
KEYS({"k", "t", "x", "y", "w", "h", "s", "off", "n"}),
KEYS({"atk", "dodge", "jump", "heal", "bomb", "gun", "q", "e", "r"}),
KEYS({"id", "pan", "ox", "oy"}),
KEYS({"id", "q", "ox", "oy"}),
KEYS({"edit", "esc", "grab", "drag", "drop"}),
KEYS({"id", "x", "y", "mv"}),
KEYS({"id", "x", "y", "kx", "ky", "fix"}),
KEYS({"id", "x", "y", "kx", "ky"}),
KEYS({"id", "x", "y", "mv", "q", "v0"}),
KEYS({"run", "P", "S", "modal", "scene", "hits", "regs", "tab", "inp", "E", "D", "W", "H", "scr", "go", "home", "win", "result", "growth", "kit", "pause", "crate", "orders", "event", "setTab", "train", "techM", "warmM", "tr", "endT", "setTk", "pickM", "diffM", "benchV", "setSub", "setGs", "setCat", "setP", "closeM", "radio", "title", "settings", "prolog", "spotM", "setPick", "setWay", "setSide", "northM", "win2", "after", "againM", "room", "scroll", "editor", "keysM", "preset", "CFG", "padAt", "grpAt", "saveCfg", "touch"}),
KEYS({"init", "resize", "frame", "game", "ui", "down", "move", "up", "wheel", "key", "blur", "quit", "back", "dbg"})
}
_M.drawTitle = function()
local l, y
_M.pic(("keyall" .. S(_M.W)), 0, 0, _M.W, _M.H, function(c)
return _M.V.key(c, "all", _M.clock)
end, true)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
_M.R(0, 0, (_M.W * (0.42 - (i * 0.02))), _M.H, "rgba(18,14,34,.13)")
end
i = i + 1
end
end
_M.tx("멸망", 22, 22, 60, "#fff", "left", "#c51f1a")
_M.tx("41일째", 22, 88, 36, "#ffcf4a", "left", "#3a1420")
_M.pa("도시가 멈춘 지 41일.\n송신탑에서 살아 있다고 말하자.", 24, 134, 260, 12, "#fff", "left")
do
local _t1 = _M.S_.last
if T(_t1) then
_t1 = _M.S_.slots[_M.S_.last]
end
l = _t1
end
y = 186
if T(l) then
_M.btn("이어서 하기", 20, y, 220, 44, function()
_M.sel = _M.S_.last
_M.cont()
end, OBJ({c = _M.CORAL, sz = 15, sub = (S(_M.D.CHARS[l.char].name) .. " · Lv " .. S(l.lv) .. " · " .. S((l.day + 40)) .. "일째")}, _K[1]))
y = (y + 50)
end
do
local _t3 = (T(l) and "사람 고르기" or "시작하기")
local _t4 = y
local _t2
if T(l) then
_t2 = nil
else
_t2 = _M.CORAL
end
_M.btn(_t3, 20, _t4, 220, 38, function()
_M.pick = true
_M.A.play("ui")
end, OBJ({c = _t2, sz = 15}, _K[2]))
end
y = (y + 44)
_M.btn("지금까지의 이야기", 20, y, 220, 30, function()
return _M.prolog(_M.sel, _M.closeM)
end)
_M.btn("화면·조작", (_M.W - 176), 8, 80, 26, function()
return _M.settings(_M.closeM)
end)
_M.btn((T(_M.A.mute) and "소리 켜기" or "소리 끄기"), (_M.W - 90), 8, 80, 26, function()
_M.A.toggle()
root.STORE.wr("mute", (T(_M.A.mute) and "1" or "0"))
end)
_M.tx(_M.D.CHARS.hajun.name, (_M.W * 0.54), (_M.H - 16), 12, "#fff", "center", _M.INK)
_M.tx(_M.D.CHARS.taesik.name, (_M.W * 0.72), (_M.H - 16), 12, "#fff", "center", _M.INK)
_M.tx(_M.D.CHARS.soyul.name, (_M.W * 0.88), (_M.H - 16), 12, "#fff", "center", _M.INK)
end
_M.drawPick = function()
local g, w_, x, c, s, start
_M.R(0, 0, _M.W, _M.H, "#0d0a14")
_M.tx("누구로 살아남을까", (_M.W / 2), 5, 24, _M.FG, "center", "#c51f1a")
_M.btn("뒤로", 8, 6, 54, 24, function()
_M.pick = false
end)
g = 8
w_ = Mfloor(((_M.W - (g * 4)) / 3))
x = g
do
local _t5 = Object_keys(_M.D.CHARS)
for _t6 = 0, _t5.n - 1 do
local k = _t5[_t6]
do
local C, on, p, cl, y, bw
C = _M.D.CHARS[k]
on = (k == _M.sel)
p = _M.S_.slots[k]
cl = _M.CC[k]
do
local _t8 = x
local _t9 = w_
local _t10 = (on and "#221b2e" or "#14101b")
local _t7
if on then
_t7 = cl
else
_t7 = "#3a3248"
end
_M.box(_t8, 36, _t9, 270, _t10, _t7)
end
_M.pic((("card" .. S(k)) .. S(w_)), (x + 2), 38, (w_ - 4), 150, function(c)
return _M.V.card(c, k, _M.clock, on)
end, true)
if on then
_M.R((x + 2), 34, (w_ - 4), 2, cl)
end
_M.tx(C.name, (x + 8), 42, 24, "#fff", "left", _M.INK)
_M.tx((S(C.job) .. " · " .. S(C.age) .. "세"), (x + 9), 70, 12, "#fff", "left", _M.INK)
_M.tx(C.style, (x + (w_ / 2)), 171, 12, "#fff", "center", _M.INK)
y = 192
bw = ((w_ - 20) / 2)
forEach(_M.BARN, function(n, i)
local X, Y
X = ((x + 8) + (MOD(i, 2) * (bw + 4)))
Y = (y + (Mfloor((i / 2)) * 14))
_M.tx(n, X, Y, 10, _M.DIM)
do
local j
j = 0
while true do
if not LT(j, 5) then break end
do
do
local _t12 = ((X + 24) + (j * 9))
local _t13 = (Y + 2)
local _t11
if LT(j, C.bars[i]) then
_t11 = cl
else
_t11 = "#3a3248"
end
_M.R(_t12, _t13, 7, 7, _t11)
end
end
j = j + 1
end
end
end)
y = (y + 31)
y = _M.pa(C.why, (x + 8), y, (w_ - 16), 12, (on and _M.FG or "#b8aec0"))
_M.tx((S(C.go) .. " 길을 나선다"), (x + 8), (y + 1), 10, cl)
_M.tx((T(p) and ("Lv " .. S(p.lv) .. " · " .. S((p.day + 40)) .. "일째") or (S(_M.D.CLASS[C.spec].name) .. " 전문")), ((x + w_) - 8), 291, 10, (T(p) and _M.MINT or _M.DIM), "right")
_M.hit(x, 36, w_, 270, function()
_M.sel = k
_M.A.play("ui")
end)
x = (x + (w_ + g))
end
end
end
c = _M.D.CHARS[_M.sel]
s = _M.load()
start = function()
_M.P = _M.E.startSlot(_M.S_, _M.sel)
_M.run = nil
_M.save()
_M.tab = "go"
_M.wayN = nil
_M.P.intro = true
_M.pick = false
_M.diffM(function()
return _M.prolog(_M.sel, function()
return _M.warmM(function()
_M.home()
end)
end)
end)
end
if T(s) then
_M.btn((S(c.name) .. "의 기록 이어서 하기"), ((_M.W / 2) - 200), 314, 250, 38, function()
_M.pick = false
_M.cont()
end, OBJ({c = _M.CORAL, sz = 15}, _K[2]))
_M.btn("처음부터", ((_M.W / 2) + 58), 314, 142, 38, function()
return _M.ask("처음부터 다시 할까?", (S(c.name) .. "의 기록만 지워진다. 다른 사람은 그대로다."), "지우고 다시", start)
end)
else
_M.btn((S(c.name) .. ((_M.sel == "soyul") and "로" or "으로") .. " 시작"), ((_M.W / 2) - 150), 314, 300, 38, start, OBJ({c = _M.CORAL, sz = 15}, _K[2]))
end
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
forEach(_M.TABS, function(_t14, j)
local k, n, i
k = _t14[0]
n = _t14[1]
i = _t14[2]
local y, on
y = (3 + (j * 89))
on = (_M.tab == k)
if on then
_M.R(0, y, 70, 87, _M.PAN2)
_M.R(0, y, 3, 87, _M.CORAL)
end
do
local _t16 = i
local _t17 = (y + 16)
local _t15
if on then
_t15 = _M.CORAL
else
_t15 = "#8f8499"
end
_M.ic(_t16, 19, _t17, 32, _t15)
end
_M.tx(n, 35, (y + 55), 15, (on and "#fff" or "#8f8499"), "center")
if T(_M.dots[k]) then
_M.box(54, (y + 12), 8, 8, _M.CORAL)
end
_M.hit(0, y, 70, 88, function()
_M.goTab(k)
_M.A.play("ui")
end)
end)
_M.tx((S((_M.P.day + 40)) .. "일째 은신처"), _M.CX(), 5, 15, "#fff", "left", "#c51f1a")
do
local _t19 = (T(_M.P.cyc) and (S((_M.P.cyc + 1)) .. "회차 · ") or "")
local _t20 = _M.D.CHARS[_M.P.char].name
local _t21 = _M.P.lv
local _t18
if TN(LEN(_M.P.jobs)) then
_t18 = _M.D.JOBS[_M.P.jobs[(LEN(_M.P.jobs) - 1)]].name
else
_t18 = _M.D.CHARS[_M.P.char].role
end
_M.tx((_t19 .. S(_t20) .. " · Lv " .. S(_t21) .. " " .. S(_t18) .. (T(_M.P.dish) and (" · " .. S(_M.D.DISH[_M.P.dish].name)) or "")), (_M.CX() + 104), 8, 12, "#ffe9d2", "left", _M.INK)
end
do
local X
X = (_M.W - 152)
forEach(ARR({[0] = ARR({[0] = "포만", _M.P.sat, ("#ffb84a")}, 3), (ARR({[0] = "수분", _M.P.hyd, ("#6fb6ff")}, 3))}, 2), function(q, i)
local a, lo
a = (X + (i * 74))
lo = LT(q[1], 30)
_M.tx(q[0], a, 8, 10, ((lo and (Msin((_M.clock * 6)) > 0)) and "#ff8f7a" or "#ffe9d2"), "left", _M.INK)
_M.box((a + 22), 8, 46, 9, "#0a0710")
_M.R((a + 24), 10, (42 * Mmin(1, (q[1] / 100))), 5, (lo and "#ff5a48" or q[2]))
_M.hit(a, 2, 72, 20, function()
_M.goTab("cook")
_M.A.play("ui")
end)
end)
end
x = _M.CX()
it = concat(map(Object_entries(_M.D.MATS), function(_t22)
local k, m
k = _t22[0]
m = _t22[1]
return ARR({[0] = _M.D.MICON[k], m.color, (OR(_M.P.mats[k], 0))}, 3)
end), ARR({[0] = ARR({[0] = _M.ICON.heart, "#ff6a62", (_M.P.items.bandage)}, 3), (ARR({[0] = _M.ICON.bomb, "#ffb052", (_M.P.items.molotov)}, 3))}, 2))
_M.box(x, 24, _M.CW(), 18, "rgba(18,14,26,.94)")
st = (_M.CW() / LEN(it))
forEach(it, function(_t23, j)
local i, c, n
i = _t23[0]
c = _t23[1]
n = _t23[2]
_M.ic(i, ((x + 5) + (j * st)), 26, 14, c)
_M.tx(S(n), ((x + 22) + (j * st)), 28, 12, _M.FG)
end)
do
local _t26 = ("t" .. S(_M.tab))
local _t25
if (_M.tab == "camp") then
_t25 = _M.view
else
local _t24
if (_M.tab == "tree") then
_t24 = _M.gview
else
_t24 = ""
end
_t25 = _t24
end
_M.region((_t26 .. S(_t25)), _M.CX(), 47, _M.CW(), (_M.H - 49), function(y)
return _M.PANE[_M.tab](_M.CX(), y, (_M.CW() - 6))
end)
end
end
_M.grow = function(x, y, w_, free)
local d, sp, cl
d = OBJ({sk = (LEN(_M.E.twPend(_M.P)) > 0), fd = _M.canUp()}, _K[3])
forEach(ARR({[0] = ARR({[0] = "sk", ("스킬")}, 2), ARR({[0] = "fd", ("분야")}, 2), (ARR({[0] = "ms", ("숙련")}, 2))}, 3), function(_t27, i)
local k, n
k = _t27[0]
n = _t27[1]
return _M.btn(n, (x + ((i * w_) / 3)), y, ((w_ / 3) - 4), 24, function()
_M.sub = k
_M.A.play("ui")
end, OBJ({c = ((_M.sub == k) and _M.PAPER or nil), dot = d[k]}, _K[4]))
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
local _t29 = S(lv)
local _t30 = (x + 14)
local _t31 = (Y + 5)
local _t28
if on then
_t28 = c
else
_t28 = "#6d6379"
end
_M.tx(_t29, _t30, _t31, 12, _t28, "center")
end
forEach(o, function(v, j)
local X, s, tc
X = ((x + 26) + (j * bw))
s = (set_[t] == v)
do
local _t35 = X
local _t36 = Y
local _t37 = (bw - 4)
local _t32
if s then
_t32 = c
else
_t32 = nil
end
local _t34 = _t32
local _t33
if (on and (not T(set_[t]))) then
_t33 = c
else
_t33 = ((_M.seeT[id] == (t + v)) and "#fff" or nil)
end
_M.btn("", _t35, _t36, _t37, 22, function()
_M.seeT[id] = (t + v)
if T(_M.E.twSet(_M.P, id, t, v)) then
_M.A.play("level")
_M.save()
else
_M.A.play("ui")
end
end, OBJ({c = _t34, ed = _t33}, _K[5]))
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
_M.fd = (OBJ({gun = "aim", blade = "sword", blunt = "might"}, _K[6]))[_M.D.CHARS[_M.P.char].spec]
end
f = _M.D.FIELDS[_M.fd]
if ((not T(_M.nd)) or (_M.D.NODE[_M.nd].f ~= _M.fd)) then
_M.nd = f.nodes[0].id
end
fs = Object_entries(_M.D.FIELDS)
bw = (w_ / LEN(fs))
forEach(fs, function(_t38, i)
local k, q
k = _t38[0]
q = _t38[1]
local X, on, n
X = (x + (i * bw))
on = (k == _M.fd)
n = _M.E.treeUsed(_M.P, k)
do
local _t41 = X
local _t42 = y
local _t43 = (bw - 3)
local _t39
if on then
_t39 = _M.mix(q.color, _M.INK, 0.65)
else
_t39 = _M.PAN
end
local _t44 = _t39
local _t40
if on then
_t40 = q.color
else
_t40 = "#2a2433"
end
_M.box(_t41, _t42, _t43, 36, _t44, _t40)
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
forEach(_M.LK, function(_t45)
local a, b
a = _t45[0]
b = _t45[1]
local on
do
local _t46 = _M.P.tree[f.nodes[a].id]
if T(_t46) then
_t46 = _M.P.tree[f.nodes[b].id]
end
on = _t46
end
do
local _t47
if T(on) then
_t47 = f.color
else
_t47 = "#453a5c"
end
_M.u.strokeStyle = _t47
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
local _t48 = m.open
if T(_t48) then
_t48 = (not full)
end
local _t49 = _t48
if T(_t49) then
_t49 = LE(m.cost, pts)
end
can = _t49
end
do
local _t50
if (T(m.rank) or T(can)) then
_t50 = f.color
else
_t50 = "#574a70"
end
c = _t50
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
local _t52 = (r - 2)
local _t51
if T(m.rank) then
_t51 = _M.mix(f.color, _M.INK, 0.5)
else
_t51 = "#17121f"
end
poly(_t52, _t51)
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
end, OBJ({c = _M.CORAL, off = (not ((T(n.open) and (not full)) and LE(n.cost, pts)))}, _K[7]))
y = (y + 60)
if T(free) then
_M.btn("모두 되돌리기", x, y, 110, 22, function()
_M.E.treeReset(_M.P)
_M.A.play("swing", OBJ({c = 1}, _K[8]))
_M.save()
end, OBJ({off = (not TN(LEN(Object_keys(_M.P.tree))))}, _K[9]))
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
local _t53, _t54 = ITER(cl), 0
while _t54 < _t53.n do
local c
c = _t53[_t54]
_t54 = _t54 + 1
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
local _t56 = ("피해 +" .. S(_M.pc(((q.lv - 1) * _M.D.MASTER.dmg))) .. ((c == sp) and (" · 전문가: 숙련 " .. S(_M.D.MASTER.spec) .. "배, 피해 +" .. S(_M.pc(_M.D.MASTER.specDmg))) or ""))
local _t57 = (x + 186)
local _t58 = (y + 10)
local _t55
if (c == sp) then
_t55 = C.color
else
_t55 = _M.DIM
end
_M.tx(_t56, _t57, _t58, 10, _t55)
end
_M.tx(C.list, (x + 186), (y + 23), 10, _M.DIM)
forEach(C.perks, function(k, i)
local on
on = LE(k.lv, q.lv)
do
local _t60 = S(k.lv)
local _t61 = (x + 20)
local _t62 = ((y + 43) + (i * 14))
local _t59
if on then
_t59 = C.color
else
_t59 = "#6d6379"
end
_M.tx(_t60, _t61, _t62, 10, _t59, "center")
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
local _t64 = _M.cat
local _t63 = find(ks, function(k)
return _M.seen(_M.cat, k)
end)
if not T(_t63) then
_t63 = ks[0]
end
_M.pk = OBJ({c = _t64, k = _t63}, _K[10])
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
end, OBJ({c = _M.CORAL, off = (not TN(LEN(rd)))}, _K[7]))
else
_M.tx("보상을 모두 받았다", (x + 90), (y + 14), 12, _M.MINT)
end
y = (y + 45)
cs = Object_entries(_M.D.DEX)
bw = (w_ / LEN(cs))
forEach(cs, function(_t65, i)
local k, c
k = _t65[0]
c = _t65[1]
local a, b
a = 0
b = 0
do
local _t66, _t67 = ITER(keys(c)), 0
while _t67 < _t66.n do
local q
q = _t66[_t67]
_t67 = _t67 + 1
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
end, OBJ({c = ((k == _M.cat) and _M.PAPER or nil), sub = (S(a) .. "/" .. S(b)), stc = ((k == _M.cat) and "#5a4a5c" or _M.DIM)}, _K[11]))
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
local _t68
if T(n) then
_t68 = o.name
else
_t68 = "아직 모른다"
end
nm = _t68
end
if (not T(n)) then
t = ((_M.cat == "skill") and "이 스킬을 가진 직업을 골라 쓰면 적힌다" or (((_M.cat == "foe") or (_M.cat == "boss")) and "만나서 쓰러뜨리면 적힌다" or ((_M.cat == "secret") and "벽의 금 간 곳을 부수면 찾을 수 있다" or "손에 넣으면 적힌다")))
else
do
local _t69 = _M.D.LORE[k]
if not T(_t69) then
_t69 = o.desc
end
t = OR(_t69, "")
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
local _t71 = X
local _t72 = Y
local _t73 = (gw - 4)
local _t70
if on then
_t70 = _M.PAN2
else
_t70 = _M.PAN
end
_M.box(_t71, _t72, _t73, 88, _t70, (on and "#fff" or "#2a2433"))
end
_M.dpic(_M.cat, k, ((X + ((gw - 4) / 2)) - 29), (Y + 3), 58)
do
local _t74
if T(ok) then
_t74 = C.of(k).name
else
_t74 = "???"
end
nm = _t74
end
_M.tx((LT((gw - 8), _M.tw(nm, 10)) and (S(slice(nm, 0, 6)) .. "…") or nm), (X + ((gw - 4) / 2)), (Y + 62), 10, (T(ok) and _M.FG or "#6d6379"), "center")
_M.stars(((X + ((gw - 4) / 2)) - (LEN(C.tiers) * 5)), (Y + 76), _M.E.dexStar(_M.P, _M.cat, k), LEN(C.tiers))
_M.hit(X, Y, (gw - 4), 88, function()
_M.pk = OBJ({c = _M.cat, k = k}, _K[10])
_M.scr.ttreedex.v = 0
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
end), OBJ({off = LE(_M.P.rerolls, 0)}, _K[9]))
end, OBJ({pick = 1}, _K[12]))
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
_M.V.event(OBJ({t = "level"}, _K[13]))
end
_M.evoSay = nil
end
_M.D = root.GD
_M.E = root.GE
_M.V = root.GV
_M.A = root.GA
_M.ICON = OBJ({home = "M23 4L43 21h-6v20H27V29h-8v12H9V21H3z", bowl = "M4 21h38c0 11-6 17-11 20H15C10 38 4 32 4 21zM13 5h4v11h-4zM21 3h4v13h-4zM29 5h4v11h-4z", fist = "M8 20h22v12a6 6 0 0 1-6 6H14a6 6 0 0 1-6-6zM10 10h5v9h-5zM17 8h5v11h-5zM24 10h5v9h-5z", swift = "M6 14h22l-6-7h9l11 12-11 12h-9l6-7H6z", eye = "M3 23C12 9 34 9 43 23 34 37 12 37 3 23zm20-8a8 8 0 1 0 0 16 8 8 0 0 0 0-16z", skull = "M23 5c11 0 17 7 17 16 0 6-3 9-7 11v7H13v-7c-4-2-7-5-7-11C6 12 12 5 23 5zM15 18a5 5 0 1 0 .1 0zM31 18a5 5 0 1 0 .1 0z", heart = "M23 41S5 29 5 17C5 6 19 4 23 14 27 4 41 6 41 17c0 12-18 24-18 24z", shield = "M23 4l16 6v12c0 11-8 17-16 20C15 39 7 33 7 22V10z", boot = "M12 5h13v19l15 7v8H8V31z", lung = "M21 6h4v12c4-6 14-2 15 14 0 8-14 8-15 0v-6h-4v6c-1 8-15 8-15 0C7 16 17 12 21 18z", box = "M5 15l18-9 18 9v17l-18 9-18-9zm18 8l14-7-14-7-14 7z", clover = "M23 22c-14 6-18-12-6-12C15-1 31-1 29 10c12 0 8 18-6 12 0 8 2 13 6 17h-6c-3-4-4-9-4-13z", bag = "M10 17a13 13 0 0 1 26 0v23H10zm6 9h14v9H16zM18 5h10v5H18z", drop = "M23 4c9 13 13 19 13 25a13 13 0 0 1-26 0C10 23 14 17 23 4z", moon = "M29 5A19 19 0 1 0 41 31 16 16 0 0 1 29 5z", swap = "M6 13h22V6l13 12-13 11v-8H6zM40 40H18v5L6 35l12-9v7h22z", fire = "M24 3c2 10 14 14 14 26a15 15 0 0 1-30 0c0-7 4-11 7-14 0 5 2 7 4 8 2-7-1-13 5-20z", bolt = "M27 3L8 26h12l-3 17 21-25H25z", bomb = "M20 14a14 14 0 1 0 .1 0zM27 14l6-7 5 1-1 4-5 5z", gun = "M4 12h36v9H26l-2 6h-7l-3 13H5l4-19H4z", clock = "M23 4a19 19 0 1 0 .1 0zM21 11h4v12l8 5-2 4-10-7z", phantomist = "M23 4c10 0 15 8 15 17v21l-6-5-5 5-4-5-4 5-5-5-6 5V21C8 12 13 4 23 4zM16 18a4 4 0 1 0 .1 0zM30 18a4 4 0 1 0 .1 0z", racer = "M4 12h14v5H4zM1 21h13v5H1zM4 30h14v5H4zM21 6l21 17-21 17V29h-3V17h3z", tinker = "M20 3h6l1 6 5 2 5-4 4 4-4 5 2 5 5 1v6l-5 1-2 5 4 5-4 4-5-4-5 2-1 4h-6l-1-4-5-2-5 4-4-4 4-5-2-5-5-1v-6l5-1 2-5-4-5 4-4 5 4 5-2zM23 17a8 8 0 1 0 .1 0z", dealer = "M5 5h18l19 19-17 17L5 23zM13 9a4 4 0 1 0 .1 0z", surgeon = "M5 41l21-21 6 6-15 15zM28 17L39 4c5 7 3 14-5 19z", savior = "M18 15h10v9h9v10h-9v9H18v-9H9V24h9zM23 1c8 0 14 2 14 5s-6 5-14 5S9 9 9 6s6-5 14-5zm0 3c-6 0-10 1-10 2s4 2 10 2 10-1 10-2-4-2-10-2z", plaguedoc = "M12 6c12-4 22 2 23 13l9 19c-12-1-18-5-22-10-8 2-14-3-14-10 0-5 1-9 4-12zM20 12a5 5 0 1 0 .1 0z", immune = "M23 3l17 6v13c0 11-8 17-17 21C14 39 6 33 6 22V9zM20 12v8h-8v6h8v8h6v-8h8v-6h-8v-8z", castle = "M5 7h7v6h6V7h10v6h6V7h7v35H28V31a5 5 0 0 0-10 0v11H5z", jailer = "M13 20v-6a10 10 0 0 1 20 0v6h5v23H8V20zm5 0h10v-6a5 5 0 0 0-10 0zM23 27a4 4 0 1 0 .1 0z", razer = "M4 42V20l9-7v9l9-6v9l8-5v22zM33 4l9 7-9 12-7-5zM34 28h8v14h-8z", pyro = "M14 4c6 5 4 9 8 12 3-3 2-7 1-10 9 6 17 14 17 24a17 14 0 0 1-34 0c0-8 5-12 8-17zM23 26c-5 5-6 8-6 11a6 6 0 0 0 12 0c0-3-2-7-6-11z", arc = "M6 34C8 14 26 4 42 8 28 12 18 20 16 38z"}, _K[14])
_M.KCOL = OBJ({fist = "#ff5a3c", swift = "#5fe0ff", eye = "#ffd23f", skull = "#ff4d6d", heart = "#6df2a0", shield = "#8fb8ff", boot = "#5fe0ff", lung = "#8ff0d8", box = "#ffb45a", clover = "#7df06a", bag = "#ffb45a", drop = "#ff6a7d", moon = "#b79aff", swap = "#5cffdc", fire = "#ff8a2e", bolt = "#7fe4ff", bomb = "#ff7a3a", gun = "#ffd98a", clock = "#c6b3ff", arc = "#ffd23f"}, _K[15])
_M.SIC = OBJ({rush = "swift", patch = "heart", smash = "arc"}, _K[16])
do
local _t75 = Object_keys(_M.D.JOBS)
for _t76 = 0, _t75.n - 1 do
local j = _t75[_t76]
do
do
local _t77 = (OBJ({runner = "moon", scav = "bag", medic = "drop", toxic = "drop", guard = "shield", blaster = "bomb"}, _K[17]))[j]
if not T(_t77) then
_t77 = j
end
_M.SIC[_M.D.JOBS[j].skill] = _t77
end
end
end
end
Object_assign(_M.SIC, OBJ({fanfire = "gun", pillars = "arc", wisps = "fire", snipe = "eye", bullethell = "swift", sanct = "shield", judgment = "skull", toss = "fist", guardian = "moon"}, _K[18]))
_M.GIC = OBJ({head = "M5 28C5 12 13 6 23 6s18 6 18 22h3v6H2v-6zM20 8h6v18h-6z", armor = "M12 5l6 4h10l6-4 8 7-5 9-3-2v23H12V19l-3 2-5-9zM21 13v27h4V13z", hands = "M13 22V9c0-4 5-4 5 0v9V5c0-4 5-4 5 0v13V7c0-4 5-4 5 0v13-8c0-4 5-4 5 0v18c0 8-4 13-10 13-7 0-10-3-13-9L5 25c-2-4 3-6 5-3z", legs = "M10 4h26l3 38H27l-4-22-4 22H7z", feet = "M10 5h13v18l15 7c4 2 5 5 5 9H10z", charm = "M12 4l11 16L34 4h6L26 24a10 10 0 1 1-6 0L6 4zM23 28a5 5 0 1 0 .1 0z", melee = "M38 4l4 4-20 24 4 4-3 3-5-4-7 8-5-5 8-7-4-5 3-3 4 4z", gun = "M4 12h36v9H26l-2 6h-7l-3 13H5l4-19H4z"}, _K[19])
_M.PARTS = ARR({[0] = "M23 44V22M23 22l-9-17M23 22l9-17M10 8c4-5 22-5 26 0", "M13 12h20v28H13zM19 7h8v5h-8zM18 26h10M23 21v10", "M14 40V18a9 12 0 0 1 18 0v22zM18 40v5M28 40v5M19 30l4-9 4 9", "M6 23h9l16-13v26L15 23M36 14c5 5 5 13 0 18", ("M9 8h28v32H9zM14 16h18M14 23h12M14 30h15")}, 5)
_M.STN = OBJ({spd = "이동", sneak = "기습", crit = "치명타", luck = "행운", bag = "가방", search = "수색", hpPct = "체력", leech = "처치 회복", aspd = "공격 속도", cdr = "재사용 감소", atk = "공격력", armor = "피해 감소", boom = "폭발", cdmg = "치명 피해", shock = "감전", gun = "총 피해", reach = "사거리", burn = "발화", skl = "스킬 피해"}, _K[20])
_M.BIC = OBJ({tag = "M4 14h22V6l14 12-14 12v-8H4zM42 30H20v-8L6 34l14 11v-7h22z", atk = "M38 4l4 4-20 24 4 4-3 3-5-4-7 8-5-5 8-7-4-5 3-3 4 4z", jump = "M23 5l16 17H29v8H17v-8H7zM9 35h28v6H9z", dodge = "M5 12h16l-5-6h9l11 11-11 11h-9l5-6H5zM5 32h23v6H5z", heal = "M18 6h10v12h12v10H28v12H18V28H6V18h12z", bomb = "M20 4h7v9l5 7v21H14V20l6-7zM18 26v9h10v-9z", gun = "M4 12h36v9H26l-2 6h-7l-3 13H5l4-19H4z"}, _K[21])
_M.JIC = OBJ({runner = "moon", scav = "bag", medic = "heart", toxic = "drop", guard = "shield", blaster = "bomb", gunner = "gun", oath = "arc", goblin = "fire", sniper = "eye", tempest = "swift", paladin = "shield", judge = "skull", wrestler = "fist", shaman = "moon"}, _K[22])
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
_M.TR = nil
_M.tk = "combo"
_M.save = function()
if ((not T(_M.P)) or T(_M.TR)) then
do return end
end
do
local _t78
if (T(_M.run) and (not T(_M.run.over))) then
_t78 = _M.run:sack()
else
_t78 = nil
end
_M.P.away = _t78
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
local _t79 = c
if not T(_t79) then
_t79 = _M.FG
end
_M.u.fillStyle = _t79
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
local _t80, _t81 = ITER(split(s, "\n")), 0
while _t81 < _t80.n do
local para
para = _t80[_t81]
_t81 = _t81 + 1
do
local ln
ln = ""
do
local _t82, _t83 = ITER(split(para, " ")), 0
while _t83 < _t82.n do
local wd
wd = _t82[_t83]
_t83 = _t83 + 1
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
local _t84, _t85 = ITER(split(wd, "")), 0
while _t85 < _t84.n do
local ch
ch = _t84[_t85]
_t85 = _t85 + 1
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
local _t86, _t87 = ITER(_M.wrap(s, w_, OR(sz, 12))), 0
while _t87 < _t86.n do
local l
l = _t86[_t87]
_t87 = _t87 + 1
do
do
local _t89 = l
local _t88
if (al == "center") then
_t88 = (x + (w_ / 2))
else
_t88 = x
end
_M.tx(_t89, _t88, y, sz, c, al)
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
_M.mxC = OBJ({}, nil)
_M.mix = function(a, b, k)
local id
id = ((a + b) + k)
do
local _t91 = _M.mxC[id]
if not T(_t91) then
_M.mxC[id] = _M.mix0(a, b, k)
local _t90 = _M.mxC[id]
_t91 = _t90
end
return _t91
end
end
_M.mix0 = function(a, b, k)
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
local _t92 = c
if not T(_t92) then
_t92 = _M.FG
end
z.fillStyle = _t92
end
do
local _t93 = _M.ICON[k]
if not T(_t93) then
_t93 = _M.GIC[k]
end
local _t94 = _t93
if not T(_t94) then
_t94 = _M.BIC[k]
end
local _t95 = _t94
if not T(_t95) then
_t95 = k
end
fill(z, NewPath2D(_t95))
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
q.du = _M.V.DU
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
push(_M.hits, OBJ({x = x, y = y0, w = w_, h = h, fn = fn, id = id, c = _M.clip}, _K[23]))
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
local _t96 = _M.press
if T(_t96) then
_t96 = (not T(_M.press.mv))
end
local _t97 = _t96
if T(_t97) then
_t97 = _M.inside(OBJ({x = x, y = (y + _M.offy), w = w_, h = h, c = _M.clip}, _K[24]), _M.press.x, _M.press.y)
end
return _t97
end
_M.btn = function(s, x, y, w_, h, fn, o)
local off, d, c, tc, sz, n, th, ty
do
local _t98 = o
if not T(_t98) then
_t98 = OBJ({}, nil)
end
o = _t98
end
off = o.off
d = ((not T(off)) and _M.down(x, y, w_, h))
do
local _t100
if T(off) then
_t100 = "#2a2433"
else
local _t99 = o.c
if not T(_t99) then
_t99 = _M.PAN2
end
_t100 = _t99
end
c = _t100
end
do
local _t102
if T(off) then
_t102 = "#6f667b"
else
local _t101 = o.tc
if not T(_t101) then
_t101 = (((((o.c == _M.CORAL) or (o.c == _M.MINT)) or (o.c == _M.GOLD)) or (o.c == _M.PAPER)) and _M.INK or _M.FG)
end
_t102 = _t101
end
tc = _t102
end
if (not T(d)) then
_M.box(x, (y + 2), w_, h, "#050308")
end
do
local _t106 = x
local _t107 = (y + (T(d) and 2 or 0))
local _t108 = w_
local _t109 = h
local _t110 = c
local _t105 = o.ed
if not T(_t105) then
local _t104
if T(off) then
_t104 = "#2a2433"
else
local _t103
if T(o.c) then
_t103 = c
else
_t103 = "#4a4058"
end
_t104 = _t103
end
_t105 = _t104
end
_M.box(_t106, _t107, _t108, _t109, _t110, _t105)
end
if ((not T(off)) and (not T(d))) then
_M.R((x + 3), (y + 1), (w_ - 6), 1, "rgba(255,255,255,.28)")
end
sz = OR(o.sz, 12)
n = (T(o.sub) and 2 or 1)
do
local _t111
if LT(1, n) then
_t111 = (_M.LHT(sz) + 12)
else
_t111 = (_M.LHT(sz) - 3)
end
th = _t111
end
ty = ((y + (T(d) and 2 or 0)) + Mround(((h - th) / 2)))
if T(o.ic) then
_M.ic(o.ic, (x + (T(s) and 7 or ((w_ - 20) / 2))), ((y + ((h - 20) / 2)) + (T(d) and 2 or 0)), 20, tc)
end
_M.tx(s, ((x + (w_ / 2)) + ((T(o.ic) and T(s)) and 11 or 0)), ty, sz, tc, "center")
if T(o.sub) then
do
local _t114 = o.sub
local _t115 = (x + (w_ / 2))
local _t116 = (ty + _M.LHT(sz))
local _t113
if T(off) then
_t113 = "#6f667b"
else
local _t112 = o.stc
if not T(_t112) then
_t112 = tc
end
_t113 = _t112
end
_M.tx(_t114, _t115, _t116, 10, _t113, "center")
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
local _t118 = _M.scr[id]
if not T(_t118) then
_M.scr[id] = OBJ({v = 0, max = 0}, _K[25])
local _t117 = _M.scr[id]
_t118 = _t117
end
q = _t118
end
q.v = Mmax(0, Mmin(q.max, q.v))
c0 = _M.clip
o0 = _M.offy
_M.clip = OBJ({x = x, y = y, w = w_, h = h}, _K[26])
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
push(_M.regs, OBJ({x = x, y = y, w = w_, h = h, q = q}, _K[27]))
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
local _t119 = Object_keys(c)
for _t120 = 0, _t119.n - 1 do
local k = _t119[_t120]
repeat
do
if (not T(c[k])) then
do break end
end
_M.ic(_M.D.MICON[k], x, (y - 1), 14, _M.D.MATS[k].color)
do
local _t123 = S(c[k])
local _t124 = (x + 15)
local _t125 = (y + 1)
local _t122
if LE(c[k], OR(_M.P.mats[k], 0)) then
local _t121 = col
if not T(_t121) then
_t121 = _M.FG
end
_t122 = _t121
else
_t122 = "#ff8f7a"
end
_M.tx(_t123, _t124, _t125, 12, _t122)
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
local _t126 = Object_keys(c)
for _t127 = 0, _t126.n - 1 do
local k = _t126[_t127]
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
local _t129 = x
local _t130 = y
local _t131 = w_
local _t132 = h
local _t133 = fn
local _t128
if T(ok) then
_t128 = _M.CORAL
else
_t128 = nil
end
_M.btn("", _t129, _t130, _t131, _t132, _t133, OBJ({c = _t128, off = (not T(ok))}, _K[7]))
end
sw = _M.tw(s, 12)
t = ((sw + 8) + _M.costW(c))
X = (x + Mmax(4, ((w_ - t) / 2)))
d = ((T(ok) and T(_M.down(x, y, w_, h))) and 2 or 0)
_M.tx(s, X, ((y + ((h - 13) / 2)) + d), 12, (T(ok) and _M.INK or "#8a8096"))
X = (X + (sw + 8))
do
local _t134 = Object_keys(c)
for _t135 = 0, _t134.n - 1 do
local k = _t134[_t135]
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
local f
f = _M.E.fitOf(g)
do
return (((TN(LEN(f)) and (S(_M.D.PART[f[0]].pre) .. " ") or "") .. S(_M.D[_M.E.SLOTS[g.slot]][g.base].name)) .. (T(g.u) and (" ‘" .. S(_M.D.UNIQUES[g.u].name) .. "’") or ""))
end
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
local _t137 = d.name
local _t136
if T(d.pct) then
_t136 = _M.pc(a.v)
else
_t136 = a.v
end
return (S(_t137) .. " +" .. S(_t136))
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
local _t138 = _M.D.STAT[k]
if not T(_t138) then
_t138 = k
end
return (S(_t138) .. " +" .. S(((((k == "hp") or (k == "bag")) or (k == "stam")) and Mround(st[k]) or _M.pc(st[k]))))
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
local _t140
if (g.slot == "melee") then
_t140 = _M.D.MELEE[g.base].look
else
local _t139
if (g.slot == "gun") then
_t139 = _M.D.GUN[g.base].look
else
_t139 = nil
end
_t140 = _t139
end
w_ = _t140
end
_M.box(x, y, s, s, "#0d0a14", _M.D.RARITY[g.rar].color)
if T(w_) then
_M.pic(((("w" .. S(w_)) .. S(s)) .. join(_M.E.fitOf(g), "")), (x + 2), (y + 2), (s - 4), (s - 4), function(c)
return _M.V.weaponIcon(c, w_, g.fit)
end)
else
_M.pic((((("g" .. S(g.base)) .. S(MOD(Mabs((g.id * 7)), 3))) .. S(_M.P.char)) .. S(s)), (x + 2), (y + 2), (s - 4), (s - 4), function(c)
return _M.V.gearPic(c, g, _M.P.char)
end)
end
end
_M.josa = function(w_, a, b)
local c
c = (charCodeAt(w_, (LEN(w_) - 1)) - 44032)
do
local _t142 = w_
local _t141
if ((c >= 0) and TN(MOD(c, 28))) then
_t141 = a
else
_t141 = b
end
return (_t142 + _t141)
end
end
_M.open = function(draw, o)
do
local _t144 = OBJ({draw = draw, at = _M.clock}, _K[28])
local _t143 = o
if not T(_t143) then
_t143 = OBJ({}, nil)
end
_M.modal = Object_assign(_t144, _t143)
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
end), OBJ({c = _M.CORAL}, _K[8]))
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
end), OBJ({c = _M.CORAL}, _K[8]))
end)
end
_M.face = function(id, x, y, w_, h, o, key)
return _M.pic(((((("f" .. S(id)) .. S(w_)) .. "x") .. S(h)) .. S(OR(key, ""))), x, y, w_, h, function(c)
local _t146 = c
local _t147 = id
local _t145 = o
if not T(_t145) then
_t145 = OBJ({}, nil)
end
return _M.V.portrait(_t146, _t147, _t145, nil)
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
local _t148, _t149 = ITER(_M.wrap(o.text, 400, 15)), 0
while _t149 < _t148.n do
local l
l = _t148[_t149]
_t149 = _t149 + 1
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
end, OBJ({solid = 1}, _K[29]))
end
_M.title = function()
_M.scene = "title"
_M.pick = false
_M.run = nil
_M.A.ambient(false)
end
_M.pick = false
_M.BARN = ARR({[0] = "속도", "힘", "맷집", ("거리")}, 4)
_M.CC = OBJ({hajun = "#2fe0c0", soyul = "#ff6a62", taesik = "#ffa23a"}, _K[30])
_M.diffM = function(next)
return _M.open(function()
local y
_M.R(0, 0, _M.W, _M.H, "rgba(8,5,13,.95)")
y = _M.head("얼마나 험한 길로 갈까", "나중에 성장 → 나와 설정에서 바꿀 수 있다", 40)
forEach(_M.D.DIFF, function(d, i)
local _t152 = d.name
local _t153 = ((_M.W / 2) - 200)
local _t154 = ((y + 14) + (i * 64))
local _t155 = _M.guard(function()
_M.P.diff = i
_M.A.play("level")
_M.save()
_M.closeM()
next()
end)
local _t151 = d.desc
local _t150
if (_M.P.diff == i) then
_t150 = _M.CORAL
else
_t150 = nil
end
return _M.btn(_t152, _t153, _t154, 400, 56, _t155, OBJ({sub = _t151, sz = 15, c = _t150}, _K[31]))
end)
end, OBJ({solid = 1}, _K[29]))
end
_M.PRO = function(id)
return ARR({[0] = ARR({[0] = "fall", "41일 전, 도시가 멈췄다", ("사람들이 하나둘 감염자로 변했다. 전화도 방송도 끊겼고, 밖으로 나간 이웃은 돌아오지 않았다.")}, 3), ARR({[0] = "radio", "고장 난 무전기에서 소리가 났다", ("지직거리는 잡음 사이로 짧은 신호가 되풀이된다. 북쪽 송신탑이 아직 살아 있다. 누군가 듣고 있을지도 모른다.")}, 3), ARR({[0] = "why", (OBJ({hajun = "서하준, 미배송 1건", soyul = "한소율, 7분", taesik = "마태식, 끊은 다리"}, _K[30]))[id], ((OBJ({hajun = "그날 211건을 배달했다. 딱 하나, 일곱 살 지우의 생일 선물이 트럭에서 사라졌다. 나는 배달을 끝내지 못하면 잠을 못 자는 사람이다.", soyul = "만삭의 신고자에게 7분이면 간다고 했다. 길이 막혔고, 41일이 지났다. 늦었어도 간다. 출동은 도착해야 끝난다.", taesik = "놈들을 막으려고 북쪽 다리를 끊었다. 단추를 누른 건 나다. 밤마다 건너편에서 불빛이 깜박인다. 내가 끊은 길은 내가 다시 낸다."}, _K[30]))[id])}, 3), (ARR({[0] = "tower", "송신탑까지 가는 길", ("무전기 부품 세 개를 모아 송신탑으로 가자. 길은 여러 갈래다. 어디로 갈지, 무엇을 얻고 무엇을 지나칠지는 내가 고른다.")}, 3))}, 4)
end
_M.prolog = function(id, next, i0)
local l, i, at
l = _M.PRO(id)
i = OR(i0, 0)
at = 0
_M.A.play("radio")
_M.open(function(t)
local q, T_, n, c, y
q = l[i]
T_ = (t - at)
_M.pic(("sc" .. S(_M.W)), 0, 0, _M.W, _M.H, function(c)
return _M.V.scene(c, q[0], id, T_)
end, true)
_M.tx(q[1], 26, 262, 24, "#fff", "left", "#c51f1a")
n = Mfloor((T_ * 42))
c = 0
y = 294
do
local _t156, _t157 = ITER(_M.wrap(q[2], (_M.W - 52), 15)), 0
while _t157 < _t156.n do
local s
s = _t156[_t157]
_t157 = _t157 + 1
do
_M.tx(slice(s, 0, Mmax(0, Mmin(LEN(s), (n - c)))), 26, y, 15, _M.FG)
c = (c + LEN(s))
y = (y + 20)
end
end
end
do
local k
k = 0
while true do
if not LT(k, LEN(l)) then break end
do
do
local _t159 = (((_M.W / 2) - 30) + (k * 16))
local _t160 = (_M.H - 9)
local _t158
if (k == i) then
_t158 = _M.CORAL
else
_t158 = (LT(k, i) and "#a99fb2" or "#41384f")
end
_M.R(_t159, _t160, 11, 3, _t158)
end
end
k = k + 1
end
end
if (T_ < 0.35) then
_M.u.globalAlpha = (1 - (T_ / 0.35))
_M.R(0, 0, _M.W, _M.H, "#08050e")
_M.u.globalAlpha = 1
end
_M.hit(0, 0, _M.W, _M.H, function()
if (T_ < 0.3) then
do return end
end
if LT(n, c) then
at = (t - 99)
do return end
end
_M.A.play("ui")
if LT(i, (LEN(l) - 1)) then
i = i + 1
at = t
else
_M.closeM()
next()
end
end)
_M.btn("건너뛰기", (_M.W - 90), 8, 80, 26, function()
_M.closeM()
next()
end)
end, OBJ({solid = 1}, _K[29]))
end
_M.warmM = function(next)
if T(_M.S_.meta.drill) then
do
return next()
end
end
_M.open(function()
local y
_M.R(0, 0, _M.W, _M.H, "rgba(8,5,13,.95)")
y = _M.head("길을 나서기 전에", "띄우기, 내려찍기, 처형 같은 싸움 기술을 하나씩 해 볼 수 있다", 70)
_M.btn("연습하고 시작", ((_M.W / 2) - 170), (y + 16), 340, 56, _M.guard(function()
_M.closeM()
_M.home()
_M.train(_M.TDR[0], false, function()
_M.home()
end)
end), OBJ({c = _M.CORAL, sz = 15, sub = "다치지도 잃지도 않는다. 2분쯤 걸린다"}, _K[1]))
_M.btn("바로 시작", ((_M.W / 2) - 170), (y + 84), 340, 44, _M.guard(function()
_M.closeM()
next()
end), OBJ({sub = "나중에 성장 → 기술에서 할 수 있다", sz = 15}, _K[32]))
end, OBJ({solid = 1}, _K[29]))
end
_M.TDR = filter(map(_M.D.TECH, function(q, i)
local _t161
if T(q.dr) then
_t161 = i
else
_t161 = (-1)
end
return _t161
end), function(i)
return LE(0, i)
end)
_M.KN = function()
return (T(_M.touch) and OBJ({atk = "공격", dodge = "회피", jump = "점프", down = "아래"}, _K[33]) or OBJ({atk = ("공격(" .. S(_M.keyNm("atk")) .. ")"), dodge = ("회피(" .. S(_M.keyNm("dodge")) .. ")"), jump = ("점프(" .. S(_M.keyNm("jump")) .. ")"), down = ("아래(" .. S(_M.keyNm("down")) .. ")")}, _K[33]))
end
_M.fk = function(s)
local n
n = _M.KN()
do
local _t162 = Object_keys(n)
for _t163 = 0, _t162.n - 1 do
local k = _t162[_t163]
do
s = join(split(s, ("{" .. S(k) .. "}")), n[k])
end
end
end
do
return s
end
end
_M.techP = function(x, y, w_)
local lw, T_, i0, dn, X, rw, play, Y
lw = 152
T_ = find(_M.D.TECH, function(q)
return (q.id == _M.tk)
end)
i0 = indexOf(_M.D.TECH, T_)
do
local _t164 = _M.S_.meta.drl
if not T(_t164) then
_t164 = OBJ({}, nil)
end
dn = _t164
end
X = ((x + lw) + 8)
rw = ((w_ - lw) - 8)
play = (_M.scene == "play")
if (not T(_M.S_.meta.tech)) then
_M.S_.meta.tech = 1
_M.dotAt = (-9)
end
forEach(_M.D.TECH, function(q, i)
local Y, on
Y = (y + (i * 27))
on = (q.id == _M.tk)
_M.btn(q.name, x, Y, lw, 23, function()
_M.tk = q.id
_M.A.play("ui")
end, OBJ({c = (on and _M.PAPER or nil)}, _K[8]))
if T(dn[q.id]) then
_M.box(((x + lw) - 14), (Y + 8), 8, 8, _M.MINT)
end
end)
_M.box(X, y, rw, 116, "#0a0710", _M.GOLD)
do
local _t165
if T(_M.TR) then
_t165 = _M.TR.P
else
_t165 = _M.P
end
_M.V.nowLook = _M.V.look(_t165)
end
_M.pic(("tech" .. S(rw)), (X + 2), (y + 2), (rw - 4), 112, function(c)
return _M.V.tech(c, T_.id, _M.P.char, _M.V.nowLook, _M.clock)
end, true)
Y = (y + 122)
_M.tx(T_.name, (X + 2), Y, 24, _M.FG)
if T(dn[T_.id]) then
_M.tx("해 봤다", ((X + rw) - 4), (Y + 8), 12, _M.MINT, "right")
end
Y = (Y + 30)
Y = (_M.pa(_M.fk(T_.how), (X + 2), Y, (rw - 4), 15, _M.GOLD) + 3)
Y = (_M.pa(T_.tip, (X + 2), Y, (rw - 4), 12, "#cfc4d8") + 8)
if (not play) then
if T(T_.dr) then
_M.btn("이 기술 연습", X, Y, ((rw / 2) - 3), 36, function()
return _M.train(i0, true)
end, OBJ({c = _M.CORAL, sz = 15}, _K[2]))
else
_M.pa("따로 연습하지 않아도 탐사에서 바로 쓸 수 있다", (X + 2), (Y + 4), ((rw / 2) - 8), 10, _M.DIM)
end
_M.btn("처음부터 모두 연습", ((X + (rw / 2)) + 3), Y, ((rw / 2) - 3), 36, function()
return _M.train(_M.TDR[0], false)
end, OBJ({sz = 15}, _K[34]))
Y = (Y + 40)
end
do
return Mmax(Y, (y + (LEN(_M.D.TECH) * 27)))
end
end
_M.techM = function(back)
return _M.open(function()
_M.R(0, 0, _M.W, _M.H, "rgba(10,8,16,.97)")
_M.tx("기술", 12, 8, 24, _M.FG, "left", "#c51f1a")
_M.btn("닫기", (_M.W - 100), 6, 92, 28, back, OBJ({c = _M.CORAL}, _K[8]))
_M.region("ktech", 8, 42, (_M.W - 16), (_M.H - 44), function(y)
return _M.techP(8, y, (_M.W - 22))
end)
end, OBJ({solid = 1, esc = back}, _K[35]))
end
_M.train = function(i, one, back)
local q
q = _M.E.newProfile(_M.P.char)
q.stats.runs = 9
q.diff = 0
_M.TR = OBJ({P = _M.P, one = one, back = OR(back, nil), cue = nil, fl = 0}, _K[36])
_M.P = q
_M.go_(0)
_M.drill(i)
_M.A.play("level")
end
_M.drill = function(i)
_M.TR.i = i
_M.TR.cue = nil
_M.run:toDojo(i)
_M.V.room(nil)
_M.wait = ARR({}, 0)
_M.notes = ARR({}, 0)
_M.msgOff()
end
_M.endTrain = function()
local T_, b
T_ = _M.TR
b = T_.back
_M.A.ambient(false)
_M.P = T_.P
_M.TR = nil
_M.S_.meta.drill = 1
_M.run = nil
_M.paused = false
_M.inp.held = OBJ({}, nil)
_M.inp.press = OBJ({}, nil)
if T(b) then
do
return b()
end
end
_M.home()
_M.goTab("tech")
_M.tk = _M.D.TECH[T_.i].id
end
_M.nextDrill = function()
local j
j = (indexOf(_M.TDR, _M.TR.i) + 1)
if (T(_M.TR.one) or LE(LEN(_M.TDR), j)) then
local one
one = _M.TR.one
_M.open(function()
local y
y = _M.head((T(one) and "익혔다" or "연습 끝"), (T(one) and "" or "기술은 성장 → 기술에서 언제든 다시 볼 수 있다"), 110)
_M.btn((T(_M.TR.back) and "길을 나선다" or "돌아간다"), ((_M.W / 2) - 150), (y + 16), 300, 42, _M.guard(function()
_M.closeM()
_M.endTrain()
end), OBJ({c = _M.CORAL, sz = 15}, _K[2]))
_M.btn("한 번 더", ((_M.W / 2) - 150), (y + 66), 300, 34, _M.guard(function()
_M.closeM()
do
local _t166
if T(one) then
_t166 = _M.TR.i
else
_t166 = _M.TDR[0]
end
_M.drill(_t166)
end
end))
end)
do return end
end
_M.drill(_M.TDR[j])
end
_M.cueOf = function()
local J, T_, p, near, dg, up
J = _M.run.dojo
T_ = _M.D.TECH[J.i]
p = _M.run.pl
near = find(_M.run.foes, function(e)
return ((not T(e.dead)) and (Mabs((e.x - p.x)) < 95))
end)
do
local _t168 = _M.run.t
local _t167 = _M.run.dodgeAt
if not T(_t167) then
_t167 = (-9)
end
dg = (((_t168 - _t167) < 0.8) and (_M.run.upAt ~= _M.run.dodgeAt))
end
up = some(_M.run.foes, function(e)
local _t169 = e.launch
if T(_t169) then
_t169 = (not T(e.ground))
end
local _t170 = _t169
if T(_t170) then
_t170 = (not T(e.dead))
end
return _t170
end)
if LT(0, J.done) then
do
return nil
end
end
if (T_.id == "dodge") then
local e
e = find(_M.run.foes, function(f)
return ((f.st == "wind") and (not T(f.dead)))
end)
do
return (T(e) and (LT(e.t, 0.3) and ARR({[0] = "dodge", ("지금!")}, 2) or ARR({[0] = "", ("기다린다…")}, 2)) or ARR({[0] = "", ("적이 팔을 들 때까지 기다린다")}, 2))
end
end
if (T_.id == "dive") then
do
local _t172
if T(p.ground) then
_t172 = ARR({[0] = "jump", ("뛴다")}, 2)
else
local _t171
if T(p.dive) then
_t171 = nil
else
_t171 = ARR({[0] = "atk", "아래로 누른 채 공격!", (1)}, 3)
end
_t172 = _t171
end
return _t172
end
end
if (T_.id == "exe") then
do
return (some(_M.run.foes, function(e)
return _M.run:isGrog(e)
end) and ARR({[0] = "atk", ("처형!")}, 2) or ARR({[0] = "atk", ("때린다")}, 2))
end
end
if ((T_.id == "air") and (not T(p.ground))) then
do
return ARR({[0] = "atk", ("이어서 친다!")}, 2)
end
end
if ((T_.id == "air") and T(up)) then
do
return ARR({[0] = "jump", ("쫓아 뛴다!")}, 2)
end
end
if ((T_.id == "upper") or (T_.id == "air")) then
do
return ((not T(near)) and ARR({[0] = "", ("적에게 다가간다")}, 2) or ((T(dg) and LE(p.dodgeT, 0.1)) and ARR({[0] = "atk", ("바로 친다!")}, 2) or ARR({[0] = "dodge", ("회피한다")}, 2)))
end
end
do
return (T(near) and ARR({[0] = "atk", ("이어서 친다")}, 2) or ARR({[0] = "", ("적에게 다가간다")}, 2))
end
end
_M.drawDojo = function()
local J, T_, L, x, w_, k, say2, h
J = _M.run.dojo
T_ = _M.D.TECH[J.i]
L = T_.dr
x = 206
w_ = ((_M.W - 206) - 8)
k = indexOf(_M.TDR, J.i)
_M.TR.cue = _M.cueOf()
say2 = _M.fk(L.say)
h = (32 + _M.ph(say2, (w_ - 20), 12))
_M.box(x, 6, w_, h, "rgba(12,8,18,.94)", (LT(0, J.done) and _M.MINT or _M.GOLD))
_M.tx(((T(_M.TR.one) and "" or (S((k + 1)) .. "/" .. S(LEN(_M.TDR)) .. "  ")) .. S(T_.name)), (x + 10), 11, 15, _M.GOLD)
do
local i
i = 0
while true do
if not LT(i, L.n) then break end
do
_M.box((((x + w_) - 160) - ((L.n - i) * 15)), 13, 12, 12, (LT(i, J.n) and _M.MINT or "#3a3248"), "#0a0710")
end
i = i + 1
end
end
do
local _t174 = (T(_M.TR.one) and "그만하기" or "건너뛰기")
local _t175 = ((x + w_) - 152)
local _t173
if T(_M.TR.one) then
_t173 = _M.endTrain
else
_t173 = _M.nextDrill
end
_M.btn(_t174, _t175, 9, 74, 20, _t173)
end
_M.btn((T(_M.TR.one) and "처음부터" or "연습 끝"), ((x + w_) - 74), 9, 68, 20, (T(_M.TR.one) and function()
return _M.drill(_M.TR.i)
end or _M.endTrain))
_M.pa(say2, (x + 10), 32, (w_ - 20), 12, _M.FG)
if LT(0, J.done) then
_M.tx("좋아!", (_M.W / 2), 92, 36, _M.MINT, "center", _M.INK)
else
if T(_M.TR.cue) then
local b
do
local _t176 = _M.TR.cue[0]
if T(_t176) then
_t176 = (Msin((_M.clock * 12)) > 0)
end
b = _t176
end
_M.tx(_M.TR.cue[1], (_M.W / 2), 84, 24, (T(b) and "#fff" or "#ffe08a"), "center", _M.INK)
if ((T(_M.TR.cue[2]) and T(_M.touch)) and T(b)) then
local g
g = _M.padAt("stick")
_M.u.fillStyle = "#fff"
_M.u:beginPath()
_M.u:moveTo((g.x - 14), (g.y + 14))
_M.u:lineTo((g.x + 14), (g.y + 14))
_M.u:lineTo(g.x, (g.y + 34))
fill(_M.u)
end
end
end
end
_M.cont = function()
local a
_M.P = _M.load()
if (not T(_M.P)) then
do return end
end
_M.run = nil
do
local _t177 = _M.P.away
if T(_t177) then
_t177 = _M.E.settleAway(_M.P)
end
a = _t177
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
if T(_M.P.memo) then
local m, n
m = _M.P.memo
n = _M.E.memN(_M.P)
_M.P.memo = ""
_M.save()
_M.tell(("되찾은 기억 " .. S(n) .. "/11"), (S(_M.D.MEMO[m]) .. "\n\n공격력 +1.2%, 최대 체력 +1%"), function()
_M.closeM()
if (n == 11) then
_M.tell("이름을 모두 적었다", _M.D.MEMO.all, function()
_M.closeM()
_M.story(next)
end, "간직한다")
else
_M.story(next)
end
end, "간직한다")
do return end
end
z = find(_M.D.ZONES, function(q)
local _t178 = _M.P.zones[q.id].boss
if T(_t178) then
_t178 = (not T(_M.P.heard[q.id]))
end
return _t178
end)
if (not T(z)) then
do
return next()
end
end
_M.P.heard[z.id] = 1
_M.save()
_M.radio(OBJ({head = (S(_M.D.STORY[_M.P.char].name) .. " · " .. S(z.name)), text = _M.storyT(z.id)}, _K[37]), function()
local r
r = _M.D.RECORD[z.id]
if (not T(r)) then
do
return _M.story(next)
end
end
_M.P.rec[z.id] = 1
_M.side = 1
_M.tell(("재현의 무전 기록 " .. S(LEN(Object_keys(_M.P.rec))) .. "/" .. S(_M.D.RECORD.n)), r, function()
_M.closeM()
_M.story(next)
end, "적어 둔다")
end)
end
_M.northM = function(next)
local N
N = _M.D.NORTH
_M.radio(OBJ({head = N.head, text = N.call}, _K[37]), function()
return _M.radio(OBJ({head = N.head, text = N[_M.P.char]}, _K[37]), function()
local l
_M.P.north = 1
l = _M.E.mateList(_M.P)
_M.P.mate = l[0]
_M.side = 1
_M.save()
_M.tell("강 건너가 열렸다", N["end"], function()
_M.closeM()
_M.home()
_M.tab = "go"
next()
end, "지도를 편다")
end)
end)
end
_M.storyT = function(id)
local q
do
local _t179 = _M.D.STORY2[_M.P.char]
if T(_t179) then
_t179 = _M.D.STORY2[_M.P.char][id]
end
q = _t179
end
do
local _t180
if (T(q) and (not T(_M.P.zones[q.no].boss))) then
_t180 = q.t
else
_t180 = _M.D.STORY[_M.P.char][id]
end
return _t180
end
end
_M.after = function()
_M.wayN = nil
_M.home()
if T(_M.P.moved) then
_M.P.moved = nil
end
_M.morning(function()
_M.closeM()
_M.growth(function()
_M.home()
_M.story(function()
local m
if (T(_M.P.won) and (not T(_M.P.ended))) then
do
return _M.win()
end
end
if (T(_M.P.zones.span.boss) and (not T(_M.P.done2))) then
do
return _M.win2()
end
end
if (T(_M.P.ended) and (not T(_M.P.north))) then
do
return _M.northM(function()

end)
end
end
do
local _t182 = find(_M.E.wayNext(_M.P), function(k)
local _t181 = _M.P.pass[k]
if T(_t181) then
_t181 = (_M.P.picks[k] == nil)
end
return _t181
end)
if not T(_t182) then
_t182 = _M.E.nspotTodo(_M.P)
end
m = _t182
end
if T(m) then
if T(_M.D.NSPOT[m]) then
_M.side = 1
_M.nodeN = m
else
_M.wayN = m
end
_M.spotM(m)
end
end)
end)
end)
end
_M.home = function()
_M.P.past = filter(Object_keys(_M.S_.meta.cleared), function(k)
return (k ~= _M.P.char)
end)
_M.scene = "home"
_M.run = nil
_M.A.ambient(false)
_M.save()
end
_M.TABS = ARR({[0] = ARR({[0] = "go", "탐사", ("boot")}, 3), ARR({[0] = "camp", "은신처", ("home")}, 3), ARR({[0] = "gear", "장비", ("bag")}, 3), (ARR({[0] = "tree", "성장", ("bolt")}, 3))}, 4)
_M.view = ""
_M.gview = "grow"
_M.goTab = function(t)
if ((t == "cook") or (t == "craft")) then
_M.tab = "camp"
_M.view = t
else
if (((t == "dex") or (t == "me")) or (t == "tech")) then
_M.tab = "tree"
_M.gview = t
else
_M.tab = t
_M.view = ""
if (t == "tree") then
_M.gview = "grow"
end
end
end
end
_M.canUp = function()
local n
n = _M.E.treePts(_M.P)
do
return (LT(0, n) and some(Object_values(_M.D.FIELDS), function(f)
return some(f.nodes, function(q)
local m
m = _M.E.treeNode(_M.P, q.id)
do
local _t183 = m.open
if T(_t183) then
_t183 = LT(m.rank, m.max)
end
local _t184 = _t183
if T(_t184) then
_t184 = LE(m.cost, n)
end
return _t184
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
do
local _t187 = some(Object_keys(_M.D.SLOT), function(s)
local c
c = _M.E.gearOf(_M.P, s)
do
return some(_M.P.gear, function(g)
return (((g.slot == s) and (g ~= c)) and _M.E.better(_M.P, g))
end)
end
end)
local _t185 = _M.gdot()
if not T(_t185) then
_t185 = (LEN(_M.E.dexReady(_M.P)) > 0)
end
local _t186 = _t185
if not T(_t186) then
_t186 = (not T(_M.S_.meta.tech))
end
_M.dots = OBJ({gear = _t187, tree = _t186, tech = (not T(_M.S_.meta.tech)), grow = _M.gdot(), dex = (LEN(_M.E.dexReady(_M.P)) > 0), cook = ((not T(_M.P.dish)) and some(Object_keys(_M.D.DISH), function(k)
return _M.E.canCook(_M.P, k)
end)), camp = (((not T(_M.P.said)) or ((not T(_M.P.dish)) and some(Object_keys(_M.D.DISH), function(k)
return _M.E.canCook(_M.P, k)
end))) or some(Object_keys(_M.D.FACILITIES), function(f)
return (LT(_M.P.fac[f], _M.D.FACILITIES[f].max) and _M.E.canPay(_M.P, _M.D.FACILITIES[f].cost[_M.P.fac[f]]))
end))}, _K[38])
end
end
_M.CX = function()
return 78
end
_M.CW = function()
return (_M.W - 86)
end
_M.PANE = OBJ({go = function(x, y, w_)
local aid
aid = (LT(0, _M.P.items.bandage) and 0 or MminV(3, _M.E.itemMax(_M.P, "bandage"), Mfloor((OR(_M.P.mats.cloth, 0) / 2))))
if T(aid) then
_M.box(x, y, w_, 34, _M.PAN, _M.CORAL)
_M.tx("붕대가 없다. 다쳐도 회복할 수 없다", (x + 10), (y + 11), 12, "#ffb8a6")
_M.cbtn(("붕대 " .. S(aid) .. "개"), OBJ({cloth = (aid * 2)}, _K[39]), ((x + w_) - 126), (y + 4), 120, 25, function()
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
y = _M.wayMap(x, y, w_)
if T(_M.P.ended) then
local n, ms, T_, h
n = _M.P.deep.cur
ms = _M.E.deepMods(n)
T_ = _M.D.DEEP
h = (72 + (LEN(ms) * 14))
_M.box(x, y, w_, h, "#0c1030", "#7d92ff")
_M.btn("◀", (x + 8), (y + 7), 28, 24, function()
_M.P.deep.cur = Mmax(1, (n - 1))
end, OBJ({off = LE(n, 1)}, _K[9]))
_M.tx(("깊은 밤 " .. S(n)), (x + 92), (y + 11), 15, "#c9d4ff", "center")
_M.btn("▶", (x + 148), (y + 7), 28, 24, function()
_M.P.deep.cur = Mmin((_M.P.deep.best + 1), (n + 1))
end, OBJ({off = LT(_M.P.deep.best, n)}, _K[9]))
_M.tx(("되살아난 우두머리. 적 레벨 " .. S(Mround((T_.lv + (T_.lvUp * n)))) .. " · 최고 " .. S(OR(_M.P.deep.best, "없음"))), (x + 190), (y + 13), 12, _M.DIM)
forEach(ms, function(k, i)
return _M.tx((S(_M.D.DEEP_MODS[k].name) .. "  " .. S(_M.D.DEEP_MODS[k].desc)), (x + 10), ((y + 37) + (i * 14)), 10, "#ffb0a0")
end)
forEach(_M.E.deepZones(_M.P, n), function(z, i)
return _M.btn(_M.D.ZONES[z].name, ((x + 8) + (i * ((w_ - 8) / 2))), ((y + h) - 32), ((w_ - 24) / 2), 26, function()
return _M.go_(z, OBJ({deep = _M.P.deep.cur}, _K[40]))
end, OBJ({c = _M.CORAL}, _K[8]))
end)
y = (y + (h + 5))
end
do
return y
end
end, gear = function(x, y, w_)
local X, bw, Y, cur, rest
_M.doll(x, y, 180, _M.P.gear)
X = (x + 188)
bw = (w_ - 188)
_M.btn("가장 강한 것 착용", X, y, ((bw / 2) - 3), 24, function()
do
local _t188 = Object_keys(_M.D.SLOT)
for _t189 = 0, _t188.n - 1 do
local s = _t188[_t189]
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
local _t190, _t191 = ITER(slice(_M.P.gear)), 0
while _t191 < _t190.n do
local q
q = _t190[_t191]
_t191 = _t191 + 1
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
local _t192, _t193 = ITER(rest), 0
while _t193 < _t192.n do
local g
g = _t192[_t193]
_t193 = _t193 + 1
do
Y = _M.gcard(g, X, Y, bw, 0)
end
end
end
if ((not T(cur)) and (not TN(LEN(rest)))) then
Y = _M.pa("이 부위에 찰 것이 없다. 사물함과 금고에서 잘 나온다.", X, Y, bw, 12, _M.DIM)
end
do
local n, q, yy
n = _M.E.setN(_M.P)
q = _M.D.SET[_M.P.char]
yy = (y + 268)
_M.box(x, yy, 180, 66, _M.PAN, _M.CC[_M.P.char])
_M.tx((S(q.name) .. "  전용 " .. S(n) .. "/6"), (x + 8), (yy + 6), 12, _M.CC[_M.P.char])
_M.pa(("3벌 " .. S(q.d2)), (x + 8), (yy + 22), 166, 10, (LE(3, n) and _M.FG or "#6f667b"))
_M.pa(("6벌 " .. S(q.d6)), (x + 8), (yy + 43), 166, 10, (LE(6, n) and _M.FG or "#6f667b"))
end
do
return Mmax(Y, (y + 340))
end
end, tree = function(x, y, w_)
forEach(ARR({[0] = ARR({[0] = "grow", ("스킬과 분야")}, 2), ARR({[0] = "tech", ("기술")}, 2), ARR({[0] = "dex", ("도감")}, 2), (ARR({[0] = "me", ("나와 설정")}, 2))}, 4), function(_t194, i)
local k, n
k = _t194[0]
n = _t194[1]
return _M.btn(n, (x + ((i * w_) / 4)), y, ((w_ / 4) - 4), 26, function()
_M.gview = k
_M.A.play("ui")
end, OBJ({c = ((_M.gview == k) and _M.GOLD or nil), dot = _M.dots[k]}, _K[4]))
end)
y = (y + 33)
do
local _t197
if (_M.gview == "tech") then
_t197 = _M.techP(x, y, w_)
else
local _t196
if (_M.gview == "dex") then
_t196 = _M.dexP(x, y, w_)
else
local _t195
if (_M.gview == "me") then
_t195 = _M.PANE.me(x, y, w_)
else
_t195 = _M.grow(x, y, w_, true)
end
_t196 = _t195
end
_t197 = _t196
end
return _t197
end
end, dex = function(x, y, w_)
return _M.dexP(x, y, w_)
end, cook = function(x, y, w_)
return _M.cookP(x, y, w_)
end, camp = function(x, y, w_)
local k, f, l
if (not T(_M.view)) then
do
return _M.campP(x, y, w_)
end
end
k = ((_M.view == "cook") and "kitchen" or "bench")
f = _M.D.FACILITIES[k]
l = _M.P.fac[k]
_M.btn("← 은신처", x, y, 78, 26, function()
_M.view = ""
_M.A.play("ui")
end)
_M.tx(f.name, (x + 88), (y + 6), 15, _M.FG)
do
local j
j = 0
while true do
if not LT(j, 3) then break end
do
_M.R((((x + 92) + _M.tw(f.name, 15)) + (j * 10)), (y + 10), 8, 8, (LT(j, l) and _M.MINT or "#41384f"))
end
j = j + 1
end
end
if LT(l, f.max) then
_M.cbtn((S((l + 1)) .. "단계로"), f.cost[l], ((x + w_) - 160), y, 160, 26, function()
if T(_M.E.upgradeFacility(_M.P, k)) then
_M.A.play("level")
_M.save()
end
end)
else
_M.tx("다 갖췄다", ((x + w_) - 6), (y + 7), 12, _M.MINT, "right")
end
y = (y + 31)
if TN(LEN(_M.P.folk)) then
local X
_M.tx(("일 맡기기: " .. S(_M.D.WORK[k])), (x + 2), (y + 6), 10, _M.DIM)
X = (x + w_)
do
local _t198, _t199 = ITER(reverse(slice(_M.P.folk))), 0
while _t199 < _t198.n do
local g
g = _t198[_t199]
_t199 = _t199 + 1
do
local F, on, n
F = _M.D.FOLK[g.k]
on = (g.w == k)
n = (_M.tw(F.name, 12) + 18)
X = (X - (n + 4))
_M.btn(F.name, X, y, n, 22, function()
_M.E.assign(_M.P, g.k, k)
_M.A.play("gear")
_M.save()
end, OBJ({c = (on and _M.PAPER or nil), tc = (on and _M.INK or ((F.job == k) and _M.GOLD or nil))}, _K[41]))
end
end
end
y = (y + 28)
end
do
local _t200
if (_M.view == "cook") then
_t200 = _M.cookP(x, y, w_)
else
_t200 = _M.PANE.craft(x, y, w_)
end
return _t200
end
end, craft = function(x, y, w_)
forEach(ARR({[0] = ARR({[0] = "wep", ("무기 손보기")}, 2), ARR({[0] = "new", ("무기 만들기")}, 2), (ARR({[0] = "item", ("물건 만들기")}, 2))}, 3), function(_t201, i)
local k, n
k = _t201[0]
n = _t201[1]
return _M.btn(n, (x + ((i * w_) / 3)), y, ((w_ / 3) - 4), 26, function()
_M.bench = k
_M.fsel = (-1)
_M.A.play("ui")
end, OBJ({c = ((_M.bench == k) and _M.GOLD or nil)}, _K[8]))
end)
y = (y + 32)
do
local _t203
if (_M.bench == "wep") then
_t203 = _M.wepP(x, y, w_)
else
local _t202
if (_M.bench == "new") then
_t202 = _M.newP(x, y, w_)
else
_t202 = _M.itemP(x, y, w_)
end
_t203 = _t202
end
return _t203
end
end, itemz = function(x, y, w_)
local cw, Y
cw = ((w_ - 6) / 2)
forEach(Object_entries(_M.D.CRAFTS), function(_t204, i)
local k, c
k = _t204[0]
c = _t204[1]
local m, have, full, X, Y
do
local _t205
if T(c.max) then
_t205 = _M.E.itemMax(_M.P, k)
else
_t205 = 0
end
m = _t205
end
do
local _t208
if (k == "mind") then
_t208 = _M.P.rerolls
else
local _t207 = _M.P.items
local _t206 = c.as
if not T(_t206) then
_t206 = k
end
_t208 = _t207[_t206]
end
have = _t208
end
full = ((not (not T(m))) and LE(m, have))
X = (x + (MOD(i, 2) * (cw + 6)))
Y = (y + (Mfloor((i / 2)) * 82))
_M.box(X, Y, cw, 77, _M.PAN, "#3a3248")
_M.tx((S(c.name) .. (T(m) and (" " .. S(have) .. "/" .. S(m)) or ((k == "crate") and (" 보장까지 " .. S((7 - _M.P.pity))) or ""))), (X + 10), (Y + 7), 15, _M.FG)
do
local _t210 = ((k == "crate") and "무작위 장비 1개. 7번 안에 걸작 이상이 나온다" or c.desc)
local _t209 = c.as
if not T(_t209) then
_t209 = k
end
_M.pa(((S(_t210) .. ((_t209 == "bandage") and (" (" .. S(_M.E.healAmt(_M.P)) .. ")") or "")) .. ""), (X + 10), (Y + 25), (cw - 20), 10, _M.DIM)
end
if T(full) then
_M.btn("가득 참", (X + 8), (Y + 50), (cw - 16), 22, nil, OBJ({off = 1}, _K[9]))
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
_M.trade(x, Y, cw)
do
return ((y + (82 * 4)) + 40)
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
local _t211, _t212 = ITER(cs), 0
while _t212 < _t211.n do
local k, n
local _t213 = _t211[_t212]
k = _t213[0]
n = _t213[1]
_t212 = _t212 + 1
do
local bn, gc
do
local _t214 = _M.P.cg
if T(_t214) then
_t214 = _M.P.cg[k]
end
bn = OR(_t214, 0)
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
local _t215, _t216 = ITER(_M.P.evos), 0
while _t216 < _t215.n do
local k
k = _t215[_t216]
_t216 = _t216 + 1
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
local _t217
if T(_M.P.jobs[0]) then
_t217 = _M.D.MOVES[_M.D.JOBS[_M.P.jobs[0]].move]
else
_t217 = _M.D.MOVES.base
end
M = _t217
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
forEach(Object_entries(_M.D.EVOS), function(_t218, i)
local k, v
k = _t218[0]
v = _t218[1]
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
_M.btn(("난이도: " .. S(_M.D.DIFF[_M.P.diff].name)), X, Z, cw, 26, function()
return _M.diffM(function()
return _M.home()
end)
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
local _t219, _t220 = ITER(lg), 0
while _t220 < _t219.n do
local z
z = _t219[_t220]
_t220 = _t220 + 1
do
local t, h, T_
t = _M.storyT(z.id)
h = _M.ph(t, (w_ - 20), 10)
T_ = Mmax(Y, Z)
_M.box(x, T_, w_, (h + 24), _M.PAN, "#3a3248")
_M.tx(("무전 기록 · " .. S(z.name)), (x + 10), (T_ + 5), 10, _M.MINT)
_M.pa(t, (x + 10), (T_ + 19), (w_ - 20), 10, _M.DIM)
do
Z = ((T_ + h) + 29)
local _t221 = Z
Y = _t221
end
end
end
end
do
local _t222, _t223 = ITER(_M.D.ZONES), 0
while _t223 < _t222.n do
local z
z = _t222[_t223]
_t223 = _t223 + 1
do
if T(_M.P.mem[z.id]) then
local t, h, T_
t = _M.D.MEMO[z.id]
h = _M.ph(t, (w_ - 20), 10)
T_ = Mmax(Y, Z)
_M.box(x, T_, w_, (h + 24), _M.PAN, "#5a3248")
_M.tx(("되찾은 기억 · " .. S(z.name)), (x + 10), (T_ + 5), 10, "#ffb8a6")
_M.pa(t, (x + 10), (T_ + 19), (w_ - 20), 10, _M.DIM)
do
Z = ((T_ + h) + 29)
local _t224 = Z
Y = _t224
end
end
end
end
end
if LE(11, _M.E.memN(_M.P)) then
local h, T_
h = _M.ph(_M.D.MEMO.all, (w_ - 20), 10)
T_ = Mmax(Y, Z)
_M.box(x, T_, w_, (h + 24), _M.PAN, _M.GOLD)
_M.tx("마지막 기억", (x + 10), (T_ + 5), 10, _M.GOLD)
_M.pa(_M.D.MEMO.all, (x + 10), (T_ + 19), (w_ - 20), 10, _M.DIM)
do
Z = ((T_ + h) + 29)
local _t225 = Z
Y = _t225
end
end
do
return Mmax(Y, Z)
end
end}, _K[42])
_M.bench = "wep"
_M.wsel = (-1)
_M.fsel = (-1)
_M.itemP = function(x, y, w_)
return _M.PANE.itemz(x, y, w_)
end
_M.wdmg = function(g)
local q, a, b
q = _M.E.sheet(_M.E.withGear(_M.P, g))
a = find(q, function(r)
return (r.id == ((g.slot == "gun") and "gun" or "dmg"))
end)
b = find(q, function(r)
return (r.id == ((g.slot == "gun") and "gspd" or "spd1"))
end)
do
local _t226
if T(a) then
_t226 = a.v
else
_t226 = 0
end
local _t228 = _t226
local _t227
if T(b) then
_t227 = b.v
else
_t227 = 1
end
return Mround((_t228 * _t227))
end
end
_M.wepP = function(x, y, w_)
local l, g, lw, X, rw, r, gd, on, Y, hw, H1, f, n
l = sort(filter(_M.P.gear, function(g)
return _M.E.isWep(g)
end), function(a, b)
return (((((_M.P.eq[b.slot] == b.id) and 1000000 or 0) + _M.E.gearScore(b)) - ((_M.P.eq[a.slot] == a.id) and 1000000 or 0)) - _M.E.gearScore(a))
end)
if (not TN(LEN(l))) then
do
return _M.pa("손볼 무기가 없다. 무기 만들기에서 하나 만들자.", x, y, w_, 12, _M.DIM)
end
end
g = find(l, function(q)
return (q.id == _M.wsel)
end)
if (not T(g)) then
g = l[0]
_M.wsel = g.id
end
lw = 98
X = ((x + lw) + 8)
rw = ((w_ - lw) - 8)
forEach(slice(l, 0, 14), function(q, i)
local a, b, on
a = (x + (MOD(i, 2) * 49))
b = (y + (Mfloor((i / 2)) * 49))
on = (q == g)
_M.gi(q, a, b, 45)
if on then
_M.R((a - 1), (b - 1), 47, 2, "#fff")
_M.R((a - 1), (b + 44), 47, 2, "#fff")
_M.R((a - 1), (b - 1), 2, 47, "#fff")
_M.R((a + 44), (b - 1), 2, 47, "#fff")
end
if (_M.P.eq[q.slot] == q.id) then
_M.box((a + 2), (b + 2), 7, 7, _M.MINT)
end
if T(q.plus) then
_M.tx(("+" .. S(q.plus)), (a + 42), (b + 31), 10, _M.GOLD, "right", _M.INK)
end
_M.hit(a, b, 46, 46, function()
_M.wsel = q.id
_M.fsel = (-1)
_M.A.play("ui")
end)
end)
r = _M.D.RARITY[g.rar]
do
local _t229
if (g.slot == "gun") then
_t229 = _M.D.GUN[g.base]
else
_t229 = nil
end
gd = _t229
end
on = (_M.P.eq[g.slot] == g.id)
_M.box(X, y, rw, 66, _M.PAN, r.color)
_M.gi(g, (X + 8), (y + 8), 50)
_M.tx((S(_M.uname(g)) .. (T(g.plus) and (" +" .. S(g.plus)) or "")), (X + 68), (y + 7), 15, r.color)
_M.tx((S(r.name) .. " · Lv " .. S(g.il) .. (T(gd) and (" · " .. S(gd.cls) .. " " .. S(gd.mode)) or "")), (X + 68), (y + 26), 10, _M.DIM)
_M.tx(("초당 피해 " .. S(_M.wdmg(g))), (X + 68), (y + 41), 15, "#fff")
if on then
_M.tx("착용 중", ((X + rw) - 10), (y + 9), 10, _M.MINT, "right")
else
_M.btn("착용", ((X + rw) - 66), (y + 8), 58, 22, function()
_M.E.equip(_M.P, g)
_M.A.play("gear")
_M.save()
end, OBJ({c = _M.CORAL}, _K[8]))
end
Y = (y + 71)
hw = ((rw - 6) / 2)
H1 = 58
do
local mx
mx = LE(_M.E.plusMax(_M.P), g.plus)
_M.box(X, Y, hw, H1, _M.PAN, "#3a3248")
_M.tx("강화", (X + 9), (Y + 6), 12, _M.FG)
_M.tx((mx and (LT(_M.P.fac.bench, 3) and "작업대를 높이면 더 할 수 있다" or "끝까지 강화했다") or ("+" .. S((g.plus + 1)) .. " · 피해 +8%" .. (LT(g.il, _M.E.lootLv(_M.P)) and " · Lv +1" or ""))), ((X + hw) - 9), (Y + 7), 10, (mx and _M.DIM or _M.MINT), "right")
if mx then
_M.btn((LT(_M.P.fac.bench, 3) and "작업대가 낮다" or "최대 강화"), (X + 7), (Y + 27), (hw - 14), 25, nil, OBJ({off = 1}, _K[9]))
else
_M.cbtn("강화", _M.E.plusCost(g), (X + 7), (Y + 27), (hw - 14), 25, function()
if T(_M.E.enhance(_M.P, g)) then
_M.A.play("level")
_M.save()
end
end)
end
end
do
local X2, lk, nr
X2 = ((X + hw) + 6)
lk = _M.E.rankLock(_M.P, g)
nr = _M.D.RARITY[(g.rar + 1)]
_M.box(X2, Y, hw, H1, _M.PAN, "#3a3248")
_M.tx("승급", (X2 + 9), (Y + 6), 12, _M.FG)
if T(nr) then
_M.tx((S(r.name) .. " → " .. S(nr.name) .. ((g.rar == 3) and " · 고유 능력" or " · 능력 한 줄")), ((X2 + hw) - 9), (Y + 7), 10, nr.color, "right")
end
if T(lk) then
_M.btn(lk, (X2 + 7), (Y + 27), (hw - 14), 25, nil, OBJ({off = 1}, _K[9]))
else
_M.cbtn("승급", _M.D.RANK[g.rar].cost, (X2 + 7), (Y + 27), (hw - 14), 25, function()
if T(_M.E.rankWep(_M.P, g)) then
_M.A.play("gearDrop", OBJ({rar = g.rar}, _K[43]))
_M.save()
end
end)
end
end
Y = (Y + (H1 + 5))
f = _M.E.giveTo(_M.P, g)
if T(f) then
_M.box(X, Y, rw, 32, _M.PAN, _M.GOLD)
_M.gi(f, (X + 5), (Y + 4), 24)
_M.tx((S(_M.gname(f)) .. " +" .. S(f.plus) .. " 녹이기 → 이 무기가 +" .. S((f.plus - 1))), (X + 36), (Y + 10), 12, _M.FG)
_M.cbtn("물려받기", _M.E.giveCost(f), ((X + rw) - 126), (Y + 4), 120, 24, function()
return _M.ask("녹여서 물려받을까?", ("사라지는 무기: " .. S(_M.uname(f)) .. " +" .. S(f.plus) .. "\n강화되는 무기: " .. S(_M.uname(g)) .. " +" .. S((f.plus - 1))), "물려받기", function()
if T(_M.E.giveWep(_M.P, f, g)) then
_M.A.play("level")
_M.save()
end
end)
end)
Y = (Y + 37)
end
n = _M.E.fitN(_M.P, g)
_M.tx("부품", (X + 2), (Y + 3), 15, _M.FG)
_M.tx("무기 하나에 둘까지. 바꿔 끼우면 헌 부품은 버려진다", (X + 42), (Y + 7), 10, _M.DIM)
Y = (Y + 22)
do
local i
i = 0
while true do
if not LT(i, 2) then break end
do
local i = i
do
local a, k, P1, ok
a = (X + (i * (hw + 6)))
do
local _t230 = g.fit
if T(_t230) then
_t230 = g.fit[i]
end
k = _t230
end
do
local _t231
if T(k) then
_t231 = _M.D.PART[k]
else
_t231 = nil
end
P1 = _t231
end
ok = LT(i, n)
do
local _t233 = a
local _t234 = Y
local _t235 = hw
local _t232
if (_M.fsel == i) then
_t232 = _M.PAN2
else
_t232 = "#0d0a14"
end
_M.box(_t233, _t234, _t235, 47, _t232, ((_M.fsel == i) and "#fff" or (ok and "#4a4058" or "#2a2433")))
end
if T(P1) then
_M.R((a + 8), (Y + 8), 6, 20, P1.c)
_M.tx(P1.name, (a + 20), (Y + 5), 12, _M.FG)
_M.pa(P1.d, (a + 20), (Y + 20), (hw - 24), 10, "#ffe08a")
else
_M.tx((ok and "빈 자리. 눌러서 끼운다" or (T(i) and "작업대 2단계 또는 걸작부터" or "작업대 1단계부터")), (a + (hw / 2)), (Y + 17), 12, (ok and _M.GOLD or "#6f667b"), "center")
end
if ok then
_M.hit(a, Y, hw, 47, function()
_M.fsel = ((_M.fsel == i) and (-1) or i)
_M.A.play("ui")
end)
end
end
end
i = i + 1
end
end
Y = (Y + 52)
if (LE(0, _M.fsel) and LT(_M.fsel, n)) then
forEach(filter(Object_keys(_M.D.PART), function(k)
return (_M.D.PART[k].on == g.slot)
end), function(k, i)
local q, a, b, has_
q = _M.D.PART[k]
a = (X + (MOD(i, 2) * (hw + 6)))
b = (Y + (Mfloor((i / 2)) * 65))
do
local _t236 = g.fit
if T(_t236) then
_t236 = includes(g.fit, k)
end
has_ = _t236
end
_M.box(a, b, hw, 61, _M.PAN, "#3a3248")
_M.R((a + 7), (b + 8), 5, 11, q.c)
_M.tx(q.name, (a + 17), (b + 6), 12, _M.FG)
_M.pa(q.d, (a + 8), (b + 22), (hw - 14), 10, "#ffe08a")
if T(has_) then
_M.btn("끼워져 있다", ((a + hw) - 104), (b + 36), 98, 21, nil, OBJ({off = 1}, _K[9]))
else
_M.cbtn("끼우기", q.cost, ((a + hw) - 118), (b + 36), 112, 21, function()
if T(_M.E.fitWep(_M.P, g, _M.fsel, k)) then
_M.fsel = (-1)
_M.A.play("gear")
_M.save()
end
end)
end
end)
end
if (LE(0, _M.fsel) and LT(_M.fsel, n)) then
Y = (Y + (3 * 65))
end
if (TN(LEN(g.aff)) or T(g.u)) then
local q
_M.box(X, Y, rw, ((24 + (LEN(g.aff) * 14)) + (T(g.u) and 16 or 0)), _M.PAN, "#3a3248")
_M.tx("붙은 능력", (X + 9), (Y + 6), 12, _M.FG)
_M.btn((T(_M.P.fac.bench) and "한 줄 바꾸기" or "작업대 1부터"), ((X + rw) - 98), (Y + 3), 92, 20, function()
return _M.modify(g)
end, OBJ({off = ((not T(_M.P.fac.bench)) or (not TN(LEN(g.aff))))}, _K[9]))
q = (Y + 24)
do
local _t237, _t238 = ITER(g.aff), 0
while _t238 < _t237.n do
local a
a = _t237[_t238]
_t238 = _t238 + 1
do
_M.tx(_M.affT(a), (X + 9), q, 10, "#cfc4d8")
q = (q + 14)
end
end
end
if T(g.u) then
_M.tx(_M.D.UNIQUES[g.u].desc, (X + 9), q, 10, "#ffb13d")
end
Y = (Y + ((30 + (LEN(g.aff) * 14)) + (T(g.u) and 16 or 0)))
end
do
return Mmax(Y, (y + (Mceil((Mmin(14, LEN(l)) / 2)) * 49)))
end
end
_M.newP = function(x, y, w_)
local rr0, cw
rr0 = _M.D.RARITY[_M.E.forgeRar(_M.P)]
_M.tx(("지금 작업대에서는 " .. S(rr0.name) .. " 등급, Lv " .. S((_M.E.lootLv(_M.P) + 1)) .. " 무기가 나온다. 가끔 한 등급 높다"), (x + 2), (y + 1), 10, _M.DIM)
y = (y + 17)
cw = ((w_ - 6) / 2)
do
local _t239, _t240 = ITER(ARR({[0] = ARR({[0] = "melee", ("근접")}, 2), (ARR({[0] = "gun", ("총")}, 2))}, 2)), 0
while _t240 < _t239.n do
local s, n
local _t241 = _t239[_t240]
s = _t241[0]
n = _t241[1]
_t240 = _t240 + 1
do
local ks
_M.tx(n, (x + 2), y, 15, _M.FG)
y = (y + 20)
ks = filter(Object_keys(_M.D.FORGE), function(b)
return (_M.E.forgeSlot(b) == s)
end)
forEach(ks, function(b, i)
local X, Y, q, lk, mine
X = (x + (MOD(i, 2) * (cw + 6)))
Y = (y + (Mfloor((i / 2)) * 58))
do
local _t242
if (s == "gun") then
_t242 = _M.D.GUN[b]
else
_t242 = _M.D.MELEE[b]
end
q = _t242
end
lk = _M.E.forgeLock(_M.P, b)
mine = (_M.D.CLS[b] == _M.D.CHARS[_M.P.char].spec)
_M.box(X, Y, cw, 54, (T(lk) and "#100c17" or _M.PAN), (T(lk) and "#2a2433" or "#3a3248"))
_M.u.globalAlpha = (T(lk) and 0.35 or 1)
_M.pic((("w" .. S(q.look)) .. S(42)), (X + 5), (Y + 6), 42, 42, function(c)
return _M.V.weaponIcon(c, q.look)
end)
_M.u.globalAlpha = 1
_M.tx(q.name, (X + 54), (Y + 6), 12, (T(lk) and "#7a7086" or _M.FG))
if mine then
_M.tx("전문", ((X + 60) + _M.tw(q.name, 12)), (Y + 7), 10, _M.GOLD)
end
_M.tx(((s == "gun") and (S(q.cls) .. " " .. S(q.mode)) or (OBJ({knife = "빠르다", bat = "밀어낸다", crowbar = "고르다", machete = "빠르고 길다", axe = "무겁게 벤다", hammer = "한 방이 크다"}, _K[44]))[b]), ((X + cw) - 8), (Y + 7), 10, _M.DIM, "right")
if T(lk) then
_M.tx(lk, (X + 54), (Y + 30), 10, "#7a7086")
else
_M.cbtn("만들기", _M.D.FORGE[b].cost, (X + 52), (Y + 25), (cw - 58), 24, function()
local g
g = _M.E.forgeWep(_M.P, b)
if T(g) then
_M.save()
_M.crate(g, "새 무기를 만들었다", "", function()
_M.wsel = g.id
_M.bench = "wep"
end)
end
end)
end
end)
y = (y + ((Mceil((LEN(ks) / 2)) * 58) + 4))
end
end
end
do
return y
end
end
_M.gk = nil
_M.pk0 = (-1)
_M.food = function(k, x, y, s)
return _M.pic((("fd" .. S(k)) .. S(s)), x, y, s, s, function(c)
return _M.V.food(c, k)
end)
end
_M.left = function(g)
return (T(g.d) and (g.d - _M.P.day) or 0)
end
_M.pocketG = function(x, y, s, tap)
local L
L = _M.E.pairsOf(_M.P)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local i = i
do
local X, Y, g, on, m
X = (x + (MOD(i, 3) * (s + 8)))
Y = (y + (Mfloor((i / 3)) * (s + 8)))
g = _M.P.pocket[i]
on = (_M.pk0 == i)
m = some(L, function(o)
return ((o.a == i) or (o.b == i))
end)
do
local _t244 = X
local _t245 = Y
local _t246 = s
local _t247 = s
local _t243
if on then
_t243 = _M.PAN2
else
_t243 = "#0d0a14"
end
_M.box(_t244, _t245, _t246, _t247, _t243, (on and "#fff" or (T(m) and _M.GOLD or "#4a4058")))
end
if T(g) then
local d
_M.food(g.k, (X + 3), (Y + 3), (s - 6))
d = _M.left(g)
if T(g.d) then
_M.tx((S(d) .. "일"), ((X + s) - 3), ((Y + s) - 12), 10, (LE(d, 1) and "#ff8f7a" or _M.DIM), "right", _M.INK)
end
else
_M.tx("+", (X + (s / 2)), ((Y + (s / 2)) - 8), 15, "#4a4058", "center")
end
_M.hit(X, Y, s, s, function()
return tap(i)
end)
end
end
i = i + 1
end
end
do
local _t248, _t249 = ITER(L), 0
while _t249 < _t248.n do
local o
o = _t248[_t249]
_t249 = _t249 + 1
do
local c, a, b, mx, my
c = function(i)
return ARR({[0] = ((x + (MOD(i, 3) * (s + 8))) + (s / 2)), (((y + (Mfloor((i / 3)) * (s + 8))) + (s / 2)))}, 2)
end
a = c(o.a)
b = c(o.b)
mx = ((a[0] + b[0]) / 2)
my = ((a[1] + b[1]) / 2)
_M.box((mx - 6), (my - 6), 12, 12, _M.GOLD)
_M.tx("+", mx, (my - 6), 12, _M.INK, "center")
end
end
end
do
return (y + (2 * (s + 8)))
end
end
_M.cookP = function(x, y, w_)
local lw, X, rw, Y, m, L, Z, ks, per, cw
lw = 176
X = ((x + lw) + 8)
rw = ((w_ - lw) - 8)
Y = y
_M.box(x, Y, lw, 62, _M.PAN, "#3a3248")
forEach(ARR({[0] = ARR({[0] = "포만", _M.P.sat, "#ffb84a", "food", "식량 1", (function()
return _M.E.nibble(_M.P)
end)}, 6), (ARR({[0] = "수분", _M.P.hyd, "#6fb6ff", "water", "물 1", (function()
return _M.E.sip(_M.P)
end)}, 6))}, 2), function(q, i)
local a
a = ((Y + 7) + (i * 27))
_M.tx(q[0], (x + 8), (a + 5), 12, _M.FG)
_M.box((x + 36), (a + 4), 62, 13, "#0a0710")
_M.R((x + 38), (a + 6), (58 * Mmin(1, (q[1] / 100))), 9, (LT(q[1], 30) and "#ff5a48" or q[2]))
_M.tx(S(Mround(q[1])), (x + 67), (a + 5), 10, "#fff", "center", _M.INK)
_M.btn(q[4], (x + 104), a, 64, 22, function()
if T(q[5]()) then
_M.A.play("heal")
_M.save()
end
end, OBJ({off = ((not T(_M.P.mats[q[3]])) or LE(100, q[1]))}, _K[9]))
end)
Y = (Y + 66)
m = _M.E.satMul(_M.P)
_M.tx((LT(1, m[0]) and "든든하다: 체력 +6% 공격 +3%" or ((m[0] == 1) and "둘 다 70을 넘기면 힘이 난다" or ("허기: 체력 " .. S(Mround(((m[0] - 1) * 100))) .. "% 공격 " .. S(Mround(((m[1] - 1) * 100))) .. "%"))), (x + 2), Y, 10, (LT(1, m[0]) and _M.MINT or (LT(m[0], 1) and "#ff8f7a" or _M.DIM)))
Y = (Y + 17)
_M.tx("도시락", (x + 2), (Y + 3), 15, _M.FG)
_M.btn("알아서 담기", ((x + lw) - 82), Y, 82, 22, function()
_M.E.autoPack(_M.P)
_M.pk0 = (-1)
_M.A.play("gear")
_M.save()
end)
Y = (Y + 28)
Y = _M.pocketG((x + 10), Y, 46, function(i)
if (T(_M.gk) and T(_M.E.grubN(_M.P, _M.gk))) then
_M.E.packGrub(_M.P, _M.gk, i)
if (not T(_M.E.grubN(_M.P, _M.gk))) then
_M.gk = nil
end
_M.pk0 = (-1)
_M.A.play("gear")
else
if LE(0, _M.pk0) then
if (_M.pk0 == i) then
_M.E.unpack(_M.P, i)
else
_M.E.swapPocket(_M.P, _M.pk0, i)
end
_M.pk0 = (-1)
_M.A.play("gear")
else
if T(_M.P.pocket[i]) then
_M.pk0 = i
_M.A.play("ui")
end
end
end
_M.save()
end)
L = _M.E.pairsOf(_M.P)
if (not TN(LEN(L))) then
Y = _M.pa("어울리는 음식이 맞닿으면 지니는 동안 힘이 된다. 탐사 중에 가방을 열어 꺼내 먹을 수 있다.", (x + 2), Y, (lw - 4), 10, _M.DIM)
end
do
local _t250, _t251 = ITER(L), 0
while _t251 < _t250.n do
local o
o = _t250[_t251]
_t251 = _t251 + 1
do
_M.tx(o.q[2], (x + 2), Y, 12, _M.GOLD)
_M.tx(o.q[4], ((x + lw) - 2), (Y + 1), 10, _M.FG, "right")
Y = (Y + 16)
end
end
end
if LE(0, _M.pk0) then
Y = _M.pa("다른 칸을 누르면 자리를 바꾸고, 다시 누르면 꺼낸다.", (x + 2), (Y + 2), (lw - 4), 10, _M.MINT)
end
Z = y
_M.tx(("음식 창고 " .. S(LEN(_M.P.larder))), X, (Z + 2), 15, _M.FG)
Z = (Z + 21)
ks = filter(Object_keys(_M.D.GRUB), function(k)
return _M.E.grubN(_M.P, k)
end)
per = Mfloor((rw / 40))
if (not TN(LEN(ks))) then
Z = (_M.pa("비어 있다. 자판기, 진열대, 배달 상자에서 음식이 나온다.", X, Z, rw, 12, _M.DIM) + 4)
end
forEach(ks, function(k, i)
local a, b, on, d
a = (X + (MOD(i, per) * 40))
b = (Z + (Mfloor((i / per)) * 40))
on = (_M.gk == k)
d = MminV(UNPACK(map(filter(_M.P.larder, function(g)
return (g.k == k)
end), function(g)
return OR(_M.left(g), 99)
end)))
do
local _t253 = a
local _t254 = b
local _t252
if on then
_t252 = _M.PAN2
else
_t252 = "#0d0a14"
end
_M.box(_t253, _t254, 37, 37, _t252, (on and "#fff" or "#3a3248"))
end
_M.food(k, (a + 2), (b + 2), 32)
_M.tx(S(_M.E.grubN(_M.P, k)), (a + 34), (b + 24), 12, "#fff", "right", _M.INK)
if (d < 99) then
_M.tx((S(d) .. "일"), (a + 3), (b + 2), 10, ((d <= 1) and "#ff8f7a" or "#ffe9d2"), "left", _M.INK)
end
_M.hit(a, b, 38, 38, function()
do
local _t255
if on then
_t255 = nil
else
_t255 = k
end
_M.gk = _t255
end
_M.pk0 = (-1)
_M.A.play("ui")
end)
end)
Z = (Z + (Mceil((LEN(ks) / per)) * 40))
if (T(_M.gk) and (not T(_M.E.grubN(_M.P, _M.gk)))) then
_M.gk = nil
end
if T(_M.gk) then
local g, pr
g = _M.D.GRUB[_M.gk]
pr = join(map(filter(_M.D.PAIRS, function(q)
return ((q[0] == _M.gk) or (q[1] == _M.gk))
end), function(q)
local _t257 = _M.D.GRUB
local _t256
if (q[0] == _M.gk) then
_t256 = q[1]
else
_t256 = q[0]
end
return (S(_t257[_t256].name) .. "(" .. S(q[4]) .. ")")
end), ", ")
_M.box(X, Z, rw, 48, _M.PAN, "#4a4058")
_M.tx(g.name, (X + 8), (Z + 6), 12, _M.GOLD)
_M.tx(("꺼내 먹기: " .. S(g.desc)), ((X + 14) + _M.tw(g.name, 12)), (Z + 7), 10, _M.FG)
_M.pa(("짝꿍: " .. S(pr)), (X + 8), (Z + 22), (rw - 96), 10, _M.DIM)
_M.btn("담기", ((X + rw) - 76), (Z + 18), 68, 24, function()
if T(_M.E.packGrub(_M.P, _M.gk)) then
_M.A.play("gear")
_M.save()
else
_M.A.play("deny")
end
end, OBJ({off = every(_M.P.pocket, function(q)
return q
end), c = _M.CORAL}, _K[45]))
Z = (Z + 53)
end
_M.tx("오늘의 요리", X, (Z + 2), 15, _M.FG)
_M.tx((T(_M.P.dish) and (S(_M.D.DISH[_M.P.dish].name) .. ", 다음 탐사까지 든든하다") or "하루 한 번. 다음 탐사 동안 힘이 된다"), (X + 88), (Z + 6), 10, (T(_M.P.dish) and _M.MINT or _M.DIM))
Z = (Z + 21)
cw = ((rw - 6) / 2)
forEach(Object_keys(_M.D.DISH), function(k, i)
local c, a, b, lk, ok, on, lv, q
c = _M.D.DISH[k]
a = (X + (MOD(i, 2) * (cw + 6)))
b = (Z + (Mfloor((i / 2)) * 76))
lk = LT(_M.P.fac.kitchen, c.k)
ok = _M.E.canCook(_M.P, k)
on = (_M.P.dish == k)
_M.box(a, b, cw, 72, (on and "#1d3a34" or _M.PAN), (on and _M.MINT or (T(ok) and _M.GOLD or "#3a3248")))
if lk then
_M.tx(c.name, (a + 8), (b + 7), 12, "#7a7086")
_M.tx(("부엌 " .. S(c.k) .. "단계부터"), (a + 8), (b + 26), 10, "#7a7086")
do return end
end
lv = _M.E.cookLv(_M.P, k)
_M.tx(c.name, (a + 8), (b + 6), 12, _M.FG)
do
local j
j = 0
while true do
if not LT(j, 2) then break end
do
_M.R((((a + cw) - 20) + (j * 8)), (b + 9), 6, 6, (LT(j, lv) and _M.GOLD or "#41384f"))
end
j = j + 1
end
end
_M.pa((S(c.desc) .. (T(c.share) and " · 함께" or "")), (a + 8), (b + 22), (cw - 14), 10, _M.DIM)
q = (a + 7)
do
local _t258 = Object_keys(c.need)
for _t259 = 0, _t258.n - 1 do
local n = _t258[_t259]
do
_M.food(n, q, (b + 49), 18)
_M.tx((S(_M.E.grubN(_M.P, n)) .. "/" .. S(c.need[n])), (q + 19), (b + 54), 10, (LE(c.need[n], _M.E.grubN(_M.P, n)) and _M.FG or "#ff8f7a"))
q = (q + 40)
end
end
end
do
local _t260 = Object_keys(c.mats)
for _t261 = 0, _t260.n - 1 do
local n = _t260[_t261]
do
_M.ic(_M.D.MICON[n], (q + 1), (b + 51), 13, _M.D.MATS[n].color)
_M.tx(S(c.mats[n]), (q + 16), (b + 54), 10, (LE(c.mats[n], OR(_M.P.mats[n], 0)) and _M.FG or "#ff8f7a"))
q = (q + 27)
end
end
end
if T(ok) then
_M.hit(a, b, cw, 72, function()
if T(_M.E.cookDish(_M.P, k)) then
_M.A.play("level")
_M.save()
end
end)
end
end)
Z = (Z + (6 * 76))
do
return (Mmax(Y, Z) + 4)
end
end
_M.rm = "home"
_M.RMS = ARR({[0] = "farm", "rain", "radio", "bed", "clinic", "kitchen", "door", "bench", ("home")}, 9)
_M.hearts = function(x, y, m)
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
_M.ic(_M.ICON.heart, (x + (i * 11)), y, 10, (LT(i, Mround(m)) and "#ff6a72" or "#41384f"))
end
i = i + 1
end
end
end
_M.campP = function(x, y, w_)
local cw, rh, a, t, kn, live, f, l, hw, X, q
_M.V.nowLook = _M.V.look(_M.P)
cw = Mfloor(((w_ - 8) / 3))
rh = 60
_M.box(x, y, ((cw * 3) + 8), ((rh * 3) + 8), "#1a121e", "#6a4a38")
forEach(_M.RMS, function(k, i)
local X, Y, l, ks
X = ((x + 2) + (MOD(i, 3) * (cw + 2)))
Y = ((y + 2) + (Mfloor((i / 3)) * (rh + 2)))
l = ((k == "home") and 1 or _M.P.fac[k])
do
local _t262
if (k == "home") then
_t262 = slice(concat(ARR({[0] = "*"}, 1), map(filter(_M.P.folk, function(f)
return ((not T(f.w)) and (not LT(0, f.hurt)))
end), function(f)
return f.k
end)), 0, 4)
else
_t262 = map(_M.E.folkAt(_M.P, k), function(f)
return f.k
end)
end
ks = _t262
end
_M.pic(((("rm" .. S(k)) .. S(cw)) .. S(_M.P.char)), X, Y, cw, rh, function(c)
return _M.V.den(c, k, l, ks, _M.clock, _M.P)
end, true)
_M.tx(((k == "home") and "거실" or _M.D.FACILITIES[k].name), (X + 5), (Y + 3), 12, "#fff", "left", _M.INK)
if (k ~= "home") then
do
local j
j = 0
while true do
if not LT(j, 3) then break end
do
_M.R((((X + cw) - 27) + (j * 8)), (Y + 5), 6, 6, (LT(j, l) and _M.MINT or "rgba(10,8,16,.7)"))
end
j = j + 1
end
end
end
if (((k ~= "home") and LT(l, 3)) and T(_M.E.canPay(_M.P, _M.D.FACILITIES[k].cost[l]))) then
_M.box(((X + cw) - 11), ((Y + rh) - 11), 7, 7, _M.CORAL)
end
if ((k == "home") and (not T(_M.P.said))) then
_M.box(((X + cw) - 11), ((Y + rh) - 11), 7, 7, _M.CORAL)
end
if (((_M.rm == k) and (k ~= "kitchen")) and (k ~= "bench")) then
_M.R(X, Y, cw, 2, "#fff")
_M.R(X, ((Y + rh) - 2), cw, 2, "#fff")
_M.R(X, Y, 2, rh, "#fff")
_M.R(((X + cw) - 2), Y, 2, rh, "#fff")
end
if ((k == "kitchen") or (k == "bench")) then
_M.tx(((k == "kitchen") and "요리하기 ▶" or "만들기 ▶"), (X + 5), ((Y + rh) - 14), 10, "#ffe08a", "left", _M.INK)
end
if (((k == "kitchen") and (not T(_M.P.dish))) and T(_M.dots.cook)) then
_M.box(((X + cw) - 11), ((Y + rh) - 11), 7, 7, _M.CORAL)
end
_M.hit(X, Y, cw, rh, function()
if (k == "kitchen") then
_M.view = "cook"
else
if (k == "bench") then
_M.view = "craft"
else
_M.rm = k
end
end
_M.A.play("ui")
end)
end)
y = (y + ((rh * 3) + 12))
a = _M.E.defence(_M.P)
t = _M.E.threat(_M.P)
kn = _M.E.raidKnown(_M.P)
live = (LE(1, _M.E.cleared(_M.P)) and LE(2, _M.P.stats.runs))
do
local _t264 = x
local _t265 = y
local _t266 = w_
local _t267 = _M.PAN
local _t263
if (T(live) and LE(_M.P.raid.d, 1)) then
_t263 = _M.CORAL
else
_t263 = "#3a3248"
end
_M.box(_t264, _t265, _t266, 30, _t267, _t263)
end
_M.tx((T(live) and (T(kn) and (LE(_M.P.raid.d, 1) and "오늘 밤 습격이 온다" or (S(_M.P.raid.d) .. "일 뒤 습격 예상")) or "습격 날짜를 모른다(감청기 필요)") or "아직 이곳을 아는 놈들은 없다"), (x + 10), (y + 9), 12, ((T(live) and LE(_M.P.raid.d, 1)) and "#ff8f7a" or _M.FG))
if T(live) then
_M.tx(("방어 " .. S(a)), (x + 200), (y + 9), 12, (LE(t, a) and _M.MINT or "#ff8f7a"))
_M.tx(("위협 " .. S(t)), (x + 256), (y + 9), 12, _M.DIM)
end
_M.cbtn((T(_M.P.bar) and "바리케이드 있음" or "바리케이드 +3"), OBJ({scrap = 4}, _K[46]), ((x + w_) - 152), (y + 4), 146, 22, function()
if T(_M.E.barricade(_M.P)) then
_M.A.play("gear")
_M.save()
end
end, (not (not T(_M.P.bar))))
y = (y + 35)
if (_M.rm == "home") then
local bw
_M.box(x, y, w_, 24, _M.PAN, "#3a3248")
_M.tx("오늘 밤 방송", (x + 10), (y + 6), 12, _M.FG)
_M.tx((T(_M.P.said) and (S(_M.D.SAY[_M.P.said].name) .. " 내보냈다") or "하루 한 번, 무슨 말을 할까"), (x + 90), (y + 7), 10, (T(_M.P.said) and _M.MINT or _M.DIM))
_M.tx(("청취자 " .. S(_M.P.listen) .. "명"), ((x + w_) - 10), (y + 6), 12, _M.GOLD, "right")
y = (y + 28)
bw = ((w_ - 6) / 2)
forEach(Object_keys(_M.D.SAY), function(k, i)
local q
q = _M.D.SAY[k]
_M.btn(q.name, (x + (MOD(i, 2) * (bw + 6))), (y + (Mfloor((i / 2)) * 43)), bw, 38, function()
local n
n = _M.E.airSay(_M.P, k)
if (n == nil) then
do return end
end
_M.A.play("radio")
_M.save()
end, OBJ({off = (not (not T(_M.P.said))), sub = q.desc, c = ((_M.P.said == k) and _M.PAPER or nil)}, _K[47]))
end)
y = (y + 90)
_M.tx(("이웃 " .. S(LEN(_M.P.folk)) .. "/" .. S(_M.E.folkCap(_M.P))), (x + 2), y, 15, _M.FG)
_M.tx("침상을 늘리면 더 함께 살 수 있다. 하루에 식량을 하나씩 먹는다", (x + 78), (y + 4), 10, _M.DIM)
y = (y + 20)
if (not TN(LEN(_M.P.folk))) then
y = (_M.pa("아직 혼자다. 방송으로 “우리 여기 있어요”라고 말하면 누군가 찾아온다.", (x + 2), y, w_, 12, _M.DIM) + 6)
end
do
local _t268, _t269 = ITER(_M.P.folk), 0
while _t269 < _t268.n do
local f
f = _t268[_t269]
_t269 = _t269 + 1
do
local F
F = _M.D.FOLK[f.k]
_M.box(x, y, w_, 46, _M.PAN, "#3a3248")
_M.pic(("fk" .. S(f.k)), (x + 4), (y + 3), 40, 40, function(c)
return _M.V.folk(c:getContext("2d"), f.k, 18, 84, 1.12, 1.2)
end)
_M.tx(F.name, (x + 52), (y + 6), 12, _M.FG)
_M.tx((S(F.was) .. " · 특기 " .. S(_M.D.FACILITIES[F.job].name)), (x + 100), (y + 7), 10, _M.DIM)
_M.hearts((x + 52), (y + 25), f.m)
_M.tx((LT(0, f.hurt) and ("다쳤다. " .. S(f.hurt) .. "일 쉬어야 한다") or (T(f.w) and (S(_M.D.FACILITIES[f.w].name) .. "에서 일한다" .. ((F.job == f.w) and " (특기, 두 배)" or "")) or "쉬는 중. 방을 눌러 일을 맡긴다")), (x + 114), (y + 26), 10, (T(f.w) and _M.MINT or _M.DIM))
if LT(0, f.s) then
_M.btn("한 말", ((x + w_) - 58), (y + 11), 50, 24, function()
return _M.tell(F.name, F.say[(f.s - 1)], _M.closeM, "닫기")
end)
end
y = (y + 50)
end
end
end
if (T(_M.P.goals) or T(_M.P.grave)) then
local G
G = _M.D.GOAL[_M.P.char]
if T(_M.P.goals) then
_M.tx((S(G.name) .. " " .. S(_M.P.goals) .. "번 해냈다"), (x + 2), (y + 2), 12, _M.GOLD)
y = (y + 18)
forEach(_M.D.GOALN, function(n, i)
if LE(n, _M.P.goals) then
y = (_M.pa(G.log[i], (x + 2), y, (w_ - 4), 10, _M.DIM) + 3)
end
end)
end
if T(_M.P.grave) then
y = (_M.pa((S(_M.D.ZONES[_M.P.grave.zi].name) .. "에 쓰러졌던 내가 남아 있다. 이기면 잃은 물건을 되찾는다."), (x + 2), (y + 2), (w_ - 4), 12, "#a8ff8a") + 4)
end
end
do
return y
end
end
f = _M.D.FACILITIES[_M.rm]
l = _M.P.fac[_M.rm]
hw = ((w_ - 6) / 2)
_M.box(x, y, hw, 104, _M.PAN, "#3a3248")
_M.tx(f.name, (x + 10), (y + 7), 15, _M.FG)
_M.tx(("지금: " .. S(f.desc[l])), (x + 10), (y + 28), 12, _M.DIM)
if LT(l, f.max) then
_M.tx(("다음: " .. S(f.desc[(l + 1)])), (x + 10), (y + 45), 12, "#d8f5ec")
_M.cbtn("높이기", f.cost[l], (x + 8), (y + 72), (hw - 16), 25, function()
if T(_M.E.upgradeFacility(_M.P, _M.rm)) then
_M.A.play("level")
_M.save()
end
end)
else
_M.tx("다 갖췄다", (x + 10), (y + 78), 12, _M.MINT)
end
X = ((x + hw) + 6)
_M.box(X, y, hw, Mmax(104, (48 + (LEN(_M.P.folk) * 27))), _M.PAN, "#3a3248")
_M.tx("일 맡기기", (X + 10), (y + 7), 12, _M.FG)
_M.tx(_M.D.WORK[_M.rm], (X + 10), (y + 24), 10, _M.DIM)
q = (y + 40)
if (not TN(LEN(_M.P.folk))) then
_M.pa("함께 사는 이웃이 없다. 거실에서 방송을 해 보자.", (X + 10), q, (hw - 20), 10, _M.DIM)
end
do
local _t270, _t271 = ITER(_M.P.folk), 0
while _t271 < _t270.n do
local g
g = _t270[_t271]
_t271 = _t271 + 1
do
local F, on
F = _M.D.FOLK[g.k]
on = (g.w == _M.rm)
_M.btn((S(F.name) .. ((F.job == _M.rm) and " (특기)" or "")), (X + 8), q, (hw - 16), 24, function()
_M.E.assign(_M.P, g.k, _M.rm)
_M.A.play("gear")
_M.save()
end, OBJ({c = (on and _M.PAPER or nil), tc = (on and _M.INK or ((F.job == _M.rm) and _M.GOLD or nil))}, _K[41]))
q = (q + 27)
end
end
end
do
return (y + Mmax(108, (52 + (LEN(_M.P.folk) * 27))))
end
end
_M.morning = function(next)
local L
do
local _t272 = _M.P.report
if not T(_t272) then
_t272 = ARR({}, 0)
end
L = _t272
end
_M.P.report = 0
if ((not TN(LEN(L))) or LT(_M.P.stats.runs, 1)) then
do
return _M.guestM(next)
end
end
_M.save()
_M.open(function()
local w_, x, y, lo
w_ = Mmin(520, (_M.W - 40))
x = ((_M.W - w_) / 2)
_M.box(x, 26, w_, 268, _M.PAPER, "#a8979f")
_M.tx((S((_M.P.day + 40)) .. "일째 아침"), (_M.W / 2), 36, 24, "#2a1d2c", "center")
y = 72
do
local _t273, _t274 = ITER(L), 0
while _t274 < _t273.n do
local q
q = _t273[_t274]
_t274 = _t274 + 1
do
_M.R((x + 16), (y + 4), 6, 6, (ARR({[0] = "#8a7a88", "#1b7a5a", ("#c5301f")}, 3))[q.c])
y = (_M.pa(q.t, (x + 30), y, (w_ - 46), 12, ((q.c == 2) and "#a5281a" or "#2a1d2c")) + 5)
end
end
end
lo = (LT(_M.P.sat, 30) or LT(_M.P.hyd, 30))
_M.tx(("포만 " .. S(Mround(_M.P.sat)) .. " · 수분 " .. S(Mround(_M.P.hyd)) .. (T(lo) and ". 부엌에서 챙겨 먹자" or "")), (_M.W / 2), 272, 12, (T(lo) and "#c5301f" or "#6a5564"), "center")
_M.btn("하루를 시작한다", ((_M.W / 2) - 110), 306, 220, 38, _M.guard(function()
_M.closeM()
_M.guestM(next)
end), OBJ({c = _M.CORAL, sz = 15}, _K[2]))
end, OBJ({solid = 1}, _K[29]))
_M.A.play("ui")
end
_M.guestM = function(next)
local k, F, cap, fullH
k = _M.P.guest
if (not T(k)) then
do
return _M.talkM(next)
end
end
F = _M.D.FOLK[k]
cap = _M.E.folkCap(_M.P)
fullH = LE(cap, LEN(_M.P.folk))
_M.A.play("radio")
_M.open(function(t)
local x, w_, y, ok
_M.R(0, 0, _M.W, _M.H, "#0d0912")
_M.pic(("gs" .. S(_M.W)), 0, 0, _M.W, 250, function(c)
return _M.V.den(c, "door", Mmax(1, _M.P.fac.door), ARR({}, 0), t, _M.P)
end)
_M.pic(("gf" .. S(k)), ((_M.W * 0.3) - 90), 40, 180, 204, function(c)
local q
q = c:getContext("2d")
q:clearRect(0, 0, 180, 204)
_M.V.folk(q, k, 90, 200, 2.1, t)
end, true)
x = (_M.W * 0.46)
w_ = ((_M.W - x) - 20)
_M.tx("문을 두드리는 소리", x, 40, 24, "#fff", "left", "#c51f1a")
_M.tx((S(F.name) .. ", " .. S(F.age) .. "세. " .. S(F.was)), x, 74, 15, _M.GOLD, "left", _M.INK)
y = (_M.pa(F.hi, x, 98, w_, 15, "#fff") + 8)
_M.box((x - 6), (y - 4), (w_ + 12), 53, "rgba(12,8,18,.9)", "#4a4058")
_M.tx(("특기 " .. S(_M.D.FACILITIES[F.job].name) .. ": " .. S(_M.D.WORK[F.job]) .. ", 두 배"), (x + 2), (y + 3), 12, _M.MINT)
_M.tx(("함께 나가면: " .. S(_M.D.PAL[k])), (x + 2), (y + 19), 10, "#ffe08a")
y = (y + 13)
_M.tx((fullH and "침상이 모자란다. 침상을 늘려야 함께 살 수 있다" or "하루에 식량을 하나씩 먹는다"), (x + 2), (y + 19), 10, (fullH and "#ff8f7a" or _M.DIM))
_M.btn("함께 살자", ((_M.W / 2) - 232), 290, 226, 46, _M.guard(function()
if T(_M.E.takeIn(_M.P, k)) then
_M.A.play("level")
_M.save()
_M.closeM()
_M.talkM(next)
end
end), OBJ({off = fullH, c = _M.CORAL, sz = 15}, _K[48]))
ok = LE(2, _M.P.mats.food)
_M.btn("먹을 것을 주고 보낸다", ((_M.W / 2) + 6), 290, 226, 46, _M.guard(function()
if ok then
_M.P.mats.food = (_M.P.mats.food - 2)
_M.P.listen = (_M.P.listen + 4)
end
_M.P.guest = ""
_M.save()
_M.closeM()
_M.talkM(next)
end), OBJ({sub = (ok and "식량 2 · 소문이 퍼져 청취자 +4" or "줄 것이 없다. 그냥 돌려보낸다")}, _K[49]))
end, OBJ({solid = 1}, _K[29]))
end
_M.talkM = function(next)
local q
q = _M.E.folkTalk(_M.P)
if (not T(q)) then
do
return next()
end
end
if T(q.gift) then
_M.P.rerolls = (_M.P.rerolls + 2)
_M.P.mats.parts = (_M.P.mats.parts + 4)
end
_M.save()
_M.tell(_M.D.FOLK[q.f.k].name, (S(q.t) .. (T(q.gift) and "\n\n작은 꾸러미를 건넨다. 다시 뽑기 2, 부품 4" or "")), next, "듣는다")
end
_M.wayN = nil
_M.wayT = function(id)
return (_M.D.WAY[id].z ~= nil)
end
_M.chk = function(x, y)
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
_M.R((x + i), ((y + 3) + i), 2, 2, "#fff")
end
i = i + 1
end
end
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
_M.R(((x + 3) + i), ((y + 5) - i), 2, 2, "#fff")
end
i = i + 1
end
end
end
_M.againM = function()
local pk
pk = ARR({}, 0)
_M.A.play("radio")
_M.open(function()
local y0, n, cw, x0, Y
_M.R(0, 0, _M.W, _M.H, "#0b0712")
y0 = _M.head("다시, 41일째", "세 가지를 골라 가져간다. 도감, 무기 숙련, 되찾은 기억은 그냥 남는다", 10)
n = _M.D.CYCLE.keep
cw = Mmin(300, ((_M.W - 30) / 2))
x0 = (((_M.W / 2) - cw) - 4)
forEach(_M.D.LEGACY, function(q, i)
local on, no, g, X, Y
on = includes(pk, q.id)
no = (includes(ARR({[0] = "melee", "gun", ("armor")}, 3), q.id) and (not T(_M.E.gearOf(_M.P, q.id))))
do
local _t276
if T(no) then
_t276 = nil
else
local _t275
if includes(ARR({[0] = "melee", "gun", ("armor")}, 3), q.id) then
_t275 = _M.E.gearOf(_M.P, q.id)
else
_t275 = nil
end
_t276 = _t275
end
g = _t276
end
X = (x0 + (MOD(i, 2) * (cw + 8)))
Y = ((y0 + 6) + (Mfloor((i / 2)) * 62))
_M.box(X, Y, cw, 56, (T(on) and "#3a2a18" or _M.PAN), (T(on) and _M.GOLD or "#4a4058"))
_M.tx((S(q.name) .. (T(g) and (" · " .. S(_M.gname(g))) or "")), (X + 10), (Y + 8), 15, (T(no) and _M.DIM or (T(on) and _M.GOLD or "#fff")))
_M.pa((T(no) and "지금 가진 것이 없다" or q.desc), (X + 10), (Y + 30), (cw - 20), 12, _M.DIM)
if T(on) then
_M.chk(((X + cw) - 18), (Y + 8))
end
_M.hit(X, Y, cw, 56, function()
local k
if T(no) then
do return end
end
k = indexOf(pk, q.id)
if LE(0, k) then
splice(pk, k, 1)
else
if LT(LEN(pk), n) then
push(pk, q.id)
end
end
_M.A.play("ui")
end)
end)
Y = (y0 + 198)
_M.pa((S((_M.P.cyc + 2)) .. "회차에서는 적이 더 세고, 강 건너 감염자가 남쪽에도 나온다. 구역마다 이변이 하나씩 있고, 우두머리는 서로의 기술을 섞어 쓴다. 우두머리를 이기면 그 사람의 기억을 되찾는다."), ((_M.W / 2) - cw), Y, (cw * 2), 12, "#ffe9d2", "center")
_M.btn("아직 남는다", ((_M.W / 2) - 184), (_M.H - 46), 180, 36, _M.guard(_M.closeM))
_M.btn((LT(LEN(pk), n) and (S((n - LEN(pk))) .. "가지 더 고른다") or "돌아간다"), ((_M.W / 2) + 4), (_M.H - 46), 180, 36, function()
if LT(LEN(pk), n) then
do return end
end
_M.ask("41일째로 돌아갈까?", ("고른 셋과 도감, 숙련, 기억만 남는다. 지금 " .. S(_M.D.CHARS[_M.P.char].name) .. "의 레벨, 장비, 은신처, 동료는 사라진다. 웹에서는 첫 화면의 ‘기록 지키기’에서 이전 기록으로 되돌릴 수 있다."), "돌아간다", function()
local q
q = _M.E.nextLife(_M.P, pk)
_M.S_.slots[_M.P.char] = q
_M.P = q
_M.side = 0
_M.wayN = nil
_M.nodeN = "tunnel"
_M.save()
_M.closeM()
_M.home()
_M.tab = "go"
_M.A.play("level")
_M.tell((S((q.cyc + 1)) .. "회차 · 다시 41일째"), "눈을 뜨자 무전기가 지직거렸다. 처음 듣는 신호가 아니다. 이번에는 저쪽에서 먼저 내 이름을 불렀다.", function()
_M.closeM()
_M.after()
end, "일어난다")
end)
end, OBJ({c = _M.CORAL, off = LT(LEN(pk), n), sz = 15}, _K[50]))
end, OBJ({solid = 1}, _K[29]))
end
_M.reP = function(x, y, w_)
local d, z, md, n, cw
if (not T(_M.P.done2)) then
do
return y
end
end
_M.box(x, y, w_, 56, "#2a1420", _M.CORAL)
_M.tx("새로 시작", (x + 10), (y + 7), 15, "#ffb8a6")
_M.tx((S((_M.P.cyc + 2)) .. "회차 · 되찾은 기억 " .. S(_M.E.memN(_M.P)) .. "/11"), (x + 88), (y + 10), 12, _M.FG)
_M.tx("셋을 가지고 41일째로. 적 배치와 우두머리 기술이 달라진다", (x + 10), (y + 31), 12, "#ffe9d2")
_M.btn("돌아간다", ((x + w_) - 104), (y + 12), 96, 32, _M.againM, OBJ({c = _M.CORAL, sz = 15}, _K[2]))
y = (y + 61)
d = _M.E.daily(_M.P)
z = _M.D.ZONES[d.i]
md = join(map(d.mods, function(k)
return _M.D.DEEP_MODS[k].name
end), ", ")
_M.box(x, y, w_, 62, "#2a1c10", _M.GOLD)
_M.tx("오늘의 의뢰", (x + 10), (y + 7), 15, _M.GOLD)
_M.tx((S(_M.D.BOSSES[z.boss].name) .. " · " .. S(z.name)), (x + 104), (y + 10), 12, _M.FG)
_M.tx((S(md) .. ". 이기면 다시 뽑기 3, 성장 점수 1, 전설 확률 40%"), (x + 10), (y + 30), 10, "#ffe9d2")
_M.tx((T(d.done) and "내일 다시 온다" or ("Lv " .. S(_M.E.reZone(_M.P, d.i).lv))), (x + 10), (y + 45), 10, _M.DIM)
do
local _t278 = (T(d.done) and "끝냈다" or "받는다")
local _t279 = ((x + w_) - 104)
local _t280 = (y + 16)
local _t277
if T(d.done) then
_t277 = nil
else
_t277 = _M.CORAL
end
_M.btn(_t278, _t279, _t280, 96, 32, function()
return _M.go_(d.i, OBJ({re = 1, daily = 1, mods = d.mods}, _K[51]))
end, OBJ({c = _t277, off = d.done, sz = 15}, _K[50]))
end
y = (y + 67)
_M.tx("우두머리 재대결", (x + 2), (y + 3), 15, _M.GOLD)
_M.tx("이길 때마다 한 단계씩 세지고 좋은 장비가 나온다", (x + 126), (y + 7), 10, _M.DIM)
y = (y + 24)
n = 3
cw = ((w_ - ((n - 1) * 4)) / n)
forEach(_M.D.ZONES, function(q, i)
local X, Y, ok, l
X = (x + (MOD(i, n) * (cw + 4)))
Y = (y + (Mfloor((i / n)) * 45))
ok = _M.P.zones[q.id].boss
l = _M.E.repOf(_M.P, i)
_M.btn((T(ok) and (S(_M.D.BOSSES[q.boss].name) .. ((q.boss == "skipper") and "·항해사" or "")) or "???"), X, Y, cw, 41, function()
return _M.go_(i, OBJ({re = 1}, _K[52]))
end, OBJ({off = (not T(ok)), sub = (T(ok) and (S((l + 1)) .. "단계") or "아직 못 만났다"), sz = 12}, _K[53]))
end)
do
return ((y + (Mceil((LEN(_M.D.ZONES) / n)) * 45)) + 4)
end
end
_M.shopP = function(x, y, w_)
local l, cw, h
l = _M.E.shopOf(_M.P)
if (not TN(LEN(l))) then
do
return y
end
end
cw = ((w_ - 8) / 3)
h = 74
_M.tx("북쪽 상인", (x + 2), (y + 3), 15, _M.GOLD)
_M.tx("날마다 세 가지를 들고 다리를 건너온다", (x + 84), (y + 7), 10, _M.DIM)
y = (y + 24)
forEach(l, function(q, i)
local X, got
X = (x + (i * (cw + 4)))
got = _M.P.shop.got[q.id]
_M.box(X, y, cw, h, _M.PAN, (T(got) and "#3a3248" or _M.GOLD))
_M.pa(q.name, (X + 8), (y + 8), (cw - 16), 12, (T(got) and _M.DIM or _M.FG))
if T(got) then
_M.tx("샀다", (X + (cw / 2)), (y + 48), 12, _M.MINT, "center")
else
_M.cbtn("산다", q.cost, (X + 5), (y + 43), (cw - 10), 25, function()
local r
r = _M.E.shopBuy(_M.P, q.id)
if (not T(r)) then
do return end
end
_M.A.play((T(r.g) and "gear" or "loot"))
_M.save()
if T(r.g) then
_M.tell("물건을 받았다", (S(_M.D.RARITY[r.g.rar].name) .. " " .. S(_M.gname(r.g)) .. "\n" .. S(_M.gearLine(r.g))), function()
return _M.closeM()
end, "좋다")
end
end)
end
end)
do
return ((y + h) + 6)
end
end
_M.northMap = function(x, y, w_)
local mh, N, X, Y, zi, ks
mh = 150
N = _M.D.NORTHMAP
X = function(n)
return ((x + 30) + (((n.x - 0.6) * (w_ - 60)) / 6.4))
end
Y = function(n)
return ((y + 78) + (n.y * 46))
end
zi = function(id)
return findIndex(_M.D.ZONES, function(z)
return (z.id == id)
end)
end
ks = Object_keys(N)
_M.box(x, y, w_, mh, "#d8c8a2", "#6a5238")
_M.pic(("npaper" .. S(Mround(w_))), (x + 2), (y + 2), (w_ - 4), (mh - 4), function(c)
return _M.V.northPaper(c)
end)
do
local i
i = 1
while true do
if not LT(i, LEN(ks)) then break end
do
local a, b, on
a = N[ks[(i - 1)]]
b = N[ks[i]]
do
local _t281 = ((not T(a.lock)) and _M.P.zones[ks[(i - 1)]].boss)
if T(_t281) then
_t281 = (not T(b.lock))
end
on = _t281
end
do
local k
k = 0
while true do
if not LT(k, 18) then break end
do
local q
q = ((k + (T(on) and MOD((_M.clock * 2), 1) or 0)) / 18)
_M.R(((X(a) + ((X(b) - X(a)) * q)) - 1), ((Y(a) + ((Y(b) - Y(a)) * q)) - 1), 3, 3, (T(on) and "#d8321f" or "rgba(96,66,38,.5)"))
end
k = k + 1
end
end
end
i = i + 1
end
end
do
local _t282 = Object_keys(_M.D.NSPOT)
for _t283 = 0, _t282.n - 1 do
local id = _t282[_t283]
do
local n, l
n = _M.D.NSPOT[id]
l = ARR({[0] = N[n.after[0]], n, (N[n.to])}, 3)
do
local j
j = 0
while true do
if not LT(j, 2) then break end
do
do
local k
k = 0
while true do
if not LT(k, 9) then break end
do
local q
q = (k / 9)
_M.R(((X(l[j]) + ((X(l[(j + 1)]) - X(l[j])) * q)) - 1), ((Y(l[j]) + ((Y(l[(j + 1)]) - Y(l[j])) * q)) - 1), 2, 2, ((_M.P.picks[id] ~= nil) and "#d8321f" or "rgba(96,66,38,.6)"))
end
k = k + 1
end
end
end
j = j + 1
end
end
end
end
end
do
local _t284, _t285 = ITER(ks), 0
while _t285 < _t284.n do
local id
id = _t284[_t285]
_t285 = _t285 + 1
do
local n, cx, cy, i, z, ok, g, on, k
n = N[id]
cx = X(n)
cy = Y(n)
i = zi(id)
do
local _t286
if LE(0, i) then
_t286 = _M.D.ZONES[i]
else
_t286 = nil
end
z = _t286
end
ok = ((not (not T(z))) and _M.E.zoneOpen(_M.P, i))
do
local _t287 = ok
if T(_t287) then
_t287 = _M.P.zones[id].boss
end
g = _t287
end
on = (_M.nodeN == id)
k = ((T(ok) and (not T(g))) and (1 + (Msin((_M.clock * 5)) * 0.5)) or 0)
_M.box(((cx - 31) - k), ((cy - 22) - k), (62 + (k * 2)), (42 + (k * 2)), (on and "#fff" or (T(g) and "#d8321f" or (T(ok) and "#fff3d0" or "#7a6248"))))
if T(z) then
_M.u.globalAlpha = (T(ok) and 1 or 0.55)
_M.pic(("wz" .. S(i)), (cx - 29), (cy - 20), 58, 38, function(c)
return _M.V.thumb(c, i)
end)
_M.u.globalAlpha = 1
else
_M.R((cx - 29), (cy - 20), 58, 38, "#4a3e34")
_M.tx("?", cx, (cy - 12), 24, "#a08a68", "center")
end
if T(g) then
_M.box((cx + 16), (cy - 28), 17, 14, "#d8321f")
_M.chk((cx + 20), (cy - 25))
end
do
local _t288
if T(z) then
_t288 = z.name
else
_t288 = n.name
end
_M.tx(_t288, cx, (cy + 21), 10, "#1d1218", "center", "#efe2c0")
end
_M.hit((cx - 34), (cy - 26), 68, 60, function()
_M.nodeN = id
_M.A.play("ui")
end)
end
end
end
do
local _t289 = Object_keys(_M.D.NSPOT)
for _t290 = 0, _t289.n - 1 do
local id = _t289[_t290]
do
local n, cx, cy, o, g, on, r
n = _M.D.NSPOT[id]
cx = X(n)
cy = Y(n)
o = _M.E.nspotOpen(_M.P, id)
g = (_M.P.picks[id] ~= nil)
on = (_M.nodeN == id)
r = (9 + ((T(o) and (not g)) and (1 + Msin((_M.clock * 5))) or 0))
_M.box(((cx - r) - 2), ((cy - r) - 2), ((r * 2) + 4), ((r * 2) + 4), (on and "#fff" or "#4a3626"))
_M.box((cx - r), (cy - r), (r * 2), (r * 2), (g and "#d8321f" or (T(o) and _M.GOLD or "#a08a68")))
if g then
_M.chk((cx - 4), (cy - 4))
else
_M.tx("?", (cx + 1), (cy - 7), 12, "#2a1c14", "center")
end
_M.hit((cx - 16), (cy - 16), 32, 32, function()
_M.nodeN = id
_M.A.play("ui")
end)
end
end
end
y = (y + (mh + 4))
if T(_M.D.NSPOT[_M.nodeN]) then
local id, sp, o, pk, ps, ih, bx
id = _M.nodeN
sp = _M.D.SPOTS[id]
o = _M.E.nspotOpen(_M.P, id)
pk = _M.P.picks[id]
ps = _M.P.pass[id]
ih = 82
bx = ((x + w_) - 138)
_M.box(x, y, w_, ih, _M.PAN, "#4a4058")
_M.tx(sp.name, (x + 10), (y + 7), 15, _M.GOLD)
if (pk ~= nil) then
local c
c = _M.E.spotOf(_M.P, id, pk)
_M.pa((S(c.label) .. ". " .. S(c.res)), (x + 10), (y + 28), (w_ - 20), 12, _M.DIM)
_M.tx(_M.rewT(c), (x + 10), ((y + ih) - 17), 12, _M.MINT)
else
local q
q = _M.pa(sp.text, (x + 10), (y + 27), (w_ - 156), 12, _M.DIM)
_M.tx((T(ps) and "돌파했다. 하나를 고른다" or ("Lv " .. S(_M.D.NSPOT[id].lv) .. " · 길목 대장 " .. S(_M.D.MINI[id].cap))), (x + 10), Mmin(((y + ih) - 17), (q + 2)), 12, "#ffe08a")
do
local _t293 = ((not T(o)) and "아직 갈 수 없다" or (T(ps) and "무엇을 할까" or "길목을 돌파한다"))
local _t294 = bx
local _t295 = (y + 22)
local _t292
if T(o) then
_t292 = _M.CORAL
else
_t292 = nil
end
_M.btn(_t293, _t294, _t295, 130, 40, function()
local _t291
if T(ps) then
_t291 = _M.spotM(id)
else
_t291 = _M.go_(_M.D.MINI[id].z, OBJ({mini = id}, _K[54]))
end
return _t291
end, OBJ({c = _t292, off = (not T(o)), sz = 15}, _K[50]))
end
end
y = (y + (ih + 5))
else
local n, i, z0, ih, bx
n = N[_M.nodeN]
i = zi(_M.nodeN)
do
local _t296
if LE(0, i) then
_t296 = _M.D.ZONES[i]
else
_t296 = nil
end
z0 = _t296
end
ih = 82
bx = ((x + w_) - 138)
_M.box(x, y, w_, ih, _M.PAN, "#4a4058")
if (not T(z0)) then
_M.tx(n.name, (x + 10), (y + 8), 15, _M.FG)
_M.pa("아직 길이 이어지지 않았다.", (x + 10), (y + 30), (w_ - 20), 12, _M.DIM)
else
local z, ok, b, r, X0, q, two
z = _M.E.zone(_M.P, i)
ok = _M.E.zoneOpen(_M.P, i)
b = _M.P.zones[z.id].boss
r = (z.lv - _M.P.lv)
_M.tx(z.name, (x + 10), (y + 7), 15, "#fff")
X0 = ((x + 18) + _M.tw(z.name, 15))
_M.box(X0, (y + 7), 40, 15, "#fff")
_M.tx(("Lv " .. S(z.lv)), (X0 + 20), (y + 9), 12, _M.INK, "center")
X0 = (X0 + 45)
if (r > 0) then
_M.box(X0, (y + 7), ((r > 2) and 58 or 32), 15, _M.CORAL)
_M.tx(((r > 2) and "매우 위험" or "위험"), (X0 + ((r > 2) and 29 or 16)), (y + 9), 12, _M.INK, "center")
end
q = _M.pa(_M.wtx(z.id), (x + 10), (y + 27), (w_ - 156), 12, _M.DIM)
if (T(_M.E.isSecond(_M.P, z.id)) and (not T(b))) then
_M.tx("나중에 와서 더 세졌다", (X0 + ((r > 2) and 64 or ((r > 0) and 38 or 0))), (y + 10), 10, "#ffb8a6")
end
two = _M.D.BOSSES[z.boss]
_M.tx((T(b) and "확보함 · 정예가 지킨다" or ("우두머리 " .. S(two.name) .. ((z.boss == "skipper") and "과 항해사" or "") .. " · " .. S(z.big))), (x + 10), (q + 1), 12, (T(b) and _M.MINT or "#ffb8a6"))
forEach(slice(sort(Object_entries(z.loot), function(a, b2)
return (b2[1] - a[1])
end), 0, 4), function(m, k)
return _M.ic(_M.D.MICON[m[0]], ((x + 10) + (k * 18)), ((y + ih) - 17), 14, _M.D.MATS[m[0]].color)
end)
do
local _t298 = (T(ok) and (T(b) and "다시 뒤지러 간다" or ((z.id == "span") and "셋이 함께 간다" or "강을 건넌다")) or ((z.id == "span") and "다리를 다 놓아야 한다" or "아직 갈 수 없다"))
local _t299 = bx
local _t300 = (y + 22)
local _t297
if T(ok) then
_t297 = _M.CORAL
else
_t297 = nil
end
_M.btn(_t298, _t299, _t300, 130, 40, function()
return _M.orders(i)
end, OBJ({c = _t297, off = (not T(ok)), sz = 15}, _K[50]))
end
end
y = (y + (ih + 5))
end
do
local B, n, b, why, ih, bw
B = _M.D.BRIDGE
n = _M.P.bridge
b = B[n]
why = _M.E.bridgeWhy(_M.P)
ih = 104
_M.box(x, y, w_, ih, _M.PAN, "#4a4058")
_M.tx("끊긴 다리", (x + 10), (y + 7), 15, _M.GOLD)
_M.tx((S(n) .. "/5단계"), ((x + w_) - 10), (y + 9), 12, _M.FG, "right")
_M.pic((("bridge" .. S(n)) .. S(Mround(w_))), (x + 8), (y + 27), (w_ - 16), 34, function(c)
return _M.V.bridge(c, n)
end)
bw = ((w_ - 16) / 5)
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
_M.tx(B[i].name, ((x + 8) + (bw * (i + 0.5))), (y + 62), 10, (LT(i, n) and _M.MINT or (((i == n) and (not T(B[i].lock))) and "#fff" or "#6f667b")), "center")
end
i = i + 1
end
end
if (why == "end") then
_M.tx("다리가 이어졌다. 남쪽과 북쪽이 오간다", (x + 10), (y + 82), 12, _M.DIM)
else
_M.tx((S(b.name) .. ": " .. S(b.gain)), (x + 10), (y + 82), 12, _M.FG)
if (why == "big") then
_M.tx((S(b.big) .. " 필요"), ((x + w_) - 10), (y + 82), 12, "#ffb8a6", "right")
else
_M.cbtn("놓는다", b.cost, ((x + w_) - 190), (y + 76), 182, 24, function()
if T(_M.E.bridgeUp(_M.P)) then
_M.A.play("level")
_M.save()
_M.tell((S(b.name) .. "을 놓았다"), b.gain, function()
return _M.closeM()
end, "좋다")
end
end)
end
end
y = (y + (ih + 5))
end
do
return _M.shopP(x, _M.reP(x, y, w_), w_)
end
end
_M.wtx = function(id)
local o
o = _M.E.omen(_M.P, findIndex(_M.D.ZONES, function(z)
return (z.id == id)
end))
do
return (TN(LEN(o)) and ("이변 ‘" .. join(map(o, function(k)
return _M.D.OMEN[k].name
end), "’, ‘") .. "’. " .. S(((LEN(o) > 1) and "" or _M.D.OMEN[o[0]].desc))) or _M.D.WAYTX[id])
end
end
_M.side = 0
_M.nodeN = "tunnel"
_M.wayMap = function(x, y, w_)
local mh, nx, X, Y, went, can, me, line, n, g, o, ih, bx, tw0, sp, to
do
local q, nx2, l, i, nm
q = _M.D.WX[_M.E.wx(_M.P, _M.P.day)]
do
local _t301
if LE(1, _M.P.fac.radio) then
_t301 = _M.D.WX[_M.E.wx(_M.P, (_M.P.day + 1))]
else
_t301 = nil
end
nx2 = _t301
end
l = filter(_M.P.folk, function(f)
return (not LT(0, f.hurt))
end)
i = findIndex(l, function(f)
return (f.k == _M.P.pal)
end)
do
local _t302
if LE(0, i) then
_t302 = _M.D.FOLK[_M.P.pal].name
else
_t302 = ""
end
nm = _t302
end
_M.box(x, y, w_, 24, "rgba(18,12,24,.95)", ((q == _M.D.WX.clear) and "#3a3248" or _M.GOLD))
_M.tx(("오늘 " .. S(q.name)), (x + 8), (y + 6), 12, _M.GOLD)
_M.tx((S(q.desc) .. (T(nx2) and (" · 내일 " .. S(nx2.name)) or "")), ((x + 16) + _M.tw(("오늘 " .. S(q.name)), 12)), (y + 8), 10, "#ffe9d2")
if TN(LEN(_M.P.folk)) then
_M.btn((T(nm) and (S(_M.josa(nm, "과", "와")) .. " 함께") or "혼자 간다"), ((x + w_) - 116), (y + 1), 114, 21, function()
do
local _t303
if LT((i + 1), LEN(l)) then
_t303 = l[(i + 1)].k
else
_t303 = ""
end
_M.P.pal = _t303
end
_M.A.play("ui")
_M.save()
end, OBJ({c = (T(nm) and _M.MINT or nil), off = (not TN(LEN(l)))}, _K[7]))
end
y = (y + 27)
end
if T(_M.E.northOpen(_M.P)) then
local hw, X, l, i, rs, src, own
hw = 92
forEach(ARR({[0] = ARR({[0] = "남쪽", (0)}, 2), (ARR({[0] = "강 건너", (1)}, 2))}, 2), function(q, i)
return _M.btn(q[0], (x + (i * (hw + 4))), y, hw, 24, function()
_M.side = q[1]
_M.A.play("ui")
end, OBJ({c = ((_M.side == q[1]) and _M.PAPER or nil)}, _K[8]))
end)
X = ((x + (hw * 2)) + 14)
l = _M.E.mateList(_M.P)
i = indexOf(l, _M.P.mate)
do
local _t304
if T(_M.P.mate) then
_t304 = _M.E.mateRest(_M.P, _M.P.mate)
else
_t304 = 0
end
rs = _t304
end
do
local _t305 = _M.P.mate
if T(_t305) then
_t305 = _M.S_.slots[_M.P.mate]
end
src = _t305
end
do
local _t306 = src
if T(_t306) then
_t306 = LE((_M.P.lv - 2), src.lv)
end
own = _t306
end
do
local _t310
if T(_M.P.mate) then
local _t309 = _M.D.CHARS[_M.P.mate].name
local _t308
if T(rs) then
_t308 = ("쉬는 중 (" .. S(rs) .. "일)")
else
local _t307
if T(own) then
_t307 = src.lv
else
_t307 = _M.P.lv
end
_t308 = ("Lv " .. S(_t307))
end
_t310 = (S(_t309) .. " " .. _t308 .. " · 교대로 싸운다")
else
_t310 = "교대할 사람 없이 간다"
end
_M.btn(_t310, X, y, ((x + w_) - X), 24, function()
do
local _t311
if LT((i + 1), LEN(l)) then
_t311 = l[(i + 1)]
else
_t311 = ""
end
_M.P.mate = _t311
end
_M.A.play("ui")
_M.save()
end, OBJ({c = ((T(_M.P.mate) and (not T(rs))) and _M.MINT or nil)}, _K[8]))
end
y = (y + 28)
if T(_M.side) then
do
return _M.northMap(x, y, w_)
end
end
end
mh = 186
nx = _M.E.wayNext(_M.P)
X = function(n)
return ((x + 34) + ((n.x * (w_ - 68)) / 7))
end
Y = function(n)
return ((y + 92) + (n.y * 58))
end
went = function(id)
return ((id == "home") or includes(_M.P.path, id))
end
can = function(id)
local _t314 = includes(nx, id)
if not _t314 then
local _t312 = _M.P.ended
if T(_t312) then
_t312 = _M.wayT(id)
end
local _t313 = _t312
if T(_t313) then
_t313 = (not T(went(id)))
end
_t314 = _t313
end
return _t314
end
me = _M.E.wayAt(_M.P)
if ((not T(_M.wayN)) or (((not T(went(_M.wayN))) and (not T(can(_M.wayN)))) and (not T(_M.D.WAY[_M.wayN])))) then
do
local _t315
if TN(LEN(nx)) then
_t315 = nx[0]
else
_t315 = me
end
_M.wayN = _t315
end
end
_M.box(x, y, w_, mh, "#d8c8a2", "#6a5238")
_M.pic(("paper" .. S(Mround(w_))), (x + 2), (y + 2), (w_ - 4), (mh - 4), function(c)
return _M.V.paper(c)
end)
line = function(a, b, st)
local x1, y1, x2, y2, L, n
x1 = X(_M.D.WAY[a])
y1 = Y(_M.D.WAY[a])
x2 = X(_M.D.WAY[b])
y2 = Y(_M.D.WAY[b])
L = Mhypot((x2 - x1), (y2 - y1))
n = Mfloor((L / ((st == 2) and 4 or 7)))
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
local k, q
k = ((i + ((st == 1) and MOD((_M.clock * 2), 1) or 0)) / n)
q = ((st == 2) and 4 or 3)
_M.R(((x1 + ((x2 - x1) * k)) - 1), ((y1 + ((y2 - y1) * k)) - 1), q, q, ((st == 2) and "#d8321f" or ((st == 1) and "#fff" or "rgba(96,66,38,.45)")))
end
i = i + 1
end
end
end
do
local _t316 = Object_keys(_M.D.WAY)
for _t317 = 0, _t316.n - 1 do
local a = _t316[_t317]
do
do
local _t318, _t319 = ITER(_M.D.WAY[a].to), 0
while _t319 < _t318.n do
local b
b = _t318[_t319]
_t319 = _t319 + 1
do
local i, on
i = indexOf(_M.P.path, b)
do
local _t320 = went(a)
if T(_t320) then
_t320 = LE(0, i)
end
local _t322 = _t320
if T(_t322) then
local _t321
if (i == 0) then
_t321 = (a == "home")
else
_t321 = (_M.P.path[(i - 1)] == a)
end
_t322 = _t321
end
on = _t322
end
if (not T(on)) then
line(a, b, (((a == me) and includes(nx, b)) and 1 or 0))
end
end
end
end
end
end
end
do
local i
i = 0
while true do
if not LT(i, LEN(_M.P.path)) then break end
do
do
local _t323
if T(i) then
_t323 = _M.P.path[(i - 1)]
else
_t323 = "home"
end
line(_t323, _M.P.path[i], 2)
end
end
i = i + 1
end
end
do
local _t324 = Object_keys(_M.D.WAY)
for _t325 = 0, _t324.n - 1 do
local id = _t324[_t325]
repeat
do
local n, cx, cy, g, o, on, k
n = _M.D.WAY[id]
cx = X(n)
cy = Y(n)
g = went(id)
o = can(id)
on = (_M.wayN == id)
k = (T(o) and (1 + (Msin((_M.clock * 5)) * 0.5)) or 0)
if (id == "home") then
_M.box((cx - 13), (cy - 11), 26, 23, "#3a2a40", (T(g) and "#d8321f" or "#6a5238"))
_M.ic("box", (cx - 9), (cy - 9), 18, "#ffe9d2")
_M.tx("은신처", cx, (cy + 14), 10, "#2a1d2c", "center")
do break end
end
if T(_M.wayT(id)) then
local z
z = _M.D.ZONES[n.z]
_M.box(((cx - 31) - k), ((cy - 22) - k), (62 + (k * 2)), (42 + (k * 2)), (on and "#fff" or (T(g) and "#d8321f" or (T(o) and "#fff3d0" or "#7a6248"))))
_M.u.globalAlpha = (((T(g) or T(o)) or T(_M.P.ended)) and 1 or 0.55)
_M.pic(("wz" .. S(n.z)), (cx - 29), (cy - 20), 58, 38, function(c)
return _M.V.thumb(c, n.z)
end)
_M.u.globalAlpha = 1
if T(g) then
_M.box((cx + 16), (cy - 28), 17, 14, "#d8321f")
_M.chk((cx + 20), (cy - 25))
end
_M.tx(z.name, cx, (cy + 21), 10, "#1d1218", "center", "#efe2c0")
_M.hit((cx - 34), (cy - 26), 68, 60, function()
_M.wayN = id
_M.A.play("ui")
end)
else
local r
r = (9 + k)
_M.box(((cx - r) - 2), ((cy - r) - 2), ((r * 2) + 4), ((r * 2) + 4), (on and "#fff" or "#4a3626"))
_M.box((cx - r), (cy - r), (r * 2), (r * 2), (T(g) and "#d8321f" or (T(o) and _M.GOLD or "#a08a68")))
if T(g) then
_M.chk((cx - 4), (cy - 4))
else
_M.tx("?", (cx + 1), (cy - 7), 12, "#2a1d2c", "center")
end
_M.tx(_M.D.SPOTS[id].name, cx, (cy + 12), 10, "#1d1218", "center", "#efe2c0")
_M.hit((cx - 28), (cy - 20), 56, 48, function()
_M.wayN = id
_M.A.play("ui")
end)
end
end
until true
end
end
do
local m, b
m = _M.D.WAY[me]
b = (Mabs(Msin((_M.clock * 3))) * 3)
_M.pic(("wf" .. S(_M.P.char)), (X(m) - 13), ((Y(m) - 46) - b), 26, 26, function(c)
return _M.V.portrait(c, _M.P.char, OBJ({}, nil), OBJ({face = 1, look = _M.V.kit(_M.P.char)}, _K[55]))
end, false)
_M.u.fillStyle = _M.CORAL
_M.u:fillRect((X(m) - 2), ((Y(m) - 20) - b), 4, 4)
end
do
local pt
pt = slice(filter(_M.P.path, function(q)
local _t326 = _M.wayT(q)
if T(_t326) then
_t326 = _M.D.ZONES[_M.D.WAY[q].z].part
end
return _t326
end), 0, 3)
_M.box((x + 4), (y + 4), 116, 22, "rgba(18,12,24,.9)")
_M.tx("무전기", (x + 10), (y + 9), 10, "#ffe9d2")
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
_M.box(((x + 44) + (i * 24)), (y + 5), 20, 20, (T(pt[i]) and "#1d3a34" or "#2a2433"), (T(pt[i]) and _M.MINT or "#5a5068"))
if T(pt[i]) then
_M.partIc(_M.D.WAY[pt[i]].z, ((x + 46) + (i * 24)), (y + 7), 16)
end
end
i = i + 1
end
end
end
y = (y + (mh + 4))
n = _M.D.WAY[_M.wayN]
g = went(_M.wayN)
o = can(_M.wayN)
ih = 86
_M.box(x, y, w_, ih, _M.PAN, "#4a4058")
bx = ((x + w_) - 138)
tw0 = (w_ - 156)
if (_M.wayN == "home") then
_M.tx("은신처", (x + 10), (y + 8), 15, _M.FG)
_M.pa("여기서 시작했다. 다음 길을 눌러 보자.", (x + 10), (y + 30), tw0, 12, _M.DIM)
do
return ((y + ih) + 5)
end
end
if T(_M.wayT(_M.wayN)) then
local z, r, b, X0, q, ok
z = _M.E.zone(_M.P, n.z)
r = (z.lv - _M.P.lv)
b = _M.P.zones[z.id].boss
_M.tx(z.name, (x + 10), (y + 7), 15, "#fff")
X0 = ((x + 18) + _M.tw(z.name, 15))
if ((T(o) or T(g)) or T(_M.P.ended)) then
_M.box(X0, (y + 7), 40, 15, "#fff")
_M.tx(("Lv " .. S(z.lv)), (X0 + 20), (y + 9), 12, _M.INK, "center")
X0 = (X0 + 45)
if (r > 0) then
_M.box(X0, (y + 7), ((r > 2) and 58 or 32), 15, _M.CORAL)
_M.tx(((r > 2) and "매우 위험" or "위험"), (X0 + ((r > 2) and 29 or 16)), (y + 9), 12, _M.INK, "center")
end
end
q = _M.pa(_M.wtx(z.id), (x + 10), (y + 27), tw0, 12, _M.DIM)
_M.tx((T(b) and "확보함 · 정예가 지킨다" or ("우두머리 " .. S(_M.D.BOSSES[z.boss].name) .. ((T(z.part) and (not T(_M.P.ended))) and (" · 부품 " .. S(z.part)) or ""))), (x + 10), (q + 1), 12, (T(b) and _M.MINT or "#ffb8a6"))
forEach(slice(sort(Object_entries(z.loot), function(a, b2)
return (b2[1] - a[1])
end), 0, 4), function(m, k)
return _M.ic(_M.D.MICON[m[0]], ((x + 10) + (k * 18)), ((y + ih) - 18), 14, _M.D.MATS[m[0]].color)
end)
ok = _M.E.zoneOpen(_M.P, n.z)
do
local _t328 = (T(ok) and (T(b) and "다시 뒤지러 간다" or "출발") or "아직 갈 수 없다")
local _t329 = bx
local _t330 = (y + 24)
local _t327
if T(ok) then
_t327 = _M.CORAL
else
_t327 = nil
end
_M.btn(_t328, _t329, _t330, 130, 40, function()
return _M.orders(n.z)
end, OBJ({c = _t327, off = (not T(ok)), sz = 15}, _K[50]))
end
do
return ((y + ih) + 5)
end
end
sp = _M.D.SPOTS[_M.wayN]
_M.tx(sp.name, (x + 10), (y + 7), 15, _M.GOLD)
to = join(map(n.to, function(k)
return _M.D.ZONES[_M.D.WAY[k].z].name
end), " 또는 ")
if T(g) then
local pk, c
pk = _M.P.picks[_M.wayN]
do
local _t331
if LE(0, pk) then
_t331 = _M.E.spotOf(_M.P, _M.wayN, pk)
else
_t331 = nil
end
c = _t331
end
_M.pa((T(c) and (S(c.label) .. ". " .. S(c.res)) or "지나온 길이다."), (x + 10), (y + 28), (w_ - 20), 12, _M.DIM)
else
local q, ps, mz
q = _M.pa(sp.text, (x + 10), (y + 27), tw0, 12, _M.DIM)
ps = _M.P.pass[_M.wayN]
mz = _M.E.miniZone(_M.P, _M.wayN)
_M.tx((T(ps) and ("돌파했다. 다음은 " .. S(to)) or ("Lv " .. S(mz.lv) .. " · 길목 대장 " .. S(_M.D.MINI[_M.wayN].cap) .. " · 다음은 " .. S(to))), (x + 10), Mmin(((y + ih) - 17), (q + 2)), 12, "#ffe08a")
do
local _t334 = ((not T(o)) and "아직 갈 수 없다" or (T(ps) and "무엇을 할까" or "길목을 돌파한다"))
local _t335 = bx
local _t336 = (y + 24)
local _t333
if T(o) then
_t333 = _M.CORAL
else
_t333 = nil
end
_M.btn(_t334, _t335, _t336, 130, 40, function()
local _t332
if T(ps) then
_t332 = _M.spotM(_M.wayN)
else
_t332 = _M.go_(_M.D.MINI[_M.wayN].z, OBJ({mini = _M.wayN}, _K[54]))
end
return _t332
end, OBJ({c = _t333, off = (not T(o)), sz = 15}, _K[50]))
end
end
do
return ((y + ih) + 5)
end
end
_M.rewT = function(o)
local l
l = ARR({}, 0)
do
local _t339 = o.st
if not T(_t339) then
_t339 = OBJ({}, nil)
end
local _t337 = Object_keys(_t339)
for _t338 = 0, _t337.n - 1 do
local k = _t337[_t338]
do
local v
v = o.st[k]
do
local _t340 = _M.D.STAT[k]
if not T(_t340) then
_t340 = k
end
local _t342 = _t340
local _t341
if ((((k == "bag") or (k == "stam")) or (k == "leech")) or (k == "hp")) then
_t341 = v
else
_t341 = _M.pc(v)
end
push(l, (S(_t342) .. " +" .. S(_t341)))
end
end
end
end
if T(o.gear) then
push(l, (S(_M.D.RARITY[o.gear].name) .. " 장비"))
end
if T(o.own) then
push(l, (S(_M.D.RARITY[o.own].name) .. " 전용 장비"))
end
do
local _t345 = o.items
if not T(_t345) then
_t345 = OBJ({}, nil)
end
local _t343 = Object_keys(_t345)
for _t344 = 0, _t343.n - 1 do
local k = _t343[_t344]
do
push(l, (((k == "bandage") and "붕대" or "화염병") .. " " .. S(o.items[k])))
end
end
end
do
local _t348 = o.mats
if not T(_t348) then
_t348 = OBJ({}, nil)
end
local _t346 = Object_keys(_t348)
for _t347 = 0, _t346.n - 1 do
local k = _t346[_t347]
do
push(l, (S(_M.D.MATS[k].name) .. " " .. S(o.mats[k])))
end
end
end
if T(o.tp) then
push(l, ("성장 점수 " .. S(o.tp)))
end
if T(o.rr) then
push(l, ("다시 뽑기 " .. S(o.rr)))
end
do
return join(l, " · ")
end
end
_M.spotM = function(id)
local sp, done
sp = _M.D.SPOTS[id]
done = nil
_M.A.play("radio")
_M.V.nowLook = _M.V.look(_M.P)
_M.open(function(t)
local lw, x, X, w_, y
_M.R(0, 0, _M.W, _M.H, "rgba(8,5,13,.94)")
lw = Mmin(250, (_M.W * 0.37))
x = ((((_M.W / 2) - 300) > 12) and ((_M.W / 2) - 300) or 12)
X = ((x + lw) + 14)
do
local _t350 = (_M.W - X)
local _t349
if LT(12, x) then
_t349 = x
else
_t349 = 12
end
w_ = (_t350 - _t349)
end
_M.box(x, 30, lw, 190, "#4a3626", "#d8c8a2")
_M.pic((("sp" .. S(id)) .. S(Mround(lw))), (x + 4), 34, (lw - 8), 182, function(c)
return _M.V.spot(c, id, _M.P.char, t)
end, true)
_M.tx(sp.name, X, 28, 24, "#fff", "left", "#c51f1a")
if T(done) then
local c, y
c = _M.CC[_M.P.char]
y = (_M.pa(done.o.res, X, 66, w_, 15, _M.FG) + 8)
y = (_M.pa(_M.rewT(done.o), X, y, w_, 12, _M.MINT) + 8)
if T(done.g) then
_M.gi(done.g, X, y, 40)
_M.tx(_M.uname(done.g), (X + 50), (y + 3), 15, _M.D.RARITY[done.g.rar].color)
_M.tx((S(_M.D.RARITY[done.g.rar].name) .. " · " .. S(_M.gearLine(done.g))), (X + 50), (y + 23), 12, _M.DIM)
if (_M.E.gearOf(_M.P, done.g.slot) ~= done.g) then
_M.btn("끼기", ((X + w_) - 74), (y + 5), 70, 28, function()
_M.E.equip(_M.P, done.g)
_M.A.play("gear")
_M.save()
end, OBJ({c = c}, _K[8]))
end
end
_M.btn("계속 간다", X, 296, Mmin(220, w_), 40, _M.guard(function()
_M.closeM()
_M.wayN = nil
_M.save()
end), OBJ({c = _M.CORAL, sz = 15}, _K[2]))
do return end
end
y = (_M.pa(sp.text, X, 60, w_, 12, _M.DIM) + 8)
_M.pa("하나만 고를 수 있다. 여기서 얻은 능력은 끝까지 남는다.", x, 228, lw, 12, "#ffe08a")
forEach(ARR({[0] = 2, 0, (1)}, 3), function(k)
local o, rw, h, d
o = _M.E.spotOf(_M.P, id, k)
rw = _M.rewT(o)
h = (40 + _M.ph(rw, (w_ - 24), 12))
d = (T(_M.down(X, y, w_, h)) and 2 or 0)
_M.box(X, (y + 2), w_, h, "#050308")
do
local _t352 = X
local _t353 = (y + d)
local _t354 = w_
local _t355 = h
local _t356 = ((k == 2) and "#2a2036" or _M.PAN2)
local _t351
if (k == 2) then
_t351 = _M.CC[_M.P.char]
else
_t351 = "#4a4058"
end
_M.box(_t352, _t353, _t354, _t355, _t356, _t351)
end
_M.tx(o.label, (X + 12), ((y + 7) + d), 15, "#fff")
if (k == 2) then
_M.tx((S(_M.D.CHARS[_M.P.char].name) .. "만"), ((X + w_) - 10), ((y + 9) + d), 10, _M.CC[_M.P.char], "right")
end
do
local _t358 = rw
local _t359 = (X + 12)
local _t360 = ((y + 29) + d)
local _t361 = (w_ - 24)
local _t357
if (k == 2) then
_t357 = _M.CC[_M.P.char]
else
_t357 = _M.MINT
end
_M.pa(_t358, _t359, _t360, _t361, 12, _t357)
end
_M.hit(X, y, w_, h, _M.guard(function()
local r
r = _M.E.takeSpot(_M.P, id, k)
if (not T(r)) then
do return end
end
done = r
do
local _t363 = (T(r.g) and "gearDrop" or "loot")
local _t362
if T(r.g) then
_t362 = r.g.rar
else
_t362 = 1
end
_M.A.play(_t363, OBJ({rar = _t362}, _K[43]))
end
_M.save()
end))
y = (y + (h + 8))
end)
_M.btn("돌아가기", x, 300, 110, 34, _M.guard(_M.closeM))
end, OBJ({solid = 1}, _K[29]))
end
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
local _t365 = X
local _t366 = Y
local _t367 = (s - 2)
local _t364
if on then
_t364 = _M.PAN2
else
_t364 = "#100c17"
end
_M.box(_t365, _t366, _t367, 22, _t364, (on and _M.GOLD or "#2a2433"))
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
local _t368 = _M.tg
return _t368
end, function(k)
return LT(OR(_M.P.mats[k], 0), _M.D.TRADE)
end)
row((y + 48), _M.tt, function(k)
_M.tt = k
local _t369 = _M.tt
return _t369
end, function(k)
return (k == _M.tg)
end)
do
local _t372 = (S(_M.D.MATS[_M.tg].name) .. " " .. S(_M.D.TRADE) .. " → " .. S(_M.D.MATS[_M.tt].name) .. " 1")
local _t373 = (x + 8)
local _t374 = (y + 74)
local _t375 = (w_ - 16)
local _t371 = LT(OR(_M.P.mats[_M.tg], 0), _M.D.TRADE)
local _t370
if LT(OR(_M.P.mats[_M.tg], 0), _M.D.TRADE) then
_t370 = nil
else
_t370 = _M.CORAL
end
_M.btn(_t372, _t373, _t374, _t375, 21, function()
if T(_M.E.trade(_M.P, _M.tg, _M.tt)) then
_M.A.play("loot")
_M.save()
end
end, OBJ({off = _t371, c = _t370}, _K[45]))
end
end
_M.gs = "melee"
_M.LEFT = ARR({[0] = "head", "armor", "hands", ("melee")}, 4)
_M.RIGHT = ARR({[0] = "charm", "legs", "feet", ("gun")}, 4)
_M.doll = function(x, y, w_, pool)
local k
_M.box(x, y, w_, 262, "#1b1428", "#3a3248")
k = ((_M.P.char + JSON_stringify(_M.P.eq)) + LEN(_M.P.jobs))
_M.pic(((("doll" .. S(k)) .. S(w_)) .. S(JSON_stringify(OR(_M.V.decoOf(_M.P), 0)))), (x + 44), (y + 44), (w_ - 88), 180, function(c)
local q
_M.V.deco = _M.V.decoOf(_M.P)
q = _M.E.gearOf(_M.P, "melee")
do
local _t380 = c
local _t381 = _M.P.char
local _t378 = _M.D.MELEE[q.base].look
local _t376 = _M.P.jobs[0]
if T(_t376) then
_t376 = _M.D.JOBS[_M.P.jobs[0]].color
end
local _t379 = _t376
local _t377 = _M.P.jobs[1]
if T(_t377) then
_t377 = _M.D.JOBS[_M.P.jobs[1]].color
end
_M.V.portrait(_t380, _t381, OBJ({wep = _t378, job = _t379, job2 = _t377}, _K[56]), OBJ({look = _M.V.look(_M.P)}, _K[57]))
end
_M.V.deco = nil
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
local _t382, _t383 = ITER(q), 0
while _t383 < _t382.n do
local a
a = _t382[_t383]
_t383 = _t383 + 1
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
local _t384
if TN(LEN(q)) then
_t384 = (y + 13)
else
_t384 = y
end
return _t384
end
end
_M.gcard = function(g, x, y, w_, eq, field)
local r, gd, A0, own, pk, uq, iw, h, Y, by, bw
r = _M.D.RARITY[g.rar]
do
local _t385
if (g.slot == "gun") then
_t385 = _M.D.GUN[g.base]
else
_t385 = nil
end
gd = _t385
end
A0 = join(concat(map(g.aff, _M.affT), map(_M.E.fitOf(g), function(k)
return ("[" .. S(_M.D.PART[k].name) .. "]")
end)), " · ")
own = _M.D[_M.E.SLOTS[g.slot]][g.base].who
pk = (T(gd) and (S(gd.cls) .. " " .. S(gd.cal) .. ". " .. S(gd.tip)) or _M.D.PERK[g.base])
do
local _t386
if T(g.u) then
_t386 = _M.D.UNIQUES[g.u].desc
else
_t386 = ""
end
uq = _t386
end
iw = (w_ - 58)
do
local _t387
if T(A0) then
_t387 = _M.ph(A0, iw, 10)
else
_t387 = 0
end
local _t389 = (34 + _t387)
local _t388
if T(pk) then
_t388 = _M.ph(pk, iw, 10)
else
_t388 = 0
end
local _t391 = (_t389 + _t388)
local _t390
if T(uq) then
_t390 = _M.ph(uq, iw, 10)
else
_t390 = 0
end
h = ((_t391 + _t390) + (T(eq) and 0 or 27))
end
h = (Mmax(50, h) + ((T(field) and T(eq)) and 2 or 30))
do
local _t393 = x
local _t394 = y
local _t395 = w_
local _t396 = h
local _t397 = (T(eq) and "#1f1a2b" or _M.PAN)
local _t392
if T(eq) then
_t392 = r.color
else
_t392 = "#3a3248"
end
_M.box(_t393, _t394, _t395, _t396, _t397, _t392)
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
do
local _t399 = (S(r.name) .. (T(own) and " 전용" or "") .. " · " .. S(_M.gearLine(g)))
local _t400 = (x + 52)
local _t401 = Y
local _t398
if T(own) then
_t398 = _M.CC[own]
else
_t398 = _M.DIM
end
_M.tx(_t399, _t400, _t401, 10, _t398)
end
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
local _t403 = (x + 8)
local _t404 = by
local _t405 = (w_ - 16)
local _t402
if LE(0, _M.gainN(g)) then
_t402 = _M.CORAL
else
_t402 = nil
end
_M.btn("착용", _t403, _t404, _t405, 22, function()
if T(_M.run:wear(g)) then
_M.A.play("gear")
end
end, OBJ({c = _t402}, _K[8]))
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
_M.btn((LT(_M.P.fac.bench, 3) and "작업대가 낮다" or "최대 강화"), (x + 8), by, bw, 22, nil, OBJ({off = 1}, _K[9]))
end
if T(_M.E.isWep(g)) then
_M.btn("작업대에서 손보기", ((x + 14) + bw), by, bw, 22, function()
_M.wsel = g.id
_M.bench = "wep"
_M.goTab("craft")
_M.A.play("ui")
end)
else
if TN(LEN(g.aff)) then
_M.btn((T(_M.P.fac.bench) and "한 줄 바꾸기" or "작업대 1부터"), ((x + 14) + bw), by, bw, 22, function()
return _M.modify(g)
end, OBJ({off = (not T(_M.P.fac.bench))}, _K[9]))
end
end
else
do
local _t407 = (x + 8)
local _t408 = by
local _t409 = bw
local _t406
if LE(0, _M.gainN(g)) then
_t406 = _M.CORAL
else
_t406 = nil
end
_M.btn("착용", _t407, _t408, _t409, 22, function()
_M.E.equip(_M.P, g)
_M.A.play("gear")
_M.save()
end, OBJ({c = _t406}, _K[8]))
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
local _t410 = g.mod
if T(_t410) then
_t410 = g.mod.a
end
a = _t410
end
c = _M.E.modCost(g)
if T(a) then
forEach(ARR({[0] = ARR({[0] = g.aff[g.mod.i], "지금", (false)}, 3), (ARR({[0] = a, "새로 뽑은 줄", (true)}, 3))}, 2), function(_t411, i)
local q, l, v
q = _t411[0]
l = _t411[1]
v = _t411[2]
return _M.btn(_M.affT(q), (((_M.W / 2) - 205) + (i * 210)), (y + 10), 200, 60, _M.guard(function()
_M.E.modPick(g, v)
_M.A.play("gear")
_M.save()
end), OBJ({c = (T(v) and _M.GOLD or nil), sub = l, sz = 15}, _K[58]))
end)
do return end
end
forEach(g.aff, function(q, i)
_M.btn(_M.affT(q), ((_M.W / 2) - 130), ((y + 4) + (i * 30)), 260, 26, _M.guard(function()
if T(_M.E.modRoll(_M.P, g, i)) then
_M.A.play("loot")
_M.save()
end
end), OBJ({off = (not (T(_M.E.modCan(_M.P, g, i)) and T(_M.E.canPay(_M.P, c))))}, _K[9]))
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
_M.A.play("gearDrop", OBJ({rar = g.rar}, _K[43]))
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
end, OBJ({off = on}, _K[9]))
_M.btn("받기", ((_M.W / 2) + 5), 290, 145, 34, function()
_M.closeM()
do
local _t412 = then_
if not T(_t412) then
_t412 = function()

end
end
_t412()
end
end, OBJ({c = _M.CORAL}, _K[8]))
end, OBJ({solid = 1}, _K[29]))
end
_M.sub = "sk"
_M.fd = nil
_M.nd = nil
_M.seeT = OBJ({}, nil)
_M.FI = OBJ({echo = "bomb", guard = "shield", haste = "swift", drain = "heart", chain = "bolt", refund = "clock", burn = "fire"}, _K[59])
_M.twI = function(t, w_)
local _t413
if LT(t, 2) then
_t413 = _M.D.TWIST[w_].icon
else
_t413 = _M.FI[w_]
end
return _t413
end
_M.KC = ARR({[0] = _M.MINT, "#ff9a3c", (_M.GOLD)}, 3)
_M.POS = OBJ({sword = ARR({[0] = ARR({[0] = 8, (88)}, 2), ARR({[0] = 32, (62)}, 2), ARR({[0] = 56, (30)}, 2), ARR({[0] = 86, (50)}, 2), (ARR({[0] = 78, (4)}, 2))}, 5), might = ARR({[0] = ARR({[0] = 50, (88)}, 2), ARR({[0] = 16, (58)}, 2), ARR({[0] = 84, (58)}, 2), ARR({[0] = 30, (18)}, 2), (ARR({[0] = 70, (12)}, 2))}, 5), aim = ARR({[0] = ARR({[0] = 6, (50)}, 2), ARR({[0] = 34, (50)}, 2), ARR({[0] = 62, (14)}, 2), ARR({[0] = 62, (84)}, 2), (ARR({[0] = 92, (50)}, 2))}, 5), live = ARR({[0] = ARR({[0] = 50, (90)}, 2), ARR({[0] = 12, (52)}, 2), ARR({[0] = 88, (52)}, 2), ARR({[0] = 30, (12)}, 2), (ARR({[0] = 70, (12)}, 2))}, 5), shade = ARR({[0] = ARR({[0] = 76, (88)}, 2), ARR({[0] = 38, (78)}, 2), ARR({[0] = 16, (42)}, 2), ARR({[0] = 42, (10)}, 2), (ARR({[0] = 78, (6)}, 2))}, 5), element = ARR({[0] = ARR({[0] = 50, (92)}, 2), ARR({[0] = 18, (66)}, 2), ARR({[0] = 80, (56)}, 2), ARR({[0] = 32, (24)}, 2), (ARR({[0] = 58, (2)}, 2))}, 5), loot = ARR({[0] = ARR({[0] = 8, (22)}, 2), ARR({[0] = 34, (80)}, 2), ARR({[0] = 52, (32)}, 2), ARR({[0] = 80, (82)}, 2), (ARR({[0] = 92, (16)}, 2))}, 5)}, _K[60])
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
local _t415 = q
local _t414 = _M.D.MELEE[k]
if not T(_t414) then
_t414 = _M.D.GUN[k]
end
return _M.V.weaponIcon(_t415, _t414.look)
end)
else
_M.ic((T(_M.D.MELEE[k]) and "melee" or "gun"), ((x + (s / 2)) - 14), ((y + (s / 2)) - 14), 28, col)
end
do return end
end
do
local _t418
if (c == "skill") then
_t418 = OR(_M.SIC[k], "arc")
else
local _t417
if (c == "secret") then
_t417 = "eye"
else
local _t416
if (c == "uniq") then
_t416 = _M.D.UNIQUES[k].slot
else
_t416 = find(ARR({[0] = "head", "armor", "hands", "legs", "feet", ("charm")}, 6), function(q)
return _M.D[_M.E.SLOTS[q]][k]
end)
end
_t417 = _t416
end
_t418 = _t417
end
i = _t418
end
_M.ic(i, ((x + (s / 2)) - 14), ((y + (s / 2)) - 14), 28, col)
end
_M.card = function(x, y, w_, h, c, i, nm, ds, ft, fn, tag)
local d, k, Y, q
do
local _t419 = _M.down(x, y, w_, h)
if T(_t419) then
_t419 = _M.ready()
end
d = _t419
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
_M.GL = OBJ({atk = ARR({[0] = "공격력", (1)}, 2), aspd = ARR({[0] = "공격 속도", (1)}, 2), crit = ARR({[0] = "치명타 확률", (1)}, 2), cdmg = ARR({[0] = "치명타 피해", (1)}, 2), hp = ARR({[0] = "최대 체력", (0)}, 2), armor = ARR({[0] = "피해 감소", (1)}, 2), spd = ARR({[0] = "이동 속도", (1)}, 2), streg = ARR({[0] = "기력 회복", (1)}, 2), stam = ARR({[0] = "최대 기력", (0)}, 2), search = ARR({[0] = "수색 속도", (1)}, 2), sxp = ARR({[0] = "수색 경험치", (1)}, 2), luck = ARR({[0] = "행운", (1)}, 2), bag = ARR({[0] = "가방 칸", (0)}, 2), leech = ARR({[0] = "처치 회복", (0)}, 2), hush = ARR({[0] = "소음 감소", (1)}, 2), sneak = ARR({[0] = "기습 피해", (1)}, 2), counter = ARR({[0] = "반격 피해", (1)}, 2), burn = ARR({[0] = "불붙일 확률", (1)}, 2), shock = ARR({[0] = "번개 확률", (1)}, 2), cdr = ARR({[0] = "재사용 감소", (1)}, 2), skl = ARR({[0] = "스킬 피해", (1)}, 2), fin = ARR({[0] = "마무리 피해", (1)}, 2)}, _K[61])
_M.GV = OBJ({ward = ARR({[0] = "보호막", "ward", ("%")}, 3), cut = ARR({[0] = "돌진 베기", "cut", ("%")}, 3), charge = ARR({[0] = "공짜 탄 피해", "charge", ("%")}, 3), focus = ARR({[0] = "스킬 단축", "focus", ("초")}, 3), boom = ARR({[0] = "폭발 확률", "boom", ("%")}, 3)}, _K[62])
_M.n1 = function(v)
return S((Mround((v * 10)) / 10))
end
_M.cardRows = function(c, a, b)
local st, o
st = _M.D.CARDS[c].st
o = ARR({}, 0)
do
local _t420 = Object_keys(st)
for _t421 = 0, _t420.n - 1 do
local k = _t420[_t421]
do
if T(_M.GV[k]) then
do
local _t423 = _M.GV[k][0]
local _t422
if LT(0, a) then
_t422 = (_M.n1(_M.D.CARD_VAL[_M.GV[k][1]](a)) + _M.GV[k][2])
else
_t422 = "없음"
end
push(o, ARR({[0] = _t423, _t422, ((_M.n1(_M.D.CARD_VAL[_M.GV[k][1]](b)) + _M.GV[k][2]))}, 3))
end
else
if T(_M.GL[k]) then
local f
f = function(n)
return (T(_M.GL[k][1]) and ("+" .. S(_M.n1(((st[k] * n) * 100))) .. "%") or ("+" .. S(_M.n1((st[k] * n)))))
end
do
local _t425 = _M.GL[k][0]
local _t424
if LT(0, a) then
_t424 = f(a)
else
_t424 = "0"
end
push(o, ARR({[0] = _t425, _t424, (f(b))}, 3))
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
local _t426 = _M.down(x, y, w_, h)
if T(_t426) then
_t426 = _M.ready()
end
d = _t426
end
k = Mmin(1, ((_M.clock - _M.modal.at) * 6))
Y = ((y + Mround(((1 - k) * 30))) + (T(d) and 2 or 0))
hi = LE(2, q.gr)
_M.box(x, (Y + 3), w_, h, "#050308")
if hi then
do
local _t428 = (x - 2)
local _t429 = (Y - 2)
local _t430 = (w_ + 4)
local _t431 = (h + 4)
local _t427
if (Msin((_M.clock * 6)) > 0) then
_t427 = G.color
else
_t427 = "#fff"
end
_M.box(_t428, _t429, _t430, _t431, _t427)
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
local _t432, _t433 = ITER(_M.cardRows(c, a, b)), 0
while _t433 < _t432.n do
local r
r = _t432[_t433]
_t433 = _t433 + 1
do
_M.tx(r[0], (x + 10), yy, 10, _M.DIM)
yy = (yy + 13)
_M.tx(r[1], (x + 14), yy, 12, "#8f8499")
_M.tx("→", (((x + 14) + _M.tw(r[1], 12)) + 5), yy, 12, _M.DIM)
do
local _t435 = r[2]
local _t436 = (((x + 14) + _M.tw(r[1], 12)) + 22)
local _t437 = yy
local _t434
if T(q.gr) then
_t434 = G.color
else
_t434 = _M.FG
end
_M.tx(_t435, _t436, _t437, 15, _t434)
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
end, OBJ({pick = 1}, _K[12]))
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
end, OBJ({solid = 1}, _K[29]))
end
_M.minor = function(done)
_M.A.play("level")
_M.open(function()
local y, w_
y = _M.head("부전공", (S(_M.D.JOBS[_M.P.jobs[0]].name) .. "의 길에 다른 힘 하나를 섞는다"), 14)
w_ = Mmin(196, ((_M.W - 34) / 3))
forEach(Object_entries(_M.D.MINOR), function(_t438, i)
local k, m
k = _t438[0]
m = _t438[1]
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
local _t439
if T(J.move) then
_t439 = _M.D.MOVES[J.move]
else
_t439 = nil
end
M = _t439
end
X = (x0 + (i * (w_ + 6)))
on = (pick == j)
do
local _t441 = X
local _t442 = w_
local _t440
if on then
_t440 = _M.PAN2
else
_t440 = "#120e1a"
end
_M.box(_t441, 40, _t442, 270, _t440, (on and "#fff" or J.color))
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
local _t443
if T(M) then
_t443 = M.tip
else
_t443 = J.tip
end
y = _M.pa(_t443, (X + 9), 165, (w_ - 18), 10, _M.FG)
end
y = _M.pa(("[" .. S(K.name) .. "] " .. S(K.desc)), (X + 9), (y + 4), (w_ - 18), 10, J.color)
st = join(filter(map(slice(Object_entries(J.st), 0, 3), function(_t444)
local k, v
k = _t444[0]
v = _t444[1]
local _t447
if T(_M.STN[k]) then
local _t446 = _M.STN[k]
local _t445
if LT(v, 1) then
_t445 = _M.pc(v)
else
_t445 = v
end
_t447 = (S(_t446) .. " +" .. S(_t445))
else
_t447 = ""
end
return _t447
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
end), OBJ({c = _M.CORAL, sz = 15, off = (not T(pick))}, _K[63]))
end, OBJ({solid = 1}, _K[29]))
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
_M.go_(zi, OBJ({order = o, up = up}, _K[64]))
end))
end)
Y = (_M.H - 44)
_M.btn((T(up) and "웃돈 얹음" or "웃돈 얹기"), ((_M.W / 2) - 230), Y, 150, 36, function()
up = (not T(up))
_M.A.play("ui")
end, OBJ({off = (not can), c = (T(up) and _M.GOLD or nil), sub = (can and ("부품 " .. S(fee) .. " · 보상이 한 단계 오른다") or ("부품 " .. S(fee) .. "개 필요"))}, _K[65]))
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
local _t452 = o.label
local _t453 = ((_M.W / 2) - 154)
local _t454 = (y + (i * 56))
local _t455 = _M.guard(function()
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
local _t451 = (not T(ok))
local _t450 = (T(o.cost) and (join(map(Object_entries(o.cost), function(_t448)
local m, n
m = _t448[0]
n = _t448[1]
return (S(_M.D.MATS[m].name) .. " " .. S(n))
end), " ") .. " · ") or "")
local _t449
if T(ok) then
_t449 = o.note
else
_t449 = "모자란다"
end
_M.btn(_t452, _t453, _t454, 308, 48, _t455, OBJ({off = _t451, sub = (_t450 .. S(_t449)), sz = 15}, _K[53]))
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
local _t456, _t457 = ITER(_M.wrap(_M.D.ENDING[_M.P.char], (_M.W - 120), 15)), 0
while _t457 < _t456.n do
local l
l = _t456[_t457]
_t457 = _t457 + 1
do
_M.tx(l, (_M.W / 2), y, 15, "#fff", "center", _M.INK)
y = (y + 20)
end
end
end
_M.u.globalAlpha = Mmax(0, Mmin(1, (t - 8.6)))
if T(first) then
do
local _t458, _t459 = ITER(_M.wrap((S(_M.D.CHARS[first].name) .. " " .. S(_M.D.REPLY[first])), (_M.W - 120), 12)), 0
while _t459 < _t458.n do
local l
l = _t458[_t459]
_t459 = _t459 + 1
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
do
local l, en, fk
l = join(map(filter(_M.P.path, function(q)
return _M.D.AFTER[q]
end), function(q)
return _M.D.AFTER[q]
end), " ")
en = _M.D.ENDS[_M.E.endOf(_M.P)]
fk = join(map(_M.P.folk, function(f)
return _M.D.FOLK[f.k].name
end), ", ")
y = _M.pa(en[0], ((_M.W / 2) - 250), (y + 4), 500, 12, "#fff", "center")
y = _M.pa((S(l) .. (T(fk) and (" 함께한 이웃: " .. S(fk) .. ".") or "")), ((_M.W / 2) - 250), (y + 2), 500, 10, "#ffe9d2", "center")
_M.tx(("결말: " .. S(en[1])), (_M.W / 2), (y + 2), 15, _M.GOLD, "center", _M.INK)
y = (y + 16)
end
y = Mmin(218, Mmax((y + 6), 130))
_M.box(((_M.W / 2) - 110), y, 220, 104, _M.PAPER, "#a8979f")
forEach(ARR({[0] = ARR({[0] = _M.D.CHARS[_M.P.char].name, ((S((_M.P.day + 40)) .. "일째"))}, 2), ARR({[0] = "탐사", ((S(_M.P.stats.runs) .. "회"))}, 2), ARR({[0] = "처치", (_M.P.stats.kills)}, 2), ARR({[0] = "쓰러짐", ((S(_M.P.stats.deaths) .. "회"))}, 2), (ARR({[0] = "걸린 시간", ((S(Mround((_M.P.stats.time / 60))) .. "분"))}, 2))}, 5), function(r, i)
_M.tx(r[0], ((_M.W / 2) - 98), ((y + 9) + (i * 18)), 12, "#6a5564")
_M.tx(S(r[1]), ((_M.W / 2) + 98), ((y + 9) + (i * 18)), 12, "#2a1d2c", "right")
end)
_M.btn("계속 살아가기", ((_M.W / 2) - 80), Mmin((_M.H - 36), (y + 110)), 160, 32, function()
_M.P.ended = true
_M.wayN = nil
_M.save()
_M.closeM()
_M.growth(function()
_M.home()
if (not T(_M.P.north)) then
_M.northM(function()

end)
end
end)
end, OBJ({c = _M.CORAL}, _K[8]))
end, OBJ({solid = 1, ["end"] = 1}, _K[66]))
end
_M.win2 = function()
local skip
_M.A.start()
_M.A.play("ending")
skip = 0
_M.open(function(t0)
local t
t = (t0 + skip)
_M.pic((("end2" .. S(_M.P.char)) .. S(_M.W)), 0, 0, _M.W, _M.H, function(c)
return _M.V.ending2(c, _M.P.char, t)
end, true)
if LT(6.5, t) then
local y
_M.u.globalAlpha = Mmin(1, ((t - 6.5) / 1.2))
_M.R(0, 0, _M.W, 112, "rgba(12,8,20,.62)")
y = 12
do
local _t460, _t461 = ITER(_M.wrap(_M.D.ENDING2[_M.P.char], (_M.W - 90), 15)), 0
while _t461 < _t460.n do
local l
l = _t460[_t461]
_t461 = _t461 + 1
do
_M.tx(l, (_M.W / 2), y, 15, "#fff", "center", _M.INK)
y = (y + 20)
end
end
end
_M.u.globalAlpha = Mmax(0, Mmin(1, ((t - 9.5) / 1.2)))
do
local _t462, _t463 = ITER(_M.wrap(_M.D.ENDING2.all, (_M.W - 90), 12)), 0
while _t463 < _t462.n do
local l
l = _t462[_t463]
_t463 = _t463 + 1
do
_M.tx(l, (_M.W / 2), (y + 4), 12, "#ffe08a", "center", _M.INK)
y = (y + 16)
end
end
end
_M.u.globalAlpha = 1
end
if LE(t, 11.5) then
_M.tx("누르면 넘어간다", (_M.W - 10), (_M.H - 16), 10, _M.FG, "right", _M.INK)
_M.hit(0, 0, _M.W, _M.H, function()
if LT(0.7, t0) then
skip = 20
end
end)
do return end
end
_M.tx("멸망 100일째", (_M.W / 2), 122, 30, "#fff", "center", "#c51f1a")
_M.tx(("탐사 " .. S(_M.P.stats.runs) .. "회 · 처치 " .. S(_M.P.stats.kills) .. " · Lv " .. S(_M.P.lv)), (_M.W / 2), 158, 12, "#fff", "center", _M.INK)
_M.btn("계속 살아가기", ((_M.W / 2) - 90), (_M.H - 40), 180, 32, function()
_M.P.done2 = true
_M.side = 1
_M.save()
_M.closeM()
_M.home()
_M.tab = "go"
_M.tell("다리는 열려 있다", "재대결과 오늘의 의뢰가 열렸다. 이긴 우두머리를 더 센 모습으로 다시 만날 수 있고, 깊은 밤은 강 건너까지 넓어졌다. 강 건너 지도 아래의 ‘새로 시작’으로 41일째에 다시 돌아갈 수도 있다.", function()
return _M.closeM()
end, "좋다")
end, OBJ({c = _M.CORAL}, _K[8]))
end, OBJ({solid = 1, ["end"] = 1}, _K[66]))
end
_M.inp = OBJ({mx = 0, down = false, held = OBJ({}, nil), press = OBJ({}, nil)}, _K[67])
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
_M.msg = OBJ({a = a, b = OR(b, ""), cls = cls}, _K[68])
_M.msgT = OR(sec, 1.9)
_M.fade = 0
_M.hold = (not (not T(h)))
end
_M.msgOff = function()
do
_M.fade = 0
local _t464 = _M.fade
_M.msgT = _t464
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
push(_M.wait, OBJ({s = s, c = c}, _K[69]))
end
if (LEN(_M.wait) > 5) then
shift(_M.wait)
end
do return end
end
push(_M.notes, OBJ({s = s, c = OR(c, "#ffe3c8"), t = 2.6}, _K[70]))
end
_M.go_ = function(i, opt)
local o, md
do
local _t465 = opt
if not T(_t465) then
_t465 = OBJ({}, nil)
end
o = _t465
end
if (T(_M.E.mateOf(_M.P)) and (not T(o.deep))) then
local th
o.mate = _M.E.makeMate(_M.P, _M.P.mate, _M.S_.slots[_M.P.mate])
do
local _t466
if (_M.D.ZONES[i].id == "span") then
_t466 = _M.E.thirdOf(_M.P)
else
_t466 = ""
end
th = _t466
end
if T(th) then
o.third = _M.E.makeMate(_M.P, th, _M.S_.slots[th])
end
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
local _t467 = _M.overT
_M.riseT = _t467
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
local _t468 = _M.cast
_M.part = _t468
local _t469 = _M.part
_M.find_ = _t469
end
_M.hold = false
_M.msgOff()
md = (T(_M.run.deep) and join(map(_M.E.deepMods(_M.run.deep), function(k)
return _M.D.DEEP_MODS[k].name
end), ", ") or "")
_M.say((T(_M.run.deep) and ("깊은 밤 " .. S(_M.run.deep)) or (T(_M.run.re) and ("재대결 · " .. S(_M.D.BOSSES[_M.run.z.boss].name)) or _M.run.z.name)), (T(_M.run.deep) and (S(_M.run.z.name) .. (T(md) and (" · " .. S(md)) or "")) or (T(_M.run.first) and "우두머리가 무전기 부품을 가졌다. 먼저 방을 뒤져 대비하자" or _M.run.rule.tip)), (T(_M.run.first) and 3.4 or 2.2))
_M.co = nil
_M.coGap = 0
_M.coF = OBJ({}, nil)
do
local l, n
l = ARR({[0] = "회피한 직후 공격하면 올려 친다. 뜬 적은 점프로 쫓아가 때린다", "공중에서 아래 + 공격: 내려찍기", "‘처형’이 뜬 적에게 공격: 끝내고 체력이나 탄약을 얻는다", ("마무리로 날린 적은 다른 적과 벽에 부딪힌다")}, 4)
n = OR(_M.S_.meta.mv, 0)
if ((LT(n, LEN(l)) and (not T(_M.TR))) and (not T(_M.S_.meta.drill))) then
push(_M.wait, OBJ({s = l[n], c = "#ffe08a"}, _K[69]))
_M.S_.meta.mv = (n + 1)
end
end
if T(_M.run.mini) then
_M.say(_M.run.z.name, ("길목 대장 ‘" .. S(_M.D.MINI[_M.run.mini].cap) .. "’를 쓰러뜨리면 길이 열린다"), 2.8)
end
if (_M.run.wx ~= "clear") then
push(_M.wait, OBJ({s = (S(_M.D.WX[_M.run.wx].name) .. ": " .. S(_M.D.WX[_M.run.wx].desc)), c = "#cfe4ff"}, _K[69]))
end
if (T(_M.run.boss) and LT(_M.P.stats.runs, 8)) then
push(_M.wait, OBJ({s = ("우두머리의 방에 있는 ‘" .. S(_M.D.BHAB[_M.run.boss.type][0]) .. "’를 치면 옛 버릇이 나온다"), c = "#7dffe0"}, _K[69]))
end
if (T(_M.run.goal) and LT(_M.P.stats.runs, 5)) then
push(_M.wait, OBJ({s = (S(_M.D.GOAL[_M.run.goal.id].name) .. ": " .. S(_M.D.GOAL[_M.run.goal.id].note)), c = _M.CC[_M.P.char]}, _K[69]))
end
if T(_M.run.mine) then
push(_M.wait, OBJ({s = "이 근처에 쓰러졌던 내가 있다", c = "#a8ff8a"}, _K[69]))
end
if T(_M.run.first) then
push(_M.wait, OBJ({s = "노란 스피커를 켜면 감염자들이 옛 습관대로 줄을 선다", c = "#ffe08a"}, _K[69]))
end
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
local _t471 = _M.P.coach
if not T(_t471) then
_M.P.coach = OBJ({}, nil)
local _t470 = _M.P.coach
_t471 = _t470
end
seen2 = _t471
end
do
local _t472
if (T(p.ground) and LT(p.y, (-40))) then
_t472 = (OR(_M.run.platT, 0) + dt)
else
_t472 = 0
end
_M.run.platT = _t472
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
local _t473, _t474 = ITER(_M.D.COACH), 0
while _t474 < _t473.n do
local q
q = _t473[_t474]
_t474 = _t474 + 1
do
if (((((T(q.when) and (not T(seen2[q.id]))) and (q ~= _M.co)) and ((not T(_M.run.gate)) or T(q.boss))) and ((not T(c)) or LT(c.pri, q.pri))) and T(q.when(_M.run))) then
c = q
end
end
end
end
do
local _t475 = c
if T(_t475) then
_t475 = c.now
end
local _t476 = _t475
if T(_t476) then
_t476 = c.now(_M.run)
end
now = _t476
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
unshift(_M.wait, OBJ({s = n.s, c = n.c}, _K[69]))
end
end
if ((c.id == "alarm") or (c.id == "radio")) then
do
seen2.radio = 1
local _t477 = seen2.radio
seen2.alarm = _t477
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
local _t478, _t479 = ITER(_M.notes), 0
while _t479 < _t478.n do
local n
n = _t478[_t479]
_t479 = _t479 + 1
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
local _t480, _t481 = ITER(evs), 0
while _t481 < _t480.n do
local e
e = _t480[_t481]
_t481 = _t481 + 1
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
i = OBJ({mx = _M.inp.mx, down = _M.inp.down, jumpHeld = (not (not T(_M.inp.held.jump))), gun = (not (not T(_M.inp.held.gun))), atk = ((not (not T(_M.inp.press.atk))) or (not (not T(_M.inp.held.atk)))), jump = (not (not T(_M.inp.press.jump))), dodge = (not (not T(_M.inp.press.dodge))), q = (not (not T(_M.inp.press.q))), e = (not (not T(_M.inp.press.e))), r = (not (not T(_M.inp.press.r))), use = (not (not T(_M.inp.press.use))), heal = (not (not T(_M.inp.press.heal))), bomb = (not (not T(_M.inp.press.bomb))), swap = (not (not T(_M.inp.press.swap))), tag = (not (not T(_M.inp.press.tag)))}, _K[71])
_M.inp.press = OBJ({}, nil)
_M.run:step(i)
do
local _t482, _t483 = ITER(slice(_M.run.ev)), 0
while _t483 < _t482.n do
local e
e = _t482[_t483]
_t483 = _t483 + 1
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
if (not T(_M.TR)) then
_M.coach(dt)
_M.tickNotes(dt)
end
do
local _t484, _t485 = ITER(_M.later), 0
while _t485 < _t484.n do
local q
q = _t484[_t485]
_t485 = _t485 + 1
do
q.t = (q.t - dt)
end
end
end
do
local _t486, _t487 = ITER(filter(_M.later, function(x)
return LE(x.t, 0)
end)), 0
while _t487 < _t486.n do
local q
q = _t486[_t487]
_t487 = _t487 + 1
do
q.f()
end
end
end
_M.later = filter(_M.later, function(q)
return LT(0, q.t)
end)
if ((T(_M.run.dojo) and LT(0, _M.run.dojo.done)) and ((_M.run.t - _M.run.dojo.done) > 1.5)) then
_M.nextDrill()
end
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
local _t488, _t489 = ITER(_M.run.foes), 0
while _t489 < _t488.n do
local f
f = _t488[_t489]
_t489 = _t489 + 1
do
if (((T(f.tr) and (not T(f.dead))) and T(f.aware)) and (Mabs((f.x - _M.run.pl.x)) < 260)) then
do
local _t490 = Object_keys(f.tr)
for _t491 = 0, _t490.n - 1 do
local k = _t490[_t491]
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
_M.rmT = 0
_M.ONEV = OBJ({tagIn = function(e)
_M.A.play("level")
_M.cast = OBJ({s = (T(e.down) and (S(_M.D.CHARS[e.from].name) .. ", 쓰러졌다") or _M.D.CHARS[e.c].name), t = 0}, _K[72])
if T(e.down) then
_M.toast((S(_M.D.CHARS[e.c].name) .. ", 혼자 남았다"), "#ff8f7a")
end
end, snare = function()
return _M.toast("발목이 잡혔다. 점프로 떨쳐라", "#8fe0ff")
end, flood = function()
return _M.A.play("gust")
end, floodWarn = function()
if (not T(_M.P.coach.flood)) then
_M.P.coach.flood = 1
_M.toast("물이 차오른다. 붉은 밸브를 쳐서 빼자", "#8fe0ff")
end
end, drain = function()
_M.A.play("part")
_M.toast("밸브를 돌렸다. 물이 빠진다", _M.MINT)
end, heelWarn = function()
if (not T(_M.P.coach.heel)) then
_M.P.coach.heel = 1
_M.toast("배가 기운다. 모두 한쪽으로 미끄러진다", "#ffd45e")
end
end, crackWarn = function()
if (not T(_M.P.coach.hole)) then
_M.P.coach.hole = 1
_M.toast("금이 간 상판은 곧 꺼진다. 벗어나거나 적을 세워 두자", "#ffd45e")
end
end, relay = function(e)
return _M.say(_M.D.CHARS[e.c].name, _M.D.RELAY[e.c], 2.2, true, "boss")
end, potWarn = function()
if (not T(_M.P.coach.pots)) then
_M.P.coach.pots = 1
_M.toast("위층에서 물건이 떨어진다. 그림자로 적을 끌어들이자", "#ffd45e")
end
end, classOn = function()
return _M.say("문 뒤에 사람이 있다", "감염자가 교실 문을 부수기 전에 막아라", 1.8)
end, classSafe = function()
return _M.toast("문이 열리고 손이 물건을 건넸다", _M.MINT)
end, classLost = function()
return _M.toast("문이 부서졌다. 안에서 뛰쳐나온다", "#ff8f7a")
end, callWind = function()
if (not T(_M.P.coach.caller)) then
_M.P.coach.caller = 1
_M.toast("부르는 자다. 다 부르기 전에 때려서 끊자", "#ffd45e")
end
end, serve = function()
return _M.toast("줄 선 감염자를 먼저 잡아라. 남으면 우두머리가 먹는다", "#ffd45e")
end, hangWarn = function()
if (not T(_M.P.coach.hang)) then
_M.P.coach.hang = 1
_M.toast("머리 위다. 그림자에서 비켜라", "#ff8f7a")
end
end, pairDown = function(e)
return _M.say((S(e.name) .. " 쓰러짐"), (S(_M.josa(e.left, "이", "가")) .. " 거칠어졌다"), 2, true, "boss")
end, drill = function(e)
_M.A.play((LE(e.need, e.n) and "level" or "loot"))
if LE(e.need, e.n) then
local l
do
local _t493 = _M.S_.meta.drl
if not T(_t493) then
_M.S_.meta.drl = OBJ({}, nil)
local _t492 = _M.S_.meta.drl
_t493 = _t492
end
l = _t493
end
l[_M.D.TECH[_M.run.dojo.i].id] = 1
end
end, lull = function(e)
if (e.k == "crawl") then
_M.toast("바닥에서 무언가 기어 나온다", "#ff8f7a")
end
end, bell = function(e)
_M.A.play("radio")
_M.say(_M.D.BHAB[e.b][1], "몸이 기억하는 대로 멈췄다. 지금이다!", 1.7)
end, palSave = function(e)
_M.A.play("heal")
_M.say(_M.D.FOLK[e.k].name, "“눈 떠요! 아직 안 끝났어요!”", 2)
end, palHurt = function(e)
return _M.toast((LT(0, e.n) and (S(_M.D.FOLK[e.k].name) .. ", 다쳤다") or (S(_M.D.FOLK[e.k].name) .. ", 은신처로 물러났다")), "#ff8f7a")
end, habit = function(e)
_M.A.play("radio")
do
local _t494
if T(e.n) then
_t494 = _M.D.HABIT[_M.run.z.id].on
else
_t494 = "소리만 울렸다. 듣는 감염자가 없다"
end
_M.say("", _t494, 1.8)
end
end, ate = function()
return _M.A.play("heal")
end, grub = function(e)
_M.toast((T(e.n) and (S(_M.D.GRUB[e.k].name) .. ((e.n == 2) and ", 도시락에 넣었다" or "")) or (S(_M.D.GRUB[e.k].name) .. ", 가방이 꽉 차 두고 간다")), (T(e.n) and "#ffe08a" or "#ff8f7a"))
end, goal = function(e)
_M.A.play("level")
_M.say("", e.s, 1.8)
end, goalBad = function(e)
return _M.toast(e.s, "#ff8f7a")
end, crack = function(e)
return _M.toast(("소포가 찌그러졌다. " .. S(e.n) .. "번 더 맞으면 부서진다"), "#ffb052")
end, grave = function()
_M.A.play("gearDrop", OBJ({rar = 3}, _K[43]))
_M.say("", "잃었던 물건을 되찾았다", 2)
end, aid = function(e)
_M.A.play("radio")
if (e.who == "*") then
_M.say("도시 곳곳에서", "“듣고 있어요! 힘내요!”", 2.4)
else
_M.say(_M.D.FOLK[e.who].name, _M.D.FOLK[e.who].aid, 2.4)
end
end, note = function(e)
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
_M.btn("주머니에 넣는다", ((_M.W / 2) - 80), (y + 30), 160, 32, _M.guard(_M.closeM), OBJ({c = _M.CORAL}, _K[8]))
end)
end, room = function(e)
_M.rmT = 1.7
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
local _t495, _t496 = ITER(_M.notes), 0
while _t496 < _t495.n do
local n
n = _t495[_t496]
_t496 = _t496 + 1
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
_M.cast = OBJ({s = e.name, t = 0}, _K[72])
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
local _t497
if (_M.run.log.ruleHit == 1) then
_t497 = _M.run.rule.on
else
_t497 = "경보"
end
return _M.toast(_t497, "#ff8f7a")
end, armory = function()
return _M.toast("무기고가 열렸다. 탄약 +6", "#3fe0b8")
end, boss = function(e)
do
local _t498, _t499 = ITER(_M.notes), 0
while _t499 < _t498.n do
local n
n = _t498[_t499]
_t499 = _t499 + 1
do
push(_M.wait, OBJ({s = n.s, c = n.c}, _K[69]))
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
push(_M.wait, OBJ({s = "그사이 해가 졌다", c = "#ffc44d"}, _K[69]))
end
_M.say("쓰러뜨렸다", (T(e.part) and "" or (T(_M.run.z.big) and (T(e.first) and ((_M.run.z.id == "span") and "노래가 멎었다" or (S(_M.josa(_M.run.z.big, "을", "를")) .. " 얻었다. 사람들이 자재도 보탰다")) or "") or "모든 주파수가 조용해졌다")), ((T(e.part) and T(e.first)) and 3.6 or 2), true)
if (T(e.part) and T(e.first)) then
push(_M.later, OBJ({t = 1, f = function()
_M.msg = nil
_M.find_ = nil
_M.part = OBJ({name = e.part, t = 0}, _K[73])
_M.A.play("part")
end}, _K[74]))
end
end, gear = function(e)
local g, r
g = e.g
r = _M.D.RARITY[g.rar]
if LE(3, g.rar) then
if T(_M.msg) then
do
_M.msg.b = ""
local _t500 = _M.msg.b
_M.msg.a = _t500
end
end
_M.find_ = OBJ({g = g, t = 1.6}, _K[75])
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
end}, _K[76])
_M.onEv = function(e)
local f
_M.coF[e.t] = (OR(_M.coF[e.t], 0) + 1)
f = _M.ONEV[e.t]
if T(f) then
f(e)
end
end
_M.after0 = function()
return _M.after()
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
h = (T(_M.run.quit) and "포기하고 돌아왔다" or ((r.how == "escape") and "간신히 빠져나왔다" or ((r.how == "dead") and "쓰러졌다" or (T(r.deep) and (T(r.deep.win) and ("깊은 밤 " .. S(r.deep.n) .. " 통과") or "우두머리를 두고 나왔다") or (T(r.mini) and "길목 돌파" or (T(r.boss) and "구역 확보" or "무사 탈출"))))))
z = _M.run.z.name
do
local _t501 = Object_keys(r.mats)
for _t502 = 0, _t501.n - 1 do
local k = _t501[_t502]
do
if (T(r.mats[k]) or T(r.lost[k])) then
push(rows, OBJ({a = _M.D.MATS[k].name, b = (S(r.mats[k]) .. (T(r.lost[k]) and ("  잃음 " .. S(r.lost[k])) or "")), bad = (not (not T(r.lost[k])))}, _K[77]))
end
end
end
end
if T(r.re) then
unshift(rows, OBJ({a = (T(r.re.daily) and "오늘의 의뢰" or "재대결"), b = (T(r.re.win) and (S((r.re.n + 1)) .. "단계 통과 · 다시 뽑기 " .. S((T(r.re.daily) and "3 · 성장 점수 1" or 1))) or "이기지 못했다"), bad = (not T(r.re.win))}, _K[77]))
end
if (T(r.downs) and TN(LEN(r.downs))) then
push(rows, OBJ({a = "쓰러진 사람", b = join(map(r.downs, function(c)
return (S(_M.D.CHARS[c].name) .. ((c == _M.P.char) and "" or " 이틀 쉼"))
end), ", "), bad = 1}, _K[77]))
end
if T(r.goal) then
local G
G = _M.D.GOAL[_M.P.char]
unshift(rows, OBJ({a = G.name, b = (T(r.goal.ok) and (S(G.done) .. "  부품 2 식량 2") or "못 했다"), bad = (not T(r.goal.ok))}, _K[77]))
end
if T(r.full) then
push(rows, OBJ({a = "꽉 찬 가방 덤", b = join(map(Object_entries(r.full), function(q)
return (S(_M.D.MATS[q[0]].name) .. " " .. S(q[1]))
end), " ")}, _K[78]))
end
if (T(r.grub) and TN(LEN(r.grub))) then
push(rows, OBJ({f = r.grub}, _K[79]))
end
if T(r.grave) then
push(rows, OBJ({a = "쓰러진 자리", b = "다음에 되찾을 수 있다"}, _K[78]))
end
do
local _t503, _t504 = ITER(r.gear), 0
while _t504 < _t503.n do
local g
g = _t503[_t504]
_t504 = _t504 + 1
do
push(rows, OBJ({g = g}, _K[80]))
end
end
end
if (not TN(LEN(rows))) then
push(rows, OBJ({a = "챙긴 물건 없음", b = ""}, _K[78]))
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
_M.tx("첫 탐사라 물건은 모두 지켰다. 다음부터 쓰러지면 물건을 잃는다", (_M.W / 2), y0, 10, "#6a5564", "center")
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
local _t505, _t506 = ITER(rows), 0
while _t506 < _t505.n do
local q
q = _t505[_t506]
_t506 = _t506 + 1
do
if T(q.f) then
forEach(slice(q.f, 0, 8), function(k, i)
return _M.food(k, ((x + 12) + (i * 26)), y, 24)
end)
y = (y + 28)
else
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
end, OBJ({c = _M.CORAL}, _K[8]))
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
local _t507 = r.deep
if T(_t507) then
_t507 = r.deep.got
end
local _t509 = _t507
if not T(_t509) then
local _t508 = r.re
if T(_t508) then
_t508 = r.re.got
end
_t509 = _t508
end
bx = _t509
end
do
local _t510 = r.order
if T(_t510) then
_t510 = r.order.ok
end
ob = _t510
end
_M.btn((T(bx) and "보수 상자 열기" or (T(ob) and "의뢰 상자 열기" or "은신처로")), ((_M.W / 2) - 110), 314, 220, 36, _M.guard(function()
local after
_M.tab = "go"
after = ((T(r.goal) and T(r.goal.log)) and function()
return _M.tell((S(_M.D.GOAL[_M.P.char].name) .. " " .. S(r.goal.n) .. "번째"), (S(r.goal.log) .. (T(r.goal.g) and "\n\n전용 장비를 하나 얻었다." or "")), _M.after0, "적어 둔다")
end or _M.after0)
if T(bx) then
_M.crate(bx, ("깊은 밤 " .. S(r.deep.n)), (T(r.deep.first) and "새 기록" or ""), function()
if T(r.deep.say) then
_M.radio(OBJ({head = ("깊은 밤 " .. S(r.deep.n) .. " · 어딘가의 목소리"), text = r.deep.say}, _K[37]), after)
else
after()
end
end)
else
if T(ob) then
local w_
w_ = r.order.got
_M.crate(w_.g, "이번 보수", ("경험치 +" .. S(w_.xp) .. (T(w_.reroll) and (" · 다시 뽑기 +" .. S(w_.reroll)) or "") .. (T(w_.ammo) and (" · 탄약 +" .. S(w_.ammo)) or "")), after)
else
_M.closeM()
after()
end
end
end), OBJ({c = _M.CORAL, sz = 15}, _K[2]))
end, OBJ({solid = 1}, _K[29]))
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
_M.btn("화면·조작", (x + 16), (y + 34), 150, 30, function()
return _M.settings(function()
_M.closeM()
_M.pause()
end)
end, OBJ({ic = "swap"}, _K[81]))
_M.btn("기술 보기", (x + 174), (y + 34), 150, 30, function()
return _M.techM(function()
_M.closeM()
_M.pause()
end)
end, OBJ({ic = "atk"}, _K[81]))
_M.btn((T(_M.A.mute) and "소리 켜기" or "소리 끄기"), (x + 16), y, 150, 30, function()
_M.A.toggle()
root.STORE.wr("mute", (T(_M.A.mute) and "1" or "0"))
end)
_M.btn((T(_M.V.lowfx()) and "화면 효과 높이기" or "화면 효과 줄이기"), (x + 174), y, 150, 30, function()
_M.V.lowfx((not T(_M.V.lowfx())))
root.STORE.wr("fx", (T(_M.V.lowfx()) and "0" or "1"))
end)
do
local _t511 = _M.run.boss
if T(_t511) then
_t511 = _M.run.boss.dead
end
dn = _t511
end
if T(_M.TR) then
_M.btn("연습 끝내기", (x + 16), (y + 68), 308, 32, function()
_M.closeM()
_M.endTrain()
end)
else
_M.btn((T(dn) and "마무리하고 돌아가기" or ("포기하고 돌아가기" .. (T(_M.run.first) and "" or " (물건을 잃는다)"))), (x + 16), (y + 68), 308, 32, function()
_M.closeM()
_M.paused = false
if (not T(dn)) then
_M.run.quit = 1
end
_M.run:finish((T(_M.run.quit) and "dead" or "extract"))
SETLEN(_M.run.ev, 0)
_M.result(_M.run.over)
end)
end
_M.btn("계속", (x + 16), (y + 106), 308, 38, _M.resume, OBJ({c = _M.CORAL, sz = 15}, _K[2]))
end, OBJ({esc = _M.resume}, _K[82]))
end
_M.kt = "bag"
_M.bs = nil
_M.mr = nil
_M.bg = (-1)
_M.eatI = (-1)
_M.kit = function(t)
local shut
if ((((T(_M.TR) or (not T(_M.run))) or T(_M.run.over)) or LT(0, _M.riseT)) or (T(_M.modal) and (not T(_M.modal.kit)))) then
do return end
end
do
local _t512 = t
if not T(_t512) then
_t512 = _M.kt
end
_M.kt = _t512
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
forEach(ARR({[0] = ARR({[0] = "bag", ("가방")}, 2), ARR({[0] = "tree", ("성장")}, 2), (ARR({[0] = "map", ("지도")}, 2))}, 3), function(_t513, i)
local k, n
k = _t513[0]
n = _t513[1]
return _M.btn(n, (8 + (i * 96)), 6, 92, 28, function()
_M.kt = k
_M.A.play("ui")
end, OBJ({c = ((_M.kt == k) and _M.PAPER or nil), dot = ((k == "tree") and _M.gdot())}, _K[4]))
end)
_M.btn("닫기", (_M.W - 100), 6, 92, 28, shut, OBJ({c = _M.CORAL}, _K[8]))
_M.region(("k" .. S(_M.kt)), 8, 42, (_M.W - 16), (_M.H - 44), function(y)
local _t515
if (_M.kt == "bag") then
_t515 = _M.bagP(8, y, (_M.W - 22))
else
local _t514
if (_M.kt == "tree") then
_t514 = _M.grow(8, y, (_M.W - 22), false)
else
_t514 = _M.mapP(8, y, (_M.W - 22))
end
_t515 = _t514
end
return _t515
end)
end, OBJ({solid = 1, kit = 1, esc = shut}, _K[83]))
end
_M.bagP = function(x, y, w_)
local r, pool, cur, opt, X, bw, n, Y, cells, nm, per, tot, fr, fw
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
local _t516 = Object_keys(_M.D.MATS)
for _t517 = 0, _t516.n - 1 do
local k = _t516[_t517]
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
nm = LEN(cells)
do
local _t518, _t519 = ITER(r.grub), 0
while _t519 < _t518.n do
local k
k = _t518[_t519]
_t519 = _t519 + 1
do
push(cells, ("*" .. S(k)))
end
end
end
if (T(_M.bs) and (not T(r.bag[_M.bs]))) then
_M.bs = nil
end
if LE(LEN(r.grub), _M.bg) then
_M.bg = (-1)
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
local _t521 = a
local _t522 = b
local _t520
if (T(k) and (_M.bs == k)) then
_t520 = _M.PAN2
else
_t520 = "#0d0a14"
end
_M.box(_t521, _t522, 25, 25, _t520, ((T(k) and (_M.bs == k)) and "#fff" or "#3a3248"))
end
if (T(k) and LE(nm, i)) then
local gi0
gi0 = (i - nm)
_M.food(slice(k, 1), (a + 1), (b + 1), 23)
if (_M.bg == gi0) then
_M.R(a, b, 25, 2, "#fff")
end
_M.hit(a, b, 26, 26, function()
_M.bg = ((_M.bg == gi0) and (-1) or gi0)
_M.bs = nil
_M.A.play("ui")
end)
else
if T(k) then
_M.ic(_M.D.MICON[k], (a + 4), (b + 4), 17, _M.D.MATS[k].color)
_M.hit(a, b, 26, 26, function()
do
local _t523
if (_M.bs == k) then
_t523 = nil
else
_t523 = k
end
_M.bs = _t523
end
_M.bg = (-1)
_M.A.play("ui")
end)
end
end
end
i = i + 1
end
end
Y = (Y + ((Mceil((tot / per)) * 27) + 3))
if LE(0, _M.bg) then
local g, fr0
g = r.grub[_M.bg]
_M.tx(_M.D.GRUB[g].name, X, (Y + 6), 12, _M.GOLD)
_M.btn("버리기", (X + 90), Y, 74, 22, function()
r:tossGrub(_M.bg)
_M.bg = (-1)
_M.A.play("land")
end)
fr0 = findIndex(_M.P.pocket, function(q)
return (not T(q))
end)
_M.btn("도시락에 담기", (X + 170), Y, 94, 22, function()
do
local _t525 = g
local _t524
if T(_M.D.GRUB[g].d) then
_t524 = (_M.P.day + _M.D.GRUB[g].d)
else
_t524 = 0
end
_M.P.pocket[fr0] = OBJ({k = _t525, d = _t524}, _K[84])
end
r:tossGrub(_M.bg)
_M.bg = (-1)
r:refresh()
_M.A.play("gear")
end, OBJ({off = LT(fr0, 0)}, _K[9]))
Y = (Y + 28)
end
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
Y = (_M.pa(("우두머리 전리품(칸을 쓰지 않음): " .. join(map(fr, function(_t526)
local k, v
k = _t526[0]
v = _t526[1]
return (S(_M.D.MATS[k].name) .. " " .. S(v))
end), ", ")), X, Y, bw, 10, _M.DIM) + 3)
end
do
local hv, g
hv = r:heavy()
_M.tx((T(hv) and ("짐이 무겁다: 이동 -" .. S(((hv == 2) and 11 or 5)) .. "%, 소리 +" .. S(((hv == 2) and 45 or 20)) .. "%" .. ((hv == 2) and ". 이대로 나가면 재료 덤 25%" or "")) or "90% 넘게 채워 나가면 재료를 덤으로 얻는다"), X, Y, 10, (T(hv) and "#ffb052" or _M.DIM))
Y = (Y + 15)
_M.tx("도시락: 누르면 먹는다", X, Y, 10, _M.DIM)
_M.tx(join(map(_M.E.pairsOf(_M.P), function(o)
return o.q[2]
end), " "), (X + bw), Y, 10, _M.GOLD, "right")
Y = (Y + 13)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
local i = i
do
local g, a
g = _M.P.pocket[i]
a = (X + (i * 42))
_M.box(a, Y, 38, 38, "#0d0a14", (T(g) and _M.GOLD or "#3a3248"))
if T(g) then
_M.food(g.k, (a + 3), (Y + 3), 32)
_M.hit(a, Y, 40, 38, function()
_M.eatI = ((_M.eatI == i) and (-1) or i)
_M.A.play("ui")
end)
if (_M.eatI == i) then
_M.R(a, Y, 38, 2, "#fff")
end
end
end
end
i = i + 1
end
end
Y = (Y + 42)
g = (LE(0, _M.eatI) and _M.P.pocket[_M.eatI])
if T(g) then
_M.tx((S(_M.D.GRUB[g.k].name) .. ": " .. S(_M.D.GRUB[g.k].desc)), X, (Y + 6), 10, _M.FG)
_M.btn("먹는다", ((X + bw) - 72), Y, 70, 22, function()
if T(r:eatPocket(_M.eatI)) then
_M.A.play("heal")
_M.eatI = (-1)
SETLEN(r.ev, 0)
_M.save()
end
end, OBJ({c = _M.CORAL}, _K[8]))
Y = (Y + 27)
end
end
_M.tx(("바로 쓰기 · 붕대 " .. S(_M.P.items.bandage) .. " · 화염병 " .. S(_M.P.items.molotov) .. " · 탄약 " .. S(_M.P.mats.ammo)), X, Y, 10, _M.DIM)
Y = (Y + 15)
fw = ((bw - 5) / 2)
forEach(r:fieldList(), function(q, i)
local a, b
a = (X + (MOD(i, 2) * (fw + 5)))
b = (Y + (Mfloor((i / 2)) * 39))
do
local _t532 = q.f.name
local _t533 = a
local _t534 = b
local _t535 = fw
local _t531 = (not T(q.ok))
local _t530
if T(q.why) then
_t530 = q.why
else
_t530 = (join(map(Object_entries(q.f.cost), function(_t529)
local k, v
k = _t529[0]
v = _t529[1]
return (S(_M.D.MATS[k].name) .. " " .. S(v))
end), " ") .. " · " .. S(q.f.desc) .. (((q.left == nil) or (q.left == nil)) and "" or (" · " .. S(q.left) .. "번")))
end
_M.btn(_t532, _t533, _t534, _t535, 34, function()
local ev
if T(r:field(q.k)) then
_M.A.play((T(_M.D.FIELD[q.k].heal) and "heal" or "loot"))
end
ev = filter(r.ev, function(e)
return (e.t ~= "field")
end)
SETLEN(r.ev, 0)
do
local _t527, _t528 = ITER(ev), 0
while _t528 < _t527.n do
local e
e = _t527[_t528]
_t528 = _t528 + 1
do
_M.V.event(e)
_M.onEv(e)
end
end
end
_M.coF.field = 1
_M.save()
end, OBJ({off = _t531, sub = _t530}, _K[85]))
end
end)
Y = (Y + ((3 * 39) + 4))
if T(cur) then
Y = _M.gcard(cur, X, Y, bw, 1, true)
else
Y = (_M.pa((S(_M.D.SLOT[_M.gs].name) .. " 부위가 비어 있다"), X, Y, bw, 12, _M.DIM) + 4)
end
do
local _t536, _t537 = ITER(opt), 0
while _t537 < _t536.n do
local g
g = _t536[_t537]
_t537 = _t537 + 1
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
local _t538 = (all or r:known(q.id))
if not T(_t538) then
_t538 = (q.kind == "boss")
end
local _t539 = _t538
if not T(_t539) then
_t539 = (q.kind == "exit")
end
return _t539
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
local _t540
if (T(r.order) and (not T(r.order.done))) then
_t540 = concat(map(filter(r.order.pts, function(a)
return (not T(a.done))
end), function(a)
return a.room
end), ((T(r.order.foe) and (not T(r.order.foe.dead))) and ARR({[0] = r.order.foe.room}, 1) or ARR({}, 0)))
else
_t540 = ARR({}, 0)
end
goal = _t540
end
cx = function(q)
return ((ox + (q.c * PW)) + (PW / 2))
end
cy = function(q)
return ((y + ((q.r - r0) * PH)) + (PH / 2))
end
do
local _t541
if (((_M.mr ~= nil) and T(r.rooms[_M.mr])) and includes(vis, r.rooms[_M.mr])) then
_t541 = r.rooms[_M.mr]
else
_t541 = r.room
end
s = _t541
end
nm = function(q)
local _t542
if (T(q.visited) or all) then
_t542 = q.name
else
_t542 = _M.D.HINT[q.kind]
end
return _t542
end
bx = function(q)
return (T(q.visited) and LEN(filter(q.conts, function(c)
return (((not T(c.done)) and (not T(c.hid))) and (not T(c.lock)))
end)) or 0)
end
do
local _t543, _t544 = ITER(r.links), 0
while _t544 < _t543.n do
local l
l = _t543[_t544]
_t544 = _t544 + 1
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
local _t545, _t546 = ITER(vis), 0
while _t546 < _t545.n do
local q
q = _t545[_t546]
_t546 = _t546 + 1
do
local X, Y, me, col, nt, ln
X = (cx(q) - (bw / 2))
Y = (cy(q) - (bh / 2))
me = (q == r.room)
do
local _t547
if (q.kind == "boss") then
_t547 = _M.CORAL
else
_t547 = (((q.kind == "exit") or (q.kind == "start")) and "#39e08c" or ((q.kind == "secret") and _M.GOLD or "#d8cde0"))
end
col = _t547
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
local _t548, _t549 = ITER(ev), 0
while _t549 < _t548.n do
local e
e = _t548[_t549]
_t549 = _t549 + 1
do
_M.V.event(e)
_M.onEv(e)
end
end
end
r:refresh()
end
end, OBJ({off = (not T(n)), c = _M.CORAL, sub = (TN(c) and (S(c) .. "초") or "")}, _K[65]))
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
_M.LAND = OBJ({atk = ARR({[0] = 84, 52, (52)}, 3), dodge = ARR({[0] = 64, 134, (40)}, 3), jump = ARR({[0] = 60, 204, (36)}, 3), q = ARR({[0] = 54, 270, (34)}, 3), e = ARR({[0] = 54, 330, (34)}, 3), r = ARR({[0] = 54, 390, (34)}, 3), bomb = ARR({[0] = 44, 445, (30)}, 3), gun = ARR({[0] = 48, 44, (202)}, 3), heal = ARR({[0] = 46, 44, (258)}, 3), use = ARR({[0] = 64, 50, (134)}, 3), tag = ARR({[0] = 54, 126, (110)}, 3)}, _K[86])
_M.BIG = OBJ({atk = ARR({[0] = 100, 60, (60)}, 3), dodge = ARR({[0] = 76, 158, (48)}, 3), jump = ARR({[0] = 72, 240, (44)}, 3), q = ARR({[0] = 64, 316, (42)}, 3), e = ARR({[0] = 64, 388, (42)}, 3), r = ARR({[0] = 64, 460, (42)}, 3), bomb = ARR({[0] = 54, 114, (200)}, 3), gun = ARR({[0] = 58, 48, (218)}, 3), heal = ARR({[0] = 54, 48, (282)}, 3), use = ARR({[0] = 72, 130, (134)}, 3), tag = ARR({[0] = 58, 214, (120)}, 3)}, _K[86])
_M.PADN = OBJ({atk = "공격", dodge = "회피", jump = "점프", q = "스킬 1", e = "스킬 2", r = "스킬 3", bomb = "화염병", gun = "총", heal = "붕대", use = "뒤지기", tag = "교대", stick = "이동"}, _K[87])
_M.MUST = ARR({[0] = "atk", "dodge", "jump", "use", "stick", "top", "note", ("offer")}, 8)
_M.CFG = OBJ({pad = OBJ({}, nil), hud = OBJ({}, nil), pa = 0.86, ac = 0, pn = 0, mv = "float", cam = 1, shake = 1, vib = 1, num = 1, mus = 1, sfx = 1, keys = OBJ({}, nil)}, _K[88])
_M.pads = ARR({}, 0)
_M.ACC = ARR({[0] = ARR({[0] = "주황", ("#ff4b36")}, 2), ARR({[0] = "노랑", ("#ffb52e")}, 2), ARR({[0] = "초록", ("#4fd06a")}, 2), ARR({[0] = "청록", ("#2fd6c0")}, 2), ARR({[0] = "파랑", ("#4f9dff")}, 2), (ARR({[0] = "분홍", ("#ff6fae")}, 2))}, 6)
_M.PNS = ARR({[0] = ARR({[0] = "보라", "#17121f", ("#241d31")}, 3), ARR({[0] = "먹색", "#141518", ("#24272c")}, 3), ARR({[0] = "남색", "#0f1728", ("#1b2843")}, 3), (ARR({[0] = "풀색", "#101c18", ("#1b3029")}, 3))}, 4)
_M.mslow = 0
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
local _t550, _t551, _t552 = pcall(function()
o = JSON_parse(t)
end)
if _t550 and _t551 == RET then return _t552 end
if not _t550 then
local e = _t551
do return end
end
end
if ((((not T(o)) or (not T(o.pad))) or (not T(o.hud))) or (not T(o.keys))) then
do return end
end
do
local _t553 = Object_keys(_M.CFG)
for _t554 = 0, _t553.n - 1 do
local k = _t553[_t554]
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
return ((k == "stick") and OBJ({a = "l", x = 78, y = 74, s = 84}, _K[89]) or OBJ({a = "r", x = _M.LAND[k][1], y = _M.LAND[k][2], s = _M.LAND[k][0]}, _K[89]))
end
_M.padAt = function(k)
local c, r
do
local _t555 = _M.CFG.pad[k]
if not T(_t555) then
_t555 = _M.padDef(k)
end
c = _t555
end
r = (c.s / 2)
do
local _t558 = r
local _t557 = (_M.W - r)
local _t556
if (c.a == "l") then
_t556 = c.x
else
_t556 = (_M.W - c.x)
end
return OBJ({x = Mmax(_t558, Mmin(_t557, _t556)), y = Mmax(r, Mmin((_M.H - r), (_M.H - c.y))), r = r, off = c.off}, _K[90])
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
end}, _K[91]), map = OBJ({n = "지도·방 이름", a = "l", b = function()
return ARR({[0] = 6, 60, 150, (62)}, 4)
end}, _K[91]), top = OBJ({n = "시간·가방·멈춤", a = "r", b = function()
return ARR({[0] = (_M.W - 172), 6, 166, (28)}, 4)
end}, _K[91]), streak = OBJ({n = "연속 처치", a = "r", b = function()
return ARR({[0] = (_M.W - 92), 40, 84, (26)}, 4)
end}, _K[91]), note = OBJ({n = "안내·우두머리", a = "c", b = function()
local c, w_
do
local _t559 = _M.mid()
c = _t559[0]
w_ = _t559[1]
end
do
return ARR({[0] = (c - (w_ / 2)), 4, w_, (50)}, 4)
end
end}, _K[91]), offer = OBJ({n = "장비 바꿔 들기", a = "c", b = function()
local l, w_
l = (T(_M.touch) and 176 or ((_M.W / 2) - 160))
w_ = (T(_M.touch) and Mmin(300, ((_M.W - 176) - 96)) or 320)
do
return ARR({[0] = l, (_M.H - (T(_M.touch) and 104 or 86)), w_, (36)}, 4)
end
end}, _K[91]), bar = OBJ({n = "스킬 줄", a = "c", b = function()
return ARR({[0] = ((_M.W / 2) - 108), (_M.H - 44), 216, (36)}, 4)
end}, _K[91])}, _K[92])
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
local _t560
if (c.a == "l") then
_t560 = c.x
else
_t560 = ((c.a == "r") and ((_M.W - c.x) - w_) or (((_M.W / 2) + c.x) - (w_ / 2)))
end
x = _t560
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
_M.GT = OBJ({x = Mround(q[0]), y = Mround(q[1]), bx = b[0], by = b[1], s = q[4]}, _K[93])
fn()
_M.GT = nil
_M.u:restore()
end
_M.setGrp = function(k, x, y, sc)
local b, w_, c, m, a
b = _M.GRP[k].b()
w_ = (b[2] * sc)
do
local _t561 = _M.CFG.hud[k]
if not T(_t561) then
_t561 = OBJ({}, nil)
end
c = _t561
end
m = (x + (w_ / 2))
a = (LT(m, (_M.W * 0.36)) and "l" or (LT((_M.W * 0.64), m) and "r" or "c"))
do
local _t563 = a
local _t562
if (a == "l") then
_t562 = x
else
_t562 = ((a == "r") and ((_M.W - x) - w_) or (m - (_M.W / 2)))
end
_M.CFG.hud[k] = OBJ({a = _t563, x = Mround(_t562), y = Mround(y), s = sc, off = (not (not T(c.off)))}, _K[94])
end
end
_M.setPad = function(k, x, y, sc)
local c, a
do
local _t564 = _M.CFG.pad[k]
if not T(_t564) then
_t564 = OBJ({}, nil)
end
c = _t564
end
a = (LT(x, (_M.W / 2)) and "l" or "r")
do
local _t566 = a
local _t565
if (a == "l") then
_t565 = x
else
_t565 = (_M.W - x)
end
_M.CFG.pad[k] = OBJ({a = _t566, x = Mround(_t565), y = Mround((_M.H - y)), s = sc, off = (not (not T(c.off)))}, _K[94])
end
end
_M.flip = function()
do
local _t567 = Object_keys(_M.PADN)
for _t568 = 0, _t567.n - 1 do
local k = _t567[_t568]
do
local c
do
local _t569 = _M.CFG.pad[k]
if not T(_t569) then
_t569 = _M.padDef(k)
end
c = _t569
end
_M.CFG.pad[k] = OBJ({a = ((c.a == "l") and "r" or "l"), x = c.x, y = c.y, s = c.s, off = (not (not T(c.off)))}, _K[94])
end
end
end
do
local _t570 = Object_keys(_M.GRP)
for _t571 = 0, _t570.n - 1 do
local k = _t570[_t571]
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
local _t572 = Object_keys(_M.BIG)
for _t573 = 0, _t572.n - 1 do
local k = _t572[_t573]
do
_M.CFG.pad[k] = OBJ({a = "r", x = _M.BIG[k][1], y = _M.BIG[k][2], s = _M.BIG[k][0], off = false}, _K[94])
end
end
end
_M.CFG.pad.stick = OBJ({a = "l", x = 86, y = 84, s = 104, off = false}, _K[94])
end
if (n == "mini") then
_M.CFG.pa = 0.5
do
local _t574, _t575 = ITER(ARR({[0] = "map", ("streak")}, 2)), 0
while _t575 < _t574.n do
local k
k = _t574[_t575]
_t575 = _t575 + 1
do
local q
q = _M.grpAt(k)
_M.setGrp(k, q[0], q[1], 1)
_M.CFG.hud[k].off = true
end
end
end
do
local _t576 = Object_keys(_M.PADN)
for _t577 = 0, _t576.n - 1 do
local k = _t576[_t577]
do
local c
c = _M.padDef(k)
_M.CFG.pad[k] = OBJ({a = c.a, x = c.x, y = c.y, s = Mround((c.s * 0.85)), off = false}, _K[94])
end
end
end
end
_M.saveCfg()
end
_M.ACTS = ARR({[0] = ARR({[0] = "left", "왼쪽", ("left")}, 3), ARR({[0] = "right", "오른쪽", ("right")}, 3), ARR({[0] = "down", "아래", ("down")}, 3), ARR({[0] = "jump", "점프", ("space")}, 3), ARR({[0] = "atk", "공격", ("j")}, 3), ARR({[0] = "dodge", "회피", ("k")}, 3), ARR({[0] = "gun", "총", ("l")}, 3), ARR({[0] = "q", "스킬 1", ("u")}, 3), ARR({[0] = "e", "스킬 2", ("i")}, 3), ARR({[0] = "r", "스킬 3", ("o")}, 3), ARR({[0] = "use", "뒤지기", ("e")}, 3), ARR({[0] = "heal", "붕대", ("q")}, 3), ARR({[0] = "bomb", "화염병", ("f")}, 3), ARR({[0] = "swap", "바꿔 들기", ("r")}, 3), ARR({[0] = "tag", "교대", ("g")}, 3), ARR({[0] = "bag", "가방", ("b")}, 3), ARR({[0] = "tree", "성장", ("t")}, 3), (ARR({[0] = "map", "지도", ("m")}, 3))}, 18)
_M.DEFK = OBJ({space = "jump", w = "jump", up = "jump", j = "atk", z = "atk", k = "dodge", x = "dodge", lshift = "dodge", l = "gun", c = "gun", u = "q", ["1"] = "q", i = "e", ["2"] = "e", o = "r", ["3"] = "r", e = "use", q = "heal", f = "bomb", r = "swap", g = "tag", b = "bag", tab = "bag", t = "tree", m = "map", left = "left", a = "left", right = "right", d = "right", down = "down", s = "down"}, _K[95])
_M.KNM = OBJ({space = "Space", lshift = "Shift", rshift = "오른쪽 Shift", lctrl = "Ctrl", rctrl = "오른쪽 Ctrl", lalt = "Alt", left = "←", right = "→", up = "↑", down = "↓", tab = "Tab", ["return"] = "Enter", backspace = "⌫"}, _K[96])
_M.actOf = function(k)
local d
do
local _t578 = Object_keys(_M.CFG.keys)
for _t579 = 0, _t578.n - 1 do
local a = _t578[_t579]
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
local _t580
if (T(d) and (((((not T(_M.CFG.keys[d])) or (k == "left")) or (k == "right")) or (k == "down")) or (k == "up"))) then
_t580 = d
else
_t580 = nil
end
return _t580
end
end
_M.keyOf = function(a)
local _t581 = _M.CFG.keys[a]
if not T(_t581) then
_t581 = find(_M.ACTS, function(q)
return (q[0] == a)
end)[2]
end
return _t581
end
_M.keyNm = function(a)
local k
k = _M.keyOf(a)
do
local _t582 = _M.KNM[k]
if not T(_t582) then
_t582 = toUpperCase(k)
end
return _t582
end
end
_M.disc = function(x, y, r, c)
_M.u.fillStyle = c
_M.u:beginPath()
_M.u:arc(x, y, r, 0, 6.2832)
fill(_M.u)
end
_M.useT = function()
local _t583
if T(_M.run.near) then
_t583 = OR(_M.D.CONTAINERS[_M.run.near.k].label, "뒤지기")
else
_t583 = ((T(_M.run.nearExit) and (_M.run.nearExit.kind == "door")) and ((not T(_M.run:canPass(_M.run.nearExit))) and "" or (T(_M.run.room.hot) and "물러나기" or ((_M.run.nearExit.dir == "u") and "올라가기" or ((_M.run.nearExit.dir == "d") and "내려가기" or "들어가기")))) or ((T(_M.run.nearExit) and ((_M.run.nearExit.kind ~= "start") or LT(4, _M.run.t))) and "탈출" or ""))
end
return _t583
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
local _t584, _t585 = ITER(ARR({[0] = ARR({[0] = "left", (-34), 0, 29, (3.1416)}, 5), ARR({[0] = "right", 34, 0, 29, (0)}, 5), (ARR({[0] = "down", 0, 44, 18, (1.5708)}, 5))}, 3)), 0
while _t585 < _t584.n do
local n, dx, dy, r, a
local _t586 = _t584[_t585]
n = _t586[0]
dx = _t586[1]
dy = _t586[2]
r = _t586[3]
a = _t586[4]
_t585 = _t585 + 1
do
local x, y, R0, on
x = (g.x + (dx * k))
y = Mmin((_M.H - (r * k)), (g.y + (dy * k)))
R0 = (r * k)
on = (not (not T(_M.dirs[n])))
push(_M.pads, OBJ({k = n, x = x, y = y, r = R0, dir = 1}, _K[97]))
_M.u.globalAlpha = _M.CFG.pa
_M.disc(x, y, R0, "#d8cde0")
_M.disc(x, y, (R0 - 2), (on and "#4a3f5e" or "#17121f"))
_M.u.fillStyle = "#d8cde0"
_M.u:beginPath()
do
local _t587, _t588 = ITER(ARR({[0] = ARR({[0] = 0, (0.5)}, 2), ARR({[0] = 2.3, (0.45)}, 2), (ARR({[0] = 3.98, (0.45)}, 2))}, 3)), 0
while _t588 < _t587.n do
local q, z
local _t589 = _t587[_t588]
q = _t589[0]
z = _t589[1]
_t588 = _t588 + 1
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
local _t590
if T(_M.stick) then
_t590 = _M.stick.x
else
_t590 = g.x
end
sx = _t590
end
do
local _t591
if T(_M.stick) then
_t591 = _M.stick.y
else
_t591 = g.y
end
sy = _t591
end
_M.u.globalAlpha = (T(_M.stick) and 0.7 or (_M.CFG.pa * 0.48))
_M.disc(sx, sy, g.r, "rgba(216,205,224,.5)")
_M.disc(sx, sy, (g.r - 2), "rgba(18,14,26,.7)")
do
local _t593 = sx
local _t592
if T(_M.stick) then
_t592 = _M.stick.kx
else
_t592 = 0
end
local _t596 = (_t593 + _t592)
local _t595 = sy
local _t594
if T(_M.stick) then
_t594 = _M.stick.ky
else
_t594 = 0
end
_M.disc(_t596, (_t595 + _t594), (18 * k), "#d8cde0")
end
_M.u.globalAlpha = 1
end
_M.tagFace = function(q, x, y, r)
local z
z = Mround((r * 1.5))
_M.u:save()
_M.u:beginPath()
_M.u:arc(x, y, (r - 3), 0, 6.2832)
_M.u:clip()
_M.pic((("tf" .. S(q.face)) .. S(z)), (x - (z / 2)), (y - (z / 2)), z, z, function(c)
local _t598 = c
local _t599 = q.face
local _t600 = OBJ({}, nil)
local _t597
if T(_M.run.mate) then
_t597 = _M.V.look(_M.run.mate)
else
_t597 = _M.V.kit(q.face)
end
return _M.V.portrait(_t598, _t599, _t600, OBJ({face = 1, look = _t597}, _K[55]))
end)
_M.u:restore()
_M.R((x - (r * 0.7)), (y + (r * 0.62)), (r * 1.4), 5, "#0a0710")
_M.R(((x - (r * 0.7)) + 1), ((y + (r * 0.62)) + 1), (((r * 1.4) - 2) * Mmin(1, q.hp)), 3, (LT(q.hp, 0.35) and "#ff5a40" or _M.MINT))
end
_M.thirdFace = function()
local th, g2, r, x, y, z
th = _M.run.third
if (((not T(th)) or (not T(th.b))) or (not T(_M.run.mate))) then
do return end
end
g2 = _M.padAt("tag")
r = (g2.r * 0.55)
x = (T(_M.touch) and ((g2.x - g2.r) - (r * 0.5)) or ((_M.W / 2) + 150))
y = (T(_M.touch) and (g2.y - (g2.r * 0.8)) or (_M.H - 24))
_M.disc(x, y, r, (T(th.b.dead) and "#5a5068" or "#8a9aa0"))
_M.disc(x, y, (r - 2), "#17121f")
z = Mround((r * 1.5))
_M.u:save()
_M.u:beginPath()
_M.u:arc(x, y, (r - 2), 0, 6.2832)
_M.u:clip()
_M.pic((("t3" .. S(th.cp.char)) .. S(z)), (x - (z / 2)), (y - (z / 2)), z, z, function(c)
return _M.V.portrait(c, th.cp.char, OBJ({}, nil), OBJ({face = 1, look = _M.V.look(th.cp)}, _K[55]))
end)
_M.u:restore()
_M.R((x - (r * 0.7)), (y + (r * 0.7)), ((r * 1.4) * Mmin(1, th.b.r)), 3, _M.MINT)
end
_M.drawPads = function()
local p, s, ids, ut, free, info
_M.thirdFace()
p = _M.run.pl
s = _M.run.st
ids = _M.E.skillsOf(_M.run.cp)
ut = (T(p.search) and "" or _M.useT())
do
local _t601 = s.charge
if T(_t601) then
_t601 = LE(3, p.chg)
end
free = _t601
end
info = OBJ({}, nil)
forEach(ARR({[0] = "q", "e", ("r")}, 3), function(k, i)
if T(ids[i]) then
info[k] = OBJ({ic = OR(_M.SIC[ids[i]], "arc"), cd = Mmax(0, (p.cds[i] / _M.run:cdMax(i))), c = _M.KC[i]}, _K[98])
end
end)
if T(_M.run.gun) then
info.gun = OBJ({ic = "gun", n = _M.P.mats.ammo, off = (LE(_M.P.mats.ammo, 0) and (not T(free))), c = (T(free) and _M.GOLD or "#d8cde0")}, _K[99])
end
info.heal = OBJ({ic = "heal", n = _M.P.items.bandage, off = (not T(_M.P.items.bandage)), c = ((((LT(p.hp, (s.hp * 0.35)) and LT(0, _M.P.items.bandage)) and LE(p.use, 0)) and (Msin((_M.clock * 12)) > 0)) and "#fff" or "#ff6a62")}, _K[99])
info.bomb = OBJ({ic = "bomb", n = _M.P.items.molotov, off = (not T(_M.P.items.molotov)), c = "#ffb052"}, _K[99])
if T(_M.run.mate) then
local b
b = _M.run.bench
info.tag = OBJ({ic = "tag", face = _M.run.mate.char, hp = (T(b.dead) and 0 or b.r), off = b.dead, cd = (T(b.dead) and 0 or Mmax(0, (OR(_M.run.tagCd, 0) / _M.D.TAG.cd))), c = (T(b.dead) and "#5a5068" or (((LT(p.hp, (s.hp * 0.4)) and LT(0.5, b.r)) and (Msin((_M.clock * 12)) > 0)) and "#fff" or _M.MINT))}, _K[100])
end
_M.pads = ARR({}, 0)
if T(_M.touch) then
info.atk = OBJ({ic = "atk", c = _M.CORAL}, _K[101])
info.dodge = OBJ({ic = "dodge", c = "#d8cde0"}, _K[101])
info.jump = OBJ({ic = "jump", c = "#d8cde0"}, _K[101])
if T(ut) then
info.use = OBJ({t = ut, c = _M.GOLD}, _K[102])
end
do
local _t602 = Object_keys(_M.LAND)
for _t603 = 0, _t602.n - 1 do
local k = _t602[_t603]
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
local _t604 = _M.co
if T(_t604) then
_t604 = (_M.co.bt == k)
end
local _t607 = _t604
if not T(_t607) then
local _t605 = _M.TR
if T(_t605) then
_t605 = _M.TR.cue
end
local _t606 = _t605
if T(_t606) then
_t606 = (_M.TR.cue[0] == k)
end
_t607 = _t606
end
local _t608 = _t607
if T(_t608) then
_t608 = (Msin((_M.clock * 10)) > 0)
end
hint = _t608
end
do
local _t609 = _M.deny[k]
if T(_t609) then
_t609 = ((_M.clock - _M.deny[k]) < 0.25)
end
no = _t609
end
push(_M.pads, OBJ({k = k, x = x, y = y, r = r}, _K[103]))
_M.u.globalAlpha = (_M.CFG.pa * (T(q.off) and 0.52 or 1))
do
local _t612 = x
local _t613 = y
local _t614 = r
local _t611
if T(hint) then
_t611 = "#fff"
else
local _t610
if T(no) then
_t610 = _M.CORAL
else
_t610 = (LT(0, q.cd) and "#5a5068" or q.c)
end
_t611 = _t610
end
_M.disc(_t612, _t613, _t614, _t611)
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
if T(q.face) then
_M.tagFace(q, x, y, r)
else
if T(q.t) then
_M.tx(q.t, x, (y - 6), 12, _M.INK, "center")
else
_M.ic(q.ic, (x - (z / 2)), (y - (z / 2)), z, (LT(0, q.cd) and "#8f8499" or q.c))
end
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
l = filter(ARR({[0] = "q", "e", "r", "gun", "heal", "bomb", ("tag")}, 7), function(k)
return info[k]
end)
x0 = ((_M.W / 2) - ((LEN(l) * 36) / 2))
forEach(l, function(k, i)
local q, x, y, no, hint
q = info[k]
x = (x0 + (i * 36))
y = (_M.H - 40)
do
local _t615 = _M.deny[k]
if T(_t615) then
_t615 = ((_M.clock - _M.deny[k]) < 0.25)
end
no = _t615
end
do
local _t616 = _M.co
if T(_t616) then
_t616 = (_M.co.bt == k)
end
local _t619 = _t616
if not T(_t619) then
local _t617 = _M.TR
if T(_t617) then
_t617 = _M.TR.cue
end
local _t618 = _t617
if T(_t618) then
_t618 = (_M.TR.cue[0] == k)
end
_t619 = _t618
end
local _t620 = _t619
if T(_t620) then
_t620 = (Msin((_M.clock * 10)) > 0)
end
hint = _t620
end
_M.u.globalAlpha = (T(q.off) and 0.5 or 0.95)
do
local _t623 = x
local _t624 = y
local _t622
if T(hint) then
_t622 = "#fff"
else
local _t621
if T(no) then
_t621 = _M.CORAL
else
_t621 = (LT(0, q.cd) and "#5a5068" or q.c)
end
_t622 = _t621
end
_M.box(_t623, _t624, 32, 32, "#17121f", _t622)
end
if T(q.face) then
_M.tagFace(q, (x + 16), (y + 16), 15)
else
_M.ic(q.ic, (x + 6), (y + 5), 20, (LT(0, q.cd) and "#8f8499" or q.c))
end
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
_M.sky = function(k)
if (k == "rain") then
do
local i
i = 0
while true do
if not LT(i, 46) then break end
do
local a, v, yy, X
a = MOD((i * 97.3), _M.W)
v = (430 + (MOD(i, 5) * 60))
yy = (MOD(((_M.clock * v) + (i * 61)), (_M.H + 30)) - 20)
X = MOD(((a + _M.W) - MOD((yy * 0.22), _M.W)), _M.W)
_M.R(X, yy, 1, (11 + (MOD(i, 3) * 3)), "rgba(190,220,255,.38)")
end
i = i + 1
end
end
_M.R(0, 0, _M.W, _M.H, "rgba(30,50,90,.16)")
else
if (k == "fog") then
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local i = i
do
local X
X = (-MOD(((_M.clock * (9 + (i * 6))) + (i * 300)), (_M.W + 200)))
do
local _t625, _t626 = ITER(ARR({[0] = 0, ((_M.W + 200))}, 2)), 0
while _t626 < _t625.n do
local o
o = _t625[_t626]
_t626 = _t626 + 1
do
_M.pic(("fog" .. S(i)), (X + o), (90 + (i * 60)), (_M.W + 200), 130, function(c)
local q
q = c:getContext("2d")
do
local j
j = 0
while true do
if not LT(j, 14) then break end
do
local gx, g
gx = MOD(((j * 173) + (i * 57)), (c.width - 160))
g = q:createRadialGradient((gx + 80), 65, 4, (gx + 80), 65, 78)
g:addColorStop(0, "rgba(214,222,230,.2)")
g:addColorStop(1, "rgba(214,222,230,0)")
q.fillStyle = g
q:fillRect(gx, 0, 160, 130)
end
j = j + 1
end
end
end)
end
end
end
end
end
i = i + 1
end
end
_M.R(0, 0, _M.W, _M.H, "rgba(190,200,212,.13)")
else
if (k == "dark") then
_M.pic(("drk" .. S(_M.W)), 0, 0, _M.W, _M.H, function(c)
local q, g
q = c:getContext("2d")
g = q:createRadialGradient((_M.W / 2), (_M.H * 0.55), 60, (_M.W / 2), (_M.H * 0.55), (_M.W * 0.52))
g:addColorStop(0, "rgba(6,5,20,0)")
g:addColorStop(0.55, "rgba(6,5,20,.5)")
g:addColorStop(1, "rgba(6,5,20,.86)")
q.fillStyle = g
q:fillRect(0, 0, _M.W, _M.H)
end)
else
if (k == "heat") then
_M.R(0, 0, _M.W, _M.H, ("rgba(255,120,30," .. S((0.09 + (0.03 * Msin((_M.clock * 2))))) .. ")"))
end
end
end
end
end
_M.hud = function()
local p, s, b, o
p = _M.run.pl
s = _M.run.st
b = _M.run.boss
_M.sky(_M.run.wx)
if LT(0, p.daze) then
_M.R(0, 0, _M.W, _M.H, ("rgba(255,255,255," .. S(Mmin(0.6, (p.daze * 0.5))) .. ")"))
end
_M.grp("stat", function()
local hk
_M.box(6, 6, 42, 50, "#7a1420", "#0a0710")
_M.pic((("hf" .. S(_M.run.cp.char)) .. S(JSON_stringify(_M.run.cp.eq))), 8, 8, 38, 46, function(c)
return _M.V.portrait(c, _M.run.cp.char, OBJ({}, nil), OBJ({face = 1, look = _M.V.look(_M.run.cp)}, _K[55]))
end)
do
local _t628 = _M.P.lv
local _t627
if TN(LEN(_M.run.cp.jobs)) then
_t627 = _M.D.JOBS[_M.run.cp.jobs[(LEN(_M.run.cp.jobs) - 1)]].name
else
_t627 = _M.D.CHARS[_M.run.cp.char].role
end
_M.tx(("Lv " .. S(_t628) .. " " .. S(_t627)), 53, 6, 12, _M.FG, "left", _M.INK)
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
local _t630 = (p.stam / s.stam)
local _t629
if ((_M.clock - _M.tired) < 0.4) then
_t629 = _M.CORAL
else
_t629 = _M.MINT
end
_M.gauge(54, 37, 112, 4, _t630, _t629, "#173a34")
end
_M.box(52, 44, 116, 6, "#0a0710")
_M.gauge(54, 46, 112, 2, (_M.P.xp / _M.E.xpNeed(_M.P.lv)), _M.GOLD, "#3a3018")
end)
if T(_M.run.dojo) then
_M.drawDojo()
_M.btn("", 6, 62, 32, 26, _M.pause, OBJ({ed = "#4a4058"}, _K[104]))
_M.R(17, 68, 3, 12, _M.FG)
_M.R(23, 68, 3, 12, _M.FG)
_M.drawPads()
do return end
end
if (not T(_M.run.gate)) then
_M.grp("map", function()
local n, y, o, q, G
_M.pic("mini", 6, 60, 150, 42, function(c)
return _M.V["map"](c, _M.run)
end, true)
_M.hit(6, 60, 150, 42, function()
return _M.kit("map")
end)
n = _M.run:left()
if LT(0, _M.rmT) then
local k, ww, X, z
_M.rmT = (_M.rmT - (1 / 60))
k = MminV(1, ((1.7 - _M.rmT) * 6), (_M.rmT * 4))
ww = (_M.tw(_M.run.room.name, 24) + 26)
X = ((-ww) * (1 - k))
z = _M.V.T[_M.run.z.theme]
_M.R(X, 100, ww, 32, z.acc)
_M.R((X + ww), 100, 5, 32, z.acc2)
_M.tx(_M.run.room.name, (X + 10), 104, 24, "#fff", "left", _M.INK)
else
_M.tx(_M.run.room.name, 8, 105, 12, (T(_M.run.room.hot) and "#ff8f7a" or _M.FG), "left", _M.INK)
end
if (T(n) and (not LT(0, _M.rmT))) then
_M.tx(("남은 적 " .. S(n)), (14 + _M.tw(_M.run.room.name, 12)), 105, 12, "#ff8f7a", "left", _M.INK)
end
y = (LT(0, _M.rmT) and 137 or 121)
o = _M.run.order
q = _M.run.ruleUi
if T(o) then
_M.tx((T(o.done) and "의뢰 끝" or ("의뢰 · " .. S(_M.E.orderText(o, _M.run.zi, "short")) .. (LT(1, o.need) and (" " .. S(Mfloor(o.n)) .. "/" .. S(o.need)) or ""))), 8, y, 12, (T(o.done) and _M.MINT or (T(o.broken) and "#ff8f7a" or _M.GOLD)), "left", _M.INK)
y = (y + 16)
end
if T(_M.run.mini) then
local d
do
local _t631 = _M.run.cap0
if T(_t631) then
_t631 = _M.run.cap0.dead
end
d = _t631
end
_M.tx((T(d) and "길이 열렸다. 나가는 문으로" or ("길목 대장 " .. S(_M.D.MINI[_M.run.mini].cap))), 8, y, 12, (T(d) and _M.MINT or _M.GOLD), "left", _M.INK)
y = (y + 16)
end
if T(_M.run.pal) then
local a
a = _M.run.pal
do
local _t633 = _M.D.FOLK[a.k].name
local _t632
if LT(0, a.hp) then
_t632 = slice("●●●", 0, a.hp)
else
_t632 = "물러났다"
end
_M.tx((S(_t633) .. " " .. S(_t632)), 8, y, 12, (LT(0, a.hp) and "#a8ffd8" or "#8f8499"), "left", _M.INK)
end
y = (y + 16)
end
G = _M.run.goal
if T(G) then
local g
g = _M.D.GOAL[G.id]
do
local _t636
if T(G.done) then
_t636 = g.done
else
local _t635
if T(G.bad) then
_t635 = g.bad
else
local _t634
if (T(G.on) or T(G.n)) then
_t634 = g.b
else
_t634 = g.a
end
_t635 = (S(_t634) .. (((G.id == "hajun") and T(G.on)) and (" (" .. S(G.hp) .. ")") or (((G.id == "soyul") and T(G.on)) and (" " .. S(Mceil(G.t)) .. "초") or ((G.id == "taesik") and (" " .. S(G.n) .. "/2") or ""))))
end
_t636 = _t635
end
_M.tx(_t636, 8, y, 12, (T(G.done) and _M.MINT or (T(G.bad) and "#8f8499" or _M.CC[G.id])), "left", _M.INK)
end
y = (y + 16)
end
if T(q) then
_M.tx((S(q.text) .. (T(q.n) and (" " .. S(q.n) .. "초") or "")), 8, y, 10, (T(q.warn) and "#ff8f7a" or _M.DIM), "left", _M.INK)
end
end)
end
_M.grp("top", function()
local full, hv, t
_M.btn("", (_M.W - 38), 6, 32, 26, _M.pause, OBJ({ed = "#4a4058"}, _K[104]))
_M.R((_M.W - 27), 12, 3, 12, _M.FG)
_M.R((_M.W - 21), 12, 3, 12, _M.FG)
full = LE(s.bag, _M.run.bagN)
_M.btn((S(_M.run.bagN) .. "/" .. S(s.bag)), (_M.W - 118), 6, 76, 26, function()
return _M.kit("bag")
end, OBJ({ic = "bag", tc = (full and "#ff8f7a" or _M.FG), dot = _M.canUp()}, _K[105]))
hv = _M.run:heavy()
if T(hv) then
_M.tx(((hv == 2) and "아주 무겁다" or "무겁다"), (_M.W - 80), 35, 10, ((hv == 2) and "#ff8f7a" or "#ffb052"), "center", _M.INK)
end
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
local _t637 = _M.mid()
cxm = _t637[0]
cw = _t637[1]
end
y = ((T(_M.run.night) and (not T(b))) and 8 or 10)
do
local _t638 = b
if T(_t638) then
_t638 = b.aware
end
local _t639 = _t638
if T(_t639) then
_t639 = (not T(b.dead))
end
local _t640 = _t639
if T(_t640) then
_t640 = (not ((T(_M.hold) and T(_M.msg)) and (_M.msg.cls == "boss")))
end
bossOn = _t640
end
if T(bossOn) then
local bw, k, bs
bw = Mmin(320, cw)
k = Mmax(0, (b.hp / b.max))
_M.tx(b.b.name, cxm, 5, 12, "#fff", "center", "#c51f1a")
_M.box((cxm - (bw / 2)), 20, bw, 13, "#0a0710")
_M.gauge(((cxm - (bw / 2)) + 2), 22, (bw - 4), 9, k, "#ff3b22", "#3a1a22")
_M.R(((cxm - (bw / 2)) + 2), 22, ((bw - 4) * k), 2, "#ff9a52")
y = 40
if (T(b.pair) and (not T(b.pair.dead))) then
local e2, k2
e2 = b.pair
k2 = Mmax(0, (e2.hp / e2.max))
_M.tx(e2.b.name, (cxm - (bw / 2)), 36, 10, "#ffd9c8", "left", _M.INK)
_M.box(((cxm - (bw / 2)) + 44), 36, (bw - 44), 10, "#0a0710")
_M.gauge(((cxm - (bw / 2)) + 46), 38, (bw - 48), 6, k2, "#ff9a3c", "#3a2a1a")
y = 51
end
do
local _t642 = b.say
if not T(_t642) then
local _t641 = b.pair
if T(_t641) then
_t641 = b.pair.say
end
_t642 = _t641
end
bs = _t642
end
if T(bs) then
local q, t2, hd, n
q = bs
t2 = ("“" .. S(q.text) .. "”")
do
local _t643
if T(q.show) then
_t643 = (T(q.from) and (S(q.from) .. "의 " .. S(q.name)) or q.name)
else
_t643 = ""
end
hd = _t643
end
do
local _t645 = _M.tw(t2, 12)
local _t644
if T(hd) then
_t644 = _M.tw(hd, 10)
else
_t644 = 0
end
n = (Mmax(_t645, _t644) + 16)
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
local _t646, _t647 = ITER(_M.wrap(_M.msg.b, (_M.W - 60), 12)), 0
while _t647 < _t646.n do
local l
l = _t646[_t647]
_t647 = _t647 + 1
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
local _t649
if (T(_M.touch) and (_M.co.id == "move")) then
_t649 = _M.moveTx()
else
local _t648
if (T(_M.touch) or (not T(_M.co.key))) then
_t648 = _M.co.text
else
_t648 = ((T(_M.co.bt) and T(_M.CFG.keys[_M.co.bt])) and (S(_M.co.text) .. " (" .. S(_M.keyNm(_M.co.bt)) .. ")") or _M.co.key)
end
_t649 = _t648
end
t2 = _t649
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
local _t650, _t651 = ITER(_M.wrap(n.s, cw, 12)), 0
while _t651 < _t650.n do
local l
l = _t650[_t651]
_t651 = _t651 + 1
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
local _t653
if T(g.u) then
_t653 = _M.D.UNIQUES[g.u].desc
else
local _t652
if (g.slot == "gun") then
_t652 = _M.D.GUN[g.base].tip
else
_t652 = _M.gearLine(g)
end
_t653 = _t652
end
l = _t653
end
h = Mmax(48, (36 + _M.ph(l, (w_ - 60), 10)))
_M.box(x, 44, w_, h, "rgba(12,8,18,.94)", r.color)
_M.gi(g, (x + 6), 50, 36)
_M.tx((S(r.name) .. " " .. S(_M.gname(g))), (x + 50), 49, 15, r.color)
_M.pa(l, (x + 50), 69, (w_ - 58), 10, "#cfc4d8")
end
if T(_M.part) then
local k, l
k = findIndex(_M.D.ZONES, function(z)
return (z.part == _M.part.name)
end)
l = slice(filter(_M.P.path, function(q)
local _t654 = _M.wayT(q)
if T(_t654) then
_t654 = _M.D.ZONES[_M.D.WAY[q].z].part
end
return _t654
end), 0, 3)
_M.box(((_M.W / 2) - 100), 96, 200, 92, "rgba(12,8,18,.95)", _M.MINT)
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local z, nw, j
do
local _t655
if T(l[i]) then
_t655 = _M.D.WAY[l[i]].z
else
_t655 = (-1)
end
z = _t655
end
nw = (z == k)
j = (nw and (Mmax(0, (1 - (_M.part.t * 3))) * 30) or 0)
_M.box((((_M.W / 2) - 73) + (i * 50)), 106, 46, 42, (LE(0, z) and "#1d3a34" or "#17121f"), (nw and "#fff" or (LE(0, z) and _M.MINT or "#41384f")))
if LE(0, z) then
_M.partIc(z, (((_M.W / 2) - 66) + (i * 50)), (111 - j), 32)
end
end
i = i + 1
end
end
_M.tx((S(_M.part.name) .. ". 무전기 " .. S(LEN(l)) .. "/3"), (_M.W / 2), 160, 15, "#fff", "center")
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
local _t656 = _M.GRP.offer.b()
l = _t656[0]
Y = _t656[1]
w_ = _t656[2]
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
_M.btn("다 됐다", (_M.W - 104), 8, 92, 28, back, OBJ({c = _M.CORAL}, _K[8]))
_M.region("set", 10, 42, (_M.W - 20), (_M.H - 44), function(y0)
local y, x, w_, row, pr, bw
y = y0
x = 10
w_ = (_M.W - 28)
row = function(n, d, opts, cur, set_, o)
local e, h, lw, bw, X
do
local _t657 = o
if not T(_t657) then
_t657 = OBJ({}, nil)
end
e = _t657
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
local _t660 = q[1]
local _t661 = (X + (i * bw))
local _t662 = (y + ((h - 26) / 2))
local _t663 = (bw - 5)
local _t659 = (T(q[2]) and _M.INK or nil)
local _t658 = q[2]
if not T(_t658) then
_t658 = ((cur == q[0]) and _M.PAPER or nil)
end
return _M.btn(_t660, _t661, _t662, _t663, 26, function()
set_(q[0])
_M.A.play("ui")
end, OBJ({tc = _t659, c = _t658, ed = ((T(q[2]) and (cur == q[0])) and "#fff" or nil)}, _K[106]))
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
end, OBJ({c = _M.CORAL}, _K[8]))
pr = ARR({[0] = ARR({[0] = "base", ("기본")}, 2), ARR({[0] = "left", ("왼손잡이")}, 2), ARR({[0] = "big", ("큰 단추")}, 2), (ARR({[0] = "mini", ("간단히")}, 2))}, 4)
bw = ((w_ - 16) / 4)
forEach(pr, function(q, i)
return _M.btn(q[1], ((x + 8) + (i * bw)), (y + 42), (bw - 5), 26, function()
_M.preset(q[0])
_M.A.play("level")
_M.said = q[1]
end, OBJ({c = ((_M.said == q[1]) and _M.PAPER or nil)}, _K[8]))
end)
y = (y + 81)
row("이동 방식", "", ARR({[0] = ARR({[0] = "float", ("따라오는 스틱")}, 2), ARR({[0] = "fix", ("고정 스틱")}, 2), (ARR({[0] = "btn", ("화살표 단추")}, 2))}, 3), _M.CFG.mv, function(v)
_M.CFG.mv = v
_M.saveCfg()
end)
row("단추 진하기", "", ARR({[0] = ARR({[0] = 0.35, ("연하게")}, 2), ARR({[0] = 0.6, ("보통")}, 2), ARR({[0] = 0.86, ("진하게")}, 2), (ARR({[0] = 1, ("꽉 차게")}, 2))}, 4), _M.CFG.pa, function(v)
_M.CFG.pa = v
_M.saveCfg()
end, OBJ({w = 84}, _K[107]))
row("강조 색", "", map(_M.ACC, function(q, i)
return ARR({[0] = i, q[0], (q[1])}, 3)
end), _M.CFG.ac, function(v)
_M.CFG.ac = v
_M.saveCfg()
end, OBJ({w = 66}, _K[107]))
row("창 색", "", map(_M.PNS, function(q, i)
return ARR({[0] = i, (q[0])}, 2)
end), _M.CFG.pn, function(v)
_M.CFG.pn = v
_M.saveCfg()
end, OBJ({w = 84}, _K[107]))
row("음악 크기", "", ARR({[0] = ARR({[0] = 0, ("끔")}, 2), ARR({[0] = 0.5, ("작게")}, 2), ARR({[0] = 1, ("보통")}, 2), (ARR({[0] = 1.7, ("크게")}, 2))}, 4), _M.CFG.mus, function(v)
_M.CFG.mus = v
_M.saveCfg()
end, OBJ({w = 84}, _K[107]))
row("효과음 크기", "", ARR({[0] = ARR({[0] = 0, ("끔")}, 2), ARR({[0] = 0.5, ("작게")}, 2), (ARR({[0] = 1, ("크게")}, 2))}, 3), _M.CFG.sfx, function(v)
_M.CFG.sfx = v
_M.saveCfg()
_M.A.play("gear")
end, OBJ({w = 84}, _K[107]))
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
_M.CFG = OBJ({pad = OBJ({}, nil), hud = OBJ({}, nil), pa = 0.86, ac = 0, pn = 0, mv = "float", cam = 1, shake = 1, vib = 1, num = 1, mus = 1, sfx = 1, keys = OBJ({}, nil)}, _K[88])
_M.said = ""
_M.saveCfg()
_M.A.play("swing", OBJ({c = 1}, _K[8]))
end)
do
return (y + 32)
end
end)
end, OBJ({solid = 1, esc = back}, _K[35]))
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
local _t664 = note
if not T(_t664) then
_t664 = (T(wt) and "새로 쓸 키를 누른다. Esc 는 취소" or "바꿀 동작을 누른 뒤 새 키를 누른다")
end
_M.tx(_t664, 128, 17, 12, (T(wt) and _M.GOLD or _M.DIM))
end
_M.btn("다 됐다", (_M.W - 104), 8, 92, 28, back, OBJ({c = _M.CORAL}, _K[8]))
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
local _t665
if on then
_t665 = nil
else
_t665 = a[0]
end
wt = _t665
end
note = ""
_M.A.play("ui")
end, OBJ({c = (on and _M.GOLD or nil)}, _K[8]))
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
end}, _K[108]))
end
_M.editor = function(back)
local was, ed, items, cur, size, touchCfg
was = JSON_stringify(_M.CFG)
ed = OBJ({k = nil, g = nil, px = ((_M.W / 2) - 150), py = ((_M.H / 2) - 62), fold = false}, _K[109])
items = function()
local o
o = ARR({}, 0)
do
local _t666 = Object_keys(_M.GRP)
for _t667 = 0, _t666.n - 1 do
local k = _t666[_t667]
repeat
do
local q
do
local _t668
if (k == "bar") then
_t668 = _M.touch
else
_t668 = false
end
if T(_t668) then
do break end
end
end
q = _M.grpAt(k)
push(o, OBJ({k = k, t = "h", x = q[0], y = q[1], w = q[2], h = q[3], s = q[4], off = q[5], n = _M.GRP[k].n}, _K[110]))
end
until true
end
end
if T(_M.touch) then
do
local _t669 = Object_keys(_M.PADN)
for _t670 = 0, _t669.n - 1 do
local k = _t669[_t670]
do
local q
q = _M.padAt(k)
push(o, OBJ({k = k, t = "p", x = (q.x - q.r), y = (q.y - q.r), w = (q.r * 2), h = (q.r * 2), s = (q.r * 2), off = q.off, n = _M.PADN[k]}, _K[110]))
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
local _t671, _t672 = ITER(items()), 0
while _t672 < _t671.n do
local q
q = _t671[_t672]
_t672 = _t672 + 1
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
I = (OBJ({atk = "atk", dodge = "dodge", jump = "jump", heal = "heal", bomb = "bomb", gun = "gun", q = _M.SIC.rush, e = "arc", r = "fire"}, _K[111]))[q.k]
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
end, OBJ({c = _M.PAPER}, _K[8]))
do return end
end
_M.box(X, Y, 300, 124, "rgba(18,14,26,.97)", "#7b708a")
_M.R((X + 120), (Y + 5), 60, 3, "#7b708a")
do
local _t673
if T(q) then
_t673 = q.n
else
_t673 = "옮길 것을 끌어 보세요"
end
_M.tx(_t673, (X + 12), (Y + 13), 15, (T(q) and _M.GOLD or _M.FG))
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
end, OBJ({off = includes(_M.MUST, q.k)}, _K[9]))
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
end, OBJ({sz = 10}, _K[34]))
_M.btn("모두 기본으로", (X + 104), (Y + 72), 92, 20, function()
_M.CFG.pad = OBJ({}, nil)
_M.CFG.hud = OBJ({}, nil)
_M.A.play("ui")
end, OBJ({sz = 10}, _K[34]))
_M.btn("취소", (X + 10), (Y + 97), 88, 22, function()
_M.CFG = JSON_parse(was)
_M.applyCfg()
back()
end)
_M.btn("저장", (X + 104), (Y + 97), 188, 22, function()
_M.saveCfg()
_M.A.play("level")
back()
end, OBJ({c = _M.CORAL}, _K[8]))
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
ed.g = OBJ({id = id, pan = 1, ox = (x - ed.px), oy = (y - ed.py)}, _K[112])
do return end
end
b = nil
bd = 1000000000
do
local _t674, _t675 = ITER(items()), 0
while _t675 < _t674.n do
local q
q = _t674[_t675]
_t675 = _t675 + 1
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
ed.g = OBJ({id = id, q = b, ox = (x - b.x), oy = (y - b.y)}, _K[113])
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
end}, _K[114]))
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
_M.uc.du = _M.V.DU
_M.u = _M.uc:getContext("2d")
_M.V.onDens = function(n)
_M.uc.du = n
clear(_M.PIC)
end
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
if (((_M.scene ~= "play") and LT(1, _M.V.DU)) and LT(2, _M.clock)) then
_M.mslow = (_M.mslow + (LT(0.03, dt) and 1 or (LT(0, _M.mslow) and (-0.5) or 0)))
if LT(50, _M.mslow) then
_M.V.dens(1)
end
end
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
if T(_M.pick) then
_M.drawPick()
else
_M.drawTitle()
end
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
local _t676 = _M.run
if T(_t676) then
_t676 = _M.run.gate
end
local _t677 = _t676
if T(_t677) then
_t677 = (not T(_M.run.over))
end
boss = _t677
end
root.SYN.music(((T(_M.modal) and T(_M.modal["end"])) and "end" or ((_M.scene ~= "play") and "home" or (T(boss) and "boss" or ((T(_M.run) and T(_M.run.night)) and "night" or "day")))))
do
local _t681 = root.SYN
local _t680 = dt
local _t679 = _M.paused
if not T(_t679) then
local _t678 = _M.run
if T(_t678) then
_t678 = _M.run.over
end
_t679 = _t678
end
_t681.update(_t680, _t679)
end
end, game = function()
do
local _t682
if ((_M.scene == "play") and (not ((T(_M.modal) and T(_M.modal.solid)) and (not T(_M.modal.kit))))) then
_t682 = _M.cv
else
_t682 = nil
end
return _t682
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
_M.press = OBJ({id = id, x = x, y = y, mv = false}, _K[115])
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
_M.press = OBJ({id = id, x = x, y = y, mv = false}, _K[115])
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
local _t683, _t684 = ITER(_M.pads), 0
while _t684 < _t683.n do
local q
q = _t683[_t684]
_t684 = _t684 + 1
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
_M.stick = OBJ({id = id, x = g.x, y = g.y, kx = 0, ky = 0, fix = 1}, _K[116])
_M.UI.move(id, x, y)
do return end
end
if (((_M.CFG.mv == "float") and (LT(x, (_M.W * 0.5)) == LT(g.x, (_M.W * 0.5)))) and (not T(_M.stick))) then
_M.stick = OBJ({id = id, x = x, y = y, kx = 0, ky = 0}, _K[117])
do return end
end
do return end
end
_M.inp.press.atk = 1
do return end
end
q = nil
do
local _t685, _t686 = ITER(_M.regs), 0
while _t686 < _t685.n do
local g
g = _t685[_t686]
_t686 = _t686 + 1
do
if (((LE(g.x, x) and LT(x, (g.x + g.w))) and LE(g.y, y)) and LT(y, (g.y + g.h))) then
q = g.q
end
end
end
end
do
local _t688 = id
local _t689 = x
local _t690 = y
local _t691 = q
local _t687
if T(q) then
_t687 = q.v
else
_t687 = 0
end
_M.press = OBJ({id = _t688, x = _t689, y = _t690, mv = false, q = _t691, v0 = _t687}, _K[118])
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
local _t692, _t693 = ITER(_M.pads), 0
while _t693 < _t692.n do
local q
q = _t692[_t693]
_t693 = _t693 + 1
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
local _t694, _t695 = ITER(_M.regs), 0
while _t695 < _t694.n do
local g
g = _t694[_t695]
_t695 = _t695 + 1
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
local _t696 = _M.dirs.down
_M.dirs.right = _t696
local _t697 = _M.dirs.right
_M.dirs.left = _t697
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
return OBJ({run = _M.run, P = _M.P, S = _M.S_, modal = _M.modal, scene = _M.scene, hits = _M.hits, regs = _M.regs, tab = _M.tab, inp = _M.inp, E = _M.E, D = _M.D, W = _M.W, H = _M.H, scr = _M.scr, go = _M.go_, home = _M.home, win = _M.win, result = _M.result, growth = _M.growth, kit = _M.kit, pause = _M.pause, crate = _M.crate, orders = _M.orders, event = _M.event, setTab = _M.goTab, train = _M.train, techM = _M.techM, warmM = _M.warmM, tr = function()
return _M.TR
end, endT = _M.endTrain, setTk = function(k)
_M.tk = k
local _t698 = _M.tk
return _t698
end, pickM = function()
_M.scene = "title"
_M.pick = true
end, diffM = _M.diffM, benchV = function(b, f)
_M.bench = b
_M.fsel = f
end, setSub = function(t)
_M.sub = t
local _t699 = _M.sub
return _t699
end, setGs = function(t)
_M.gs = t
local _t700 = _M.gs
return _t700
end, setCat = function(t)
_M.cat = t
local _t701 = _M.cat
return _t701
end, setP = function(p)
_M.P = p
_M.S_.slots[p.char] = p
end, closeM = _M.closeM, radio = _M.radio, title = _M.title, settings = _M.settings, prolog = _M.prolog, spotM = _M.spotM, setPick = function(v, k)
_M.scene = "title"
_M.pick = v
if T(k) then
_M.sel = k
end
end, setWay = function(v)
_M.wayN = v
local _t702 = _M.wayN
return _t702
end, setSide = function(v, n)
_M.side = v
if T(n) then
_M.nodeN = n
end
end, northM = _M.northM, win2 = _M.win2, after = _M.after, againM = _M.againM, room = function(k)
_M.rm = k
local _t703 = _M.rm
return _t703
end, scroll = function(k, v)
if T(_M.scr[k]) then
_M.scr[k].v = v
end
end, editor = _M.editor, keysM = _M.keysM, preset = _M.preset, CFG = _M.CFG, padAt = _M.padAt, grpAt = _M.grpAt, saveCfg = _M.saveCfg, touch = function(t)
_M.touch = t
local _t704 = _M.touch
return _t704
end}, _K[119])
end
end}, _K[120])
root.UI = _M.UI
return _M
