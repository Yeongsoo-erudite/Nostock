-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"c", "k"}),
KEYS({"x", "y"}),
KEYS({"c", "l", "perk"}),
KEYS({"id", "l", "tier"}),
KEYS({"x", "y", "vx", "vy", "life", "dmg", "own", "kind", "style", "pierce", "hit", "r"}),
KEYS({"x", "y", "t", "r", "dmg", "src"}),
KEYS({"src", "kx"}),
KEYS({"x", "y", "t", "r", "dmg", "echo", "style", "o"}),
KEYS({"x", "y", "t", "r", "dmg", "echo", "o"}),
KEYS({"x", "y", "x2", "y2", "ric"}),
KEYS({"src", "poise"}),
KEYS({"x", "y", "x2", "y2", "fire"}),
KEYS({"x", "y", "r"}),
KEYS({"src", "kx", "poise"}),
KEYS({"x", "y", "k"}),
KEYS({"x", "y", "vx", "vy", "life", "dmg", "own", "src", "kind", "pierce", "hit", "r", "gx"}),
KEYS({"x", "y", "d", "look"}),
KEYS({"t", "l", "x"}),
KEYS({"x", "y", "l"}),
KEYS({"x", "y", "vx", "dir", "t"}),
KEYS({"x", "y", "x2", "y2"}),
KEYS({"src"}),
KEYS({"n", "t", "dmg"}),
KEYS({"x", "y", "t", "r", "dmg", "heal", "src", "stick", "sk"}),
KEYS({"t", "dmg", "r"}),
KEYS({"x", "y", "d"}),
KEYS({"t", "cd", "dmg", "a"}),
KEYS({"x", "y", "r", "t", "t0", "dmg", "cut", "regen", "tick"}),
KEYS({"n", "n0", "t", "a", "r", "dmg", "hit"}),
KEYS({"src", "stun"}),
KEYS({"e", "t", "dmg", "d"}),
KEYS({"x", "y", "t", "t0", "cd", "dmg", "r", "dir", "hit"}),
KEYS({"x", "y", "vx", "vy", "t", "dmg", "src", "wait"}),
KEYS({"x", "y", "vx", "vy", "life", "dmg", "own", "src", "kind", "pierce", "hit", "r"}),
KEYS({"kx", "ky", "poise"}),
KEYS({"src", "blood"}),
KEYS({"x", "y", "d", "look", "soft"}),
KEYS({"src", "kx", "ky", "poise"}),
KEYS({"x", "y", "d", "len"}),
KEYS({"src", "ky", "poise"}),
KEYS({"src", "poise", "kx"}),
KEYS({"dmg", "t"}),
KEYS({"x", "y", "r", "style"}),
KEYS({"t", "f"}),
KEYS({"x", "y", "cd"}),
KEYS({"x", "y", "on"}),
KEYS({"m", "id"}),
KEYS({"t"}),
KEYS({"x", "y", "id"}),
KEYS({"d", "n", "drop"}),
KEYS({"k", "tk", "x", "t", "t0", "r", "dmg", "by", "n"}),
KEYS({"text", "t", "name", "show"}),
KEYS({"x", "y", "soft"}),
KEYS({"k", "x0", "x", "t", "t0", "dmg", "by"}),
KEYS({"k", "x", "w", "wait", "t", "t0", "dmg", "by", "n"}),
KEYS({"k", "x", "d", "v", "lo", "wait", "dmg", "by"}),
KEYS({"k", "x0", "x", "d", "far", "t", "dur", "dmg", "by"}),
KEYS({"x", "y", "hit"}),
KEYS({"x", "w", "n"}),
KEYS({"clear2", "dex", "star", "shield", "train", "useSk", "aims", "hitMul", "onHit", "spark", "ricochet", "onKill", "onPerfect", "hurtMul", "finHit", "onFin", "shotDmg", "twist", "skill2", "wisp", "ray", "strike", "stepPlus", "bossInit", "roam", "ownWind", "ownAct", "ownStep", "haz2"})
}
_M.node = ((TYPEOF(G_module) ~= "undefined") and G_module.exports)
do
local _t1
if T(_M.node) then
_t1 = G_require("./data.js")
else
_t1 = root.GD
end
_M.D = _t1
end
do
local _t2
if T(_M.node) then
_t2 = G_require("./engine.js")
else
_t2 = root.GE
end
_M.E = _t2
end
_M.P0 = _M.E.Run.prototype
_M.clamp = function(v, a, b)
local _t4
if LT(v, a) then
_t4 = a
else
local _t3
if LT(b, v) then
_t3 = b
else
_t3 = v
end
_t4 = _t3
end
return _t4
end
_M.sign = function(v)
return (LT(v, 0) and (-1) or 1)
end
Object_assign(_M.P0, OBJ({clear2 = function(self)
local p
self.later = ARR({}, 0)
self.beams = ARR({}, 0)
self.wisps = ARR({}, 0)
self.sancts = ARR({}, 0)
self.orbit = nil
self.guard = nil
self.decoy = nil
self.grab = nil
p = self.pl
if T(p) then
do
p.snipe = nil
local _t5 = p.snipe
p.hell = _t5
local _t6 = p.hell
p.salvo = _t6
end
p.daze = 0
end
end, dex = function(self, c, k, n)
if T(_M.E.dexAdd(self.p, c, k, n)) then
self.stars = OBJ({}, nil)
self:emit("dex", OBJ({c = c, k = k}, _K[1]))
end
end, star = function(self, c, k)
local q
q = (c + k)
do
local _t8
if (self.stars[q] == nil) then
self.stars[q] = _M.E.dexStar(self.p, c, k)
local _t7 = self.stars[q]
_t8 = _t7
else
_t8 = self.stars[q]
end
return _t8
end
end, shield = function(self, v)
local p, n
p = self.pl
n = (self.st.hp * v)
if LT(p.ward, n) then
p.ward = n
self:emit("ward", OBJ({x = p.x, y = p.y}, _K[2]))
end
end, train = function(self, c, n)
local l
l = _M.E.addMs(self.cp, c, n)
if T(l) then
self.st = self:calc()
self:emit("mastery", OBJ({c = c, l = l, perk = OR(find(_M.D.CLASS[c].perks, function(q)
return (q.lv == l)
end), nil)}, _K[3]))
end
end, useSk = function(self, id, n)
local l
l = _M.E.addSk(self.cp, id, n)
if T(l) then
self.stars = OBJ({}, nil)
self:emit("sklv", OBJ({id = id, l = l, tier = indexOf(_M.D.SKLV.tiers, l)}, _K[4]))
end
end, aims = function(self, r, all)
local p
p = self.pl
do
return sort(filter(self.foes, function(e)
local _t10 = self:canAim(e)
if T(_t10) then
local _t9 = all
if not T(_t9) then
_t9 = (e.st ~= "lurk")
end
_t10 = _t9
end
local _t11 = _t10
if T(_t11) then
_t11 = LT(Mabs((e.x - p.x)), r)
end
local _t12 = _t11
if T(_t12) then
_t12 = (Mabs((e.y - p.y)) < 190)
end
return _t12
end), function(a, b)
return (Mabs((a.x - p.x)) - Mabs((b.x - p.x)))
end)
end
end, hitMul = function(self, e, o)
local p, T_, m, dot, cap
p = self.pl
T_ = self.T
m = (1 + (0.03 * self:star((T(e.boss) and "boss" or "foe"), e.type)))
dot = (o.src == "dot")
if (dot and T(T_.elk)) then
m = (m * 2)
end
if LT(self.t, e.mark) then
m = (m * 1.22)
end
if LT(self.t, e.hex) then
m = (m * (1 + OR(self.tw.give, 0)))
end
if (T(T_.sw3) and LT(0, e.bleed)) then
m = (m * 1.14)
end
if ((o.src == "skill") and T(self.lastSk)) then
if T(self.lastSk.keen) then
o.crit2 = 1
end
if T(self.lastSk.mark) then
e.mark = (self.t + 5)
end
end
if (not dot) then
if ((self.minor == "shadow") and (not T(e.shaded))) then
e.shaded = 1
o.crit2 = 1
end
if ((LT(0, p.sure) and ((o.src == "melee") or (o.src == "shot"))) and (not T(self.sureHold))) then
o.crit2 = 1
self.sureHold = 1
p.sure = p.sure - 1
end
if (((LT(0, e.stagger) and (o.src == "melee")) and (self.cls == "blunt")) and LE(10, self.ml.blunt)) then
m = (m * 1.25)
end
end
do
local _t13 = e.boss
if T(_t13) then
_t13 = (e.b.roam == "shield")
end
cap = _t13
end
if (((((T(cap) and (not dot)) and LE(e.stagger, 0)) and ((e.st == "chase") or (e.st == "wind"))) and (((p.x - e.x) * e.dir) > 0)) and (e.atk ~= "wall")) then
m = (m * 0.4)
self:emit("block", OBJ({x = (e.x + (e.dir * 26)), y = (e.y - 52)}, _K[2]))
end
do
return m
end
end, onHit = function(self, e, o, crit, dmg)
local p, W, G
p = self.pl
W = (o.src == "melee")
G = (o.src == "shot")
if ((o.src == "skill") and T(self.lastSk)) then
self:useSk(self.lastSk.id, 0.4)
end
if W then
self:train(self.cls, _M.D.MASTER.hit)
if (((self.cls == "blade") and LE(3, self.ml.blade)) and LT(self.R(), (T(self.T.sw3) and 0.7 or 0.35))) then
e.bleed = Mmin(5, (OR(e.bleed, 0) + 1))
e.bleedT = 4
end
if (((T(crit) and T(self.T.sw4)) and (not LT(self.t, self.windAt))) and LT(self.R(), 0.25)) then
self.windAt = (self.t + 0.4)
push(self.shots, OBJ({x = (p.x + (p.dir * 24)), y = (p.y - 26), vx = (p.dir * 620), vy = 0, life = 0.5, dmg = (self:wdmg() * 0.7), own = 1, kind = "wave", style = "wind", pierce = 6, hit = NewSet(ARR({[0] = e.id}, 1)), r = 22}, _K[5]))
end
end
if G then
self:train("gun", (1.5 * ((o.gx == nil) and 1 or o.gx)))
end
if (W or G) then
self.mn = (OR(self.mn, 0) + 1)
if ((self.minor == "holy") and (MOD(self.mn, 10) == 0)) then
push(self.beams, OBJ({x = e.x, y = self:floorAt(e.x, (e.y - 2)), t = 0.12, r = 46, dmg = (self:wdmg(1) * 1.5), src = "echo"}, _K[6]))
self:heal((self.st.hp * 0.02), true)
end
if ((self.minor == "powder") and (MOD(self.mn, 8) == 0)) then
push(self.bombs, OBJ({x = e.x, y = (e.y - (e.h / 2)), t = 0.08, r = 84, dmg = (self:wdmg(1) * 1.35), echo = 1, style = "pop", o = OBJ({src = "echo", kx = 0}, _K[7])}, _K[8]))
end
end
end, spark = function(self, e, d)
if (((T(self.T.el4) and LT(0, e.burn)) and (not LT(self.t, e.shortAt))) and (not T(e.dead))) then
e.shortAt = (self.t + 1.5)
push(self.bombs, OBJ({x = e.x, y = (e.y - (e.h / 2)), t = 0.05, r = 95, dmg = (self:wdmg(1) * 1.7), echo = 1, o = OBJ({src = "echo", kx = 0}, _K[7])}, _K[9]))
end
end, ricochet = function(self, e, s)
local f
if ((not T(self.T.gn3)) or T(s.ric)) then
do return end
end
s.ric = 1
f = sort(filter(self.foes, function(q)
local _t14 = ((q ~= e) and self:canAim(q))
if T(_t14) then
_t14 = (Mhypot((q.x - e.x), (q.y - e.y)) < 260)
end
return _t14
end), function(a, b)
return (Mabs((a.x - e.x)) - Mabs((b.x - e.x)))
end)[0]
if (not T(f)) then
do return end
end
self:emit("cog", OBJ({x = e.x, y = (e.y - (e.h * 0.5)), x2 = f.x, y2 = (f.y - (f.h * 0.5)), ric = 1}, _K[10]))
self:hitFoe(f, (s.dmg * 0.6), OBJ({src = "echo", poise = 4}, _K[11]))
end, onKill = function(self, e, o)
local M, n
if T(e.boss) then
self:dex("boss", e.type)
else
if (T(_M.D.ENEMIES[e.type]) and (not (e.xp == 0))) then
self:dex("foe", e.type)
end
end
M = _M.D.MASTER
do
local _t16
if T(e.boss) then
_t16 = M.boss
else
local _t15
if T(e.elite) then
_t15 = M.elite
else
_t15 = M.kill
end
_t16 = _t15
end
n = _t16
end
do
local _t18
if (o.src == "shot") then
_t18 = "gun"
else
local _t17
if (o.src == "melee") then
_t17 = self.cls
else
_t17 = (((_M.D.CHARS[self.cp.char].spec == "gun") and T(self.gun)) and "gun" or self.cls)
end
_t18 = _t17
end
self:train(_t18, n)
end
if ((self.minor == "spook") and LT(self.R(), 0.4)) then
do
local j
j = 0
while true do
if not LT(j, 2) then break end
do
self:wisp(e.x, (e.y - 40), (self:wdmg(1) * 0.7))
end
j = j + 1
end
end
end
if (T(self.T.el3) and LT(0, e.burn)) then
do
local _t19, _t20 = ITER(slice(filter(self.foes, function(q)
local _t21 = self:canAim(q)
if T(_t21) then
_t21 = (not LT(0, q.burn))
end
local _t22 = _t21
if T(_t22) then
_t22 = (Mhypot((q.x - e.x), (q.y - e.y)) < 230)
end
return _t22
end), 0, 2)), 0
while _t20 < _t19.n do
local f
f = _t19[_t20]
_t20 = _t20 + 1
do
self:ignite(f, (e.burnD / 0.28))
self:emit("zap", OBJ({x = e.x, y = (e.y - 30), x2 = f.x, y2 = (f.y - 30), fire = 1}, _K[12]))
end
end
end
end
end, onPerfect = function(self)
local p, T_
p = self.pl
T_ = self.T
if T(T_.gn4) then
self.p.mats.ammo = (self.p.mats.ammo + 2)
p.load = Mmax(OR(p.load, 0), 2)
p.loadK = 1.6
end
if T(T_.sh4) then
p.sure = 3
end
if T(T_.shk) then
self:heal((self.st.hp * 0.07))
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
p.cds[i] = Mmax(0, (p.cds[i] - 1.5))
end
i = i + 1
end
end
end
end, hurtMul = function(self, x)
local p, k
p = self.pl
k = 1
if (T(self.T.lvk) and LT(p.hp, (self.st.hp * 0.35))) then
k = (k * 0.65)
end
do
local _t23, _t24 = ITER(self.sancts), 0
while _t24 < _t23.n do
local s
s = _t23[_t24]
_t24 = _t24 + 1
do
if LT(Mabs((p.x - s.x)), s.r) then
k = (k * (1 - s.cut))
end
end
end
end
do
return k
end
end, finHit = function(self, e, one)
local p, tw, W, M
p = self.pl
tw = self.tw
W = self:wdmg()
if (tw.id == "bless") then
local cap
cap = (self.st.hp * tw.max)
if LT(p.ward, cap) then
p.ward = Mmin(cap, (p.ward + (self.st.hp * tw.w)))
end
end
if (tw.id == "smite") then
push(self.beams, OBJ({x = e.x, y = self:floorAt(e.x, (e.y - 2)), t = 0.18, r = 40, dmg = (self:wdmg(1) * tw.m), src = "echo"}, _K[6]))
end
if ((tw.id == "hex") and (not T(e.dead))) then
e.hex = (self.t + tw.t)
self:emit("hexed", OBJ({x = e.x, y = (e.y - e.h)}, _K[2]))
end
if (((tw.id == "heave") and (not T(e.dead))) and (not T(e.boss))) then
e.vy = (-560)
e.ground = false
e.launch = 1
e.stagger = Mmax(e.stagger, 0.6)
e.fly = (self.t + 0.9)
e.bowled = ARR({}, 0)
end
if (not T(one)) then
do return end
end
if ((_M.D.CHARS[self.cp.char].spec == "gun") and T(self.gun)) then
self.p.mats.ammo = self.p.mats.ammo + 1
end
if ((self.cls == "blunt") and LE(6, self.ml.blunt)) then
self:emit("ring", OBJ({x = e.x, y = (e.y - (e.h * 0.4)), r = 100}, _K[13]))
do
local _t25, _t26 = ITER(self.foes), 0
while _t26 < _t25.n do
local f
f = _t25[_t26]
_t26 = _t26 + 1
do
if (((f ~= e) and T(self:canAim(f))) and (Mhypot((f.x - e.x), (f.y - e.y)) < (105 + (f.w / 2)))) then
self:hitFoe(f, (W * 0.55), OBJ({src = "echo", kx = (_M.sign((f.x - e.x)) * 120), poise = 14}, _K[14]))
end
end
end
end
end
M = self.mv
if T(M.trick) then
local r
r = self.R()
if LT(r, 0.3) then
self:ignite(e, (W * 2))
self:emit("trick", OBJ({x = e.x, y = (e.y - e.h), k = "불"}, _K[15]))
else
if LT(r, 0.6) then
self:zap(e, (W * 0.9), 3)
self:emit("trick", OBJ({x = e.x, y = (e.y - e.h), k = "번개"}, _K[15]))
else
if LT(r, 0.9) then
if (not T(e.boss)) then
e.stagger = Mmax(e.stagger, 1.1)
else
e.poise = (e.poise + 35)
end
self:emit("trick", OBJ({x = e.x, y = (e.y - e.h), k = "기절"}, _K[15]))
else
self:addMat("scrap", 2)
self:emit("trick", OBJ({x = e.x, y = (e.y - e.h), k = "고철 뚝딱"}, _K[15]))
end
end
end
end
end, onFin = function(self)
local p, M
p = self.pl
M = self.mv
if T(M.light) then
push(self.shots, OBJ({x = (p.x + (p.dir * 26)), y = (p.y - 30), vx = (p.dir * 520), vy = 0, life = 0.55, dmg = (self:wdmg() * 0.55), own = 1, kind = "wave", style = "light", pierce = 8, hit = NewSet(), r = 28}, _K[5]))
end
if T(M.shoot) then
local d, t, a
d = (self:shotDmg() * 0.45)
t = find(self:aims(480), function(e)
return (((e.x - p.x) * p.dir) > 0)
end)
do
local _t27
if T(t) then
_t27 = _M.clamp(Matan2(((t.y - (t.h * 0.6)) - (p.y - 40)), Mabs((t.x - p.x))), (-0.7), 0.7)
else
_t27 = 0
end
a = _t27
end
do
local j
j = 0
while true do
if not LT(j, M.shoot) then break end
do
local q
q = (a + ((j - 1) * 0.07))
push(self.shots, OBJ({x = (p.x + (p.dir * 20)), y = (p.y - 40), vx = ((Mcos(q) * 980) * p.dir), vy = (Msin(q) * 980), life = 0.5, dmg = d, own = 1, src = "shot", kind = "bullet", pierce = 1, hit = NewSet(), r = 5, gx = 0.5}, _K[16]))
end
j = j + 1
end
end
self:emit("shot", OBJ({x = (p.x + (p.dir * 26)), y = (p.y - 42), d = p.dir, look = "pistol"}, _K[17]))
end
end, shotDmg = function(self)
local g
if (not T(self.gun)) then
do
return self:wdmg(1)
end
end
g = _M.D.GUN[self.gun.base]
do
return Mmax(self:wdmg(1), (((((Mmin(34, (g.dmg * Mmin(3, ((g.pellets * OR(g.burst, 1)) * (T(g.auto) and 2.4 or 1))))) * _M.E.gearPower(self.gun)) * (self.st.atk + self:buff("atk"))) * self.st.gun) * self.kg) * 0.8))
end
end, twist = function(self, tw, W, k)
local p, on
p = self.pl
on = function(q)
return ((tw[0] == q) or (tw[1] == q))
end
if T(on("pull")) then
local l
l = filter(self:aims(250), function(e)
return (not T(e.boss))
end)
do
local _t28, _t29 = ITER(l), 0
while _t29 < _t28.n do
local e
e = _t28[_t29]
_t29 = _t29 + 1
do
e.stagger = Mmax(e.stagger, 0.35)
e.aware = true
end
end
end
if TN(LEN(l)) then
self.pulls = OBJ({t = 0.18, l = l, x = (p.x + (p.dir * 30))}, _K[18])
self:emit("chain", OBJ({x = p.x, y = (p.y - 30), l = map(l, function(e)
return e.id
end)}, _K[19]))
end
end
if T(on("root")) then
do
local _t30, _t31 = ITER(self:aims(230)), 0
while _t31 < _t30.n do
local e
e = _t30[_t31]
_t31 = _t31 + 1
do
if T(e.boss) then
e.slow = 1.6
else
e.root = 1.6
end
self:emit("rooted", OBJ({x = e.x, y = e.y}, _K[2]))
end
end
end
end
if T(on("load")) then
self.p.mats.ammo = (self.p.mats.ammo + 3)
p.load = 3
p.loadK = 1.8
end
if T(on("shield")) then
self:shield(0.12)
end
if T(on("blood")) then
p.hp = Mmax(1, (p.hp - (self.st.hp * 0.06)))
self:emit("blood", OBJ({x = p.x, y = (p.y - 34)}, _K[2]))
end
if T(on("shade")) then
self.decoy = OBJ({x = p.x, y = p.y, vx = 0, dir = p.dir, t = 4}, _K[20])
self:emit("shade", OBJ({x = p.x, y = p.y}, _K[2]))
end
if T(on("spark")) then
do
local _t32, _t33 = ITER(slice(self:aims(260), 0, 3)), 0
while _t33 < _t32.n do
local e
e = _t32[_t33]
_t33 = _t33 + 1
do
self:emit("zap", OBJ({x = p.x, y = (p.y - 34), x2 = e.x, y2 = (e.y - (e.h * 0.5))}, _K[21]))
self:hitFoe(e, (W * 0.7), OBJ({src = "dot"}, _K[22]))
self:spark(e, W)
end
end
end
end
end, skill2 = function(self, k, id, dmg, n)
local p
p = self.pl
repeat
do
local _t34 = k.kind
if _t34 == "salvo" then
p.salvo = OBJ({n = n, t = 0, dmg = (dmg * Mmax(1, ((self:shotDmg() / Mmax(1, self:wdmg(1))) * 0.8)))}, _K[23])
do break end
elseif _t34 == "pillars" then
do
local l
l = self:aims(400)
do
local j
j = 0
while true do
if not LT(j, n) then break end
do
local e, again, x
e = l[MOD(j, Mmax(1, LEN(l)))]
again = LE(LEN(l), j)
do
local _t36
if T(e) then
_t36 = (e.x + (again and (TN(MOD(j, 2)) and 40 or (-40)) or 0))
else
_t36 = (p.x + (p.dir * (80 + (j * 80))))
end
x = _t36
end
do
local _t44 = self.beams
local _t38 = x
local _t39 = self:floorAt(x, (T(e) and (e.y - 2) or p.y))
local _t40 = (0.3 + (j * 0.13))
local _t41 = k.r
local _t42 = dmg
local _t43 = k.heal
local _t37
if again then
_t37 = nil
else
_t37 = e
end
push(_t44, OBJ({x = _t38, y = _t39, t = _t40, r = _t41, dmg = _t42, heal = _t43, src = "skill", stick = _t37, sk = 1}, _K[24]))
end
end
j = j + 1
end
end
do break end
end
elseif _t34 == "wisps" then
do
local j
j = 0
while true do
if not LT(j, n) then break end
do
self:wisp((p.x + ((j - ((n - 1) / 2)) * 16)), ((p.y - 60) - (Mabs((j - ((n - 1) / 2))) * (-8))), dmg, "skill", (j * 0.07))
end
j = j + 1
end
end
do break end
elseif _t34 == "snipe" then
p.snipe = OBJ({t = 0.5, dmg = (dmg * Mmax(1, ((self:shotDmg() / Mmax(1, self:wdmg(1))) * 0.75))), r = k.r}, _K[25])
p.cast = 0.5
p.inv = Mmax(p.inv, 0.6)
self:emit("aim", OBJ({x = p.x, y = (p.y - 40), d = p.dir}, _K[26]))
do break end
elseif _t34 == "hell" then
p.hell = OBJ({t = k.dur, cd = 0, dmg = (dmg * Mmax(1, ((self:shotDmg() / Mmax(1, self:wdmg(1))) * 0.7))), a = 0}, _K[27])
do break end
elseif _t34 == "sanct" then
push(self.sancts, OBJ({x = p.x, y = p.y, r = k.r, t = k.dur, t0 = k.dur, dmg = dmg, cut = k.cut, regen = k.regen, tick = 0}, _K[28]))
do break end
elseif _t34 == "orbit" then
self.orbit = OBJ({n = n, n0 = n, t = k.dur, a = 0, r = k.r, dmg = dmg, hit = NewMap()}, _K[29])
do break end
elseif _t34 == "toss" then
do
local e
e = filter(self:aims((k.r + 30)), function(q)
return ((((q.x - p.x) * p.dir) > (-30)) and (Mabs((q.y - p.y)) < 70))
end)[0]
if (not T(e)) then
self:blast((p.x + (p.dir * 40)), (p.y - 20), 70, (dmg * 0.6), OBJ({src = "skill", stun = 0.6}, _K[30]))
self:emit("slam", OBJ({x = (p.x + (p.dir * 40)), y = p.y, r = 80}, _K[13]))
do break end
end
p.inv = Mmax(p.inv, 0.75)
if T(e.boss) then
self:hitFoe(e, (dmg * 1.1), OBJ({src = "skill", poise = 95}, _K[11]))
self:emit("slam", OBJ({x = e.x, y = e.y, r = 110}, _K[13]))
else
e.aware = true
self.grab = OBJ({e = e, t = 0.32, dmg = dmg, d = p.dir}, _K[31])
self:emit("grab", OBJ({x = e.x, y = e.y}, _K[2]))
end
do break end
end
elseif _t34 == "guardian" then
self.guard = OBJ({x = (p.x - (p.dir * 60)), y = p.y, t = k.dur, t0 = k.dur, cd = 0.5, dmg = dmg, r = k.r, dir = p.dir, hit = 0}, _K[32])
self:emit("summoned", OBJ({x = p.x, y = p.y}, _K[2]))
do break end
end
end
until true
end, wisp = function(self, x, y, dmg, src, wait)
if (LEN(self.wisps) < 24) then
push(self.wisps, OBJ({x = x, y = y, vx = ((self.R() - 0.5) * 240), vy = ((-120) - (self.R() * 80)), t = 4, dmg = dmg, src = OR(src, "echo"), wait = OR(wait, 0)}, _K[33]))
end
end, ray = function(self, x, y, a, dmg, d)
push(self.shots, OBJ({x = x, y = y, vx = ((Mcos(a) * 960) * d), vy = (Msin(a) * 960), life = 0.5, dmg = dmg, own = 1, src = "skill", kind = "bullet", pierce = 0, hit = NewSet(), r = 6}, _K[34]))
end, strike = function(self, x, y, r, dmg, o)
local n
n = 0
do
local _t45, _t46 = ITER(self.foes), 0
while _t46 < _t45.n do
local e
e = _t45[_t46]
_t46 = _t46 + 1
do
if (((((not T(e.dead)) and (not LT(0, e.charm))) and LT(Mabs((e.x - x)), (r + (e.w / 2)))) and LT((y - 260), e.y)) and LT(e.y, (y + 30))) then
self:hitFoe(e, dmg, Object_assign(OBJ({kx = 0, ky = (-90), poise = 22}, _K[35]), o))
n = n + 1
end
end
end
end
do
return n
end
end, stepPlus = function(self, dt, sdt)
local p, R
p = self.pl
R = self.R
self.sureHold = 0
if LT(0, p.daze) then
p.daze = (p.daze - dt)
end
if ((T(self.lastSk) and (not LT(0, p.cast))) and ((self.t - OR(self.castAt, 0)) > 9)) then
self.lastSk = nil
end
if (self.tw.id == "aim") then
do
local _t47
if (((Mabs(p.vx) < 12) and T(p.ground)) and LE(p.dodgeT, 0)) then
_t47 = (OR(p.still, 0) + dt)
else
_t47 = 0
end
p.still = _t47
end
if (LT(self.tw.wait, p.still) and (not T(p.aimed))) then
p.aimed = true
self:emit("aimed", OBJ({x = p.x, y = p.y}, _K[2]))
end
end
if TN(LEN(self.later)) then
do
local _t48, _t49 = ITER(self.later), 0
while _t49 < _t48.n do
local q
q = _t48[_t49]
_t49 = _t49 + 1
do
do
q.t = (q.t - dt)
local _t50 = q.t
if LE(_t50, 0) then
q.f()
q["end"] = 1
end
end
end
end
end
self.later = filter(self.later, function(q)
return (not T(q["end"]))
end)
end
do
local _t51, _t52 = ITER(self.foes), 0
while _t52 < _t51.n do
local e
e = _t51[_t52]
_t52 = _t52 + 1
do
if (LT(0, e.bleedT) and (not T(e.dead))) then
e.bleedT = (e.bleedT - dt)
e.blt = (OR(e.blt, 0) + dt)
if LT(0.5, e.blt) then
e.blt = 0
self:hitFoe(e, ((self:wdmg() * 0.045) * e.bleed), OBJ({src = "dot", blood = 1}, _K[36]))
end
if LE(e.bleedT, 0) then
e.bleed = 0
end
end
end
end
end
do
local _t54 = T(self.decoy)
if _t54 then
self.decoy.t = (self.decoy.t - dt)
local _t53 = self.decoy.t
_t54 = LE(_t53, 0)
end
if _t54 then
self.decoy = nil
end
end
if T(p.salvo) then
local s
s = p.salvo
s.t = (s.t - dt)
if LE(s.t, 0) then
local l, e, a
s.t = 0.06
s.n = s.n - 1
l = self:aims(460)
e = l[MOD(s.n, Mmax(1, Mmin(3, LEN(l))))]
if T(e) then
p.dir = _M.sign((e.x - p.x))
end
do
local _t55
if T(e) then
_t55 = _M.clamp(Matan2(((e.y - (e.h * 0.6)) - (p.y - 42)), Mabs((e.x - p.x))), (-1.1), 1.1)
else
_t55 = ((R() - 0.5) * 0.2)
end
a = _t55
end
self:ray((p.x + (p.dir * 20)), (p.y - 42), a, s.dmg, p.dir)
p.shootT = 0.18
p.gunCd = Mmax(p.gunCd, 0.15)
self:emit("shot", OBJ({x = (p.x + (p.dir * 26)), y = (p.y - 42), d = p.dir, look = "pistol", soft = 1}, _K[37]))
if LE(s.n, 0) then
p.salvo = nil
end
end
end
if T(p.snipe) then
local s
s = p.snipe
s.t = (s.t - dt)
p.vx = 0
if LE(s.t, 0) then
local n
p.snipe = nil
n = 0
do
local _t56, _t57 = ITER(self.foes), 0
while _t57 < _t56.n do
local e
e = _t56[_t57]
_t57 = _t57 + 1
do
if ((((not T(e.dead)) and (not LT(0, e.charm))) and (((e.x - p.x) * p.dir) > (-10))) and (Mabs((e.y - p.y)) < 90)) then
do
local _t60 = e
local _t59 = s.dmg
local _t58 = n
n = _t58 + 1
self:hitFoe(_t60, (_t59 * Mpow(0.92, _t58)), OBJ({src = "skill", kx = (p.dir * 340), ky = (-120), poise = 90}, _K[38]))
end
end
end
end
end
self.stop = Mmax(self.stop, 0.1)
p.shootT = 0.25
p.vx = ((-p.dir) * 220)
self:emit("snipe", OBJ({x = (p.x + (p.dir * 28)), y = (p.y - 42), d = p.dir, len = self.len}, _K[39]))
self:noise(p.x, 500)
end
end
if T(p.hell) then
local s
s = p.hell
s.t = (s.t - dt)
s.cd = (s.cd - dt)
if LE(s.cd, 0) then
local l, e, d, a
s.cd = 0.085
s.a = s.a + 1
l = self:aims(420)
do
local _t61
if TN(LEN(l)) then
_t61 = l[MOD(s.a, Mmin(4, LEN(l)))]
else
_t61 = nil
end
e = _t61
end
do
local _t62
if T(e) then
_t62 = _M.sign((e.x - p.x))
else
_t62 = (TN(MOD(s.a, 2)) and 1 or (-1))
end
d = _t62
end
do
local _t63
if T(e) then
_t63 = (_M.clamp(Matan2(((e.y - (e.h * 0.6)) - (p.y - 42)), Mabs((e.x - p.x))), (-1.2), 1.2) + ((R() - 0.5) * 0.12))
else
_t63 = ((R() - 0.7) * 0.9)
end
a = _t63
end
self:ray((p.x + (d * 20)), (p.y - 42), a, s.dmg, d)
p.shootT = 0.18
p.gunCd = Mmax(p.gunCd, 0.15)
p.gunDir = d
self:emit("shot", OBJ({x = (p.x + (d * 26)), y = (p.y - 42), d = d, look = "pistol", soft = 1}, _K[37]))
end
if LE(s.t, 0) then
p.hell = nil
end
end
if TN(LEN(self.beams)) then
do
local _t64, _t65 = ITER(self.beams), 0
while _t65 < _t64.n do
local b
b = _t64[_t65]
_t65 = _t65 + 1
do
if (T(b.stick) and (not T(b.stick.dead))) then
b.x = b.stick.x
end
do
b.t = (b.t - dt)
local _t66 = b.t
if LE(_t66, 0) then
local n
b["end"] = 1
n = self:strike(b.x, b.y, b.r, b.dmg, OBJ({src = b.src}, _K[22]))
if (T(b.heal) and T(n)) then
self:heal(((self.st.hp * b.heal) * n))
end
self:emit("pillar", OBJ({x = b.x, y = b.y, r = b.r}, _K[13]))
end
end
end
end
end
self.beams = filter(self.beams, function(b)
return (not T(b["end"]))
end)
end
if TN(LEN(self.wisps)) then
do
local _t67, _t68 = ITER(self.wisps), 0
while _t68 < _t67.n do
local w_
w_ = _t67[_t68]
_t68 = _t68 + 1
repeat
do
local b, bd
if LT(0, w_.wait) then
w_.wait = (w_.wait - dt)
w_.y = (w_.y - (20 * dt))
do break end
end
w_.t = (w_.t - dt)
b = nil
bd = 520
do
local _t69, _t70 = ITER(self.foes), 0
while _t70 < _t69.n do
local e
e = _t69[_t70]
_t70 = _t70 + 1
do
if (T(self:canAim(e)) and (not LT(0, e.down))) then
local q
q = Mhypot((e.x - w_.x), ((e.y - (e.h / 2)) - w_.y))
if LT(q, bd) then
bd = q
b = e
end
end
end
end
end
if T(b) then
local a, v, m
a = Matan2(((b.y - (b.h / 2)) - w_.y), (b.x - w_.x))
w_.vx = (w_.vx + ((Mcos(a) * 1900) * dt))
w_.vy = (w_.vy + ((Msin(a) * 1900) * dt))
v = Mhypot(w_.vx, w_.vy)
m = Mmin(1, (430 / Mmax(1, v)))
w_.vx = (w_.vx * (m * 0.985))
w_.vy = (w_.vy * (m * 0.985))
if LT(bd, ((b.w / 2) + 14)) then
w_.t = 0
self:hitFoe(b, w_.dmg, OBJ({src = w_.src, poise = 10}, _K[11]))
if ((not T(b.dead)) and (w_.src == "skill")) then
self:ignite(b, (w_.dmg * 0.5))
end
self:emit("wispPop", OBJ({x = w_.x, y = w_.y}, _K[2]))
end
else
w_.vx = (w_.vx + ((((p.x + (Msin(((self.t * 3) + w_.x)) * 50)) - w_.x) * 3) * dt))
w_.vy = (w_.vy + ((((p.y - 80) - w_.y) * 4) * dt))
w_.vx = (w_.vx * 0.97)
w_.vy = (w_.vy * 0.97)
end
w_.x = (w_.x + (w_.vx * dt))
w_.y = (w_.y + (w_.vy * dt))
end
until true
end
end
self.wisps = filter(self.wisps, function(w_)
return LT(0, w_.t)
end)
end
if TN(LEN(self.sancts)) then
do
local _t71, _t72 = ITER(self.sancts), 0
while _t72 < _t71.n do
local s
s = _t71[_t72]
_t72 = _t72 + 1
do
s.t = (s.t - dt)
s.tick = (s.tick - dt)
if (LT(Mabs((p.x - s.x)), s.r) and LT(p.hp, self:cap())) then
p.hp = Mmin(self:cap(), (p.hp + (((self.st.hp * s.regen) * dt) * (T(self.T.lvk) and 0.7 or 1))))
end
if LE(s.tick, 0) then
s.tick = 0.5
self:strike(s.x, s.y, s.r, s.dmg, OBJ({src = "skill", ky = 0, poise = 4}, _K[40]))
end
end
end
end
self.sancts = filter(self.sancts, function(s)
return LT(0, s.t)
end)
end
if T(self.orbit) then
local o
o = self.orbit
o.t = (o.t - dt)
o.a = (o.a + (dt * 4.4))
do
local j
j = 0
while true do
if not LT(j, o.n) then break end
do
local a, x, y
a = (o.a + ((j / o.n) * 6.283))
x = (p.x + (Mcos(a) * o.r))
y = ((p.y - 36) + ((Msin(a) * o.r) * 0.55))
do
local _t73, _t74 = ITER(self.foes), 0
while _t74 < _t73.n do
local e
e = _t73[_t74]
_t74 = _t74 + 1
do
if ((((T(self:canAim(e)) and (Mabs((e.x - x)) < ((e.w / 2) + 13))) and LT(((e.y - e.h) - 10), y)) and LT(y, (e.y + 14))) and (not LT(self.t, get(o.hit, e.id)))) then
set(o.hit, e.id, (self.t + 0.3))
self:hitFoe(e, o.dmg, OBJ({src = "skill", poise = 8, kx = (_M.sign((e.x - p.x)) * 40)}, _K[41]))
end
end
end
end
end
j = j + 1
end
end
if LE(o.t, 0) then
do
local j
j = 0
while true do
if not LT(j, o.n) then break end
do
self:wisp((p.x + (Mcos((o.a + ((j / o.n) * 6.283))) * o.r)), (p.y - 40), (o.dmg * 1.6), "skill")
end
j = j + 1
end
end
self.orbit = nil
end
end
if T(self.grab) then
local g, e
g = self.grab
e = g.e
g.t = (g.t - dt)
if T(e.dead) then
self.grab = nil
else
e.x = (p.x + (g.d * 6))
e.y = ((p.y - 66) - (14 * (1 - (g.t / 0.32))))
e.vy = 0
e.vx = 0
e.stagger = Mmax(e.stagger, 0.3)
p.vx = (p.vx * 0.7)
if LE(g.t, 0) then
self.grab = nil
e.vx = (g.d * 520)
e.vy = (-190)
e.ground = false
e.fly = (self.t + 1)
e.tossed = OBJ({dmg = g.dmg, t = 1.2}, _K[42])
self:emit("throw", OBJ({x = p.x, y = p.y}, _K[2]))
end
end
end
do
local _t75, _t76 = ITER(self.foes), 0
while _t76 < _t75.n do
local e
e = _t75[_t76]
_t76 = _t76 + 1
do
if T(e.tossed) then
local q
q = e.tossed
q.t = (q.t - dt)
if (((T(e.ground) or LE(q.t, 0)) or LT(e.x, 20)) or LT((self.len - 28), e.x)) then
e.tossed = nil
self:emit("slam", OBJ({x = e.x, y = e.y, r = 115}, _K[13]))
self.stop = Mmax(self.stop, 0.09)
self:blast(e.x, (e.y - 20), 115, q.dmg, OBJ({src = "skill", stun = 1}, _K[30]))
end
end
end
end
end
if T(self.guard) then
local g, e, tx
g = self.guard
g.t = (g.t - dt)
g.cd = (g.cd - dt)
if LT(0, g.hit) then
g.hit = (g.hit - dt)
end
e = self:aims(420)[0]
tx = (T(e) and (e.x - (_M.sign((e.x - g.x)) * 52)) or (p.x - (p.dir * 64)))
g.x = (g.x + _M.clamp((tx - g.x), ((-260) * dt), (260 * dt)))
do
local _t78 = (0 - g.y)
local _t77
if T(e) then
_t77 = e.y
else
_t77 = p.y
end
g.y = (g.y + ((_t78 + _t77) * Mmin(1, (6 * dt))))
end
if T(e) then
g.dir = _M.sign((e.x - g.x))
end
if ((T(e) and LE(g.cd, 0)) and (Mabs((e.x - g.x)) < 92)) then
local x
g.cd = 1.05
g.hit = 0.35
x = (g.x + (g.dir * 46))
push(self.later, OBJ({t = 0.16, f = function()
self:blast(x, (e.y - 22), g.r, g.dmg, OBJ({src = "skill", stun = 0.4}, _K[30]))
self:emit("slam", OBJ({x = x, y = e.y, r = g.r, style = "spirit"}, _K[43]))
end}, _K[44]))
end
if LE(g.t, 0) then
self.guard = nil
end
end
if (self.minor == "drone") then
local d
do
local _t80 = self.drone
if not T(_t80) then
self.drone = OBJ({x = p.x, y = (p.y - 90), cd = 1}, _K[45])
local _t79 = self.drone
_t80 = _t79
end
d = _t80
end
d.x = (d.x + (((p.x - (p.dir * 34)) - d.x) * Mmin(1, (5 * dt))))
d.y = (d.y + ((((p.y - 96) + (Msin((self.t * 3)) * 5)) - d.y) * Mmin(1, (5 * dt))))
d.cd = (d.cd - dt)
if LE(d.cd, 0) then
local e
e = self:aims(400)[0]
if (not T(e)) then
d.cd = 0.2
else
local a
d.cd = 0.85
d.dir = _M.sign((e.x - d.x))
a = Matan2(((e.y - (e.h * 0.5)) - d.y), (e.x - d.x))
push(self.shots, OBJ({x = d.x, y = d.y, vx = (Mcos(a) * 900), vy = (Msin(a) * 900), life = 0.6, dmg = (self:wdmg(1) * 0.5), own = 1, src = "echo", kind = "bullet", pierce = 0, hit = NewSet(), r = 5}, _K[34]))
self:emit("tshot", OBJ({x = d.x, y = d.y, d = d.dir}, _K[26]))
end
end
end
end, bossInit = function(self, e)
e.fresh = self.t
e.flee = 0
e.near = 0
e.tpCd = 2
e.acts = 0
e.turnT = 0
e.laps = 0
end, roam = function(self, e, dx, dt)
local p, k, adx, q, A, go_, wall
p = self.pl
k = e.b.roam
adx = Mabs(dx)
q = ((e.phase == 2) and 1.22 or 1)
A = self.arena
go_ = function(v)
e.vx = (e.vx + _M.clamp((v - e.vx), ((-800) * dt), (800 * dt)))
local _t81 = e.vx
return _t81
end
wall = function(d)
return (LT(d, 0) and (e.x - A) or (self.len - e.x))
end
if (not T(self.gate)) then
do
return 0
end
end
if ((k == "keeper") or (k == "ghost")) then
if T(e.tp) then
e.vx = 0
e.tp.t = (e.tp.t - dt)
if LE(e.tp.t, 0) then
local s
self:emit("vanish", OBJ({x = e.x, y = e.y}, _K[2]))
s = (((T(wall(1)) and LT((A + 24), (p.x - (p.dir * 92)))) and ((p.x - (p.dir * 92)) < (self.len - 28))) and (-p.dir) or p.dir)
e.x = _M.clamp((p.x + (s * 92)), (A + 24), (self.len - 28))
e.dir = _M.sign((p.x - e.x))
e.tp = nil
e.busy = 0
e.tpCd = (5.5 / q)
self:emit("vanish", OBJ({x = e.x, y = e.y, on = 1}, _K[46]))
do
e.lastM = "swipe"
local _t82 = e.lastM
e.atk = _t82
end
e.st = "wind"
do
e.tot = 0.62
local _t83 = e.tot
e.t = _t83
end
e.ch = false
self:emit("tele", OBJ({m = "swipe", id = e.id}, _K[47]))
end
do
return 2
end
end
e.dir = _M.sign(dx)
if (k == "ghost") then
e.tpCd = (e.tpCd - dt)
do
local _t84
if (adx < 105) then
_t84 = (e.near + dt)
else
_t84 = Mmax(0, (e.near - dt))
end
e.near = _t84
end
if (LT(0.45, e.near) and LE(e.tpCd, 0)) then
e.near = 0
e.tp = OBJ({t = 0.42}, _K[48])
e.busy = 1
self:emit("fade", OBJ({x = e.x, y = e.y, id = e.id}, _K[49]))
do
return 2
end
end
end
if (((adx < ((k == "ghost") and 150 or 175)) and LE(0, e.flee)) and LT(60, wall((-e.dir)))) then
e.flee = (e.flee + dt)
if LT(1.1, e.flee) then
e.flee = (-1.9)
end
go_(((((-e.dir) * e.spd) * 1.35) * q))
do
return 1
end
end
if LT(e.flee, 0) then
e.flee = Mmin(0, (e.flee + dt))
e.vx = (e.vx * 0.8)
do
return 1
end
end
if (adx > 270) then
go_(((e.dir * e.spd) * q))
else
e.vx = (e.vx * 0.85)
end
do
return 1
end
end
if (k == "brute") then
e.dir = _M.sign(dx)
if (adx > 52) then
go_(((e.dir * e.spd) * (0.95 + (0.95 * (1 - (e.hp / e.max))))))
else
e.vx = (e.vx * 0.8)
end
do
return 1
end
end
if (k == "shuttle") then
if (((not T(e.run)) and LE(2, e.acts)) and LE(e.atkCd, 0.2)) then
e.acts = 0
e.run = OBJ({d = (LT(wall((-1)), wall(1)) and 1 or (-1)), n = 0, drop = 0.3}, _K[50])
e.busy = 1
self:emit("horn", OBJ({x = e.x, y = (e.y - e.h)}, _K[2]))
end
if T(e.run) then
local r
r = e.run
e.dir = r.d
go_(((r.d * 330) * q))
r.drop = (r.drop - dt)
if LE(r.drop, 0) then
r.drop = 0.42
push(self.haz, OBJ({k = "tag", tk = "ticket", x = _M.clamp((e.x - (r.d * 20)), (A + 24), (self.len - 24)), t = 1.05, t0 = 1.05, r = 30, dmg = (self:bite(e) * 0.45), by = e, n = 0}, _K[51]))
end
if ((LT(0, r.d) and LT((self.len - 42), e.x)) or (LT(r.d, 0) and LT(e.x, (A + 40)))) then
r.n = r.n + 1
e.vx = 0
if LE(((e.phase == 2) and 3 or 2), r.n) then
e.run = nil
e.busy = 0
e.st = "rec"
e.t = 1.5
e.atkCd = 1.9
e.say = OBJ({text = "이번 역에서 잠시 정차합니다.", t = 1.5, name = "정차", show = 1}, _K[52])
self:emit("crash", OBJ({x = e.x, y = e.y, soft = 1}, _K[53]))
else
r.d = (-r.d)
end
end
do
return 2
end
end
do
return 0
end
end
if (k == "shield") then
if ((_M.sign(dx) ~= e.dir) and (adx > 8)) then
e.turnT = (e.turnT + dt)
e.vx = (e.vx * 0.8)
if LT((0.65 / q), e.turnT) then
e.dir = _M.sign(dx)
e.turnT = 0
else
if LT(e.atkCd, 0.1) then
e.atkCd = 0.1
end
end
do
return (LT(0, e.turnT) and 2 or 1)
end
end
e.turnT = 0
if (adx > 60) then
go_(((e.dir * e.spd) * q))
else
e.vx = (e.vx * 0.8)
end
do
return 1
end
end
if (k == "float") then
local c, tx
e.dir = _M.sign(dx)
c = ((A + self.len) / 2)
tx = ((Mabs((e.x - c)) > 190) and c or (e.x + dx))
if (Mabs((tx - e.x)) > 90) then
go_((((_M.sign((tx - e.x)) * e.spd) * 0.62) * q))
else
e.vx = (e.vx * 0.9)
end
do
return 1
end
end
do
return 0
end
end, ownWind = function(self, e, m)
local p, k, A, c
p = self.pl
k = _M.D.BOSS_MOVES[m]
A = self.arena
e.vx = 0
e.dir = _M.sign((p.x - e.x))
do
local _t85 = e.told
if not T(_t85) then
_t85 = OBJ({}, nil)
end
e.told = _t85
local _t86 = e.told
c = _t86
end
c[m] = (OR(c[m], 0) + 1)
e.say = OBJ({text = k.say, t = 1.6, name = k.name, show = LE(c[m], 2)}, _K[52])
if (m == "scan") then
e.lo = LT(self.R(), 0.55)
end
if (m == "fan") then
do
local i
i = 0
while true do
if not LT(i, k.n) then break end
do
local x
x = (p.x + ((i - ((k.n - 1) / 2)) * k.gap))
if (LT((A + 10), x) and LT(x, (self.len - 10))) then
push(self.haz, OBJ({k = "tag", tk = "needle", x = x, t = (k.wind + (k.fall * 0.6)), t0 = (k.wind + (k.fall * 0.6)), r = k.r, dmg = (self:bite(e) * k.dmg), by = e, n = 0}, _K[51]))
end
end
i = i + 1
end
end
end
if (m == "flash") then
push(self.haz, OBJ({k = "flash", x0 = e.x, x = _M.clamp((e.x + ((p.x - e.x) * 0.55)), (A + 20), (self.len - 20)), t = k.fuse, t0 = k.fuse, dmg = (self:bite(e) * k.dmg), by = e}, _K[54]))
end
if (m == "beat") then
local w_, n, s
w_ = ((self.len - A) / k.lanes)
n = (k.n + ((e.phase == 2) and 1 or 0))
s = MOD(_M.clamp(I0(((p.x - A) / w_)), 0, (k.lanes - 1)), 2)
do
local b
b = 0
while true do
if not LT(b, n) then break end
do
do
local i
i = 0
while true do
if not LT(i, k.lanes) then break end
do
if (MOD(i, 2) == MOD((s + b), 2)) then
push(self.haz, OBJ({k = "beam", x = (A + (w_ * (i + 0.5))), w = w_, wait = (b * k.step), t = k.warn, t0 = k.warn, dmg = (self:bite(e) * k.dmg), by = e, n = b}, _K[55]))
end
end
i = i + 1
end
end
end
b = b + 1
end
end
end
end, ownAct = function(self, e, m, dx)
local k
k = _M.D.BOSS_MOVES[m]
if (m == "scan") then
local n
n = ((e.phase == 2) and 2 or 1)
do
local j
j = 0
while true do
if not LT(j, n) then break end
do
do
local _t91 = self.haz
local _t88 = (e.x + (e.dir * 24))
local _t89 = e.dir
local _t90 = k.v
local _t87
if T(j) then
_t87 = (not T(e.lo))
else
_t87 = e.lo
end
push(_t91, OBJ({k = "scan", x = _t88, d = _t89, v = _t90, lo = _t87, wait = (j * 0.75), dmg = (self:bite(e) * k.dmg), by = e}, _K[56]))
end
end
j = j + 1
end
end
e.t = 0.1
else
if (m == "cleave") then
push(self.haz, OBJ({k = "cleave", x0 = (e.x + (e.dir * 30)), x = (e.x + (e.dir * 30)), d = e.dir, far = Mmin(k.far, Mmax(200, (Mabs(dx) + 90))), t = 0, dur = ((k.out * 2) + 0.15), dmg = (self:bite(e) * k.dmg), by = e}, _K[57]))
e.t = ((k.out * 2) + 0.2)
else
if (m == "beat") then
e.t = (((k.step * (k.n - 1)) + k.warn) - k.wind)
else
if (m == "fan") then
e.t = (k.fall * 0.6)
else
e.t = 0.35
end
end
end
end
end, ownStep = function(self, e, m, dt)
e.vx = (e.vx * 0.8)
if LE(e.t, 0) then
local k, q
k = _M.D.BOSS_MOVES[m]
q = ((e.phase == 2) and 1.12 or 1)
e.st = "rec"
e.t = (k.rec / q)
e.atkCd = (e.t + (((0.6 + (self.R() * 0.6)) * self:rest(e)) / q))
e.atk = nil
e.ch = false
if ((m == "flash") and LT(0, self.pl.daze)) then
do
e.t = 0.25
local _t92 = e.t
e.atkCd = _t92
end
end
end
end, haz2 = function(self, h, dt, sdt)
local p, A
p = self.pl
A = self.arena
if (h.k == "scan") then
if LT(0, h.wait) then
h.wait = (h.wait - sdt)
if LE(h.wait, 0) then
h.x = (h.by.x + (h.d * 24))
end
do
return 1
end
end
h.x = (h.x + ((h.d * h.v) * sdt))
if ((not T(h.pl)) and (Mabs((p.x - h.x)) < 13)) then
local hit
do
local _t93
if T(h.lo) then
_t93 = LT((-30), p.y)
else
_t93 = LT(p.y, (-34))
end
hit = _t93
end
if T(hit) then
if T(self:hurt(h.dmg, (h.x - (h.d * 30)), h.by.type)) then
h.pl = 1
h.by.did = true
else
if LT(0.04, p.dodgeT) then
h.pl = 1
end
end
end
end
if (LT(h.x, (A + 4)) or LT((self.len - 4), h.x)) then
h["end"] = 1
end
do
return 1
end
end
if (h.k == "cleave") then
local q, s, back
h.t = (h.t + sdt)
q = (h.t / h.dur)
s = Msin((Mmin(1, q) * math.pi))
h.x = (h.x0 + ((h.d * h.far) * s))
back = (q > 0.5)
if (back and (not T(h.back))) then
h.back = 1
h.pl = 0
h.x0 = (h.by.x + (h.d * 30))
end
if (((not T(h.pl)) and (Mabs((p.x - h.x)) < 27)) and LT((-44), p.y)) then
if T(self:hurt(h.dmg, h.x, h.by.type)) then
h.pl = 1
h.by.did = true
else
if LT(0.04, p.dodgeT) then
h.pl = 1
end
end
end
if ((q >= 1) or T(h.by.dead)) then
h["end"] = 1
end
do
return 1
end
end
if (h.k == "flash") then
h.t = (h.t - sdt)
if LE(h.t, 0) then
local see, k
h["end"] = 1
see = ((((h.x - p.x) * p.dir) > 0) and LE(p.dodgeT, 0.04))
k = _M.D.BOSS_MOVES.flash
self:emit("flashPop", OBJ({x = h.x, y = (-60), hit = see}, _K[58]))
if (T(see) and T(self:hurt(h.dmg, h.x, h.by.type))) then
p.daze = k.daze
h.by.did = true
end
end
do
return 1
end
end
if (h.k == "beam") then
if LT(0, h.wait) then
h.wait = (h.wait - sdt)
do
return 1
end
end
h.t = (h.t - sdt)
if (LE(h.t, 0) and (not T(h.hot))) then
h.hot = 0.16
self:emit("beamHit", OBJ({x = h.x, w = h.w, n = h.n}, _K[59]))
end
if T(h.hot) then
if ((not T(h.pl)) and (Mabs((p.x - h.x)) < ((h.w / 2) - 6))) then
if T(self:hurt(h.dmg, h.x, h.by.type)) then
h.by.did = true
end
h.pl = 1
end
do
h.hot = (h.hot - sdt)
local _t94 = h.hot
if LE(_t94, 0) then
h["end"] = 1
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
end}, _K[60]))
_M.act0 = _M.P0.stepBoss
_M.P0.stepBoss = function(self, e, dt)
local was
was = e.st
_M.act0(self, e, dt)
if ((((e.b.roam == "shuttle") and (was ~= "rec")) and (e.st == "rec")) and (not T(e.run))) then
e.acts = e.acts + 1
end
end
_M.step0 = _M.P0.stepFoe
_M.P0.stepFoe = function(self, e, dt)
if ((T(e.boss) and ((LT(0, e.stagger) or (e.st == "rage")) or T(e.dead))) and (T(e.run) or T(e.tp))) then
e.run = nil
e.tp = nil
e.busy = 0
end
_M.step0(self, e, dt)
end
_M.cast0 = _M.P0.castSkill
_M.P0.castSkill = function(self, i)
local r
r = _M.cast0(self, i)
if T(r) then
self.castAt = self.t
end
do
return r
end
end
return _M
