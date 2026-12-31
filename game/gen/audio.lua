-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"mute"}),
KEYS({"guard", "haste", "drain", "chain", "refund", "burn", "echo"}),
KEYS({"till", "markdown", "hook", "chop", "train", "transfer", "lights", "drip", "wall", "gas", "voices"}),
KEYS({"knife", "machete", "axe", "crowbar", "bat", "hammer"}),
KEYS({"pistol", "glock", "deagle", "mp5", "k1a", "k2", "m4", "ak47", "shotgun", "benelli", "k14", "k3", "m79", "nailgun"}),
KEYS({"radio", "downed", "rose", "wound", "steps", "chaser", "saved", "fork", "forkHit", "perk", "hitSoft", "blocked", "after", "cog", "deal", "pass", "sig", "voice", "tillBreak", "boxFall", "hook", "gasPop", "ivBreak", "vanish", "sick", "swing", "hit", "wallHit", "last", "lift", "upper", "spike", "thump", "bowl", "dive", "diveLand", "exeGo", "exe", "grog", "rush", "grit", "kill", "hurt", "jump", "land", "dodge", "perfect", "alert", "search", "loot", "mat", "gearDrop", "gear", "job", "part", "ending", "level", "shot", "tshot", "boom", "slam", "zap", "thunder", "pillar", "snipe", "aim", "wispPop", "summoned", "grab", "hexed", "trick", "flashPop", "beamHit", "horn", "fade", "dex", "sklv", "crackWarn", "holeOpen", "relay", "potWarn", "potFall", "classHit", "classSafe", "classLost", "callWind", "called", "serve", "flood", "plunge", "geyser", "heelWarn", "heel", "hangWarn", "tagIn", "heal", "nrally", "scream", "boss", "rage", "tele", "skill", "bossDown", "open", "dusk", "swap", "tired", "evo", "night", "ult", "chain", "halo", "ward", "wardHit", "charged", "focus", "held", "cut", "deny", "carAlarm", "tilt", "wobble", "rackDown", "cartWarn", "cartGo", "flicker", "lightsOff", "lightsOn", "wire", "windWarn", "gust", "fixed", "event", "broken", "armory", "dry", "ui"})
}
_M.ac = nil
_M.out = nil
_M.nb = nil
_M.amb = nil
_M.A = OBJ({mute = false}, _K[1])
_M.A.start = function()
_M.ac = true
end
_M.A.toggle = function()
_M.A.mute = (not T(_M.A.mute))
root.onMute(_M.A.mute)
end
_M.T_ = function(f0, f1, d, v, type_, at)
return root.SYN.tone(f0, f1, d, v, OR(type_, "sine"), OR(at, 0))
end
_M.N = function(f, q, d, v, type_, f1)
local _t7 = root.SYN
local _t2 = f
local _t3 = q
local _t4 = d
local _t5 = v
local _t6 = OR(type_, "bandpass")
local _t1 = f1
if not T(_t1) then
_t1 = f
end
return _t7.nz(_t2, _t3, _t4, _t5, _t6, _t1)
end
_M.A.ambient = function(on)
return root.SYN.ambient(on)
end
_M.S_ = OBJ({radio = function()
_M.N(1400, 0.8, 0.35, 0.16, "bandpass", 3200)
_M.T_(620, 620, 0.08, 0.1, "sine", 0.2)
end, downed = function()
return _M.T_(200, 60, 0.3, 0.3)
end, rose = function()
return _M.T_(90, 260, 0.35, 0.3, "sawtooth")
end, wound = function()
_M.T_(150, 50, 0.3, 0.4, "sawtooth")
_M.N(900, 2, 0.15, 0.3)
end, steps = function()
return forEach(ARR({[0] = 0, 0.32, (0.64)}, 3), function(t)
return _M.T_(80, 45, 0.14, 0.5, "sine", t)
end)
end, chaser = function()
return _M.T_(110, 70, 0.6, 0.4, "sawtooth")
end, saved = function()
return _M.T_(1200, 300, 0.4, 0.3, "triangle")
end, fork = function(e)
local f
f = OR((OBJ({guard = 260, haste = 620, drain = 330, chain = 900, refund = 740, burn = 420, echo = 520}, _K[2]))[e.f], 500)
_M.T_(f, (f * 1.5), 0.12, 0.13, "triangle", 0.05)
end, forkHit = function(e)
if (e.f == "guard") then
_M.T_(900, 420, 0.13, 0.28, "square")
_M.N(2600, 3, 0.1, 0.3)
else
if (e.f == "refund") then
_M.T_(1320, 1760, 0.09, 0.14, "triangle")
else
if (e.f == "chain") then
_M.N(4600, 4, 0.05, 0.12, "bandpass", 2000)
end
end
end
end, perk = function()
return _M.T_(1100, 620, 0.1, 0.24, "square")
end, hitSoft = function()
return _M.N(420, 0.8, 0.08, 0.3, "lowpass", 120)
end, blocked = function()
_M.T_(1400, 700, 0.14, 0.35, "square")
_M.N(3000, 3, 0.12, 0.45)
end, after = function()
return _M.N(1700, 1.5, 0.14, 0.2, "bandpass", 500)
end, cog = function()
return _M.T_(1500, 900, 0.07, 0.12, "square")
end, deal = function(e)
if (e.k == 2) then
_M.T_(980, 1960, 0.16, 0.2, "triangle")
_M.T_(1470, 2940, 0.18, 0.14, "triangle", 0.08)
end
end, pass = function()
return _M.N(1800, 1, 0.16, 0.22, "bandpass", 4200)
end, sig = function(e)
local _t8 = (OBJ({till = function()
_M.T_(1320, 1320, 0.09, 0.2, "square")
_M.T_(1760, 1760, 0.2, 0.2, "square", 0.1)
end, markdown = function()
return forEach(ARR({[0] = 0, 1, (2)}, 3), function(i)
return _M.T_((700 + (i * 160)), (700 + (i * 160)), 0.12, 0.2, "square", (i * 0.12))
end)
end, hook = function()
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
_M.T_(520, 320, 0.09, 0.16, "sawtooth", (i * 0.13))
end
i = i + 1
end
end
end, chop = function()
_M.N(3600, 4, 0.3, 0.35)
_M.T_(180, 90, 0.4, 0.4, "sawtooth")
end, train = function()
_M.T_(2100, 2300, 0.5, 0.2, "square")
_M.T_(2140, 2340, 0.5, 0.16, "square")
end, transfer = function()
_M.T_(300, 900, 0.5, 0.25, "triangle")
_M.N(900, 1, 0.5, 0.3, "bandpass", 3000)
end, lights = function()
return _M.T_(500, 60, 0.7, 0.35, "triangle")
end, drip = function()
return forEach(ARR({[0] = 0, 1, (2)}, 3), function(i)
return _M.T_(1200, 800, 0.08, 0.2, "sine", (i * 0.18))
end)
end, wall = function()
_M.T_(110, 80, 0.4, 0.6, "square")
_M.N(500, 1, 0.2, 0.5, "lowpass")
end, gas = function()
return _M.N(4000, 1, 0.7, 0.3, "highpass")
end, voices = function()
_M.T_(196, 196, 0.8, 0.25, "triangle")
_M.T_(392, 392, 0.8, 0.2, "triangle", 0.2)
end}, _K[3]))[e.m]
if not T(_t8) then
_t8 = function()

end
end
return _t8()
end, voice = function(e)
_M.T_((T(e.lo) and 131 or 523), (T(e.lo) and 131 or 523), 0.5, 0.35, "sawtooth")
_M.T_((T(e.lo) and 196 or 784), (T(e.lo) and 196 or 784), 0.5, 0.2, "triangle")
end, tillBreak = function()
_M.N(1200, 0.6, 0.4, 0.8, "lowpass", 150)
_M.T_(1500, 400, 0.2, 0.2, "square")
end, boxFall = function()
_M.T_(130, 45, 0.2, 0.6)
_M.N(500, 0.7, 0.15, 0.4, "lowpass")
end, hook = function()
_M.N(2600, 4, 0.2, 0.4)
_M.T_(400, 160, 0.2, 0.3, "sawtooth")
end, gasPop = function()
return _M.N(1800, 0.7, 0.8, 0.3, "bandpass", 700)
end, ivBreak = function()
_M.T_(2200, 1200, 0.18, 0.25, "triangle")
_M.N(4200, 2, 0.15, 0.3)
end, vanish = function()
return _M.N(500, 1, 0.4, 0.35, "bandpass", 1600)
end, sick = function()
return _M.T_(300, 160, 0.4, 0.25, "triangle")
end, swing = function(e)
local w_
w_ = OR(e.wt, 1)
_M.N((((e.c == 3) and 850 or 1300) / (0.5 + (w_ * 0.5))), 1.1, (0.1 + (w_ * 0.06)), (0.16 + (0.07 * w_)), "bandpass", 260)
end, hit = function(e)
local W, big, v
if (e.src == "dot") then
do return end
end
do
local _t9 = (OBJ({knife = ARR({[0] = 1, (0.5)}, 2), machete = ARR({[0] = 1, (0.8)}, 2), axe = ARR({[0] = 1, (1.2)}, 2), crowbar = ARR({[0] = 0, (0.9)}, 2), bat = ARR({[0] = 0, (1.1)}, 2), hammer = ARR({[0] = 0, (1.5)}, 2)}, _K[4]))[e.w]
if not T(_t9) then
_t9 = ARR({[0] = 0, (0.7)}, 2)
end
W = _t9
end
do
local _t10 = e.fin
if not T(_t10) then
_t10 = e.crit
end
big = _t10
end
v = (T(big) and 1.25 or 0.85)
if T(W[0]) then
_M.N(5200, 1.4, 0.05, (0.3 * v), "bandpass", 2200)
_M.N(900, 0.9, 0.12, (0.42 * v), "lowpass", 260)
_M.T_((150 - (W[1] * 25)), 48, 0.1, ((0.38 * W[1]) * v))
else
_M.T_((175 - (W[1] * 45)), 38, (0.13 + (W[1] * 0.05)), (0.62 * v))
_M.N((520 - (W[1] * 120)), 0.8, 0.1, (0.55 * v), "lowpass", 90)
_M.N(2400, 2.2, 0.035, (0.28 * v), "bandpass", 1100)
if (e.w == "crowbar") then
_M.T_(1900, 1500, 0.12, (0.05 * v), "triangle")
end
if (e.w == "bat") then
_M.T_(720, 420, 0.05, (0.2 * v), "triangle")
end
end
if T(big) then
_M.T_(70, 30, 0.22, 0.5)
_M.N(3200, 3, 0.06, 0.2)
end
if T(e.crit) then
_M.T_(1560, 520, 0.09, 0.2, "square")
_M.N(6200, 3, 0.05, 0.28, "bandpass", 3400)
end
if T(e.open) then
_M.T_(620, 930, 0.1, 0.26, "triangle")
end
end, wallHit = function()
_M.T_(90, 30, 0.25, 0.8)
_M.N(380, 0.6, 0.25, 0.7, "lowpass", 70)
end, last = function()
return _M.T_(60, 30, 0.5, 0.45)
end, lift = function()
_M.T_(170, 420, 0.13, 0.26, "triangle")
_M.N(700, 0.8, 0.12, 0.2, "bandpass", 2400)
end, upper = function()
return _M.N(600, 0.9, 0.16, 0.3, "bandpass", 2800)
end, spike = function()
_M.T_(420, 70, 0.16, 0.36, "sawtooth")
_M.N(2600, 1.2, 0.08, 0.26)
end, thump = function(e)
_M.T_((T(e.big) and 84 or 110), 32, (T(e.big) and 0.26 or 0.13), (T(e.big) and 0.85 or 0.35))
_M.N(300, 0.7, (T(e.big) and 0.22 or 0.1), (T(e.big) and 0.6 or 0.24), "lowpass", 70)
end, bowl = function()
_M.T_(190, 60, 0.12, 0.6)
_M.N(900, 1, 0.07, 0.4, "bandpass", 300)
end, dive = function()
return _M.N(2800, 0.8, 0.16, 0.24, "bandpass", 500)
end, diveLand = function()
_M.T_(96, 28, 0.32, 0.95)
_M.N(420, 0.6, 0.28, 0.75, "lowpass", 60)
_M.N(3200, 1.5, 0.06, 0.25)
end, exeGo = function()
_M.N(1500, 0.8, 0.18, 0.24, "bandpass", 4200)
_M.T_(90, 180, 0.2, 0.3)
end, exe = function()
_M.T_(130, 34, 0.34, 0.95)
_M.N(5200, 1.6, 0.09, 0.5, "bandpass", 1800)
_M.N(500, 0.7, 0.2, 0.6, "lowpass", 70)
_M.T_(880, 1320, 0.16, 0.16, "triangle", 0.1)
end, grog = function()
_M.T_(520, 390, 0.12, 0.18, "triangle")
_M.T_(390, 520, 0.12, 0.16, "triangle", 0.12)
end, rush = function()
return _M.T_(130, 210, 0.22, 0.26, "sawtooth")
end, grit = function()
return _M.T_(300, 240, 0.12, 0.24, "square")
end, kill = function(e)
_M.N(260, 0.7, (T(e.boss) and 0.8 or 0.22), 0.6, "lowpass", 70)
_M.T_(120, 36, 0.25, 0.4)
end, hurt = function()
_M.T_(210, 70, 0.2, 0.55, "sawtooth")
_M.N(300, 0.8, 0.15, 0.5, "lowpass")
end, jump = function()
return _M.T_(210, 370, 0.09, 0.1, "triangle")
end, land = function()
return _M.N(180, 0.8, 0.06, 0.18, "lowpass")
end, dodge = function()
return _M.N(800, 0.8, 0.18, 0.2, "bandpass", 2400)
end, perfect = function()
_M.T_(880, 1760, 0.25, 0.22)
_M.T_(1320, 2640, 0.3, 0.14, "sine", 0.05)
end, alert = function()
return _M.T_(330, 520, 0.1, 0.13, "square")
end, search = function()
return _M.N(1500, 1, 0.15, 0.1)
end, loot = function()
_M.T_(520, 660, 0.08, 0.16, "triangle")
_M.T_(780, 990, 0.1, 0.15, "triangle", 0.07)
end, mat = function()
return _M.T_(640, 860, 0.07, 0.13, "triangle")
end, gearDrop = function(e)
local k
k = e.rar
do
local i
i = 0
while true do
if not LE(i, (k + 1)) then break end
do
_M.T_((440 * Mpow(1.26, i)), (444 * Mpow(1.26, i)), 0.22, 0.15, "triangle", (i * 0.08))
end
i = i + 1
end
end
end, gear = function(e)
local k
do
local _t11
if T(e.g) then
_t11 = e.g.rar
else
_t11 = 0
end
k = _t11
end
if LE(4, k) then
forEach(ARR({[0] = 0, 4, 7, 11, 12, 16, (19)}, 7), function(n, i)
return _M.T_((262 * Mpow(2, (n / 12))), (264 * Mpow(2, (n / 12))), 0.7, 0.2, "triangle", (i * 0.075))
end)
_M.T_(65, 130, 0.9, 0.4, "sine")
else
if (k == 3) then
forEach(ARR({[0] = 0, 5, 9, (12)}, 4), function(n, i)
return _M.T_((440 * Mpow(2, (n / 12))), (442 * Mpow(2, (n / 12))), 0.35, 0.18, "triangle", (i * 0.07))
end)
else
_M.T_(600, 1200, 0.12, 0.16, "triangle")
end
end
end, job = function()
_M.T_(98, 98, 1, 0.5, "sawtooth")
forEach(ARR({[0] = 0, 7, 12, (16)}, 4), function(n)
return _M.T_((196 * Mpow(2, (n / 12))), (196 * Mpow(2, (n / 12))), 1.1, 0.16, "triangle")
end)
_M.N(2000, 0.6, 0.4, 0.4, "lowpass", 200)
end, part = function()
_M.T_(900, 1300, 0.08, 0.2, "square")
_M.N(3000, 2, 0.12, 0.25)
_M.T_(660, 1320, 0.5, 0.2, "triangle", 0.1)
end, ending = function()
return forEach(ARR({[0] = 0, 7, 12, 14, 19, (24)}, 6), function(n, i)
return _M.T_((196 * Mpow(2, (n / 12))), (196 * Mpow(2, (n / 12))), 3, 0.13, "sine", (i * 0.7))
end)
end, level = function()
return forEach(ARR({[0] = 0, 4, 7, (12)}, 4), function(n, i)
return _M.T_((392 * Mpow(2, (n / 12))), (392 * Mpow(2, (n / 12))), 0.35, 0.2, "triangle", (i * 0.08))
end)
end, shot = function(e)
local q
if T(e.soft) then
do
return _M.N(1700, 0.6, 0.07, 0.34, "lowpass", 300)
end
end
if (e.look == "crossbow") then
_M.N(2400, 0.5, 0.14, 0.2, "lowpass", 200)
do return end
end
do
local _t12 = (OBJ({pistol = ARR({[0] = 1500, 0.14, 0.7, (150)}, 4), glock = ARR({[0] = 1900, 0.1, 0.55, (180)}, 4), deagle = ARR({[0] = 1000, 0.3, 0.95, (90)}, 4), mp5 = ARR({[0] = 2300, 0.07, 0.42, (220)}, 4), k1a = ARR({[0] = 2000, 0.09, 0.55, (170)}, 4), k2 = ARR({[0] = 1750, 0.12, 0.7, (140)}, 4), m4 = ARR({[0] = 1950, 0.1, 0.6, (160)}, 4), ak47 = ARR({[0] = 1250, 0.15, 0.85, (110)}, 4), shotgun = ARR({[0] = 1300, 0.32, 0.85, (90)}, 4), benelli = ARR({[0] = 1450, 0.24, 0.8, (100)}, 4), k14 = ARR({[0] = 1100, 0.55, 1, (70)}, 4), k3 = ARR({[0] = 1650, 0.1, 0.65, (130)}, 4), m79 = ARR({[0] = 420, 0.2, 0.8, (80)}, 4), nailgun = ARR({[0] = 2600, 0.05, 0.35, (260)}, 4)}, _K[5]))[e.look]
if not T(_t12) then
_t12 = ARR({[0] = 1500, 0.14, 0.7, (150)}, 4)
end
q = _t12
end
_M.N(q[0], 0.5, q[1], q[2], "lowpass", 180)
_M.T_(q[3], (q[3] * 0.4), (q[1] * 0.8), (q[2] * 0.5))
end, tshot = function()
return _M.N(1800, 0.8, 0.05, 0.18)
end, boom = function()
_M.N(500, 0.5, 0.55, 0.9, "lowpass", 60)
_M.T_(110, 28, 0.5, 0.7)
end, slam = function()
_M.T_(95, 30, 0.35, 0.8)
_M.N(240, 0.6, 0.25, 0.5, "lowpass")
end, zap = function()
return _M.N(4200, 4, 0.09, 0.22, "bandpass", 1500)
end, thunder = function()
return _M.N(3000, 0.5, 0.5, 0.5, "lowpass", 90)
end, pillar = function()
_M.T_(990, 1480, 0.22, 0.14, "triangle")
_M.N(2600, 0.8, 0.2, 0.16, "bandpass", 700)
end, snipe = function()
_M.N(1200, 0.4, 0.5, 0.95, "lowpass", 90)
_M.T_(180, 32, 0.45, 0.7)
end, aim = function()
return _M.T_(1400, 1900, 0.4, 0.07)
end, wispPop = function()
_M.T_(720, 300, 0.12, 0.14, "triangle")
_M.N(2200, 1, 0.07, 0.12)
end, summoned = function()
_M.T_(98, 98, 0.8, 0.35, "triangle")
_M.T_(147, 147, 0.8, 0.25, "triangle", 0.1)
_M.N(300, 0.6, 0.6, 0.25, "lowpass", 80)
end, grab = function()
return _M.N(700, 1, 0.1, 0.3)
end, hexed = function()
return _M.T_(520, 180, 0.2, 0.12, "square")
end, trick = function()
_M.T_(560, 1120, 0.08, 0.15, "square")
_M.T_(840, 1680, 0.1, 0.12, "square", 0.07)
end, flashPop = function()
_M.N(6000, 0.4, 0.5, 0.6, "highpass")
_M.T_(3200, 3000, 0.9, 0.09)
end, beamHit = function(e)
local f
f = (ARR({[0] = 262, 330, 392, (523)}, 4))[MOD(e.n, 4)]
_M.T_(f, f, 0.3, 0.12, "sawtooth")
_M.T_((f * 1.5), (f * 1.5), 0.3, 0.08, "sawtooth")
end, horn = function()
_M.T_(311, 311, 0.6, 0.25, "sawtooth")
_M.T_(370, 370, 0.6, 0.2, "sawtooth")
end, fade = function()
return _M.N(900, 0.8, 0.4, 0.2, "bandpass", 3000)
end, dex = function()
_M.T_(780, 1170, 0.12, 0.13, "triangle")
_M.T_(1170, 1560, 0.16, 0.12, "triangle", 0.09)
end, sklv = function()
_M.T_(660, 990, 0.12, 0.16, "triangle")
_M.T_(990, 1320, 0.16, 0.14, "triangle", 0.09)
end, crackWarn = function()
return _M.N(700, 0.5, 0.5, 0.3, "lowpass", 200)
end, holeOpen = function()
_M.N(240, 0.7, 0.9, 0.8, "lowpass")
_M.T_(110, 40, 0.8, 0.4, "sawtooth")
end, relay = function()
_M.T_(392, 392, 0.14, 0.2, "sawtooth")
_M.T_(587, 587, 0.3, 0.2, "sawtooth", 0.14)
end, potWarn = function()
return _M.T_(1900, 900, 0.5, 0.08, "sine")
end, potFall = function()
_M.N(2600, 0.5, 0.25, 0.5, "highpass")
_M.N(300, 0.7, 0.2, 0.6, "lowpass")
end, classHit = function()
return _M.N(420, 0.9, 0.12, 0.6, "lowpass")
end, classSafe = function()
_M.T_(523, 523, 0.16, 0.18)
_M.T_(659, 659, 0.16, 0.18, "sine", 0.12)
_M.T_(784, 784, 0.3, 0.18, "sine", 0.24)
end, classLost = function()
_M.N(200, 0.8, 0.5, 0.7, "lowpass")
_M.T_(200, 70, 0.5, 0.3, "sawtooth")
end, callWind = function()
_M.T_(620, 760, 0.35, 0.14)
_M.T_(760, 560, 0.5, 0.14, "sine", 0.35)
end, called = function()
return _M.T_(700, 420, 0.5, 0.22, "sawtooth")
end, serve = function()
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
_M.T_(1320, 1300, 0.3, 0.16, "sine", (i * 0.2))
end
i = i + 1
end
end
end, flood = function()
_M.N(500, 0.5, 1.6, 0.4, "lowpass", 180)
_M.N(1400, 0.4, 1.2, 0.18)
end, plunge = function()
return _M.N(700, 0.6, 0.5, 0.45, "lowpass", 160)
end, geyser = function()
_M.N(900, 0.5, 0.6, 0.55)
_M.T_(90, 50, 0.4, 0.4, "sawtooth")
end, heelWarn = function()
_M.T_(150, 118, 0.9, 0.22, "sawtooth")
_M.T_(226, 180, 0.7, 0.12, "sawtooth", 0.15)
end, heel = function()
_M.T_(84, 60, 1.3, 0.4, "sawtooth")
_M.N(260, 0.6, 1.2, 0.25, "lowpass")
end, hangWarn = function()
_M.T_(1300, 700, 0.22, 0.13, "sawtooth")
end, tagIn = function()
_M.N(3000, 0.4, 0.14, 0.3, "highpass")
_M.T_(330, 660, 0.13, 0.25)
end, heal = function()
_M.T_(440, 660, 0.22, 0.14)
_M.T_(660, 880, 0.25, 0.12, "sine", 0.09)
end, nrally = function()
_M.T_(500, 900, 0.5, 0.2, "sawtooth")
_M.T_(300, 420, 0.6, 0.18, "sawtooth")
end, scream = function()
_M.T_(900, 1500, 0.6, 0.22, "sawtooth")
_M.T_(930, 1380, 0.6, 0.18, "sawtooth")
end, boss = function()
_M.T_(70, 44, 1.2, 0.7, "sawtooth")
_M.N(200, 0.7, 1, 0.4, "lowpass")
end, rage = function()
return _M.T_(120, 60, 0.9, 0.6, "sawtooth")
end, tele = function()
return _M.T_(260, 200, 0.12, 0.14, "square")
end, skill = function()
_M.T_(300, 900, 0.16, 0.16, "triangle")
_M.N(1200, 0.8, 0.2, 0.18, "bandpass", 3000)
end, bossDown = function()
return forEach(ARR({[0] = 0, 5, 9, 12, (17)}, 5), function(n, i)
return _M.T_((261 * Mpow(2, (n / 12))), (261 * Mpow(2, (n / 12))), 0.6, 0.22, "triangle", (0.2 + (i * 0.12)))
end)
end, open = function()
_M.T_(740, 1110, 0.13, 0.2, "triangle")
end, dusk = function()
_M.T_(392, 370, 0.5, 0.2, "triangle")
_M.T_(294, 277, 0.8, 0.2, "triangle", 0.35)
end, swap = function()
_M.T_(700, 500, 0.06, 0.12, "triangle")
_M.T_(600, 900, 0.08, 0.13, "triangle", 0.07)
end, tired = function()
return _M.T_(180, 130, 0.12, 0.2, "square")
end, evo = function()
return forEach(ARR({[0] = 0, 7, 12, 16, 19, (24)}, 6), function(n, i)
return _M.T_((330 * Mpow(2, (n / 12))), (332 * Mpow(2, (n / 12))), 0.5, 0.22, "triangle", (i * 0.07))
end)
end, night = function()
_M.T_(180, 90, 1.4, 0.35, "sawtooth")
_M.T_(186, 88, 1.4, 0.3, "sawtooth")
end, ult = function()
_M.T_(110, 440, 0.4, 0.4, "sawtooth")
_M.N(900, 0.6, 0.35, 0.4, "lowpass", 3000)
end, chain = function()
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
_M.N(2600, 5, 0.05, 0.25)
end
i = i + 1
end
end
_M.T_(700, 200, 0.2, 0.2, "square")
end, halo = function()
return forEach(ARR({[0] = 0, 7, (12)}, 3), function(n, i)
return _M.T_((523 * Mpow(2, (n / 12))), (523 * Mpow(2, (n / 12))), 0.8, 0.16, "sine", (i * 0.08))
end)
end, ward = function()
return _M.T_(660, 990, 0.18, 0.12, "sine")
end, wardHit = function()
return _M.T_(990, 420, 0.15, 0.2, "triangle")
end, charged = function()
return _M.T_(880, 1320, 0.1, 0.15, "triangle")
end, focus = function()
return _M.T_(740, 1480, 0.14, 0.14, "sine")
end, held = function()
return _M.T_(520, 470, 0.05, 0.1, "square")
end, cut = function()
return _M.T_(300, 760, 0.09, 0.16, "triangle")
end, deny = function()
_M.T_(190, 170, 0.05, 0.12, "square")
end, carAlarm = function(e)
if (e.k == "radio") then
_M.N(2400, 0.7, 1.6, 0.3, "bandpass")
do
local i
i = 0
while true do
if not LT(i, 9) then break end
do
_M.T_((ARR({[0] = 392, 494, 587, (494)}, 4))[MOD(i, 4)], (ARR({[0] = 392, 494, 587, (494)}, 4))[MOD(i, 4)], 0.17, 0.12, "square", (i * 0.2))
end
i = i + 1
end
end
do return end
end
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
_M.T_((TN(MOD(i, 2)) and 620 or 880), (TN(MOD(i, 2)) and 620 or 880), 0.2, 0.13, "square", (i * 0.24))
end
i = i + 1
end
end
end, tilt = function()
return _M.T_(140, 90, 0.45, 0.35, "sawtooth")
end, wobble = function()
return _M.N(500, 1, 0.12, 0.3, "lowpass")
end, rackDown = function()
_M.N(900, 0.5, 0.5, 0.8, "lowpass", 120)
_M.T_(100, 40, 0.3, 0.6)
end, cartWarn = function()
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
_M.T_(990, 990, 0.16, 0.13, "square", (i * 0.45))
end
i = i + 1
end
end
end, cartGo = function()
_M.N(300, 0.6, 2.6, 0.55, "lowpass", 900)
_M.T_(60, 90, 2.2, 0.4, "sawtooth")
end, flicker = function()
return _M.N(3800, 6, 0.4, 0.16)
end, lightsOff = function()
return _M.T_(220, 50, 0.6, 0.35, "triangle")
end, lightsOn = function()
return _M.T_(300, 440, 0.15, 0.14, "square")
end, wire = function()
do
local i
i = 0
while true do
if not LT(i, 4) then break end
do
_M.T_(1100, 700, 0.18, 0.16, "square", (i * 0.2))
end
i = i + 1
end
end
end, windWarn = function()
return _M.N(500, 1.5, 1.2, 0.2, "bandpass", 900)
end, gust = function()
return _M.N(700, 1, 3.6, 0.35, "bandpass", 420)
end, fixed = function()
_M.T_(520, 780, 0.1, 0.16, "triangle")
_M.T_(1040, 1040, 0.2, 0.12, "sine", 0.1)
end, event = function()
return _M.T_(440, 880, 0.2, 0.15, "triangle")
end, broken = function()
return _M.N(1200, 0.7, 0.25, 0.4, "lowpass", 200)
end, armory = function()
return _M.N(400, 0.8, 0.4, 0.5, "lowpass")
end, dry = function()
return _M.T_(1200, 900, 0.04, 0.12, "square")
end, ui = function()
return _M.T_(520, 640, 0.05, 0.1, "triangle")
end}, _K[6])
_M.A.play = function(t, e)
if (T(_M.A.mute) or (not T(_M.S_[t]))) then
do return end
end
root.SYN.begin()
do
local _t13 = e
if not T(_t13) then
_t13 = OBJ({}, nil)
end
_M.S_[t](_t13)
end
root.SYN.play(t)
end
_M.A.event = function(e)
return _M.A.play(e.t, e)
end
root.GA = _M.A
return _M
