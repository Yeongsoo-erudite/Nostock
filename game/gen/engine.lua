-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"id", "v"}),
KEYS({"scrap", "cloth", "parts", "chem", "food", "water", "meds", "ammo"}),
KEYS({"blade", "blunt", "gun"}),
KEYS({"foe", "boss", "arm", "wear", "uniq", "secret"}),
KEYS({"bench", "bed", "farm", "rain", "clinic", "radio", "kitchen", "door"}),
KEYS({"bandage", "molotov", "meal"}),
KEYS({"k", "d"}),
KEYS({"d", "n"}),
KEYS({"cur", "best"}),
KEYS({"kills", "runs", "deaths", "loot", "bosses", "time"}),
KEYS({"v", "char", "lv", "xp", "pend", "cards", "evos", "jobs", "rerolls", "mats", "gear", "eq", "tree", "tv", "tp", "minor", "wm", "sk", "tw", "dex", "dexGot", "fac", "items", "fed", "day", "zones", "path", "picks", "slot", "larder", "pocket", "sat", "hyd", "cook", "dish", "folk", "met", "guest", "raid", "bar", "said", "listen", "grave", "goals", "report", "diff", "pass", "pal", "past", "pity", "hungry", "won", "ended", "coach", "intro", "heard", "deep", "away", "gid", "stats"}),
KEYS({"visits", "boss"}),
KEYS({"cleared"}),
KEYS({"v", "last", "slots", "meta"}),
KEYS({"v", "last", "slots", "meta", "broken"}),
KEYS({"head", "armor", "hands", "legs", "feet", "charm", "melee", "gun"}),
KEYS({"id", "slot", "base", "rar", "il", "plus", "aff"}),
KEYS({"parts"}),
KEYS({"i", "n", "a"}),
KEYS({"hp", "atk", "spd", "crit", "bag", "luck", "aspd", "cdmg", "armor", "stam", "streg", "search", "sxp", "leech", "hush", "sneak", "counter", "burn", "shock", "boom", "saver", "gun", "cdr", "reach", "fin", "hpPct", "ward", "cut", "charge", "focus", "back", "skl", "bladeD", "bluntD", "gunD"}),
KEYS({"dmg", "spd", "range"}),
KEYS({"id", "name", "v", "f", "k"}),
KEYS({"v"}),
KEYS({"id", "name", "a", "b", "up", "w"}),
KEYS({"dmg", "spd"}),
KEYS({"hardhat", "gasmask", "goggles", "beanie", "work", "leather", "tactical", "rubber", "cargo", "knee", "denim", "boots", "sneakers", "hiking", "soft", "scoot", "halfg", "tights", "aircush", "rescue", "latex", "resq", "duty", "weld", "iron", "chaps", "steelt"}),
KEYS({"z"}),
KEYS({"max", "rank", "cost", "open", "why"}),
KEYS({"lv", "xp", "need"}),
KEYS({"id", "t"}),
KEYS({"g"}),
KEYS({"evo", "other", "mate", "left"}),
KEYS({"evo"}),
KEYS({"card", "gr"}),
KEYS({"meds", "water"}),
KEYS({"scrap", "parts"}),
KEYS({"hpK", "dmgK", "bhp", "bdmg"}),
KEYS({"lv", "hpK", "dmgK", "dens", "bhp", "bdmg", "bxp"}),
KEYS({"o", "g"}),
KEYS({"how", "mats", "lost", "gear", "gearLost"}),
KEYS({"id", "star", "need"}),
KEYS({"cp", "b"}),
KEYS({"kills", "dmgTaken", "dmgDealt", "searched", "dodges", "perfect", "bandages", "skills", "xp", "levels", "idle", "by", "bossTime", "fullBag", "swaps", "bossMat", "bossMatGot", "contDay", "contNight", "gearDay", "gearNight", "opens", "rule", "ruleHit", "event"}),
KEYS({"x", "y", "vx", "vy", "dir", "ground", "hp", "stam", "combo", "atkT", "atkDur", "atkHit", "atkBuf", "comboT", "air", "atkLock", "turn", "rip", "block", "acc", "accT", "pass", "step", "ward", "calm", "chg", "runD", "jumpBuf", "coyote", "dodgeT", "dodgeCd", "inv", "hurt", "cds", "gunCd", "gunN", "guard", "counter", "stealth", "buffs", "bul", "bulStore", "fort", "wound", "finT", "echo", "dbl", "search", "use", "drop", "cast", "castKind", "flurry", "w", "h", "walkT"}),
KEYS({"id", "c", "r", "kind", "visited", "cleared", "hot", "t", "from", "waves"}),
KEYS({"a", "b", "hid"}),
KEYS({"x", "y", "w", "kind"}),
KEYS({"l", "o"}),
KEYS({"x", "kind", "dir", "to"}),
KEYS({"x", "kind"}),
KEYS({"boss"}),
KEYS({"elite"}),
KEYS({"id", "k", "x", "y", "w", "h", "hp", "used", "to", "dir"}),
KEYS({"hid"}),
KEYS({"n", "by", "on", "t", "pts"}),
KEYS({"t", "e", "x", "id"}),
KEYS({"id", "neu", "name", "kind", "dir", "n"}),
KEYS({"n"}),
KEYS({"x", "type"}),
KEYS({"n", "wave", "pts"}),
KEYS({"x", "y"}),
KEYS({"aware"}),
KEYS({"x", "up"}),
KEYS({"x", "y", "left"}),
KEYS({"x", "y", "k", "done", "prog", "id", "room"}),
KEYS({"id", "x", "y", "used"}),
KEYS({"k", "w", "h"}),
KEYS({"id", "k", "x", "y", "w", "h", "hp", "used"}),
KEYS({"x", "low", "done"}),
KEYS({"id", "star", "mat", "need", "n", "up", "done", "broken", "hits", "pts"}),
KEYS({"ev"}),
KEYS({"done"}),
KEYS({"n", "need"}),
KEYS({"g", "xp", "up", "reroll", "ammo"}),
KEYS({"x", "y", "dmg", "src", "id", "boss"}),
KEYS({"x", "y", "n"}),
KEYS({"x", "kind", "dir", "to", "secret"}),
KEYS({"x", "y", "r", "k"}),
KEYS({"text", "n", "warn"}),
KEYS({"poise", "src", "stun"}),
KEYS({"d"}),
KEYS({"x", "d"}),
KEYS({"min"}),
KEYS({"x", "y", "k"}),
KEYS({"x", "y", "text", "neu"}),
KEYS({"id", "type", "b", "boss", "elite", "x", "y", "vx", "vy", "dir", "w", "h", "ground", "dmg", "spd", "xp", "st", "t", "aware", "sus", "flash", "poise", "stagger", "burn", "burnD", "slow", "root", "charm", "climb", "walkT", "atkCd", "home", "phase"}),
KEYS({"x", "r"}),
KEYS({"gate"}),
KEYS({"k"}),
KEYS({"src"}),
KEYS({"x", "y", "r", "style"}),
KEYS({"x", "y", "x2", "y2"}),
KEYS({"src", "poise"}),
KEYS({"aspd"}),
KEYS({"t", "st", "id"}),
KEYS({"x", "y", "d"}),
KEYS({"kx", "poise", "src", "stun"}),
KEYS({"x", "y", "d", "c", "cut"}),
KEYS({"kx", "poise", "src"}),
KEYS({"e", "t"}),
KEYS({"x", "y", "r"}),
KEYS({"name", "title"}),
KEYS({"y"}),
KEYS({"x0", "x1", "e"}),
KEYS({"x", "y", "x2", "d"}),
KEYS({"x", "y", "d", "c", "back", "mv", "dur", "n", "fin", "wt"}),
KEYS({"kx", "ky", "poise", "src", "fin", "proc", "matP"}),
KEYS({"src", "kx", "poise"}),
KEYS({"x", "y", "d", "r"}),
KEYS({"x", "y", "vx", "vy", "life", "dmg", "own", "kind", "pierce", "hit", "r"}),
KEYS({"t", "x", "y", "d", "r", "dmg", "reach"}),
KEYS({"x", "y", "d", "c", "fast"}),
KEYS({"x", "y", "vx", "vy", "ty", "g", "life", "own", "kind", "dmg", "r"}),
KEYS({"x", "y", "n", "back"}),
KEYS({"src", "kx", "ky", "poise"}),
KEYS({"y", "t", "r", "dmg", "echo", "style", "o"}),
KEYS({"x"}),
KEYS({"x", "t", "dmg", "style"}),
KEYS({"x", "y", "r", "t", "dmg", "own", "fire", "soft", "color", "tick"}),
KEYS({"t", "l", "x"}),
KEYS({"x", "y", "l"}),
KEYS({"on"}),
KEYS({"n", "t", "g", "dmg", "cost", "calm"}),
KEYS({"x", "y", "vx", "vy", "ty", "g", "life", "dmg", "own", "kind", "boom", "hit", "r", "cost"}),
KEYS({"x", "y", "vx", "vy", "life", "dmg", "own", "kind", "gun", "kb", "poise", "pierce", "hit", "r", "cost", "crit", "gx"}),
KEYS({"x", "y", "vx", "vy", "life", "dmg", "own", "kind", "pierce", "hit", "r", "gx"}),
KEYS({"x", "y", "d", "look"}),
KEYS({"poise"}),
KEYS({"x", "y", "r", "t", "t0", "dmg", "own", "color", "tick", "src"}),
KEYS({"x", "y", "dmg", "crit", "fin", "src", "tox", "id", "boss", "open", "w"}),
KEYS({"id", "x", "y", "src"}),
KEYS({"id"}),
KEYS({"x", "y", "id"}),
KEYS({"x", "y", "t", "r", "dmg", "own"}),
KEYS({"kx", "ky", "poise"}),
KEYS({"x", "y", "type", "boss", "streak", "w", "h"}),
KEYS({"x", "y", "t", "r", "dmg", "fire"}),
KEYS({"x", "y", "t", "r", "dmg", "hurt", "gas"}),
KEYS({"x", "y", "r", "t", "dmg", "own", "color", "tick"}),
KEYS({"x", "y", "name", "part", "first", "dark"}),
KEYS({"lv"}),
KEYS({"x", "y", "vx", "vy", "kind", "id", "n", "t", "free"}),
KEYS({"x", "y", "vx", "vy", "kind", "g", "t"}),
KEYS({"x", "y", "rar"}),
KEYS({"out", "ids"}),
KEYS({"heal", "max", "desc"}),
KEYS({"k", "f", "left", "ok", "why"}),
KEYS({"k", "x", "y"}),
KEYS({"key", "t"}),
KEYS({"x", "y", "got", "dbl", "full", "k", "night"}),
KEYS({"f", "x", "y", "d"}),
KEYS({"src", "kx", "poise", "stun"}),
KEYS({"x", "y", "dmg", "src", "blk", "from"}),
KEYS({"x", "y", "big"}),
KEYS({"src", "fin", "kx", "ky", "poise"}),
KEYS({"e", "t", "x0", "hit"}),
KEYS({"x", "y", "d", "hp"}),
KEYS({"src", "fin", "crit", "ignore", "kx", "ky", "poise"}),
KEYS({"i", "n", "t", "done", "wait"}),
KEYS({"n", "need", "x", "y"}),
KEYS({"src", "tox"}),
KEYS({"m", "cd", "n"}),
KEYS({"x", "y", "vx", "vy", "g", "life", "dmg", "own", "kind", "r", "src"}),
KEYS({"x", "y", "d", "type"}),
KEYS({"text", "t", "name", "from", "show"}),
KEYS({"m", "id", "sig"}),
KEYS({"m", "x", "y"}),
KEYS({"k", "x", "n", "t", "t0", "r", "dmg", "by"}),
KEYS({"k", "d", "t", "w", "h", "v", "dmg", "by", "self"}),
KEYS({"length"}),
KEYS({"m", "x", "y", "d"}),
KEYS({"k", "x", "d", "v", "w", "h", "dmg", "by", "foe", "hit"}),
KEYS({"x", "y", "d", "len"}),
KEYS({"t", "x"}),
KEYS({"m", "id", "chain"}),
KEYS({"x", "y", "r", "foe"}),
KEYS({"id", "k", "x", "y", "w", "h", "hp", "used", "t", "by"}),
KEYS({"k", "x", "x0", "t", "t0", "r", "dur", "dmg", "by"}),
KEYS({"k", "x", "r", "wait", "v", "lo", "dmg", "by"}),
KEYS({"x", "y", "lo"}),
KEYS({"x", "y", "r", "t", "t0", "dmg", "own", "gas", "color", "tick", "src"}),
KEYS({"m", "id"}),
KEYS({"x", "y", "vx", "vy", "life", "dmg", "own", "kind", "r", "src", "by", "past"}),
KEYS({"x", "y", "r", "t", "dmg", "own", "fire", "color", "tick"}),
KEYS({"x", "y", "r", "fire"}),
KEYS({"x", "y", "color"}),
KEYS({"kx", "poise", "src", "crit", "gx"}),
KEYS({"x", "y", "r", "t", "dmg", "own", "color", "tick", "src"}),
KEYS({"x", "y", "r", "gas", "fire", "style"}),
KEYS({"x", "y", "vx", "vy", "life", "dmg", "own", "src", "kind", "hit", "pierce", "r"}),
KEYS({"g", "t"}),
KEYS({"c", "k"}),
KEYS({"g", "x", "y"}),
KEYS({"id", "n", "x", "y"}),
KEYS({"f", "t", "t0", "v", "W", "i", "n", "m", "cd"}),
KEYS({"f", "x", "y"}),
KEYS({"x", "y", "stick", "t", "t0", "r", "dmg", "own", "style"}),
KEYS({"spd", "aspd"}),
KEYS({"f", "x", "y", "x2", "y2"}),
KEYS({"id", "name"}),
KEYS({"id", "kind", "x", "y", "d", "r", "i"}),
KEYS({"id", "keen", "mark"}),
KEYS({"id", "kind", "x", "y", "d", "r", "i", "twin"}),
KEYS({"t", "f"}),
KEYS({"left", "dmg", "hit", "stun"}),
KEYS({"src", "stun"}),
KEYS({"x", "y", "r", "soft"}),
KEYS({"x", "y", "t", "arm", "dmg"}),
KEYS({"t", "st", "regen", "id", "k"}),
KEYS({"x", "y", "vx", "vy", "ty", "g", "life", "own", "kind", "dmg", "cr", "dur", "color", "r"}),
KEYS({"x", "y", "r", "t", "dmg", "bossK", "own", "color", "fire", "spread", "tick"}),
KEYS({"x", "y", "stick", "t", "r", "dmg", "own", "fuse"}),
KEYS({"n", "t", "dmg"}),
KEYS({"x", "y", "t", "cd", "dmg", "dir"}),
KEYS({"x", "y", "t", "r", "dmg", "own", "style"}),
KEYS({"n", "t", "dmg", "leech"}),
KEYS({"x", "y", "t", "r", "dmg", "own", "style", "stick"}),
KEYS({"log", "t", "lv", "streak", "boss", "firstBoss"}),
KEYS({"id", "star", "up", "ok", "n", "need", "broken", "got"}),
KEYS({"n", "win", "first", "say", "got"}),
KEYS({"id", "up", "fee"}),
KEYS({"safe", "zone", "t", "first", "bag", "free", "gear", "worn", "order"})
}
_M.wpick = function(R, table_)
local s, r
s = 0
do
local _t1 = Object_keys(table_)
for _t2 = 0, _t1.n - 1 do
local k = _t1[_t2]
do
s = (s + table_[k])
end
end
end
r = (R() * s)
do
local _t3 = Object_keys(table_)
for _t4 = 0, _t3.n - 1 do
local k = _t3[_t4]
do
r = (r - table_[k])
if LE(r, 0) then
do
return k
end
end
end
end
end
do
return Object_keys(table_)[0]
end
end
_M.rollAff = function(a, il, R, k)
local v
v = ((OR(k, 1) * (a.lo + ((a.hi - a.lo) * R()))) * (1 + (T(a.pct) and 0 or (0.08 * (il - 1)))))
do
return OBJ({id = a.id, v = (T(a.pct) and (Mround((v * 100)) / 100) or Mround(v))}, _K[1])
end
end
do
local _t5
if ((TYPEOF(G_module) ~= "undefined") and T(G_module.exports)) then
_t5 = G_require("./data.js")
else
_t5 = root.GD
end
_M.D = _t5
end
_M.E = OBJ({}, nil)
_M.C = _M.D.RULES
_M.clamp = function(v, a, b)
local _t7
if LT(v, a) then
_t7 = a
else
local _t6
if LT(b, v) then
_t6 = b
else
_t6 = v
end
_t7 = _t6
end
return _t7
end
_M.sign = function(v)
return (LT(v, 0) and (-1) or 1)
end
_M.E.rng = function(seed)
local a
a = SHR(seed, 0)
do
return function()
local t
a = I0(a)
a = I0((a + 1831565813))
t = Mimul(BXOR(a, SHR(a, 15)), BOR(1, a))
t = BXOR((t + Mimul(BXOR(t, SHR(t, 7)), BOR(61, t))), t)
do
return (SHR(BXOR(t, SHR(t, 14)), 0) / 4294967296)
end
end
end
end
_M.E.noEq = function()
local o
o = OBJ({}, nil)
do
local _t8 = Object_keys(_M.D.SLOT)
for _t9 = 0, _t8.n - 1 do
local k = _t8[_t9]
do
o[k] = nil
end
end
end
do
return o
end
end
_M.E.newProfile = function(char)
local p, g, S_
p = OBJ({v = 1, char = char, lv = 1, xp = 0, pend = 0, cards = OBJ({}, nil), evos = ARR({}, 0), jobs = ARR({}, 0), rerolls = 2, mats = OBJ({scrap = 4, cloth = 4, parts = 0, chem = 1, food = 3, water = 3, meds = 0, ammo = 0}, _K[2]), gear = ARR({}, 0), eq = _M.E.noEq(), tree = OBJ({}, nil), tv = 2, tp = 0, minor = nil, wm = OBJ({blade = 0, blunt = 0, gun = 0}, _K[3]), sk = OBJ({}, nil), tw = OBJ({}, nil), dex = OBJ({foe = OBJ({}, nil), boss = OBJ({}, nil), arm = OBJ({}, nil), wear = OBJ({}, nil), uniq = OBJ({}, nil), secret = OBJ({}, nil)}, _K[4]), dexGot = ARR({}, 0), fac = OBJ({bench = 0, bed = 0, farm = 0, rain = 0, clinic = 0, radio = 0, kitchen = 0, door = 0}, _K[5]), items = OBJ({bandage = 2, molotov = 1, meal = 0}, _K[6]), fed = false, day = 1, zones = OBJ({}, nil), path = ARR({}, 0), picks = OBJ({}, nil), slot = OBJ({}, nil), larder = ARR({[0] = OBJ({k = "ramen", d = 0}, _K[7]), (OBJ({k = "choco", d = 0}, _K[7]))}, 2), pocket = ARR({[0] = 0, 0, 0, 0, 0, (0)}, 6), sat = 80, hyd = 80, cook = OBJ({}, nil), dish = "", folk = ARR({}, 0), met = OBJ({}, nil), guest = "", raid = OBJ({d = 3, n = 0}, _K[8]), bar = 0, said = "", listen = 0, grave = 0, goals = 0, report = 0, diff = 1, pass = OBJ({}, nil), pal = "", past = ARR({}, 0), pity = 0, hungry = false, won = false, ended = false, coach = OBJ({}, nil), intro = false, heard = OBJ({}, nil), deep = OBJ({cur = 1, best = 0}, _K[9]), away = nil, gid = 1, stats = OBJ({kills = 0, runs = 0, deaths = 0, loot = 0, bosses = 0, time = 0}, _K[10])}, _K[11])
do
local _t10, _t11 = ITER(_M.D.ZONES), 0
while _t11 < _t10.n do
local z
z = _t10[_t11]
_t11 = _t11 + 1
do
p.zones[z.id] = OBJ({visits = 0, boss = false}, _K[12])
end
end
end
g = _M.E.makeGear(p, Mrandom, "melee", _M.D.CHARS[char].weapon, 0, 1)
push(p.gear, g)
p.eq.melee = g.id
do
local _t12, _t13 = ITER(_M.D.CHARS[char].kit), 0
while _t13 < _t12.n do
local k
k = _t12[_t13]
_t13 = _t13 + 1
do
local sl, q
sl = find(Object_keys(_M.E.SLOTS), function(x)
return _M.D[_M.E.SLOTS[x]][k]
end)
q = _M.E.makeGear(p, Mrandom, sl, k, 0, 1)
push(p.gear, q)
p.eq[sl] = q.id
end
end
end
S_ = _M.D.CHARS[char].start
if T(S_) then
local q
q = _M.E.makeGear(p, Mrandom, "gun", S_.gun, 0, 1)
push(p.gear, q)
p.eq.gun = q.id
p.mats.ammo = S_.ammo
end
do
local _t14, _t15 = ITER(p.gear), 0
while _t15 < _t14.n do
local q
q = _t14[_t15]
_t15 = _t15 + 1
do
_M.E.dexGear(p, q)
end
end
end
do
return p
end
end
_M.E.migrate = function(p)
local d, oldWay, fill_, eq, old
if (((((not T(p)) or (TYPEOF(p) ~= "object")) or (not T(_M.D.CHARS[p.char]))) or (not Array_isArray(p.gear))) or (not T(p.eq))) then
do
return nil
end
end
d = _M.E.newProfile(p.char)
oldWay = (not T(p.path))
if (((not T(p.coach)) and T(p.stats)) and LE(3, p.stats.runs)) then
p.coach = OBJ({}, nil)
do
local _t16, _t17 = ITER(_M.D.COACH), 0
while _t17 < _t16.n do
local c
c = _t16[_t17]
_t17 = _t17 + 1
do
p.coach[c.id] = 1
end
end
end
end
if ((not T(p.heard)) or (TYPEOF(p.heard) ~= "object")) then
p.heard = OBJ({}, nil)
p.intro = true
do
local _t18, _t19 = ITER(_M.D.ZONES), 0
while _t19 < _t18.n do
local z
z = _t18[_t19]
_t19 = _t19 + 1
do
if ((T(p.zones) and T(p.zones[z.id])) and T(p.zones[z.id].boss)) then
p.heard[z.id] = 1
end
end
end
end
end
fill_ = function(o, q)
do
local _t20 = Object_keys(q)
for _t21 = 0, _t20.n - 1 do
local k = _t20[_t21]
do
if (o[k] == nil) then
o[k] = q[k]
else
if ((((T(q[k]) and (TYPEOF(q[k]) == "object")) and (not Array_isArray(q[k]))) and T(o[k])) and (TYPEOF(o[k]) == "object")) then
fill_(o[k], q[k])
end
end
end
end
end
end
eq = d.eq
old = (p.tv ~= 2)
d.eq = _M.E.noEq()
if old then
do
local _t22, _t23 = ITER(ARR({[0] = "wm", "sk", "tw", "dex", "dexGot", "tp", ("minor")}, 7)), 0
while _t23 < _t22.n do
local k
k = _t22[_t23]
_t23 = _t23 + 1
do
p[k] = nil
end
end
end
end
d.dex = _M.E.newDex()
fill_(p, d)
if old then
_M.E.upgrade2(p)
end
if LT(0, p.items.meal) then
p.items.meal = 0
p.mats.food = (p.mats.food + 4)
p.mats.water = (p.mats.water + 4)
end
if oldWay then
local has_, go_, m, h
has_ = function(k)
return p.zones[k].boss
end
go_ = function(k)
return push(p.path, k)
end
forEach(_M.D.ZONES, function(z, i)
if T(has_(z.id)) then
p.slot[z.id] = i
end
end)
if T(has_("alley")) then
go_("alley")
end
m = (T(has_("metro")) and "metro" or (T(has_("mart")) and "mart" or nil))
h = (T(has_("police")) and "police" or (T(has_("hospital")) and "hospital" or nil))
if T(m) then
go_("bus")
go_(m)
end
if T(h) then
go_("bridge")
go_(h)
end
if T(p.won) then
go_("van")
go_("tower")
end
do
local _t24, _t25 = ITER(p.path), 0
while _t25 < _t24.n do
local k
k = _t24[_t25]
_t25 = _t25 + 1
do
if T(_M.D.WAY[k].sp) then
p.picks[k] = (-1)
end
end
end
end
do
local _t26, _t27 = ITER(_M.D.CHARS[p.char].kit), 0
while _t27 < _t26.n do
local k
k = _t26[_t27]
_t27 = _t27 + 1
do
local sl, q
sl = find(Object_keys(_M.E.SLOTS), function(x)
return _M.D[_M.E.SLOTS[x]][k]
end)
q = _M.E.makeGear(p, Mrandom, sl, k, 1, _M.E.lootLv(p))
push(p.gear, q)
if (not T(_M.E.gearOf(p, sl))) then
p.eq[sl] = q.id
end
end
end
end
end
if (not T(_M.E.gearOf(p, "melee"))) then
local g
g = find(p.gear, function(x)
return (x.slot == "melee")
end)
if (not T(g)) then
g = find(d.gear, function(x)
return (x.id == eq.melee)
end)
do
local _t28 = p.gid
p.gid = _t28 + 1
g.id = _t28
end
push(p.gear, g)
end
p.eq.melee = g.id
end
do
local _t29, _t30 = ITER(p.gear), 0
while _t30 < _t29.n do
local g
g = _t29[_t30]
_t30 = _t30 + 1
do
if (LE(4, g.rar) and (not T(_M.D.UNIQUES[g.u]))) then
g.u = _M.E.uniqueFor(g)
end
end
end
end
p.fed = false
do
return p
end
end
_M.E.KEY1 = "nostock_v1"
_M.E.KEY2 = "nostock_v2"
_M.E.loadStore = function(get_)
local read, parse, mig, S_, raw, o, ok
read = function(k)
do
local _t31, _t32, _t33 = pcall(function()
do
return RET, OR(get_(k), nil)
end
end)
if _t31 and _t32 == RET then return _t33 end
if not _t31 then
local e = _t32
do
return nil
end
end
end
end
parse = function(t)
do
local _t34, _t35, _t36 = pcall(function()
do
local _t37
if T(t) then
_t37 = JSON_parse(t)
else
_t37 = nil
end
return RET, _t37
end
end)
if _t34 and _t35 == RET then return _t36 end
if not _t34 then
local e = _t35
do
return nil
end
end
end
end
mig = function(q)
do
local _t38, _t39, _t40 = pcall(function()
do
return RET, _M.E.migrate(q)
end
end)
if _t38 and _t39 == RET then return _t40 end
if not _t38 then
local e = _t39
do
return nil
end
end
end
end
S_ = OBJ({v = 2, last = nil, slots = OBJ({}, nil), meta = OBJ({cleared = OBJ({}, nil)}, _K[13])}, _K[14])
raw = read(_M.E.KEY2)
o = parse(raw)
ok = (not (not (((T(o) and (TYPEOF(o) == "object")) and T(o.slots)) and (TYPEOF(o.slots) == "object"))))
S_.from = (ok and 2 or 0)
if ok then
if ((T(o.meta) and T(o.meta.cleared)) and (TYPEOF(o.meta.cleared) == "object")) then
S_.meta = o.meta
end
if T(o.broken) then
S_.broken = o.broken
end
do
local _t41 = Object_keys(_M.D.CHARS)
for _t42 = 0, _t41.n - 1 do
local c = _t41[_t42]
repeat
do
local q, t, p
q = o.slots[c]
if (not T(q)) then
do break end
end
t = JSON_stringify(q)
do
local _t43
if (q.char == c) then
_t43 = mig(q)
else
_t43 = nil
end
p = _t43
end
if T(p) then
S_.slots[c] = p
else
do
local _t44 = S_.broken
if not T(_t44) then
_t44 = OBJ({}, nil)
end
S_.broken = _t44
local _t45 = S_.broken
_t45[c] = t
end
end
end
until true
end
end
if T(S_.slots[o.last]) then
S_.last = o.last
end
else
local p
if T(raw) then
S_.bad = raw
end
p = mig(parse(read(_M.E.KEY1)))
if T(p) then
S_.slots[p.char] = p
S_.last = p.char
S_.from = 1
end
end
do
local _t46 = Object_keys(S_.slots)
for _t47 = 0, _t46.n - 1 do
local c = _t46[_t47]
do
if (T(S_.slots[c].won) and (not T(S_.meta.cleared[c]))) then
S_.meta.cleared[c] = (_M.E.clearedN(S_) + 1)
end
end
end
end
if (not T(S_.last)) then
S_.last = OR(Object_keys(S_.slots)[0], nil)
end
do
return S_
end
end
_M.E.clearedN = function(S_)
return LEN(Object_keys(S_.meta.cleared))
end
_M.E.dumpStore = function(S_)
return JSON_stringify(OBJ({v = 2, last = S_.last, slots = S_.slots, meta = S_.meta, broken = S_.broken}, _K[15]))
end
_M.E.startSlot = function(S_, c)
local p
p = _M.E.newProfile(c)
if some(Object_keys(S_.meta.cleared), function(k)
return (k ~= c)
end) then
p.rerolls = (p.rerolls + 2)
end
S_.slots[c] = p
S_.last = c
do
return p
end
end
_M.E.SLOTS = OBJ({head = "HEAD", armor = "ARMOR", hands = "HANDS", legs = "LEGS", feet = "FEET", charm = "CHARM", melee = "MELEE", gun = "GUN"}, _K[16])
_M.E.small = function(slot)
return ((((slot == "head") or (slot == "hands")) or (slot == "legs")) or (slot == "feet"))
end
_M.E.rollSlot = function(R, noGun)
local w_
w_ = OBJ({}, nil)
do
local _t48 = Object_keys(_M.D.SLOT)
for _t49 = 0, _t48.n - 1 do
local k = _t48[_t49]
do
w_[k] = (_M.D.SLOT[k].w * (((k == "gun") and T(noGun)) and 1.6 or 1))
end
end
end
do
return _M.wpick(R, w_)
end
end
_M.E.gearSt = function(g)
local m, st, o
m = _M.E.gearPower(g)
st = _M.D[_M.E.SLOTS[g.slot]][g.base].st
o = OBJ({}, nil)
do
local _t50 = Object_keys(st)
for _t51 = 0, _t50.n - 1 do
local k = _t50[_t51]
do
o[k] = ((k == "hp") and Mround((st[k] * m)) or (((k == "bag") or (k == "stam")) and Mround((st[k] * Msqrt(m))) or (st[k] * Msqrt(m))))
end
end
end
do
return o
end
end
_M.E.makeGear = function(p, R, slot, base, rar, il)
local table_, g, pool
table_ = _M.D[_M.E.SLOTS[slot]]
if (not T(base)) then
local mine, ks
mine = filter(Object_keys(table_), function(k)
return (table_[k].who == p.char)
end)
do
local _t52
if (TN(LEN(mine)) and LT(R(), 0.5)) then
_t52 = mine
else
_t52 = filter(Object_keys(table_), function(k)
return (not T(table_[k].who))
end)
end
ks = _t52
end
if (slot == "gun") then
local l
l = filter(ks, function(k)
return LE(_M.D.GUN[k].lv, (il + 1))
end)
if TN(LEN(l)) then
local hi
hi = filter(l, function(k)
return LE((il - 6), _M.D.GUN[k].lv)
end)
do
local _t53
if (LT(R(), 0.6) and TN(LEN(hi))) then
_t53 = hi[I0((R() * LEN(hi)))]
else
_t53 = l[I0((R() * LEN(l)))]
end
base = _t53
end
end
else
base = ks[I0((R() * LEN(ks)))]
end
if (((slot == "melee") and (_M.D.CLS[base] ~= _M.D.CHARS[p.char].spec)) and LT(R(), 0.5)) then
local l
l = filter(ks, function(k)
return (_M.D.CLS[k] == _M.D.CHARS[p.char].spec)
end)
if TN(LEN(l)) then
base = l[I0((R() * LEN(l)))]
end
end
end
do
local _t54 = p.gid
p.gid = _t54 + 1
g = OBJ({id = _t54, slot = slot, base = base, rar = rar, il = Mmax(1, Mround(il)), plus = 0, aff = ARR({}, 0)}, _K[17])
end
pool = slice(_M.D.AFFIX)
do
local i
i = 0
while true do
if not LT(i, (T(_M.E.small(slot)) and Mceil((_M.D.RARITY[rar].aff / 2)) or _M.D.RARITY[rar].aff)) then break end
do
local a
a = splice(pool, I0((R() * LEN(pool))), 1)[0]
push(g.aff, _M.rollAff(a, g.il, R, (T(_M.E.small(slot)) and 0.6 or 1)))
end
i = i + 1
end
end
if LE(4, rar) then
g.u = _M.E.uniqueFor(g, R)
end
do
return g
end
end
_M.E.uniqueFor = function(g, R)
local l
l = filter(Object_keys(_M.D.UNIQUES), function(k)
return (_M.D.UNIQUES[k].slot == g.slot)
end)
do
return l[(T(R) and I0((R() * LEN(l))) or MOD(Mabs(I0(g.id)), LEN(l)))]
end
end
_M.E.uniqOf = function(p, slot)
local g
g = _M.E.gearOf(p, slot)
do
local _t55 = g
if T(_t55) then
_t55 = g.u
end
return OR(_t55, nil)
end
end
_M.E.modCost = function(g)
local _t57 = (3 + (g.rar * 2))
local _t56
if T(g.mod) then
_t56 = g.mod.n
else
_t56 = 0
end
return OBJ({parts = (_t57 + (_t56 * 2))}, _K[18])
end
_M.E.modCan = function(p, g, i)
return ((LE(1, p.fac.bench) and (not (not T(g.aff[i])))) and (not (T(g.mod) and ((g.mod.i ~= i) or T(g.mod.a)))))
end
_M.E.modRoll = function(p, g, i, R)
local has_, pool, a
if ((not T(_M.E.modCan(p, g, i))) or (not T(_M.E.canPay(p, _M.E.modCost(g))))) then
do
return nil
end
end
do
local _t58 = R
if not T(_t58) then
_t58 = Mrandom
end
R = _t58
end
_M.E.pay(p, _M.E.modCost(g))
has_ = NewSet(map(g.aff, function(a)
return a.id
end))
pool = filter(_M.D.AFFIX, function(a)
return ((not has(has_, a.id)) or (a.id == g.aff[i].id))
end)
a = _M.rollAff(pool[I0((R() * LEN(pool)))], g.il, R, (T(_M.E.small(g.slot)) and 0.6 or 1))
do
local _t60 = i
local _t59
if T(g.mod) then
_t59 = g.mod.n
else
_t59 = 0
end
g.mod = OBJ({i = _t60, n = (_t59 + 1), a = a}, _K[19])
end
do
return a
end
end
_M.E.modPick = function(g, yes)
if ((not T(g.mod)) or (not T(g.mod.a))) then
do
return false
end
end
if T(yes) then
g.aff[g.mod.i] = g.mod.a
end
g.mod.a = nil
do
return true
end
end
_M.E.deepMods = function(n)
local ks, k, out
ks = Object_keys(_M.D.DEEP_MODS)
k = Mfloor((n / 2))
out = ARR({}, 0)
do
local j
j = Mmax(0, (k - 3))
while true do
if not LT(j, k) then break end
do
push(out, ks[MOD(j, LEN(ks))])
end
j = j + 1
end
end
do
return out
end
end
_M.E.deepZones = function(p, n)
local R, a, o
R = _M.E.rng((((n * 977) + (p.stats.runs * 31)) + 7))
a = filter(map(_M.D.ZONES, function(_, i)
return i
end), function(i)
local _t62 = LE(i, _M.D.TOWER)
if not _t62 then
local _t61 = p.done2
if T(_t61) then
_t61 = (_M.D.ZONES[i].id ~= "span")
end
_t62 = _t61
end
return _t62
end)
o = ARR({}, 0)
while true do
if not (LEN(o) < 2) then break end
do
push(o, splice(a, I0((R() * LEN(a))), 1)[0])
end
end
do
return o
end
end
_M.E.rollRarity = function(R, luck, tier)
local l, r
l = ((1 + luck) + (tier * 0.7))
r = R()
if LT(r, ((0.006 * l) * l)) then
do
return 4
end
end
if LT(r, ((0.03 * l) * l)) then
do
return 3
end
end
if LT(r, (0.14 * l)) then
do
return 2
end
end
if LT(r, (0.46 * l)) then
do
return 1
end
end
do
return 0
end
end
_M.E.gearPower = function(g)
local m
m = ((_M.D.RARITY[g.rar].mul * (1 + (0.13 * (g.il - 1)))) * (1 + (0.08 * g.plus)))
do
return m
end
end
_M.E.gearScore = function(g)
local s
s = (_M.E.gearPower(g) * 100)
if (g.slot == "melee") then
local b
b = _M.D.MELEE[g.base]
s = (s * ((b.dmg * b.spd) / 14))
end
if (g.slot == "gun") then
local b
b = _M.D.GUN[g.base]
s = (s * ((_M.D.gunHit(b) * 0.8) / (40 * Msqrt((Mmax(0.1, b.cd) / 0.42)))))
end
do
return Mround((s + (LEN(g.aff) * 12)))
end
end
_M.E.gearOf = function(p, slot)
return OR(find(p.gear, function(g)
return (g.id == p.eq[slot])
end), nil)
end
_M.E.xpNeed = function(lv)
return Mround((((26 + (lv * 17)) + (Mpow(lv, 1.75) * 3)) * (LT(lv, 3) and (1 + ((lv - 1) * 0.5)) or (LT(lv, 5) and 2.15 or 2.6))))
end
_M.E.setN = function(p)
local n
n = 0
do
local _t63 = Object_keys(p.eq)
for _t64 = 0, _t63.n - 1 do
local k = _t63[_t64]
do
local g
g = _M.E.gearOf(p, k)
if (T(g) and (_M.D[_M.E.SLOTS[k]][g.base].who == p.char)) then
n = n + 1
end
end
end
end
do
return n
end
end
_M.E.stats = function(p)
local b, s, add_
b = _M.D.CHARS[p.char].base
s = OBJ({hp = (b.hp + ((p.lv - 1) * 6)), atk = (b.atk + ((p.lv - 1) * 0.05)), spd = b.spd, crit = b.crit, bag = b.bag, luck = b.luck, aspd = 1, cdmg = 0.6, armor = 0, stam = 100, streg = 1, search = 1, sxp = 1, leech = 0, hush = 0, sneak = 0, counter = 0.3, burn = 0, shock = 0, boom = 0, saver = 0, gun = 1, cdr = 0, reach = 1, fin = 1, hpPct = 0, ward = 0, cut = 0, charge = 0, focus = 0, back = 0, skl = 0, bladeD = 0, bluntD = 0, gunD = 0}, _K[20])
add_ = function(st, n)
do
local _t65 = Object_keys(st)
for _t66 = 0, _t65.n - 1 do
local k = _t65[_t66]
do
s[k] = (OR(s[k], 0) + (st[k] * n))
end
end
end
end
do
local _t67 = Object_keys(p.cards)
for _t68 = 0, _t67.n - 1 do
local c = _t67[_t68]
do
add_(_M.D.CARDS[c].st, _M.E.cardN(p, c))
end
end
end
do
local _t69, _t70 = ITER(p.jobs), 0
while _t70 < _t69.n do
local j
j = _t69[_t70]
_t70 = _t70 + 1
do
add_(_M.D.JOBS[j].st, 1)
end
end
end
do
local _t71 = Object_keys(p.tree)
for _t72 = 0, _t71.n - 1 do
local id = _t71[_t72]
do
if (T(_M.D.NODE[id]) and T(_M.D.NODE[id].st)) then
add_(_M.D.NODE[id].st, p.tree[id])
end
end
end
end
do
local _t73, _t74 = ITER(p.dexGot), 0
while _t74 < _t73.n do
local i
i = _t73[_t74]
_t74 = _t74 + 1
do
if (T(_M.D.DEXREW[i]) and T(_M.D.DEXREW[i].st)) then
add_(_M.D.DEXREW[i].st, 1)
end
end
end
end
do
local _t75 = Object_keys(p.eq)
for _t76 = 0, _t75.n - 1 do
local slot = _t75[_t76]
repeat
do
local g, m
g = _M.E.gearOf(p, slot)
if (not T(g)) then
do break end
end
m = _M.E.gearPower(g)
if (slot == "armor") then
local a
a = _M.D.ARMOR[g.base]
s.hp = (s.hp + Mround((a.hp * m)))
s.armor = (s.armor + (a.armor * Mmin(2, Msqrt(m))))
end
if ((slot == "charm") or T(_M.E.small(slot))) then
add_(_M.E.gearSt(g), 1)
end
do
local _t77, _t78 = ITER(g.aff), 0
while _t78 < _t77.n do
local a
a = _t77[_t78]
_t78 = _t78 + 1
do
s[a.id] = (s[a.id] + a.v)
end
end
end
if T(g.fit) then
do
local _t79, _t80 = ITER(g.fit), 0
while _t80 < _t79.n do
local k
k = _t79[_t80]
_t80 = _t80 + 1
do
if T(k) then
add_(_M.D.PART[k].st, 1)
end
end
end
end
end
if ((slot == "melee") and T(_M.D.MELEE[g.base].crit)) then
s.crit = (s.crit + _M.D.MELEE[g.base].crit)
end
end
until true
end
end
do
local _t81 = Object_keys(p.picks)
for _t82 = 0, _t81.n - 1 do
local id = _t81[_t82]
do
if LE(0, p.picks[id]) then
local o
o = _M.E.spotOf(p, id, p.picks[id])
if (T(o) and T(o.st)) then
add_(o.st, 1)
end
end
end
end
end
_M.E.campSt(p, add_)
do
local n, S_
n = _M.E.setN(p)
S_ = _M.D.SET[p.char]
if LE(3, n) then
add_(S_.two, 1)
end
if LE(6, n) then
add_(S_.all, 1)
end
end
do
local w_
w_ = _M.E.gearOf(p, "melee")
if ((T(w_) and (_M.D.CLS[w_.base] == "blade")) and LE(6, _M.E.msLv(p, "blade"))) then
s.crit = (s.crit + 0.08)
s.cdmg = (s.cdmg + 0.25)
end
end
s.hp = (s.hp + (ARR({[0] = 0, 12, 26, (45)}, 4))[p.fac.bed])
s.luck = (s.luck + (ARR({[0] = 0, 0.08, 0.16, (0.26)}, 4))[p.fac.radio])
s.hp = Mround(((s.hp * (1 + s.hpPct)) * _M.E.satMul(p)[0]))
s.atk = (s.atk * _M.E.satMul(p)[1])
s.armor = Mmin(0.6, s.armor)
s.cdr = Mmin(0.5, s.cdr)
s.hush = Mmin(0.75, s.hush)
s.crit = Mmin(0.85, s.crit)
do
return s
end
end
_M.E.withGear = function(p, g)
local q
q = Object_assign(OBJ({}, nil), p)
do
local _t84 = OBJ({}, nil)
local _t85 = p.eq
local _t83 = OBJ({}, nil)
_t83[g.slot] = g.id
q.eq = Object_assign(_t84, _t85, _t83)
end
do
local _t86
if includes(p.gear, g) then
_t86 = p.gear
else
_t86 = concat(p.gear, g)
end
q.gear = _t86
end
do
return q
end
end
_M.E.cardN = function(p, c)
local _t88 = OR(p.cards[c], 0)
local _t87 = p.cg
if T(_t87) then
_t87 = p.cg[c]
end
return (_t88 + OR(_t87, 0))
end
_M.E.withCard = function(p, c, evo, gr)
local q
q = Object_assign(OBJ({}, nil), p)
if T(evo) then
q.evos = concat(p.evos, evo)
else
do
local _t90 = OBJ({}, nil)
local _t91 = p.cards
local _t89 = OBJ({}, nil)
_t89[c] = (OR(p.cards[c], 0) + 1)
q.cards = Object_assign(_t90, _t91, _t89)
end
do
local _t95 = OBJ({}, nil)
local _t92 = p.cg
if not T(_t92) then
_t92 = OBJ({}, nil)
end
local _t96 = _t92
local _t93 = OBJ({}, nil)
local _t94 = p.cg
if T(_t94) then
_t94 = p.cg[c]
end
_t93[c] = (OR(_t94, 0) + _M.D.GRADE[OR(gr, 0)].b)
q.cg = Object_assign(_t95, _t96, _t93)
end
end
do
return q
end
end
_M.E.rollGrade = function(p, R)
local s, up, w_, r
s = _M.E.stats(p)
up = ((1 + (p.lv * 0.035)) + (s.luck * 0.8))
w_ = map(_M.D.GRADE, function(g, i)
return (g.w * (T(i) and Mpow(up, ((i * 0.6) + 0.4)) or 1))
end)
r = (R() * reduce(w_, function(a, b)
return (a + b)
end, 0))
do
local i
i = 0
while true do
if not LT(i, LEN(w_)) then break end
do
r = (r - w_[i])
if LE(r, 0) then
do
return i
end
end
end
i = i + 1
end
end
do
return 0
end
end
_M.E.sheet = function(p)
local s, w_, gn, b, o, add_
s = _M.E.stats(p)
w_ = _M.E.gearOf(p, "melee")
gn = _M.E.gearOf(p, "gun")
do
local _t97
if T(w_) then
_t97 = _M.D.MELEE[w_.base]
else
_t97 = OBJ({dmg = 0, spd = 1, range = 0}, _K[21])
end
b = _t97
end
o = ARR({}, 0)
add_ = function(id, name, v, f, k)
return push(o, OBJ({id = id, name = name, v = v, f = OR(f, "p"), k = OR(k, 1)}, _K[22]))
end
add_("dmg", "근접 피해", (T(w_) and ((((b.dmg * 1.2) * _M.E.gearPower(w_)) * s.atk) * _M.E.armMul(p, s, w_)) or 0), "n", 9)
add_("spd1", "공격 속도", (b.spd * s.aspd), "x", 8)
if T(gn) then
local q
q = _M.D.GUN[gn.base]
add_("gun", "총 피해", ((((_M.D.gunHit(q) * _M.E.gearPower(gn)) * s.atk) * s.gun) * _M.E.armMul(p, s, gn)), "n", 5)
add_("gspd", "총 연사", ((1 + ((s.aspd - 1) * 0.6)) / q.cd), "x", 4)
end
add_("hp", "체력", s.hp, "n", 9)
add_("armor", "피해 감소", s.armor, "p", 8)
add_("crit", "치명타", s.crit, "p", 7)
add_("cdmg", "치명 피해", s.cdmg, "p", 5)
add_("cdr", "재사용 감소", s.cdr, "p", 6)
add_("skl", "스킬 피해", (1 + s.skl), "p", 5)
add_("leech", "처치 회복", s.leech, "n", 4)
add_("burn", "발화", s.burn, "p", 5)
add_("shock", "감전", s.shock, "p", 5)
add_("boom", "시체 폭발", s.boom, "p", 5)
add_("spd", "이동 속도", s.spd, "p", 4)
add_("reach", "사거리", (b.range * s.reach), "n", 3)
add_("stam", "기력", s.stam, "n", 2)
add_("streg", "기력 회복", s.streg, "p", 2)
add_("luck", "행운", s.luck, "p", 3)
add_("bag", "가방", s.bag, "n", 3)
add_("search", "수색 속도", s.search, "p", 2)
add_("hush", "소음 감소", s.hush, "p", 1)
add_("counter", "회피 뒤 첫 타", s.counter, "p", 3)
add_("fin", "마무리 피해", s.fin, "p", 4)
do
return o
end
end
_M.E.fmt = function(r, v)
return ((r.f == "n") and S(Mround(v)) or ((r.f == "x") and toFixed(v, 2) or (S(Mround((v * 100))) .. "%")))
end
_M.E.diff = function(p, q)
local A, B, o
A = _M.E.sheet(p)
B = _M.E.sheet(q)
o = ARR({}, 0)
do
local _t98, _t99 = ITER(B), 0
while _t99 < _t98.n do
local b
b = _t98[_t99]
_t99 = _t99 + 1
do
local a, x, y
do
local _t100 = find(A, function(x)
return (x.id == b.id)
end)
if not T(_t100) then
_t100 = Object_assign(OBJ({}, nil), b, OBJ({v = 0}, _K[23]))
end
a = _t100
end
x = _M.E.fmt(b, a.v)
y = _M.E.fmt(b, b.v)
if (x ~= y) then
push(o, OBJ({id = b.id, name = b.name, a = x, b = y, up = LT(a.v, b.v), w = (b.k * Mmin(1, ((Mabs((b.v - a.v)) / Mmax(0.12, Mabs(a.v))) + 0.15)))}, _K[24]))
end
end
end
end
do
local _t101, _t102 = ITER(A), 0
while _t102 < _t101.n do
local a
a = _t101[_t102]
_t102 = _t102 + 1
do
if (not some(B, function(x)
return (x.id == a.id)
end)) then
push(o, OBJ({id = a.id, name = a.name, a = _M.E.fmt(a, a.v), b = "없음", up = false, w = a.k}, _K[24]))
end
end
end
end
do
return sort(o, function(x, y)
return (y.w - x.w)
end)
end
end
_M.E.power = function(p)
local s, w_, gn, b, has_, gk, off, ehp, m
s = _M.E.stats(p)
w_ = _M.E.gearOf(p, "melee")
gn = _M.E.gearOf(p, "gun")
do
local _t103
if T(w_) then
_t103 = _M.D.MELEE[w_.base]
else
_t103 = OBJ({dmg = 1, spd = 1}, _K[25])
end
b = _t103
end
has_ = function(k)
return some(Object_values(p.eq), function(id)
local _t105 = id
if T(_t105) then
local _t104 = find(p.gear, function(g)
return (g.id == id)
end)
if not T(_t104) then
_t104 = OBJ({}, nil)
end
_t105 = (_t104.base == k)
end
return _t105
end)
end
gk = ((_M.D.CHARS[p.char].spec == "gun") and 2.2 or 1)
off = ((((((T(w_) and ((b.dmg * _M.E.gearPower(w_)) * _M.E.armMul(p, s, w_)) or 1) * s.atk) * b.spd) * s.aspd) * (1 + (s.crit * s.cdmg))) * (((1 + (0.55 * s.burn)) + (0.35 * s.shock)) + (0.12 * s.boom)))
off = (off * (0.68 + ((0.32 * (1 + s.skl)) / (1 - Mmin(0.5, s.cdr)))))
if T(gn) then
local q
q = _M.D.GUN[gn.base]
off = (off + (((((((((((0.18 * gk) * q.dmg) * Mmin(3, q.pellets)) * OR(q.burst, 1)) * (T(q.boom) and 1.4 or 1)) * _M.E.gearPower(gn)) * _M.E.armMul(p, s, gn)) * s.atk) * s.gun) / Mmax(0.08, q.cd)) * 0.6))
end
ehp = ((s.hp / (1 - s.armor)) * (1 + (0.012 * s.leech)))
m = ((((((1 + (0.12 * (s.spd - 1))) + (0.04 * s.luck)) + (0.0012 * s.bag)) + (0.0004 * s.stam)) + (0.02 * s.streg)) + (0.03 * s.hush))
do
local _t106 = Object_keys(_M.PV)
for _t107 = 0, _t106.n - 1 do
local k = _t106[_t107]
do
if T(has_(k)) then
m = (m * (1 + _M.PV[k]))
end
end
end
end
do
local _t108 = Object_keys(p.eq)
for _t109 = 0, _t108.n - 1 do
local k = _t108[_t109]
do
local g
g = _M.E.gearOf(p, k)
if (T(g) and T(g.u)) then
m = (m * 1.12)
end
end
end
end
do
return ((off * Mpow(ehp, 0.9)) * m)
end
end
_M.PV = OBJ({hardhat = 0.03, gasmask = 0.02, goggles = 0.03, beanie = 0.035, work = 0.035, leather = 0.04, tactical = 0.04, rubber = 0.025, cargo = 0.02, knee = 0.04, denim = 0.025, boots = 0.025, sneakers = 0.03, hiking = 0.045, soft = 0.02, scoot = 0.03, halfg = 0.04, tights = 0.02, aircush = 0.03, rescue = 0.02, latex = 0.04, resq = 0.025, duty = 0.02, weld = 0.03, iron = 0.035, chaps = 0.04, steelt = 0.025}, _K[26])
_M.E.gain = function(p, g)
return ((_M.E.power(_M.E.withGear(p, g)) / _M.E.power(p)) - 1)
end
_M.E.better = function(p, g)
local c
c = _M.E.gearOf(p, g.slot)
do
return ((c ~= g) and ((not T(c)) or LT(0.004, _M.E.gain(p, g))))
end
end
_M.E.bestOf = function(p, slot, pool)
local _t110 = pool
if not T(_t110) then
_t110 = p.gear
end
return map(sort(map(filter(_t110, function(x)
return (x.slot == slot)
end), function(x)
return ARR({[0] = x, (_M.E.power(_M.E.withGear(p, x)))}, 2)
end), function(a, b)
return (b[1] - a[1])
end), function(x)
return x[0]
end)
end
_M.SK = ARR({[0] = "q", "e", ("r")}, 3)
_M.E.forkVal = function(id, f)
local z, r1, o, t
z = Mmax(1, Mmin(3.2, (_M.D.SKILLS[id].cd / 8)))
r1 = function(v)
return (Mround((v * 10)) / 10)
end
o = OBJ({z = z}, _K[27])
if (f == "echo") then
o.v = Mround((125 * z))
end
if (f == "guard") then
o.t = r1((2.2 + (0.9 * z)))
o.c = 60
o.v = Mround((90 + (40 * z)))
end
if (f == "haste") then
o.t = r1((2.4 + (1.9 * z)))
o.v = 30
end
if (f == "drain") then
o.t = r1((2.6 + (1.4 * z)))
o.v = 2.2
o.m = (0.08 + (0.05 * z))
end
if (f == "chain") then
o.n = Mround((2 + (3 * z)))
o.v = 75
end
if (f == "refund") then
o.t = r1((3 + (2 * z)))
o.v = 22
end
if (f == "burn") then
o.t = r1((3 + (1.8 * z)))
o.v = 24
end
do
local _t111 = _M.D.TREE.tune[id]
if not T(_t111) then
_t111 = OBJ({}, nil)
end
t = _t111[f]
end
do
return Object_assign(o, t)
end
end
_M.E.forkDesc = function(id, f)
local v
v = _M.E.forkVal(id, f)
do
return replace(_M.D.TREE.forks[f], REGEX("\\{(\\w)\\}", "g"), function(_, k)
return v[k]
end)
end
end
_M.E.treeUsed = function(p, f)
local n
n = 0
do
local _t112 = Object_keys(p.tree)
for _t113 = 0, _t112.n - 1 do
local id = _t112[_t113]
do
local q
q = _M.D.NODE[id]
if (T(q) and ((not T(f)) or (q.f == f))) then
n = (n + (q.cost * p.tree[id]))
end
end
end
end
do
return n
end
end
_M.E.treePts = function(p)
return (((p.lv - 1) + OR(p.tp, 0)) - _M.E.treeUsed(p))
end
_M.E.treeNode = function(p, id)
local n, rank, used, left
n = _M.D.NODE[id]
rank = OR(p.tree[id], 0)
used = _M.E.treeUsed(p, n.f)
left = (n.need - used)
do
return OBJ({max = n.max, rank = rank, cost = n.cost, open = (left <= 0), why = ((left > 0) and (S(_M.D.FIELDS[n.f].name) .. "에 " .. S(left) .. "점 더 쓰면 열린다") or "")}, _K[28])
end
end
_M.E.treeUp = function(p, id)
local n
n = _M.E.treeNode(p, id)
if ((LT(_M.E.treePts(p), n.cost) or (not T(n.open))) or LE(n.max, n.rank)) then
do
return false
end
end
p.tree[id] = (n.rank + 1)
do
return true
end
end
_M.E.treeReset = function(p)
p.tree = OBJ({}, nil)
end
_M.lvOf = function(xp, T_)
local l, r
l = 1
r = OR(xp, 0)
while true do
if not (LT(l, T_.max) and LE(T_.need(l), r)) then break end
do
do
local _t114 = l
l = _t114 + 1
r = (r - T_.need(_t114))
end
end
end
do
local _t116 = l
local _t117 = r
local _t115
if LT(l, T_.max) then
_t115 = T_.need(l)
else
_t115 = 0
end
return OBJ({lv = _t116, xp = _t117, need = _t115}, _K[29])
end
end
_M.sumOf = function(l, T_)
local n
n = 0
do
local i
i = 1
while true do
if not LT(i, l) then break end
do
n = (n + T_.need(i))
end
i = i + 1
end
end
do
return n
end
end
_M.E.ms = function(p, c)
return _M.lvOf(p.wm[c], _M.D.MASTER)
end
_M.E.msLv = function(p, c)
return _M.E.ms(p, c).lv
end
_M.E.sk = function(p, id)
return _M.lvOf(p.sk[id], _M.D.SKLV)
end
_M.E.skLv = function(p, id)
return _M.E.sk(p, id).lv
end
_M.E.armMul = function(p, s, g)
local c
c = _M.D.CLS[g.base]
do
local _t119 = ((1 + ((_M.E.msLv(p, c) - 1) * _M.D.MASTER.dmg)) * (1 + OR(s[(S(c) .. "D")], 0)))
local _t118
if (_M.D.CHARS[p.char].spec == c) then
_t118 = (1 + _M.D.MASTER.specDmg)
else
_t118 = 1
end
return ((_t119 * _t118) * (1 + (0.02 * _M.E.dexStar(p, "arm", g.base))))
end
end
_M.E.addMs = function(p, c, n)
local a, b
a = _M.E.msLv(p, c)
if LE(_M.D.MASTER.max, a) then
do
return 0
end
end
do
local _t121 = n
local _t120
if (_M.D.CHARS[p.char].spec == c) then
_t120 = _M.D.MASTER.spec
else
_t120 = 1
end
p.wm[c] = (p.wm[c] + (_t121 * _t120))
end
b = _M.E.msLv(p, c)
do
local _t122
if LT(a, b) then
_t122 = b
else
_t122 = 0
end
return _t122
end
end
_M.E.addSk = function(p, id, n)
local a, b
a = _M.E.skLv(p, id)
if LE(_M.D.SKLV.max, a) then
do
return 0
end
end
p.sk[id] = (OR(p.sk[id], 0) + n)
b = _M.E.skLv(p, id)
do
local _t123
if LT(a, b) then
_t123 = b
else
_t123 = 0
end
return _t123
end
end
_M.E.twOpts = function(id, t)
local _t124
if LT(t, 2) then
_t124 = _M.D.SKT[id][t]
else
_t124 = map(_M.D.TREE.pick[id], function(q)
return q[0]
end)
end
return _t124
end
_M.E.twName = function(id, t, w_)
local _t126
if LT(t, 2) then
_t126 = _M.D.TWIST[w_].name
else
local _t125 = find(_M.D.TREE.pick[id], function(q)
return (q[0] == w_)
end)
if not T(_t125) then
_t125 = ARR({}, 0)
end
_t126 = _t125[1]
end
return _t126
end
_M.E.twDesc = function(id, t, w_)
local K
if LT(1, t) then
do
return _M.E.forkDesc(id, w_)
end
end
K = _M.D.SKILLS[id]
if ((not T(K.mul)) and (w_ == "heavy")) then
do
return "효과 +30%, 재사용 시간 +15%"
end
end
if ((not T(K.mul)) and (w_ == "giant")) then
do
return (((T(K.r) or T(K.push)) or T(K.dist)) and "범위 +35%" or "효과 +20%")
end
end
if ((not T(K.mul)) and (w_ == "more")) then
do
return "횟수 +40%"
end
end
do
return _M.D.TWIST[w_].desc
end
end
_M.E.twOf = function(p, id)
local _t127 = p.tw[id]
if not T(_t127) then
_t127 = ARR({}, 0)
end
return _t127
end
_M.E.twSet = function(p, id, t, w_)
if (LT(_M.E.skLv(p, id), _M.D.SKLV.tiers[t]) or (not includes(_M.E.twOpts(id, t), w_))) then
do
return false
end
end
do
local _t128 = p.tw[id]
if not T(_t128) then
_t128 = ARR({[0] = nil, nil, (nil)}, 3)
end
p.tw[id] = _t128
local _t129 = p.tw[id]
_t129[t] = w_
end
do
return true
end
end
_M.E.twPend = function(p)
local o
o = ARR({}, 0)
do
local _t130, _t131 = ITER(_M.E.skillsOf(p)), 0
while _t131 < _t130.n do
local id
id = _t130[_t131]
_t131 = _t131 + 1
do
forEach(_M.D.SKLV.tiers, function(l, t)
if (LE(l, _M.E.skLv(p, id)) and (not T(_M.E.twOf(p, id)[t]))) then
push(o, OBJ({id = id, t = t}, _K[30]))
end
end)
end
end
end
do
return o
end
end
_M.E.minorPend = function(p)
return (((not T(p.minor)) and (LEN(p.jobs) > 0)) and LE(_M.D.MINOR_LV, p.lv))
end
_M.E.newDex = function()
return OBJ({foe = OBJ({}, nil), boss = OBJ({}, nil), arm = OBJ({}, nil), wear = OBJ({}, nil), uniq = OBJ({}, nil), secret = OBJ({}, nil)}, _K[4])
end
_M.E.dexN = function(p, c, k)
local _t133
if (c == "skill") then
_t133 = ((p.sk[k] == nil) and 0 or _M.E.skLv(p, k))
else
local _t132 = p.dex[c]
if not T(_t132) then
_t132 = OBJ({}, nil)
end
_t133 = OR(_t132[k], 0)
end
return _t133
end
_M.E.dexStar = function(p, c, k)
local n
n = _M.E.dexN(p, c, k)
do
return LEN(filter(_M.D.DEX[c].tiers, function(t)
return LE(t, n)
end))
end
end
_M.E.dexAdd = function(p, c, k, n)
local a
a = _M.E.dexStar(p, c, k)
p.dex[c][k] = (OR(p.dex[c][k], 0) + OR(n, 1))
do
return LT(a, _M.E.dexStar(p, c, k))
end
end
_M.E.dexGear = function(p, g)
local up
up = _M.E.dexAdd(p, (((g.slot == "melee") or (g.slot == "gun")) and "arm" or "wear"), g.base)
if T(g.u) then
do
local _t134 = _M.E.dexAdd(p, "uniq", g.u)
if not T(_t134) then
_t134 = up
end
up = _t134
end
end
do
return up
end
end
_M.E.dexTotal = function(p)
local n
n = 0
do
local _t135 = Object_keys(_M.D.DEX)
for _t136 = 0, _t135.n - 1 do
local c = _t135[_t136]
do
do
local _t137, _t138 = ITER(keys(_M.D.DEX[c])), 0
while _t138 < _t137.n do
local k
k = _t137[_t138]
_t138 = _t138 + 1
do
n = (n + _M.E.dexStar(p, c, k))
end
end
end
end
end
end
do
return n
end
end
_M.E.dexReady = function(p)
local n
n = _M.E.dexTotal(p)
do
return filter(map(_M.D.DEXREW, function(_, i)
return i
end), function(i)
return (LE(_M.D.DEXREW[i].at, n) and (not includes(p.dexGot, i)))
end)
end
end
_M.E.dexClaim = function(p, i, R)
local w_
w_ = _M.D.DEXREW[i]
if ((not T(w_)) or (not includes(_M.E.dexReady(p), i))) then
do
return nil
end
end
push(p.dexGot, i)
if T(w_.reroll) then
p.rerolls = (p.rerolls + w_.reroll)
end
if T(w_.tp) then
p.tp = (p.tp + w_.tp)
end
if T(w_.gear) then
local g
do
local _t139 = R
if not T(_t139) then
_t139 = Mrandom
end
R = _t139
end
g = _M.E.makeGear(p, R, _M.E.rollSlot(R), nil, w_.gear, (_M.E.lootLv(p) + 0.5))
push(p.gear, g)
_M.E.dexGear(p, g)
do
return OBJ({g = g}, _K[31])
end
end
do
return OBJ({}, nil)
end
end
_M.E.upgrade2 = function(p)
local old, ids, spec, L, w_, n
do
local _t140 = p.tree
if not T(_t140) then
_t140 = OBJ({}, nil)
end
old = _t140
end
ids = _M.E.skillsOf(p)
spec = _M.D.CHARS[p.char].spec
L = function(m, k)
return Mmax(1, Mmin(m, Mfloor((1 + (p.lv * k)))))
end
p.tree = OBJ({}, nil)
p.tv = 2
p.wm[spec] = _M.sumOf(L(8, 0.38), _M.D.MASTER)
w_ = _M.E.gearOf(p, "melee")
if (T(w_) and (_M.D.CLS[w_.base] ~= spec)) then
p.wm[_M.D.CLS[w_.base]] = _M.sumOf(L(7, 0.34), _M.D.MASTER)
end
forEach(ids, function(id, i)
local k, f, l
k = _M.SK[i]
f = (T(old[(S(k) .. "a")]) and 0 or (T(old[(S(k) .. "b")]) and 1 or (-1)))
l = Mmax((LE(0, f) and 8 or 1), L(8, (ARR({[0] = 0.38, 0.33, (0.26)}, 3))[i]))
p.sk[id] = _M.sumOf(l, _M.D.SKLV)
if LE(0, f) then
p.tw[id] = ARR({[0] = nil, nil, (_M.D.TREE.pick[id][f][0])}, 3)
end
end)
do
local _t141, _t142 = ITER(p.gear), 0
while _t142 < _t141.n do
local g
g = _t141[_t142]
_t142 = _t142 + 1
do
_M.E.dexGear(p, g)
end
end
end
do
local _t143, _t144 = ITER(_M.D.ZONES), 0
while _t144 < _t143.n do
local z
z = _t143[_t144]
_t144 = _t144 + 1
do
if (T(p.zones[z.id]) and T(p.zones[z.id].boss)) then
p.dex.boss[z.boss] = 1
end
end
end
end
do
local _t145 = p.stats
if T(_t145) then
_t145 = p.stats.kills
end
n = OR(_t145, 0)
end
do
local _t146, _t147 = ITER(ARR({[0] = ARR({[0] = "walker", (0.4)}, 2), ARR({[0] = "runner", (0.2)}, 2), ARR({[0] = "crawler", (0.13)}, 2), ARR({[0] = "spitter", (0.1)}, 2), ARR({[0] = "screamer", (0.05)}, 2), ARR({[0] = "bloater", (0.06)}, 2), (ARR({[0] = "riot", (0.04)}, 2))}, 7)), 0
while _t147 < _t146.n do
local k, m
local _t148 = _t146[_t147]
k = _t148[0]
m = _t148[1]
_t147 = _t147 + 1
do
if ((n * m) >= 1) then
p.dex.foe[k] = Mfloor((n * m))
end
end
end
end
p.moved = (TN(LEN(Object_keys(old))) and 2 or 1)
end
_M.E.skill = function(p, i)
local id, k, lv, tw, has_, all
id = _M.E.skillsOf(p)[i]
if (not T(id)) then
do
return nil
end
end
k = Object_assign(OBJ({}, nil), _M.D.SKILLS[id])
lv = _M.E.skLv(p, id)
tw = _M.E.twOf(p, id)
has_ = function(q)
return ((tw[0] == q) or (tw[1] == q))
end
k.id = id
k.lv = lv
k.tw = tw
all = function(v, soft)
if T(k.mul) then
k.mul = (k.mul * v)
end
if T(k.pct) then
k.pct = (k.pct * (1 + ((v - 1) * 0.6)))
end
if T(k.st) then
k.st = Object_assign(OBJ({}, nil), k.st)
do
local _t149 = Object_keys(k.st)
for _t150 = 0, _t149.n - 1 do
local q = _t149[_t150]
do
k.st[q] = (k.st[q] * (1 + ((v - 1) * 0.7)))
end
end
end
end
if ((((not T(k.mul)) and (not T(k.pct))) and (not T(k.st))) and T(k.dur)) then
k.dur = (k.dur * (1 + ((v - 1) * OR(soft, 0.6))))
end
end
all((1 + ((lv - 1) * _M.D.SKLV.mul)))
k.cd = (k.cd * (1 - ((lv - 1) * _M.D.SKLV.cd)))
if T(has_("quick")) then
k.cd = (k.cd * 0.76)
end
if T(has_("heavy")) then
all(1.42, 0.75)
k.cd = (k.cd * 1.15)
end
if T(has_("blood")) then
all(1.6)
end
if (T(has_("long")) and T(k.dur)) then
k.dur = (k.dur * 1.5)
end
if (T(has_("more")) and T(k.n)) then
k.n = Mceil((k.n * 1.4))
if T(k.mul) then
k.mul = (k.mul * 0.92)
end
end
if T(has_("giant")) then
local hit
hit = false
do
local _t151, _t152 = ITER(ARR({[0] = "r", "dist", ("push")}, 3)), 0
while _t152 < _t151.n do
local q
q = _t151[_t152]
_t152 = _t152 + 1
do
if T(k[q]) then
k[q] = (k[q] * 1.35)
hit = true
end
end
end
end
if T(k.mul) then
k.mul = (k.mul * (T(hit) and 1.08 or 1.2))
else
if (not T(hit)) then
all(1.3)
end
end
end
k.fork = OR(tw[2], nil)
do
return k
end
end
_M.E.skillsOf = function(p)
local a
a = ARR({[0] = _M.D.CHARS[p.char].skill}, 1)
do
local _t153, _t154 = ITER(p.jobs), 0
while _t154 < _t153.n do
local j
j = _t153[_t154]
_t154 = _t154 + 1
do
push(a, _M.D.JOBS[j].skill)
end
end
end
do
return a
end
end
_M.E.addXp = function(p, n)
local up
p.xp = (p.xp + n)
up = 0
while true do
if not LE(_M.E.xpNeed(p.lv), p.xp) then break end
do
p.xp = (p.xp - _M.E.xpNeed(p.lv))
p.lv = p.lv + 1
p.pend = p.pend + 1
up = up + 1
if (MOD(p.lv, 3) == 0) then
p.rerolls = p.rerolls + 1
end
end
end
do
return up
end
end
_M.E.jobPending = function(p)
return ((LEN(p.jobs) < LEN(_M.D.JOB_LV)) and LE(_M.D.JOB_LV[LEN(p.jobs)], p.lv))
end
_M.E.jobChoices = function(p)
local _t155
if (LEN(p.jobs) == 0) then
_t155 = _M.D.CHARS[p.char].jobs
else
_t155 = _M.D.JOBS[p.jobs[0]].next
end
return _t155
end
_M.E.chooseJob = function(p, j)
if (T(_M.E.jobPending(p)) and includes(_M.E.jobChoices(p), j)) then
push(p.jobs, j)
end
end
_M.E.evoHints = function(p, c)
local out
out = ARR({}, 0)
do
local _t156 = Object_keys(_M.D.EVOS)
for _t157 = 0, _t156.n - 1 do
local e = _t156[_t157]
repeat
do
local v, o, oh
v = _M.D.EVOS[e]
if ((includes(p.evos, e) or (not includes(v.from, c))) or LE(v.need, OR(p.cards[c], 0))) then
do break end
end
o = find(v.from, function(x)
return (x ~= c)
end)
oh = Mmin(v.need, OR(p.cards[o], 0))
push(out, OBJ({evo = e, other = o, mate = LE(v.need, oh), left = ((((v.need - OR(p.cards[c], 0)) - 1) + v.need) - oh)}, _K[32]))
end
until true
end
end
do
return sort(out, function(a, b)
return (a.left - b.left)
end)
end
end
_M.E.rollCards = function(p, R)
local out, pool
out = ARR({}, 0)
do
local _t158 = Object_keys(_M.D.EVOS)
for _t159 = 0, _t158.n - 1 do
local e = _t158[_t159]
local _j1
repeat
do
local v
if includes(p.evos, e) then
do break end
end
v = _M.D.EVOS[e]
if every(v.from, function(c)
return LE(v.need, OR(p.cards[c], 0))
end) then
push(out, OBJ({evo = e}, _K[33]))
do _j1 = true break end
end
end
until true
if _j1 then
do break end
end
end
end
pool = OBJ({}, nil)
do
local _t160 = Object_keys(_M.D.CARDS)
for _t161 = 0, _t160.n - 1 do
local c = _t160[_t161]
repeat
do
local r
r = OR(p.cards[c], 0)
if (LE(_M.D.CARDS[c].max, r) or ((c == "saver") and (not T(p.eq.gun)))) then
do break end
end
pool[c] = (LT(0, r) and 1.7 or 1)
if some(_M.E.evoHints(p, c), function(h)
return h.mate
end) then
pool[c] = _M.C.evoWeight
end
end
until true
end
end
while true do
if not ((LEN(out) < 3) and TN(LEN(Object_keys(pool)))) then break end
do
local c
c = _M.wpick(R, pool)
pool[c] = nil
push(out, OBJ({card = c, gr = _M.E.rollGrade(p, R)}, _K[34]))
end
end
do
return out
end
end
_M.E.pickCard = function(p, c)
if LE(p.pend, 0) then
do return end
end
if T(c.evo) then
push(p.evos, c.evo)
else
p.cards[c.card] = (OR(p.cards[c.card], 0) + 1)
if T(c.gr) then
if (not T(p.cg)) then
p.cg = OBJ({}, nil)
end
p.cg[c.card] = (OR(p.cg[c.card], 0) + _M.D.GRADE[c.gr].b)
end
end
p.pend = p.pend - 1
end
_M.E.respecCost = function(p)
return OBJ({meds = (2 + Mfloor((p.lv / 4))), water = 2}, _K[35])
end
_M.E.respec = function(p, jobsToo)
local c, n
c = _M.E.respecCost(p)
if (not T(_M.E.canPay(p, c))) then
do
return false
end
end
_M.E.pay(p, c)
n = LEN(p.evos)
do
local _t162 = Object_keys(p.cards)
for _t163 = 0, _t162.n - 1 do
local k = _t162[_t163]
do
n = (n + p.cards[k])
end
end
end
p.cards = OBJ({}, nil)
p.cg = OBJ({}, nil)
p.evos = ARR({}, 0)
p.pend = (p.pend + n)
if T(jobsToo) then
p.jobs = ARR({}, 0)
p.minor = nil
end
do
return true
end
end
_M.E.canPay = function(p, c)
do
local _t164 = Object_keys(c)
for _t165 = 0, _t164.n - 1 do
local k = _t164[_t165]
do
if LT(OR(p.mats[k], 0), c[k]) then
do
return false
end
end
end
end
end
do
return true
end
end
_M.E.pay = function(p, c)
do
local _t166 = Object_keys(c)
for _t167 = 0, _t166.n - 1 do
local k = _t166[_t167]
do
p.mats[k] = (p.mats[k] - c[k])
end
end
end
end
_M.E.upgradeFacility = function(p, f)
local F, l
F = _M.D.FACILITIES[f]
l = p.fac[f]
if (LE(F.max, l) or (not T(_M.E.canPay(p, F.cost[l])))) then
do
return false
end
end
_M.E.pay(p, F.cost[l])
p.fac[f] = p.fac[f] + 1
do
return true
end
end
_M.E.itemMax = function(p, i)
local _t169 = _M.D.CRAFTS[i].max
local _t168 = _M.D.CRAFTS[i].as
if not T(_t168) then
_t168 = i
end
return (_t169 + (((_t168 == "bandage") and LE(3, p.fac.clinic)) and 2 or 0))
end
_M.E.trade = function(p, give, get_)
if ((((give == get_) or (not T(_M.D.MATS[give]))) or (not T(_M.D.MATS[get_]))) or LT(OR(p.mats[give], 0), _M.D.TRADE)) then
do
return false
end
end
p.mats[give] = (p.mats[give] - _M.D.TRADE)
p.mats[get_] = (OR(p.mats[get_], 0) + 1)
do
return true
end
end
_M.E.craft = function(p, id, R)
local c
c = _M.D.CRAFTS[id]
if ((not T(c)) or (not T(_M.E.canPay(p, c.cost)))) then
do
return nil
end
end
if T(c.as) then
id = c.as
end
do
local _t171 = T(c.max)
if _t171 then
local _t170
if (id == "mind") then
_t170 = p.rerolls
else
_t170 = p.items[id]
end
_t171 = LE(_M.E.itemMax(p, id), _t170)
end
if _t171 then
do
return nil
end
end
end
_M.E.pay(p, c.cost)
if (id == "ammo") then
p.mats.ammo = (p.mats.ammo + 6)
do
return true
end
end
if (id == "mind") then
p.rerolls = p.rerolls + 1
do
return true
end
end
if (id == "crate") then
local slot, rar, g
do
local _t172 = R
if not T(_t172) then
_t172 = Mrandom
end
R = _t172
end
slot = _M.E.rollSlot(R)
rar = _M.E.rollRarity(R, _M.E.stats(p).luck, 1.2)
p.pity = p.pity + 1
if (LE(7, p.pity) and LT(rar, 3)) then
rar = 3
end
if LE(3, rar) then
p.pity = 0
end
g = _M.E.makeGear(p, R, slot, nil, rar, _M.E.lootLv(p))
push(p.gear, g)
_M.E.dexGear(p, g)
do
return g
end
end
p.items[id] = p.items[id] + 1
do
return true
end
end
_M.E.lootLv = function(p)
local l
l = 1
do
local _t173, _t174 = ITER(_M.D.ZONES), 0
while _t174 < _t173.n do
local z
z = _t173[_t174]
_t174 = _t174 + 1
do
if T(p.zones[z.id].visits) then
l = Mmax(l, _M.E.zone(p, indexOf(_M.D.ZONES, z)).lv)
end
end
end
end
do
return Mmax(l, Mmin(p.lv, (l + 3)))
end
end
_M.E.plusMax = function(p)
return (ARR({[0] = 2, 5, 8, (12)}, 4))[p.fac.bench]
end
_M.E.plusCost = function(g)
return OBJ({scrap = ((2 + (g.plus * 2)) + g.rar), parts = (Mfloor((g.plus / 2)) + (LE(3, g.rar) and 1 or 0))}, _K[36])
end
_M.E.enhance = function(p, g)
local c
if LE(_M.E.plusMax(p), g.plus) then
do
return false
end
end
c = _M.E.plusCost(g)
if (not T(_M.E.canPay(p, c))) then
do
return false
end
end
_M.E.pay(p, c)
g.plus = g.plus + 1
g.il = Mmax(g.il, Mmin(_M.E.lootLv(p), (g.il + 1)))
do
return true
end
end
_M.E.salvage = function(p, g)
local got
if includes(Object_values(p.eq), g.id) then
do
return nil
end
end
p.gear = filter(p.gear, function(x)
return (x ~= g)
end)
got = OBJ({scrap = ((2 + (g.rar * 2)) + Mround(((g.plus * (g.plus + 1)) * 0.6))), parts = ((g.rar + Mfloor(((g.plus * g.plus) / 8))) + (LEN(_M.E.fitOf(g)) * 2))}, _K[36])
do
local _t175 = Object_keys(got)
for _t176 = 0, _t175.n - 1 do
local k = _t175[_t176]
do
p.mats[k] = (p.mats[k] + got[k])
end
end
end
do
return got
end
end
_M.E.equip = function(p, g)
p.eq[g.slot] = g.id
end
_M.E.unequip = function(p, slot)
if (slot ~= "melee") then
p.eq[slot] = nil
end
end
_M.E.wayAt = function(p)
local _t177
if TN(LEN(p.path)) then
_t177 = p.path[(LEN(p.path) - 1)]
else
_t177 = "home"
end
return _t177
end
_M.E.wayNext = function(p)
return _M.D.WAY[_M.E.wayAt(p)].to
end
_M.E.zoneOpen = function(p, i)
local id
id = _M.D.ZONES[i].id
do
return (not (not (((T(p.ended) or T(p.zones[id].boss)) or includes(p.path, id)) or includes(_M.E.wayNext(p), id))))
end
end
_M.E.slotOf = function(p, i)
local id, n
id = _M.D.ZONES[i].id
if (p.slot[id] ~= nil) then
do
return p.slot[id]
end
end
n = 0
do
local _t178, _t179 = ITER(_M.D.ZONES), 0
while _t179 < _t178.n do
local z
z = _t178[_t179]
_t179 = _t179 + 1
do
if T(p.zones[z.id].boss) then
n = n + 1
end
end
end
end
do
return Mmin(_M.D.TOWER, n)
end
end
_M.E.zone = function(p, i)
local z0, n, q, T_, z, a, b, last
z0 = _M.D.ZONES[i]
n = _M.E.slotOf(p, i)
q = _M.D.ZONES[n]
T_ = _M.E.tough(p, n)
if (not T(n)) then
do
return Object_assign(OBJ({}, nil), z0, OBJ({hpK = (z0.hpK * T_[0]), dmgK = (z0.dmgK * T_[1]), bhp = T_[0], bdmg = T_[1]}, _K[37]))
end
end
z = z0
a = _M.D.BOSSES[z.boss]
b = _M.D.BOSSES[q.boss]
last = ((i == _M.D.TOWER) and 1.2 or 1)
do
return Object_assign(OBJ({}, nil), z, OBJ({lv = q.lv, hpK = (q.hpK * T_[0]), dmgK = (q.dmgK * T_[1]), dens = q.dens, bhp = (((b.hp / a.hp) * last) * T_[0]), bdmg = (((b.dmg / a.dmg) * Msqrt(last)) * T_[1]), bxp = (b.xp / a.xp)}, _K[38]))
end
end
_M.E.spotOf = function(p, id, k)
local _t180
if (k == 2) then
_t180 = _M.D.SPOTS[id].who[p.char]
else
_t180 = _M.D.SPOTS[id].pick[k]
end
return _t180
end
_M.E.takeSpot = function(p, id, k, R)
local o, out
if (((not includes(_M.E.wayNext(p), id)) or (p.picks[id] ~= nil)) or (not T(p.pass[id]))) then
do
return nil
end
end
do
local _t181 = R
if not T(_t181) then
_t181 = Mrandom
end
R = _t181
end
o = _M.E.spotOf(p, id, k)
out = OBJ({o = o, g = nil}, _K[39])
p.picks[id] = k
push(p.path, id)
do
local _t184 = o.mats
if not T(_t184) then
_t184 = OBJ({}, nil)
end
local _t182 = Object_keys(_t184)
for _t183 = 0, _t182.n - 1 do
local m = _t182[_t183]
do
p.mats[m] = (OR(p.mats[m], 0) + o.mats[m])
end
end
end
do
local _t187 = o.items
if not T(_t187) then
_t187 = OBJ({}, nil)
end
local _t185 = Object_keys(_t187)
for _t186 = 0, _t185.n - 1 do
local m = _t185[_t186]
do
p.items[m] = (OR(p.items[m], 0) + o.items[m])
end
end
end
if T(o.rr) then
p.rerolls = (p.rerolls + o.rr)
end
if T(o.tp) then
p.tp = (p.tp + o.tp)
end
if (T(o.gear) or T(o.own)) then
local sl, b
sl = _M.E.rollSlot(R)
b = nil
if T(o.own) then
local l, no, v, a
l = ARR({}, 0)
do
local _t188 = Object_keys(_M.E.SLOTS)
for _t189 = 0, _t188.n - 1 do
local q = _t188[_t189]
do
do
local _t190 = Object_keys(_M.D[_M.E.SLOTS[q]])
for _t191 = 0, _t190.n - 1 do
local c = _t190[_t191]
do
if (_M.D[_M.E.SLOTS[q]][c].who == p.char) then
push(l, ARR({[0] = q, (c)}, 2))
end
end
end
end
end
end
end
no = filter(l, function(q)
local g
g = _M.E.gearOf(p, q[0])
do
return ((not T(g)) or (g.base ~= q[1]))
end
end)
do
local _t192
if TN(LEN(no)) then
_t192 = no
else
_t192 = l
end
v = _t192
end
a = v[I0((R() * LEN(v)))]
sl = a[0]
b = a[1]
end
do
local _t194 = p
local _t195 = R
local _t196 = sl
local _t197 = b
local _t193 = o.gear
if not T(_t193) then
_t193 = o.own
end
out.g = _M.E.makeGear(_t194, _t195, _t196, _t197, _t193, (_M.E.lootLv(p) + 1))
end
push(p.gear, out.g)
_M.E.dexGear(p, out.g)
end
do
return out
end
end
_M.E.healAmt = function(p)
return ((ARR({[0] = 35, 50, 70, (95)}, 4))[p.fac.clinic] + (p.lv * 2))
end
_M.E.nextDay = function(p)
local f, w_
p.day = p.day + 1
p.mats.food = (p.mats.food + p.fac.farm)
p.mats.water = (p.mats.water + p.fac.rain)
f = LT(0, p.mats.food)
w_ = LT(0, p.mats.water)
if f then
p.mats.food = p.mats.food - 1
end
if w_ then
p.mats.water = p.mats.water - 1
end
p.hungry = (not (f and w_))
end
_M.E.settle = function(p, sack, how)
local keep, bag, worn, all, got, res
do
local _t198
if (how == "dead") then
_t198 = _M.D.DIFF[p.diff].keep
else
_t198 = 1
end
keep = _t198
end
bag = Object_assign(OBJ({}, nil), sack.bag)
do
local _t199 = sack.worn
if not T(_t199) then
_t199 = ARR({}, 0)
end
worn = _t199
end
do
local _t200 = sack.gear
if not T(_t200) then
_t200 = ARR({}, 0)
end
all = _t200
end
got = filter(all, function(g)
return (not includes(worn, g.id))
end)
res = OBJ({how = how, mats = OBJ({}, nil), lost = OBJ({}, nil), gear = got, gearLost = 0}, _K[40])
do
local _t201 = Object_keys(sack.free)
for _t202 = 0, _t201.n - 1 do
local k = _t201[_t202]
do
bag[k] = (OR(bag[k], 0) + sack.free[k])
end
end
end
p.fed = false
do
local _t203 = Object_keys(bag)
for _t204 = 0, _t203.n - 1 do
local k = _t203[_t204]
do
local g
g = Mfloor(((bag[k] * keep) + 0.000001))
res.mats[k] = g
if TN((bag[k] - g)) then
res.lost[k] = (bag[k] - g)
end
p.mats[k] = (OR(p.mats[k], 0) + g)
end
end
end
if (how == "dead") then
p.stats.deaths = p.stats.deaths + 1
res.gear = filter(got, function(g, i)
return (LE(3, g.rar) or (MOD(i, 2) == 0))
end)
res.gearLost = (LEN(got) - LEN(res.gear))
end
do
local _t205, _t206 = ITER(res.gear), 0
while _t206 < _t205.n do
local g
g = _t205[_t206]
_t206 = _t206 + 1
do
push(p.gear, g)
end
end
end
if TN(LEN(worn)) then
res.gear = concat(filter(all, function(g)
return includes(worn, g.id)
end), res.gear)
end
res.worn = worn
p.stats.time = (p.stats.time + OR(sack.t, 0))
p.away = nil
_M.E.nextDay(p)
res.day = p.day
do
return res
end
end
_M.E.settleAway = function(p)
local a, fee, r
a = p.away
if (not T(a)) then
do
return nil
end
end
do
local _t207
if (T(a.order) and T(a.order.up)) then
_t207 = a.order.fee
else
_t207 = 0
end
fee = _t207
end
r = _M.E.settle(p, a, ((T(a.first) or T(a.safe)) and "escape" or "dead"))
p.mats.parts = (p.mats.parts + fee)
r.order = OR(a.order, nil)
r.fee = fee
do
return r
end
end
_M.E.offers = function(p, zi)
local R, z, ids, out
if (not T(p.stats.runs)) then
do
return ARR({}, 0)
end
end
R = _M.E.rng(((((p.day * 7919) + (zi * 131)) + (p.stats.runs * 17)) + 5))
z = _M.D.ZONES[zi]
ids = Object_keys(_M.D.ORDERS)
out = ARR({}, 0)
while true do
if not (LEN(out) < 3) then break end
do
local id, o, f
id = splice(ids, I0((R() * LEN(ids))), 1)[0]
o = _M.D.ORDERS[id]
f = OBJ({id = id, star = o.star, need = o.need}, _K[41])
if (id == "stock") then
f.mat = _M.wpick(R, z.loot)
if LT(2, _M.D.MATS[f.mat].val) then
f.need = o.needRare
end
end
push(out, f)
end
end
do
return sort(out, function(a, b)
return (a.star - b.star)
end)
end
end
_M.E.orderText = function(f, zi, k)
local _t209 = _M.D.ORDERS[f.id][k]
local _t208
if T(f.mat) then
_t208 = _M.D.MATS[f.mat].name
else
_t208 = ""
end
return replace(replace(replace(_t209, "{mat}", _t208), "{n}", f.need), "{who}", _M.D.BOUNTY[_M.D.ZONES[zi].id])
end
_M.G = 1750
_M.STEP = (1 / 60)
_M.PW = 24
_M.PH = 62
_M.E.STEP = _M.STEP
_M.KEEP = ARR({[0] = "plats", "conts", "foes", "drops", "props", "wires", "exits", ("clouds")}, 8)
_M.zone1 = function(r)
return LT(0, r.zi)
end
_M.PALETTE = _M.D.PALETTE
_M.Run = CLASS()
_M.Run.constructor = function(self, p, zoneIdx, seed, opt)
local visits
do
local _t210 = opt
if not T(_t210) then
_t210 = OBJ({}, nil)
end
opt = _t210
end
if LT(0, p.items.meal) then
p.items.meal = p.items.meal - 1
p.fed = true
else
p.fed = false
end
do
self.cp = p
local _t211 = self.cp
self.p = _t211
end
self.mate = OR(opt.mate, nil)
self.bench = nil
self.downs = ARR({}, 0)
self.zi = zoneIdx
self.mini = OR(opt.mini, "")
self.wx = _M.E.wx(p, p.day)
self.pal = _M.E.palOf(p)
do
local _t214
if T(self.mini) then
_t214 = _M.E.miniZone(p, self.mini)
else
local _t213
if T(opt.deep) then
_t213 = _M.D.ZONES[zoneIdx]
else
local _t212
if T(opt.re) then
_t212 = _M.E.reZone(p, zoneIdx)
else
_t212 = _M.E.zone(p, zoneIdx)
end
_t213 = _t212
end
_t214 = _t213
end
self.z = _t214
end
self.deep = OR(opt.deep, 0)
self.dm = OBJ({}, nil)
self.re = (T(opt.re) and 1 or 0)
self.daily = (T(opt.daily) and 1 or 0)
do
local _t217 = opt.mods
if not T(_t217) then
_t217 = ARR({}, 0)
end
local _t215, _t216 = ITER(_t217), 0
while _t216 < _t215.n do
local k
k = _t215[_t216]
_t216 = _t216 + 1
do
self.dm[k] = 1
end
end
end
self.third = (T(opt.third) and OBJ({cp = opt.third, b = nil}, _K[42]) or nil)
if T(self.deep) then
do
local _t218, _t219 = ITER(_M.E.deepMods(self.deep)), 0
while _t219 < _t218.n do
local k
k = _t218[_t219]
_t219 = _t219 + 1
do
self.dm[k] = 1
end
end
end
end
self.R = _M.E.rng(seed)
self.seed = seed
self.mod = OBJ({}, nil)
self.rule = self.z.rule
self.rs = OBJ({}, nil)
self.props = ARR({}, 0)
self.wires = ARR({}, 0)
self.ruleUi = nil
self.order = nil
self.evt = nil
self.st = self:calc()
self.t = 0
self.time = self.z.time
self.night = false
self.dusk = false
self.first = (p.stats.runs == 0)
self.nightSpawn = 0
self.ev = ARR({}, 0)
self.over = nil
self.stop = 0
self.slow = 0
visits = (T(self.mini) and 0 or p.zones[self.z.id].visits)
do
local _t220
if T(self.deep) then
_t220 = (_M.D.DEEP.lv + (_M.D.DEEP.lvUp * self.deep))
else
_t220 = (self.z.lv + Mmin(6, (visits * 0.5)))
end
self.elv = _t220
end
if T(self.deep) then
self.time = (T(self.dm.long) and 0.01 or _M.D.DEEP.time)
end
self.span = (T(self.deep) and 90 or self.z.time)
self.plats = ARR({}, 0)
self.conts = ARR({}, 0)
self.foes = ARR({}, 0)
self.shots = ARR({}, 0)
self.clouds = ARR({}, 0)
self.bombs = ARR({}, 0)
self.traps = ARR({}, 0)
self.haz = ARR({}, 0)
self.blind = 0
self.turrets = ARR({}, 0)
self.drops = ARR({}, 0)
self.exits = ARR({}, 0)
self.deco = ARR({}, 0)
self.bag = OBJ({}, nil)
self.bagN = 0
self.free = OBJ({}, nil)
self.swapped = OBJ({}, nil)
self:clear2()
self.gearGot = ARR({}, 0)
self.worn = ARR({}, 0)
self.kit = filter(Object_values(p.eq), G_Boolean)
self.offer = nil
self.eid = 1
self.hits = 0
self.log = OBJ({kills = 0, dmgTaken = 0, dmgDealt = 0, searched = 0, dodges = 0, perfect = 0, bandages = 0, skills = 0, xp = 0, levels = 0, idle = 0, by = OBJ({}, nil), bossTime = 0, fullBag = 0, swaps = 0, bossMat = 0, bossMatGot = 0, contDay = 0, contNight = 0, gearDay = ARR({}, 0), gearNight = ARR({}, 0), opens = 0, rule = 0, ruleHit = 0, event = nil}, _K[43])
self.streak = 0
self.streakT = 0
self.bestStreak = 0
self:build()
self:placeRule()
if (not T(self.deep)) then
self:placeOrder(opt)
end
self:placeEvent()
self:placeCamp()
self.pl = OBJ({x = 150, y = 0, vx = 0, vy = 0, dir = 1, ground = true, hp = self.st.hp, stam = self.st.stam, combo = 0, atkT = 0, atkDur = 0, atkHit = nil, atkBuf = 0, comboT = 0, air = false, atkLock = 0, turn = 0, rip = 0, block = 0, acc = 0, accT = 0, pass = nil, step = nil, ward = 0, calm = 0, chg = 0, runD = 0, jumpBuf = 0, coyote = 0, dodgeT = 0, dodgeCd = 0, inv = 0, hurt = 0, cds = ARR({[0] = 0, 0, (0)}, 3), gunCd = 0, gunN = 0, guard = 0, counter = 0, stealth = 0, buffs = ARR({}, 0), bul = 0, bulStore = 0, fort = 0, wound = 0, finT = 0, echo = 0, dbl = false, search = nil, use = 0, drop = 0, cast = 0, castKind = nil, flurry = nil, w = _M.PW, h = _M.PH, walkT = 0}, _K[44])
self.wep = _M.E.gearOf(p, "melee")
self.gun = _M.E.gearOf(p, "gun")
if (not T(self.mini)) then
p.zones[self.z.id].visits = p.zones[self.z.id].visits + 1
end
p.stats.runs = p.stats.runs + 1
end
_M.Run.emit = function(self, t, o)
o = Object_assign(OBJ({}, nil), o)
o.t = t
push(self.ev, o)
end
_M.Run.layout = function(self)
local R, n, zi, M, rooms, links, at, add_, link, N, used
R = self.R
n = self.z.chunks
zi = self.zi
M = (T(self.first) and 3 or (LE(n, 7) and 4 or ((n == 8) and (4 + (LT(R(), 0.5) and 1 or 0)) or 5)))
rooms = ARR({}, 0)
links = ARR({}, 0)
at = function(c, r)
return find(rooms, function(q)
return ((q.c == c) and (q.r == r))
end)
end
add_ = function(c, r, kind)
local q
q = OBJ({id = LEN(rooms), c = c, r = r, kind = kind, visited = false, cleared = false, hot = false, t = 0, from = nil, waves = 0}, _K[45])
push(rooms, q)
do
return q
end
end
link = function(a, b, hid)
return push(links, OBJ({a = a.id, b = b.id, hid = (not (not T(hid)))}, _K[46]))
end
if T(self.mini) then
local a, b, c, d, e
a = add_(0, 0, "start")
b = add_(1, 0, "fight")
c = add_(2, 0, "elite")
d = add_(3, 0, "exit")
e = add_(1, (LT(R(), 0.5) and (-1) or 1), "store")
link(a, b)
link(b, c)
link(c, d)
link(b, e)
else
do
local c
c = 0
while true do
if not LE(c, (M + 1)) then break end
do
add_(c, 0, ((c == 0) and "start" or ((c == M) and "exit" or ((c == (M + 1)) and "boss" or "mid"))))
end
c = c + 1
end
end
end
if (not T(self.mini)) then
local u0, u1, d0, d1, cut, sh, mid, one, side, main, deck, d2
u0 = (1 + I0((R() * (M - 2))))
u1 = Mmin((M - 1), ((u0 + 1) + ((LT(4, M) and LT(R(), 0.5)) and 1 or 0)))
do
local c
c = u0
while true do
if not LE(c, u1) then break end
do
add_(c, (-1), "mid")
end
c = c + 1
end
end
d0 = 0
d1 = 0
if (not T(self.first)) then
d0 = (1 + I0((R() * (M - 1))))
d1 = Mmin(M, (d0 + 1))
if (LT(d1, (d0 + 1)) or LT(R(), 0.25)) then
d1 = d0
end
do
local c
c = d0
while true do
if not LE(c, d1) then break end
do
add_(c, 1, "mid")
end
c = c + 1
end
end
end
do
local _t221
if ((not T(self.first)) and LT(R(), 0.6)) then
_t221 = u0
else
_t221 = (-1)
end
cut = _t221
end
do
local c
c = 0
while true do
if not LE(c, M) then break end
do
if (c ~= cut) then
link(at(c, 0), at((c + 1), 0))
end
end
c = c + 1
end
end
do
local c
c = u0
while true do
if not LT(c, u1) then break end
do
link(at(c, (-1)), at((c + 1), (-1)))
end
c = c + 1
end
end
link(at(u0, 0), at(u0, (-1)))
link(at(u1, 0), at(u1, (-1)))
if T(d0) then
link(at(d0, 0), at(d0, 1))
if LT(d0, d1) then
link(at(d0, 1), at(d1, 1))
if LT(R(), 0.75) then
link(at(d1, 0), at(d1, 1))
end
end
end
sh = function(l)
do
local i
i = (LEN(l) - 1)
while true do
if not LT(0, i) then break end
do
local j
j = I0((R() * (i + 1)))
do
local _t222 = ARR({[0] = l[j], (l[i])}, 2)
l[i] = _t222[0]
l[j] = _t222[1]
end
end
i = i - 1
end
end
do
return l
end
end
mid = filter(rooms, function(q)
return (q.kind == "mid")
end)
one = at(1, 0)
one.kind = "fight"
side = sh(filter(mid, function(q)
return q.r
end))
main = sh(filter(mid, function(q)
return ((not T(q.r)) and (q ~= one))
end))
deck = (T(self.first) and ARR({[0] = "store", ("ambush")}, 2) or ARR({[0] = "store", (((LT(0, zi) or T(self.deep)) or LT(2, self.p.stats.runs)) and "elite" or "ambush"), "ambush", "fight", ("store")}, 5))
forEach(side, function(q, i)
q.kind = OR(deck[i], "fight")
local _t223 = q.kind
return _t223
end)
d2 = ARR({[0] = "ambush", "fight", "fight", ("store")}, 4)
forEach(main, function(q, i)
q.kind = OR(d2[i], "fight")
local _t224 = q.kind
return _t224
end)
do
local k
k = ((LT(1, zi) and (not T(self.first))) and 2 or 1)
while true do
if not LT(0, k) then break end
do
local c, q, cc, rr
c = ARR({}, 0)
do
local _t225, _t226 = ITER(mid), 0
while _t226 < _t225.n do
local q
q = _t225[_t226]
_t226 = _t226 + 1
do
if (not some(links, function(l)
local _t227 = l.hid
if T(_t227) then
_t227 = ((l.a == q.id) or (l.b == q.id))
end
return _t227
end)) then
do
local _t228, _t229 = ITER(ARR({[0] = ARR({[0] = 1, (0)}, 2), ARR({[0] = (-1), (0)}, 2), ARR({[0] = 0, (1)}, 2), (ARR({[0] = 0, ((-1))}, 2))}, 4)), 0
while _t229 < _t228.n do
local dc, dr
local _t230 = _t228[_t229]
dc = _t230[0]
dr = _t230[1]
_t229 = _t229 + 1
do
if (((LT(0, (q.c + dc)) and LE((q.c + dc), (M + 1))) and (Mabs((q.r + dr)) < 3)) and (not T(at((q.c + dc), (q.r + dr))))) then
push(c, ARR({[0] = q, (q.c + dc), ((q.r + dr))}, 3))
end
end
end
end
end
end
end
end
if (not TN(LEN(c))) then
do break end
end
do
local _t231 = c[I0((R() * LEN(c)))]
q = _t231[0]
cc = _t231[1]
rr = _t231[2]
end
link(q, add_(cc, rr, "secret"), true)
end
k = k - 1
end
end
end
N = _M.D.ROOMS[self.z.id]
used = OBJ({}, nil)
do
local _t232, _t233 = ITER(rooms), 0
while _t233 < _t232.n do
local q
q = _t232[_t233]
_t233 = _t233 + 1
do
local key, l, v
do
local _t234
if T(N[q.kind]) then
_t234 = q.kind
else
_t234 = (LT(q.r, 0) and "up" or (LT(0, q.r) and "down" or "main"))
end
key = _t234
end
l = N[key]
if (used[key] == nil) then
used[key] = I0((R() * LEN(l)))
end
do
local _t235 = used[key]
used[key] = _t235 + 1
v = l[MOD(_t235, LEN(l))]
end
q.name = v[0]
q.look = v[1]
do
local _t236
if T(v[2]) then
_t236 = split(v[2], ",")
else
_t236 = nil
end
q.goods = _t236
end
q.art = OR(v[3], 0)
do
local _t237
if T(v[4]) then
_t237 = split(v[4], "|")
else
_t237 = nil
end
q.sign = _t237
end
if (q.kind == "secret") then
local w_
w_ = OBJ({}, nil)
do
local _t238 = Object_keys(_M.D.SECRETS)
for _t239 = 0, _t238.n - 1 do
local k = _t238[_t239]
do
w_[k] = _M.D.SECRETS[k].w
end
end
end
q.sec = _M.wpick(R, w_)
q.art = _M.D.SECRETS[q.sec].art
end
end
end
end
self.rooms = rooms
self.links = links
end
_M.Run.load = function(self, q)
do
local _t240, _t241 = ITER(_M.KEEP), 0
while _t241 < _t240.n do
local k
k = _t240[_t241]
_t241 = _t241 + 1
do
self[k] = q[k]
end
end
end
self.room = q
self.len = q.len
self.arena = (T(q.gate) and 60 or 1000000000)
end
_M.Run.stash = function(self)
do
local _t242, _t243 = ITER(_M.KEEP), 0
while _t243 < _t242.n do
local k
k = _t242[_t243]
_t243 = _t243 + 1
do
self.room[k] = self[k]
end
end
end
end
_M.Run.into = function(self, q, f)
local o
o = self.room
if T(o) then
self:stash()
end
self:load(q)
f(q)
self:stash()
if (T(o) and (o ~= q)) then
self:load(o)
end
end
_M.Run.doorX = function(self, q, id)
local e
e = find(q.exits, function(x)
return (x.to == id)
end)
do
local _t244
if T(e) then
_t244 = e.x
else
_t244 = (q.len / 2)
end
return _t244
end
end
_M.Run.build = function(self)
local R, z, own, prev, ownN, fresh, step
R = self.R
z = self.z
self.gate = false
self.cid = 0
self.pid = 0
self.shapes = ARR({}, 0)
self.follow = nil
self.push = 0
self.lockT = 0
self:layout()
own = find(Object_keys(_M.D.SHAPES), function(k)
return (_M.D.SHAPES[k].zone == z.id)
end)
prev = nil
ownN = 0
do
local _t245 = ((not T(self.p.zones[z.id].boss)) or self.deep)
if not T(_t245) then
_t245 = self.re
end
fresh = _t245
end
step = function(a, b)
return (LT(a.c, b.c) and "r" or (LT(b.c, a.c) and "l" or (LT(a.r, b.r) and "d" or "u")))
end
do
local _t246, _t247 = ITER(self.rooms), 0
while _t247 < _t246.n do
local q
q = _t246[_t247]
_t247 = _t247 + 1
do
local K, big, T_, W, pick, plat, cont, nb, door
do
local _t248, _t249 = ITER(_M.KEEP), 0
while _t249 < _t248.n do
local k
k = _t248[_t249]
_t249 = _t249 + 1
do
q[k] = ARR({}, 0)
end
end
end
K = q.kind
big = ((((K == "fight") or (K == "ambush")) and LT(R(), 0.34)) and 2 or 1)
q.len = ((K == "boss") and 960 or ((K == "secret") and 460 or ((K == "start") and 560 or (120 + (500 * big)))))
q.gate = ((K == "boss") and fresh)
q.seed = I0((R() * 1000000))
self:load(q)
T_ = q.look
W = _M.PALETTE[T_]
pick = function(y)
local B, k
do
local _t252
if (T(q.goods) and LT(R(), 0.55)) then
local _t251 = _M.D.GOODS_BOX
local _t250 = q.goods[(LT(R(), 0.65) and 0 or 1)]
if not T(_t250) then
_t250 = q.goods[0]
end
_t252 = _t251[_t250]
else
_t252 = W.c
end
B = _t252
end
k = B[I0((R() * LEN(B)))]
do
return ((LT(y, 0) and (k == "car")) and "box" or k)
end
end
plat = function(x, y, w_, kind)
local o
o = OBJ({x = x, y = y, w = w_, kind = kind}, _K[47])
push(self.plats, o)
do
return o
end
end
cont = function(x, y, k, o)
return self:addCont(x, y, k, o)
end
nb = map(filter(self.links, function(l)
return ((l.a == q.id) or (l.b == q.id))
end), function(l)
local _t255 = l
local _t254 = self.rooms
local _t253
if (l.a == q.id) then
_t253 = l.b
else
_t253 = l.a
end
return OBJ({l = _t255, o = _t254[_t253]}, _K[48])
end)
door = function(o, hid)
return OBJ({x = 0, kind = "door", dir = step(q, o), to = o.id}, _K[49])
end
do
local _t256, _t257 = ITER(nb), 0
while _t257 < _t256.n do
local l, o
local _t258 = _t256[_t257]
l = _t258.l
o = _t258.o
_t257 = _t257 + 1
do
if ((not T(l.hid)) or (K == "secret")) then
local d
d = door(o)
if ((d.dir == "l") or (d.dir == "r")) then
d.x = ((d.dir == "l") and 34 or (q.len - 34))
push(self.exits, d)
else
if (K == "secret") then
d.x = 80
push(self.exits, d)
end
end
end
end
end
end
if (K == "start") then
push(self.exits, OBJ({x = 90, kind = "start"}, _K[50]))
end
if (K == "boss") then
push(self.exits, OBJ({x = (q.len - 60), kind = "end"}, _K[50]))
end
if (K == "boss") then
local bk
plat(230, (-92), 130, ((W.p[1] == "awning") and "crate" or W.p[1]))
plat(530, (-92), 130, ((W.p[1] == "awning") and "crate" or W.p[1]))
bk = z.boss
if T(self.dm.guest) then
local l
l = filter(map(filter(_M.D.ZONES, function(a)
return (not T(a.p2))
end), function(a)
return a.boss
end), function(a)
return (a ~= bk)
end)
bk = l[I0((R() * LEN(l)))]
end
if T(fresh) then
self.boss = self:spawn(bk, (T(self.first) and 780 or 620), 0, OBJ({boss = true}, _K[51]))
else
do
local _t259, _t260 = ITER(ARR({[0] = 480, (620)}, 2)), 0
while _t260 < _t259.n do
local x
x = _t259[_t260]
_t260 = _t260 + 1
do
self:spawn(_M.wpick(R, z.foes), x, 0, OBJ({elite = true}, _K[52])).rm = 1
end
end
end
end
cont((q.len - 170), 0, "safe")
if (not T(fresh)) then
cont((q.len - 250), 0, "locker")
end
if (not T(fresh)) then
q.need = true
end
else
if (K == "secret") then
do
local _t261, _t262 = ITER(_M.D.SECRETS[q.sec].c), 0
while _t262 < _t261.n do
local k, x
local _t263 = _t261[_t262]
k = _t263[0]
x = _t263[1]
_t262 = _t262 + 1
do
cont(x, 0, (((k == "box") and T(_M.zone1(self))) and "locker" or k))
end
end
end
else
local f, cnt
do
local i
i = 0
while true do
if not LT(i, big) then break end
do
local x0, pool, wantOwn, sh, Q, rich, cn
x0 = (80 + (i * 500))
pool = OBJ({}, nil)
do
local _t264 = Object_keys(_M.D.SHAPES)
for _t265 = 0, _t264.n - 1 do
local k = _t264[_t265]
do
if ((k ~= prev) and (k ~= own)) then
pool[k] = (T(_M.D.SHAPES[k].zone) and 0.45 or 1)
end
end
end
end
wantOwn = (((((K ~= "start") and (K ~= "exit")) and LT(ownN, 2)) and (prev ~= own)) and LT(R(), 0.34))
do
local _t267
if ((K == "start") or (K == "exit")) then
_t267 = (LT(R(), 0.5) and "low" or "open")
else
local _t266
if T(wantOwn) then
_t266 = own
else
_t266 = _M.wpick(R, pool)
end
_t267 = _t266
end
sh = _t267
end
Q = _M.D.SHAPES[sh]
prev = sh
if T(wantOwn) then
ownN = ownN + 1
end
push(self.shapes, sh)
rich = ((K == "store") or (K == "elite"))
do
local _t268, _t269 = ITER(Q.p), 0
while _t269 < _t268.n do
local x, y, w_, k
local _t270 = _t268[_t269]
x = _t270[0]
y = _t270[1]
w_ = _t270[2]
k = _t270[3]
_t269 = _t269 + 1
do
plat((x0 + x), y, w_, W.p[k]).line = ((T(Q.line) and (_M.D.ZONES[self.zi].theme == T_)) and 1 or 0)
end
end
end
cn = 0
do
local _t271, _t272 = ITER(Q.c), 0
while _t272 < _t271.n do
local x, y, k, pr, k2, p2
local _t273 = _t271[_t272]
x = _t273[0]
y = _t273[1]
k = _t273[2]
pr = _t273[3]
k2 = _t273[4]
p2 = _t273[5]
_t272 = _t272 + 1
do
if (T(rich) or (((pr == nil) or LT(R(), pr)) and (LT(cn, 1) or LT(R(), ((K == "fight") and 0.45 or 0.7))))) then
local kk
do
local _t274
if (T(k2) and LT(R(), p2)) then
_t274 = k2
else
_t274 = k
end
kk = _t274
end
cn = cn + 1
do
local _t276 = ((x0 + x) + ((y == 0) and ((R() - 0.5) * 24) or 0))
local _t277 = y
local _t275
if (kk == "a") then
_t275 = pick(y)
else
_t275 = kk
end
cont(_t276, _t277, _t275)
end
if (K == "start") then
do break end
end
end
end
end
end
end
i = i + 1
end
end
do
local _t278, _t279 = ITER(nb), 0
while _t279 < _t278.n do
local l, o
local _t280 = _t278[_t279]
l = _t280.l
o = _t280.o
_t279 = _t279 + 1
do
if (not T(l.hid)) then
local d
d = door(o)
if ((d.dir == "u") or (d.dir == "d")) then
d.x = self:doorAt(110, (q.len - 110))
push(self.exits, d)
end
end
end
end
end
if (K == "exit") then
push(self.exits, OBJ({x = self:doorAt(110, (q.len - 110)), kind = "mid"}, _K[50]))
end
do
local _t281, _t282 = ITER(nb), 0
while _t282 < _t281.n do
local l, o
local _t283 = _t281[_t282]
l = _t283.l
o = _t283.o
_t282 = _t282 + 1
do
if T(l.hid) then
local d, x
d = door(o)
do
local _t285
if (d.dir == "l") then
_t285 = self:doorAt(90, 240)
else
local _t284
if (d.dir == "r") then
_t284 = self:doorAt((q.len - 240), (q.len - 90))
else
_t284 = self:doorAt(110, (q.len - 110))
end
_t285 = _t284
end
x = _t285
end
do
local _t287 = self.props
local _t286 = self.pid
self.pid = _t286 + 1
push(_t287, OBJ({id = _t286, k = "crack", x = x, y = 0, w = 46, h = 88, hp = 3, used = 0, to = o.id, dir = d.dir}, _K[53]))
end
end
end
end
end
if (K == "elite") then
cont(self:freeX(120, (q.len - 120)), 0, "safe")
end
if (K == "store") then
cont(self:freeX(120, (q.len - 120)), 0, pick(0))
if (LT(0, self.zi) and LT(R(), 0.5)) then
cont(self:freeX(120, (q.len - 120)), 0, "locker")
end
end
if ((((K == "fight") or (K == "ambush")) or (K == "store")) and LT(R(), 0.3)) then
local ps, a
ps = filter(self.plats, function(a)
return (LT(a.y, (-100)) and LT(80, a.w))
end)
do
local _t288
if (TN(LEN(ps)) and LT(R(), 0.5)) then
_t288 = ps[I0((R() * LEN(ps)))]
else
_t288 = nil
end
a = _t288
end
do
local _t289
if T(a) then
_t289 = (a.x + (a.w * 0.5))
else
_t289 = self:freeX(110, (q.len - 110))
end
local _t291 = _t289
local _t290
if T(a) then
_t290 = a.y
else
_t290 = 0
end
cont(_t291, _t290, "stash", OBJ({hid = 1}, _K[54]))
end
end
f = ((z.dens * (0.95 + (R() * 0.7))) * Mpow(big, 0.6))
cnt = _M.clamp(((Mfloor(f) + (LT(R(), MOD(f, 1)) and 1 or 0)) + (T(self.first) and 0 or 1)), 1, 4)
if (K == "fight") then
q.need = true
do
local j
j = 0
while true do
if not LT(j, cnt) then break end
do
self:placeFoe(_M.wpick(R, z.foes), OBJ({}, nil))
end
j = j + 1
end
end
if ((LT(0, self.zi) and (not T(self.first))) and LT(R(), 0.3)) then
q.waves = 1
end
end
if (K == "elite") then
local e
q.need = true
e = self:placeFoe(_M.wpick(R, z.foes), OBJ({elite = true}, _K[52]))
e.mean = 1
e.dmg = (e.dmg * _M.C.elite.dmg)
do
e.max = Mround((e.max * _M.C.elite.hp))
local _t292 = e.max
e.hp = _t292
end
do
local j
j = (LT(0, self.zi) and 3 or 2)
while true do
if not LT(0, j) then break end
do
self:placeFoe(_M.wpick(R, z.foes), OBJ({}, nil))
end
j = j - 1
end
end
end
if (K == "ambush") then
q.need = true
q.amb = OBJ({n = Mmin(3, cnt), by = (LT(R(), 0.55) and "mid" or "search"), on = false, t = 0, pts = ARR({}, 0)}, _K[55])
end
end
end
do
local _t293, _t294 = ITER(slice(self.conts)), 0
while _t294 < _t293.n do
local c
c = _t293[_t294]
_t294 = _t294 + 1
do
if ((c.y == 0) and some(self.exits, function(e)
return ((((e.dir == "u") or (e.dir == "d")) or (e.kind ~= "door")) and (Mabs((e.x - c.x)) < 52))
end)) then
local x
self.conts = filter(self.conts, function(a)
return (a ~= c)
end)
x = self:freeX(110, (q.len - 110))
if ((not some(self.exits, function(e)
return (Mabs((e.x - x)) < 52)
end)) and (not some(self.conts, function(a)
return ((a.y == 0) and (Mabs((a.x - x)) < 46))
end))) then
c.x = x
push(self.conts, c)
end
end
end
end
end
if T(self.dm.empty) then
self.conts = filter(self.conts, function(c, i)
return ((c.k == "safe") or (MOD(i, 2) == 0))
end)
end
q.tot = LEN(self.conts)
self:stash()
end
end
end
self.room = nil
self:load(self.rooms[0])
self.room.visited = true
self.room.cleared = true
end
_M.Run.placeFoe = function(self, type_, o)
local R, q, onP, ps, a, x, e
R = self.R
q = self.room
onP = ((LT(R(), 0.25) and (type_ ~= "crawler")) and (type_ ~= "bloater"))
ps = filter(self.plats, function(a)
return LT(a.y, (-90))
end)
do
local _t295
if (T(onP) and TN(LEN(ps))) then
_t295 = ps[I0((R() * LEN(ps)))]
else
_t295 = nil
end
a = _t295
end
do
local _t296
if T(a) then
_t296 = (a.x + (a.w * (0.3 + (R() * 0.4))))
else
_t296 = 0
end
x = _t296
end
if (not T(a)) then
local b
b = (-1)
do
local i
i = 0
while true do
if not LT(i, 5) then break end
do
local c, s
c = (220 + (R() * (q.len - 440)))
do
local _t297 = ARR({}, 0)
EXT(_t297, map(self.exits, function(e)
return Mabs((e.x - c))
end))
EXT(_t297, map(self.foes, function(e)
return (Mabs((e.x - c)) * 1.6)
end))
s = MminV(UNPACK(_t297))
end
if LT(b, s) then
b = s
x = c
end
end
i = i + 1
end
end
end
do
local _t299 = type_
local _t300 = x
local _t298
if T(a) then
_t298 = a.y
else
_t298 = 0
end
e = self:spawn(_t299, _t300, _t298, o)
end
e.rm = 1
do
return e
end
end
_M.Run.gateX = function(self)
do
return (self.arena + (T(self.first) and 420 or 90))
end
end
_M.Run.left = function(self)
local n, a
n = 0
do
local _t301, _t302 = ITER(self.foes), 0
while _t302 < _t301.n do
local e
e = _t301[_t302]
_t302 = _t302 + 1
do
if ((T(e.rm) and (not T(e.dead))) and (not LT(0, e.charm))) then
n = n + 1
end
end
end
end
a = self.room.amb
do
local _t304 = n
local _t303
if ((T(a) and T(a.on)) and LT(0, a.t)) then
_t303 = a.n
else
_t303 = 0
end
return (_t304 + _t303)
end
end
_M.Run.canPass = function(self, e)
local q
if (e.kind ~= "door") then
do
return (not T(self.gate))
end
end
if T(self.gate) then
do
return false
end
end
q = self.room
do
return ((not T(q.hot)) or ((e.to == q.from) and (not (T(q.amb) and T(q.amb.on)))))
end
end
_M.Run.enter = function(self, id, quiet)
local a, q, p, pets, hunt, d, s, neu
a = self.room
q = self.rooms[id]
p = self.pl
pets = filter(self.foes, function(e)
return (LT(0, e.charm) and (not T(e.dead)))
end)
hunt = find(self.foes, function(e)
local _t305 = e.chaser
if T(_t305) then
_t305 = (not T(e.dead))
end
local _t306 = _t305
if T(_t306) then
_t306 = (not LT(0, e.charm))
end
return _t306
end)
self.foes = filter(self.foes, function(e)
return (((not T(e.dead)) and (not LT(0, e.charm))) and (e ~= hunt))
end)
self:stash()
self:load(q)
do
local _t307 = find(q.exits, function(e)
return (e.to == a.id)
end)
if not T(_t307) then
_t307 = q.exits[0]
end
d = _t307
end
p.x = ((d.dir == "l") and 88 or ((d.dir == "r") and (q.len - 88) or d.x))
if (d.dir == "l") then
p.dir = 1
else
if (d.dir == "r") then
p.dir = (-1)
end
end
p.y = 0
do
p.vy = 0
local _t308 = p.vy
p.vx = _t308
end
p.ground = true
p.plat = nil
do
p.drag = nil
local _t309 = p.drag
p.blink = _t309
local _t310 = p.blink
p.flurry = _t310
local _t311 = p.flurry
p.dash = _t311
local _t312 = p.dash
p.pass = _t312
local _t313 = p.pass
p.search = _t313
end
p.atkT = 0
p.dodgeT = 0
p.use = 0
p.bf = OBJ({}, nil)
p.inv = Mmax(p.inv, 0.7)
self:clear2()
self.shots = ARR({}, 0)
self.bombs = ARR({}, 0)
self.haz = ARR({}, 0)
self.traps = ARR({}, 0)
self.turrets = ARR({}, 0)
self.pulls = nil
self.after = nil
self.near = nil
self.nearExit = nil
self.view = nil
self.push = 0
s = self.rs
s.px = nil
if (self.rule.id == "cart") then
s.cart = nil
s.d = 0
s.cd = Mmax(s.cd, 6)
end
do
local _t314, _t315 = ITER(self.foes), 0
while _t315 < _t314.n do
local e
e = _t314[_t315]
_t315 = _t315 + 1
do
if (not T(e.boss)) then
e.aware = false
e.st = (T(e.b.lurk) and "lurk" or "idle")
e.sus = 0
e.atk = nil
e.hitT = 0
e.lure = 0
end
end
end
end
do
local _t316, _t317 = ITER(pets), 0
while _t317 < _t316.n do
local e
e = _t316[_t317]
_t317 = _t317 + 1
do
e.x = _M.clamp((p.x - (p.dir * 40)), 20, (q.len - 24))
e.y = 0
e.vy = 0
e.plat = nil
push(self.foes, e)
end
end
end
if T(hunt) then
self.follow = OBJ({t = 1.8, e = hunt, x = d.x, id = id}, _K[56])
end
neu = (not T(q.visited))
q.visited = true
q.t = 0
if neu then
self.log.rooms = (OR(self.log.rooms, 1) + 1)
if (q.kind == "secret") then
self.log.secret = (OR(self.log.secret, 0) + 1)
self:dex("secret", q.sec)
end
if (self.minor == "ward") then
self:shield(0.14)
end
end
if ((T(q.need) and (not T(q.cleared))) and (not T(q.amb))) then
q.hot = true
end
if T(q.hot) then
q.from = a.id
end
if (not T(quiet)) then
self:emit("room", OBJ({id = id, neu = neu, name = q.name, kind = q.kind, dir = d.dir, n = self:left()}, _K[57]))
end
end
_M.Run.known = function(self, id)
local q
q = self.rooms[id]
do
local _t321 = q.visited
if not T(_t321) then
_t321 = some(self.links, function(l)
local _t320 = ((not T(l.hid)) and ((l.a == id) or (l.b == id)))
if _t320 then
local _t319 = self.rooms
local _t318
if (l.a == id) then
_t318 = l.b
else
_t318 = l.a
end
_t320 = _t319[_t318].visited
end
return _t320
end)
end
return _t321
end
end
_M.Run.path = function(self, id, all)
local from, prev, q
from = self.room.id
if (id == from) then
do
return ARR({}, 0)
end
end
do
local _t322 = OBJ({}, nil)
_t322[from] = from
prev = _t322
end
q = ARR({[0] = from}, 1)
while true do
if not TN(LEN(q)) then break end
do
local c
c = shift(q)
do
local _t323, _t324 = ITER(self.links), 0
while _t324 < _t323.n do
local l
l = _t323[_t324]
_t324 = _t324 + 1
repeat
do
local o
if (T(l.hid) or ((l.a ~= c) and (l.b ~= c))) then
do break end
end
do
local _t325
if (l.a == c) then
_t325 = l.b
else
_t325 = l.a
end
o = _t325
end
if (prev[o] ~= nil) then
do break end
end
if (((o ~= id) and (not T(all))) and (((not T(self.rooms[o].visited)) or T(self.rooms[o].hot)) or (T(self.rooms[o].need) and (not T(self.rooms[o].cleared))))) then
do break end
end
prev[o] = c
if (o == id) then
local r, x
r = ARR({}, 0)
x = id
while true do
if not (x ~= from) then break end
do
unshift(r, x)
x = prev[x]
end
end
do
return r
end
end
push(q, o)
end
until true
end
end
end
end
do
return nil
end
end
_M.Run.canTravel = function(self, id)
local w_
if (((((T(self.over) or T(self.gate)) or T(self.room.hot)) or (id == self.room.id)) or (not T(self:known(id)))) or some(self.foes, function(e)
local _t326 = e.aware
if T(_t326) then
_t326 = (not T(e.dead))
end
local _t327 = _t326
if T(_t327) then
_t327 = (not T(e.boss))
end
local _t328 = _t327
if T(_t328) then
_t328 = (not LT(0, e.charm))
end
return _t328
end)) then
do
return 0
end
end
w_ = self:path(id)
do
return (T(w_) and LEN(w_) or 0)
end
end
_M.Run.travel = function(self, id)
local n, w_
n = self:canTravel(id)
if (not T(n)) then
do
return false
end
end
w_ = self:path(id)
self.time = (self.time - (Mmax(0, (n - 1)) * _M.D.TRAVEL))
forEach(w_, function(r, i)
return self:enter(r, LT(i, (LEN(w_) - 1)))
end)
do
return true
end
end
_M.Run.spring = function(self, n)
local q, p, a
q = self.room
p = self.pl
do
local _t330 = q.amb
if not T(_t330) then
q.amb = OBJ({n = n}, _K[58])
local _t329 = q.amb
_t330 = _t329
end
a = _t330
end
a.on = true
a.n = n
do
a.t0 = _M.D.AMBUSH
local _t331 = a.t0
a.t = _t331
end
a.pts = ARR({}, 0)
if (not T(q.hot)) then
q.hot = true
q.from = nil
end
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
local s, x
s = (TN(MOD(i, 2)) and (-1) or 1)
x = (p.x + ((s * p.dir) * ((165 + (i * 38)) + (self.R() * 40))))
if (LT(x, 60) or LT((self.len - 60), x)) then
x = (p.x - ((s * p.dir) * (165 + (i * 38))))
end
push(a.pts, OBJ({x = _M.clamp(x, 50, (self.len - 50)), type = _M.wpick(self.R, self.z.foes)}, _K[59]))
end
i = i + 1
end
end
self:emit("ambush", OBJ({n = n, wave = (not (not T(q.wave))), pts = a.pts}, _K[60]))
end
_M.Run.stepRoom = function(self, dt)
local q, p, a
if T(self.dojo) then
do return end
end
q = self.room
p = self.pl
a = q.amb
q.t = (q.t + dt)
if LT(0, self.lockT) then
self.lockT = (self.lockT - dt)
end
do
local _t333 = T(self.follow)
if _t333 then
self.follow.t = (self.follow.t - dt)
local _t332 = self.follow.t
_t333 = LE(_t332, 0)
end
if _t333 then
local f
f = self.follow
self.follow = nil
if ((not T(self.gate)) and (f.id == q.id)) then
f.e.x = _M.clamp(f.x, 20, (self.len - 24))
f.e.y = 0
f.e.vy = 0
f.e.plat = nil
f.e.aware = true
f.e.st = "chase"
f.e.atkCd = 0.6
push(self.foes, f.e)
self:emit("chaser", OBJ({x = f.e.x, y = (-f.e.h)}, _K[61]))
else
if (not T(self.gate)) then
f.t = 1.2
f.id = q.id
f.x = q.exits[0].x
self.follow = f
end
end
end
end
do
local _t336 = (((T(a) and (not T(a.on))) and (not T(q.cleared))) and LT(0.7, q.t))
if _t336 then
local _t335
if (a.by == "mid") then
_t335 = (Mabs((p.x - (self.len / 2))) < 90)
else
local _t334 = p.search
if T(_t334) then
_t334 = LT(0.45, p.search.prog)
end
_t335 = _t334
end
_t336 = T(_t335)
end
if _t336 then
p.search = nil
self:spring(a.n)
end
end
do
local _t338 = ((T(a) and T(a.on)) and LT(0, a.t))
if _t338 then
a.t = (a.t - dt)
local _t337 = a.t
_t338 = LE(_t337, 0)
end
if _t338 then
a.on = false
a.done = true
do
local _t339, _t340 = ITER(a.pts), 0
while _t340 < _t339.n do
local s
s = _t339[_t340]
_t340 = _t340 + 1
do
local heavy, e
heavy = (((s.type == "bloater") or (s.type == "riot")) or (s.type == "crawler"))
e = self:spawn(s.type, s.x, (T(heavy) and 0 or (-270)), OBJ({aware = true}, _K[62]))
e.rm = 1
e.atkCd = 0.75
e.ground = heavy
e.dir = _M.sign((p.x - e.x))
self:emit("burst", OBJ({x = s.x, up = (not T(heavy))}, _K[63]))
end
end
end
a.n = 0
end
end
if ((T(q.hot) and (not (T(a) and T(a.on)))) and (self:left() == 0)) then
if LT(0, q.waves) then
q.waves = q.waves - 1
q.wave = true
self:spring((1 + (LT(self.R(), 0.5) and 1 or 0)))
else
q.hot = false
q.cleared = true
self.pl.stam = self.st.stam
self:emit("clear", OBJ({x = p.x, y = p.y, left = LEN(filter(self.conts, function(c)
return ((not T(c.done)) and (not T(c.hid)))
end))}, _K[64]))
self:gainXp((_M.D.CLEAR_XP * (1 + (0.09 * (self.elv - 1)))), p.x, (p.y - 60))
self:heal((self.st.hp * _M.D.CLEAR_HEAL), true)
end
end
if (not T(q.hot)) then
do
local _t341, _t342 = ITER(self.conts), 0
while _t342 < _t341.n do
local c
c = _t341[_t342]
_t342 = _t342 + 1
do
if ((T(c.hid) and (Mabs((c.x - p.x)) < 62)) and (Mabs((c.y - p.y)) < 12)) then
c.hid = 0
self:emit("found", OBJ({x = c.x, y = c.y}, _K[61]))
end
end
end
end
end
end
_M.Run.freeX = function(self, a, b, wide)
local best, bs
best = ((a + b) / 2)
bs = (-1)
do
local i
i = 0
while true do
if not LT(i, 24) then break end
do
local x, s
x = (a + (((b - a) * i) / 23))
s = 220
do
local _t343, _t344 = ITER(self.conts), 0
while _t344 < _t343.n do
local c
c = _t343[_t344]
_t344 = _t344 + 1
do
if LT((-20), c.y) then
s = Mmin(s, Mabs((c.x - x)))
end
end
end
end
do
local _t345, _t346 = ITER(self.exits), 0
while _t346 < _t345.n do
local q
q = _t345[_t346]
_t346 = _t346 + 1
do
s = Mmin(s, (Mabs((q.x - x)) * 0.55))
end
end
end
do
local _t347, _t348 = ITER(self.props), 0
while _t348 < _t347.n do
local q
q = _t347[_t348]
_t348 = _t348 + 1
do
s = Mmin(s, (Mabs((q.x - x)) * 0.8))
end
end
end
do
local _t349, _t350 = ITER(self.wires), 0
while _t350 < _t349.n do
local q
q = _t349[_t350]
_t350 = _t350 + 1
do
s = Mmin(s, Mabs((q.x - x)))
end
end
end
if T(wide) then
do
local _t351, _t352 = ITER(self.plats), 0
while _t352 < _t351.n do
local q
q = _t351[_t352]
_t352 = _t352 + 1
do
s = Mmin(s, (MmaxV((q.x - x), ((x - q.x) - q.w), 0) * 1.4))
end
end
end
end
s = (s + (self.R() * 4))
if LT(bs, s) then
bs = s
best = x
end
end
i = i + 1
end
end
do
return best
end
end
_M.Run.doorAt = function(self, a, b)
local best, bs
best = a
bs = (-1)
do
local i
i = 0
while true do
if not LE(i, 30) then break end
do
local x, d, c, s
x = (a + (((b - a) * i) / 30))
d = 999
c = 60
do
local _t353, _t354 = ITER(self.exits), 0
while _t354 < _t353.n do
local e
e = _t353[_t354]
_t354 = _t354 + 1
do
d = Mmin(d, Mabs((e.x - x)))
end
end
end
do
local _t355, _t356 = ITER(self.plats), 0
while _t356 < _t355.n do
local q
q = _t355[_t356]
_t356 = _t356 + 1
do
if LT((-130), q.y) then
c = Mmin(c, MmaxV((q.x - x), ((x - q.x) - q.w), 0))
end
end
end
end
s = (((Mmin(d, 96) * 5) + c) + (self.R() * 20))
if LT(bs, s) then
bs = s
best = x
end
end
i = i + 1
end
end
do
return best
end
end
_M.Run.addCont = function(self, x, y, k, o)
local c
do
local _t358 = x
local _t359 = y
local _t360 = k
local _t357 = self.cid
self.cid = _t357 + 1
c = Object_assign(OBJ({x = _t358, y = _t359, k = _t360, done = false, prog = 0, id = _t357, room = self.room.id}, _K[65]), o)
end
push(self.conts, c)
do
return c
end
end
_M.Run.spread = function(self, n, ok)
local l
l = map(sort(map(filter(self.rooms, function(q)
return ((not includes(ARR({[0] = "start", "exit", "secret", ("boss")}, 4), q.kind)) and ((not T(ok)) or ok(q)))
end), function(q)
return ARR({[0] = q, (self.R())}, 2)
end), function(a, b)
return (a[1] - b[1])
end), function(a)
return a[0]
end)
do
return slice(l, 0, n)
end
end
_M.Run.placeRule = function(self)
local r, s, X
r = self.rule
s = self.rs
X = function(w_)
return self:freeX(120, (self.len - 120), w_)
end
if (r.id == "alarm") then
do
local _t361, _t362 = ITER(self:spread(2, function(a)
return (a.kind == "fight")
end)), 0
while _t362 < _t361.n do
local q
q = _t361[_t362]
_t362 = _t362 + 1
do
self:into(q, function()
local _t364 = self.props
local _t363 = self.pid
self.pid = _t363 + 1
return push(_t364, Object_assign(OBJ({id = _t363, x = X(), y = 0, used = 0}, _K[66]), ((q.look == "alley") and OBJ({k = "car", w = 104, h = 52}, _K[67]) or OBJ({k = "radio", w = 60, h = 62}, _K[67]))))
end)
end
end
end
end
if (r.id == "rack") then
do
local _t365, _t366 = ITER(self:spread(3, function(a)
return a.need
end)), 0
while _t366 < _t365.n do
local q
q = _t365[_t366]
_t366 = _t366 + 1
do
self:into(q, function()
local _t368 = self.props
local _t367 = self.pid
self.pid = _t367 + 1
return push(_t368, OBJ({id = _t367, k = "rack", x = X(true), y = 0, w = 40, h = 150, hp = 2, used = 0}, _K[68]))
end)
end
end
end
if (not T(self.mini)) then
self:into(find(self.rooms, function(q)
return (q.kind == "boss")
end), function()
local _t370 = self.props
local _t369 = self.pid
self.pid = _t369 + 1
return push(_t370, OBJ({id = _t369, k = "rack", x = 450, y = 0, w = 40, h = 150, hp = 2, used = 0}, _K[68]))
end)
end
end
if (r.id == "cart") then
s.cd = r.first
end
if ((r.id == "dark") or (r.id == "gust")) then
s.cd = r.every
end
if (r.id == "wire") then
forEach(self:spread(3), function(q, i)
return self:into(q, function()
return push(self.wires, OBJ({x = X(true), low = (i ~= 1), done = false}, _K[69]))
end)
end)
self:into(find(self.rooms, function(q)
return (q.kind == "exit")
end), function()
self.armory = self:addCont(X(), 0, "armory")
local _t371 = self.armory
return _t371
end)
end
end
_M.Run.placeOrder = function(self, opt)
local f, fee, up, o, put
f = opt.order
if (not T(f)) then
do return end
end
fee = OBJ({parts = _M.D.ORDER_FEE[self.zi]}, _K[18])
up = ((not (not T(opt.up))) and _M.E.canPay(self.p, fee))
if T(up) then
_M.E.pay(self.p, fee)
end
do
self.order = OBJ({id = f.id, star = f.star, mat = f.mat, need = f.need, n = 0, up = up, done = false, broken = false, hits = 0, pts = ARR({}, 0)}, _K[70])
local _t372 = self.order
o = _t372
end
put = function(q, k, high)
return self:into(q, function()
local ps
ps = (T(high) and filter(self.plats, function(a)
return (LT(a.y, (-50)) and LT((-160), a.y))
end) or ARR({}, 0))
do
local _t373, _t374 = ITER(ps), 0
while _t374 < _t373.n do
local c
c = _t373[_t374]
_t374 = _t374 + 1
do
do
local _t375, _t376 = ITER(ARR({[0] = 0.8, 0.2, (0.5)}, 3)), 0
while _t376 < _t375.n do
local m
m = _t375[_t376]
_t376 = _t376 + 1
do
local x
x = (c.x + (c.w * m))
if (not some(self.conts, function(d)
return ((d.y == c.y) and (Mabs((d.x - x)) < 44))
end)) then
push(o.pts, self:addCont(x, c.y, k))
do return end
end
end
end
end
end
end
end
push(o.pts, self:addCont(self:freeX(120, (self.len - 120)), 0, k))
end)
end
if (f.id == "parcel") then
forEach(self:spread(2), function(q, i)
return put(q, "mailbox", i)
end)
end
if (f.id == "relay") then
forEach(self:spread(3), function(q)
return put(q, "relay")
end)
end
if (f.id == "bounty") then
local l
l = sort(filter(self.rooms, function(q)
return ((q.kind == "elite") or (q.kind == "fight"))
end), function(a, b)
local _t377 = ((b.kind == "elite") - (a.kind == "elite"))
if not T(_t377) then
_t377 = (b.c - a.c)
end
return _t377
end)
self:into(l[0], function()
local e, k
do
local _t378 = find(self.foes, function(q)
return q.elite
end)
if not T(_t378) then
_t378 = self.foes[0]
end
e = _t378
end
k = (T(e.elite) and 1.5 or 3.15)
if (not T(e.elite)) then
e.elite = true
e.dmg = (e.dmg * 1.55)
e.xp = Mround((e.xp * 2.6))
self:trait(e)
end
do
e.max = Mround((e.max * k))
local _t379 = e.max
e.hp = _t379
end
e.tag = _M.D.BOUNTY[self.z.id]
e.room = l[0].id
o.foe = e
end)
end
end
_M.Run.placeEvent = function(self)
local ks, q
ks = Object_keys(_M.D.EVENTS)
if (T(self.first) or LT(_M.D.EVENT_RATE, self.R())) then
do return end
end
q = self:spread(1, function(a)
return (a.kind ~= "elite")
end)[0]
if T(q) then
self:into(q, function()
return self:addCont(self:freeX(120, (self.len - 120)), 0, "event", OBJ({ev = ks[I0((self.R() * LEN(ks)))]}, _K[71]))
end)
end
end
_M.Run.calc = function(self)
local J, s
self.uq = OBJ({}, nil)
self.pk = OBJ({}, nil)
do
local _t380 = Object_keys(self.cp.eq)
for _t381 = 0, _t380.n - 1 do
local k = _t380[_t381]
do
local g
g = _M.E.gearOf(self.cp, k)
if (T(g) and T(_M.D.PERK[g.base])) then
local as
self.pk[g.base] = 1
as = _M.D[_M.E.SLOTS[k]][g.base].as
if T(as) then
self.pk[as] = 1
end
end
end
end
end
do
local _t382 = Object_keys(self.cp.eq)
for _t383 = 0, _t382.n - 1 do
local k = _t382[_t383]
do
local u
u = _M.E.uniqOf(self.cp, k)
if T(u) then
self.uq[u] = 1
end
end
end
end
J = self.cp.jobs
do
local _t385 = _M.D.MOVES
local _t384 = J[0]
if T(_t384) then
_t384 = _M.D.JOBS[J[0]].move
end
self.mv = _t385[OR(_t384, "base")]
end
do
local _t386 = J[1]
if T(_t386) then
_t386 = _M.D.JOBS[J[1]].twist
end
local _t387 = _t386
if not T(_t387) then
_t387 = OBJ({}, nil)
end
self.tw = _t387
end
s = _M.E.stats(self.cp)
if T(self.mod.atk) then
s.atk = (s.atk * self.mod.atk)
end
if T(self.mod.spd) then
s.spd = (s.spd * self.mod.spd)
end
do
local P, w_, g
P = self.cp
w_ = _M.E.gearOf(P, "melee")
g = _M.E.gearOf(P, "gun")
do
local _t388
if T(w_) then
_t388 = _M.E.armMul(P, s, w_)
else
_t388 = 1
end
self.km = _t388
end
do
local _t389
if T(g) then
_t389 = _M.E.armMul(P, s, g)
else
_t389 = 1
end
self.kg = _t389
end
self.ks = Mmax(self.km, self.kg)
do
local _t390
if T(w_) then
_t390 = _M.D.CLS[w_.base]
else
_t390 = "blunt"
end
self.cls = _t390
end
self.ml = OBJ({blade = _M.E.msLv(P, "blade"), blunt = _M.E.msLv(P, "blunt"), gun = _M.E.msLv(P, "gun")}, _K[3])
self.T = P.tree
self.minor = P.minor
self.stars = OBJ({}, nil)
end
do
return s
end
end
_M.Run.orderTick = function(self, kind, n)
local o
o = self.order
if (((not T(o)) or (o.id ~= kind)) or T(o.done)) then
do return end
end
o.n = Mmin(o.need, (o.n + n))
if LE(o.need, o.n) then
o.done = true
self:emit("order", OBJ({done = 1}, _K[72]))
else
if (kind ~= "night") then
self:emit("order", OBJ({n = o.n, need = o.need}, _K[73]))
end
end
end
_M.Run.orderStock = function(self)
local o, was
o = self.order
if ((not T(o)) or (o.id ~= "stock")) then
do return end
end
o.n = (OR(self.bag[o.mat], 0) + OR(self.free[o.mat], 0))
was = o.done
o.done = LE(o.need, o.n)
if (T(o.done) and (not T(was))) then
self:emit("order", OBJ({done = 1}, _K[72]))
end
end
_M.Run.orderStar = function(self)
local o
o = self.order
do
return Mmax(0, Mmin(4, ((o.star + (T(o.up) and 1 or 0)) - (T(o.broken) and 1 or 0))))
end
end
_M.Run.payOrder = function(self)
local p, W, R, slot, rar, g, xp, up
p = self.p
W = _M.D.ORDER_REWARD[self:orderStar()]
R = self.R
slot = _M.E.rollSlot(R)
rar = Mmax(W.gear, ((T(W.mw) and LT(R(), W.mw)) and 3 or _M.E.rollRarity(R, self.st.luck, 0.6)))
g = _M.E.makeGear(p, R, slot, nil, rar, ((self.elv + 0.5) + (R() * 1.5)))
push(p.gear, g)
_M.E.dexGear(p, g)
xp = Mround((_M.E.xpNeed(p.lv) * W.xp))
self.log.xp = (self.log.xp + xp)
up = _M.E.addXp(p, xp)
self.log.levels = (self.log.levels + up)
if T(W.reroll) then
p.rerolls = (p.rerolls + W.reroll)
end
if T(W.ammo) then
p.mats.ammo = (p.mats.ammo + W.ammo)
end
do
return OBJ({g = g, xp = xp, up = up, reroll = OR(W.reroll, 0), ammo = OR(W.ammo, 0)}, _K[74])
end
end
_M.Run.rawHit = function(self, e, dmg)
if (T(e.dead) or LT(0, e.down)) then
do return end
end
dmg = Mmax(1, Mround(dmg))
e.hp = (e.hp - dmg)
e.flash = 0.12
self.log.dmgDealt = (self.log.dmgDealt + dmg)
self:emit("hit", OBJ({x = e.x, y = (e.y - (e.h * 0.6)), dmg = dmg, src = "rule", id = e.id, boss = e.boss}, _K[75]))
if LE(e.hp, 0) then
self:kill(e, OBJ({}, nil))
end
end
_M.Run.hitProp = function(self, q, d)
local r
if T(q.used) then
do return end
end
r = self.rule
if (q.k == "iv") then
q.wob = 0.25
do
q.hp = q.hp - 1
local _t391 = q.hp
if (_t391 <= 0) then
local b
q.used = 1
q.gone = 1
self:emit("ivBreak", OBJ({x = q.x, y = (-50)}, _K[61]))
b = q.by
if ((not T(b.dead)) and (not some(self.props, function(o)
return ((o.k == "iv") and (not T(o.used)))
end))) then
b.stagger = Mmax(b.stagger, _M.D.BOSS_MOVES.drip.stun)
b.atk = nil
b.ch = false
b.st = "chase"
self:emit("break", OBJ({x = b.x, y = (b.y - b.h)}, _K[61]))
end
else
self:emit("wobble", OBJ({x = q.x, y = (-50)}, _K[61]))
end
end
do return end
end
if (q.k == "crack") then
if T(self.room.hot) then
q.wob = 0.2
do return end
end
q.wob = 0.25
do
q.hp = q.hp - 1
local _t392 = q.hp
if (_t392 > 0) then
self:emit("crackHit", OBJ({x = q.x, y = (-44), n = q.hp}, _K[76]))
do return end
end
end
q.used = 1
q.gone = 1
push(self.exits, OBJ({x = q.x, kind = "door", dir = q.dir, to = q.to, secret = 1}, _K[77]))
do
local _t393, _t394 = ITER(self.links), 0
while _t394 < _t393.n do
local l
l = _t393[_t394]
_t394 = _t394 + 1
do
if (T(l.hid) and ((l.a == q.to) or (l.b == q.to))) then
l.hid = false
end
end
end
end
self:emit("secret", OBJ({x = q.x, y = (-44)}, _K[61]))
do return end
end
if ((q.k == "car") or (q.k == "radio")) then
q.used = 1
q.ring = r.dur
self.log.rule = self.log.rule + 1
do
local _t395, _t396 = ITER(self.foes), 0
while _t396 < _t395.n do
local e
e = _t395[_t396]
_t396 = _t396 + 1
do
if ((((not T(e.dead)) and (not T(e.boss))) and (not T(e.charm))) and LT(Mabs((e.x - q.x)), r.r)) then
e.lure = r.dur
e.lureX = q.x
e.aware = false
e.st = "idle"
e.sus = 0
end
end
end
end
self:emit("carAlarm", OBJ({x = q.x, y = (q.y - 50), r = r.r, k = q.k}, _K[78]))
else
if (q.k == "rack") then
q.wob = 0.25
do
q.hp = q.hp - 1
local _t397 = q.hp
if (_t397 <= 0) then
self:tip(q, d)
else
self:emit("wobble", OBJ({x = q.x, y = ((-q.h) * 0.6)}, _K[61]))
end
end
end
end
end
_M.Run.tip = function(self, q, d)
q.used = 1
q.tilt = self.rule.delay
q.fd = d
self.log.rule = self.log.rule + 1
self:emit("tilt", OBJ({x = q.x, y = (-q.h)}, _K[61]))
end
_M.Run.hitProps = function(self, test, d)
do
local _t398, _t399 = ITER(self.props), 0
while _t399 < _t398.n do
local q
q = _t398[_t399]
_t399 = _t399 + 1
do
if ((not T(q.used)) and T(test(q))) then
do
local _t401 = q
local _t400 = d
if not T(_t400) then
_t400 = _M.sign((q.x - self.pl.x))
end
self:hitProp(_t401, _t400)
end
end
end
end
end
end
_M.Run.stepRule = function(self, dt)
local r, s, p, ui, say
r = self.rule
s = self.rs
p = self.pl
ui = nil
say = function(text, n, warn)
ui = OBJ({text = text, n = n, warn = warn}, _K[79])
local _t402 = ui
return _t402
end
if (r.id == "alarm") then
do
local _t403, _t404 = ITER(self.props), 0
while _t404 < _t403.n do
local q
q = _t403[_t404]
_t404 = _t404 + 1
do
if LT(0, q.ring) then
q.ring = (q.ring - dt)
do
local _t405
if some(self.foes, function(e)
return (LT(0, e.lure) and (not T(e.dead)))
end) then
_t405 = r.on
else
_t405 = r.none
end
say(_t405, Mceil(q.ring), 0)
end
end
end
end
end
else
if (r.id == "rack") then
local b
b = self.boss
do
local _t406, _t407 = ITER(self.props), 0
while _t407 < _t406.n do
local q
q = _t406[_t407]
_t407 = _t407 + 1
do
if LT(0, q.wob) then
q.wob = (q.wob - dt)
end
if (((((((not T(q.used)) and T(b)) and T(self.gate)) and (not T(b.dead))) and (b.st == "act")) and (b.atk == "charge")) and (Mabs((b.x - q.x)) < 34)) then
self:tip(q, b.dir)
b.stagger = r.boss
b.t = 0
self:emit("crash", OBJ({x = b.x, y = 0}, _K[61]))
end
if LT(0, q.tilt) then
q.tilt = (q.tilt - dt)
say(r.warnText, 0, 1)
if LE(q.tilt, 0) then
q.fallen = 1
s.say = 1.2
do
local _t408, _t409 = ITER(self.foes), 0
while _t409 < _t408.n do
local e
e = _t408[_t409]
_t409 = _t409 + 1
repeat
do
local dx
dx = ((e.x - q.x) * q.fd)
if ((((T(e.dead) or LT(0, e.charm)) or (dx < (-20))) or LT((r.reach + (e.w / 2)), dx)) or LT(e.y, (-150))) then
do break end
end
self:hitFoe(e, (self:wdmg() * r.mul), OBJ({poise = 40, src = "echo", stun = r.stun}, _K[80]))
if ((T(e.boss) and T(self.gate)) and (not T(e.dead))) then
e.stagger = Mmax(e.stagger, r.boss)
e.atk = nil
e.st = "chase"
end
end
until true
end
end
do
local i
i = 0
while true do
if not LT(i, 2) then break end
do
self:dropMat((q.x + (q.fd * (50 + (i * 40)))), (-30), "food", 1)
end
i = i + 1
end
end
self:noise(q.x, 200)
self:emit("rackDown", OBJ({x = (q.x + (q.fd * 70)), y = 0}, _K[61]))
end
end
end
end
end
if LT(0, s.say) then
s.say = (s.say - dt)
say(r.on, 0, 0)
end
else
if (r.id == "cart") then
if (not T(s.cart)) then
s.cd = (s.cd - dt)
if (LE(s.cd, r.warn) and (not T(s.d))) then
s.d = (LT(self.R(), 0.5) and 1 or (-1))
self:emit("cartWarn", OBJ({d = s.d}, _K[81]))
end
if LE(s.cd, r.warn) then
say("정비차", Mmax(1, Mceil(s.cd)), 1)
else
if LT(s.cd, 7) then
say("정비차", Mceil(s.cd), 0)
end
end
if LE(s.cd, 0) then
s.cart = OBJ({x = (LT(0, s.d) and (-r.w) or self.len), d = s.d}, _K[82])
s.hit = NewSet()
s.pl = false
self.log.rule = self.log.rule + 1
self:emit("cartGo", OBJ({d = s.d}, _K[81]))
end
else
local c, a, b
c = s.cart
c.x = (c.x + ((c.d * r.v) * dt))
say("정비차", 0, 1)
a = c.x
b = (c.x + r.w)
do
local _t410, _t411 = ITER(self.foes), 0
while _t411 < _t410.n do
local e
e = _t410[_t411]
_t411 = _t411 + 1
do
if ((((((((not T(e.dead)) and (not LT(0, e.charm))) and (not has(s.hit, e.id))) and LT((-r.h), e.y)) and LT(a, e.x)) and LT(e.x, b)) and (Mabs((e.x - p.x)) < 600)) and (not (T(e.boss) and (not T(self.gate))))) then
add(s.hit, e.id)
do
local _t415 = e
local _t414 = e.max
local _t413
if T(e.boss) then
_t413 = r.bossPct
else
local _t412
if T(e.elite) then
_t412 = r.elite
else
_t412 = r.foe
end
_t413 = _t412
end
self:rawHit(_t415, (_t414 * _t413))
end
if (not T(e.dead)) then
e.stagger = Mmax(e.stagger, 1.1)
e.aware = true
e.st = "chase"
e.atk = nil
if (not T(e.boss)) then
e.vy = (-300)
e.ground = false
e.vx = (c.d * 160)
end
end
end
end
end
end
if ((((not T(s.pl)) and LT((-r.h), p.y)) and LT(a, (p.x + 8))) and LT((p.x - 8), b)) then
local roll
do
local _t416 = (LT(0.04, p.dodgeT) or p.dash)
if not T(_t416) then
_t416 = p.blink
end
roll = _t416
end
if T(self:hurt((self.st.hp * r.pl), a, "cart", OBJ({min = 1}, _K[83]))) then
s.pl = true
self.log.ruleHit = self.log.ruleHit + 1
p.vy = (-300)
p.vx = (c.d * 200)
p.ground = false
else
if T(roll) then
s.pl = true
end
end
end
if (LT((self.len + 60), c.x) or LT(c.x, ((-r.w) - 60))) then
s.cart = nil
s.d = 0
s.cd = r.every
end
end
else
if (r.id == "dark") then
if T(self.gate) then
s.dark = 0
s.cd = r.every
else
if LT(0, s.dark) then
s.dark = (s.dark - dt)
say("정전", Mceil(s.dark), 0)
do
local _t417, _t418 = ITER(self.foes), 0
while _t418 < _t417.n do
local e
e = _t417[_t418]
_t418 = _t418 + 1
do
if ((((((((not T(e.dead)) and (not T(e.boss))) and (not LT(0, e.charm))) and (not T(e.chaser))) and T(e.aware)) and ((e.st == "chase") or (e.st == "rec"))) and (not LT(0, e.hitT))) and LT(r.lose, Mabs((e.x - p.x)))) then
e.aware = false
e.st = "idle"
e.sus = 0
e.t = 1
end
end
end
end
if LE(s.dark, 0) then
s.dark = 0
s.cd = r.every
self:emit("lightsOn")
end
else
s.cd = (s.cd - dt)
if LE(s.cd, r.warn) then
if (not T(s.w)) then
s.w = 1
self:emit("flicker")
end
say("불이 깜박인다", 0, 1)
end
if LE(s.cd, 0) then
s.w = 0
s.dark = r.dur
self.log.rule = self.log.rule + 1
self:emit("lightsOff")
end
end
end
else
if (r.id == "wire") then
local x0, mv
do
local _t419
if (s.px == nil) then
_t419 = p.x
else
_t419 = s.px
end
x0 = _t419
end
mv = (p.x - x0)
if ((((TN(mv) and (Mabs(mv) < 24)) and (not LT(0, p.dodgeT))) and (not T(p.dash))) and (not T(p.blink))) then
do
local _t420, _t421 = ITER(self.wires), 0
while _t421 < _t420.n do
local w_
w_ = _t420[_t421]
_t421 = _t421 + 1
do
do
local _t423 = ((not T(w_.done)) and (((x0 - w_.x) * (p.x - w_.x)) <= 0))
if _t423 then
local _t422
if T(w_.low) then
_t422 = LT((-26), p.y)
else
_t422 = (LT(p.y, (-22)) and LT((-84), p.y))
end
_t423 = _t422
end
if _t423 then
w_.done = true
self.log.ruleHit = self.log.ruleHit + 1
if (not T(s.trip)) then
s.trip = true
if (not T(self.armory.done)) then
self.armory.lock = true
end
end
self:emit("wire", OBJ({x = w_.x, y = (T(w_.low) and (-20) or (-84))}, _K[61]))
do
local _t424, _t425 = ITER(self.foes), 0
while _t425 < _t424.n do
local e
e = _t424[_t425]
_t425 = _t425 + 1
do
if (((((not T(e.dead)) and (not T(e.boss))) and (not LT(0, e.charm))) and LT(Mabs((e.x - w_.x)), r.r)) and (not T(e.aware))) then
e.aware = true
e.st = "chase"
self:emit("alert", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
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
s.px = p.x
if T(s.trip) then
say("무기고 잠김", 0, 0)
end
else
if (r.id == "gust") then
if LT(0, s.gust) then
s.gust = (s.gust - dt)
say(("돌풍 " .. (LT(0, s.d) and "→" or "←")), Mceil(s.gust), 1)
do
local _t426, _t427 = ITER(self.shots), 0
while _t427 < _t426.n do
local q
q = _t426[_t427]
_t427 = _t427 + 1
do
if ((not T(q.own)) and (q.kind ~= "wave")) then
q.vx = (q.vx + ((s.d * 260) * dt))
end
end
end
end
if (not T(p.ground)) then
do
local _t429 = (p.x + ((s.d * r.drift) * dt))
local _t428
if T(self.gate) then
_t428 = (self.arena + 10)
else
_t428 = 14
end
p.x = _M.clamp(_t429, _t428, (self.len - 14))
end
end
if LE(s.gust, 0) then
s.gust = 0
s.d = 0
s.cd = r.every
end
else
s.cd = (s.cd - dt)
if LE(s.cd, r.warn) then
if (not T(s.d)) then
s.d = (LT(self.R(), 0.5) and 1 or (-1))
self:emit("windWarn", OBJ({d = s.d}, _K[81]))
end
say(("바람이 분다 " .. (LT(0, s.d) and "→" or "←")), 0, 1)
end
if LE(s.cd, 0) then
s.gust = r.dur
self.log.rule = self.log.rule + 1
self:emit("gust", OBJ({d = s.d}, _K[81]))
end
end
end
end
end
end
end
end
self.ruleUi = ui
end
_M.Run.wind = function(self)
do
local _t430
if LT(0, self.rs.gust) then
_t430 = self.rs.d
else
_t430 = 0
end
return _t430
end
end
_M.Run.openSp = function(self, c, k)
if (k.sp == "order") then
self:emit("fixed", OBJ({x = c.x, y = c.y, k = c.k}, _K[84]))
self:orderTick(((c.k == "mailbox") and "parcel" or "relay"), 1)
if T(k.noise) then
self:noise(c.x, k.noise)
end
else
if (k.sp == "armory") then
self.log.armory = 1
self.p.mats.ammo = (self.p.mats.ammo + 6)
self:dropGear(c.x, (-30), 3)
self:emit("armory", OBJ({x = c.x, y = c.y}, _K[61]))
else
if (k.sp == "note") then
local l, seen, id, i, neu
l = _M.D.NOTES[self.z.id]
do
local _t432 = self.p.notes
if not T(_t432) then
self.p.notes = OBJ({}, nil)
local _t431 = self.p.notes
_t432 = _t431
end
seen = _t432
end
id = self.z.id
i = MOD(OR(seen[id], 0), LEN(l))
neu = LT(OR(seen[id], 0), LEN(l))
seen[id] = (OR(seen[id], 0) + 1)
if neu then
self.p.rerolls = self.p.rerolls + 1
end
self:emit("note", OBJ({x = c.x, y = c.y, text = l[i], neu = neu}, _K[85]))
else
if (k.sp == "event") then
self.evt = c
self:emit("event", OBJ({ev = c.ev}, _K[71]))
end
end
end
end
end
_M.Run.choose = function(self, w_)
local c, V, o, p, R, loud, give, pull
c = self.evt
if (not T(c)) then
do
return nil
end
end
V = _M.D.EVENTS[c.ev]
o = V[w_]
p = self.p
R = self.R
if (T(o.cost) and (not T(_M.E.canPay(p, o.cost)))) then
do
return nil
end
end
if T(o.cost) then
_M.E.pay(p, o.cost)
end
self.evt = nil
self.log.event = ((S(c.ev) .. ":") .. S(w_))
loud = function()
self:noise(c.x, (520 / Mmax(0.25, (1 - self.st.hush))))
end
give = function(id, n)
self.free[id] = (OR(self.free[id], 0) + n)
self:orderStock()
end
pull = function()
local r
r = R()
if LT(r, 0.4) then
if LT(p.items.bandage, _M.E.itemMax(p, "bandage")) then
p.items.bandage = p.items.bandage + 1
else
give("meds", 1)
end
do
return "덜컹. 붕대가 나왔다"
end
end
if LT(r, 0.7) then
self.mod.atk = 1.2
self:refresh()
do
return "정신이 번쩍 든다. 이번 판 공격력 +20%"
end
end
if LT(r, 0.9) then
do
return "꽝. 불만 꺼졌다"
end
end
self:dropGear(c.x, (-30), 1, 2)
do
return "덜컹. 쓸 만한 게 있다"
end
end
if (c.ev == "van") then
self:dropGear(c.x, (-30), ((w_ == "a") and 0 or 1.5))
if (w_ == "a") then
loud()
do
return "문이 뜯겼다. 소리가 컸다"
end
end
do
return "덜컹. 쓸 만한 게 있다"
end
end
if (c.ev == "vend") then
if ((w_ == "a") or LT(R(), 0.5)) then
do
return pull()
end
end
loud()
do
return "경보다. 다 깼다"
end
end
if (w_ == "a") then
do
local i
i = 0
while true do
if not LT(i, 8) then break end
do
give(_M.wpick(R, self.z.loot), 1)
end
i = i + 1
end
end
self.mod.spd = 0.88
self:refresh()
do
return "어깨가 무겁다"
end
end
give("parts", 2)
give("meds", 1)
do
return "가볍게 챙겼다"
end
end
_M.Run.spawn = function(self, type_, x, y, o)
local b, dn, DP, top, Z, L, ov, bh, bd, nh, nd, hs, ds, e
do
local _t433 = o
if not T(_t433) then
_t433 = OBJ({}, nil)
end
o = _t433
end
do
local _t434
if T(o.boss) then
_t434 = _M.D.BOSSES[type_]
else
_t434 = _M.D.ENEMIES[type_]
end
b = _t434
end
dn = self.deep
DP = _M.D.DEEP
top = _M.D.ZONES[_M.D.TOWER]
Z = (T(dn) and Object_assign(OBJ({}, nil), top, DP.base) or self.z)
do
local _t435
if T(o.boss) then
_t435 = Z.lv
else
_t435 = self.elv
end
L = (_t435 - 1)
end
do
local _t436
if (T(o.boss) and (not T(dn))) then
_t436 = _M.clamp((self.p.lv - self.z.lv), 0, _M.C.bossOver.max)
else
_t436 = 0
end
ov = _t436
end
bh = ((not T(o.boss)) and 1 or (T(dn) and (((DP.base.hp / b.hp) * DP.bossHp) * Mpow(DP.bossUp, (dn - 1))) or ((1 + (ov * _M.C.bossOver.hp)) * OR(self.z.bhp, 1))))
do
local _t440
if (not T(o.boss)) then
_t440 = 1
else
local _t439
if T(dn) then
_t439 = (DP.base.dmg / b.dmg)
else
local _t438 = ((1 + (ov * _M.C.bossOver.dmg)) * OR(self.z.bdmg, 1))
local _t437
if T(self.first) then
_t437 = _M.C.bossOver.first
else
_t437 = 1
end
_t439 = (_t438 * _t437)
end
_t440 = _t439
end
bd = _t440
end
nh = ((T(o.boss) or (not T(dn))) and 1 or Mpow(DP.hp, dn))
nd = Mpow(DP.dmg, dn)
hs = ((((1 + (0.17 * L)) + ((0.006 * L) * L)) * Z.hpK) * nh)
ds = ((1 + (0.085 * L)) * Z.dmgK)
do
local _t441 = self.eid
self.eid = _t441 + 1
e = OBJ({id = _t441, type = type_, b = b, boss = (not (not T(o.boss))), elite = ((not (not T(o.elite))) and (not T(o.boss))), x = x, y = y, vx = 0, vy = 0, dir = (LT(self.R(), 0.5) and (-1) or 1), w = b.w, h = b.h, ground = true, dmg = ((((b.dmg * nd) * bd) * (T(o.boss) and (1 + (_M.C.bossLv * L)) or ds)) * (T(o.elite) and 1.55 or 1)), spd = ((b.spd * (0.9 + (self.R() * 0.2))) * (T(o.elite) and 1.12 or 1)), xp = Mround((((b.xp * (T(o.boss) and (_M.C.bossXp * (T(dn) and 1 or OR(self.z.bxp, 1))) or 1)) * (1 + (0.09 * L))) * (T(o.elite) and 2.6 or 1))), st = "idle", t = (self.R() * 2), aware = false, sus = 0, flash = 0, poise = 0, stagger = 0, burn = 0, burnD = 0, slow = 0, root = 0, charm = 0, climb = 0, walkT = (self.R() * 9), atkCd = 0, home = x, phase = 1}, _K[86])
end
do
e.max = Mround((((b.hp * bh) * (T(o.boss) and (1 + (0.02 * L)) or hs)) * (T(o.elite) and 2.1 or 1)))
local _t442 = e.max
e.hp = _t442
end
if T(o.aware) then
e.aware = true
e.st = "chase"
end
if (T(b.lurk) and (not T(o.aware))) then
e.st = "lurk"
end
if T(e.elite) then
self:trait(e)
end
push(self.foes, e)
do
return e
end
end
_M.Run.trait = function(self, e)
local ks
if (T(e.tr) or (LT(self.zi, 1) and (not T(self.deep)))) then
do return end
end
ks = Object_keys(_M.D.TRAITS)
e.tr = OBJ({}, nil)
do
local i
i = (T(self.dm.angry) and 2 or 1)
while true do
if not LT(0, i) then break end
do
e.tr[splice(ks, I0((self.R() * LEN(ks))), 1)[0]] = 1
end
i = i - 1
end
end
e.trName = join(map(filter(Object_keys(_M.D.TRAITS), function(k)
return e.tr[k]
end), function(k)
return _M.D.TRAITS[k].name
end), " ")
e.trColor = _M.D.TRAITS[Object_keys(e.tr)[0]].color
end
_M.Run.startChase = function(self)
local p, K, ok, e
p = self.pl
K = _M.C.chaser
ok = function(e)
return ((((((((((not T(e.dead)) and (not T(e.boss))) and (not T(e.elite))) and (not T(e.tag))) and (not LT(0, e.charm))) and (not T(e.b.ranged))) and (not T(e.b.scream))) and (not T(e.b.burst))) and LT(e.x, self.arena)) and (Mabs((e.x - p.x)) > 300))
end
do
local _t443 = sort(filter(self.foes, ok), function(a, b)
return (Mabs((a.x - p.x)) - Mabs((b.x - p.x)))
end)[0]
if not T(_t443) then
_t443 = self:spawn((LT(2, self.zi) and "runner" or "walker"), (LT((self.len / 2), p.x) and 30 or (self.len - 30)), 0, OBJ({aware = true}, _K[62]))
end
e = _t443
end
e.chaser = true
e.max = Mround((e.max * K.hp))
e.hp = e.max
e.spd = K.spd
e.aware = true
e.st = "chase"
e.atkCd = 0.5
e.lure = 0
self.log.chaser = 1
self:emit("chaser", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
_M.Run.cap = function(self)
do
return (self.st.hp - self.pl.wound)
end
end
_M.Run.noise = function(self, x, r)
r = (r * (1 - self.st.hush))
do
local _t444, _t445 = ITER(self.foes), 0
while _t445 < _t444.n do
local e
e = _t444[_t445]
_t445 = _t445 + 1
do
if (((((not T(e.aware)) and (not T(e.boss))) and (not T(e.dead))) and (not LT(0, e.lure))) and LT(Mabs((e.x - x)), r)) then
e.aware = true
e.st = "chase"
self:emit("alert", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
end
end
end
if LT(100, r) then
self:emit("noise", OBJ({x = x, r = r}, _K[87]))
end
end
_M.Run.canAim = function(self, e)
do
return (((not T(e.dead)) and (not LT(0, e.charm))) and (not (T(e.boss) and (not T(self.gate)))))
end
end
_M.Run.buff = function(self, k)
local v
v = 0
do
local _t446, _t447 = ITER(self.pl.buffs), 0
while _t447 < _t446.n do
local b
b = _t446[_t447]
_t447 = _t447 + 1
do
v = (v + OR(b.st[k], 0))
end
end
end
do
return v
end
end
_M.Run.buffOf = function(self, id)
do
return find(self.pl.buffs, function(b)
return (b.id == id)
end)
end
end
_M.Run.step = function(self, inp)
local dt, sdt
SETLEN(self.ev, 0)
if (T(self.over) or T(self.evt)) then
do return end
end
dt = _M.STEP
if LT(0, self.stop) then
self.stop = (self.stop - dt)
self:bufferInput(inp)
do return end
end
sdt = dt
if LT(0, self.slow) then
self.slow = (self.slow - dt)
sdt = (dt * 0.35)
end
self.t = (self.t + dt)
self.time = (self.time - dt)
if (LE(self.time, _M.C.dusk) and (not T(self.dusk))) then
self.dusk = true
self:emit("dusk", OBJ({gate = self.gate}, _K[88]))
if (((LE(_M.C.chaser.zone, self.zi) or LT(3, self.p.stats.runs)) or T(self.deep)) and (not T(self.gate))) then
self.chaseT = _M.C.chaser.warn
self:emit("steps")
end
end
do
local _t449 = LT(0, self.chaseT)
if _t449 then
self.chaseT = (self.chaseT - dt)
local _t448 = self.chaseT
_t449 = LE(_t448, 0)
end
if (_t449 and (not T(self.gate))) then
self:startChase()
end
end
do
local _t451 = (((T(self.night) and T(self.order)) and (self.order.id == "night")) and (not T(self.order.done)))
if _t451 then
self.wakeT = (OR(self.wakeT, 0) - dt)
local _t450 = self.wakeT
_t451 = LE(_t450, 0)
end
if _t451 then
self.wakeT = 1
do
local _t452, _t453 = ITER(self.foes), 0
while _t453 < _t452.n do
local e
e = _t452[_t453]
_t453 = _t453 + 1
do
if (((((not T(e.dead)) and (not T(e.boss))) and (not T(e.aware))) and (not LT(0, e.charm))) and (Mabs((e.x - self.pl.x)) < 700)) then
e.aware = true
e.st = "chase"
end
end
end
end
end
end
if (LE(self.time, 0) and (not T(self.night))) then
self.night = true
self.nightShut = self.gate
self:emit("night", OBJ({gate = self.gate}, _K[88]))
end
if T(self.night) then
self.nightSpawn = (self.nightSpawn - dt)
if ((LE(self.nightSpawn, 0) and (LEN(self.foes) < 14)) and (not T(self.gate))) then
local s, x
self.nightN = (OR(self.nightN, 0) + 1)
do
local _t454
if T(self.first) then
_t454 = _M.C.nightSpawnFirst
else
_t454 = Mmax(_M.C.nightMin, (_M.C.nightSpawn - (_M.C.nightStep * self.nightN)))
end
self.nightSpawn = _t454
end
s = (LT(self.R(), 0.5) and (-1) or 1)
x = _M.clamp((self.pl.x + (s * 520)), 20, (self.len - 24))
if (Mabs((x - self.pl.x)) > 220) then
self:spawn((LT(self.R(), 0.6) and "runner" or "walker"), x, 0, OBJ({aware = true}, _K[62]))
end
end
end
self:stepPlus(dt, sdt)
if T(self.over) then
do return end
end
if LT(0, self.streakT) then
self.streakT = (self.streakT - dt)
if LE(self.streakT, 0) then
self.streak = 0
end
end
do
local k
k = self.pl.fk
if T(k) then
if LT(0, k.t) then
k.t = (k.t - dt)
end
if LT(0, k.cd) then
k.cd = (k.cd - dt)
end
if LE(k.t, 0) then
self.pl.fk = nil
end
end
end
self:stepPlayer(inp, dt)
if T(self.over) then
do return end
end
self:stepRoom(dt)
self:stepRule(dt)
if T(self.night) then
self:orderTick("night", dt)
end
self:pressFoes(sdt)
do
local _t455, _t456 = ITER(self.foes), 0
while _t456 < _t455.n do
local e
e = _t455[_t456]
_t456 = _t456 + 1
do
self:stepFoe(e, sdt)
end
end
end
self:spread2(sdt)
self:stepStuff(dt, sdt)
self:stepHaz(dt, sdt)
if T(self.over) then
do return end
end
self.foes = filter(self.foes, function(e)
return (not T(e.gone))
end)
if T(self.dojo) then
self:stepDojo(dt)
end
if ((T(self.boss) and T(self.boss.aware)) and (not T(self.boss.dead))) then
self.log.bossTime = (self.log.bossTime + dt)
end
end
_M.Run.bufferInput = function(self, inp)
local p, B, W
p = self.pl
do
local _t458 = p.bf
if not T(_t458) then
p.bf = OBJ({}, nil)
local _t457 = p.bf
_t458 = _t457
end
B = _t458
end
W = 0.16
forEach(_M.SK, function(k, i)
if ((not T(inp[k])) or (not T(_M.E.skillsOf(self.cp)[i]))) then
do return end
end
if LT((W - 0.005), p.cds[i]) then
self:emit("deny", OBJ({k = k}, _K[89]))
else
B[k] = W
end
end)
if T(inp.heal) then
if (LT(0, self.p.items.bandage) and LT(p.hp, (self:cap() - 0.5))) then
B.heal = W
else
if (not LT(0, p.use)) then
self:emit("deny", OBJ({k = "heal"}, _K[89]))
end
end
end
if T(inp.bomb) then
if LT(0, self.p.items.molotov) then
B.bomb = W
else
self:emit("deny", OBJ({k = "bomb"}, _K[89]))
end
end
if T(inp.use) then
B.use = W
end
if T(inp.swap) then
B.swap = W
end
if (T(inp.gun) and (LT(0, self.stop) or LT(0, self.pl.hold))) then
B.gun = W
end
if T(inp.atk) then
p.atkBuf = 0.22
end
if T(inp.jump) then
p.jumpBuf = 0.13
end
if T(inp.dodge) then
p.dodgeBuf = 0.2
end
end
_M.Run.onView = function(self, x)
local d
if T(self.view) then
do
return (LT((self.view[0] + 12), x) and LT(x, (self.view[1] - 12)))
end
end
d = ((x - self.pl.x) * self.pl.dir)
do
return ((d < 275) and (d > (-130)))
end
end
_M.Run.floorAt = function(self, x, y)
local f
f = 0
do
local _t459, _t460 = ITER(self.plats), 0
while _t460 < _t459.n do
local q
q = _t459[_t460]
_t460 = _t460 + 1
do
if (((LT((q.x - 4), x) and LT(x, ((q.x + q.w) + 4))) and LE((y - 4), q.y)) and LT(q.y, f)) then
f = q.y
end
end
end
end
do
return f
end
end
_M.Run.land = function(self, o, w_, prevY)
o.ground = false
if LE(0, o.y) then
o.y = 0
if LT(0, o.vy) then
o.vy = 0
end
o.ground = true
o.plat = nil
do return end
end
if (LT(o.vy, 0) or LT(0, o.drop)) then
do return end
end
do
local _t461, _t462 = ITER(self.plats), 0
while _t462 < _t461.n do
local q
q = _t461[_t462]
_t462 = _t462 + 1
do
if (((LT((q.x - (w_ * 0.3)), o.x) and LT(o.x, ((q.x + q.w) + (w_ * 0.3)))) and LE(prevY, (q.y + 1))) and LE(q.y, o.y)) then
o.y = q.y
o.vy = 0
o.ground = true
o.plat = q
do return end
end
end
end
end
end
_M.Run.stepPlayer = function(self, inp, dt)
local p, s, B, od, spd, mx, busy, dcost, py, wasAir, w_, M, tw, best, bx
p = self.pl
s = self.st
self:bufferInput(inp)
if LT(0, p.hold) then
p.hold = (p.hold - dt)
if LT(0, p.dodgeBuf) then
p.hold = 0
else
do return end
end
end
B = p.bf
do
local _t463 = Object_keys(B)
for _t464 = 0, _t463.n - 1 do
local k = _t463[_t464]
do
if LT(0, B[k]) then
B[k] = (B[k] - dt)
end
end
end
end
do
local _t465, _t466 = ITER(ARR({[0] = "jumpBuf", "coyote", "dodgeCd", "dodgeBuf", "inv", "hurt", "gunCd", "guard", "counter", "stealth", "atkBuf", "comboT", "drop", "cast", "fort", "tired", "atkLock", "turn", "rip", "block", "accT", "sick", ("finT")}, 23)), 0
while _t466 < _t465.n do
local k
k = _t465[_t466]
_t466 = _t466 + 1
do
if LT(0, p[k]) then
p[k] = (p[k] - dt)
end
end
end
end
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
if LT(0, p.cds[i]) then
p.cds[i] = (p.cds[i] - dt)
end
end
i = i + 1
end
end
if LT(0, p.airT) then
p.airT = (p.airT - dt)
end
if LT(0, p.diveCd) then
p.diveCd = (p.diveCd - dt)
end
if T(p.exe) then
self:stepExec(dt)
do return end
end
do
local _t467, _t468 = ITER(p.buffs), 0
while _t468 < _t467.n do
local b
b = _t467[_t468]
_t468 = _t468 + 1
do
b.t = (b.t - dt)
if T(b.regen) then
p.hp = Mmin(Mmax(p.hp, self:cap()), (p.hp + ((b.regen * dt) * (1 + (self.cp.lv * 0.12)))))
end
end
end
end
p.buffs = filter(p.buffs, function(b)
return LT(0, b.t)
end)
if LT(0, p.bul) then
p.bul = (p.bul - dt)
if LE(p.bul, 0) then
self:blast(p.x, (p.y - 30), 200, (((self:wdmg(1) * 3.5) + (p.bulStore * 1.2)) * OR(p.bulK, 1)), OBJ({src = "skill"}, _K[90]))
self:emit("slam", OBJ({x = p.x, y = p.y, r = 200, style = "steel"}, _K[91]))
p.bulStore = 0
end
end
if T(s.ward) then
p.calm = (p.calm + dt)
if (LE(6, p.calm) and (not T(p.wardOn))) then
p.wardOn = true
p.ward = ((s.hp * _M.D.CARD_VAL.ward(s.ward)) / 100)
self:emit("ward", OBJ({x = p.x, y = p.y}, _K[61]))
end
end
od = self:buffOf("overdrive")
if T(od) then
p.runD = (p.runD + (Mabs(p.vx) * dt))
if LT(od.k.trail, p.runD) then
local b
p.runD = 0
b = sort(filter(self.foes, function(e)
local _t469 = self:canAim(e)
if T(_t469) then
_t469 = (e.st ~= "lurk")
end
local _t470 = _t469
if T(_t470) then
_t470 = LT(Mabs((e.x - p.x)), od.k.trailR)
end
local _t471 = _t470
if T(_t471) then
_t471 = (Mabs((e.y - p.y)) < 130)
end
return _t471
end), function(a, b)
return (Mabs((a.x - p.x)) - Mabs((b.x - p.x)))
end)[0]
if T(b) then
self:emit("zap", OBJ({x = p.x, y = (p.y - 30), x2 = b.x, y2 = (b.y - (b.h * 0.6))}, _K[92]))
self:hitFoe(b, (self:wdmg() * od.k.trailMul), OBJ({src = "skill", poise = 6}, _K[93]))
end
end
end
p.stam = Mmin(s.stam, (p.stam + (((34 * s.streg) * dt) * (LT(0, p.dodgeT) and 0 or 1))))
spd = (((((178 * self:slowK()) * (s.spd + self:buff("spd"))) * (LT(0, p.stealth) and 1.15 or 1)) * (LT(0, p.daze) and 0.6 or 1)) * (T(p.snipe) and 0 or 1))
mx = _M.clamp(OR(inp.mx, 0), (-1), 1)
busy = (((LT(0, p.atkT) or LT(0, p.use)) or LT(0, p.cast)) or p.flurry)
dcost = ((includes(self.cp.evos, "ghost") and 14 or 28) * (T(self.pk.sneakers) and 0.7 or 1))
if ((((LT(0, p.dodgeBuf) and LE(p.dodgeT, 0)) and LE(p.dodgeCd, 0)) and LT(p.stam, dcost)) and (not LT(0, p.tired))) then
p.tired = 0.8
self:emit("tired")
end
if (((LT(0, p.dodgeBuf) and LE(p.dodgeT, 0)) and LE(p.dodgeCd, 0)) and LE(dcost, p.stam)) then
p.dodgeBuf = 0
p.dodgeT = 0.34
p.dodgeCd = 0.42
p.stam = (p.stam - dcost)
p.atkT = 0
p.atkLock = 0
p.pass = nil
p.dive = nil
p.lng = 0
p.use = 0
p.search = nil
p.flurry = nil
if (Mabs(mx) > 0.2) then
p.dir = _M.sign(mx)
end
self.log.dodges = self.log.dodges + 1
self.dodgeAt = self.t
p.bootHit = nil
if T(self.pk.leather) then
push(p.buffs, OBJ({t = 3, st = OBJ({aspd = 0.15}, _K[94]), id = "leather"}, _K[95]))
end
p.perf = false
p.cutHit = nil
p.ghostHit = NewSet()
self:emit("dodge", OBJ({x = p.x, y = p.y, d = p.dir}, _K[96]))
end
if T(p.dash) then
local d, mv
d = p.dash
mv = Mmin(d.left, (900 * dt))
d.left = (d.left - mv)
p.x = (p.x + (p.dir * mv))
p.vx = 0
p.inv = Mmax(p.inv, 0.08)
do
local _t472, _t473 = ITER(self.foes), 0
while _t473 < _t472.n do
local e
e = _t472[_t473]
_t473 = _t473 + 1
do
if (((((not T(e.dead)) and (not T(e.charm))) and (not has(d.hit, e.id))) and (Mabs((e.x - p.x)) < (34 + (e.w / 2)))) and (Mabs(((e.y - (e.h / 2)) - (p.y - 31))) < 60)) then
add(d.hit, e.id)
self:hitFoe(e, d.dmg, OBJ({kx = (p.dir * 220), poise = 40, src = "skill", stun = d.stun}, _K[97]))
end
end
end
end
if LE(d.left, 0) then
p.dash = nil
end
else
if LT(0, p.dodgeT) then
p.dodgeT = (p.dodgeT - dt)
p.vx = ((p.dir * 430) * Mmin(1.25, s.spd))
if T(self.pk.boots) then
if (not T(p.bootHit)) then
p.bootHit = NewSet()
end
do
local _t474, _t475 = ITER(self.foes), 0
while _t475 < _t474.n do
local e
e = _t474[_t475]
_t475 = _t475 + 1
do
if ((((T(self:canAim(e)) and (not T(e.boss))) and (not has(p.bootHit, e.id))) and (Mabs((e.x - p.x)) < (24 + (e.w / 2)))) and (Mabs((e.y - p.y)) < 50)) then
add(p.bootHit, e.id)
if (not T(self:armored(e))) then
e.stagger = Mmax(e.stagger, 0.5)
if (e.st == "wind") then
e.st = "chase"
end
e.vx = (e.vx + (p.dir * 170))
self:emit("hitSoft", OBJ({x = e.x, y = (e.y - 20)}, _K[61]))
end
end
end
end
end
end
if ((T(s.cut) and LT(0, p.atkBuf)) and (not T(p.cutHit))) then
p.atkBuf = 0
p.cutHit = NewSet()
self:emit("swing", OBJ({x = p.x, y = p.y, d = p.dir, c = 2, cut = 1}, _K[98]))
end
if T(p.cutHit) then
p.atkBuf = 0
do
local _t476, _t477 = ITER(self.foes), 0
while _t477 < _t476.n do
local e
e = _t476[_t477]
_t477 = _t477 + 1
do
if (((((not T(e.dead)) and (not LT(0, e.charm))) and (not has(p.cutHit, e.id))) and (Mabs((e.x - p.x)) < (40 + (e.w / 2)))) and (Mabs((e.y - p.y)) < 66)) then
add(p.cutHit, e.id)
self:hitFoe(e, ((self:wdmg() * _M.D.CARD_VAL.cut(s.cut)) / 100), OBJ({kx = (p.dir * 60), poise = 14, src = "melee"}, _K[99]))
end
end
end
end
end
if includes(self.cp.evos, "ghost") then
do
local _t478, _t479 = ITER(self.foes), 0
while _t479 < _t478.n do
local e
e = _t478[_t479]
_t479 = _t479 + 1
do
if ((((not T(e.dead)) and (not has(p.ghostHit, e.id))) and (Mabs((e.x - p.x)) < (26 + (e.w / 2)))) and (Mabs((e.y - p.y)) < 60)) then
add(p.ghostHit, e.id)
self:hitFoe(e, (self:wdmg() * 0.9), OBJ({kx = 0, poise = 14, src = "echo"}, _K[99]))
end
end
end
end
end
else
local k, wd, tgt, acc
if ((((LT(0, p.atkT) and LE(p.atkBuf, 0)) and (not T(p.pass))) and ((1 - (p.atkT / p.atkDur)) > 0.62)) and ((Mabs(mx) > 0.2) or LT(0, p.jumpBuf))) then
p.atkLock = p.atkT
p.atkT = 0
p.quaked = false
p.noised = false
end
k = (T(p.search) and 0 or (LT(0, p.use) and 0.35 or (LT(0, p.atkT) and (T(p.ground) and 0.28 or 0.8) or 1)))
wd = self:wind()
do
local _t482 = ((mx * spd) * k)
local _t481
if ((T(wd) and T(mx)) and T(p.ground)) then
local _t480
if (_M.sign(mx) == wd) then
_t480 = self.rule.with
else
_t480 = self.rule.against
end
_t481 = _t480
else
_t481 = 1
end
tgt = (_t482 * _t481)
end
acc = (T(p.ground) and 2300 or 1300)
p.vx = (p.vx + _M.clamp((tgt - p.vx), ((-acc) * dt), (acc * dt)))
if LT(0, p.lng) then
p.lng = (p.lng - dt)
if (LT(0, p.atkT) and T(p.ground)) then
p.vx = p.lngV
else
p.lng = 0
end
end
if T(p.chase) then
local q
q = p.chase
q.t = (q.t - dt)
if (((LE(q.t, 0) or T(p.ground)) or T(q.e.dead)) or T(q.e.ground)) then
p.chase = nil
else
p.vx = _M.clamp((((q.e.x - (p.dir * 34)) - p.x) * 9), (-430), 430)
end
end
if (((Mabs(mx) > 0.2) and LE(p.atkT, 0)) and (not T(p.flurry))) then
p.dir = _M.sign(mx)
end
if (T(p.search) and (Mabs(mx) > 0.3)) then
p.search = nil
end
end
end
p.walkT = (p.walkT + (Mabs(p.vx) * dt))
if T(p.ground) then
p.coyote = 0.1
end
if ((T(inp.down) and T(inp.jump)) and T(p.plat)) then
p.drop = 0.22
p.ground = false
p.y = (p.y + 2)
p.jumpBuf = 0
p.coyote = 0
else
if (((LT(0, p.jumpBuf) and LT(0, p.coyote)) and LE(p.dodgeT, 0)) and (not T(p.dash))) then
p.vy = (-640)
p.jumpBuf = 0
p.coyote = 0
p.ground = false
p.airN = 0
do
local t
t = find(self.foes, function(e)
local _t483 = e.launch
if T(_t483) then
_t483 = (not T(e.dead))
end
local _t484 = _t483
if T(_t484) then
_t484 = (not T(e.ground))
end
local _t485 = _t484
if T(_t485) then
_t485 = (Mabs((e.x - p.x)) < 190)
end
local _t486 = _t485
if T(_t486) then
_t486 = LT((p.y - 170), e.y)
end
return _t486
end)
if T(t) then
p.dir = _M.sign((t.x - p.x))
p.chase = OBJ({e = t, t = 0.4}, _K[100])
end
end
p.search = nil
p.use = 0
self:emit("jump", OBJ({x = p.x, y = p.y}, _K[61]))
end
end
if ((not T(inp.jumpHeld)) and LT(p.vy, (-260))) then
p.vy = (p.vy + (2600 * dt))
end
do
local _t491 = p.vy
local _t490 = (_M.G * dt)
local _t489
if T(p.dive) then
_t489 = 1
else
local _t488
if LT(0, p.airT) then
_t488 = _M.D.ACT.hang
else
local _t487
if (T(inp.jumpHeld) and (Mabs(p.vy) < 95)) then
_t487 = _M.D.ACT.apex
else
_t487 = 1
end
_t488 = _t487
end
_t489 = _t488
end
p.vy = Mmin(900, (_t491 + (_t490 * _t489)))
end
if T(p.dive) then
p.vy = _M.D.ACT.dive.v
p.vx = (p.dir * 95)
end
py = p.y
wasAir = (not T(p.ground))
if T(p.dash) then
p.vy = 0
else
p.y = (p.y + (p.vy * dt))
end
p.x = (p.x + (p.vx * dt))
if (not T(p.ground)) then
do
local _t492
if (p.topY == nil) then
_t492 = p.y
else
_t492 = p.topY
end
p.topY = Mmin(_t492, p.y)
end
end
self:land(p, _M.PW, py)
if (T(p.ground) and wasAir) then
self:emit("land", OBJ({x = p.x, y = p.y}, _K[61]))
if ((T(self.T.mi3) and ((p.y - OR(p.topY, 0)) > 70)) and (not LT(self.t, self.quakeAt))) then
self.quakeAt = (self.t + 1.2)
self:blast(p.x, (p.y - 20), 115, (self:wdmg() * 1.1), OBJ({src = "echo", poise = 30}, _K[93]))
self:emit("slam", OBJ({x = p.x, y = p.y, r = 115}, _K[101]))
end
end
if T(p.ground) then
p.topY = nil
if T(p.dive) then
self:diveLand()
end
end
do
local _t494 = p.x
local _t493
if T(self.gate) then
_t493 = (self.arena + 10)
else
_t493 = 14
end
p.x = _M.clamp(_t494, _t493, (self.len - 14))
end
if ((((T(self.boss) and (not T(self.boss.dead))) and (not T(self.gate))) and LT(self:gateX(), p.x)) and (not (T(self.first) and LT(self.room.t, 1.9)))) then
self.gate = true
p.wound = (p.wound * 0.5)
self.boss.aware = true
self.boss.st = "chase"
self.boss.atkCd = 1.2
self.bossAt = self.t
self:emit("boss", OBJ({name = self.boss.b.name, title = self.boss.b.title}, _K[102]))
end
w_ = _M.D.MELEE[self.wep.base]
M = self.mv
tw = self.tw
if LE(p.accT, 0) then
p.acc = 0
end
if (((((((((LT(0, p.atkBuf) and LE(p.dodgeT, 0)) and (not T(p.dash))) and (not T(p.dive))) and LE(p.use, 0)) and (not T(p.flurry))) and (not LT(0, p.diveCd))) and T(inp.down)) and (not T(p.ground))) and LT(_M.D.ACT.dive.min, (self:floorAt(p.x, p.y) - p.y))) then
p.atkBuf = 0
p.atkT = 0
p.pass = nil
p.airT = 0
p.dive = OBJ({y = p.y}, _K[103])
self:emit("dive", OBJ({x = p.x, y = p.y, d = p.dir}, _K[96]))
end
if ((((((LT(0, p.atkBuf) and T(p.ground)) and LE(p.dodgeT, 0)) and (not T(p.dash))) and LE(p.use, 0)) and (not T(p.flurry))) and T(self:tryExec(mx))) then
do return end
end
if (((((((LT(0, p.atkBuf) and LE(p.atkT, 0)) and (not T(p.dive))) and (not LT(0, p.atkLock))) and LE(p.dodgeT, 0)) and (not T(p.dash))) and LE(p.use, 0)) and (not T(p.flurry))) then
local n, S_, rg
p.atkBuf = 0
p.search = nil
if (Mabs(mx) > 0.2) then
p.dir = _M.sign(mx)
end
n = LEN(M.steps)
p.combo = (LT(0, p.comboT) and (MOD(p.combo, n) + 1) or 1)
p.air = (not T(p.ground))
do
local _t495 = p.ground
if T(_t495) then
_t495 = (not T(p.block))
end
local _t498 = _t495
if T(_t498) then
local _t497 = self.t
local _t496 = self.dodgeAt
if not T(_t496) then
_t496 = (-9)
end
_t498 = LT((_t497 - _t496), (0.34 + _M.D.ACT.up))
end
local _t499 = _t498
if T(_t499) then
_t499 = (self.upAt ~= self.dodgeAt)
end
p.up = _t499
end
if T(p.up) then
self.upAt = self.dodgeAt
self:emit("upper", OBJ({x = p.x, y = p.y, d = p.dir}, _K[96]))
end
do
p.step = M.steps[(p.combo - 1)]
local _t500 = p.step
S_ = _t500
end
rg = (w_.range * s.reach)
if LT(0, p.turn) then
local nr
nr = function(d)
return some(self.foes, function(f)
local _t501 = self:canAim(f)
if T(_t501) then
_t501 = (((f.x - p.x) * d) > ((-f.w) * 0.3))
end
local _t502 = _t501
if T(_t502) then
_t502 = (((f.x - p.x) * d) < (rg + (f.w / 2)))
end
local _t503 = _t502
if T(_t503) then
_t503 = (Mabs((f.y - p.y)) < 70)
end
return _t503
end)
end
if ((not T(nr(p.dir))) and T(nr((-p.dir)))) then
p.dir = (-p.dir)
end
end
do
local _t504
if LT(0, p.turn) then
_t504 = (1 + OR(M.turn, 0))
else
_t504 = 1
end
local _t506 = _t504
local _t505
if LT(0, p.rip) then
_t505 = (1 + M.block.up)
else
_t505 = 1
end
p.swK = (_t506 * _t505)
end
p.turn = 0
p.rip = 0
if (T(M.block) and (p.combo == 1)) then
do
local _t507 = tw.win
if not T(_t507) then
_t507 = M.block.win
end
p.block = _t507
end
end
do
local _t512 = S_.t
local _t511 = w_.spd
local _t510 = (s.aspd + self:buff("aspd"))
local _t509 = p.acc
local _t508
if (T(tw.v) and (tw.id == "accel")) then
_t508 = tw.v
else
_t508 = 0
end
p.atkDur = (_t512 / (_t511 * (_t510 + (_t509 * _t508))))
end
p.atkT = p.atkDur
p.atkHit = nil
p.first = false
p.dbl = LT(0, p.echo)
if T(p.dbl) then
p.echo = p.echo - 1
end
p.allFin = LT(0, p.finT)
p.comboT = (p.atkDur + 0.45)
if T(S_.pass) then
local b, bd, off, x1
b = nil
bd = S_.pass
do
local _t513, _t514 = ITER(self.foes), 0
while _t514 < _t513.n do
local f
f = _t513[_t514]
_t514 = _t514 + 1
do
if ((T(self:canAim(f)) and (f.st ~= "lurk")) and (Mabs((f.y - p.y)) < 60)) then
local dx
dx = ((f.x - p.x) * p.dir)
if ((dx > (-10)) and LT((dx - (f.w / 2)), bd)) then
bd = (dx - (f.w / 2))
b = f
end
end
end
end
end
off = (T(b) and Mmax(S_.behind, (T(b.boss) and ((b.w * 0.35) + 26) or 0)) or 0)
do
local _t515
if T(b) then
_t515 = (b.x + (p.dir * off))
else
_t515 = (p.x + (p.dir * S_.dash))
end
x1 = _t515
end
if (T(p.ground) and T(p.plat)) then
x1 = _M.clamp(x1, (p.plat.x + 4), ((p.plat.x + p.plat.w) - 4))
end
do
local _t517 = x1
local _t516
if T(self.gate) then
_t516 = (self.arena + 12)
else
_t516 = 16
end
x1 = _M.clamp(_t517, _t516, (self.len - 16))
end
if (T(b) and (((x1 - b.x) * p.dir) < 20)) then
x1 = ((((b.x - p.x) * p.dir) > 44) and (b.x - (p.dir * 40)) or p.x)
end
if (T(p.ground) and T(p.plat)) then
x1 = _M.clamp(x1, Mmin(p.x, (p.plat.x + 4)), Mmax(p.x, ((p.plat.x + p.plat.w) - 4)))
end
p.pass = OBJ({x0 = p.x, x1 = x1, e = b}, _K[104])
p.vx = 0
self:emit("pass", OBJ({x = p.x, y = p.y, x2 = x1, d = p.dir}, _K[105]))
else
if T(p.ground) then
do
local _t520 = p.dir
local _t519
if (T(tw.lunge) and (p.combo == 1)) then
_t519 = tw.lunge
else
local _t518 = S_.lunge
if not T(_t518) then
_t518 = (T(S_.fin) and 210 or 120)
end
_t519 = _t518
end
p.vx = (_t520 * _t519)
end
self:lungeTo(rg, mx)
end
end
do
local _t522 = p.x
local _t523 = p.y
local _t524 = p.dir
local _t525 = ((S_.pose == 2) and 2 or (T(S_.fin) and 3 or 1))
local _t521 = S_.fin
if T(_t521) then
_t521 = s.back
end
self:emit("swing", OBJ({x = _t522, y = _t523, d = _t524, c = _t525, back = _t521, mv = self.cp.jobs[0], dur = p.atkDur, n = p.combo, fin = S_.fin, wt = w_.wt}, _K[106]))
end
end
if LT(0, p.atkT) then
local q, S_, fin, Sm
p.atkT = (p.atkT - dt)
q = (1 - (p.atkT / p.atkDur))
S_ = p.step
fin = ((not (not T(S_.fin))) or p.allFin)
Sm = ((T(fin) and (not T(S_.fin))) and Mmax(S_.m, M.steps[(LEN(M.steps) - 1)].m) or S_.m)
if T(p.pass) then
local k, P
k = Mmin(1, (q / 0.56))
P = p.pass
p.x = (P.x0 + (((P.x1 - P.x0) * k) * (2 - k)))
p.vx = 0
if (q > 0.62) then
if ((T(P.e) and (not T(P.e.dead))) and (((p.x - P.e.x) * p.dir) > 0)) then
p.dir = (-p.dir)
p.turn = (0.6 + p.atkT)
end
p.pass = nil
end
end
if ((q > 0.34) and (q < 0.62)) then
local rng, n0
if (not T(p.atkHit)) then
p.atkHit = NewSet()
end
do
local _t527 = (w_.range * s.reach)
local _t526 = S_.rng
if not T(_t526) then
_t526 = (T(fin) and 1.15 or 1)
end
rng = (_t527 * _t526)
end
n0 = p.atkHit.size
do
local _t528, _t529 = ITER(self.foes), 0
while _t529 < _t528.n do
local e
e = _t528[_t529]
_t529 = _t529 + 1
repeat
do
local dx, m, o, one
if ((T(e.dead) or LT(0, e.charm)) or has(p.atkHit, e.id)) then
do break end
end
dx = ((e.x - p.x) * p.dir)
if ((dx < (((T(fin) and T(s.back)) or T(p.pass)) and ((-rng) - (e.w / 2)) or ((-e.w) * 0.6))) or (dx > (rng + (e.w / 2)))) then
do break end
end
if (LT((p.y + 6), (e.y - e.h)) or LT(e.y, (p.y - 78))) then
do break end
end
add(p.atkHit, e.id)
do
local _t531 = Sm
local _t530
if T(fin) then
_t530 = s.fin
else
_t530 = 1
end
m = ((_t531 * _t530) * p.swK)
end
if T(p.air) then
m = (m * 1.12)
end
if T(p.aimed) then
m = (m * (1 + tw.m))
end
do
local _t533 = ((((dx < 0) and T(fin)) and (-1) or 1) * p.dir)
local _t532
if (S_.kx ~= nil) then
_t532 = S_.kx
else
_t532 = (T(fin) and ((tw.id == "drag") and 30 or ((260 * w_.kb) * (T(self.T.mi4) and 1.6 or 1))) or (90 * w_.kb))
end
local _t540 = (_t533 * _t532)
local _t536
if T(p.up) then
_t536 = self:liftV(e)
else
local _t535
if (S_.ky ~= nil) then
_t535 = S_.ky
else
local _t534
if (T(fin) and (not T(p.air))) then
_t534 = self:liftV(e)
else
_t534 = 0
end
_t535 = _t534
end
_t536 = _t535
end
local _t541 = _t536
local _t538 = w_.poise
local _t537 = S_.poise
if not T(_t537) then
_t537 = (T(fin) and 2 or 1)
end
local _t542 = (_t538 * _t537)
local _t543 = fin
local _t544 = M.proc
local _t539
if T(S_.bag) then
_t539 = M.matP
else
_t539 = 0
end
o = OBJ({kx = _t540, ky = _t541, poise = _t542, src = "melee", fin = _t543, proc = _t544, matP = _t539}, _K[107])
end
one = (not T(p.first))
p.first = true
if one then
m = self:onSwing(e, m, o, S_, fin)
end
if (((tw.id == "suture") and T(fin)) and ((LT(0, e.stagger) or T(self:isOpen(e))) or LT(e.hp, (e.max * tw.low)))) then
o.crit = true
end
self:hitFoe(e, (self:wdmg() * m), o)
if T(p.air) then
self:airHit(e, fin)
end
if (T(p.dbl) and (not T(e.dead))) then
self:hitFoe(e, ((self:wdmg() * m) * 0.5), OBJ({src = "echo", kx = 0, poise = 4}, _K[108]))
self:emit("after", OBJ({x = p.x, y = p.y, d = p.dir, r = rng}, _K[109]))
end
if T(fin) then
self:finHit(e, one)
end
if (T(M.tox) and (not T(e.dead))) then
e.tox = Mmin(M.tox.max, (OR(e.tox, 0) + 1))
e.toxT = M.tox.dur
end
end
until true
end
end
self:hitProps(function(q)
local dx
dx = ((q.x - p.x) * p.dir)
if (((has(p.atkHit, ("p" .. S(q.id))) or (dx < ((-q.w) * 0.4))) or (dx > (rng + (q.w / 2)))) or LT(p.y, ((q.y - q.h) - 10))) then
do
return false
end
end
add(p.atkHit, ("p" .. S(q.id)))
do
return true
end
end, p.dir)
if (T(fin) and (not T(p.quaked))) then
p.quaked = true
if includes(self.cp.evos, "quake") then
push(self.shots, OBJ({x = (p.x + (p.dir * 30)), y = (p.y - 10), vx = (p.dir * 420), vy = 0, life = 0.75, dmg = (self:wdmg() * 0.9), own = 1, kind = "wave", pierce = 9, hit = NewSet(), r = 26}, _K[110]))
end
self:onFin()
if (((self.cls == "blade") and LE(10, self.ml.blade)) and (tw.id ~= "after")) then
do
local _t545
if T(p.pass) then
_t545 = p.pass.x0
else
_t545 = p.x
end
self.after = OBJ({t = 0.24, x = _t545, y = p.y, d = p.dir, r = rng, dmg = (((self:wdmg() * S_.m) * s.fin) * 0.4), reach = (T(p.pass) and Mabs((p.pass.x1 - p.pass.x0)) or 0)}, _K[111])
end
end
if (tw.id == "after") then
do
local _t547 = tw.delay
local _t546
if T(p.pass) then
_t546 = p.pass.x0
else
_t546 = p.x
end
self.after = OBJ({t = _t547, x = _t546, y = p.y, d = p.dir, r = rng, dmg = (((self:wdmg() * S_.m) * s.fin) * tw.m), reach = (T(p.pass) and Mabs((p.pass.x1 - p.pass.x0)) or 0)}, _K[111])
end
end
end
if LT(n0, p.atkHit.size) then
p.aimed = false
end
if (LT(n0, p.atkHit.size) and (not T(p.noised))) then
p.noised = true
self:noise(p.x, 130)
end
end
if LE(p.atkT, 0) then
p.quaked = false
p.noised = false
p.pass = nil
end
end
if T(self.after) then
local a
a = self.after
a.t = (a.t - dt)
if LE(a.t, 0) then
self.after = nil
self:emit("after", OBJ({x = a.x, y = a.y, d = a.d, r = a.r}, _K[109]))
do
local _t548, _t549 = ITER(self.foes), 0
while _t549 < _t548.n do
local e
e = _t548[_t549]
_t549 = _t549 + 1
do
local dx
dx = ((e.x - a.x) * a.d)
if (((T(self:canAim(e)) and (dx > (-e.w))) and LT(dx, ((a.r + a.reach) + (e.w / 2)))) and (Mabs((e.y - a.y)) < 70)) then
self:hitFoe(e, a.dmg, OBJ({kx = 0, poise = 6, src = "echo"}, _K[99]))
end
end
end
end
end
end
if T(p.flurry) then
local f
f = p.flurry
f.t = (f.t - dt)
if LE(f.t, 0) then
local tot
f.t = 0.085
f.n = f.n - 1
tot = 0
do
local _t550, _t551 = ITER(self.foes), 0
while _t551 < _t550.n do
local e
e = _t550[_t551]
_t551 = _t551 + 1
do
if ((not T(e.dead)) and (not T(e.charm))) then
local dx
dx = ((e.x - p.x) * p.dir)
if (((dx > (-20)) and (dx < (105 + (e.w / 2)))) and (Mabs((e.y - p.y)) < 80)) then
tot = (tot + OR(self:hitFoe(e, f.dmg, OBJ({kx = (p.dir * 20), poise = 12, src = "skill"}, _K[99])), 0))
end
end
end
end
end
self:heal((tot * f.leech), true)
self:emit("swing", OBJ({x = p.x, y = p.y, d = p.dir, c = (1 + MOD(f.n, 3)), fast = true}, _K[112]))
if LE(f.n, 0) then
p.flurry = nil
end
end
end
if T(p.blink) then
local b
b = p.blink
b.t = (b.t - dt)
p.inv = Mmax(p.inv, 0.2)
if LE(b.t, 0) then
local c
b.t = 0.11
b.n = b.n - 1
c = filter(self.foes, function(e)
local _t552 = self:canAim(e)
if T(_t552) then
_t552 = (Mabs((e.x - p.x)) < 430)
end
return _t552
end)
if TN(LEN(c)) then
local e
e = c[I0((self.R() * LEN(c)))]
self:emit("blink", OBJ({x = p.x, y = p.y, x2 = e.x, y2 = e.y}, _K[92]))
p.dir = (LT(self.R(), 0.5) and 1 or (-1))
do
local _t554 = (e.x - (p.dir * 34))
local _t553
if T(self.gate) then
_t553 = (self.arena + 10)
else
_t553 = 14
end
p.x = _M.clamp(_t554, _t553, (self.len - 14))
end
p.y = e.y
p.vy = 0
self:hitFoe(e, b.dmg, OBJ({kx = 0, poise = 20, src = "skill"}, _K[99]))
else
b.n = 0
end
if LE(b.n, 0) then
p.blink = nil
end
end
end
if T(p.bst) then
local b
b = p.bst
b.t = (b.t - dt)
if (((not T(self.gun)) or LT(0, p.dodgeT)) or LT(0, p.use)) then
p.bst = nil
else
if LE(b.t, 0) then
b.t = (b.t + b.g.gap)
self:fireGun(b.g, b.dmg, b.cost, b.calm)
do
b.n = b.n - 1
local _t555 = b.n
if (_t555 <= 0) then
p.bst = nil
end
end
end
end
end
if ((((((T(inp.gun) or LT(0, B.gun)) and T(self.gun)) and LE(p.gunCd, 0)) and LE(p.dodgeT, 0)) and LE(p.use, 0)) and (not T(p.flurry))) then
B.gun = 0
self:shoot()
end
forEach(_M.SK, function(k, i)
if (LT(0, B[k]) and (self:castSkill(i) ~= false)) then
B[k] = 0
end
end)
if ((((LT(0, B.heal) and LE(p.use, 0)) and LT(0, self.p.items.bandage)) and LT(p.hp, (self:cap() - 0.5))) and T(p.ground)) then
B.heal = 0
p.use = (T(self.pk.denim) and 0.45 or 0.85)
self:emit("useStart")
end
if LT(0, p.use) then
p.use = (p.use - dt)
if LE(p.use, 0) then
if (not (T(self.T.lo4) and LT(self.R(), 0.35))) then
self.p.items.bandage = self.p.items.bandage - 1
end
self.log.bandages = self.log.bandages + 1
if T(self.T.lv4) then
self:shield(0.1)
end
self:heal((((_M.E.healAmt(self.p) * (T(self.T.lv4) and 1.4 or 1)) * (T(self.dm.thin) and 0.5 or 1)) * (T(self.pk.gasmask) and 1.2 or 1)))
end
end
if ((LT(0, B.bomb) and LT(0, self.p.items.molotov)) and LE(p.cast, 0)) then
local vx, vy, ty
B.bomb = 0
if (not (T(self.T.lo4) and LT(self.R(), 0.35))) then
self.p.items.molotov = self.p.items.molotov - 1
end
p.cast = 0.3
do
local _t556 = self:lob()
vx = _t556[0]
vy = _t556[1]
ty = _t556[2]
end
push(self.shots, OBJ({x = (p.x + (p.dir * 14)), y = (p.y - 48), vx = vx, vy = vy, ty = ty, g = 1100, life = 3, own = 1, kind = "molotov", dmg = self:wdmg(), r = 8}, _K[113]))
self:emit("throw", OBJ({x = p.x, y = p.y}, _K[61]))
end
self.near = nil
best = 46
if (T(p.ground) and (not T(self.gate))) then
do
local _t557, _t558 = ITER(self.conts), 0
while _t558 < _t557.n do
local c
c = _t557[_t558]
_t558 = _t558 + 1
repeat
do
local d
if ((T(c.done) or T(c.lock)) or T(c.hid)) then
do break end
end
d = Mabs((c.x - p.x))
if (LT(d, best) and (Mabs((c.y - p.y)) < 8)) then
best = d
self.near = c
end
end
until true
end
end
end
self.nearExit = nil
bx = 44
do
local _t559, _t560 = ITER(self.exits), 0
while _t560 < _t559.n do
local x
x = _t559[_t560]
_t560 = _t560 + 1
do
local d
d = Mabs((x.x - p.x))
if (((LT(d, bx) and LT((-20), p.y)) and (not (((x.kind == "end") and T(self.boss)) and (not T(self.boss.dead))))) and (not T(self.gate))) then
bx = d
self.nearExit = x
end
end
end
end
do
local e, d
e = ((LT(mx, (-0.3)) and LT(p.x, 20)) and "l" or ((LT(0.3, mx) and LT((self.len - 20), p.x)) and "r" or nil))
do
local _t561 = e
if T(_t561) then
_t561 = LT((-20), p.y)
end
local _t562 = _t561
if T(_t562) then
_t562 = (not T(p.dash))
end
local _t563 = _t562
if T(_t563) then
_t563 = find(self.exits, function(x)
return ((x.dir == e) and (not T(x.secret)))
end)
end
d = _t563
end
if (T(d) and (not T(self.gate))) then
if (T(self:canPass(d)) and (not T(self.room.hot))) then
do
self.push = (self.push + dt)
local _t564 = self.push
if LT(0.08, _t564) then
self:enter(d.to)
do return end
end
end
else
if (not LT(0, self.lockT)) then
self.lockT = 1.6
self:emit("locked", OBJ({x = p.x, y = (p.y - 60), n = self:left(), back = self:canPass(d)}, _K[114]))
end
end
else
self.push = 0
end
end
if T(self.offer) then
if LT(0, B.swap) then
self:wear(self.offer.g)
else
do
local _t566 = (((not T(self.near)) and (not T(self.nearExit))) and (not T(p.search)))
if _t566 then
self.offer.t = (self.offer.t - dt)
local _t565 = self.offer.t
_t566 = LE(_t565, 0)
end
if _t566 then
self.offer = nil
end
end
end
end
if ((LT(0, B.use) and (not T(p.search))) and LE(p.atkT, 0)) then
if T(self.near) then
B.use = 0
p.search = self.near
p.vx = 0
self:emit("search", OBJ({x = self.near.x, y = self.near.y}, _K[61]))
else
if (T(self.nearExit) and (self.nearExit.kind == "door")) then
B.use = 0
if T(self:canPass(self.nearExit)) then
self:enter(self.nearExit.to)
do return end
end
if (not LT(0, self.lockT)) then
self.lockT = 1
self:emit("locked", OBJ({x = p.x, y = (p.y - 60), n = self:left()}, _K[76]))
end
else
if (T(self.nearExit) and ((self.nearExit.kind ~= "start") or LT(4, self.t))) then
self:finish("extract")
do return end
end
end
end
end
if T(p.search) then
local c, k
c = p.search
k = _M.D.CONTAINERS[c.k]
c.prog = (c.prog + ((dt * s.search) / k.time))
if LE(1, c.prog) then
p.search = nil
c.done = true
self:openCont(c)
end
end
if (((Mabs(p.vx) < 10) and (not T(p.search))) and (not T(busy))) then
self.log.idle = (self.log.idle + dt)
end
end
_M.Run.onSwing = function(self, e, m, o, S_, fin)
local p, M, tw, W, R
p = self.pl
M = self.mv
tw = self.tw
W = self:wdmg()
R = self.R
if (tw.id == "accel") then
p.acc = Mmin(tw.max, (p.acc + 1))
p.accT = tw.dur
end
if (not T(fin)) then
do
return m
end
end
if T(M.heal) then
local n, over
n = (self.st.hp * M.heal)
over = Mmax(0, (n - Mmax(0, (self:cap() - p.hp))))
self:heal(n, true)
if ((tw.id == "warmth") and (over > 0)) then
local cap
cap = (self.st.hp * tw.max)
if LT(p.ward, cap) then
p.ward = Mmin(cap, (p.ward + (over * 2)))
end
end
end
if T(M.blast) then
local x, y, b
x = (e.x - (p.dir * Mmin(10, (e.w / 3))))
y = (e.y - Mmin(34, (e.h / 2)))
b = OBJ({y = y, t = M.blast.delay, r = M.blast.r, dmg = (W * M.blast.m), echo = 1, style = "pop", o = OBJ({src = "echo", kx = 0, ky = (-40), poise = 8}, _K[115])}, _K[116])
push(self.bombs, Object_assign(OBJ({x = x}, _K[117]), b))
if (tw.id == "crack") then
push(self.bombs, Object_assign(OBJ({}, nil), b, OBJ({x = (x + (p.dir * tw.dx)), t = (b.t + 0.14), dmg = (W * tw.m), style = "crack"}, _K[118])))
end
if (tw.id == "ember") then
push(self.clouds, OBJ({x = x, y = self:floorAt(x, (e.y - 2)), r = tw.r, t = (tw.t + M.blast.delay), dmg = ((W * tw.m) * 0.5), own = 1, fire = true, soft = 1, color = "#ff8a3a", tick = (M.blast.delay + 0.1)}, _K[119]))
end
self:noise(x, M.blast.noise)
end
if (tw.id == "haggle") then
local k
k = tw.v[I0((R() * LEN(tw.v)))]
m = (m * k)
if (k == 2) then
self:addMat("scrap", 1)
end
self:emit("deal", OBJ({x = e.x, y = (e.y - e.h), k = k}, _K[84]))
end
if (tw.id == "cog") then
local l
l = slice(sort(filter(self.foes, function(f)
local _t567 = self:canAim(f)
if T(_t567) then
_t567 = (f.st ~= "lurk")
end
local _t568 = _t567
if T(_t568) then
_t568 = (((f.x - p.x) * p.dir) > 0)
end
local _t569 = _t568
if T(_t569) then
_t569 = LT(((f.x - p.x) * p.dir), tw.r)
end
local _t570 = _t569
if T(_t570) then
_t570 = (Mabs((f.y - p.y)) < 90)
end
return _t570
end), function(a, b)
return (Mabs((b.x - p.x)) - Mabs((a.x - p.x)))
end), 0, tw.n)
do
local _t571, _t572 = ITER(l), 0
while _t572 < _t571.n do
local f
f = _t571[_t572]
_t572 = _t572 + 1
do
self:emit("cog", OBJ({x = (p.x + (p.dir * 30)), y = (p.y - 34), x2 = f.x, y2 = (f.y - (f.h * 0.5))}, _K[92]))
self:hitFoe(f, (W * tw.m), OBJ({src = "echo", poise = 3}, _K[93]))
end
end
end
do
local _t573, _t574 = ITER(self.turrets), 0
while _t574 < _t573.n do
local t
t = _t573[_t574]
_t574 = _t574 + 1
do
t.cd = 0
end
end
end
end
if (tw.id == "drag") then
local l
l = filter(self.foes, function(f)
local _t575 = self:canAim(f)
if T(_t575) then
_t575 = (not T(f.boss))
end
local _t576 = _t575
if T(_t576) then
_t576 = (((f.x - p.x) * p.dir) > 45)
end
local _t577 = _t576
if T(_t577) then
_t577 = LT(((f.x - p.x) * p.dir), tw.r)
end
local _t578 = _t577
if T(_t578) then
_t578 = (Mabs((f.y - p.y)) < 60)
end
return _t578
end)
if T(e.boss) then
e.slow = tw.slow
e.poise = Mmax(1, e.poise)
end
if TN(LEN(l)) then
self.pulls = OBJ({t = 0.14, l = l, x = p.x}, _K[120])
do
local _t579, _t580 = ITER(l), 0
while _t580 < _t579.n do
local f
f = _t579[_t580]
_t580 = _t580 + 1
do
f.stagger = Mmax(f.stagger, 0.25)
f.aware = true
end
end
end
end
self:emit("chain", OBJ({x = p.x, y = (p.y - 30), l = map(concat(l, (T(e.boss) and ARR({[0] = e}, 1) or ARR({}, 0))), function(f)
return f.id
end)}, _K[121]))
end
do
return m
end
end
_M.Run.bite = function(self, e)
local w_
w_ = self.tw
do
local _t583 = e.dmg
local _t582
if ((w_.id == "train") and LE(w_.need, OR(e.tox, 0))) then
local _t581
if T(e.boss) then
_t581 = w_.boss
else
_t581 = w_.cut
end
_t582 = (1 - _t581)
else
_t582 = 1
end
return ((_t583 * _t582) * (LT(self.t, e.hex) and (1 - OR(w_.take, 0)) or 1))
end
end
_M.Run.lob = function(self)
local p, b, bd, dx, vy, dy, T_
p = self.pl
b = nil
bd = 330
do
local _t584, _t585 = ITER(self.foes), 0
while _t585 < _t584.n do
local e
e = _t584[_t585]
_t585 = _t585 + 1
do
if (T(self:canAim(e)) and (e.st ~= "lurk")) then
local dx
dx = ((e.x - p.x) * p.dir)
if (((dx > (-10)) and LT(dx, bd)) and (Mabs((e.y - p.y)) < 130)) then
bd = dx
b = e
end
end
end
end
end
if (not T(b)) then
do
return ARR({[0] = ((p.dir * 330) + (p.vx * 0.4)), (-330), (nil)}, 3)
end
end
dx = ((b.x - p.x) - (p.dir * 14))
vy = (LT(bd, 90) and (-90) or (-330))
dy = Mmax((-40), ((b.y - (b.h * 0.4)) - (p.y - 48)))
T_ = (((-vy) + Msqrt(((vy * vy) + (2200 * Mmax(0, (dy + 30)))))) / 1100)
do
return ARR({[0] = _M.clamp(((dx + ((b.vx * T_) * 0.6)) / Mmax(0.2, T_)), (-560), 560), vy, (b.y)}, 3)
end
end
_M.Run.wdmg = function(self, sk)
local w_, b, a
w_ = self.wep
b = _M.D.MELEE[w_.base]
a = (self.st.atk + self:buff("atk"))
if (includes(self.cp.evos, "vampire") and LT(self.pl.hp, (self.st.hp * 0.4))) then
a = (a * 1.3)
end
do
local _t587 = ((b.dmg * _M.E.gearPower(w_)) * a)
local _t586
if T(sk) then
_t586 = self.ks
else
_t586 = (self.km * 1.2)
end
return (_t587 * _t586)
end
end
_M.Run.heal = function(self, n, quiet)
local p, h
if LE(n, 0) then
do return end
end
p = self.pl
if LT(0, p.sick) then
n = (n * 0.5)
end
if T(self.T.lvk) then
n = (n * 0.7)
end
h = Mmin(n, (self:cap() - p.hp))
if (h <= 0) then
do return end
end
p.hp = (p.hp + h)
if ((not T(quiet)) or (h > 4)) then
self:emit("heal", OBJ({x = p.x, y = p.y, n = Mround(h)}, _K[76]))
end
end
_M.Run.shoot = function(self)
local p, g, m, need, free, cost, low, gap, calm, load, full, dmg
p = self.pl
g = _M.D.GUN[self.gun.base]
m = self.p.mats
need = OR(g.cost, 1)
do
local _t588 = self.st.charge
if T(_t588) then
_t588 = LE(3, p.chg)
end
local _t589 = _t588
if not T(_t589) then
_t589 = (LE(3, self.ml.gun) and LT(self.R(), 0.2))
end
free = _t589
end
if (LE(m.ammo, 0) and (not T(free))) then
if (not T(p.dry)) then
self:emit("dry")
p.dry = true
end
p.gunCd = 0.4
do return end
end
p.dry = false
cost = OBJ({on = false}, _K[122])
low = ((T(self.uq.laststock) and LT(m.ammo, 5)) and 1.8 or 1)
do
local _t591 = self.t
local _t590 = p.shotAt
if not T(_t590) then
_t590 = (-9)
end
gap = (_t591 - _t590)
end
calm = (LE(10, self.ml.gun) and (gap > 1.2))
do
local _t592
if LT(0, p.load) then
_t592 = p.loadK
else
_t592 = 1
end
load = _t592
end
p.heat = Mmax(0, (OR(p.heat, 0) - (gap * 2.4)))
p.spin = ((gap < 0.4) and Mmin(1, (OR(p.spin, 0) + (T(g.spin) and 0.05 or 0))) or 0)
p.shotAt = self.t
if LT(0, p.load) then
p.load = p.load - 1
end
do
local _t593 = self.st.charge
if T(_t593) then
_t593 = LE(3, p.chg)
end
full = _t593
end
if T(free) then
if T(full) then
p.chg = 0
end
else
p.gunN = p.gunN + 1
if (MOD(p.gunN, (T(g.burst) and 1 or OR(g.ammoEvery, 1))) == 0) then
m.ammo = Mmax(0, (m.ammo - need))
cost.on = true
end
end
p.gunCd = ((g.cd * (1 - (OR(g.spin, 0) * p.spin))) / (1 + ((self.st.aspd - 1) * 0.6)))
p.search = nil
do
local _t595 = (((((((g.dmg * _M.E.gearPower(self.gun)) * (self.st.atk + self:buff("atk"))) * self.st.gun) * self.kg) * low) * load) * (T(calm) and 1.6 or 1))
local _t594
if T(p.aimed) then
_t594 = (1 + self.tw.m)
else
_t594 = 1
end
dmg = ((_t595 * _t594) * (T(full) and (1 + (_M.D.CARD_VAL.charge(self.st.charge) / 100)) or 1))
end
p.aimed = false
self:fireGun(g, dmg, cost, calm)
if T(g.burst) then
p.bst = OBJ({n = (g.burst - 1), t = g.gap, g = g, dmg = dmg, cost = cost, calm = calm}, _K[123])
end
end
_M.Run.fireGun = function(self, g, dmg, cost, calm)
local p, ang, bd, tgt, sp, kind, life, pierce
p = self.pl
p.shootT = 0.18
ang = 0
do
local _t596
if T(g.reach) then
_t596 = (g.reach + 60)
else
_t596 = 520
end
bd = _t596
end
tgt = nil
do
local _t597, _t598 = ITER(self.foes), 0
while _t598 < _t597.n do
local e
e = _t597[_t598]
_t598 = _t598 + 1
repeat
do
local dx
if ((not T(self:canAim(e))) or (e.st == "lurk")) then
do break end
end
dx = ((e.x - p.x) * p.dir)
if (((dx > 0) and LT(dx, bd)) and (Mabs((e.y - p.y)) < 170)) then
bd = dx
tgt = e
end
end
until true
end
end
if T(tgt) then
ang = _M.clamp(Matan2(((tgt.y - (tgt.h * 0.6)) - (p.y - 48)), Mabs((tgt.x - p.x))), (-0.75), 0.75)
end
sp = (g.spread + (OR(p.heat, 0) * 0.12))
p.heat = Mmin(1.6, (OR(p.heat, 0) + OR(g.heat, 0)))
kind = (T(g.boom) and "nade" or ((g.look == "crossbow") and "bolt" or "bullet"))
life = (OR(g.reach, 560) / 980)
pierce = (OR(g.pierce, 0) + ((LE(6, self.ml.gun) and (not T(g.boom))) and 1 or 0))
if T(g.boom) then
local dist, T_, ty
dist = (T(tgt) and Mmax(60, Mabs((tgt.x - p.x))) or 260)
T_ = Mmax(0.3, (dist / 620))
ty = (T(tgt) and (tgt.y - (tgt.h * 0.4)) or (-10))
push(self.shots, OBJ({x = (p.x + (p.dir * 22)), y = (p.y - 48), vx = ((dist / T_) * p.dir), vy = (((ty - (p.y - 48)) - (((0.5 * 900) * T_) * T_)) / T_), ty = p.y, g = 900, life = 2.5, dmg = dmg, own = 1, kind = kind, boom = g.boom, hit = NewSet(), r = 7, cost = cost}, _K[124]))
else
do
local i
i = 0
while true do
if not LT(i, g.pellets) then break end
do
local a
a = ((ang + (((self.R() - 0.5) * 2) * sp)) - (OR(p.heat, 0) * 0.02))
push(self.shots, OBJ({x = (p.x + (p.dir * 22)), y = (p.y - 48), vx = ((Mcos(a) * 980) * p.dir), vy = (Msin(a) * 980), life = life, dmg = dmg, own = 1, kind = kind, gun = g.look, kb = OR(g.kb, 1), poise = g.poise, pierce = pierce, hit = NewSet(), r = 5, cost = cost, crit = calm, gx = (1 / g.pellets)}, _K[125]))
if (self.tw.id == "dual") then
push(self.shots, OBJ({x = (p.x + (p.dir * 10)), y = (p.y - 40), vx = ((Mcos((a + 0.05)) * 980) * p.dir), vy = (Msin((a + 0.05)) * 980), life = life, dmg = (dmg * self.tw.m), own = 1, kind = kind, pierce = 0, hit = NewSet(), r = 5, gx = 0}, _K[126]))
end
end
i = i + 1
end
end
end
self:emit("shot", OBJ({x = (p.x + (p.dir * 26)), y = (p.y - 42), d = p.dir, look = g.look}, _K[127]))
self:noise(p.x, g.noise)
end
_M.Run.isOpen = function(self, e)
do
local _t599 = e.boss
if T(_t599) then
_t599 = (not T(e.dead))
end
local _t600 = _t599
if T(_t600) then
_t600 = (((e.st == "rec") and (not T(e.did))) or LT(0, e.stagger))
end
return _t600
end
end
_M.Run.armored = function(self, e)
do
return (((((not T(e.boss)) and (e.st == "wind")) and LT(e.t, _M.C.last)) and (not T(e.b.ranged))) and (not T(e.b.scream)))
end
end
_M.Run.hitFoe = function(self, e, dmg, o)
local p, s, K, crit, m, fr, open
if (T(e.dead) or (LT(0, e.down) and ((o.src == "dot") or LT((_M.D.TRAITS.rise.down - 0.25), e.down)))) then
do
return 0
end
end
if (T(e.boss) and (not T(self.gate))) then
if (not LT(self.t, self.sealT)) then
self.sealT = (self.t + 1.5)
self:emit("sealed", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
do
return 0
end
end
p = self.pl
s = self.st
K = self.pk
crit = (LT(self.R(), (s.crit + ((T(K.goggles) and LT((self.t - 4), self.perfAt)) and 0.18 or 0))) or (not (not T(o.crit))))
m = self:hitMul(e, o)
if T(o.crit2) then
crit = true
o.crit2 = 0
end
if (o.src == "skill") then
m = (m * (1 + s.skl))
end
if (T(K.work) and T(o.fin)) then
m = (m * 1.12)
end
if ((T(K.tactical) and (o.src ~= "dot")) and (LT(0, e.stagger) or T(self:isOpen(e)))) then
m = (m * 1.12)
end
do
local k
k = p.fk
if (((T(k) and (k.f == "burn")) and LT(0, k.t)) and ((o.src == "melee") or (o.src == "shot"))) then
m = (m * (1 + k.v))
end
end
if ((not T(e.aware)) and (not T(e.boss))) then
m = (m * ((1.6 + s.sneak) + (T(K.soft) and 0.6 or 0)))
self:emit("sneak", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
if (LT(0, p.stealth) and (o.src == "melee")) then
crit = true
p.stealth = 0
m = (m * (1 + (s.sneak * 0.5)))
end
if (LT(0, p.counter) and (o.src == "melee")) then
m = (m * ((1 + s.counter) + (T(K.sneakers) and 0.2 or 0)))
p.counter = 0
self:emit("counter", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
do
local _t602 = OR(e.b.front, 0)
local _t601
if (T(e.tr) and T(e.tr.hard)) then
_t601 = _M.D.TRAITS.hard.front
else
_t601 = 0
end
fr = Mmax(_t602, _t601)
end
if (((((TN(fr) and (not T(o.ignore))) and LE(e.stagger, 0)) and (e.st ~= "rec")) and (((p.x - e.x) * e.dir) > 0)) and (o.src ~= "dot")) then
m = (m * (1 - fr))
self:emit("block", OBJ({x = (e.x + (e.dir * 14)), y = (e.y - 40)}, _K[61]))
end
if (((T(e.boss) and (e.atk == "wall")) and (e.st == "act")) and (o.src ~= "dot")) then
local k
k = _M.D.BOSS_MOVES.wall
if (((p.x - e.x) * e.dir) > 0) then
m = (m * k.front)
o = Object_assign(OBJ({}, nil), o, OBJ({poise = 0}, _K[128]))
self:emit("block", OBJ({x = (e.x + (e.dir * 24)), y = (e.y - 50)}, _K[61]))
else
m = (m * k.back)
end
end
if LT(0, e.stagger) then
m = (m * 1.2)
end
if (T(self.T.f3) and LT(e.hp, (e.max * 0.3))) then
m = (m * 1.2)
end
if (T(self.uq.lamp) and T(self.night)) then
m = (m * 1.15)
end
if ((T(o.fin) and T(self.uq.grip)) and LT(self.R(), 0.3)) then
crit = true
end
do
local _t603 = e.boss
if T(_t603) then
_t603 = (o.src ~= "dot")
end
local _t604 = _t603
if T(_t604) then
_t604 = self:isOpen(e)
end
open = _t604
end
if (T(e.boss) and (o.src ~= "dot")) then
do
local _t605
if T(open) then
_t605 = _M.C.bossOpen
else
_t605 = _M.C.bossGuard
end
m = (m * _t605)
end
end
if T(crit) then
m = (m * (1 + s.cdmg))
end
dmg = Mmax(1, ((dmg * m) * (0.94 + (self.R() * 0.12))))
if ((((T(crit) and includes(self.cp.evos, "reaper")) and (not T(e.boss))) and ((e.hp - dmg) < (e.max * 0.25))) and (o.src ~= "dot")) then
dmg = (e.hp + 1)
self:emit("reap", OBJ({x = e.x, y = (e.y - (e.h / 2))}, _K[61]))
end
if (T(e.tr) and (o.src ~= "dot")) then
if T(e.tr.rage) then
e.rageN = Mmin(_M.D.TRAITS.rage.max, (OR(e.rageN, 0) + 1))
end
if (T(e.tr.rot) and (not LT(self.t, e.rotT))) then
local k
k = _M.D.TRAITS.rot
e.rotT = (self.t + k.cd)
push(self.clouds, OBJ({x = e.x, y = self:floorAt(e.x, (e.y - 2)), r = k.r, t = k.t, t0 = k.t, dmg = (e.dmg * 0.4), own = 0, color = "#b9e04a", tick = 0.45, src = e.type}, _K[129]))
end
end
e.hp = (e.hp - dmg)
e.flash = 0.12
e.aware = true
if ((e.st == "idle") or (e.st == "lurk")) then
e.st = "chase"
end
self.log.dmgDealt = (self.log.dmgDealt + dmg)
do
local _t607 = e.x
local _t608 = (e.y - (e.h * 0.6))
local _t609 = Mround(dmg)
local _t610 = crit
local _t611 = o.fin
local _t612 = o.src
local _t613 = o.tox
local _t614 = e.id
local _t615 = e.boss
local _t616 = open
local _t606
if (o.src == "melee") then
_t606 = self.wep.base
else
_t606 = nil
end
self:emit("hit", OBJ({x = _t607, y = _t608, dmg = _t609, crit = _t610, fin = _t611, src = _t612, tox = _t613, id = _t614, boss = _t615, open = _t616, w = _t606}, _K[130]))
end
do
local _t618 = (((o.src == "melee") and T(s.charge)) and LT(p.chg, 3))
if _t618 then
p.chg = p.chg + 1
local _t617 = p.chg
_t618 = (_t617 == 3)
end
if _t618 then
self:emit("charged", OBJ({x = p.x, y = p.y}, _K[61]))
end
end
if ((((T(s.focus) and (o.src == "skill")) and T(self.castN)) and (self.focusN ~= self.castN)) and (T(open) or LE(e.hp, 0))) then
local f
self.focusN = self.castN
f = _M.D.CARD_VAL.focus(s.focus)
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
p.cds[i] = Mmax(0, (p.cds[i] - f))
end
i = i + 1
end
end
self:emit("focus", OBJ({x = p.x, y = p.y, n = f}, _K[76]))
end
self:onHit(e, o, crit, dmg)
if (o.src ~= "dot") then
local hv, lim, arm, wnd
if (o.src == "melee") then
local h
h = Mmin(0.14, (((T(o.fin) or T(crit)) and 0.082 or 0.042) * (0.45 + (0.55 * _M.D.MELEE[self.wep.base].wt))))
if (not T(p.exe)) then
p.hold = Mmax(OR(p.hold, 0), h)
end
e.hold = Mmax(OR(e.hold, 0), h)
if T(crit) then
self.stop = Mmax(self.stop, 0.017)
self.slow = Mmax(self.slow, 0.15)
end
else
if (o.src == "shot") then
e.hold = Mmax(OR(e.hold, 0), 0.03)
end
end
hv = self:heavy(e)
if ((not T(e.boss)) and (((o.src == "melee") and T(o.fin)) or (Mabs(OR(o.kx, 0)) >= 200))) then
e.fly = (self.t + 0.9)
e.bowled = ARR({}, 0)
end
e.poise = (e.poise + ((OR(o.poise, 0) * ((((o.src == "melee") and (self.cls == "blunt")) and LE(3, self.ml.blunt)) and 1.35 or 1)) * OR(e.b.solid, 1)))
lim = (T(e.b.poise) and (e.b.poise * (T(e.elite) and 1.6 or 1)) or (130 + (e.max * 0.03)))
arm = self:armored(e)
wnd = ((not T(e.boss)) and (e.st == "wind"))
if (LE(lim, e.poise) and (not T(arm))) then
e.poise = 0
e.stagger = (T(e.boss) and 1.1 or 0.45)
e.st = "chase"
e.atk = nil
if T(e.boss) then
self:emit("break", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
end
if (T(o.stun) and (not T(e.boss))) then
e.stagger = Mmax(e.stagger, o.stun)
if (e.st == "wind") then
e.st = "chase"
end
end
if (T(wnd) and LT(0, e.hp)) then
self:emit(((e.st == "wind") and "held" or "cut"), OBJ({id = e.id, x = e.x, y = (e.y - e.h), src = o.src}, _K[131]))
end
if (((T(o.fin) and (not T(e.boss))) and (o.src == "melee")) and T(_M.D.MELEE[self.wep.base].cut)) then
e.slow = Mmax(OR(e.slow, 0), _M.C.hurtCut)
self:emit("gashed", OBJ({id = e.id}, _K[132]))
end
if ((not T(e.boss)) and (not T(arm))) then
local wd
if T(o.kx) then
e.shoved = true
end
wd = self:wind()
do
local _t620 = (OR(o.kx, 0) / (T(hv) and 2 or (LE(e.b.poise, 8) and 0.8 or 1)))
local _t619
if (T(wd) and (_M.sign(OR(o.kx, 0)) == wd)) then
_t619 = self.rule.push
else
_t619 = 1
end
e.vx = (e.vx + (_t620 * _t619))
end
if (T(o.ky) and (T(e.ground) or T(e.launch))) then
e.vy = o.ky
e.ground = false
if LT(o.ky, (-200)) then
if (not T(e.launch)) then
self.log.lift = (OR(self.log.lift, 0) + 1)
end
e.launch = 1
e.jug = (OR(e.jug, 0) + 1)
e.stagger = Mmax(e.stagger, 0.6)
if (e.st == "wind") then
e.st = "chase"
end
self:emit("lift", OBJ({x = e.x, y = e.y}, _K[61]))
end
else
if (((T(e.launch) and (not T(e.ground))) and LT(OR(e.jug, 0), (_M.D.ACT.jug + 2))) and ((o.src == "melee") or (o.src == "shot"))) then
e.jug = (OR(e.jug, 0) + ((o.src == "shot") and 0.25 or 0.5))
e.vy = Mmin(e.vy, ((o.src == "shot") and (-80) or (-170)))
end
end
end
if ((((((T(hv) and (not T(e.boss))) and (o.src == "melee")) and (not T(arm))) and LT(0, e.hp)) and LE(e.stagger, 0)) and (e.st ~= "wind")) then
e.grit = (OR(e.grit, 0) + 1)
if LE(3, e.grit) then
e.grit = 0
e.dir = _M.sign((p.x - e.x))
e.st = "wind"
do
e.tot = Mmax(0.36, (e.b.wind * 0.62))
local _t621 = e.tot
e.t = _t621
end
e.vx = 0
self:emit("wind", OBJ({id = e.id}, _K[132]))
self:emit("grit", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
end
if (((((((not T(e.boss)) and (not T(e.grogged))) and (not T(hv))) and LT(0, e.hp)) and ((o.src == "melee") or (o.src == "shot"))) and LT(e.hp, ((e.max * _M.D.ACT.exe.hp) * (T(e.elite) and 0.55 or 1)))) and (not T(e.b.burst))) then
e.grogged = 1
if (T(self.dojo) or LT(self.R(), _M.D.ACT.exe.p)) then
local gt
gt = (T(self.dojo) and 6 or _M.D.ACT.exe.t)
e.grog = (self.t + gt)
e.stagger = Mmax(e.stagger, gt)
if (e.st == "wind") then
e.st = "chase"
end
e.atk = nil
self:emit("grog", OBJ({x = e.x, y = (e.y - e.h), id = e.id}, _K[133]))
end
end
if ((o.src == "melee") or (o.src == "shot")) then
local pr
pr = OR(o.proc, 1)
if LT(self.R(), ((s.burn + 0) * pr)) then
self:ignite(e, dmg)
end
if LT(self.R(), ((s.shock + self:buff("shock")) * pr)) then
self:spark(e, (dmg * 0.6))
self:zap(e, (dmg * 0.6), (includes(self.cp.evos, "storm") and 4 or 2))
end
self.hits = self.hits + 1
if (includes(self.cp.evos, "storm") and (MOD(self.hits, 10) == 0)) then
self:emit("thunder", OBJ({x = e.x, y = e.y}, _K[61]))
self:blast(e.x, (e.y - 20), 80, (self:wdmg() * 2), OBJ({src = "echo"}, _K[90]))
end
end
end
self:forkHit(e, o)
if ((((((T(o.fin) and (o.src == "melee")) and (T(e.boss) or T(e.elite))) and (not T(e.dead))) and LT(0, e.hp)) and LT(0, self.st.boom)) and LT(self.R(), self.st.boom)) then
push(self.bombs, OBJ({x = (e.x - (p.dir * 10)), y = (e.y - (e.h * 0.5)), t = 0.1, r = 80, dmg = (self:wdmg() * 1.5), own = 1}, _K[134]))
end
if LE(e.hp, 0) then
local over
over = (-e.hp)
self:kill(e, o)
if (((T(e.dead) and T(self.uq.carry)) and (o.src == "melee")) and (over > 4)) then
local f
f = sort(filter(self.foes, function(q)
local _t622 = self:canAim(q)
if T(_t622) then
_t622 = (q ~= e)
end
local _t623 = _t622
if T(_t623) then
_t623 = (Mhypot((q.x - e.x), (q.y - e.y)) < 220)
end
return _t623
end), function(a, b)
return (Mabs((a.x - e.x)) - Mabs((b.x - e.x)))
end)[0]
if T(f) then
self:emit("zap", OBJ({x = e.x, y = (e.y - 30), x2 = f.x, y2 = (f.y - (f.h * 0.5))}, _K[92]))
self:hitFoe(f, (over * 0.7), OBJ({src = "echo", poise = 8}, _K[93]))
end
end
end
do
return dmg
end
end
_M.Run.ignite = function(self, e, d)
if T(self.T.el4) then
e.fireBy = 1
end
e.burn = 3
e.burnD = Mmax(e.burnD, (d * 0.28))
end
_M.Run.zap = function(self, e, d, n, solo)
local cur, seen
cur = e
seen = NewSet(ARR({[0] = e.id}, 1))
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
local b, bd
b = nil
bd = 210
do
local _t624, _t625 = ITER(self.foes), 0
while _t625 < _t624.n do
local f
f = _t624[_t625]
_t625 = _t625 + 1
do
if (((not T(f.dead)) and (not T(f.charm))) and (not has(seen, f.id))) then
local q
q = Mhypot((f.x - cur.x), (f.y - cur.y))
if LT(q, bd) then
bd = q
b = f
end
end
end
end
end
if (not T(b)) then
if ((i == 0) and (not T(solo))) then
self:hitFoe(e, (d * 1.15), OBJ({src = "dot"}, _K[90]))
self:emit("zap", OBJ({x = (e.x - 14), y = ((e.y - e.h) - 40), x2 = e.x, y2 = (e.y - (e.h * 0.5))}, _K[92]))
end
do break end
end
add(seen, b.id)
self:spark(b, d)
self:emit("zap", OBJ({x = cur.x, y = (cur.y - (cur.h * 0.6)), x2 = b.x, y2 = (b.y - (b.h * 0.6))}, _K[92]))
self:hitFoe(b, d, OBJ({src = "dot"}, _K[90]))
cur = b
end
i = i + 1
end
end
end
_M.Run.blast = function(self, x, y, r, dmg, o)
self:hitProps(function(q)
return (LT(Mabs((q.x - x)), (r + (q.w / 2))) and LT(((-q.h) - r), y))
end, 0)
do
local _t626, _t627 = ITER(self.foes), 0
while _t627 < _t626.n do
local e
e = _t626[_t627]
_t627 = _t627 + 1
do
if (((not T(e.dead)) and (not T(e.charm))) and LT(Mhypot((e.x - x), ((e.y - (e.h / 2)) - y)), (r + (e.w / 2)))) then
self:hitFoe(e, dmg, Object_assign(OBJ({kx = (_M.sign((e.x - x)) * 260), ky = (-160), poise = 40}, _K[135]), o))
end
end
end
end
end
_M.Run.kill = function(self, e, o)
local p, l, inferno
if (not T(e.dead)) then
self:refund(e)
end
if T(e.dead) then
do return end
end
if ((T(e.tr) and T(e.tr.rise)) and (not T(e.risen))) then
e.risen = true
e.down = _M.D.TRAITS.rise.down
e.hp = 1
e.st = "chase"
e.atk = nil
e.hitT = 0
e.stagger = 0
e.burn = 0
self:emit("downed", OBJ({x = e.x, y = (e.y - 20)}, _K[61]))
do return end
end
e.dead = true
e.deadT = 0
e.down = 0
e.grog = 0
if (T(o) and ((o.src == "melee") or (o.src == "shot"))) then
self.stop = Mmax(self.stop, 0.025)
end
p = self.pl
self.log.kills = self.log.kills + 1
self.p.stats.kills = self.p.stats.kills + 1
self.log.by[e.type] = (OR(self.log.by[e.type], 0) + 1)
self.streak = self.streak + 1
self.streakT = 9
self.bestStreak = Mmax(self.bestStreak, self.streak)
do
local _t629 = (e.xp * (1 + Mmin(0.5, ((self.streak - 1) * 0.08))))
local _t628
if T(self.night) then
_t628 = _M.C.nightXp
else
_t628 = 1
end
self:gainXp((_t629 * _t628), e.x, (e.y - e.h))
end
if T(e.tag) then
self:orderTick("bounty", 1)
end
l = self.st.leech
if includes(self.cp.evos, "vampire") then
l = (l * 2)
end
self:heal(l, true)
if ((((T(e.rm) and T(self.room.hot)) and (not T(e.boss))) and (self:left() == 0)) and (not LT(0, self.room.waves))) then
self.stop = Mmax(self.stop, 0.12)
self.slow = Mmax(self.slow, 0.5)
self:emit("last", OBJ({x = e.x, y = e.y}, _K[61]))
end
self:emit("kill", OBJ({x = e.x, y = e.y, type = e.type, boss = e.boss, streak = self.streak, w = e.w, h = e.h}, _K[136]))
self:onKill(e, o)
if ((self.tw.id == "spread") and LE(self.tw.need, OR(e.tox, 0))) then
local l
l = filter(self.foes, function(f)
local _t630 = self:canAim(f)
if T(_t630) then
_t630 = LT(Mhypot((f.x - e.x), (f.y - e.y)), self.tw.r)
end
return _t630
end)
do
local _t631, _t632 = ITER(l), 0
while _t632 < _t631.n do
local f
f = _t631[_t632]
_t632 = _t632 + 1
do
f.tox = Mmin(5, (OR(f.tox, 0) + self.tw.n))
f.toxT = 3
end
end
end
self:emit("spread", OBJ({x = e.x, y = (e.y - (e.h / 2)), l = map(l, function(f)
return f.id
end)}, _K[121]))
end
inferno = (includes(self.cp.evos, "inferno") and LT(0, e.burn))
if (T(inferno) or LT(self.R(), self.st.boom)) then
push(self.bombs, OBJ({x = e.x, y = (e.y - 20), t = 0.12, r = 105, dmg = ((self:wdmg() * 1.9) + (e.max * 0.1)), fire = inferno}, _K[137]))
end
if T(e.b.burst) then
push(self.bombs, OBJ({x = e.x, y = (e.y - 20), t = 0.55, r = e.b.burst, dmg = ((self:wdmg() * 1.5) + (e.max * 0.3)), hurt = e.dmg, gas = true}, _K[138]))
end
if (T(self.uq.ember) and LT(0, e.burn)) then
do
local _t633, _t634 = ITER(slice(filter(self.foes, function(q)
local _t635 = self:canAim(q)
if T(_t635) then
_t635 = (not LT(0, q.burn))
end
local _t636 = _t635
if T(_t636) then
_t636 = (Mhypot((q.x - e.x), (q.y - e.y)) < 220)
end
return _t636
end), 0, 2)), 0
while _t634 < _t633.n do
local f
f = _t633[_t634]
_t634 = _t634 + 1
do
self:ignite(f, (e.burnD / 0.28))
self:emit("zap", OBJ({x = e.x, y = (e.y - 30), x2 = f.x, y2 = (f.y - 30)}, _K[92]))
end
end
end
end
do
local _t637, _t638 = ITER(self.clouds), 0
while _t638 < _t637.n do
local c
c = _t637[_t638]
_t638 = _t638 + 1
do
if (T(c.spread) and LT(Mabs((c.x - e.x)), c.r)) then
push(self.clouds, OBJ({x = e.x, y = e.y, r = 90, t = 4, dmg = c.dmg, own = 1, color = c.color, tick = 0}, _K[139]))
do break end
end
end
end
end
if T(e.boss) then
self:bossDown(e)
do return end
end
if T(e.chaser) then
self:dropGear(e.x, (e.y - 30), 1.2, 2)
else
if T(e.elite) then
self:dropGear(e.x, (e.y - 30), 1.1)
else
if LT(self.R(), OR(o.matP, 0.3)) then
self:dropMat(e.x, (e.y - 30), _M.wpick(self.R, self.z.loot), 1)
end
end
end
end
_M.Run.bossDown = function(self, e)
local z
self.gate = false
z = self.p.zones[self.z.id]
self.firstBoss = (not T(z.boss))
if (not T(self.deep)) then
local id
id = self.z.id
if (self.p.slot[id] == nil) then
self.p.slot[id] = _M.E.slotOf(self.p, self.zi)
end
if includes(_M.E.wayNext(self.p), id) then
push(self.p.path, id)
end
end
z.boss = true
self.p.stats.bosses = self.p.stats.bosses + 1
self.stop = 0.25
self.slow = 0.8
do
local _t639, _t640 = ITER(self.shots), 0
while _t640 < _t639.n do
local s
s = _t639[_t640]
_t640 = _t640 + 1
do
if (not T(s.own)) then
s.life = 0
end
end
end
end
do
local _t641, _t642 = ITER(self.clouds), 0
while _t642 < _t641.n do
local c
c = _t641[_t642]
_t642 = _t642 + 1
do
if (not T(c.own)) then
c.t = 0
end
end
end
end
do
local _t643, _t644 = ITER(self.bombs), 0
while _t644 < _t643.n do
local b
b = _t643[_t644]
_t644 = _t644 + 1
do
b.hurt = 0
end
end
end
self.haz = ARR({}, 0)
self.blind = 0
self.pl.drag = nil
self.pl.inv = Mmax(self.pl.inv, 2.5)
do
local _t645, _t646 = ITER(self.foes), 0
while _t646 < _t645.n do
local f
f = _t645[_t646]
_t646 = _t646 + 1
do
if (((not T(f.dead)) and (not T(f.boss))) and LT(self.arena, f.x)) then
f.stagger = 2
end
end
end
end
self:dropGear(e.x, (e.y - 60), 2.4, 2)
self:dropGear((e.x + 20), (e.y - 60), 1.2, 1)
if LE(3, self.p.fac.radio) then
self:dropGear((e.x - 20), (e.y - 60), 2.4, 2)
end
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
self:dropMat((e.x + ((i - 3) * 14)), (e.y - 50), (LT(i, 2) and "parts" or _M.wpick(self.R, self.z.loot)), 2, true)
end
i = i + 1
end
end
self.log.bossMat = (self.log.bossMat + 12)
self:emit("bossDown", OBJ({x = e.x, y = e.y, name = e.b.name, part = self.z.part, first = self.firstBoss, dark = self.nightShut}, _K[140]))
if ((self.zi == _M.D.TOWER) and (not T(self.deep))) then
self.p.won = true
end
end
_M.Run.gainXp = function(self, n, x, y)
local up
if T(self.dojo) then
do return end
end
n = Mround(n)
self.log.xp = (self.log.xp + n)
up = _M.E.addXp(self.p, n)
self:emit("xp", OBJ({x = x, y = y, n = n}, _K[76]))
if T(up) then
local h0
self.log.levels = (self.log.levels + up)
h0 = self.st.hp
self.st = self:calc()
self.pl.wound = (self.pl.wound * 0.5)
self.pl.hp = Mmin(Mmax(self.pl.hp, self:cap()), ((self.pl.hp + (self.st.hp - h0)) + (self.st.hp * _M.C.lvHeal)))
self:emit("level", OBJ({lv = self.p.lv}, _K[141]))
end
end
_M.Run.refresh = function(self)
local h0
h0 = self.st.hp
self.st = self:calc()
self.wep = _M.E.gearOf(self.cp, "melee")
self.gun = _M.E.gearOf(self.cp, "gun")
self.pl.hp = _M.clamp((self.pl.hp + Mmax(0, (self.st.hp - h0))), 1, Mmax(1, self:cap()))
end
_M.Run.dropMat = function(self, x, y, id, n, free)
push(self.drops, OBJ({x = x, y = y, vx = ((self.R() - 0.5) * 180), vy = ((-260) - (self.R() * 120)), kind = "mat", id = id, n = n, t = 0, free = free}, _K[142]))
end
_M.Run.dropGear = function(self, x, y, tier, minR, slots)
local slot, rar, g
if T(self.T.lok) then
tier = (tier + 0.7)
end
do
local _t647
if T(slots) then
_t647 = slots[I0((self.R() * LEN(slots)))]
else
_t647 = _M.E.rollSlot(self.R, (not T(self.gun)))
end
slot = _t647
end
rar = Mmax(OR(minR, 0), _M.E.rollRarity(self.R, self.st.luck, tier))
g = _M.E.makeGear(self.p, self.R, slot, nil, rar, (self.elv + (self.R() * 1.5)))
push(self.drops, OBJ({x = x, y = y, vx = ((self.R() - 0.5) * 220), vy = (-380), kind = "gear", g = g, t = 0}, _K[143]))
self:emit("gearDrop", OBJ({x = x, y = y, rar = rar}, _K[144]))
do
return rar
end
end
_M.Run.addMat = function(self, id, n, free)
local got
if T(free) then
self.free[id] = (OR(self.free[id], 0) + n)
self.log.bossMatGot = (self.log.bossMatGot + n)
self:orderStock()
do
return n
end
end
got = 0
while true do
do
local _t648 = n
n = _t648 - 1
if not (_t648 > 0) then break end
end
do
if LE(self.st.bag, self.bagN) then
local w_
w_ = nil
do
local _t649 = Object_keys(self.bag)
for _t650 = 0, _t649.n - 1 do
local k = _t649[_t650]
do
if (((LT(0, self.bag[k]) and (not (T(self.order) and (self.order.mat == k)))) and LT(_M.D.MATS[k].val, (_M.D.MATS[id].val + (((T(self.order) and (self.order.mat == id)) and (not T(self.order.done))) and 99 or 0)))) and ((not T(w_)) or LT(_M.D.MATS[k].val, _M.D.MATS[w_].val))) then
w_ = k
end
end
end
end
if (not T(w_)) then
self.log.fullBag = self.log.fullBag + 1
do break end
end
self.bag[w_] = self.bag[w_] - 1
self.bagN = self.bagN - 1
self.log.swaps = self.log.swaps + 1
self.swapped[w_] = (OR(self.swapped[w_], 0) + 1)
end
self.bag[id] = (OR(self.bag[id], 0) + 1)
self.bagN = self.bagN + 1
got = got + 1
end
end
self:orderStock()
do
return got
end
end
_M.Run.tellSwap = function(self, ids)
if TN(LEN(Object_keys(self.swapped))) then
self:emit("swap", OBJ({out = self.swapped, ids = ids}, _K[145]))
end
self.swapped = OBJ({}, nil)
end
_M.Run.fieldList = function(self)
local p, N, hot
p = self.pl
do
local _t652 = self.fieldN
if not T(_t652) then
self.fieldN = OBJ({}, nil)
local _t651 = self.fieldN
_t652 = _t651
end
N = _t652
end
do
local _t653 = self.room.hot
if not T(_t653) then
_t653 = self.gate
end
local _t657 = _t653
if not T(_t657) then
_t657 = some(self.foes, function(e)
local _t654 = e.aware
if T(_t654) then
_t654 = (not T(e.dead))
end
local _t655 = _t654
if T(_t655) then
_t655 = (not T(e.boss))
end
local _t656 = _t655
if T(_t656) then
_t656 = (not LT(0, e.charm))
end
return _t656
end)
end
hot = _t657
end
do
return map(Object_entries(_M.D.FIELD), function(_t658)
local k, f0
k = _t658[0]
f0 = _t658[1]
local f, why
f = ((T(self.pk.cargo) and T(f0.heal)) and Object_assign(OBJ({}, nil), f0, OBJ({heal = (f0.heal * 2), max = (f0.max + 1), desc = replace(f0.desc, REGEX("(\\d+)%", ""), function(_, n)
return (S((n * 2)) .. "%")
end)}, _K[146])) or f0)
why = ""
do
local _t659 = Object_keys(f.cost)
for _t660 = 0, _t659.n - 1 do
local m = _t659[_t660]
do
if LT(OR(self.bag[m], 0), f.cost[m]) then
why = "재료 부족"
end
end
end
end
if (T(f.item) and LE(_M.E.itemMax(self.p, f.item), self.p.items[f.item])) then
why = "가득"
end
if ((T(f.heal) and (not (T(f.wound) and LT(0, p.wound)))) and LE((self:cap() - 0.5), p.hp)) then
why = "체력 가득"
end
if (T(f.max) and LE(f.max, OR(N[k], 0))) then
why = "이번 판엔 끝"
end
if T(hot) then
why = "싸우는 중"
end
do
return OBJ({k = k, f = f, left = (T(f.max) and (f.max - OR(N[k], 0)) or nil), ok = (not T(why)), why = why}, _K[147])
end
end)
end
end
_M.Run.field = function(self, k)
local q, f, p
q = find(self:fieldList(), function(a)
return (a.k == k)
end)
if ((not T(q)) or (not T(q.ok))) then
do
return false
end
end
f = q.f
p = self.pl
do
local _t661 = Object_keys(f.cost)
for _t662 = 0, _t661.n - 1 do
local m = _t661[_t662]
do
self.bag[m] = (self.bag[m] - f.cost[m])
self.bagN = (self.bagN - f.cost[m])
end
end
end
self.fieldN[k] = (OR(self.fieldN[k], 0) + 1)
if T(f.wound) then
p.wound = 0
end
if T(f.heal) then
self:heal((self.st.hp * f.heal))
end
if T(f.item) then
self.p.items[f.item] = self.p.items[f.item] + 1
end
if T(f.ammo) then
self.p.mats.ammo = (self.p.mats.ammo + f.ammo)
end
self.log.field = (OR(self.log.field, 0) + 1)
self:orderStock()
self:emit("field", OBJ({k = k, x = p.x, y = p.y}, _K[148]))
do
return true
end
end
_M.Run.bagLow = function(self)
do
local _t663 = Object_keys(self.bag)
for _t664 = 0, _t663.n - 1 do
local k = _t663[_t664]
do
if (LT(0, self.bag[k]) and LT(_M.D.MATS[k].val, 2)) then
do
return true
end
end
end
end
end
do
return false
end
end
_M.Run.roomLoot = function(self)
local b, G, o, key, sum, t, rest
b = self.z.loot
do
local _t665 = self.room.goods
if not T(_t665) then
_t665 = ARR({}, 0)
end
G = _t665
end
do
local _t666
if (T(self.order) and (self.order.id == "stock")) then
_t666 = self.order.mat
else
_t666 = ""
end
o = _t666
end
key = (self.room.id + o)
if (T(self.rl) and (self.rl.key == key)) then
do
return self.rl.t
end
end
sum = 0
do
local _t667 = Object_keys(b)
for _t668 = 0, _t667.n - 1 do
local k = _t667[_t668]
do
sum = (sum + b[k])
end
end
end
t = OBJ({}, nil)
do
local _t669
if T(G[0]) then
_t669 = _M.D.GOODS[0]
else
_t669 = 0
end
local _t671 = (1 - _t669)
local _t670
if T(G[1]) then
_t670 = _M.D.GOODS[1]
else
_t670 = 0
end
rest = (_t671 - _t670)
end
do
local _t672 = Object_keys(b)
for _t673 = 0, _t672.n - 1 do
local k = _t672[_t673]
do
t[k] = ((b[k] / sum) * rest)
end
end
end
forEach(G, function(k, i)
t[k] = (OR(t[k], 0) + _M.D.GOODS[i])
local _t674 = t[k]
return _t674
end)
if T(o) then
local w_, m
w_ = Mmax(OR(t[o], 0), _M.D.STOCK[(includes(G, o) and 0 or 1)])
m = ((1 - w_) / Mmax(0.000001, (1 - OR(t[o], 0))))
do
local _t675 = Object_keys(t)
for _t676 = 0, _t675.n - 1 do
local k = _t675[_t676]
do
t[k] = (t[k] * m)
end
end
end
t[o] = w_
end
self.rl = OBJ({key = key, t = t}, _K[149])
do
return t
end
end
_M.Run.openCont = function(self, c)
local k, R, n, got, dbl, N
k = _M.D.CONTAINERS[c.k]
R = self.R
if T(k.sp) then
do
return self:openSp(c, k)
end
end
self.log.searched = self.log.searched + 1
self.p.stats.loot = self.p.stats.loot + 1
n = (k.rolls[0] + I0((R() * ((k.rolls[1] - k.rolls[0]) + 1))))
got = OBJ({}, nil)
if LT(R(), self.st.luck) then
n = n + 1
end
if (self.room.kind == "store") then
n = n + 1
end
dbl = (includes(self.cp.evos, "jackpot") and LT(R(), 0.2))
if T(dbl) then
n = (n * 2)
end
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
local id
do
local _t677
if T(k.only) then
_t677 = k.only[I0((R() * LEN(k.only)))]
else
_t677 = _M.wpick(R, self:roomLoot())
end
id = _t677
end
if T(self:addMat(id, ((id == "ammo") and 2 or 1))) then
got[id] = (OR(got[id], 0) + 1)
end
end
i = i + 1
end
end
self:emit("loot", OBJ({x = c.x, y = c.y, got = got, dbl = dbl, full = LE(self.st.bag, self.bagN), k = c.k, night = self.night}, _K[150]))
self:tellSwap(Object_keys(got))
N = self.night
self.log[(T(N) and "contNight" or "contDay")] = self.log[(T(N) and "contNight" or "contDay")] + 1
do
local _t680 = R()
local _t679 = ((k.gear * (T(self.T.lok) and 1.4 or 1)) * (1 + self.st.luck))
local _t678
if T(N) then
_t678 = _M.C.nightGear
else
_t678 = 1
end
if LT(_t680, (_t679 * _t678)) then
do
local _t687 = self.log[(T(N) and "gearNight" or "gearDay")]
local _t684 = c.x
local _t685 = (c.y - 30)
local _t682 = k.tier
local _t681
if T(N) then
_t681 = _M.C.nightTier
else
_t681 = 0
end
local _t686 = (_t682 + _t681)
local _t683 = k.min
if not T(_t683) then
_t683 = (T(self.dm.empty) and 2 or 0)
end
push(_t687, self:dropGear(_t684, _t685, _t686, _t683, k.slots))
end
end
end
if (T(k.item) and LT(self.p.items[k.item], _M.E.itemMax(self.p, k.item))) then
self.p.items[k.item] = self.p.items[k.item] + 1
end
if T(k.trap) then
self:spring((LT(2, self.zi) and 3 or 2))
end
if (T(self.uq.stamp) and (MOD(self.log.searched, 8) == 0)) then
self:dropGear(c.x, (c.y - 30), 0.8)
end
self:gainXp((((5 + (k.tier * 4)) * (1 + (0.09 * (self.elv - 1)))) * self.st.sxp), c.x, (c.y - 40))
self:noise(c.x, 90)
end
_M.Run.hurt = function(self, dmg, x, src, o)
local sb, p, a, d, fk, K, blk
if (((T(self.night) and (not T(self.first))) and (not T(self.gate))) and (src ~= "cart")) then
dmg = (dmg * _M.C.nightDmg)
end
sb = self.boss
do
local _t691 = ((T(sb) and T(sb.b.name)) and (src == sb.type))
if _t691 then
local _t690 = ((T(self.hazNow) or (sb.atk == "needle")) or (sb.atk == "shove"))
if not _t690 then
local _t689 = T(sb.atk)
if _t689 then
local _t688 = _M.D.BOSS_MOVES[sb.atk]
if not T(_t688) then
_t688 = OBJ({}, nil)
end
_t689 = T(_t688.cd)
end
_t690 = _t689
end
_t691 = _t690
end
self.sigHit = (not (not _t691))
end
p = self.pl
if T(self.over) then
do
return false
end
end
if (LT(0.04, p.dodgeT) or T(p.dash)) then
if ((not T(p.perf)) and LT(0, p.dodgeT)) then
p.perf = true
p.counter = 1.6
p.stam = Mmin(self.st.stam, (p.stam + 22))
self.slow = 0.42
self.log.perfect = self.log.perfect + 1
self.perfAt = self.t
if T(self.dm.thin) then
self:heal((self.st.hp * 0.03))
end
if T(self.uq.lasttrain) then
p.finT = 2
end
if T(self.uq.heel) then
p.stam = self.st.stam
end
self:onPerfect()
if T(self.uq.stopped) then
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
self:emit("perfect", OBJ({x = p.x, y = p.y}, _K[61]))
end
do
return false
end
end
if LT(0, p.inv) then
do
return false
end
end
if (includes(self.cp.evos, "fortress") and LE(p.fort, 0)) then
p.fort = 20
p.inv = 0.5
self:emit("fort", OBJ({x = p.x, y = p.y}, _K[61]))
do
return false
end
end
a = self.st.armor
d = ((dmg * (1 - a)) * self:hurtMul(x))
if LT(0, p.guard) then
d = (d * 0.2)
end
fk = p.fk
if ((T(fk) and (fk.f == "guard")) and LT(0, fk.t)) then
local f
d = (d * 0.4)
f = sort(filter(self.foes, function(e)
local _t692 = self:canAim(e)
if T(_t692) then
_t692 = (e.type == src)
end
local _t693 = _t692
if T(_t693) then
_t693 = (Mabs((e.x - x)) < 60)
end
return _t693
end), function(a, b)
return (Mabs((a.x - x)) - Mabs((b.x - x)))
end)[0]
self:emit("forkHit", OBJ({f = "guard", x = (p.x + (_M.sign((x - p.x)) * 18)), y = (p.y - 36), d = _M.sign((x - p.x))}, _K[151]))
if T(f) then
self:hitFoe(f, (fk.W * fk.v), OBJ({src = "echo", kx = (_M.sign((f.x - p.x)) * 200), poise = 30, stun = 0.5}, _K[152]))
if T(self.over) then
do
return true
end
end
end
end
K = self.pk
if (T(K.hardhat) and (self.hatR ~= self.room.id)) then
self.hatR = self.room.id
d = (d * 0.5)
self:emit("perk", OBJ({k = "hardhat", x = p.x, y = (p.y - 66)}, _K[148]))
end
if (T(K.beanie) and LT(p.hp, (self.st.hp * 0.4))) then
d = (d * 0.84)
end
do
local _t696 = T(K.hiking)
if _t696 then
local _t695 = self.t
local _t694 = self.dodgeAt
if not T(_t694) then
_t694 = (-9)
end
_t696 = ((_t695 - _t694) < 2.5)
end
if _t696 then
d = (d * 0.85)
end
end
if (T(K.denim) and LT(0, p.use)) then
d = (d * 0.6)
end
if LT(0, p.bul) then
p.bulStore = (p.bulStore + d)
d = (d * 0.2)
end
do
local _t697 = (LT(0, p.block) and self.mv.block)
if T(_t697) then
_t697 = (src ~= "cart")
end
local _t698 = _t697
if T(_t698) then
_t698 = (((x - p.x) * p.dir) > (-6))
end
blk = _t698
end
if T(blk) then
d = (d * (1 - self.mv.block.cut))
p.block = 0
p.rip = 1.4
self:emit("blocked", OBJ({x = (p.x + (p.dir * 18)), y = (p.y - 34)}, _K[61]))
if (self.tw.id == "ring") then
self:blast(p.x, (p.y - 30), self.tw.r, (self:wdmg() * self.tw.m), OBJ({src = "echo", poise = 24}, _K[93]))
self:emit("slam", OBJ({x = p.x, y = p.y, r = self.tw.r, style = "steel"}, _K[91]))
end
end
p.calm = 0
p.wardOn = false
if LT(0, p.ward) then
local w_
w_ = Mmin(p.ward, d)
p.ward = 0
d = (d - w_)
self:emit("wardHit", OBJ({x = p.x, y = p.y}, _K[61]))
end
d = Mmax(0, Mround(d))
if (T(o) and T(o.min)) then
d = Mmax(0, Mmin(d, Mceil((p.hp - o.min))))
end
if ((LE(p.hp, d) and T(self.uq.fragile)) and (not T(self.saved))) then
self.saved = true
p.hp = (d + 1)
self:emit("saved", OBJ({x = p.x, y = p.y}, _K[61]))
end
p.hp = (p.hp - d)
if (((LE((self.st.hp * _M.C.wound.at), d) and LT(0, p.hp)) and (not T(self.uq.padded))) and (not (((self.zi == 0) and (not T(self.deep))) and LE(self.p.stats.runs, 2)))) then
local w0
w0 = p.wound
p.wound = MminV((self.st.hp * _M.C.wound.max), (p.wound + (d * _M.C.wound.part)), (self.st.hp - p.hp))
if LT(w0, p.wound) then
self.log.wounds = (OR(self.log.wounds, 0) + 1)
self:emit("wound", OBJ({x = p.x, y = p.y}, _K[61]))
end
end
p.inv = ((self.saved == true) and 1.5 or (T(K.knee) and 0.9 or 0.65))
if T(K.rubber) then
local f
f = find(self.foes, function(e)
return ((((not T(e.dead)) and (not T(e.boss))) and (e.type == src)) and (Mabs((e.x - x)) < 40))
end)
if T(f) then
f.stagger = Mmax(f.stagger, 0.7)
f.atk = nil
if (f.st == "wind") then
f.st = "chase"
end
self:emit("zap", OBJ({x = p.x, y = (p.y - 34), x2 = f.x, y2 = (f.y - (f.h * 0.5))}, _K[92]))
end
end
if T(self.saved) then
self.saved = 2
end
p.search = nil
p.use = 0
if ((not T(blk)) and (not T(self.uq.stance))) then
p.hurt = 0.28
p.dive = nil
p.hold = 0
p.vx = (_M.sign((p.x - x)) * 230)
if (LE(p.guard, 0) and LE(p.bul, 0)) then
p.atkT = 0
p.pass = nil
end
end
do
local q
q = self.order
do
local _t700 = ((T(q) and (q.id == "parcel")) and (not T(q.broken)))
if _t700 then
q.hits = q.hits + 1
local _t699 = q.hits
_t700 = (_t699 >= 3)
end
if _t700 then
q.broken = true
self:emit("broken")
end
end
end
self.log.dmgTaken = (self.log.dmgTaken + d)
self.log.last = src
self.stop = Mmax(self.stop, 0.06)
self:emit("hurt", OBJ({x = p.x, y = p.y, dmg = d, src = src, blk = blk, from = x}, _K[153]))
if ((LE(p.hp, 0) and T(self.T.s3)) and (not T(self.wind2))) then
self.wind2 = true
p.hp = (self.st.hp * 0.25)
p.wound = 0
p.inv = 2
self:emit("wind2", OBJ({x = p.x, y = p.y}, _K[61]))
self:blast(p.x, (p.y - 30), 120, 1, OBJ({src = "echo", poise = 60}, _K[93]))
end
if (LE(p.hp, 0) and T(self:palSave())) then
p.inv = 2
end
if LE(p.hp, 0) then
p.hp = 0
self:finish("dead")
end
do
return true
end
end
_M.Run.heavy = function(self, e)
do
return ((not (not T(e.boss))) or LT(25, e.b.poise))
end
end
_M.Run.liftV = function(self, e)
local n
if T(e.boss) then
do
return 0
end
end
if T(self:heavy(e)) then
do
return (-90)
end
end
n = OR(e.jug, 0)
do
return (LE(_M.D.ACT.jug, n) and (-120) or (((-_M.D.ACT.lift) * (T(e.elite) and 0.85 or 1)) * (1 - (n * 0.14))))
end
end
_M.Run.lungeTo = function(self, rg, mx)
local p, A, near, t, d
p = self.pl
A = _M.D.ACT.lunge
near = function(d, r)
local b, bd
b = nil
bd = r
do
local _t701, _t702 = ITER(self.foes), 0
while _t702 < _t701.n do
local f
f = _t701[_t702]
_t702 = _t702 + 1
do
if ((T(self:canAim(f)) and (f.st ~= "lurk")) and (Mabs((f.y - p.y)) < 60)) then
local q
q = (((f.x - p.x) * d) - (f.w / 2))
if ((q > (-f.w)) and LT(q, bd)) then
bd = q
b = f
end
end
end
end
end
do
return b
end
end
t = near(p.dir, (rg + A.max))
if (((not T(t)) and (Mabs(mx) < 0.2)) and T(near((-p.dir), (rg + 20)))) then
p.dir = (-p.dir)
p.vx = (-p.vx)
t = near(p.dir, (rg + A.max))
end
if (not T(t)) then
do return end
end
d = _M.clamp(((((t.x - p.x) * p.dir) - (t.w / 2)) - (rg * 0.6)), 0, A.max)
if T(p.plat) then
d = Mmin(d, Mmax(0, (LT(0, p.dir) and (((p.plat.x + p.plat.w) - 6) - p.x) or ((p.x - p.plat.x) - 6))))
end
if LT(d, 6) then
do return end
end
p.lng = Mmax(0.07, (p.atkDur * 0.34))
p.lngV = (p.dir * Mmin(A.v, (d / p.lng)))
self.log.lunge = (OR(self.log.lunge, 0) + 1)
if LT(36, d) then
self:emit("lunge", OBJ({x = p.x, y = p.y, d = p.dir}, _K[96]))
end
end
_M.Run.airHit = function(self, e, fin)
local p, A
p = self.pl
A = _M.D.ACT
if LT(OR(p.airN, 0), A.airN) then
p.airN = (OR(p.airN, 0) + 1)
p.vy = Mmin(p.vy, A.airV)
p.airT = 0.26
end
self.log.air = (OR(self.log.air, 0) + 1)
if ((T(e.dead) or T(self:heavy(e))) or T(e.ground)) then
do return end
end
e.launch = 1
e.stagger = Mmax(e.stagger, 0.6)
if T(fin) then
e.vy = 780
e.vx = (p.dir * 60)
e.spike = 1
self:emit("spike", OBJ({x = e.x, y = (e.y - (e.h * 0.5))}, _K[61]))
else
e.vy = Mmin(e.vy, A.foeV)
e.vx = ((p.vx * 0.6) + (p.dir * 24))
end
end
_M.Run.thump = function(self, e)
local s, W
s = e.spike
e.launch = 0
e.spike = 0
e.stagger = Mmax(e.stagger, 0.42)
e.prone = (self.t + 0.38)
self:emit("thump", OBJ({x = e.x, y = e.y, big = s}, _K[154]))
if (not T(s)) then
do return end
end
W = self:wdmg()
self:rawHit(e, (W * 0.5))
do
local _t703, _t704 = ITER(self.foes), 0
while _t704 < _t703.n do
local f
f = _t703[_t704]
_t704 = _t704 + 1
do
if ((((((f ~= e) and (not T(f.dead))) and (not T(f.boss))) and (not LT(0, f.charm))) and (Mabs((f.x - e.x)) < 74)) and (Mabs((f.y - e.y)) < 40)) then
self:rawHit(f, (W * 0.4))
if ((not T(f.dead)) and (not T(self:heavy(f)))) then
f.stagger = Mmax(f.stagger, 0.5)
f.vx = (_M.sign((f.x - e.x)) * 150)
f.vy = (-200)
f.ground = false
f.launch = 1
end
end
end
end
end
end
_M.Run.bowl = function(self, e)
local B, d
B = _M.D.ACT.bowl
if (((not LT(self.t, e.fly)) or (not T(e.bowled))) or LT(Mabs(e.vx), B.v)) then
do return end
end
d = _M.sign(e.vx)
do
local _t705, _t706 = ITER(self.foes), 0
while _t706 < _t705.n do
local f
f = _t705[_t706]
_t706 = _t706 + 1
repeat
do
local v
if (((((((((f == e) or T(f.dead)) or T(f.boss)) or LT(0, f.charm)) or (f.st == "lurk")) or includes(e.bowled, f.id)) or (((f.x - e.x) * d) < (-4))) or (Mabs((f.x - e.x)) > (((e.w + f.w) / 2) + 5))) or (Mabs((f.y - e.y)) > 48)) then
do break end
end
push(e.bowled, f.id)
v = e.vx
e.vx = (e.vx * 0.62)
self.log.bowl = (OR(self.log.bowl, 0) + 1)
self:emit("bowl", OBJ({x = ((e.x + f.x) / 2), y = (f.y - (f.h * 0.55)), d = d}, _K[96]))
self:rawHit(f, (self:wdmg() * B.m))
if T(f.dead) then
do break end
end
f.aware = true
f.stagger = Mmax(f.stagger, (T(self:heavy(f)) and 0.3 or B.stun))
if ((f.st == "wind") or (f.st == "idle")) then
f.st = "chase"
end
f.atk = nil
if (not T(self:heavy(f))) then
f.vx = (v * 0.85)
f.vy = (-230)
f.ground = false
f.launch = 1
f.fly = (self.t + 0.6)
f.bowled = ARR({[0] = e.id}, 1)
end
end
until true
end
end
end
_M.Run.diveLand = function(self)
local p, A, W, w_
p = self.pl
A = _M.D.ACT.dive
p.dive = nil
p.diveCd = A.cd
p.atkLock = A.rest
p.vx = (p.vx * 0.3)
p.inv = Mmax(p.inv, 0.1)
self.log.dive = (OR(self.log.dive, 0) + 1)
self:emit("diveLand", OBJ({x = p.x, y = p.y, r = A.r}, _K[101]))
self:noise(p.x, 260)
W = (self:wdmg() * A.m)
w_ = _M.D.MELEE[self.wep.base]
do
local _t707, _t708 = ITER(self.foes), 0
while _t708 < _t707.n do
local e
e = _t707[_t708]
_t708 = _t708 + 1
do
if ((T(self:canAim(e)) and LT(Mabs((e.x - p.x)), (A.r + (e.w / 2)))) and (Mabs((e.y - p.y)) < 62)) then
self:hitFoe(e, W, OBJ({src = "melee", fin = 1, kx = (_M.sign((e.x - p.x)) * 190), ky = (self:liftV(e) * 0.8), poise = (w_.poise * 2)}, _K[155]))
end
end
end
end
p.hold = Mmin(OR(p.hold, 0), 0.07)
self:hitProps(function(q)
return ((Mabs((q.x - p.x)) < ((A.r * 0.7) + (q.w / 2))) and (Mabs(p.y) < 20))
end, p.dir)
end
_M.Run.isGrog = function(self, e)
do
return (((((not T(e.dead)) and LT(self.t, e.grog)) and LT(0, e.stagger)) and (not T(e.launch))) and (not LT(0, e.down)))
end
end
_M.Run.tryExec = function(self, mx)
local p, X, t, bd
p = self.pl
X = _M.D.ACT.exe
t = nil
bd = X.r
do
local _t709, _t710 = ITER(self.foes), 0
while _t710 < _t709.n do
local e
e = _t709[_t710]
_t710 = _t710 + 1
do
if ((T(self:canAim(e)) and T(self:isGrog(e))) and (Mabs((e.y - p.y)) < 40)) then
local dx, q
dx = (e.x - p.x)
q = Mabs(dx)
do
local _t712 = LT(q, bd)
if _t712 then
local _t711
if (Mabs(mx) < 0.2) then
_t711 = ((q < 70) or ((dx * p.dir) > 0))
else
_t711 = ((dx * mx) > 0)
end
_t712 = _t711
end
if _t712 then
bd = q
t = e
end
end
end
end
end
end
if (not T(t)) then
do
return false
end
end
p.atkBuf = 0
p.atkT = 0
p.pass = nil
p.search = nil
p.lng = 0
p.dir = _M.sign((t.x - p.x))
p.exe = OBJ({e = t, t = X.dur, x0 = p.x, hit = 0}, _K[156])
p.inv = Mmax(p.inv, (X.dur + 0.3))
t.hold = 0
self:emit("exeGo", OBJ({x = t.x, y = (t.y - (t.h * 0.5))}, _K[61]))
do
return true
end
end
_M.Run.stepExec = function(self, dt)
local p, x, e, X, q
p = self.pl
x = p.exe
e = x.e
X = _M.D.ACT.exe
x.t = (x.t - dt)
p.vx = 0
q = (X.dur - x.t)
if ((not T(x.hit)) and (T(e.dead) or (not includes(self.foes, e)))) then
p.exe = nil
do return end
end
if (not T(x.hit)) then
local k, to
k = Mmin(1, (q / 0.16))
to = (e.x - (p.dir * ((e.w / 2) + 20)))
p.x = _M.clamp((x.x0 + (((to - x.x0) * k) * (2 - k))), 14, (self.len - 14))
e.stagger = 0.5
e.vx = 0
e.grog = (self.t + 0.5)
if LE(X.at, q) then
local hp
x.hit = 1
self.log.exe = (OR(self.log.exe, 0) + 1)
hp = (LT(p.hp, (self:cap() * 0.8)) or (not T(self.gun)))
self:emit("exe", OBJ({x = e.x, y = (e.y - (e.h * 0.6)), d = p.dir, hp = hp}, _K[157]))
self:hitFoe(e, (e.max * 4), OBJ({src = "melee", fin = 1, crit = true, ignore = 1, kx = (p.dir * 330), ky = (-300), poise = 40}, _K[158]))
if T(hp) then
self:heal((self.st.hp * X.heal))
else
self.p.mats.ammo = (self.p.mats.ammo + 2)
end
self.stop = Mmax(self.stop, 0.05)
self.slow = Mmax(self.slow, 0.3)
end
end
if LE(x.t, 0) then
p.exe = nil
p.atkT = 0
p.atkLock = 0
end
end
_M.Run.diffN = function(self)
do
return ((self.p.diff == nil) and 1 or self.p.diff)
end
end
_M.Run.turnOk = function(self, e)
local n
if T(self.pl.exe) then
do
return false
end
end
n = 0
do
local _t713, _t714 = ITER(self.foes), 0
while _t714 < _t713.n do
local f
f = _t713[_t714]
_t714 = _t714 + 1
do
if ((((not T(f.dead)) and (not T(f.boss))) and (f.st == "wind")) and ((not (not T(f.b.ranged))) == (not (not T(e.b.ranged))))) then
n = n + 1
end
end
end
end
do
return LT(n, _M.D.ACT.turn.n[self:diffN()])
end
end
_M.Run.toDojo = function(self, i)
local p
self.dojo = OBJ({i = i, n = 0, t = 0, done = 0, wait = 0}, _K[159])
self.wx = "clear"
self.time = 9999
self.boss = nil
self.order = nil
self.evt = nil
self.goal = nil
self.conts = ARR({}, 0)
self.props = ARR({}, 0)
self.wires = ARR({}, 0)
self.exits = ARR({}, 0)
self.plats = ARR({}, 0)
self.haz = ARR({}, 0)
self.foes = ARR({}, 0)
p = self.pl
p.x = (self.len / 2)
p.y = 0
do
p.vy = 0
local _t715 = p.vy
p.vx = _t715
end
self:dojoFoes()
end
_M.Run.dojoFoes = function(self)
local L, p, s0
L = _M.D.TECH[self.dojo.i].dr
p = self.pl
s0 = (LT((self.len * 0.6), p.x) and (-1) or (LT(p.x, (self.len * 0.4)) and 1 or p.dir))
while true do
if not LT(LEN(filter(self.foes, function(e)
return (not T(e.dead))
end)), L.foes) then break end
do
local k, s, e
k = LEN(filter(self.foes, function(e)
return (not T(e.dead))
end))
do
local _t716
if (T(L.line) or (L.foes == 1)) then
_t716 = s0
else
_t716 = (TN(MOD(k, 2)) and (-s0) or s0)
end
s = _t716
end
e = self:spawn("walker", _M.clamp((p.x + (s * (110 + (k * 34)))), 30, (self.len - 30)), 0, OBJ({aware = true}, _K[62]))
e.max = Mround((self:wdmg(1) * 9))
e.hp = (T(L.weak) and Mround((e.max * 0.5)) or e.max)
e.dmg = 0.5
e.atkCd = (T(L.hit) and 1.1 or 99)
e.dir = _M.sign((p.x - e.x))
end
end
end
_M.Run.stepDojo = function(self, dt)
local J, T_, L, p, has_, k
J = self.dojo
T_ = _M.D.TECH[J.i]
L = T_.dr
p = self.pl
has_ = function(t)
return some(self.ev, function(e)
return (e.t == t)
end)
end
J.t = (J.t + dt)
self.time = 9999
self.drops = ARR({}, 0)
p.hp = Mmax(p.hp, (self.st.hp * 0.7))
p.wound = 0
if T(p.ground) then
p.stam = Mmin(self.st.stam, (p.stam + (30 * dt)))
end
do
local _t717, _t718 = ITER(self.foes), 0
while _t718 < _t717.n do
local e
e = _t717[_t718]
_t718 = _t718 + 1
do
if (not T(e.dead)) then
if (not T(L.hit)) then
e.atkCd = 99
end
if ((not T(L.weak)) and LT(e.hp, (e.max * 0.45))) then
e.hp = e.max
end
end
end
end
end
if (T_.id == "dodge") then
do
local _t719, _t720 = ITER(self.foes), 0
while _t720 < _t719.n do
local e
e = _t719[_t720]
_t720 = _t720 + 1
do
local w_
if ((e.st ~= "wind") and LT(0.8, e.atkCd)) then
e.atkCd = 0.8
end
w_ = (e.st == "wind")
do
local _t723 = (((T(e.dw) and (not w_)) and LE(e.stagger, 0)) and (not LT(0, p.counter)))
if _t723 then
local _t722 = self.t
local _t721 = self.dodgeAt
if not T(_t721) then
_t721 = (-9)
end
_t723 = ((_t722 - _t721) < 0.3)
end
if (_t723 and (Mabs((e.x - p.x)) < 150)) then
p.counter = 1.6
self.slow = 0.42
self.perfAt = self.t
self:emit("perfect", OBJ({x = p.x, y = p.y}, _K[61]))
end
end
e.dw = w_
end
end
end
end
if LT(0, J.done) then
do return end
end
k = 0
if (T_.id == "combo") then
k = some(self.ev, function(e)
return (((e.t == "hit") and (e.src == "melee")) and e.fin)
end)
else
if (T_.id == "dodge") then
k = has_("perfect")
else
if (T_.id == "upper") then
do
local _t724 = has_("lift")
if T(_t724) then
_t724 = p.up
end
k = _t724
end
else
if (T_.id == "air") then
k = (((not T(p.ground)) and (not T(p.dive))) and some(self.ev, function(e)
return ((e.t == "hit") and (e.src == "melee"))
end))
else
if (T_.id == "dive") then
do
local _t725 = has_("diveLand")
if T(_t725) then
_t725 = has_("hit")
end
k = _t725
end
else
if (T_.id == "bowl") then
do
local _t726 = has_("bowl")
if not T(_t726) then
_t726 = has_("wallHit")
end
k = _t726
end
else
k = has_("exe")
end
end
end
end
end
end
if T(k) then
J.n = J.n + 1
self:emit("drill", OBJ({n = J.n, need = L.n, x = p.x, y = (p.y - 80)}, _K[160]))
if LE(L.n, J.n) then
J.done = self.t
end
end
if LT(LEN(filter(self.foes, function(e)
return (not T(e.dead))
end)), L.foes) then
J.wait = (J.wait + dt)
if LT(0.9, J.wait) then
J.wait = 0
self:dojoFoes()
end
else
J.wait = 0
end
end
_M.Run.pressFoes = function(self, dt)
local p, A, t, bd
if T(self.dojo) then
do return end
end
p = self.pl
A = _M.D.ACT.turn
if (T(p.exe) or LT(0, p.stealth)) then
self.calmT = 0
do return end
end
t = nil
bd = 320
do
local _t727, _t728 = ITER(self.foes), 0
while _t728 < _t727.n do
local e
e = _t727[_t728]
_t728 = _t728 + 1
repeat
do
local q
if ((T(e.dead) or LT(0, e.charm)) or (not T(e.aware))) then
do break end
end
if ((e.st == "wind") or (T(e.boss) and T(self.gate))) then
self.calmT = 0
do return end
end
if (((((T(e.boss) or T(e.b.ranged)) or T(e.b.scream)) or LT(0, e.stagger)) or LT(0, e.down)) or (e.st ~= "chase")) then
do break end
end
q = Mabs((e.x - p.x))
if (LT(q, bd) and (Mabs((e.y - p.y)) < 60)) then
bd = q
t = e
end
end
until true
end
end
if (not T(t)) then
do return end
end
self.calmT = (OR(self.calmT, 0) + dt)
if LT(self.calmT, (A.calm[self:diffN()] * ((T(self.first) and (self.zi == 0)) and 1.7 or 1))) then
do return end
end
self.calmT = 0
t.rush = (self.t + 1.3)
t.atkCd = 0
self:emit("rush", OBJ({x = t.x, y = (t.y - t.h)}, _K[61]))
end
_M.Run.stepFoe = function(self, e, dt)
local p, R, wasOpen, py
p = self.pl
R = self.R
if LT(0, e.flash) then
e.flash = (e.flash - dt)
end
if LT(0, e.hold) then
e.hold = (e.hold - dt)
do return end
end
wasOpen = e.open
e.open = self:isOpen(e)
if (T(e.open) and (not T(wasOpen))) then
self.log.opens = self.log.opens + 1
self:emit("open", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
if T(e.dead) then
e.deadT = (e.deadT + dt)
e.vx = (e.vx * (LT(e.y, 0) and 0.985 or 0.9))
e.x = (e.x + (e.vx * dt))
if (LT(e.deadT, 0.8) and LT(e.y, 0)) then
self:bowl(e)
end
if (LT(e.y, 0) and (not T(e.ground))) then
local py
py = e.y
e.vy = (e.vy + (_M.G * dt))
e.y = (e.y + (e.vy * dt))
self:land(e, e.w, py)
end
if (LT(e.x, 14) or LT((self.len - 14), e.x)) then
e.x = _M.clamp(e.x, 14, (self.len - 14))
e.vx = (e.vx * (-0.3))
end
if LT(6, e.deadT) then
e.gone = true
end
do return end
end
if LT(0, e.burn) then
e.burn = (e.burn - dt)
e.bt = (OR(e.bt, 0) + dt)
if LT(0.5, e.bt) then
e.bt = 0
self:hitFoe(e, e.burnD, OBJ({src = "dot"}, _K[90]))
if T(e.dead) then
do return end
end
end
if LE(e.burn, 0) then
e.burnD = 0
end
end
if LT(0, e.toxT) then
e.toxT = (e.toxT - dt)
e.tt = (OR(e.tt, 0) + dt)
if LT(0.5, e.tt) then
e.tt = 0
self:hitFoe(e, (((self:wdmg() * 0.05) * 0.5) * e.tox), OBJ({src = "dot", tox = 1}, _K[161]))
if T(e.dead) then
do return end
end
end
if LE(e.toxT, 0) then
e.tox = 0
end
end
if LT(0, e.poise) then
e.poise = Mmax(0, (e.poise - ((T(e.boss) and 9 or 14) * dt)))
end
if LT(0, e.atkCd) then
e.atkCd = (e.atkCd - dt)
end
if LT(0, e.root) then
e.root = (e.root - dt)
end
if LT(0, e.drop) then
e.drop = (e.drop - dt)
end
py = e.y
if (T(e.boss) and T(self.gate)) then
if (not T(e.sig)) then
e.sig = map(e.b.sig, function(m, i)
return OBJ({m = m, cd = (T(i) and (1.5 + (self.R() * 2)) or (3.6 + (self.R() * 1.8))), n = 0}, _K[162])
end)
end
forEach(e.sig, function(s, i)
if ((not T(i)) or (e.phase == 2)) then
s.cd = (s.cd - dt)
end
end)
end
if LT(0, e.down) then
e.down = (e.down - dt)
e.vx = (e.vx * 0.8)
if LE(e.down, 0) then
e.hp = Mround((e.max * _M.D.TRAITS.rise.hp))
e.st = "chase"
e.atkCd = 0.5
self:emit("rose", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
else
if (T(e.launch) or LT(0, e.stagger)) then
e.stagger = ((T(e.launch) and (not T(e.ground))) and Mmax(e.stagger, 0.16) or (e.stagger - dt))
e.vx = (e.vx * Mpow((T(e.ground) and 0.002 or 0.45), dt))
else
if LT(0, e.charm) then
self:stepCharm(e, dt)
else
if T(e.boss) then
self:stepBoss(e, dt)
else
local dc, T_, dx, adx, dy, sp
do
local _t729 = self.decoy
if T(_t729) then
_t729 = (not T(e.dead))
end
dc = _t729
end
do
local _t730
if T(dc) then
_t730 = self.decoy
else
_t730 = p
end
T_ = _t730
end
dx = (T_.x - e.x)
adx = Mabs(dx)
dy = (T_.y - e.y)
do
local _t732 = (((e.spd * (T(self.night) and 1.25 or 1)) * (LT(0, e.slow) and 0.5 or 1)) * (1 + (OR(e.rageN, 0) * _M.D.TRAITS.rage.v)))
local _t731
if LT(self.t, e.rush) then
_t731 = _M.D.ACT.turn.rush
else
_t731 = 1
end
sp = (_t732 * _t731)
end
if (LT(0, e.lure) and (not T(e.aware))) then
local lx
e.lure = (e.lure - dt)
e.sus = 0
lx = (e.lureX - e.x)
if (Mabs(lx) > (26 + (MOD(e.id, 4) * 10))) then
e.dir = _M.sign(lx)
e.vx = (e.dir * Mmax(90, (sp * 1.5)))
else
e.vx = 0
end
if ((T(e.plat) and (Mabs(lx) < 140)) and LT(e.y, (-20))) then
e.drop = 0.25
e.y = (e.y + 2)
end
if LE(e.lure, 0) then
e.home = e.x
end
else
if ((e.st == "idle") or (e.st == "lurk")) then
local front, see
e.t = (e.t - dt)
if (e.st == "idle") then
if LE(e.t, 0) then
e.t = (1.5 + (R() * 2.5))
e.wander = (LT(R(), 0.5) and 0 or (LT(R(), 0.5) and (-1) or 1))
if (Mabs((e.x - e.home)) > 90) then
e.wander = _M.sign((e.home - e.x))
end
if T(e.wander) then
e.dir = e.wander
end
end
e.vx = ((OR(e.wander, 0) * sp) * 0.35)
else
e.vx = 0
end
front = ((dx * e.dir) > 0)
see = ((e.st == "lurk") and 74 or (front and 235 or 70))
if LT(0, p.stealth) then
see = 0
end
see = (see * ((1 - (self.st.hush * 0.5)) * self:seeK()))
if (LT(adx, see) and (Mabs(dy) < 130)) then
e.sus = (e.sus + (dt * ((adx < 90) and 5 or 2.2)))
if LT(0.5, e.sus) then
e.aware = true
e.st = "chase"
e.atkCd = (T(e.b.lurk) and 0.05 or 0.35)
self:emit("alert", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
else
e.sus = Mmax(0, (e.sus - dt))
end
else
if (e.st == "chase") then
if LT(0, p.stealth) then
e.vx = 0
e.lost = (OR(e.lost, 0) + dt)
else
local far, seen, near
e.dir = _M.sign(dx)
far = (not (not (T(e.b.ranged) or T(e.b.scream))))
seen = ((not far) or self:onView(e.x))
do
local _t733 = (LT(adx, e.b.range) and seen)
if T(_t733) then
_t733 = (Mabs(dy) < (T(e.b.ranged) and 190 or 50))
end
near = _t733
end
if ((T(near) and LE(e.atkCd, 0)) and T(self:turnOk(e))) then
e.st = "wind"
do
e.tot = (T(e.rageN) and Mmax(Mmin(e.b.wind, _M.D.TRAITS.rage.wind), (e.b.wind / (1 + (e.rageN * _M.D.TRAITS.rage.v)))) or e.b.wind)
local _t734 = e.tot
e.t = _t734
end
e.vx = 0
self:emit("wind", OBJ({id = e.id}, _K[132]))
else
if ((T(e.b.ranged) and (adx < 120)) and T(seen)) then
e.vx = (((-e.dir) * sp) * 0.8)
else
if ((not T(seen)) or (adx > (T(e.b.ranged) and 230 or (e.b.range * 0.75)))) then
e.vx = (e.vx + _M.clamp(((e.dir * sp) - e.vx), ((-900) * dt), (900 * dt)))
else
e.vx = (e.vx * 0.8)
end
end
end
if LT(0, e.root) then
e.vx = 0
end
if ((((((not T(e.b.ranged)) and T(e.ground)) and (adx < 130)) and (dy < (-50))) and (e.type ~= "bloater")) and (e.type ~= "crawler")) then
e.climb = (e.climb + dt)
if LT(((e.type == "runner") and 0.5 or 1.1), e.climb) then
e.climb = 0
e.vy = (-Msqrt(((2 * _M.G) * Mmin(150, ((-dy) + 34)))))
e.vx = _M.clamp((dx * 1.5), (-160), 160)
e.ground = false
end
else
if T(e.ground) then
e.climb = 0
end
end
if (((dy > 50) and T(e.plat)) and (adx < 120)) then
e.drop = 0.25
e.y = (e.y + 2)
end
end
else
if (e.st == "wind") then
e.t = (e.t - dt)
e.vx = (e.vx * 0.8)
if LE(e.t, 0) then
e.st = "rec"
e.t = e.b.rec
e.atkCd = (e.b.rec + 0.25)
if T(e.mean) then
e.t = (e.t * _M.C.elite.rest)
e.atkCd = (e.atkCd * _M.C.elite.rest)
end
if T(e.b.ranged) then
local Q
Q = _M.clamp((adx / 330), 0.35, 0.95)
push(self.shots, OBJ({x = (e.x + (e.dir * 14)), y = (e.y - 50), vx = (((T_.x + ((OR(T_.vx, 0) * Q) * 0.35)) - e.x) / Q), vy = ((((T_.y - 30) - (e.y - 50)) - (((0.5 * 760) * Q) * Q)) / Q), g = 760, life = 2.5, dmg = self:bite(e), own = 0, kind = "acid", r = 9, src = e.type}, _K[163]))
self:emit("spit", OBJ({x = e.x, y = (e.y - 50)}, _K[61]))
else
if T(e.b.scream) then
self:emit("scream", OBJ({x = e.x, y = (e.y - 50)}, _K[61]))
self:noise(e.x, 900)
if (adx < 230) then
p.stam = Mmax(0, (p.stam - 25))
end
if (LEN(self.foes) < 13) then
self:spawn("runner", _M.clamp((e.x + (e.dir * (-420))), 20, (self.len - 20)), 0, OBJ({aware = true}, _K[62]))
end
else
if (e.type == "runner") then
e.vx = (e.dir * 260)
else
if (e.type == "crawler") then
e.vx = (e.dir * 230)
e.vy = (-200)
e.ground = false
else
e.vx = (e.dir * 90)
end
end
e.hitT = 0.14
e.did = false
self:emit("foeSwing", OBJ({x = e.x, y = e.y, d = e.dir, type = e.type}, _K[164]))
end
end
end
else
if (e.st == "rec") then
e.t = (e.t - dt)
if LT(0, e.hitT) then
e.hitT = (e.hitT - dt)
if (((((not T(e.did)) and (not T(dc))) and ((dx * e.dir) > (-14))) and LT(adx, (e.b.range + 16))) and (Mabs((p.y - e.y)) < 56)) then
e.did = true
self:hurt(self:bite(e), e.x, e.type)
end
else
e.vx = (e.vx * 0.86)
end
if LE(e.t, 0) then
e.st = "chase"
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
e.walkT = (e.walkT + (Mabs(e.vx) * dt))
e.vy = Mmin(900, (e.vy + ((_M.G * dt) * ((T(e.launch) and (not T(e.spike))) and 0.62 or 1))))
e.x = (e.x + (e.vx * dt))
e.y = (e.y + (e.vy * dt))
self:land(e, e.w, py)
if (T(e.launch) and T(e.ground)) then
self:thump(e)
end
if T(e.dead) then
do return end
end
if ((T(e.jug) and T(e.ground)) and LE(e.stagger, 0)) then
e.jug = 0
end
self:bowl(e)
if T(self.rule.fall) then
self:fell(e)
end
self:apart(e, dt)
e.now = self:isNow(e)
do
local _t737 = (LT(self.t, e.fly) and LT(_M.D.WALL.v, Mabs(e.vx)))
if _t737 then
local _t736 = e.x
local _t735
if T(self.gate) then
_t735 = (self.arena + 22)
else
_t735 = 18
end
_t737 = (LT(_t736, _t735) or LT((self.len - 26), e.x))
end
if _t737 then
local d
d = _M.sign(e.vx)
e.fly = 0
e.vx = ((-d) * 170)
if ((not T(self:heavy(e))) and (not T(e.boss))) then
e.vy = (-270)
e.ground = false
e.launch = 1
end
self.log.wall = (OR(self.log.wall, 0) + 1)
self:emit("wallHit", OBJ({x = _M.clamp(e.x, 16, (self.len - 24)), y = (e.y - (e.h * 0.6)), d = d}, _K[96]))
self:rawHit(e, (((self:wdmg() * _M.D.WALL.m) * (T(self.T.mi4) and 3 or 1)) * OR(self.tw.wall, 1)))
if (not T(e.dead)) then
e.stagger = Mmax(e.stagger, _M.D.WALL.stun)
end
end
end
if (T(self.room.gate) and (T(e.boss) or (T(self.gate) and LT(self.arena, e.x)))) then
do
local _t739 = e.x
local _t738
if (T(self.gate) or (not T(e.aware))) then
_t738 = (self.arena + 20)
else
_t738 = 20
end
e.x = _M.clamp(_t739, _t738, (self.len - 24))
end
else
e.x = _M.clamp(e.x, 16, (self.len - 24))
end
end
_M.Run.fell = function(self, e)
local d
if (not T(e.ground)) then
do return end
end
d = (e.y - OR(e.gy, 0))
if ((T(e.shoved) and LE(self.rule.fall, d)) and (not T(e.boss))) then
self.log.ruleFall = (OR(self.log.ruleFall, 0) + 1)
self:rawHit(e, (e.max * self.rule.fallPct))
if (not T(e.dead)) then
e.stagger = Mmax(e.stagger, 1)
end
self:emit("fell", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
if (TN(d) or (Mabs(e.vx) < 40)) then
e.shoved = false
end
e.gy = e.y
end
_M.Run.apart = function(self, e, dt)
local p, d, s, gap
p = self.pl
if (((((((((LT(0, e.charm) or (not T(e.aware))) or LT(0, p.dodgeT)) or T(p.dash)) or T(p.blink)) or T(p.pass)) or (Mabs((p.y - e.y)) > 44)) or ((T(e.boss) and (e.st == "act")) and includes(ARR({[0] = "charge", "leap", "transfer", ("needle")}, 4), e.atk))) or T(p.drag)) or (T(e.boss) and (e.atk == "transfer"))) then
do return end
end
d = (e.x - p.x)
do
local _t740
if (d == 0) then
_t740 = p.dir
else
_t740 = _M.sign(d)
end
s = _t740
end
gap = ((T(e.boss) and ((e.w * 0.35) + 24) or 32) - Mabs(d))
if (gap <= 0) then
do return end
end
if T(e.boss) then
local m
m = Mmin((gap / 2), (130 * dt))
e.x = (e.x + (s * m))
do
local _t742 = (p.x - (s * m))
local _t741
if T(self.gate) then
_t741 = (self.arena + 10)
else
_t741 = 14
end
p.x = _M.clamp(_t742, _t741, (self.len - 14))
end
else
e.x = (e.x + (s * Mmin(gap, (280 * dt))))
end
end
_M.Run.spread2 = function(self, dt)
local l, p
l = filter(self.foes, function(e)
local _t743 = ((not T(e.dead)) and e.aware)
if T(_t743) then
_t743 = (not T(e.boss))
end
local _t744 = _t743
if T(_t744) then
_t744 = (not LT(0, e.charm))
end
local _t745 = _t744
if T(_t745) then
_t745 = e.ground
end
local _t746 = _t745
if T(_t746) then
_t746 = (not LT(self.t, e.fly))
end
local _t747 = _t746
if T(_t747) then
_t747 = (not LT(0, e.hitT))
end
local _t748 = _t747
if T(_t748) then
_t748 = (not LT(0, e.down))
end
return _t748
end)
p = self.pl
do
local i
i = 0
while true do
if not LT(i, LEN(l)) then break end
do
do
local j
j = (i + 1)
while true do
if not LT(j, LEN(l)) then break end
repeat
do
local a, b, dx, g, aw, bw, s, m, back, e, d, x
a = l[i]
b = l[j]
if (Mabs((a.y - b.y)) > 30) then
do break end
end
dx = (b.x - a.x)
g = (_M.C.gap - Mabs(dx))
if (g <= 0) then
do break end
end
aw = (a.st == "wind")
bw = (b.st == "wind")
do
local _t749
if (Mabs(dx) > 1) then
_t749 = _M.sign(dx)
else
_t749 = (LT(a.id, b.id) and 1 or (-1))
end
s = _t749
end
m = Mmin(g, (_M.C.gapV * dt))
do
local _t750
if (aw ~= bw) then
_t750 = (not aw)
else
_t750 = (Mabs((a.x - p.x)) > Mabs((b.x - p.x)))
end
back = _t750
end
do
local _t751
if T(back) then
_t751 = a
else
_t751 = b
end
e = _t751
end
d = (T(back) and (-s) or s)
x = (e.x + (d * m))
if T(e.plat) then
x = _M.clamp(x, (e.plat.x + 2), ((e.plat.x + e.plat.w) - 2))
end
e.x = _M.clamp(x, 16, (self.len - 24))
end
until true
j = j + 1
end
end
end
i = i + 1
end
end
end
_M.Run.isNow = function(self, e)
local U, m, d
U = _M.C.cue
if (not T(e.boss)) then
do
return (((((e.st == "wind") and LT(e.t, U)) and (not T(e.b.ranged))) and (not T(e.b.scream))) and LE(e.stagger, 0))
end
end
m = e.atk
if ((not T(m)) or LT(0, e.stagger)) then
do
return false
end
end
if ((e.st == "wind") and ((((m == "hook") or (m == "chop")) or (m == "needle")) or (m == "shove"))) then
do
return LT(e.t, (U - 0.02))
end
end
if ((e.st == "act") and (m == "transfer")) then
local d
d = ((self.pl.x - e.x) * e.dir)
do
return (((not T(e.tried)) and (d > 0)) and (d < 190))
end
end
if (e.st == "wind") then
do
local _t754
if T(_M.D.BOSS_MOVES[m].white) then
_t754 = LT(e.t, (U - 0.02))
else
local _t753
if (m == "swipe") then
_t753 = LT(e.t, U)
else
local _t752
if (m == "slam") then
_t752 = LT(e.t, (U - 0.12))
else
_t752 = false
end
_t753 = _t752
end
_t754 = _t753
end
return _t754
end
end
if (e.st ~= "act") then
do
return false
end
end
d = ((self.pl.x - e.x) * e.dir)
do
return (((m == "slam") or ((m == "leap") and LT(e.t, U))) or ((((m == "charge") and (not T(e.tried))) and (d > 0)) and (d < 150)))
end
end
_M.Run.stepCharm = function(self, e, dt)
local b, bd, tx
e.charm = (e.charm - dt)
b = nil
bd = 600
do
local _t755, _t756 = ITER(self.foes), 0
while _t756 < _t755.n do
local f
f = _t755[_t756]
_t756 = _t756 + 1
do
if (T(self:canAim(f)) and LT((Mabs((f.x - e.x)) - (LE(3, OR(f.tox, 0)) and 250 or 0)), bd)) then
bd = (Mabs((f.x - e.x)) - (LE(3, OR(f.tox, 0)) and 250 or 0))
b = f
end
end
end
end
do
local _t757
if T(b) then
_t757 = b.x
else
_t757 = (self.pl.x - (self.pl.dir * 50))
end
tx = _t757
end
e.dir = _M.sign((tx - e.x))
if (Mabs((tx - e.x)) > 34) then
e.vx = (e.dir * Mmax(120, (e.spd * 1.5)))
else
e.vx = 0
if (T(b) and LE(e.atkCd, 0)) then
e.atkCd = 0.7
do
local _t760 = b
local _t759 = ((self:wdmg() * 1.1) + e.dmg)
local _t758
if T(b.boss) then
_t758 = _M.C.petBoss
else
_t758 = 1
end
self:hitFoe(_t760, (_t759 * _t758), OBJ({kx = (e.dir * 120), poise = 16, src = "pet"}, _K[99]))
end
self:emit("foeSwing", OBJ({x = e.x, y = e.y, d = e.dir}, _K[96]))
end
end
if LE(e.charm, 0) then
e.charm = 0
if (T(e.elite) or T(e.tag)) then
e.stagger = 1
e.aware = true
e.st = "chase"
e.atkCd = 0.6
else
self:kill(e, OBJ({}, nil))
end
end
end
_M.Run.pickSig = function(self, e, adx)
if (LT(0, e.atkCd) and (not ((e.sig[0].n == 0) and LT(e.sig[0].cd, (-0.8))))) then
do
return nil
end
end
do
local _t761, _t762 = ITER(sort(slice(e.sig), function(a, b)
return (a.cd - b.cd)
end)), 0
while _t762 < _t761.n do
local s
s = _t761[_t762]
_t762 = _t762 + 1
repeat
do
local k
k = _M.D.BOSS_MOVES[s.m]
if ((LT(0, s.cd) or (T(k.max) and LT(k.max, adx))) or (T(k.uses) and LE(k.uses, s.n))) then
do break end
end
do
return s
end
end
until true
end
end
do
return nil
end
end
_M.Run.startSig = function(self, e, s, lent)
local m, from, k0, k
m = s.m
from = nil
k0 = _M.D.BOSS_MOVES[m]
s.n = s.n + 1
s.cd = (k0.cd * ((e.phase == 2) and 0.9 or 1))
if (m == "borrow") then
local l
l = filter(Object_keys(_M.D.BOSS_MOVES), function(q)
local _t763 = _M.D.BOSS_MOVES[q].lend
if T(_t763) then
_t763 = (q ~= e.lastLent)
end
local _t764 = _t763
if T(_t764) then
_t764 = (not ((q == "hook") and (Mabs((self.pl.x - e.x)) > 330)))
end
return _t764
end)
do
e.lastLent = l[I0((self.R() * LEN(l)))]
local _t765 = e.lastLent
m = _t765
end
from = find(Object_values(_M.D.BOSSES), function(b)
return (b.sig[0] == m)
end).name
end
k = _M.D.BOSS_MOVES[m]
do
e.lastM = m
local _t766 = e.lastM
e.atk = _t766
end
e.st = "wind"
do
local _t768 = k.wind
local _t767
if T(from) then
_t767 = k0.slow
else
_t767 = 1
end
e.tot = (_t768 * _t767)
local _t769 = e.tot
e.t = _t769
end
e.vx = 0
e.n = 0
e.ch = true
e.dir = _M.sign((self.pl.x - e.x))
e.say = OBJ({text = k.say, t = 2.1, name = k.name, from = from, show = (LE(s.n, 2) or (not (not T(from))))}, _K[165])
self.log.sig = (OR(self.log.sig, 0) + 1)
self:emit("tele", OBJ({m = m, id = e.id, sig = 1}, _K[166]))
self:emit("sig", OBJ({m = m, x = e.x, y = e.y}, _K[167]))
if (m == "markdown") then
local o
o = ARR({[0] = 0, (-1), (1)}, 3)
if LT(self.R(), 0.5) then
reverse(o)
end
forEach(o, function(d, i)
return push(self.haz, OBJ({k = "tag", x = _M.clamp((self.pl.x + (d * k.gap)), (self.arena + 30), (self.len - 30)), n = (i + 1), t = (((k.wind * 0.5) + k.fall) + (i * k.step)), t0 = (((k.wind * 0.5) + k.fall) + (i * k.step)), r = k.r, dmg = (self:bite(e) * k.dmg), by = e}, _K[168]))
end)
end
if (m == "train") then
push(self.haz, OBJ({k = "train", d = (LT(self.R(), 0.5) and 1 or (-1)), t = k.wind, w = k.w, h = k.h, v = k.v, dmg = (self:bite(e) * k.dmg), by = e, self = k.self}, _K[169]))
if ((self.rule.id == "cart") and (not T(self.rs.cart))) then
self.rs.cd = Mmax(self.rs.cd, 12)
self.rs.d = 0
end
end
if (m == "transfer") then
local far
far = ((self.pl.x - self.arena) > ((self.len - self.arena) / 2))
do
local _t770
if far then
_t770 = (self.arena + 30)
else
_t770 = (self.len - 34)
end
e.x = _t770
end
e.dir = (far and 1 or (-1))
self:emit("vanish", OBJ({x = e.x, y = e.y}, _K[61]))
end
if (m == "voices") then
e.seq = Array_from(OBJ({length = k.n}, _K[170]), function()
return (LT(self.R(), 0.5) and "lo" or "hi")
end)
if every(e.seq, function(q)
return (q == e.seq[0])
end) then
e.seq[2] = ((e.seq[0] == "lo") and "hi" or "lo")
end
end
end
_M.Run.sigDone = function(self, e, rec)
local q
q = ((e.phase == 2) and 1.08 or 1)
e.st = "rec"
e.t = (rec / q)
e.atkCd = (e.t + ((0.7 + (self.R() * 0.5)) * self:rest(e)))
e.atk = nil
e.ch = false
end
_M.Run.actSig = function(self, e)
local p, m, k, dx, adx, dmg
p = self.pl
m = e.atk
do
local _t771 = _M.D.BOSS_MOVES[m]
if not T(_t771) then
_t771 = OBJ({}, nil)
end
k = _t771
end
dx = (p.x - e.x)
adx = Mabs(dx)
dmg = (self:bite(e) * OR(k.dmg, 0))
e.st = "act"
e.did = false
e.tried = false
self:emit("bossAct", OBJ({m = m, x = e.x, y = e.y, d = e.dir}, _K[171]))
if (m == "till") then
push(self.haz, OBJ({k = "till", x = (e.x + (e.dir * 46)), d = e.dir, v = k.v, w = k.w, h = k.h, dmg = dmg, by = e, foe = k.foe, hit = NewSet()}, _K[172]))
self:sigDone(e, k.rec)
else
if (m == "markdown") then
self:sigDone(e, (k.rec + 0.5))
else
if (m == "hook") then
local hit
hit = (((((dx * e.dir) > 0) and LT(adx, k.len)) and LT((-k.h), p.y)) and self:hurt(dmg, e.x, e.type))
self:emit("hook", OBJ({x = e.x, y = (e.y - 22), d = e.dir, len = (T(hit) and adx or k.len)}, _K[173]))
if (T(hit) and (not T(self.over))) then
e.did = true
p.drag = OBJ({t = 0.2, x = _M.clamp((e.x + (e.dir * k.pull)), (self.arena + 14), (self.len - 16))}, _K[174])
p.atkT = 0
p.pass = nil
e.atk = "slam"
e.st = "wind"
do
e.tot = k["then"]
local _t772 = e.tot
e.t = _t772
end
self:emit("tele", OBJ({m = "slam", id = e.id, chain = 1}, _K[175]))
else
self:sigDone(e, k.rec)
end
else
if (m == "chop") then
e.n = e.n + 1
self:emit("slam", OBJ({x = (e.x + (e.dir * 50)), y = 0, r = 60, foe = 1}, _K[176]))
if ((((dx * e.dir) > (-24)) and LT((dx * e.dir), k.w)) and LT((-70), p.y)) then
do
local _t773 = self:hurt(dmg, e.x, e.type)
if not T(_t773) then
_t773 = e.hitN
end
e.hitN = _t773
end
end
if LT(e.n, k.n) then
e.st = "wind"
do
e.tot = k.next
local _t774 = e.tot
e.t = _t774
end
e.dir = _M.sign((p.x - e.x))
e.adv = k.step
self:emit("tele", OBJ({m = m, id = e.id, chain = 1}, _K[175]))
else
self:sigDone(e, k.rec)
end
else
if (m == "train") then
e.t = 1.1
else
if (m == "transfer") then
e.t = 3
else
if (m == "lights") then
self.blind = k.dark
e.t = k.wait
self:emit("lightsOff")
else
if (m == "needle") then
e.t = 0.26
else
if (m == "drip") then
do
local _t775, _t776 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t776 < _t775.n do
local s
s = _t775[_t776]
_t776 = _t776 + 1
do
push(self.props, OBJ({id = (100 + LEN(self.props)), k = "iv", x = _M.clamp((e.x + (s * k.gap)), (self.arena + 40), (self.len - 40)), y = 0, w = 30, h = 84, hp = 2, used = 0, t = k.dur, by = e}, _K[177]))
end
end
end
self:sigDone(e, k.rec)
else
if (m == "wall") then
e.t = k.dur
else
if (m == "shove") then
e.vx = (e.dir * 260)
if ((((dx * e.dir) > (-20)) and LT(adx, _M.D.BOSS_MOVES.wall.len)) and (Mabs((p.y - e.y)) < 90)) then
e.did = self:hurt((self:bite(e) * _M.D.BOSS_MOVES.wall.dmg), e.x, e.type)
end
self:sigDone(e, _M.D.BOSS_MOVES.wall.rec)
else
if (m == "gas") then
local s
s = (((p.x - self.arena) > ((self.len - self.arena) / 2)) and (-1) or 1)
do
local _t777, _t778 = ITER(ARR({[0] = p.x, ((p.x + (s * k.gap)))}, 2)), 0
while _t778 < _t777.n do
local x
x = _t777[_t778]
_t778 = _t778 + 1
do
push(self.haz, OBJ({k = "can", x = _M.clamp(x, (self.arena + 30), (self.len - 30)), x0 = e.x, t = 0.45, t0 = 0.45, r = k.r, dur = k.dur, dmg = dmg, by = e}, _K[178]))
end
end
end
self:sigDone(e, k.rec)
else
if (m == "voices") then
e.t = 0
e.n = 0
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
_M.Run.doSig = function(self, e, dt)
local p, m, k, dx, adx
p = self.pl
m = e.atk
k = _M.D.BOSS_MOVES[m]
dx = (p.x - e.x)
adx = Mabs(dx)
e.t = (e.t - dt)
e.vx = (e.vx * 0.85)
if (m == "train") then
if LE(e.t, 0) then
self:sigDone(e, k.rec)
end
else
if (m == "transfer") then
e.vx = (e.dir * k.v)
if (((not T(e.tried)) and (adx < 46)) and (Mabs((p.y - e.y)) < 78)) then
e.tried = true
do
local _t779 = self:hurt((self:bite(e) * k.dmg), e.x, e.type)
if not T(_t779) then
_t779 = e.hitN
end
e.hitN = _t779
end
end
if (((LT(0, e.dir) and LE((self.len - 30), e.x)) or (LT(e.dir, 0) and LE(e.x, (self.arena + 26)))) or LE(e.t, 0)) then
e.vx = 0
e.n = e.n + 1
if LT(e.n, k.n) then
e.dir = (-e.dir)
e.st = "wind"
do
e.tot = k.next
local _t780 = e.tot
e.t = _t780
end
self:emit("tele", OBJ({m = m, id = e.id, chain = 1}, _K[175]))
else
self:sigDone(e, k.rec)
e.stagger = k.stuck
self:emit("crash", OBJ({x = e.x, y = e.y}, _K[61]))
end
end
else
if (m == "lights") then
if LE(e.t, 0) then
e.atk = "needle"
e.st = "wind"
do
e.tot = k.sting
local _t781 = e.tot
e.t = _t781
end
e.dir = _M.sign(dx)
self:emit("tele", OBJ({m = "needle", id = e.id, chain = 1}, _K[175]))
else
e.dir = _M.sign(dx)
if (adx > 130) then
e.vx = (e.dir * 150)
end
end
else
if (m == "needle") then
local L
L = _M.D.BOSS_MOVES.lights
e.vx = (e.dir * 560)
if ((((not T(e.tried)) and ((dx * e.dir) > (-20))) and (adx < 58)) and (Mabs((p.y - e.y)) < 78)) then
e.tried = true
if T(self:hurt((self:bite(e) * L.dmg), e.x, e.type)) then
e.did = true
p.sick = L.sick
self:emit("sick", OBJ({x = p.x, y = p.y}, _K[61]))
end
end
if LE(e.t, 0) then
self:sigDone(e, L.rec)
end
else
if (m == "wall") then
e.vx = (e.dir * k.v)
if LE(e.t, 0) then
e.atk = "shove"
e.st = "wind"
do
e.tot = k.shove
local _t782 = e.tot
e.t = _t782
end
self:emit("tele", OBJ({m = "shove", id = e.id, chain = 1}, _K[175]))
end
else
if (m == "voices") then
if LE(e.t, 0) then
if LT(e.n, k.n) then
local lo
lo = (e.seq[e.n] == "lo")
push(self.haz, OBJ({k = "ring", x = e.x, r = 24, wait = k.swell, v = k.v, lo = lo, dmg = (self:bite(e) * k.dmg), by = e}, _K[179]))
self:emit("voice", OBJ({x = e.x, y = (e.y - e.h), lo = lo}, _K[180]))
e.n = e.n + 1
do
local _t783
if LT(e.n, k.n) then
_t783 = k.step
else
_t783 = 1
end
e.t = _t783
end
else
self:sigDone(e, k.rec)
end
end
else
self:sigDone(e, 0.6)
end
end
end
end
end
end
end
_M.Run.stepHaz = function(self, dt, sdt)
local p, A
p = self.pl
A = self.arena
do
local _t785 = LT(0, self.blind)
if _t785 then
self.blind = (self.blind - dt)
local _t784 = self.blind
_t785 = LE(_t784, 0)
end
if _t785 then
self.blind = 0
self:emit("lightsOn")
end
end
if T(p.drag) then
local g
g = p.drag
g.t = (g.t - dt)
p.x = (p.x + ((g.x - p.x) * Mmin(1, (dt * 14))))
p.vx = 0
if LE(g.t, 0) then
p.drag = nil
end
end
self.hazNow = true
do
local _t786, _t787 = ITER(self.haz), 0
while _t787 < _t786.n do
local h
h = _t786[_t787]
_t787 = _t787 + 1
repeat
do
h.age = (OR(h.age, 0) + dt)
if T(self:haz2(h, dt, sdt)) then
do break end
end
if (h.k == "till") then
h.x = (h.x + ((h.d * h.v) * sdt))
if (((not T(h.pl)) and (Mabs((p.x - h.x)) < ((h.w / 2) + 9))) and LT((-h.h), p.y)) then
if T(self:hurt(h.dmg, (h.x - (h.d * 30)), h.by.type)) then
h.pl = 1
h.by.did = true
else
if LT(0.04, p.dodgeT) then
h.pl = 1
end
end
end
do
local _t788, _t789 = ITER(self.foes), 0
while _t789 < _t788.n do
local e
e = _t788[_t789]
_t789 = _t789 + 1
do
if (((((not T(e.dead)) and (not T(e.boss))) and (not has(h.hit, e.id))) and LT((-h.h), e.y)) and (Mabs((e.x - h.x)) < ((h.w / 2) + 12))) then
add(h.hit, e.id)
self:rawHit(e, (e.max * h.foe))
if (not T(e.dead)) then
e.stagger = 0.9
e.vx = (h.d * 260)
e.vy = (-200)
e.ground = false
end
end
end
end
end
if (LT(h.x, (A + 40)) or LT((self.len - 44), h.x)) then
h["end"] = 1
self:dropMat((h.x - (h.d * 40)), (-40), "food", 1)
self:emit("tillBreak", OBJ({x = h.x, y = (-20)}, _K[61]))
end
else
if (h.k == "tag") then
h.t = (h.t - sdt)
if LE(h.t, 0) then
h["end"] = 1
self:emit(((h.tk == "geyser") and "geyser" or "boxFall"), OBJ({x = h.x, y = 0, r = h.r, k = h.tk}, _K[78]))
if LT(Mabs((p.x - h.x)), (h.r + 6)) then
self:hurt(h.dmg, h.x, h.by.type)
end
end
else
if (h.k == "can") then
h.t = (h.t - sdt)
if LE(h.t, 0) then
h["end"] = 1
push(self.clouds, OBJ({x = h.x, y = 0, r = h.r, t = h.dur, t0 = h.dur, dmg = h.dmg, own = 0, gas = 1, color = "#e8e2d0", tick = 0.25, src = h.by.type}, _K[181]))
self:emit("gasPop", OBJ({x = h.x, y = (-10)}, _K[61]))
end
else
if (h.k == "train") then
local a, b, e
if (h.x == nil) then
h.t = (h.t - sdt)
if LE(h.t, 0) then
h.x = (LT(0, h.d) and ((A - h.w) - 420) or (self.len + 420))
self:emit("cartGo", OBJ({d = h.d}, _K[81]))
end
do break end
end
h.x = (h.x + ((h.d * h.v) * sdt))
a = h.x
b = (h.x + h.w)
if ((((not T(h.pl)) and LT((-h.h), p.y)) and LT(a, (p.x + 8))) and LT((p.x - 8), b)) then
local roll
roll = LT(0.04, p.dodgeT)
do
local _t791 = h.dmg
local _t790
if LT(0, h.d) then
_t790 = a
else
_t790 = b
end
if T(self:hurt(_t791, _t790, h.by.type)) then
h.pl = 1
p.vy = (-280)
p.ground = false
else
if roll then
h.pl = 1
end
end
end
end
e = h.by
if (((((not T(h.me)) and (not T(e.dead))) and LT((-h.h), e.y)) and LT(a, e.x)) and LT(e.x, b)) then
h.me = 1
self:rawHit(e, (e.max * 0.015))
if (not T(e.dead)) then
e.stagger = Mmax(e.stagger, h.self)
e.atk = nil
e.ch = false
e.st = "chase"
e.atkCd = (h.self + 0.6)
self:emit("break", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
end
do
local _t792, _t793 = ITER(self.foes), 0
while _t793 < _t792.n do
local f
f = _t792[_t793]
_t793 = _t793 + 1
do
if ((((((not T(f.dead)) and (not T(f.boss))) and LT(a, f.x)) and LT(f.x, b)) and LT((-h.h), f.y)) and (not (f.trainN == h))) then
f.trainN = h
self:rawHit(f, (f.max * 0.5))
f.stagger = 1
end
end
end
end
if (LT((self.len + 500), a) or LT(b, (A - 500))) then
h["end"] = 1
end
else
if (h.k == "ring") then
local d
do
local _t794
if LT(0, h.wait) then
_t794 = h.by.x
else
_t794 = h.x
end
h.x = _t794
end
if LT(0, h.wait) then
h.wait = (h.wait - sdt)
do break end
end
h.r = (h.r + (h.v * sdt))
d = Mabs((Mabs((p.x - h.x)) - h.r))
do
local _t796 = ((not T(h.pl)) and (d < 13))
if _t796 then
local _t795
if T(h.lo) then
_t795 = LT((-26), p.y)
else
_t795 = (LT(p.y, (-14)) and LT((-140), p.y))
end
_t796 = _t795
end
if _t796 then
if T(self:hurt(h.dmg, h.x, h.by.type)) then
h.pl = 1
else
if LT(0.04, p.dodgeT) then
h.pl = 1
end
end
end
end
if LT(900, h.r) then
h["end"] = 1
end
end
end
end
end
end
end
until true
end
end
self.hazNow = false
self.haz = filter(self.haz, function(h)
return (not T(h["end"]))
end)
do
local _t797, _t798 = ITER(self.props), 0
while _t798 < _t797.n do
local q
q = _t797[_t798]
_t798 = _t798 + 1
repeat
do
if ((q.k == "iv") and (not T(q.used))) then
local b, k
b = q.by
k = _M.D.BOSS_MOVES.drip
q.t = (q.t - dt)
if LT(0, q.wob) then
q.wob = (q.wob - dt)
end
if (T(b.dead) or LE(q.t, 0)) then
q.used = 1
q.gone = 1
do break end
end
if (LT(OR(b.healed, 0), (b.max * k.cap)) and LT(b.hp, b.max)) then
local n
n = Mmin(((b.max * k.heal) * dt), (b.max - b.hp))
b.hp = (b.hp + n)
b.healed = (OR(b.healed, 0) + n)
end
end
end
until true
end
end
if some(self.props, function(q)
return q.gone
end) then
self.props = filter(self.props, function(q)
return (not T(q.gone))
end)
end
end
_M.Run.rest = function(self, e)
do
return OR(((not T(self.deep)) and e.b.rest), 1)
end
end
_M.Run.stepBoss = function(self, e, dt)
local p, R, dx, adx, q, BM
p = self.pl
R = self.R
if (not T(e.aware)) then
e.vx = 0
do return end
end
if (e.fresh == nil) then
self:bossInit(e)
end
dx = (p.x - e.x)
adx = Mabs(dx)
do
local _t800 = T(e.say)
if _t800 then
e.say.t = (e.say.t - dt)
local _t799 = e.say.t
_t800 = LE(_t799, 0)
end
if _t800 then
e.say = nil
end
end
if (((((e.phase == 1) and LT(e.hp, (e.max * 0.5))) and (not (T(e.sig) and includes(e.b.sig, e.atk)))) and (e.atk ~= "needle")) and (e.atk ~= "shove")) then
e.phase = 2
e.atk = nil
e.ch = false
e.st = "rage"
e.t = 1.1
self:emit("rage", OBJ({x = e.x, y = (e.y - e.h)}, _K[61]))
end
q = ((e.phase == 2) and 1.22 or 1)
BM = _M.D.BOSS_MOVES
if (e.st == "rage") then
e.t = (e.t - dt)
e.vx = 0
if LE(e.t, 0) then
e.st = "chase"
end
do return end
end
if (e.st == "chase") then
local mv, sg
mv = self:roam(e, dx, dt)
if (mv == 2) then
do return end
end
if (not T(mv)) then
e.dir = _M.sign(dx)
end
if T(mv) then
else
if (adx > 52) then
e.vx = (e.vx + _M.clamp(((((e.dir * e.spd) * q) * (((LT(0, e.slow) and LT(0, e.poise)) and (self.cp.jobs[1] == "jailer")) and 0.4 or 1)) - e.vx), ((-700) * dt), (700 * dt)))
else
e.vx = (e.vx * 0.8)
end
end
do
local _t801 = self.gate
if T(_t801) then
_t801 = self:pickSig(e, adx)
end
sg = _t801
end
if T(sg) then
self:startSig(e, sg)
do return end
end
if (LE(e.atkCd, 0) and (not T(e.busy))) then
local ok, m
ok = filter(e.b.moves, function(m)
return ((((m ~= e.lastM) and LT(OR(BM[m].min, 0), adx)) and LT(adx, OR(BM[m].max, 1000000000))) and ((m ~= "summon") or (LEN(filter(self.foes, function(f)
return ((not T(f.dead)) and LT(self.arena, f.x))
end)) < 3)))
end)
m = ok[I0((R() * LEN(ok)))]
if T(m) then
e.ch = false
do
e.lastM = m
local _t802 = e.lastM
e.atk = _t802
end
e.st = "wind"
do
local _t804 = BM[m].wind
local _t803 = e.b.tune
if T(_t803) then
_t803 = e.b.tune[m]
end
e.tot = ((_t804 * OR(_t803, 1)) / ((e.phase == 2) and 1.12 or 1))
local _t805 = e.tot
e.t = _t805
end
e.vx = 0
self.log.plain = (OR(self.log.plain, 0) + 1)
self:emit("tele", OBJ({m = m, id = e.id}, _K[182]))
if T(BM[m].own) then
self:ownWind(e, m)
end
end
end
else
if (e.st == "wind") then
e.t = (e.t - dt)
e.vx = (e.vx * 0.8)
if T(e.adv) then
local m
m = Mmin(e.adv, (260 * dt))
e.adv = (e.adv - m)
if (adx > 40) then
e.x = (e.x + (e.dir * m))
end
end
if LE(e.t, 0) then
local m
if (((e.atk == "needle") or (e.atk == "shove")) or T(BM[e.atk].cd)) then
self:actSig(e)
do return end
end
e.st = "act"
e.did = false
e.tried = false
m = e.atk
self:emit("bossAct", OBJ({m = m, x = e.x, y = e.y, d = e.dir}, _K[171]))
if T(BM[m].own) then
self:ownAct(e, m, dx)
do return end
end
if (m == "swipe") then
e.t = 0.18
e.vx = (e.dir * 150)
else
if (m == "charge") then
e.t = 0.75
else
if (m == "leap") then
e.t = 0.72
e.vy = (-620)
e.vx = _M.clamp((dx / 0.7), (-460), 460)
e.ground = false
if LT((-60), p.y) then
e.drop = 0.75
end
else
if (m == "slam") then
e.t = 0.12
else
if (m == "volley") then
local n
e.t = 0.1
n = ((e.phase == 2) and 5 or 3)
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
local T_
T_ = (0.55 + (i * 0.14))
push(self.shots, OBJ({x = (e.x + (e.dir * 20)), y = (e.y - (e.h * 0.7)), vx = ((dx * (0.75 + (i * 0.16))) / T_), vy = ((((p.y - 20) - (e.y - (e.h * 0.7))) - (((0.5 * 800) * T_) * T_)) / T_), g = 800, life = 2.5, dmg = (self:bite(e) * 0.6), own = 0, kind = ((e.b.look == "nurse") and "acid" or "junk"), r = 10, src = e.type}, _K[163]))
end
i = i + 1
end
end
else
if (m == "summon") then
local n
e.t = 0.1
n = ((e.phase == 2) and 2 or 1)
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
self:spawn(_M.wpick(R, self.z.foes), _M.clamp((e.x + ((T(i) and 1 or (-1)) * 170)), (self.arena + 40), (self.len - 40)), 0, OBJ({aware = true}, _K[62]))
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
else
if (e.st == "act") then
local m
if (((e.atk == "needle") or (e.atk == "shove")) or T(BM[e.atk].cd)) then
self:doSig(e, dt)
do return end
end
e.t = (e.t - dt)
m = e.atk
if T(BM[m].own) then
self:ownStep(e, m, dt)
do return end
end
if (((((m == "swipe") and (not T(e.did))) and ((dx * e.dir) > (-20))) and (adx < 96)) and (Mabs((p.y - e.y)) < 90)) then
do
local _t806 = self:hurt(self:bite(e), e.x, e.type)
if not T(_t806) then
_t806 = e.did
end
e.did = _t806
end
end
if (m == "charge") then
e.vx = ((e.dir * 440) * q)
if (((not T(e.tried)) and (adx < 44)) and (Mabs((p.y - e.y)) < 78)) then
e.tried = true
e.did = self:hurt((self:bite(e) * 1.15), e.x, e.type)
end
if ((LE(e.x, (self.arena + 24)) or LE((self.len - 28), e.x)) and LT(e.t, 0.6)) then
e.stagger = 1
e.t = 0
self:emit("crash", OBJ({x = e.x, y = e.y}, _K[61]))
end
end
if (LE(e.t, 0) or (((m == "leap") and LT(e.t, 0.5)) and T(e.ground))) then
if ((m == "slam") or (m == "leap")) then
local near, past
self:emit("slam", OBJ({x = e.x, y = e.y, r = 110, foe = 1}, _K[176]))
near = ((Mabs((p.x - e.x)) < 105) and LT((e.y - 50), p.y))
past = LT(0, p.dodgeCd)
if T(near) then
e.did = self:hurt((self:bite(e) * 1.2), e.x, e.type)
end
if ((m == "slam") or (e.phase == 2)) then
do
local _t807, _t808 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t808 < _t807.n do
local d
d = _t807[_t808]
_t808 = _t808 + 1
do
push(self.shots, OBJ({x = (e.x + (d * 40)), y = (-10), vx = (d * 300), vy = 0, life = 1.1, dmg = (self:bite(e) * 0.7), own = 0, kind = "wave", r = 20, src = e.type, by = e, past = past}, _K[183]))
end
end
end
end
end
if ((((((e.phase == 2) and (not T(e.ch))) and (m ~= "summon")) and (not T(e.b.noChain))) and LT((-1), e.t)) and LT(R(), _M.C.chain)) then
local n
n = ((adx < 100) and "swipe" or ((adx < 220) and "slam" or "leap"))
e.ch = true
e.dir = _M.sign(dx)
e.vx = 0
do
e.lastM = n
local _t809 = e.lastM
e.atk = _t809
end
e.st = "wind"
do
e.tot = _M.C.chainWind[n]
local _t810 = e.tot
e.t = _t810
end
self:emit("tele", OBJ({m = n, id = e.id, chain = 1}, _K[175]))
do return end
end
e.ch = false
e.st = "rec"
e.t = (((m == "charge") and 0.8 or ((m == "slam") and 0.85 or 0.5)) / q)
e.atkCd = ((((0.95 + (R() * 0.7)) * self:rest(e)) / q) + e.t)
e.atk = nil
end
else
if (e.st == "rec") then
e.t = (e.t - dt)
e.vx = (e.vx * 0.88)
if LE(e.t, 0) then
e.st = "chase"
end
end
end
end
end
end
_M.Run.stepStuff = function(self, dt, sdt)
local p, R
p = self.pl
R = self.R
do
local _t811, _t812 = ITER(self.shots), 0
while _t812 < _t811.n do
local s
s = _t811[_t812]
_t812 = _t812 + 1
repeat
do
local d
do
local _t813
if T(s.own) then
_t813 = dt
else
_t813 = sdt
end
d = _t813
end
s.life = (s.life - d)
if T(s.g) then
s.vy = (s.vy + (s.g * d))
end
s.x = (s.x + (s.vx * d))
s.y = (s.y + (s.vy * d))
if T(s.own) then
if (s.kind == "molotov") then
local hit, gy
hit = LE(0, s.y)
gy = nil
do
local _t814, _t815 = ITER(self.foes), 0
while _t815 < _t814.n do
local e
e = _t814[_t815]
_t815 = _t815 + 1
do
if (((((not T(e.dead)) and (not T(e.charm))) and (Mabs((e.x - s.x)) < ((e.w / 2) + 8))) and LT((e.y - e.h), s.y)) and LT(s.y, e.y)) then
hit = true
gy = self:floorAt(e.x, e.y)
end
end
end
end
do
local _t816, _t817 = ITER(self.plats), 0
while _t817 < _t816.n do
local q
q = _t816[_t817]
_t817 = _t817 + 1
do
if ((((LT(0, s.vy) and (not LT(q.y, (s.ty - 10)))) and LT(q.x, s.x)) and LT(s.x, (q.x + q.w))) and (Mabs((s.y - q.y)) < 10)) then
hit = true
end
end
end
end
if T(hit) then
s.life = 0
self:blast(s.x, s.y, 80, ((s.dmg * 1.1) + 14), OBJ({src = "echo"}, _K[90]))
do
local _t820 = self.clouds
local _t819 = s.x
local _t818
if (gy == nil) then
_t818 = self:floorAt(s.x, s.y)
else
_t818 = gy
end
push(_t820, OBJ({x = _t819, y = _t818, r = 80, t = 4.5, dmg = ((s.dmg * 0.5) + 6), own = 1, fire = true, color = "#ff8a3a", tick = 0}, _K[184]))
end
self:emit("boom", OBJ({x = s.x, y = s.y, r = 80, fire = 1}, _K[185]))
self:noise(s.x, 260)
end
do break end
end
if (s.kind == "nade") then
local hit
hit = ((LE((-4), s.y) or some(self.plats, function(q)
return ((((LT(0, s.vy) and (not LT(q.y, (s.ty - 10)))) and LT(q.x, s.x)) and LT(s.x, (q.x + q.w))) and (Mabs((s.y - q.y)) < 12))
end)) or some(self.foes, function(f)
return (((((not T(f.dead)) and (not T(f.charm))) and (Mabs((f.x - s.x)) < ((f.w / 2) + 8))) and LT((f.y - f.h), s.y)) and LT(s.y, (f.y + 6)))
end))
if T(hit) then
s.life = 0
self:blast(s.x, s.y, s.boom, s.dmg, OBJ({src = "shot"}, _K[90]))
self:emit("boom", OBJ({x = s.x, y = s.y, r = s.boom}, _K[101]))
self:noise(s.x, 500)
end
do break end
end
if (s.kind == "flask") then
if ((LE(0, s.y) or some(self.plats, function(q)
return ((((LT(0, s.vy) and (not LT(q.y, (s.ty - 10)))) and LT(q.x, s.x)) and LT(s.x, (q.x + q.w))) and (Mabs((s.y - q.y)) < 10))
end)) or some(self.foes, function(e)
return ((((not T(e.dead)) and (Mabs((e.x - s.x)) < ((e.w / 2) + 8))) and LT((e.y - e.h), s.y)) and LT(s.y, e.y))
end)) then
s.life = 0
push(self.clouds, OBJ({x = s.x, y = self:floorAt(s.x, s.y), r = s.cr, t = s.dur, dmg = s.dmg, own = 1, color = s.color, tick = 0}, _K[139]))
self:emit("splash", OBJ({x = s.x, y = s.y, color = s.color}, _K[186]))
end
do break end
end
if (s.kind ~= "wave") then
self:hitProps(function(q)
local _t822 = ((((Mabs((q.x - s.x)) < (q.w / 2)) and LT((-q.h), s.y)) and LT(s.y, 0)) and (not T(s.pr)))
if _t822 then
s.pr = 1
local _t821 = s.pr
_t822 = _t821
end
return _t822
end, _M.sign(s.vx))
end
do
local _t823, _t824 = ITER(self.foes), 0
while _t824 < _t823.n do
local e
e = _t823[_t824]
_t824 = _t824 + 1
do
if ((((((not T(e.dead)) and (not T(e.charm))) and (not (T(s.hit) and has(s.hit, e.id)))) and LT(Mabs((e.x - s.x)), (((e.w / 2) + s.r) + 4))) and LT(((e.y - e.h) - 6), s.y)) and LT(s.y, (e.y + 8))) then
if T(s.hit) then
add(s.hit, e.id)
end
if (((T(self.uq.onemore) and T(s.cost)) and T(s.cost.on)) and T(self:isOpen(e))) then
s.cost.on = false
self.p.mats.ammo = self.p.mats.ammo + 1
end
do
local _t828 = e
local _t829 = s.dmg
local _t826 = ((_M.sign(s.vx) * 90) * OR(s.kb, 1))
local _t827 = OR(s.poise, 9)
local _t825 = s.src
if not T(_t825) then
_t825 = ((s.kind == "wave") and "echo" or "shot")
end
self:hitFoe(_t828, _t829, OBJ({kx = _t826, poise = _t827, src = _t825, crit = s.crit, gx = s.gx}, _K[187]))
end
if ((not T(s.src)) and (s.kind ~= "wave")) then
self:ricochet(e, s)
end
do
local _t830 = s.pierce
s.pierce = _t830 - 1
if (not (_t830 > 0)) then
s.life = 0
do break end
end
end
end
end
end
end
else
if ((((not T(s.past)) and LT(Mabs((p.x - s.x)), (14 + s.r))) and LT((p.y - _M.PH), s.y)) and LT(s.y, (p.y + ((s.kind == "wave") and 6 or 10)))) then
if T(self:hurt(s.dmg, (s.x - s.vx), s.src)) then
s.life = 0
if T(s.by) then
s.by.did = true
end
end
end
if ((s.kind ~= "wave") and LE(0, s.y)) then
s.life = 0
if (s.kind == "acid") then
push(self.clouds, OBJ({x = s.x, y = 0, r = 34, t = 2.4, dmg = (s.dmg * 0.45), own = 0, color = "#b9e04a", tick = 0.4, src = s.src}, _K[188]))
self:emit("splash", OBJ({x = s.x, y = 0, color = "#b9e04a"}, _K[186]))
end
end
end
end
until true
end
end
self.shots = filter(self.shots, function(s)
return LT(0, s.life)
end)
do
local _t831, _t832 = ITER(self.clouds), 0
while _t832 < _t831.n do
local c
c = _t831[_t832]
_t832 = _t832 + 1
repeat
do
c.t = (c.t - dt)
c.tick = (c.tick - dt)
if LT(0, c.tick) then
do break end
end
c.tick = 0.5
if T(c.own) then
do
local _t833, _t834 = ITER(self.foes), 0
while _t834 < _t833.n do
local e
e = _t833[_t834]
_t834 = _t834 + 1
do
if (((((not T(e.dead)) and (not T(e.charm))) and LT(Mabs((e.x - c.x)), (c.r + (e.w / 2)))) and LT((c.y - 70), e.y)) and LT((e.y - e.h), (c.y + 10))) then
do
local _t837 = e
local _t836 = c.dmg
local _t835
if (T(e.boss) and T(c.bossK)) then
_t835 = c.bossK
else
_t835 = 1
end
self:hitFoe(_t837, (_t836 * _t835), OBJ({src = "dot"}, _K[90]))
end
e.slow = 0.6
if (T(c.fire) and (not T(c.soft))) then
self:ignite(e, c.dmg)
end
end
end
end
end
else
if (((not T(self.pk.gasmask)) and LT(Mabs((p.x - c.x)), (c.r + 8))) and LT((c.y - 16), p.y)) then
self:hurt(c.dmg, c.x, c.src)
end
end
end
until true
end
end
self.clouds = filter(self.clouds, function(c)
return LT(0, c.t)
end)
do
local _t838, _t839 = ITER(self.foes), 0
while _t839 < _t838.n do
local e
e = _t838[_t839]
_t839 = _t839 + 1
do
if LT(0, e.slow) then
e.slow = (e.slow - dt)
end
end
end
end
if T(self.pulls) then
local q
q = self.pulls
q.t = (q.t - dt)
do
local _t840, _t841 = ITER(q.l), 0
while _t841 < _t840.n do
local e
e = _t840[_t841]
_t841 = _t841 + 1
do
if ((not T(e.dead)) and (not T(e.boss))) then
local tx
tx = (q.x + (_M.sign((e.x - q.x)) * 45))
e.x = (e.x + ((tx - e.x) * Mmin(1, (dt * 16))))
if LE(q.t, 0) then
e.x = tx
end
end
end
end
end
if LE(q.t, 0) then
self.pulls = nil
end
end
do
local _t842, _t843 = ITER(self.bombs), 0
while _t843 < _t842.n do
local b
b = _t842[_t843]
_t843 = _t843 + 1
do
if (T(b.stick) and (not T(b.stick.dead))) then
b.x = b.stick.x
b.y = (b.stick.y - 30)
end
b.t = (b.t - dt)
if LE(b.t, 0) then
b.done = true
self:blast(b.x, b.y, b.r, b.dmg, Object_assign(OBJ({src = (T(b.own) and "skill" or "echo")}, _K[90]), b.o))
if ((T(b.hurt) and (not (T(b.gas) and T(self.pk.gasmask)))) and LT(Mhypot((p.x - b.x), ((p.y - 30) - b.y)), b.r)) then
self:hurt(b.hurt, b.x, "burst")
end
if T(b.fire) then
push(self.clouds, OBJ({x = b.x, y = self:floorAt(b.x, b.y), r = 70, t = 2.5, dmg = (b.dmg * 0.15), own = 1, fire = true, color = "#ff8a3a", tick = 0}, _K[184]))
end
self:emit("boom", OBJ({x = b.x, y = b.y, r = b.r, gas = b.gas, fire = b.fire, style = b.style}, _K[189]))
end
end
end
end
self.bombs = filter(self.bombs, function(b)
return (not T(b.done))
end)
do
local _t844, _t845 = ITER(self.traps), 0
while _t845 < _t844.n do
local t
t = _t844[_t845]
_t845 = _t845 + 1
repeat
do
t.t = (t.t - dt)
if LT(0, t.arm) then
t.arm = (t.arm - dt)
do break end
end
do
local _t846, _t847 = ITER(self.foes), 0
while _t847 < _t846.n do
local e
e = _t846[_t847]
_t847 = _t847 + 1
do
if ((T(self:canAim(e)) and (Mabs((e.x - t.x)) < 24)) and (Mabs((e.y - t.y)) < 20)) then
t.t = 0
e.root = 2.2
self:hitFoe(e, t.dmg, OBJ({poise = 60, src = "skill", stun = 1.6}, _K[80]))
self:emit("snap", OBJ({x = t.x, y = t.y}, _K[61]))
do break end
end
end
end
end
end
until true
end
end
self.traps = filter(self.traps, function(t)
return LT(0, t.t)
end)
do
local _t848, _t849 = ITER(self.turrets), 0
while _t849 < _t848.n do
local t
t = _t848[_t849]
_t849 = _t849 + 1
do
t.t = (t.t - dt)
t.cd = (t.cd - dt)
if LE(t.cd, 0) then
local b, bd
b = nil
bd = 380
do
local _t850, _t851 = ITER(self.foes), 0
while _t851 < _t850.n do
local e
e = _t850[_t851]
_t851 = _t851 + 1
do
if (((T(self:canAim(e)) and (e.st ~= "lurk")) and LT(Mabs((e.x - t.x)), bd)) and (Mabs((e.y - t.y)) < 200)) then
bd = Mabs((e.x - t.x))
b = e
end
end
end
end
if T(b) then
local a
t.cd = 0.3
t.dir = _M.sign((b.x - t.x))
a = Matan2(((b.y - (b.h * 0.6)) - (t.y - 30)), (b.x - t.x))
push(self.shots, OBJ({x = (t.x + (t.dir * 16)), y = (t.y - 30), vx = (Mcos(a) * 900), vy = (Msin(a) * 900), life = 0.5, dmg = t.dmg, own = 1, src = "skill", kind = "bullet", hit = NewSet(), pierce = 0, r = 5}, _K[190]))
self:emit("tshot", OBJ({x = (t.x + (t.dir * 16)), y = (t.y - 30), d = t.dir}, _K[96]))
else
t.cd = 0.15
end
end
end
end
end
self.turrets = filter(self.turrets, function(t)
return LT(0, t.t)
end)
do
local _t852, _t853 = ITER(self.drops), 0
while _t853 < _t852.n do
local d
d = _t852[_t853]
_t853 = _t853 + 1
do
local py, dist
d.t = (d.t + dt)
py = d.y
d.vy = (OR(d.vy, 0) + (1200 * dt))
dist = Mhypot((p.x - d.x), ((p.y - 30) - d.y))
if (LT((T(d.free) and 0.9 or 0.5), d.t) and (dist < (T(d.free) and 700 or 120))) then
d.x = (d.x + ((p.x - d.x) * Mmin(1, (9 * dt))))
d.y = (d.y + (((p.y - 30) - d.y) * Mmin(1, (9 * dt))))
d.vy = 0
if (dist < 30) then
self:take(d)
end
else
d.x = (d.x + (d.vx * dt))
d.y = (d.y + (d.vy * dt))
self:land(d, 10, py)
if T(d.ground) then
d.vx = (d.vx * 0.8)
end
end
end
end
end
self.drops = filter(self.drops, function(d)
return (not T(d.got))
end)
end
_M.Run.wear = function(self, g)
local p, pl, q
if ((not T(g)) or (not T(self:canWear(g)))) then
do
return false
end
end
p = self.p
pl = self.pl
q = (pl.hp / self.st.hp)
if ((not includes(self.worn, g.id)) and (not includes(self.kit, g.id))) then
push(self.worn, g.id)
end
if (not includes(p.gear, g)) then
push(p.gear, g)
end
p.eq[g.slot] = g.id
if (T(self.offer) and (self.offer.g.slot == g.slot)) then
self.offer = nil
end
self.st = self:calc()
self.wep = _M.E.gearOf(self.cp, "melee")
self.gun = _M.E.gearOf(self.cp, "gun")
pl.hp = _M.clamp((q * self.st.hp), 1, self.st.hp)
pl.stam = Mmin(pl.stam, self.st.stam)
if (g.slot == "melee") then
pl.atkT = 0
pl.combo = 0
pl.comboT = 0
end
self:emit("worn", OBJ({g = g}, _K[31]))
do
return true
end
end
_M.Run.canWear = function(self, g)
do
return ((self.p.eq[g.slot] ~= g.id) and (includes(self.gearGot, g) or (includes(self.p.gear, g) and (includes(self.kit, g.id) or includes(self.worn, g.id)))))
end
end
_M.Run.carried = function(self)
local a
a = filter(self.p.gear, function(g)
return includes(self.kit, g.id)
end)
do
local _t854, _t855 = ITER(self.gearGot), 0
while _t855 < _t854.n do
local g
g = _t854[_t855]
_t855 = _t855 + 1
do
if (not includes(a, g)) then
push(a, g)
end
end
end
end
do
return a
end
end
_M.Run.toss = function(self, id, n)
n = Mmin(n, OR(self.bag[id], 0))
if LE(n, 0) then
do
return 0
end
end
self.bag[id] = (self.bag[id] - n)
self.bagN = (self.bagN - n)
self:orderStock()
do
return n
end
end
_M.Run.propose = function(self, g)
local c
c = _M.E.gearOf(self.p, g.slot)
if (not T(c)) then
self:wear(g)
do return end
end
if (T(_M.E.better(self.p, g)) and (not ((T(self.offer) and (self.offer.g.slot == g.slot)) and LE(_M.E.gain(self.p, g), _M.E.gain(self.p, self.offer.g))))) then
self.offer = OBJ({g = g, t = 5}, _K[191])
end
end
_M.Run.take = function(self, d)
if (d.kind == "gear") then
d.got = true
if T(_M.E.dexGear(self.p, d.g)) then
do
local _t857 = (T(d.g.u) and "uniq" or (((d.g.slot == "melee") or (d.g.slot == "gun")) and "arm" or "wear"))
local _t856 = d.g.u
if not T(_t856) then
_t856 = d.g.base
end
self:emit("dex", OBJ({c = _t857, k = _t856}, _K[192]))
end
end
push(self.gearGot, d.g)
if LE(3, d.g.rar) then
self.stop = Mmax(self.stop, 0.25)
end
self:emit("gear", OBJ({g = d.g, x = d.x, y = d.y}, _K[193]))
self:propose(d.g)
else
local n
n = self:addMat(d.id, d.n, d.free)
if T(n) then
self:tellSwap(ARR({[0] = d.id}, 1))
d.got = true
self:emit("mat", OBJ({id = d.id, n = n, x = d.x, y = d.y}, _K[194]))
else
if LT(1.2, d.t) then
d.t = (-2)
self:emit("full")
end
end
end
end
_M.Run.cdMax = function(self, i)
local k
k = _M.E.skill(self.cp, i)
do
return (T(k) and (k.cd * (1 - self.st.cdr)) or 1)
end
end
_M.Run.fork = function(self, f, i, W, id)
local p, V
p = self.pl
V = _M.E.forkVal(id, f)
do
local _t859 = f
local _t860 = OR(V.t, 0)
local _t861 = OR(V.t, 1)
local _t862 = (V.v / 100)
local _t863 = W
local _t864 = i
local _t858 = V.n
if not T(_t858) then
_t858 = ((f == "refund") and 2 or 0)
end
p.fk = OBJ({f = _t859, t = _t860, t0 = _t861, v = _t862, W = _t863, i = _t864, n = _t858, m = V.m, cd = 0}, _K[195])
end
self:emit("fork", OBJ({f = f, x = p.x, y = p.y}, _K[196]))
if (f == "echo") then
local b
b = sort(filter(self.foes, function(e)
local _t866 = self:canAim(e)
if T(_t866) then
_t866 = (Mabs((e.x - p.x)) < 340)
end
local _t867 = _t866
if T(_t867) then
_t867 = (Mabs((e.y - p.y)) < 160)
end
return _t867
end), function(a, c)
local _t865 = (c.boss - a.boss)
if not T(_t865) then
_t865 = (Mabs((a.x - p.x)) - Mabs((c.x - p.x)))
end
return _t865
end)[0]
do
local _t869 = self.bombs
local _t868
if T(b) then
_t868 = b.x
else
_t868 = (p.x + (p.dir * 70))
end
push(_t869, OBJ({x = _t868, y = (T(b) and (b.y - 20) or (p.y - 20)), stick = OR(b, nil), t = 0.75, t0 = 0.75, r = 115, dmg = (W * p.fk.v), own = 1, style = "echo"}, _K[197]))
end
p.fk = nil
else
if (f == "haste") then
push(p.buffs, OBJ({t = V.t, st = OBJ({spd = 0.2, aspd = (V.v / 100)}, _K[198]), id = "fork"}, _K[95]))
else
if (f == "chain") then
do
p.fk.t0 = 12
local _t870 = p.fk.t0
p.fk.t = _t870
end
end
end
end
end
_M.Run.refund = function(self, e)
local k
k = self.pl.fk
if (((((not T(k)) or (k.f ~= "refund")) or (not LT(0, k.t))) or (not LT(0, k.n))) or LT(0, k.cd)) then
do return end
end
k.n = k.n - 1
k.cd = 0.6
self.pl.cds[k.i] = Mmax(0, (self.pl.cds[k.i] - (self:cdMax(k.i) * k.v)))
self:emit("forkHit", OBJ({f = "refund", x = self.pl.x, y = (self.pl.y - 62)}, _K[196]))
end
_M.Run.forkHit = function(self, e, o)
local k, p
k = self.pl.fk
if (((not T(k)) or (not LT(0, k.t))) or ((o.src ~= "melee") and (o.src ~= "shot"))) then
do return end
end
p = self.pl
if ((k.f == "drain") and (not LT(0, k.cd))) then
local n, room, h, cap
k.cd = 0.12
n = (self.st.hp * 0.022)
room = Mmax(0, (self:cap() - p.hp))
h = Mmin(n, room)
if (h > 0) then
p.hp = (p.hp + h)
end
cap = (self.st.hp * k.m)
if ((n > h) and LT(p.ward, cap)) then
p.ward = Mmin(cap, (p.ward + (n - h)))
end
self:emit("forkHit", OBJ({f = "drain", x = e.x, y = (e.y - (e.h * 0.5)), x2 = p.x, y2 = (p.y - 34)}, _K[199]))
else
if ((((k.f == "chain") and (o.src == "melee")) and LT(0, k.n)) and (not T(e.dead))) then
do
k.n = k.n - 1
local _t871 = k.n
if (_t871 <= 0) then
k.t = 0
end
end
self:emit("forkHit", OBJ({f = "chain", x = e.x, y = (e.y - (e.h * 0.5))}, _K[196]))
self:hitFoe(e, (k.W * k.v), OBJ({src = "dot"}, _K[90]))
self:zap(e, ((k.W * k.v) * 0.7), 2, 1)
else
if ((k.f == "burn") and (not T(e.dead))) then
self:ignite(e, (k.W * 1.4))
self:emit("forkHit", OBJ({f = "burn", x = e.x, y = (e.y - (e.h * 0.4))}, _K[196]))
else
if ((k.f == "refund") and T(e.boss)) then
self:refund(e)
end
end
end
end
end
_M.Run.castSkill = function(self, i)
local id, p, k, tw, W
id = _M.E.skillsOf(self.cp)[i]
p = self.pl
if ((((((not T(id)) or LT(0, p.cds[i])) or LT(0, p.use)) or T(p.dash)) or T(p.flurry)) or T(p.blink)) then
do
return false
end
end
k = _M.E.skill(self.cp, i)
tw = k.tw
W = ((self:wdmg(1) / Mpow((_M.D.MELEE[self.wep.base].dmg / 15), 0.6)) * 1)
if T(self.uq.receipt) then
p.echo = 3
end
p.cds[i] = (k.cd * (1 - self.st.cdr))
self.castN = (OR(self.castN, 0) + 1)
if (T(_M.D.JOBS[self.cp.jobs[1]]) and (i == 2)) then
self.stop = Mmax(self.stop, 0.08)
self:emit("ult", OBJ({id = id, name = k.name}, _K[200]))
end
if T(k.safe) then
p.inv = Mmax(p.inv, k.safe)
end
p.cast = 0.28
p.castKind = k.kind
p.search = nil
p.atkT = 0
p.pass = nil
self.log.skills = self.log.skills + 1
self:emit("skill", OBJ({id = id, kind = k.kind, x = p.x, y = p.y, d = p.dir, r = k.r, i = i}, _K[201]))
self:useSk(id, 1.2)
self.lastSk = OBJ({id = id, keen = includes(tw, "keen"), mark = includes(tw, "mark")}, _K[202])
self:twist(tw, W, k)
if T(k.fork) then
self:fork(k.fork, i, W, id)
end
self:doSkill(k, id, W)
if (tw[0] == "twin") then
push(self.later, OBJ({t = 0.42, f = function()
self:emit("skill", OBJ({id = id, kind = k.kind, x = p.x, y = p.y, d = p.dir, r = k.r, i = i, twin = 1}, _K[203]))
self:doSkill(k, id, (W * 0.5))
end}, _K[204]))
end
do
return true
end
end
_M.Run.doSkill = function(self, k, id, W)
local p, dmg, n
p = self.pl
dmg = (W * OR(k.mul, 1))
n = OR(k.n, 1)
repeat
do
local _t872 = k.kind
if _t872 == "dash" then
p.dash = OBJ({left = k.dist, dmg = dmg, hit = NewSet(), stun = k.stun}, _K[205])
if T(k.guard) then
p.guard = k.guard
end
do break end
elseif _t872 == "heal" then
if T(k.style) then
self:emit("halo", OBJ({x = p.x, y = p.y}, _K[61]))
end
do
local _t874
if T(k.style) then
_t874 = k.guard
else
_t874 = 0
end
p.halo = _t874
end
do
local n0
n0 = (T(k.per) and LEN(filter(self.foes, function(e)
local _t875 = self:canAim(e)
if T(_t875) then
_t875 = (Mhypot((e.x - p.x), (((e.y - (e.h / 2)) - p.y) + 30)) < ((k.push * 0.5) + (e.w / 2)))
end
return _t875
end)) or 0)
self:heal((self.st.hp * (k.pct + (OR(k.per, 0) * Mmin(3, n0)))))
end
self:blast(p.x, (p.y - 30), (k.push * 0.5), dmg, OBJ({src = "skill", stun = 0.8}, _K[206]))
if T(k.guard) then
p.guard = k.guard
end
self:emit("slam", OBJ({x = p.x, y = p.y, r = (k.push * 0.5), soft = 1}, _K[207]))
do break end
elseif _t872 == "slam" then
self:blast((p.x + (p.dir * 30)), (p.y - 20), k.r, dmg, OBJ({src = "skill", stun = 0.7}, _K[206]))
self:emit("slam", OBJ({x = (p.x + (p.dir * 30)), y = p.y, r = k.r}, _K[101]))
self:noise(p.x, 240)
do break end
elseif _t872 == "stealth" then
p.stealth = k.dur
do
local _t876, _t877 = ITER(self.foes), 0
while _t877 < _t876.n do
local e
e = _t876[_t877]
_t877 = _t877 + 1
do
if (not T(e.boss)) then
do
local _t878 = e.aware
if T(_t878) then
_t878 = (Mabs((e.x - p.x)) > 900)
end
e.aware = _t878
end
if (e.st == "wind") then
e.st = "chase"
end
end
end
end
end
do break end
elseif _t872 == "trap" then
do
local j
j = 0
while true do
if not LT(j, n) then break end
do
push(self.traps, OBJ({x = (p.x + (p.dir * (40 + (j * 65)))), y = p.y, t = 14, arm = 0.25, dmg = dmg}, _K[208]))
end
j = j + 1
end
end
do break end
elseif _t872 == "buff" then
push(p.buffs, OBJ({t = k.dur, st = k.st, regen = k.regen, id = id, k = k}, _K[209]))
do break end
elseif _t872 == "cloud" then
if (id == "flask") then
local vx, vy, ty
do
local _t879 = self:lob()
vx = _t879[0]
vy = _t879[1]
ty = _t879[2]
end
push(self.shots, OBJ({x = p.x, y = (p.y - 45), vx = vx, vy = vy, ty = ty, g = 1100, life = 3, own = 1, kind = "flask", dmg = dmg, cr = k.r, dur = k.dur, color = k.color, r = 8}, _K[210]))
else
push(self.clouds, OBJ({x = (p.x + (p.dir * 70)), y = self:floorAt((p.x + (p.dir * 70)), p.y), r = k.r, t = k.dur, dmg = dmg, bossK = k.boss, own = 1, color = k.color, fire = k.fire, spread = k.spread, tick = 0}, _K[211]))
end
do break end
elseif _t872 == "bomb" then
do
local b, bd
b = nil
bd = 260
do
local _t880, _t881 = ITER(self.foes), 0
while _t881 < _t880.n do
local e
e = _t880[_t881]
_t881 = _t881 + 1
do
if T(self:canAim(e)) then
local dx
dx = ((e.x - p.x) * p.dir)
if (((dx > (-30)) and LT(dx, bd)) and (Mabs((e.y - p.y)) < 120)) then
bd = dx
b = e
end
end
end
end
end
do
local _t883 = self.bombs
local _t882
if T(b) then
_t882 = b.x
else
_t882 = (p.x + (p.dir * 70))
end
push(_t883, OBJ({x = _t882, y = (T(b) and (b.y - 30) or (p.y - 10)), stick = b, t = k.delay, r = k.r, dmg = dmg, own = 1, fuse = 1}, _K[212]))
end
do break end
end
elseif _t872 == "blink" then
p.blink = OBJ({n = n, t = 0, dmg = dmg}, _K[213])
do break end
elseif _t872 == "turret" then
push(self.turrets, OBJ({x = (p.x + (p.dir * 30)), y = p.y, t = k.dur, cd = 0.3, dmg = dmg, dir = p.dir}, _K[214]))
do break end
elseif _t872 == "barrage" then
do
local near
near = sort(filter(self.foes, function(e)
local _t884 = self:canAim(e)
if T(_t884) then
_t884 = (e.st ~= "lurk")
end
local _t885 = _t884
if T(_t885) then
_t885 = (Mabs((e.x - p.x)) < 420)
end
return _t885
end), function(a, b)
return (Mabs((a.x - p.x)) - Mabs((b.x - p.x)))
end)[0]
do
local j
j = 0
while true do
if not LT(j, n) then break end
do
local aim, y
do
local _t886 = near
if T(_t886) then
_t886 = (MOD(j, 2) == 0)
end
local _t887 = _t886
if T(_t887) then
_t887 = LT((j / 2), k.aim)
end
aim = _t887
end
y = (T(aim) and (near.y - 20) or (self:floorAt((p.x + (p.dir * (50 + (j * 38)))), p.y) - 20))
do
local _t889 = self.bombs
local _t888
if T(aim) then
_t888 = (near.x + ((self.R() - 0.5) * 80))
else
_t888 = ((p.x + (p.dir * (50 + (j * 38)))) + ((self.R() - 0.5) * 30))
end
push(_t889, OBJ({x = _t888, y = y, t = (0.3 + (j * 0.13)), r = 75, dmg = dmg, own = 1, style = k.style}, _K[215]))
end
end
j = j + 1
end
end
do break end
end
elseif _t872 == "flurry" then
p.flurry = OBJ({n = n, t = 0, dmg = dmg, leech = k.leech}, _K[216])
p.inv = 0.7
do break end
elseif _t872 == "charm" then
do
local c
c = slice(sort(filter(self.foes, function(e)
return ((((not T(e.dead)) and (not T(e.boss))) and (not T(e.charm))) and (Mabs((e.x - p.x)) < 380))
end), function(a, b)
return (Mabs((a.x - p.x)) - Mabs((b.x - p.x)))
end), 0, n)
do
local _t890, _t891 = ITER(c), 0
while _t891 < _t890.n do
local e
e = _t890[_t891]
_t891 = _t891 + 1
do
do
local _t892
if (T(e.elite) or T(e.tag)) then
_t892 = k.durElite
else
_t892 = k.dur
end
e.charm = _t892
end
e.st = "chase"
end
end
end
if (not TN(LEN(c))) then
do
local j
j = 0
while true do
if not LT(j, n) then break end
do
local e
e = self:spawn("walker", _M.clamp((p.x - (p.dir * (60 + (j * 40)))), 20, (self.len - 24)), 0, OBJ({aware = true}, _K[62]))
e.charm = k.dur
e.xp = 0
end
j = j + 1
end
end
else
do
local j
j = LEN(c)
while true do
if not LT(j, n) then break end
do
local e
e = self:spawn("walker", (p.x - (p.dir * 60)), 0, OBJ({aware = true}, _K[62]))
e.charm = k.dur
e.xp = 0
end
j = j + 1
end
end
end
do break end
end
elseif _t872 == "bulwark" then
p.bul = k.dur
p.bulStore = 0
p.bulK = (1 + ((k.lv - 1) * _M.D.SKLV.mul))
do break end
elseif _t872 == "pull" then
do
local l
l = ARR({}, 0)
do
local _t893, _t894 = ITER(self.foes), 0
while _t894 < _t893.n do
local e
e = _t893[_t894]
_t894 = _t894 + 1
do
if (T(self:canAim(e)) and LT(Mabs((e.x - p.x)), k.r)) then
if T(e.boss) then
e.slow = 1.2
e.poise = (e.poise + 60)
else
e.stagger = 0.8
e.aware = true
if ((e.st == "idle") or (e.st == "lurk")) then
e.st = "chase"
end
end
push(l, e)
end
end
end
end
self.pulls = OBJ({t = 0.18, l = l, x = p.x}, _K[120])
self:emit("chain", OBJ({x = p.x, y = (p.y - 30), l = map(l, function(e)
return e.id
end)}, _K[121]))
push(self.bombs, OBJ({x = p.x, y = (p.y - 20), t = 0.28, r = 120, dmg = dmg, own = 1, style = k.style}, _K[215]))
do break end
end
elseif _t872 == "line" then
do
local big
big = filter(self.foes, function(e)
local _t896 = self:canAim(e)
if T(_t896) then
local _t895 = e.boss
if not T(_t895) then
_t895 = e.elite
end
_t896 = _t895
end
local _t897 = _t896
if T(_t897) then
_t897 = (((e.x - p.x) * p.dir) > (-30))
end
local _t898 = _t897
if T(_t898) then
_t898 = (((e.x - p.x) * p.dir) < 420)
end
return _t898
end)[0]
do
local j
j = 0
while true do
if not LT(j, n) then break end
do
do
local _t905 = self.bombs
local _t900 = (p.x + (p.dir * (70 + (j * 72))))
local _t901 = (p.y - 15)
local _t902 = (0.15 + (j * 0.12))
local _t903 = dmg
local _t904 = k.style
local _t899
if (T(big) and LE((n / 2), j)) then
_t899 = big
else
_t899 = nil
end
push(_t905, OBJ({x = _t900, y = _t901, t = _t902, r = 88, dmg = _t903, own = 1, style = _t904, stick = _t899}, _K[217]))
end
end
j = j + 1
end
end
do break end
end
else
self:skill2(k, id, dmg, n)
do break end
end
end
until true
do
return true
end
end
_M.Run.finish = function(self, how)
local p, res, o
if T(self.over) then
do return end
end
p = self.p
if ((how == "dead") and T(self.first)) then
how = "escape"
end
res = Object_assign(_M.E.settle(p, self:sack(), how), OBJ({log = self.log, t = self.t, lv = p.lv, streak = self.bestStreak, boss = (not (not (T(self.boss) and T(self.boss.dead)))), firstBoss = (not (not T(self.firstBoss)))}, _K[218]))
o = self.order
if T(o) then
local ok
ok = ((how == "extract") and o.done)
do
local _t907 = o.id
local _t908 = self:orderStar()
local _t909 = o.up
local _t910 = ok
local _t911 = Mfloor(o.n)
local _t912 = o.need
local _t913 = o.broken
local _t906
if T(ok) then
_t906 = self:payOrder()
else
_t906 = nil
end
res.order = OBJ({id = _t907, star = _t908, up = _t909, ok = _t910, n = _t911, need = _t912, broken = _t913, got = _t906}, _K[219])
end
res.lv = p.lv
end
if T(self.deep) then
local n, win, P, first
n = self.deep
win = ((how == "extract") and (not (not (T(self.boss) and T(self.boss.dead)))))
P = p.deep
do
local _t914 = win
if T(_t914) then
_t914 = LT(P.best, n)
end
first = _t914
end
do
local _t916 = n
local _t917 = win
local _t918 = first
local _t915
if T(first) then
_t915 = OR(_M.D.DEEP_SAY[n], "")
else
_t915 = ""
end
res.deep = OBJ({n = _t916, win = _t917, first = _t918, say = _t915, got = nil}, _K[220])
end
if T(win) then
local T_, leg, slot, rar, g
T_ = _M.D.DEEP
do
local _t919 = first
if T(_t919) then
_t919 = includes(T_.legend, n)
end
leg = _t919
end
slot = _M.E.rollSlot(self.R)
rar = (T(leg) and 4 or Mmax(1, _M.E.rollRarity(self.R, self.st.luck, (T_.tier + (T_.tierUp * n)))))
g = _M.E.makeGear(p, self.R, slot, nil, rar, (self.elv + (self.R() * 1.5)))
push(p.gear, g)
_M.E.dexGear(p, g)
res.deep.got = g
P.best = Mmax(P.best, n)
P.cur = Mmin((P.best + 1), (n + 1))
end
end
self.over = res
self:emit("over", res)
end
_M.Run.isSafe = function(self)
do
return ((((((not T(self.over)) and (not T(self.room.hot))) and (not T(self.gate))) and (not (T(self.room.amb) and T(self.room.amb.on)))) and LT(0, self.pl.hp)) and (not some(self.foes, function(e)
local _t920 = e.aware
if T(_t920) then
_t920 = (not T(e.dead))
end
local _t921 = _t920
if T(_t921) then
_t921 = (not LT(0, e.charm))
end
return _t921
end)))
end
end
_M.Run.sack = function(self)
do
local _t926 = self:isSafe()
local _t927 = self.zi
local _t928 = self.t
local _t929 = self.first
local _t930 = Object_assign(OBJ({}, nil), self.bag)
local _t931 = Object_assign(OBJ({}, nil), self.free)
local _t932 = slice(self.gearGot)
local _t933 = slice(self.worn)
local _t925
if T(self.order) then
local _t923 = self.order.id
local _t924 = self.order.up
local _t922
if T(self.order.up) then
_t922 = _M.D.ORDER_FEE[self.zi]
else
_t922 = 0
end
_t925 = OBJ({id = _t923, up = _t924, fee = _t922}, _K[221])
else
_t925 = nil
end
return OBJ({safe = _t926, zone = _t927, t = _t928, first = _t929, bag = _t930, free = _t931, gear = _t932, worn = _t933, order = _t925}, _K[222])
end
end
_M.E.Run = _M.Run
if ((TYPEOF(G_module) ~= "undefined") and T(G_module.exports)) then
G_module.exports = _M.E
G_require("./plus.js")
G_require("./camp.js")
G_require("./north.js")
else
root.GE = _M.E
end
return _M
