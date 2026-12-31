-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"name", "hp", "dmg", "raid", "luck", "desc", "keep"}),
KEYS({"z", "cap", "type"}),
KEYS({"gas", "bus", "stairs", "roof", "bridge", "flood", "heli", "van", "truck"}),
KEYS({"name", "lv", "hpK", "dmgK", "dens", "time"}),
KEYS({"name", "desc", "w"}),
KEYS({"clear", "rain", "dark", "fog", "heat", "herd", "drop"}),
KEYS({"manager", "butcher", "driver", "nurse", "captain", "chorus"}),
KEYS({"name", "d", "desc", "eat"}),
KEYS({"heal", "sat"}),
KEYS({"atk"}),
KEYS({"st", "t", "sat"}),
KEYS({"spd"}),
KEYS({"st", "t", "hyd"}),
KEYS({"aspd"}),
KEYS({"wound", "heal", "hyd"}),
KEYS({"heal", "hyd"}),
KEYS({"ramen", "kimchi", "ham", "egg", "rice", "tuna", "coffee", "choco", "milk", "mre", "lettuce"}),
KEYS({"ramen", "egg", "milk", "kimchi", "choco"}),
KEYS({"ham", "rice", "tuna", "kimchi", "egg", "ramen"}),
KEYS({"coffee", "choco", "tuna", "milk"}),
KEYS({"rice", "milk", "coffee", "egg", "choco"}),
KEYS({"mre", "coffee", "ham", "ramen"}),
KEYS({"mre", "choco", "coffee", "tuna"}),
KEYS({"alley", "mart", "metro", "hospital", "police", "tower"}),
KEYS({"vending", "shelf", "box", "stashed", "locker", "car", "trash", "stash", "relief"}),
KEYS({"hpPct"}),
KEYS({"armor"}),
KEYS({"streg"}),
KEYS({"luck"}),
KEYS({"stam"}),
KEYS({"bag"}),
KEYS({"crit"}),
KEYS({"leech"}),
KEYS({"cdr"}),
KEYS({"name", "k", "need", "mats", "sat", "hyd", "st", "desc", "share"}),
KEYS({"food", "water"}),
KEYS({"ramen"}),
KEYS({"water"}),
KEYS({"ramen", "egg"}),
KEYS({"atk", "hpPct"}),
KEYS({"coffee", "choco"}),
KEYS({"aspd", "spd"}),
KEYS({"rice", "tuna"}),
KEYS({"food"}),
KEYS({"spd", "crit"}),
KEYS({"ham", "egg"}),
KEYS({"aspd", "stam"}),
KEYS({"rice", "kimchi"}),
KEYS({"gun", "atk"}),
KEYS({"milk", "egg"}),
KEYS({"kimchi", "ham"}),
KEYS({"water", "food"}),
KEYS({"hpPct", "armor"}),
KEYS({"lettuce", "ham"}),
KEYS({"leech", "hpPct"}),
KEYS({"ramen", "ham", "kimchi"}),
KEYS({"atk", "hpPct", "armor"}),
KEYS({"mre", "kimchi", "rice"}),
KEYS({"hpPct", "crit", "bag"}),
KEYS({"porridge", "ramyun", "eggramyun", "snack", "tunarice", "hamegg", "friedrice", "pudding", "stew", "wrap", "budae", "hotpot"}),
KEYS({"scrap", "food"}),
KEYS({"scrap", "parts"}),
KEYS({"name", "desc", "max", "cost"}),
KEYS({"scrap", "cloth"}),
KEYS({"kitchen", "door"}),
KEYS({"pt", "coat", "coat2", "pants", "skin", "hair", "scarf", "extra", "build"}),
KEYS({"name", "age", "was", "job", "look", "hi", "say", "aid"}),
KEYS({"okja", "dongsu", "seoyeon", "haneul", "cheol", "minjae"}),
KEYS({"name", "age", "was", "job", "past", "look", "hi", "say", "aid"}),
KEYS({"hajun", "soyul", "taesik"}),
KEYS({"okja", "dongsu", "seoyeon", "haneul", "cheol", "minjae", "hajun", "soyul", "taesik"}),
KEYS({"kitchen", "farm", "rain", "clinic", "bench", "radio", "door", "bed"}),
KEYS({"name", "desc", "listen"}),
KEYS({"here", "ask", "song", "quiet"}),
KEYS({"name", "label", "on", "say"}),
KEYS({"name", "a", "b", "done", "bad", "st", "note", "log"}),
KEYS({"fin"}),
KEYS({"name", "time", "rolls", "gear", "tier", "only"}),
KEYS({"name", "time", "sp", "label", "tier"}),
KEYS({"relief", "habit", "gbox", "gdoor", "ghurt", "gwall"}),
KEYS({"k", "m", "w", "s"}),
KEYS({"k", "x", "y", "hp", "cd", "dir", "w", "act", "sk"}),
KEYS({"scrap"}),
KEYS({"k", "d"}),
KEYS({"sat"}),
KEYS({"hyd"}),
KEYS({"q", "a", "b"}),
KEYS({"hpPct", "atk"}),
KEYS({"t", "c"}),
KEYS({"f", "t", "gift"}),
KEYS({"id", "k", "b", "x", "y", "w", "h", "hp", "used", "cd", "n"}),
KEYS({"elite"}),
KEYS({"id", "n", "need", "hp", "t", "on", "done", "bad"}),
KEYS({"lock"}),
KEYS({"t", "st", "id"}),
KEYS({"k", "x", "y"}),
KEYS({"b", "x", "y"}),
KEYS({"x", "y", "x2", "y2"}),
KEYS({"src", "kx", "poise"}),
KEYS({"x", "y", "r"}),
KEYS({"x", "y", "n"}),
KEYS({"s", "x", "y"}),
KEYS({"x", "k", "m"}),
KEYS({"x", "k"}),
KEYS({"s"}),
KEYS({"who", "x", "y"}),
KEYS({"placeCamp", "load01", "heavy", "slowK", "addGrub", "tossGrub", "eatPocket", "seeK", "ringBell", "palSave", "stepPal", "habit", "goalWin", "goalAct", "stepLull", "stepCamp"}),
KEYS({"id", "n", "x", "y"}),
KEYS({"k", "n", "x", "y"}),
KEYS({"k", "n"}),
KEYS({"x", "y", "vx", "vy", "kind", "g", "t"}),
KEYS({"x", "y"}),
KEYS({"zi", "gear", "mats", "day"}),
KEYS({"ok", "n"}),
KEYS({"ok", "bad"}),
KEYS({"crit", "cdmg", "aspd"}),
KEYS({"name", "pre", "on", "c", "st", "d", "cost"}),
KEYS({"burn", "hush"}),
KEYS({"cloth", "chem"}),
KEYS({"shock", "cdmg"}),
KEYS({"parts", "chem"}),
KEYS({"atk", "fin", "aspd"}),
KEYS({"scrap", "ammo"}),
KEYS({"aspd", "atk"}),
KEYS({"cloth", "meds"}),
KEYS({"leech", "reach", "spd"}),
KEYS({"scrap", "meds"}),
KEYS({"hush", "sneak", "gun"}),
KEYS({"saver", "spd"}),
KEYS({"gun", "hush"}),
KEYS({"burn", "gun"}),
KEYS({"chem", "ammo"}),
KEYS({"shock", "gun"}),
KEYS({"parts", "ammo"}),
KEYS({"wire", "torch", "prod", "lead", "wrap", "hook", "muffle", "mag", "optic", "barrel", "flame", "coil"}),
KEYS({"b", "cost"}),
KEYS({"scrap", "cloth", "parts"}),
KEYS({"scrap", "parts", "ammo"}),
KEYS({"scrap", "parts", "chem"}),
KEYS({"knife", "bat", "crowbar", "machete", "axe", "hammer", "nailgun", "crossbow", "pistol", "glock", "shotgun", "mp5", "k1a", "k2", "deagle", "m4", "ak47", "benelli", "k14", "k3", "m79"}),
KEYS({"scrap", "parts", "chem", "meds"}),
KEYS({"b", "plus", "cost"}),
KEYS({"parts"})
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
_M.D.DIFF = ARR({[0] = OBJ({name = "쉬움", hp = 1.05, dmg = 1.3, raid = (-2), luck = 0, desc = "이야기와 탐험을 편하게. 쓰러져도 물건의 60%를 지킨다", keep = 0.6}, _K[1]), OBJ({name = "보통", hp = 1.35, dmg = 2.7, raid = 0, luck = 0.05, desc = "밥을 챙기고 준비해야 한다. 쓰러지면 40%만 남는다", keep = 0.4}, _K[1]), (OBJ({name = "어려움", hp = 1.6, dmg = 4, raid = 2, luck = 0.18, desc = "한 대가 아프다. 대신 좋은 물건이 잘 나온다", keep = 0.25}, _K[1]))}, 3)
_M.E.tough = function(p, n)
local d, k
d = _M.D.DIFF[((p.diff == nil) and 1 or p.diff)]
k = (T(n) and 1 or (T(p.stats.runs) and 0.5 or 0))
do
return ARR({[0] = (1 + ((d.hp - 1) * k)), ((1 + ((d.dmg - 1) * k)))}, 2)
end
end
_M.D.MINI = OBJ({gas = OBJ({z = 0, cap = "기름 묻은 자", type = "bloater"}, _K[2]), bus = OBJ({z = 0, cap = "인솔 교사", type = "screamer"}, _K[2]), stairs = OBJ({z = 2, cap = "상가 경비", type = "riot"}, _K[2]), roof = OBJ({z = 1, cap = "옥상 관리인", type = "walker"}, _K[2]), bridge = OBJ({z = 4, cap = "검문병", type = "riot"}, _K[2]), flood = OBJ({z = 2, cap = "물에 불은 자", type = "bloater"}, _K[2]), heli = OBJ({z = 3, cap = "정비사", type = "runner"}, _K[2]), van = OBJ({z = 5, cap = "진행자", type = "screamer"}, _K[2]), truck = OBJ({z = 4, cap = "호송병", type = "riot"}, _K[2])}, _K[3])
_M.E.miniZone = function(p, id)
local m, z, c, a, b, T_, mid
m = _M.D.MINI[id]
z = _M.D.ZONES[m.z]
c = Mmax(1, Mmin(4, _M.E.cleared(p)))
a = _M.D.ZONES[(c - 1)]
b = _M.D.ZONES[c]
T_ = _M.E.tough(p, 1)
mid = function(k)
return ((a[k] + b[k]) / 2)
end
do
return Object_assign(OBJ({}, nil), z, OBJ({name = _M.D.SPOTS[id].name, lv = Mround(mid("lv")), hpK = (mid("hpK") * T_[0]), dmgK = ((mid("dmgK") * T_[1]) * 1.15), dens = Mmin(1.3, mid("dens")), time = 80}, _K[4]))
end
end
_M.D.WX = OBJ({clear = OBJ({name = "맑음", desc = "평범한 하루", w = 5}, _K[5]), rain = OBJ({name = "비", desc = "발소리가 묻힌다. 소음 절반, 빗물 +2", w = 3}, _K[5]), dark = OBJ({name = "정전", desc = "어둡다. 상자에서 물건이 더 나오고 적도 잘 못 본다", w = 2}, _K[5]), fog = OBJ({name = "안개", desc = "적이 가까이 올 때까지 서로 모른다", w = 2}, _K[5]), heat = OBJ({name = "폭염", desc = "목이 탄다. 수분이 더 줄고 기력 회복 -20%", w = 2}, _K[5]), herd = OBJ({name = "무리 이동", desc = "적이 많다. 대신 경험치 +35%", w = 2}, _K[5]), drop = OBJ({name = "구호품 투하", desc = "붉은 상자가 두 개 떨어졌다", w = 1.6}, _K[5])}, _K[6])
_M.E.wx = function(p, day)
local R, s, r
if LE(day, 2) then
do
return "clear"
end
end
R = _M.E.rng((((day * 6151) + (LEN(p.char) * 97)) + 11))
s = 0
do
local _t5 = Object_keys(_M.D.WX)
for _t6 = 0, _t5.n - 1 do
local k = _t5[_t6]
do
s = (s + _M.D.WX[k].w)
end
end
end
r = (R() * s)
do
local _t7 = Object_keys(_M.D.WX)
for _t8 = 0, _t7.n - 1 do
local k = _t7[_t8]
do
r = (r - _M.D.WX[k].w)
if LE(r, 0) then
do
return k
end
end
end
end
end
do
return "clear"
end
end
_M.D.BHAB = OBJ({manager = ARR({[0] = "손님 종", ("“어서 오세요.”")}, 2), butcher = ARR({[0] = "저울 벨", ("“근수 달아 드릴게요.”")}, 2), driver = ARR({[0] = "정차 신호등", ("“정차합니다.”")}, 2), nurse = ARR({[0] = "호출 단추", ("“몇 호실이세요.”")}, 2), captain = ARR({[0] = "경례 나팔", ("“…충성.”")}, 2), chorus = ARR({[0] = "꺼진 마이크", ("“아, 아. 마이크 시험.”")}, 2)}, _K[7])
_M.F1 = function(name, d, desc, eat)
return OBJ({name = name, d = d, desc = desc, eat = eat}, _K[8])
end
_M.D.GRUB = OBJ({ramen = _M.F1("라면", 0, "체력 10%, 포만 +15", OBJ({heal = 0.1, sat = 15}, _K[9])), kimchi = _M.F1("김치", 9, "40초 동안 공격 +12%", OBJ({st = OBJ({atk = 0.12}, _K[10]), t = 40, sat = 8}, _K[11])), ham = _M.F1("통조림 햄", 0, "체력 16%, 포만 +20", OBJ({heal = 0.16, sat = 20}, _K[9])), egg = _M.F1("계란", 4, "체력 8%, 포만 +10", OBJ({heal = 0.08, sat = 10}, _K[9])), rice = _M.F1("즉석밥", 0, "체력 12%, 포만 +25", OBJ({heal = 0.12, sat = 25}, _K[9])), tuna = _M.F1("참치캔", 0, "체력 12%, 포만 +15", OBJ({heal = 0.12, sat = 15}, _K[9])), coffee = _M.F1("캔커피", 0, "45초 동안 이동 +14%", OBJ({st = OBJ({spd = 0.14}, _K[12]), t = 45, hyd = 15}, _K[13])), choco = _M.F1("초코바", 0, "40초 동안 공격 속도 +15%", OBJ({st = OBJ({aspd = 0.15}, _K[14]), t = 40, sat = 8}, _K[11])), milk = _M.F1("딸기우유", 3, "깊은 상처를 없앤다, 수분 +25", OBJ({wound = 1, heal = 0.05, hyd = 25}, _K[15])), mre = _M.F1("전투식량", 0, "체력 28%, 포만 +35", OBJ({heal = 0.28, sat = 35}, _K[9])), lettuce = _M.F1("상추", 4, "체력 6%, 수분 +10", OBJ({heal = 0.06, hyd = 10}, _K[16]))}, _K[17])
_M.D.GRUBZ = OBJ({alley = OBJ({ramen = 4, egg = 3, milk = 3, kimchi = 2, choco = 1}, _K[18]), mart = OBJ({ham = 3, rice = 3, tuna = 3, kimchi = 3, egg = 2, ramen = 2}, _K[19]), metro = OBJ({coffee = 4, choco = 4, tuna = 2, milk = 1}, _K[20]), hospital = OBJ({rice = 3, milk = 3, coffee = 2, egg = 2, choco = 1}, _K[21]), police = OBJ({mre = 4, coffee = 3, ham = 2, ramen = 2}, _K[22]), tower = OBJ({mre = 4, choco = 3, coffee = 3, tuna = 1}, _K[23])}, _K[24])
_M.D.GRUBC = OBJ({vending = 0.7, shelf = 0.5, box = 0.24, stashed = 0.9, locker = 0.2, car = 0.25, trash = 0.08, stash = 0.3, relief = 1}, _K[25])
_M.D.PAIRS = ARR({[0] = ARR({[0] = "ramen", "kimchi", "국룰", OBJ({hpPct = 0.08}, _K[26]), ("체력 +8%")}, 5), ARR({[0] = "ramen", "egg", "계란 탁", OBJ({atk = 0.05}, _K[10]), ("공격 +5%")}, 5), ARR({[0] = "rice", "ham", "밥도둑", OBJ({armor = 0.04}, _K[27]), ("피해 감소 +4%")}, 5), ARR({[0] = "rice", "tuna", "참치마요", OBJ({spd = 0.05}, _K[12]), ("이동 +5%")}, 5), ARR({[0] = "rice", "kimchi", "집밥", OBJ({streg = 0.15}, _K[28]), ("기력 회복 +15%")}, 5), ARR({[0] = "coffee", "choco", "야근 세트", OBJ({aspd = 0.07}, _K[14]), ("공격 속도 +7%")}, 5), ARR({[0] = "choco", "milk", "간식 시간", OBJ({luck = 0.1}, _K[29]), ("행운 +10%")}, 5), ARR({[0] = "ham", "egg", "아침 정식", OBJ({stam = 16}, _K[30]), ("기력 +16")}, 5), ARR({[0] = "mre", "choco", "행군 식량", OBJ({bag = 5}, _K[31]), ("가방 +5")}, 5), ARR({[0] = "mre", "coffee", "불침번", OBJ({crit = 0.05}, _K[32]), ("치명타 +5%")}, 5), ARR({[0] = "ham", "lettuce", "한 쌈", OBJ({leech = 1}, _K[33]), ("처치 회복 +1")}, 5), (ARR({[0] = "tuna", "lettuce", "샐러드", OBJ({cdr = 0.05}, _K[34]), ("재사용 -5%")}, 5))}, 12)
_M.C1 = function(name, k, need, mats, sat, hyd, st, desc, share)
return OBJ({name = name, k = k, need = need, mats = mats, sat = sat, hyd = hyd, st = st, desc = desc, share = share}, _K[35])
end
_M.D.DISH = OBJ({porridge = _M.C1("묽은 죽", 0, OBJ({}, nil), OBJ({food = 2, water = 1}, _K[36]), 40, 25, OBJ({hpPct = 0.03}, _K[26]), "체력 +3%"), ramyun = _M.C1("라면 한 그릇", 0, OBJ({ramen = 1}, _K[37]), OBJ({water = 1}, _K[38]), 45, 20, OBJ({hpPct = 0.08}, _K[26]), "체력 +8%"), eggramyun = _M.C1("계란 라면", 0, OBJ({ramen = 1, egg = 1}, _K[39]), OBJ({water = 1}, _K[38]), 55, 20, OBJ({atk = 0.08, hpPct = 0.05}, _K[40]), "공격 +8% · 체력 +5%"), snack = _M.C1("커피와 초코바", 0, OBJ({coffee = 1, choco = 1}, _K[41]), OBJ({}, nil), 25, 30, OBJ({aspd = 0.08, spd = 0.05}, _K[42]), "공격 속도 +8% · 이동 +5%"), tunarice = _M.C1("참치 비빔밥", 1, OBJ({rice = 1, tuna = 1}, _K[43]), OBJ({food = 1}, _K[44]), 65, 15, OBJ({spd = 0.06, crit = 0.05}, _K[45]), "이동 +6% · 치명타 +5%"), hamegg = _M.C1("햄에그 정식", 1, OBJ({ham = 1, egg = 1}, _K[46]), OBJ({food = 1}, _K[44]), 65, 15, OBJ({aspd = 0.08, stam = 18}, _K[47]), "공격 속도 +8% · 기력 +18"), friedrice = _M.C1("김치볶음밥", 1, OBJ({rice = 1, kimchi = 1}, _K[48]), OBJ({food = 1}, _K[44]), 65, 10, OBJ({gun = 0.12, atk = 0.04}, _K[49]), "총 피해 +12% · 공격 +4%"), pudding = _M.C1("딸기우유 푸딩", 1, OBJ({milk = 1, egg = 1}, _K[50]), OBJ({food = 1}, _K[44]), 35, 40, OBJ({luck = 0.22}, _K[29]), "행운 +22%", 1), stew = _M.C1("김치찌개", 2, OBJ({kimchi = 1, ham = 1}, _K[51]), OBJ({water = 2, food = 1}, _K[52]), 75, 45, OBJ({hpPct = 0.14, armor = 0.03}, _K[53]), "체력 +14% · 피해 감소 +3%", 1), wrap = _M.C1("상추쌈", 2, OBJ({lettuce = 2, ham = 1}, _K[54]), OBJ({food = 1}, _K[44]), 60, 35, OBJ({leech = 2, hpPct = 0.06}, _K[55]), "처치 회복 +2 · 체력 +6%"), budae = _M.C1("부대찌개", 3, OBJ({ramen = 1, ham = 1, kimchi = 1}, _K[56]), OBJ({water = 2}, _K[38]), 95, 55, OBJ({atk = 0.1, hpPct = 0.1, armor = 0.03}, _K[57]), "공격 +10% · 체력 +10% · 피해 감소 +3%", 1), hotpot = _M.C1("전투식량 전골", 3, OBJ({mre = 1, kimchi = 1, rice = 1}, _K[58]), OBJ({water = 2}, _K[38]), 95, 50, OBJ({hpPct = 0.12, crit = 0.06, bag = 6}, _K[59]), "체력 +12% · 치명타 +6% · 가방 +6", 1)}, _K[60])
Object_assign(_M.D.FACILITIES, OBJ({kitchen = OBJ({name = "부엌", desc = ARR({[0] = "기본 요리 4가지", "요리 8가지", "요리 10가지", ("요리 12가지")}, 4), max = 3, cost = ARR({[0] = OBJ({scrap = 8, food = 3}, _K[61]), OBJ({scrap = 18, parts = 5}, _K[62]), (OBJ({scrap = 30, parts = 12}, _K[62]))}, 3)}, _K[63]), door = OBJ({name = "방벽", desc = ARR({[0] = "방어 0", "방어 +3", "방어 +6", ("방어 +10")}, 4), max = 3, cost = ARR({[0] = OBJ({scrap = 10, cloth = 4}, _K[64]), OBJ({scrap = 22, parts = 6}, _K[62]), (OBJ({scrap = 40, parts = 14}, _K[62]))}, 3)}, _K[63])}, _K[65]))
_M.D.FOLK = OBJ({okja = OBJ({name = "박옥자", age = 62, was = "분식집 사장", job = "kitchen", look = OBJ({pt = ARR({[0] = "soyul", 1, 2, (0)}, 4), coat = "#d85a7a", coat2 = "#fff0d8", pants = "#4a3a5a", skin = "#e8b088", hair = "#b8b0b4", scarf = "#ffe08a", extra = "pony", build = ARR({[0] = 0.86, 1.1, (1)}, 3)}, _K[66]), hi = "“불만 있으면 밥은 내가 하지. 떡은 없어도 솜씨는 있어.”", say = ARR({[0] = "“싱거우면 말해. 짜면 말하지 말고.”", "“가게 문 닫던 날 손님이 셋이었어. 다 어디 갔을까.”", ("“네 숟가락은 따로 뒀다. 꼭 돌아와서 써.”")}, 3), aid = "“밥 식는다! 얼른 끝내고 와!”"}, _K[67]), dongsu = OBJ({name = "최동수", age = 51, was = "열쇠공", job = "door", look = OBJ({pt = ARR({[0] = "taesik", 0, 0, (0)}, 4), coat = "#4f6a4a", coat2 = "#d8c08a", pants = "#3a342c", skin = "#c99468", hair = "#2c2620", scarf = "#c8a04a", extra = "cap", build = ARR({[0] = 0.98, 1.12, (1.1)}, 3)}, _K[66]), hi = "“여는 건 자신 있소. 그러니 못 열게 하는 법도 알지.”", say = ARR({[0] = "“경첩이 우는 문은 배신을 안 하오.”", "“딸애 집 열쇠가 아직 주머니에 있소.”", ("“이 문은 당신이 두드릴 때만 열리오.”")}, 3), aid = "“다리 묶었소! 지금이오!”"}, _K[67]), seoyeon = OBJ({name = "윤서연", age = 29, was = "간호사", job = "clinic", look = OBJ({pt = ARR({[0] = "soyul", 0, 0, (0)}, 4), coat = "#9fd8e0", coat2 = "#ffffff", pants = "#3a4a6a", skin = "#f0c4a0", hair = "#3a2a3a", scarf = "#5ab0c0", extra = "pony", build = ARR({[0] = 0.92, 0.88, (0.84)}, 3)}, _K[66]), hi = "“붕대 감는 거, 저보다 못하시네요. 들어가도 되죠?”", say = ARR({[0] = "“상처는 숨기지 마세요. 냄새로 알아요.”", "“병동에 불을 켜 두고 나왔어요. 누가 볼까 봐.”", ("“이제 저도 여기 환자 명단에 이름 적을래요.”")}, 3), aid = "“숨 쉬어요! 아직 버틸 수 있어요!”"}, _K[67]), haneul = OBJ({name = "이하늘", age = 24, was = "원예학과 학생", job = "farm", look = OBJ({pt = ARR({[0] = "hajun", 0, 0, (0)}, 4), coat = "#7fc45a", coat2 = "#f4e06a", pants = "#4a5a7a", skin = "#e8b890", hair = "#5a3a24", scarf = "#ff9a5a", extra = "cap", build = ARR({[0] = 0.94, 0.9, (0.9)}, 3)}, _K[66]), hi = "“씨앗 있어요. 상추, 고추, 토마토. 흙만 있으면 돼요.”", say = ARR({[0] = "“오늘 싹이 셋 났어요. 이름도 지었어요.”", "“졸업 과제가 ‘옥상에서 살아남기’였어요. 진짜로요.”", ("“봄까지만 버티면, 여긴 정원이 돼요.”")}, 3), aid = "“이거 먹고 힘내요! 우리 밭에서 난 거예요!”"}, _K[67]), cheol = OBJ({name = "오철", age = 38, was = "전파사 주인", job = "radio", look = OBJ({pt = ARR({[0] = "taesik", 1, 2, (0)}, 4), coat = "#5a5fae", coat2 = "#ffb84a", pants = "#2c2c3a", skin = "#d8a47a", hair = "#1f1c26", scarf = "#ffb84a", extra = "cap", build = ARR({[0] = 1, 1, (0.96)}, 3)}, _K[66]), hi = "“당신 방송 들었습니다. 잡음이 심하던데, 고쳐 드리죠.”", say = ARR({[0] = "“이 주파수, 매일 같은 시간에 누가 숨을 쉽니다.”", "“고장 난 건 버리는 게 아니라 아직 안 고친 겁니다.”", ("“이제 북쪽까지 들립니다. 당신 목소리요.”")}, 3), aid = "“출력 최대! 귀 막으세요!”"}, _K[67]), minjae = OBJ({name = "강민재", age = 22, was = "배달 아르바이트", job = "bench", look = OBJ({pt = ARR({[0] = "hajun", 1, 1, (1)}, 4), coat = "#e0563a", coat2 = "#2a2a34", pants = "#2a2a34", skin = "#e8b68c", hair = "#2a2028", scarf = "#ffffff", extra = "cap", build = ARR({[0] = 0.97, 0.94, (0.92)}, 3)}, _K[66]), hi = "“오토바이만 고치면 뭐든 구해 옵니다. 진짜로.”", say = ARR({[0] = "“리뷰 별 다섯 개 부탁드려요. 농담이에요.”", "“골목은 제가 형보다 잘 알걸요.”", ("“여기 주소 외웠어요. 우리 집이니까.”")}, 3), aid = "“배달 왔습니다! 받으세요!”"}, _K[67])}, _K[68])
Object_assign(_M.D.FOLK, OBJ({hajun = OBJ({name = "서하준", age = 27, was = "배달을 마친 사람", job = "radio", past = 1, look = OBJ({}, nil), hi = "“배달 왔습니다. 받는 사람, 여기 사는 전부요.”", say = ARR({[0] = "“지우는 잘 지내요. 생일도 지났고요.”", "“이 동네 주소, 이제 제가 다 외워요.”", ("“다음 배달은 같이 가요.”")}, 3), aid = "“엎드려요! 제가 맞힐게요!”"}, _K[69]), soyul = OBJ({name = "한소율", age = 31, was = "출동을 마친 사람", job = "clinic", past = 1, look = OBJ({}, nil), hi = "“신고받고 왔어요. 이번엔 안 늦었죠?”", say = ARR({[0] = "“윤서 씨 아기, 벌써 웃어요.”", "“맥박 좋네요. 겁도 좀 먹고요. 정상이에요.”", ("“같이 돌아갈 사람이 있다는 게 제일 좋은 약이에요.”")}, 3), aid = "“붙잡아요! 안 놓쳐요!”"}, _K[69]), taesik = OBJ({name = "마태식", age = 46, was = "길을 낸 사람", job = "door", past = 1, look = OBJ({}, nil), hi = "“벽이 약해 보여서 왔소. 부수러 온 건 아니고.”", say = ARR({[0] = "“다리 다시 놨소. 이번엔 튼튼하게.”", "“무너뜨리는 건 순서, 쌓는 건 정성이오.”", ("“이 집은 안 무너지오. 내가 봤소.”")}, 3), aid = "“비키시오! 한 방이면 되오!”"}, _K[69])}, _K[70]))
_M.D.PAL = OBJ({okja = "방을 비우면 체력 8% 회복", dongsu = "상자와 금고를 두 배 빨리 연다", seoyeon = "쓰러질 때 한 번 살려 낸다", haneul = "음식을 두 배로 찾는다", cheol = "20초마다 전파로 가까운 적을 멈춘다", minjae = "가방 +8, 이동 +6%", hajun = "멀리서 총으로 돕는다", soyul = "쓰러질 때 한 번 살려 내고 함께 벤다", taesik = "묵직한 한 방으로 적을 넘어뜨린다"}, _K[71])
_M.D.WORK = OBJ({kitchen = "요리 효과 +15%", farm = "매일 식량 +1", rain = "매일 물 +1", clinic = "이틀에 붕대 1개", bench = "매일 고철 +2", radio = "청취자 +1, 습격 날짜를 안다", door = "방어 +3", bed = "이웃 모두의 마음이 조금 더 는다"}, _K[72])
_M.D.SAY = OBJ({here = OBJ({name = "“우리 여기 있어요.”", desc = "오늘 밤 누군가 문을 두드린다. 습격 위협 +2", listen = 2}, _K[73]), ask = OBJ({name = "“남는 물자 있습니까.”", desc = "듣는 사람이 많을수록 물자가 온다", listen = 1}, _K[73]), song = OBJ({name = "노래 한 곡", desc = "이웃들의 마음이 풀린다. 청취자 +4, 습격 위협 +1", listen = 4}, _K[73]), quiet = OBJ({name = "조용히 듣기만 한다", desc = "습격 위협 -2. 다시 뽑기 1개를 얻을 때도 있다", listen = 0}, _K[73])}, _K[74])
_M.D.HABIT = OBJ({alley = OBJ({name = "1+1 행사 방송", label = "방송 켜기", on = "감염자들이 계산대 앞에 줄을 섰다", say = ARR({[0] = "…영수증", "…1+1", ("…봉투요")}, 3)}, _K[75]), mart = OBJ({name = "마감 할인 종", label = "종 울리기", on = "마감 할인이다. 모두 줄을 섰다", say = ARR({[0] = "…반값", "…줄 서요", ("…마지막")}, 3)}, _K[75]), metro = OBJ({name = "도착 안내음", label = "안내음 틀기", on = "열차가 들어온다. 모두 노란 선 뒤에 섰다", say = ARR({[0] = "…막차", "…내려요", ("…환승")}, 3)}, _K[75]), hospital = OBJ({name = "번호표 호출기", label = "번호 부르기", on = "번호를 불렀다. 모두 창구로 간다", say = ARR({[0] = "…내 차례", "…37번", ("…보호자")}, 3)}, _K[75]), police = OBJ({name = "집합 호루라기", label = "호루라기 불기", on = "집합이다. 모두 한 줄로 섰다", say = ARR({[0] = "…번호", "…이상 무", ("…충성")}, 3)}, _K[75]), tower = OBJ({name = "퇴근 종", label = "퇴근 종 치기", on = "퇴근이다. 모두 출구에 줄을 섰다", say = ARR({[0] = "…퇴근", "…수고", ("…먼저 갑니다")}, 3)}, _K[75])}, _K[24])
_M.D.GOAL = OBJ({hajun = OBJ({name = "깨지는 물건", a = "소포를 찾아라", b = "받는 집에 두고 와라", done = "배달 완료", bad = "소포가 부서졌다", st = OBJ({spd = 0.02}, _K[12]), note = "세 번 맞으면 부서진다", log = ARR({[0] = "받는 사람: 302호. 문틈으로 쪽지가 나왔다. ‘고맙습니다. 아직 셋이 살아요.’", "받는 사람: 옥상. 상자 안에서 아기 신발이 나왔다. 다행히 맞았다고 한다.", ("오늘로 미배송 0건. 휴대폰에 그렇게 적고 한참 들여다보았다.")}, 3)}, _K[76]), soyul = OBJ({name = "구조 요청", a = "다친 사람을 찾아라", b = "업고 빠져나가라", done = "구조 완료", bad = "시간이 다 됐다", st = OBJ({leech = 0.5}, _K[33]), note = "업으면 느려지고, 시간이 흐른다", log = ARR({[0] = "업힌 사람이 물었다. “몇 분 걸려요?” 이번에는 숫자를 말하지 않았다. “가요, 지금.”", "이송 기록을 다시 쓰기 시작했다. 시각, 상태, 이름. 이름은 꼭 묻는다.", ("“7분 걸렸네요.” 업힌 사람이 웃었다. 나는 조금 울었다.")}, 3)}, _K[76]), taesik = OBJ({name = "막힌 벽", a = "금 간 벽을 부숴라", b = "벽이 하나 남았다", done = "길을 냈다", bad = "", st = OBJ({fin = 0.03}, _K[77]), note = "벽이 무너지면 가까운 적이 깔린다", log = ARR({[0] = "벽 너머에 아이 그림이 있었다. 다리 위에 사람 하나가 서 있었다.", "무너뜨릴 때마다 순서를 센다. 이번에는 사람을 먼저 세었다.", ("동네 사람들이 내가 낸 길에 이름을 붙였다. ‘태식로’. 민망해서 지우라고 했다.")}, 3)}, _K[76])}, _K[70])
_M.D.GOALN = ARR({[0] = 1, 3, (6)}, 3)
Object_assign(_M.D.CONTAINERS, OBJ({relief = OBJ({name = "구호 상자", time = 1.2, rolls = ARR({[0] = 4, (5)}, 2), gear = 0.5, tier = 1.4, only = ARR({[0] = "food", "water", "meds", ("ammo")}, 4)}, _K[78]), habit = OBJ({name = "스피커", time = 0.35, sp = "habit", label = "켜기", tier = 1}, _K[79]), gbox = OBJ({name = "깨지는 소포", time = 0.5, sp = "goal", label = "소포 들기", tier = 2}, _K[79]), gdoor = OBJ({name = "받는 집", time = 0.7, sp = "goal", label = "문 앞에 두기", tier = 2}, _K[79]), ghurt = OBJ({name = "다친 사람", time = 1.2, sp = "goal", label = "업기", tier = 2}, _K[79]), gwall = OBJ({name = "금 간 벽", time = 1.3, sp = "goal", label = "부수기", tier = 2}, _K[79])}, _K[80]))
_M.has_ = function(p, k)
return find(p.folk, function(f)
return (f.k == k)
end)
end
_M.at = function(p, w_)
return filter(p.folk, function(f)
return (f.w == w_)
end)
end
_M.E.folkCap = function(p)
return (1 + p.fac.bed)
end
_M.E.folkAt = _M.at
_M.E.workMul = function(p, w_)
local n
n = 0
do
local _t9, _t10 = ITER(_M.at(p, w_)), 0
while _t10 < _t9.n do
local f
f = _t9[_t10]
_t10 = _t10 + 1
do
if ((LE(1, f.m) and (not LT(0, f.hurt))) and (not T(f.out))) then
n = (n + ((_M.D.FOLK[f.k].job == w_) and 2 or 1))
end
end
end
end
do
return n
end
end
_M.E.assign = function(p, k, w_)
local f
f = _M.has_(p, k)
if (not T(f)) then
do return end
end
do
local _t11, _t12 = ITER(p.folk), 0
while _t12 < _t11.n do
local o
o = _t11[_t12]
_t12 = _t12 + 1
do
if ((o ~= f) and (o.w == w_)) then
o.w = ((f.w == w_) and "" or f.w)
end
end
end
end
f.w = ((f.w == w_) and "" or w_)
end
_M.E.takeIn = function(p, k)
local j
if (T(_M.has_(p, k)) or LE(_M.E.folkCap(p), LEN(p.folk))) then
do
return false
end
end
j = _M.D.FOLK[k].job
push(p.folk, OBJ({k = k, m = 3, w = (TN(LEN(_M.at(p, j))) and "" or j), s = 0}, _K[81]))
p.met[k] = 1
p.guest = ""
do
return true
end
end
_M.E.palOf = function(p)
local f
do
local _t13 = p.pal
if T(_t13) then
_t13 = _M.has_(p, p.pal)
end
f = _t13
end
do
return ((T(f) and (not LT(0, f.hurt))) and OBJ({k = f.k, x = 110, y = 0, hp = 3, cd = 1, dir = 1, w = 0, act = 0, sk = 8}, _K[82]) or nil)
end
end
_M.E.defence = function(p)
return ((((ARR({[0] = 0, 3, 6, (10)}, 4))[p.fac.door] + (_M.E.workMul(p, "door") * 3)) + Mfloor((p.lv / 5))) + (T(p.bar) and 3 or 0))
end
_M.E.cleared = function(p)
local n
n = 0
do
local _t14, _t15 = ITER(_M.D.ZONES), 0
while _t15 < _t14.n do
local z
z = _t14[_t15]
_t15 = _t15 + 1
do
if ((not T(z.p2)) and T(p.zones[z.id].boss)) then
n = n + 1
end
end
end
end
do
return n
end
end
_M.E.threat = function(p)
return Mmax(1, ((((2 + _M.D.DIFF[p.diff].raid) + (_M.E.cleared(p) * 2)) + Mmin(5, p.raid.n)) + ((p.said == "here") and 2 or ((p.said == "song") and 1 or ((p.said == "quiet") and (-2) or 0)))))
end
_M.E.raidKnown = function(p)
return ((LE(1, p.fac.radio) or LT(0, _M.E.workMul(p, "radio"))) or LE(p.raid.d, 1))
end
_M.E.barricade = function(p)
if (T(p.bar) or (not T(_M.E.canPay(p, OBJ({scrap = 4}, _K[83]))))) then
do
return false
end
end
_M.E.pay(p, OBJ({scrap = 4}, _K[83]))
p.bar = 1
do
return true
end
end
_M.E.airSay = function(p, k)
local n
if T(p.said) then
do
return nil
end
end
p.said = k
n = (_M.D.SAY[k].listen + ((k == "quiet") and 0 or _M.E.workMul(p, "radio")))
p.listen = (p.listen + n)
do
return n
end
end
_M.E.addGrubTo = function(p, k, d)
local _t19 = p.larder
local _t18 = k
local _t17
if (d ~= nil) then
_t17 = d
else
local _t16
if T(_M.D.GRUB[k].d) then
_t16 = (p.day + _M.D.GRUB[k].d)
else
_t16 = 0
end
_t17 = _t16
end
return push(_t19, OBJ({k = _t18, d = _t17}, _K[84]))
end
_M.E.grubN = function(p, k)
return LEN(filter(p.larder, function(g)
return (g.k == k)
end))
end
_M.E.takeGrub = function(p, k)
local b, g
b = (-1)
forEach(p.larder, function(g, i)
if ((g.k == k) and (LT(b, 0) or LT(OR(g.d, 9999), OR(p.larder[b].d, 9999)))) then
b = i
end
end)
if LT(b, 0) then
do
return nil
end
end
g = p.larder[b]
splice(p.larder, b, 1)
do
return g
end
end
_M.E.canCook = function(p, id)
local c
c = _M.D.DISH[id]
if (LT(p.fac.kitchen, c.k) or T(p.dish)) then
do
return false
end
end
do
local _t20 = Object_keys(c.need)
for _t21 = 0, _t20.n - 1 do
local k = _t20[_t21]
do
if LT(_M.E.grubN(p, k), c.need[k]) then
do
return false
end
end
end
end
end
do
return _M.E.canPay(p, c.mats)
end
end
_M.E.cookLv = function(p, id)
local n
n = OR(p.cook[id], 0)
do
return (LE(8, n) and 2 or (LE(3, n) and 1 or 0))
end
end
_M.E.dishMul = function(p, id)
return ((1 + (_M.E.cookLv(p, id) * 0.2)) + Mmin(0.3, (_M.E.workMul(p, "kitchen") * 0.15)))
end
_M.fillUp = function(p, c)
p.sat = _M.clamp((p.sat + OR(c.sat, 0)), 0, 100)
p.hyd = _M.clamp((p.hyd + OR(c.hyd, 0)), 0, 100)
p.hungry = (LT(p.sat, 30) or LT(p.hyd, 30))
end
_M.E.cookDish = function(p, id)
local c
if (not T(_M.E.canCook(p, id))) then
do
return false
end
end
c = _M.D.DISH[id]
do
local _t22 = Object_keys(c.need)
for _t23 = 0, _t22.n - 1 do
local k = _t22[_t23]
do
do
local i
i = 0
while true do
if not LT(i, c.need[k]) then break end
do
_M.E.takeGrub(p, k)
end
i = i + 1
end
end
end
end
end
_M.E.pay(p, c.mats)
_M.fillUp(p, c)
p.cook[id] = (OR(p.cook[id], 0) + 1)
p.dish = id
if T(c.share) then
do
local _t24, _t25 = ITER(p.folk), 0
while _t25 < _t24.n do
local f
f = _t24[_t25]
_t25 = _t25 + 1
do
f.m = Mmin(5, (f.m + 0.7))
end
end
end
end
do
return true
end
end
_M.E.nibble = function(p)
if (LE(100, p.sat) or (not T(_M.E.canPay(p, OBJ({food = 1}, _K[44]))))) then
do
return false
end
end
_M.E.pay(p, OBJ({food = 1}, _K[44]))
_M.fillUp(p, OBJ({sat = 18}, _K[85]))
do
return true
end
end
_M.E.sip = function(p)
if (LE(100, p.hyd) or (not T(_M.E.canPay(p, OBJ({water = 1}, _K[38]))))) then
do
return false
end
end
_M.E.pay(p, OBJ({water = 1}, _K[38]))
_M.fillUp(p, OBJ({hyd = 22}, _K[86]))
do
return true
end
end
_M.E.packGrub = function(p, k, i)
local at0, g, o
at0 = i
if ((at0 == nil) or LT(at0, 0)) then
at0 = (-1)
do
local j
j = 0
while true do
if not LT(j, 6) then break end
do
if (LT(at0, 0) and (not T(p.pocket[j]))) then
at0 = j
end
end
j = j + 1
end
end
end
if LT(at0, 0) then
do
return false
end
end
g = _M.E.takeGrub(p, k)
if (not T(g)) then
do
return false
end
end
o = p.pocket[at0]
if T(o) then
push(p.larder, o)
end
p.pocket[at0] = g
do
return true
end
end
_M.E.unpack = function(p, i)
local g
g = p.pocket[i]
if (not T(g)) then
do
return false
end
end
push(p.larder, g)
p.pocket[i] = 0
do
return true
end
end
_M.E.swapPocket = function(p, i, j)
local a
a = p.pocket[i]
p.pocket[i] = p.pocket[j]
p.pocket[j] = a
end
_M.EDGE = ARR({[0] = ARR({[0] = 0, (1)}, 2), ARR({[0] = 1, (2)}, 2), ARR({[0] = 3, (4)}, 2), ARR({[0] = 4, (5)}, 2), ARR({[0] = 0, (3)}, 2), ARR({[0] = 1, (4)}, 2), (ARR({[0] = 2, (5)}, 2))}, 7)
_M.E.pairsOf = function(p)
local out
out = ARR({}, 0)
do
local _t26, _t27 = ITER(_M.EDGE), 0
while _t27 < _t26.n do
local e
e = _t26[_t27]
_t27 = _t27 + 1
repeat
do
local a, b, q
a = p.pocket[e[0]]
b = p.pocket[e[1]]
if ((not T(a)) or (not T(b))) then
do break end
end
q = find(_M.D.PAIRS, function(x)
return (((x[0] == a.k) and (x[1] == b.k)) or ((x[1] == a.k) and (x[0] == b.k)))
end)
if (T(q) and (not some(out, function(o)
return (o.q == q)
end))) then
push(out, OBJ({q = q, a = e[0], b = e[1]}, _K[87]))
end
end
until true
end
end
do
return out
end
end
_M.E.autoPack = function(p)
local order, take, room
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
_M.E.unpack(p, i)
end
i = i + 1
end
end
order = ARR({[0] = 0, 1, 2, 5, 4, (3)}, 6)
take = function(k)
do
local _t28, _t29 = ITER(order), 0
while _t29 < _t28.n do
local i
i = _t28[_t29]
_t29 = _t29 + 1
do
if (not T(p.pocket[i])) then
_M.E.packGrub(p, k, i)
do return end
end
end
end
end
end
room = function()
return some(order, function(i)
return (not T(p.pocket[i]))
end)
end
do
local n
n = 0
while true do
if not (LT(n, 6) and T(room())) then break end
local _j1
repeat
do
local last, own, q
last = nil
do
local _t30, _t31 = ITER(order), 0
while _t31 < _t30.n do
local i
i = _t30[_t31]
_t31 = _t31 + 1
do
if T(p.pocket[i]) then
last = p.pocket[i].k
end
end
end
end
own = map(_M.E.pairsOf(p), function(o)
return o.q
end)
do
local _t34 = last
if T(_t34) then
_t34 = find(_M.D.PAIRS, function(x)
local _t33 = (not includes(own, x))
if _t33 then
local _t32 = ((x[0] == last) and _M.E.grubN(p, x[1]))
if not T(_t32) then
_t32 = ((x[1] == last) and _M.E.grubN(p, x[0]))
end
_t33 = _t32
end
return _t33
end)
end
q = _t34
end
if T(q) then
do
local _t35
if (q[0] == last) then
_t35 = q[1]
else
_t35 = q[0]
end
take(_t35)
end
do break end
end
q = find(_M.D.PAIRS, function(x)
local _t36 = ((not includes(own, x)) and _M.E.grubN(p, x[0]))
if T(_t36) then
_t36 = _M.E.grubN(p, x[1])
end
return _t36
end)
if T(q) then
take(q[0])
if T(room()) then
take(q[1])
end
do break end
end
if TN(LEN(p.larder)) then
take(p.larder[0].k)
else
do _j1 = true break end
end
end
until true
if _j1 then
do break end
end
n = n + 1
end
end
end
_M.E.campSt = function(p, add_)
local r
do
local _t37, _t38 = ITER(_M.E.pairsOf(p)), 0
while _t38 < _t37.n do
local o
o = _t37[_t38]
_t38 = _t38 + 1
do
add_(o.q[3], 1)
end
end
end
if (T(p.dish) and T(_M.D.DISH[p.dish])) then
add_(_M.D.DISH[p.dish].st, _M.E.dishMul(p, p.dish))
end
if T(p.goals) then
add_(_M.D.GOAL[p.char].st, Mmin(6, p.goals))
end
r = _M.E.workMul(p, "radio")
if T(r) then
add_(OBJ({luck = 0.04}, _K[29]), r)
end
if LE(10, p.listen) then
add_(OBJ({luck = 0.05}, _K[29]), 1)
end
if T(_M.D.DIFF[p.diff].luck) then
add_(OBJ({luck = _M.D.DIFF[p.diff].luck}, _K[29]), 1)
end
if TN(LEN(p.past)) then
add_(OBJ({hpPct = 0.04, atk = 0.03}, _K[88]), LEN(p.past))
end
end
_M.E.satMul = function(p)
local l
l = Mmin(p.sat, p.hyd)
do
return ((l < 12) and ARR({[0] = 0.78, (0.9)}, 2) or ((l < 30) and ARR({[0] = 0.9, (0.96)}, 2) or ((l >= 70) and ARR({[0] = 1.06, (1.03)}, 2) or ARR({[0] = 1, (1)}, 2))))
end
end
_M.E.nextDay = function(p)
local R, L, say, F, fo, wa, b, s, rot, ok, free, old
R = Mrandom
L = ARR({}, 0)
say = function(t, c)
return push(L, OBJ({t = t, c = OR(c, 0)}, _K[89]))
end
F = p.fac
p.day = p.day + 1
p.sat = Mmax(0, (p.sat - 26))
p.hyd = Mmax(0, ((p.hyd - 28) - ((_M.E.wx(p, (p.day - 1)) == "heat") and 14 or 0)))
fo = (F.farm + _M.E.workMul(p, "farm"))
wa = ((F.rain + _M.E.workMul(p, "rain")) + ((_M.E.wx(p, (p.day - 1)) == "rain") and 2 or 0))
p.mats.food = (p.mats.food + fo)
p.mats.water = (p.mats.water + wa)
if (T(fo) or T(wa)) then
say(("텃밭과 빗물받이에서 " .. (T(fo) and ("식량 " .. S(fo)) or "") .. ((T(fo) and T(wa)) and ", " or "") .. (T(wa) and ("물 " .. S(wa)) or "")), 1)
end
if (T(F.farm) and (LT(1, F.farm) or (MOD(p.day, 2) == 0))) then
_M.E.addGrubTo(p, "lettuce")
say("상추를 한 줌 땄다", 1)
end
b = _M.E.workMul(p, "clinic")
if ((T(b) and (LT(1, b) or (MOD(p.day, 2) == 0))) and LT(p.items.bandage, _M.E.itemMax(p, "bandage"))) then
p.items.bandage = p.items.bandage + 1
say("의무실에서 붕대 1개를 만들었다", 1)
end
s = _M.E.workMul(p, "bench")
if T(s) then
p.mats.scrap = (p.mats.scrap + (s * 2))
if LT(1, s) then
p.mats.parts = p.mats.parts + 1
end
say(("작업대에서 고철 " .. S((s * 2)) .. "개" .. (LT(1, s) and ", 부품 1개" or "")), 1)
end
rot = 0
ok = function(g)
return ((not T(g.d)) or LT(p.day, g.d))
end
p.larder = filter(p.larder, function(g)
if T(ok(g)) then
do
return true
end
end
rot = rot + 1
do
return false
end
end)
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
if (T(p.pocket[i]) and (not T(ok(p.pocket[i])))) then
p.pocket[i] = 0
rot = rot + 1
end
end
i = i + 1
end
end
if T(rot) then
p.mats.chem = (p.mats.chem + rot)
say(("상한 음식 " .. S(rot) .. "개를 거름으로 썼다. 화학물 " .. S(rot)), 0)
end
if TN(LEN(p.folk)) then
local hungry, w_, gone
hungry = 0
do
local _t39, _t40 = ITER(p.folk), 0
while _t40 < _t39.n do
local f
f = _t39[_t40]
_t40 = _t40 + 1
do
if LT(0, p.mats.food) then
p.mats.food = p.mats.food - 1
f.m = Mmin(5, ((f.m + ((T(f.w) and (_M.D.FOLK[f.k].job == f.w)) and 0.6 or 0.4)) + (_M.E.workMul(p, "bed") * 0.2)))
else
f.m = (f.m - 1)
hungry = hungry + 1
end
end
end
end
w_ = Mceil((LEN(p.folk) / 2))
p.mats.water = Mmax(0, (p.mats.water - w_))
if T(hungry) then
say(("식량이 모자라 이웃 " .. S(hungry) .. "명이 굶었다"), 2)
else
say(("이웃 " .. S(LEN(p.folk)) .. "명이 함께 먹었다"), 0)
end
gone = filter(p.folk, function(f)
return LE(f.m, 0)
end)
if TN(LEN(gone)) then
say((join(map(gone, function(f)
return _M.D.FOLK[f.k].name
end), ", ") .. ", 쪽지만 남기고 떠났다"), 2)
p.folk = filter(p.folk, function(f)
return LT(0, f.m)
end)
do
local _t41, _t42 = ITER(gone), 0
while _t42 < _t41.n do
local f
f = _t41[_t42]
_t42 = _t42 + 1
do
p.met[f.k] = 0
end
end
end
end
end
if (LE(1, _M.E.cleared(p)) and LE(2, p.stats.runs)) then
p.raid.d = p.raid.d - 1
if LE(p.raid.d, 0) then
local a, t
a = _M.E.defence(p)
t = _M.E.threat(p)
p.raid.n = p.raid.n + 1
p.raid.d = (2 + I0((R() * 2)))
if LE(t, a) then
p.mats.scrap = (p.mats.scrap + 3)
p.mats.ammo = (p.mats.ammo + 4)
p.listen = (p.listen + 2)
do
local _t43, _t44 = ITER(p.folk), 0
while _t44 < _t43.n do
local f
f = _t43[_t44]
_t44 = _t44 + 1
do
f.m = Mmin(5, (f.m + 0.4))
end
end
end
say(("밤에 습격이 있었다. 막아 냈다 (방어 " .. S(a) .. ", 위협 " .. S(t) .. "). 고철 3, 탄약 4"), 1)
else
local f, w_, g
f = Mceil((p.mats.food * 0.3))
w_ = Mceil((p.mats.water * 0.3))
p.mats.food = (p.mats.food - f)
p.mats.water = (p.mats.water - w_)
g = nil
if TN(LEN(p.larder)) then
g = p.larder[I0((R() * LEN(p.larder)))]
splice(p.larder, indexOf(p.larder, g), 1)
end
do
local _t45, _t46 = ITER(p.folk), 0
while _t46 < _t45.n do
local q
q = _t45[_t46]
_t46 = _t46 + 1
do
q.m = Mmax(0.5, (q.m - 0.6))
end
end
end
say(("밤에 습격을 당했다 (방어 " .. S(a) .. ", 위협 " .. S(t) .. "). 식량 " .. S(f) .. ", 물 " .. S(w_) .. (T(g) and (", " .. S(_M.D.GRUB[g.k].name)) or "") .. "을 잃었다"), 2)
end
p.bar = 0
else
if (p.raid.d == 1) then
say("발소리가 가까워진다. 내일 밤 습격이 온다", 2)
end
end
end
if (p.said == "ask") then
local n, ks, got
n = (1 + Mfloor((p.listen / 8)))
ks = ARR({[0] = "food", "water", "cloth", "scrap", ("meds")}, 5)
got = OBJ({}, nil)
do
local i
i = 0
while true do
if not LT(i, Mmin(7, (n + 1))) then break end
do
local k
k = ks[I0((R() * LEN(ks)))]
p.mats[k] = p.mats[k] + 1
got[k] = (OR(got[k], 0) + 1)
end
i = i + 1
end
end
say(("방송을 들은 사람이 두고 갔다. " .. join(map(Object_entries(got), function(q)
return (S(_M.D.MATS[q[0]].name) .. " " .. S(q[1]))
end), ", ")), 1)
end
if (p.said == "song") then
do
local _t47, _t48 = ITER(p.folk), 0
while _t48 < _t47.n do
local f
f = _t47[_t48]
_t48 = _t48 + 1
do
f.m = Mmin(5, (f.m + 0.8))
end
end
end
say("노래가 끝나고도 한참 아무도 말이 없었다", 0)
end
if ((p.said == "quiet") and LT(R(), 0.4)) then
p.rerolls = p.rerolls + 1
say("잡음 속에서 쓸모 있는 말을 건졌다. 다시 뽑기 1", 1)
end
do
local _t49, _t50 = ITER(p.folk), 0
while _t50 < _t49.n do
local f
f = _t49[_t50]
_t50 = _t50 + 1
do
if LT(0, f.hurt) then
f.hurt = f.hurt - 1
end
f.out = 0
end
end
end
free = filter(Object_keys(_M.D.FOLK), function(k)
return ((not T(_M.has_(p, k))) and ((not T(_M.D.FOLK[k].past)) or includes(p.past, k)))
end)
old = filter(free, function(k)
return _M.D.FOLK[k].past
end)
if (((TN(LEN(free)) and LE(1, p.stats.runs)) and (not T(p.guest))) and ((TN(LEN(old)) or (p.said == "here")) or LT(R(), ((0.22 + Mmin(0.2, (p.listen * 0.01))) + (TN(LEN(p.folk)) and 0 or 0.25))))) then
do
local _t51
if TN(LEN(old)) then
_t51 = old[0]
else
_t51 = free[I0((R() * LEN(free)))]
end
p.guest = _t51
end
end
p.said = ""
p.hungry = (LT(p.sat, 30) or LT(p.hyd, 30))
p.report = L
end
_M.E.folkTalk = function(p)
do
local _t52, _t53 = ITER(p.folk), 0
while _t53 < _t52.n do
local f
f = _t52[_t53]
_t53 = _t53 + 1
do
local n
n = (LE(5, f.m) and 3 or (LE(4.2, f.m) and 2 or (LE(3.5, f.m) and 1 or 0)))
if LT(OR(f.s, 0), n) then
f.s = (OR(f.s, 0) + 1)
do
return OBJ({f = f, t = _M.D.FOLK[f.k].say[(f.s - 1)], gift = (f.s == 3)}, _K[90])
end
end
end
end
end
do
return nil
end
end
_M.settle0 = _M.E.settle
_M.E.settle = function(p, sack, how)
local dead, kp, gl, r
p.dish = ""
dead = (how == "dead")
kp = _M.D.DIFF[p.diff].keep
do
local _t54 = sack.grub
if not T(_t54) then
_t54 = ARR({}, 0)
end
gl = filter(_t54, function(g, i)
return ((not dead) or (MOD(i, 5) < (kp * 5)))
end)
end
r = _M.settle0(p, sack, how)
do
local _t55, _t56 = ITER(gl), 0
while _t56 < _t55.n do
local k
k = _t55[_t56]
_t56 = _t56 + 1
do
_M.E.addGrubTo(p, k)
end
end
end
r.grub = gl
do
local _t57 = sack.grub
if not T(_t57) then
_t57 = ARR({}, 0)
end
r.grubLost = (LEN(_t57) - LEN(gl))
end
do
return r
end
end
_M.sack0 = _M.P0.sack
_M.P0.sack = function(self)
local s
s = _M.sack0(self)
do
local _t58 = self.grub
if not T(_t58) then
_t58 = ARR({}, 0)
end
s.grub = slice(_t58)
end
do
return s
end
end
_M.pickW = function(R, t)
local s, r
s = 0
do
local _t59 = Object_keys(t)
for _t60 = 0, _t59.n - 1 do
local k = _t59[_t60]
do
s = (s + t[k])
end
end
end
r = (R() * s)
do
local _t61 = Object_keys(t)
for _t62 = 0, _t61.n - 1 do
local k = _t61[_t62]
do
r = (r - t[k])
if LE(r, 0) then
do
return k
end
end
end
end
end
do
return Object_keys(t)[0]
end
end
Object_assign(_M.P0, OBJ({placeCamp = function(self)
local p, H, X, c, G, put, l, g
self.grub = ARR({}, 0)
self.goal = nil
self.aidN = 0
p = self.p
H = _M.D.HABIT[self.z.id]
X = function()
return self:freeX(120, (self.len - 120))
end
do
local _t63, _t64 = ITER(self:spread((T(self.first) and 1 or 3), function(a)
return ((a.kind == "fight") or (a.kind == "elite"))
end)), 0
while _t64 < _t63.n do
local q
q = _t63[_t64]
_t64 = _t64 + 1
do
self:into(q, function()
return self:addCont(X(), 0, "habit")
end)
end
end
end
if ((self.wx == "drop") and (not T(self.first))) then
do
local _t65, _t66 = ITER(self:spread(2)), 0
while _t66 < _t65.n do
local q
q = _t65[_t66]
_t66 = _t66 + 1
do
self:into(q, function()
return self:addCont(X(), 0, "relief")
end)
end
end
end
end
if ((self.wx == "herd") and (not T(self.first))) then
do
local _t67, _t68 = ITER(self.rooms), 0
while _t68 < _t67.n do
local q
q = _t67[_t68]
_t68 = _t68 + 1
do
if (q.kind == "fight") then
self:into(q, function()
self:placeFoe(_M.pickW(self.R, self.z.foes), OBJ({}, nil))
if LT(self.R(), 0.5) then
self:placeFoe(_M.pickW(self.R, self.z.foes), OBJ({}, nil))
end
end)
end
end
end
end
end
if T(self.boss) then
self:into(find(self.rooms, function(q)
return (q.kind == "boss")
end), function()
local _t70 = self.props
local _t69 = self.pid
self.pid = _t69 + 1
return push(_t70, OBJ({id = _t69, k = "bell", b = self.boss.type, x = 395, y = 0, w = 34, h = 66, hp = 1, used = 0, cd = 0, n = 3}, _K[91]))
end)
end
if T(self.mini) then
local m, q
m = _M.D.MINI[self.mini]
q = find(self.rooms, function(a)
return (a.kind == "elite")
end)
self:into(q, function()
local o, e
o = find(self.foes, function(e)
return e.elite
end)
if T(o) then
do
o.gone = true
local _t71 = o.gone
o.dead = _t71
end
end
self.foes = filter(self.foes, function(e)
return (e ~= o)
end)
e = self:placeFoe(m.type, OBJ({elite = true}, _K[92]))
do
e.max = Mround((((e.max * 2.4) * _M.D.ENEMIES.walker.hp) / _M.D.ENEMIES[m.type].hp))
local _t72 = e.max
e.hp = _t72
end
e.cap = m.cap
self.cap0 = e
end)
do return end
end
if (T(self.first) or T(self.deep)) then
do return end
end
c = p.char
do
self.goal = OBJ({id = c, n = 0, need = ((c == "taesik") and 2 or 1), hp = 3, t = 95, on = false, done = false, bad = false}, _K[93])
local _t73 = self.goal
G = _t73
end
put = function(q, k, o)
return self:into(q, function()
return self:addCont(X(), 0, k, o)
end)
end
l = self:spread(3, function(a)
return (a.kind ~= "secret")
end)
if ((c == "hajun") and (LEN(l) > 1)) then
put(l[0], "gbox")
put(l[1], "gdoor", OBJ({lock = true}, _K[94]))
G.at = l[0].id
G.to = l[1].id
else
if (c == "soyul") then
put(l[0], "ghurt")
G.at = l[0].id
else
if (c == "taesik") then
put(l[0], "gwall")
do
local _t74 = l[1]
if not T(_t74) then
_t74 = l[0]
end
put(_t74, "gwall")
end
else
self.goal = nil
end
end
end
g = p.grave
if (T(g) and (g.zi == self.zi)) then
local q
q = self:spread(1, function(a)
return (a.kind == "fight")
end)[0]
if T(q) then
self:into(q, function()
local e
e = self:spawn((LT(2, self.zi) and "runner" or "walker"), _M.clamp(self:freeX(200, (self.len - 200)), 200, (self.len - 200)), 0, OBJ({elite = true}, _K[92]))
e.me = 1
do
e.max = Mround((e.max * 1.35))
local _t75 = e.max
e.hp = _t75
end
e.h = 82
e.room = q.id
self.mine = e
end)
end
end
end, load01 = function(self)
do
return (self.bagN / Mmax(1, self.st.bag))
end
end, heavy = function(self)
local k
k = self:load01()
do
return (T(self.first) and 0 or (LE(0.9, k) and 2 or (LE(0.65, k) and 1 or 0)))
end
end, slowK = function(self)
local G
G = self.goal
do
return ((ARR({[0] = 1, 0.95, (0.89)}, 3))[self:heavy()] * (((((T(G) and (G.id == "soyul")) and T(G.on)) and (not T(G.done))) and (not T(G.bad))) and 0.92 or 1))
end
end, addGrub = function(self, k)
if LE(self.st.bag, self.bagN) then
local w_
w_ = nil
do
local _t76 = Object_keys(self.bag)
for _t77 = 0, _t76.n - 1 do
local m = _t76[_t77]
do
if ((LT(0, self.bag[m]) and LT(_M.D.MATS[m].val, 2)) and (not (T(self.order) and (self.order.mat == m)))) then
w_ = m
end
end
end
end
if (not T(w_)) then
do
local i
i = 0
while true do
if not LT(i, 6) then break end
do
if (not T(self.p.pocket[i])) then
do
local _t79 = k
local _t78
if T(_M.D.GRUB[k].d) then
_t78 = (self.p.day + _M.D.GRUB[k].d)
else
_t78 = 0
end
self.p.pocket[i] = OBJ({k = _t79, d = _t78}, _K[84])
end
do
return 2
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
self.bag[w_] = self.bag[w_] - 1
self.bagN = self.bagN - 1
end
push(self.grub, k)
self.bagN = self.bagN + 1
do
return 1
end
end, tossGrub = function(self, i)
if (LT(i, 0) or LE(LEN(self.grub), i)) then
do return end
end
splice(self.grub, i, 1)
self.bagN = self.bagN - 1
end, eatPocket = function(self, i)
local g, p, f, e
g = self.p.pocket[i]
p = self.pl
if (not T(g)) then
do
return nil
end
end
f = _M.D.GRUB[g.k]
e = f.eat
self.p.pocket[i] = 0
if T(e.wound) then
p.wound = 0
end
if T(e.heal) then
self:heal((self.st.hp * e.heal))
end
if T(e.st) then
push(p.buffs, OBJ({t = e.t, st = e.st, id = "grub"}, _K[95]))
end
self.p.sat = _M.clamp((self.p.sat + OR(e.sat, 0)), 0, 100)
self.p.hyd = _M.clamp((self.p.hyd + OR(e.hyd, 0)), 0, 100)
self.p.hungry = (LT(self.p.sat, 30) or LT(self.p.hyd, 30))
self:refresh()
self:emit("ate", OBJ({k = g.k, x = p.x, y = p.y}, _K[96]))
do
return f
end
end, seeK = function(self)
do
return ((self.wx == "fog") and 0.55 or ((self.wx == "dark") and 0.7 or 1))
end
end, ringBell = function(self, q)
local b
b = self.boss
q.wob = 0.3
if ((((not T(self.gate)) or (not T(b))) or T(b.dead)) or LT(0, q.cd)) then
do return end
end
q.n = q.n - 1
q.cd = 14
if LE(q.n, 0) then
q.used = 1
end
b.stagger = Mmax(b.stagger, 2.6)
b.atk = nil
b.ch = false
b.run = nil
b.st = "chase"
b.bow = 2.6
self.shots = filter(self.shots, function(s)
return s.own
end)
self.log.bell = (OR(self.log.bell, 0) + 1)
self:emit("bell", OBJ({b = q.b, x = q.x, y = (-60)}, _K[97]))
end, palSave = function(self)
local a, p
a = self.pal
if ((((not T(a)) or LE(a.hp, 0)) or T(a.saved)) or ((a.k ~= "seoyeon") and (a.k ~= "soyul"))) then
do
return false
end
end
a.saved = 1
p = self.pl
p.hp = (self.st.hp * 0.35)
p.wound = 0
self:emit("palSave", OBJ({k = a.k, x = p.x, y = p.y}, _K[96]))
do
return true
end
end, stepPal = function(self, dt)
local a, p, far, big, f, rg, tx, d, mv
a = self.pal
p = self.pl
if ((not T(a)) or LE(a.hp, 0)) then
do return end
end
if (a.rm ~= self.room.id) then
a.rm = self.room.id
a.x = (p.x - (p.dir * 40))
a.y = p.y
end
far = ((a.k == "hajun") or (a.k == "cheol"))
big = (a.k == "taesik")
a.cd = (a.cd - dt)
if LT(0, a.act) then
a.act = (a.act - dt)
end
f = sort(filter(self.foes, function(e)
local _t80 = self:canAim(e)
if T(_t80) then
_t80 = e.aware
end
local _t81 = _t80
if T(_t81) then
_t81 = (not T(e.b.lurk))
end
local _t82 = _t81
if T(_t82) then
_t82 = (Mabs((e.x - p.x)) < 330)
end
local _t83 = _t82
if T(_t83) then
_t83 = (Mabs((e.y - p.y)) < 90)
end
return _t83
end), function(m, n)
return (Mabs((m.x - a.x)) - Mabs((n.x - a.x)))
end)[0]
rg = (T(far) and 260 or 54)
do
local _t85
if (T(f) and (Mabs((f.x - a.x)) > (rg * 0.8))) then
_t85 = (f.x - ((_M.sign((f.x - a.x)) * rg) * 0.7))
else
local _t84
if T(f) then
_t84 = a.x
else
_t84 = (p.x - (p.dir * 46))
end
_t85 = _t84
end
tx = _t85
end
d = (tx - a.x)
mv = ((Mabs(d) > 14) and (_M.sign(d) * Mmin((Mabs(d) / dt), (190 + Mmax(0, (Mabs(d) - 160))))) or 0)
if (not LT(0.15, a.act)) then
a.x = _M.clamp((a.x + (mv * dt)), 20, (self.len - 20))
a.w = (a.w + (Mabs(mv) * dt))
a.run = (T(mv) and 1 or 0)
if T(mv) then
a.dir = _M.sign(mv)
else
do
local _t86
if T(f) then
_t86 = _M.sign((f.x - a.x))
else
_t86 = p.dir
end
a.dir = _t86
end
end
end
a.y = (a.y + ((p.y - a.y) * Mmin(1, (7 * dt))))
if ((T(f) and LE(a.cd, 0)) and LT(Mabs((f.x - a.x)), ((rg + (f.w / 2)) + 8))) then
a.cd = (big and 2.1 or (T(far) and 1.3 or 1.15))
a.act = 0.35
a.dir = _M.sign((f.x - a.x))
if T(far) then
self:emit("zap", OBJ({x = (a.x + (a.dir * 16)), y = (a.y - 36), x2 = f.x, y2 = (f.y - (f.h * 0.6))}, _K[98]))
end
self:hitFoe(f, (self:wdmg() * (big and 0.95 or (T(far) and 0.42 or ((a.k == "soyul") and 0.55 or 0.36)))), OBJ({src = "echo", kx = (a.dir * (big and 240 or 60)), poise = (big and 34 or 6)}, _K[99]))
end
do
local _t88 = ((a.k == "cheol") and T(f))
if _t88 then
a.sk = (a.sk - dt)
local _t87 = a.sk
_t88 = LE(_t87, 0)
end
if _t88 then
a.sk = 20
do
local _t89, _t90 = ITER(self.foes), 0
while _t90 < _t89.n do
local e
e = _t89[_t90]
_t90 = _t90 + 1
do
if (T(self:canAim(e)) and (Mabs((e.x - a.x)) < 260)) then
e.stagger = Mmax(e.stagger, (T(e.boss) and 0.8 or 2))
end
end
end
end
self:emit("slam", OBJ({x = a.x, y = a.y, r = 240}, _K[100]))
end
end
if (a.k == "okja") then
local hot
hot = self.room.hot
if ((T(a.hot) and (not T(hot))) and (self:left() == 0)) then
self:heal((self.st.hp * 0.08))
end
a.hot = hot
end
end, habit = function(self, c)
local H, s, i
H = _M.D.HABIT[self.z.id]
s = (LT((self.len / 2), c.x) and (-1) or 1)
i = 0
do
local _t91, _t92 = ITER(sort(filter(self.foes, function(q)
return ((((not T(q.dead)) and (not T(q.boss))) and (not LT(0, q.charm))) and (not LT(0, q.down)))
end), function(a, b)
return (Mabs((a.x - c.x)) - Mabs((b.x - c.x)))
end)), 0
while _t92 < _t91.n do
local e
e = _t91[_t92]
_t92 = _t92 + 1
do
e.lure = 8
e.lureX = _M.clamp((c.x + (s * (54 + (i * 26)))), 30, (self.len - 30))
e.aware = false
e.st = "idle"
e.sus = 0
e.hab = 8
e.hs = H.say[MOD(i, LEN(H.say))]
e.atk = nil
e.rageN = 0
i = i + 1
end
end
end
self.log.habit = (OR(self.log.habit, 0) + 1)
self:emit("habit", OBJ({x = c.x, y = c.y, n = i}, _K[101]))
end, goalWin = function(self)
local G
G = self.goal
if (((not T(G)) or T(G.done)) or T(G.bad)) then
do return end
end
G.done = true
self:emit("goal", OBJ({s = _M.D.GOAL[G.id].done, x = self.pl.x, y = self.pl.y}, _K[102]))
end, goalAct = function(self, c)
local G, p
G = self.goal
p = self.pl
if (not T(G)) then
do return end
end
if (c.k == "gbox") then
G.on = true
do
local _t93, _t94 = ITER(self.rooms), 0
while _t94 < _t93.n do
local q
q = _t93[_t94]
_t94 = _t94 + 1
do
do
local _t97
if (q == self.room) then
_t97 = self.conts
else
_t97 = q.conts
end
local _t95, _t96 = ITER(_t97), 0
while _t96 < _t95.n do
local a
a = _t95[_t96]
_t96 = _t96 + 1
do
if (a.k == "gdoor") then
a.lock = false
end
end
end
end
end
end
end
self:emit("goal", OBJ({s = _M.D.GOAL.hajun.b, x = p.x, y = p.y}, _K[102]))
else
if (c.k == "gdoor") then
self:goalWin()
else
if (c.k == "ghurt") then
G.on = true
self:emit("goal", OBJ({s = _M.D.GOAL.soyul.b, x = p.x, y = p.y}, _K[102]))
else
G.n = G.n + 1
self:emit("slam", OBJ({x = c.x, y = 0, r = 230}, _K[100]))
self:noise(c.x, 420)
do
local _t98, _t99 = ITER(self.foes), 0
while _t99 < _t98.n do
local e
e = _t98[_t99]
_t99 = _t99 + 1
do
if (((not T(e.dead)) and (not LT(0, e.charm))) and (Mabs((e.x - c.x)) < 230)) then
self:rawHit(e, Mmax((self:wdmg() * 2.6), (e.max * (T(e.elite) and 0.25 or 0.6))))
if (not T(e.dead)) then
e.stagger = Mmax(e.stagger, 1.2)
end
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
self:dropMat((c.x + ((i - 1) * 20)), (-40), (LT(i, 2) and "scrap" or "parts"), 1, true)
end
i = i + 1
end
end
if LE(G.need, G.n) then
self:goalWin()
else
self:emit("goal", OBJ({s = _M.D.GOAL.taesik.b, x = p.x, y = p.y}, _K[102]))
end
end
end
end
end, stepLull = function(self, dt)
local p, hot, x
p = self.pl
do
local _t100 = self.gate
if not T(_t100) then
_t100 = self.room.hot
end
local _t101 = _t100
if not T(_t101) then
_t101 = p.search
end
local _t104 = _t101
if not T(_t104) then
_t104 = some(self.foes, function(e)
local _t103 = (not T(e.dead))
if _t103 then
local _t102 = e.aware
if not T(_t102) then
_t102 = e.boss
end
_t103 = _t102
end
return _t103
end)
end
hot = _t104
end
do
local _t105, _t106 = ITER(self.ev), 0
while _t106 < _t105.n do
local e
e = _t105[_t106]
_t106 = _t106 + 1
do
if ((((((e.t == "hit") or (e.t == "hurt")) or (e.t == "kill")) or (e.t == "open")) or (e.t == "pick")) or (e.t == "gear")) then
hot = 1
end
end
end
end
self.lull = (T(hot) and 0 or (OR(self.lull, 0) + dt))
if (((LT(self.lull, 3.2) or LE(5, OR(self.lullN, 0))) or LT(self.t, 5)) or (Mabs(p.vx) < 40)) then
do return end
end
x = (p.x + (p.dir * 210))
if (LT(x, 90) or LT((self.len - 90), x)) then
do return end
end
self.lullN = (OR(self.lullN, 0) + 1)
self.lull = 0
if LT(self.R(), 0.55) then
local l, k
l = Object_keys(self.z.loot)
k = l[I0((self.R() * LEN(l)))]
self:dropMat(x, (-20), k, (1 + I0((self.R() * 2))))
self:emit("lull", OBJ({x = x, k = "find", m = k}, _K[103]))
else
self:spawn("crawler", (x + (p.dir * 60)), 0, OBJ({}, nil))
self:emit("lull", OBJ({x = x, k = "crawl"}, _K[104]))
end
end, stepCamp = function(self, dt)
local G, p, b
self:stepPal(dt)
do
local _t107, _t108 = ITER(self.props), 0
while _t108 < _t107.n do
local q
q = _t107[_t108]
_t108 = _t108 + 1
do
if (q.k == "bell") then
if LT(0, q.cd) then
q.cd = (q.cd - dt)
end
if LT(0, q.wob) then
q.wob = (q.wob - dt)
end
end
end
end
end
if (T(self.boss) and LT(0, self.boss.bow)) then
self.boss.bow = (self.boss.bow - dt)
end
G = self.goal
p = self.pl
b = self.boss
do
local _t109, _t110 = ITER(self.foes), 0
while _t110 < _t109.n do
local e
e = _t109[_t110]
_t110 = _t110 + 1
do
if LT(0, e.hab) then
e.hab = (e.hab - dt)
if ((T(e.aware) or T(e.dead)) or (not LT(0, e.lure))) then
e.hab = 0
end
end
end
end
end
if ((((T(G) and (G.id == "soyul")) and T(G.on)) and (not T(G.done))) and (not T(G.bad))) then
G.t = (G.t - dt)
if LE(G.t, 0) then
G.bad = true
self:emit("goalBad", OBJ({s = _M.D.GOAL.soyul.bad}, _K[105]))
end
end
if (((((self.zi == _M.D.TOWER) and (not T(self.deep))) and T(self.gate)) and T(b)) and (not T(b.dead))) then
local k
if (not T(self.aids)) then
self.aids = map(slice(sort(filter(self.p.folk, function(f)
return LE(3, f.m)
end), function(a, c)
return (c.m - a.m)
end), 0, 3), function(f)
return f.k
end)
if LE(25, self.p.listen) then
push(self.aids, "*")
end
end
k = (b.hp / b.max)
if (LT(self.aidN, LEN(self.aids)) and LT(k, (ARR({[0] = 0.8, 0.58, 0.38, (0.2)}, 4))[self.aidN])) then
local a, j
do
local _t112 = self.aids
local _t111 = self.aidN
self.aidN = _t111 + 1
a = _t112[_t111]
end
j = ((a == "*") and "*" or _M.D.FOLK[a].job)
if ((j == "kitchen") or (j == "clinic")) then
if (j == "clinic") then
p.wound = 0
end
self:heal((self.st.hp * ((j == "clinic") and 0.4 or 0.3)))
else
if (j == "farm") then
self:heal((self.st.hp * 0.2))
p.stam = self.st.stam
push(p.buffs, OBJ({t = 20, st = OBJ({aspd = 0.2}, _K[14]), id = "aid"}, _K[95]))
else
if (j == "bench") then
self.p.mats.ammo = (self.p.mats.ammo + 16)
self.p.items.molotov = (self.p.items.molotov + 2)
push(p.buffs, OBJ({t = 20, st = OBJ({atk = 0.2}, _K[10]), id = "aid"}, _K[95]))
else
b.stagger = Mmax(b.stagger, ((j == "door") and 3 or 2))
b.atk = nil
b.st = "chase"
if (j ~= "door") then
self:rawHit(b, (b.max * ((j == "*") and 0.1 or 0.07)))
end
end
end
end
self:emit("aid", OBJ({who = a, x = p.x, y = p.y}, _K[106]))
end
end
end}, _K[107]))
_M.openSp0 = _M.P0.openSp
_M.P0.openSp = function(self, c, k)
if (k.sp == "habit") then
self:habit(c)
else
if (k.sp == "goal") then
self:goalAct(c)
else
_M.openSp0(self, c, k)
end
end
end
_M.openCont0 = _M.P0.openCont
_M.P0.openCont = function(self, c)
local r
r = _M.D.GRUBC[c.k]
_M.openCont0(self, c)
if (((self.wx == "dark") and (not T(_M.D.CONTAINERS[c.k].sp))) and LT(self.R(), 0.6)) then
local m
m = _M.pickW(self.R, self:roomLoot())
if T(self:addMat(m, 1)) then
self:emit("mat", OBJ({id = m, n = 1, x = c.x, y = (c.y - 20)}, _K[108]))
end
end
if (T(r) and LT(self.R(), (r * (((T(self.pal) and LT(0, self.pal.hp)) and (self.pal.k == "haneul")) and 2 or 1)))) then
local k, n
k = _M.pickW(self.R, _M.D.GRUBZ[self.z.id])
n = self:addGrub(k)
self:emit("grub", OBJ({k = k, n = n, x = c.x, y = c.y}, _K[109]))
end
end
_M.hitProp0 = _M.P0.hitProp
_M.P0.hitProp = function(self, q, d)
if (q.k == "bell") then
self:ringBell(q)
else
_M.hitProp0(self, q, d)
end
end
_M.calc0 = _M.P0.calc
_M.P0.calc = function(self)
local s, a
s = _M.calc0(self)
a = self.pal
if (self.wx == "heat") then
s.streg = (s.streg * 0.8)
end
if (T(a) and LT(0, a.hp)) then
if (a.k == "minjae") then
s.bag = (s.bag + 8)
s.spd = (s.spd + 0.06)
end
if (a.k == "dongsu") then
s.search = (s.search * 2)
end
end
do
return s
end
end
_M.gain0 = _M.P0.gainXp
_M.P0.gainXp = function(self, n, x, y)
_M.gain0(self, ((self.wx == "herd") and (n * 1.35) or n), x, y)
end
_M.step0 = _M.P0.step
_M.P0.step = function(self, inp)
_M.step0(self, inp)
if (((not T(self.over)) and (not T(self.evt))) and (not LT(0, self.stop))) then
self:stepLull((1 / 60))
end
if (((not T(self.over)) and (not T(self.evt))) and (not LT(0, self.stop))) then
self:stepCamp((1 / 60))
end
end
_M.noise0 = _M.P0.noise
_M.P0.noise = function(self, x, r)
_M.noise0(self, x, ((r * (ARR({[0] = 1, 1.2, (1.45)}, 3))[self:heavy()]) * ((self.wx == "rain") and 0.5 or 1)))
end
_M.hurt0 = _M.P0.hurt
_M.P0.hurt = function(self, dmg, x, src, o)
local h, r, G, a
h = self.pl.hp
r = _M.hurt0(self, dmg, x, src, o)
G = self.goal
a = self.pal
if (((((T(a) and LT(0, a.hp)) and (not T(self.over))) and LT(self.pl.hp, (h - 0.5))) and (Mabs((a.x - self.pl.x)) < 130)) and LT(self.R(), 0.3)) then
a.hp = a.hp - 1
self:emit("palHurt", OBJ({k = a.k, n = a.hp}, _K[110]))
if LE(a.hp, 0) then
self:refresh()
end
end
if (((((T(G) and (G.id == "hajun")) and T(G.on)) and (not T(G.done))) and (not T(G.bad))) and LT(self.pl.hp, (h - 0.5))) then
G.hp = G.hp - 1
if LE(G.hp, 0) then
G.bad = true
self:emit("goalBad", OBJ({s = _M.D.GOAL.hajun.bad}, _K[105]))
else
self:emit("crack", OBJ({x = self.pl.x, y = self.pl.y, n = G.hp}, _K[101]))
end
end
do
return r
end
end
_M.kill0 = _M.P0.kill
_M.P0.kill = function(self, e, o)
local was
was = e.dead
_M.kill0(self, e, o)
if ((T(e.cap) and T(e.dead)) and (not T(was))) then
self:dropGear(e.x, (e.y - 30), 1.2, 1, ARR({[0] = "melee", ("gun")}, 2))
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
self:dropMat(e.x, (e.y - 30), (T(i) and "scrap" or "parts"), 2, true)
end
i = i + 1
end
end
end
if (((T(e.me) and T(e.dead)) and (not T(was))) and T(self.p.grave)) then
local g
g = self.p.grave
self.p.grave = 0
do
local _t113, _t114 = ITER(g.gear), 0
while _t114 < _t113.n do
local q
q = _t113[_t114]
_t114 = _t114 + 1
do
push(self.drops, OBJ({x = e.x, y = (e.y - 30), vx = ((self.R() - 0.5) * 200), vy = (-360), kind = "gear", g = q, t = 0}, _K[111]))
end
end
end
do
local _t115 = Object_keys(g.mats)
for _t116 = 0, _t115.n - 1 do
local k = _t115[_t116]
do
do
local i
i = 0
while true do
if not LT(i, Mmin(8, g.mats[k])) then break end
do
self:dropMat(e.x, (e.y - 30), k, 1, true)
end
i = i + 1
end
end
end
end
end
self.log.grave = 1
self:emit("grave", OBJ({x = e.x, y = (e.y - 60)}, _K[112]))
end
end
_M.finish0 = _M.P0.finish
_M.P0.finish = function(self, how)
local p, k, full, sk, G, first, a, f0, r
if T(self.over) then
do return end
end
p = self.p
k = self:load01()
full = (((how == "extract") and (not T(self.first))) and LE(0.9, k))
sk = self:sack()
G = self.goal
first = self.first
if ((((T(G) and (how == "extract")) and (G.id == "soyul")) and T(G.on)) and (not T(G.bad))) then
self:goalWin()
end
a = self.pal
do
local _t117 = a
if T(_t117) then
_t117 = _M.has_(p, a.k)
end
f0 = _t117
end
if T(f0) then
f0.out = 1
if LE(a.hp, 0) then
f0.hurt = 3
else
f0.m = Mmin(5, (f0.m + 0.4))
end
end
_M.finish0(self, how)
r = self.over
if (not T(r)) then
do return end
end
if (((T(self.mini) and (r.how == "extract")) and T(self.cap0)) and T(self.cap0.dead)) then
p.pass[self.mini] = 1
r.mini = self.mini
end
if T(full) then
r.full = OBJ({}, nil)
do
local _t118 = Object_keys(self.bag)
for _t119 = 0, _t118.n - 1 do
local m = _t118[_t119]
do
local n
n = Mfloor(((self.bag[m] * 0.25) + 0.5))
if TN(n) then
r.full[m] = n
p.mats[m] = (p.mats[m] + n)
end
end
end
end
end
if (((r.how == "dead") and (not T(self.deep))) and (not T(first))) then
local gear
gear = slice(sort(filter(sk.gear, function(g)
return (not includes(p.gear, g))
end), function(a, b)
return (b.rar - a.rar)
end), 0, 5)
p.grave = OBJ({zi = self.zi, gear = gear, mats = r.lost, day = p.day}, _K[113])
r.grave = 1
end
if ((T(G) and T(G.done)) and (how == "extract")) then
local i
p.goals = (OR(p.goals, 0) + 1)
p.mats.parts = (p.mats.parts + 2)
p.mats.food = (p.mats.food + 2)
p.listen = p.listen + 1
r.goal = OBJ({ok = 1, n = p.goals}, _K[114])
i = indexOf(_M.D.GOALN, p.goals)
if LE(0, i) then
r.goal.log = _M.D.GOAL[G.id].log[i]
end
if (MOD(p.goals, 3) == 0) then
local l, a, g
l = ARR({}, 0)
do
local _t120 = Object_keys(_M.E.SLOTS)
for _t121 = 0, _t120.n - 1 do
local s = _t120[_t121]
do
do
local _t122 = Object_keys(_M.D[_M.E.SLOTS[s]])
for _t123 = 0, _t122.n - 1 do
local c = _t122[_t123]
do
if (_M.D[_M.E.SLOTS[s]][c].who == p.char) then
push(l, ARR({[0] = s, (c)}, 2))
end
end
end
end
end
end
end
a = l[I0((self.R() * LEN(l)))]
g = _M.E.makeGear(p, self.R, a[0], a[1], 3, (self.elv + 1))
push(p.gear, g)
_M.E.dexGear(p, g)
r.goal.g = g
push(r.gear, g)
end
else
if T(G) then
r.goal = OBJ({ok = 0, bad = G.bad}, _K[115])
end
end
end
_M.D.ENDS = ARR({[0] = ARR({[0] = "아무도 없는 은신처에 불을 켰다. 대답은 하나뿐이었지만, 하나는 있었다.", ("혼자 닿은 목소리")}, 2), ARR({[0] = "은신처로 돌아오자 이웃들이 문 앞에 나와 있었다. 밥이 식기 전이었다.", ("함께 먹는 저녁")}, 2), (ARR({[0] = "그날 밤 도시 곳곳에서 창문이 하나씩 켜졌다. 세다가 그만두었다. 셀 수 없이 많았다.", ("도시가 대답한 밤")}, 2))}, 3)
_M.E.endOf = function(p)
local n
n = LEN(filter(p.folk, function(f)
return LE(3, f.m)
end))
do
return ((LE(2, n) and LE(25, p.listen)) and 2 or (LE(1, n) and 1 or 0))
end
end
_M.D.PART = OBJ({wire = OBJ({name = "철조망", pre = "철조망 감은", on = "melee", c = "#c9d2d8", st = OBJ({crit = 0.12, cdmg = 0.25, aspd = (-0.05)}, _K[116]), d = "치명타 +12%, 치명 피해 +25%, 공격 속도 -5%", cost = OBJ({scrap = 6, parts = 3}, _K[62])}, _K[117]), torch = OBJ({name = "기름 천", pre = "불붙은", on = "melee", c = "#ff8a3a", st = OBJ({burn = 0.28, hush = (-0.12)}, _K[118]), d = "발화 +28%, 소음 +12%", cost = OBJ({cloth = 5, chem = 5}, _K[119])}, _K[117]), prod = OBJ({name = "전기 충격기", pre = "전기 흐르는", on = "melee", c = "#7fd8ff", st = OBJ({shock = 0.26, cdmg = (-0.1)}, _K[120]), d = "감전 +26%, 치명 피해 -10%", cost = OBJ({parts = 7, chem = 2}, _K[121])}, _K[117]), lead = OBJ({name = "납 무게추", pre = "묵직한", on = "melee", c = "#8f98a4", st = OBJ({atk = 0.16, fin = 0.2, aspd = (-0.08)}, _K[122]), d = "공격력 +16%, 마무리 +20%, 공격 속도 -8%", cost = OBJ({scrap = 14, ammo = 10}, _K[123])}, _K[117]), wrap = OBJ({name = "손잡이 감기", pre = "손에 익은", on = "melee", c = "#e0b48a", st = OBJ({aspd = 0.14, atk = (-0.04)}, _K[124]), d = "공격 속도 +14%, 공격력 -4%", cost = OBJ({cloth = 10, meds = 2}, _K[125])}, _K[117]), hook = OBJ({name = "갈고리", pre = "갈고리 단", on = "melee", c = "#ff6a72", st = OBJ({leech = 3, reach = 0.1, spd = (-0.02)}, _K[126]), d = "처치 회복 +3, 사거리 +10%, 이동 -2%", cost = OBJ({scrap = 8, meds = 6}, _K[127])}, _K[117]), muffle = OBJ({name = "소음기", pre = "조용한", on = "gun", c = "#4a5260", st = OBJ({hush = 0.35, sneak = 0.25, gun = (-0.05)}, _K[128]), d = "소음 -35%, 기습 +25%, 총 피해 -5%", cost = OBJ({scrap = 8, parts = 6}, _K[62])}, _K[117]), mag = OBJ({name = "대용량 탄창", pre = "넉넉한", on = "gun", c = "#c9a24a", st = OBJ({saver = 0.35, spd = (-0.02)}, _K[129]), d = "탄약 안 쓸 확률 +35%, 이동 -2%", cost = OBJ({scrap = 10, ammo = 16}, _K[123])}, _K[117]), optic = OBJ({name = "조준경", pre = "조준경 단", on = "gun", c = "#7fffd0", st = OBJ({crit = 0.12, cdmg = 0.2, aspd = (-0.05)}, _K[116]), d = "치명타 +12%, 치명 피해 +20%, 공격 속도 -5%", cost = OBJ({parts = 9, chem = 2}, _K[121])}, _K[117]), barrel = OBJ({name = "강화 총열", pre = "강한", on = "gun", c = "#a9b4bd", st = OBJ({gun = 0.18, hush = (-0.12)}, _K[130]), d = "총 피해 +18%, 소음 +12%", cost = OBJ({scrap = 14, parts = 7}, _K[62])}, _K[117]), flame = OBJ({name = "소이탄", pre = "소이탄 쏘는", on = "gun", c = "#ff8a3a", st = OBJ({burn = 0.26, gun = (-0.06)}, _K[131]), d = "발화 +26%, 총 피해 -6%", cost = OBJ({chem = 9, ammo = 12}, _K[132])}, _K[117]), coil = OBJ({name = "감전탄", pre = "감전탄 쏘는", on = "gun", c = "#7fd8ff", st = OBJ({shock = 0.24, gun = (-0.06)}, _K[133]), d = "감전 +24%, 총 피해 -6%", cost = OBJ({parts = 8, ammo = 12}, _K[134])}, _K[117])}, _K[135])
_M.D.FORGE = OBJ({knife = OBJ({b = 0, cost = OBJ({scrap = 8, cloth = 2}, _K[64])}, _K[136]), bat = OBJ({b = 0, cost = OBJ({scrap = 6, cloth = 5}, _K[64])}, _K[136]), crowbar = OBJ({b = 0, cost = OBJ({scrap = 11}, _K[83])}, _K[136]), machete = OBJ({b = 1, cost = OBJ({scrap = 16, cloth = 4, parts = 2}, _K[137])}, _K[136]), axe = OBJ({b = 1, cost = OBJ({scrap = 20, cloth = 3, parts = 2}, _K[137])}, _K[136]), hammer = OBJ({b = 1, cost = OBJ({scrap = 24, parts = 2}, _K[62])}, _K[136]), nailgun = OBJ({b = 0, cost = OBJ({scrap = 10, parts = 5}, _K[62])}, _K[136]), crossbow = OBJ({b = 1, cost = OBJ({scrap = 14, cloth = 6, parts = 4}, _K[137])}, _K[136]), pistol = OBJ({b = 1, cost = OBJ({scrap = 12, parts = 6, ammo = 6}, _K[138])}, _K[136]), glock = OBJ({b = 1, cost = OBJ({scrap = 12, parts = 7, ammo = 8}, _K[138])}, _K[136]), shotgun = OBJ({b = 1, cost = OBJ({scrap = 20, parts = 7, ammo = 8}, _K[138])}, _K[136]), mp5 = OBJ({b = 2, cost = OBJ({scrap = 18, parts = 11, ammo = 14}, _K[138])}, _K[136]), k1a = OBJ({b = 2, cost = OBJ({scrap = 20, parts = 12, ammo = 14}, _K[138])}, _K[136]), k2 = OBJ({b = 2, cost = OBJ({scrap = 22, parts = 13, ammo = 16}, _K[138])}, _K[136]), deagle = OBJ({b = 2, cost = OBJ({scrap = 22, parts = 12, chem = 4}, _K[139])}, _K[136]), m4 = OBJ({b = 2, cost = OBJ({scrap = 24, parts = 15, ammo = 20}, _K[138])}, _K[136]), ak47 = OBJ({b = 3, cost = OBJ({scrap = 28, parts = 17, ammo = 24}, _K[138])}, _K[136]), benelli = OBJ({b = 3, cost = OBJ({scrap = 28, parts = 17, ammo = 20}, _K[138])}, _K[136]), k14 = OBJ({b = 3, cost = OBJ({scrap = 26, parts = 20, ammo = 24}, _K[138])}, _K[136]), k3 = OBJ({b = 3, cost = OBJ({scrap = 30, parts = 18, ammo = 34}, _K[138])}, _K[136]), m79 = OBJ({b = 3, cost = OBJ({scrap = 26, parts = 16, chem = 16}, _K[139])}, _K[136])}, _K[140])
_M.E.isWep = function(g)
return ((g.slot == "melee") or (g.slot == "gun"))
end
_M.E.forgeSlot = function(b)
return (T(_M.D.MELEE[b]) and "melee" or "gun")
end
_M.E.forgeLock = function(p, b)
return (LT(p.fac.bench, _M.D.FORGE[b].b) and ("작업대 " .. S(_M.D.FORGE[b].b) .. "단계부터") or ((T(_M.D.GUN[b]) and LT((_M.E.lootLv(p) + 2), _M.D.GUN[b].lv)) and ("적 Lv " .. S((_M.D.GUN[b].lv - 2)) .. " 구역을 가면 열린다") or ""))
end
_M.E.forgeRar = function(p)
return (ARR({[0] = 1, 1, 2, (2)}, 4))[p.fac.bench]
end
_M.E.forgeWep = function(p, b, R)
local r, g
if (T(_M.E.forgeLock(p, b)) or (not T(_M.E.canPay(p, _M.D.FORGE[b].cost)))) then
do
return nil
end
end
do
local _t124 = R
if not T(_t124) then
_t124 = Mrandom
end
R = _t124
end
_M.E.pay(p, _M.D.FORGE[b].cost)
r = (_M.E.forgeRar(p) + (LT(R(), (0.12 + (p.fac.bench * 0.05))) and 1 or 0))
g = _M.E.makeGear(p, R, _M.E.forgeSlot(b), b, r, (_M.E.lootLv(p) + 1))
g.made = 1
push(p.gear, g)
_M.E.dexGear(p, g)
do
return g
end
end
_M.D.RANK = ARR({[0] = OBJ({b = 0, cost = OBJ({scrap = 6, parts = 2}, _K[62])}, _K[136]), OBJ({b = 1, cost = OBJ({scrap = 12, parts = 5, chem = 3}, _K[139])}, _K[136]), OBJ({b = 2, cost = OBJ({scrap = 20, parts = 11, chem = 6}, _K[139])}, _K[136]), (OBJ({b = 3, plus = 5, cost = OBJ({scrap = 30, parts = 22, chem = 12, meds = 8}, _K[141])}, _K[142]))}, 4)
_M.E.rankLock = function(p, g)
local q
q = _M.D.RANK[g.rar]
if (not T(q)) then
do
return "가장 높은 등급이다"
end
end
do
return (LT(p.fac.bench, q.b) and ("작업대 " .. S(q.b) .. "단계부터") or ((T(q.plus) and LT(g.plus, q.plus)) and ("강화 +" .. S(q.plus) .. "부터") or ""))
end
end
_M.E.rankWep = function(p, g, R)
local t
if (T(_M.E.rankLock(p, g)) or (not T(_M.E.canPay(p, _M.D.RANK[g.rar].cost)))) then
do
return false
end
end
do
local _t125 = R
if not T(_t125) then
_t125 = Mrandom
end
R = _t125
end
_M.E.pay(p, _M.D.RANK[g.rar].cost)
g.rar = g.rar + 1
t = _M.E.makeGear(p, R, g.slot, g.base, g.rar, g.il)
p.gid = p.gid - 1
do
local _t126, _t127 = ITER(t.aff), 0
while _t127 < _t126.n do
local a
a = _t126[_t127]
_t127 = _t127 + 1
do
if (LT(LEN(g.aff), _M.D.RARITY[g.rar].aff) and (not some(g.aff, function(q)
return (q.id == a.id)
end))) then
push(g.aff, a)
end
end
end
end
if LE(4, g.rar) then
g.u = t.u
_M.E.dexGear(p, g)
end
do
return true
end
end
_M.E.fitN = function(p, g)
return ((LE(3, g.rar) or LE(2, p.fac.bench)) and 2 or ((LE(1, p.fac.bench) or LE(1, g.rar)) and 1 or 0))
end
_M.E.fitWep = function(p, g, i, k)
if (((((not T(_M.E.isWep(g))) or LE(_M.E.fitN(p, g), i)) or (_M.D.PART[k].on ~= g.slot)) or (T(g.fit) and includes(g.fit, k))) or (not T(_M.E.canPay(p, _M.D.PART[k].cost)))) then
do
return false
end
end
_M.E.pay(p, _M.D.PART[k].cost)
if (not T(g.fit)) then
g.fit = ARR({[0] = "", ("")}, 2)
end
g.fit[i] = k
do
return true
end
end
_M.E.fitOf = function(g)
return ((T(g) and T(g.fit)) and filter(g.fit, function(k)
return k
end) or ARR({}, 0))
end
_M.E.giveCost = function(from)
return OBJ({parts = (1 + Mfloor((from.plus / 2)))}, _K[143])
end
_M.E.giveTo = function(p, g)
local b
b = 0
do
local _t128, _t129 = ITER(p.gear), 0
while _t129 < _t128.n do
local q
q = _t128[_t129]
_t129 = _t129 + 1
do
if ((((q ~= g) and (q.slot == g.slot)) and LT(g.plus, (q.plus - 1))) and ((not T(b)) or LT(b.plus, q.plus))) then
b = q
end
end
end
end
do
return b
end
end
_M.E.giveWep = function(p, from, to)
if (((((not T(from)) or (from == to)) or (from.slot ~= to.slot)) or LE((from.plus - 1), to.plus)) or (not T(_M.E.canPay(p, _M.E.giveCost(from))))) then
do
return false
end
end
_M.E.pay(p, _M.E.giveCost(from))
to.plus = Mmin(12, (from.plus - 1))
if (p.eq[from.slot] == from.id) then
p.eq[from.slot] = to.id
end
p.gear = filter(p.gear, function(q)
return (q ~= from)
end)
do
return true
end
end
_M.E.autoForge = function(p, R)
do
local _t130, _t131 = ITER(ARR({[0] = "melee", ("gun")}, 2)), 0
while _t131 < _t130.n do
local s
s = _t130[_t131]
_t131 = _t131 + 1
do
local g0
g0 = _M.E.gearOf(p, s)
if T(g0) then
local f
f = _M.E.giveTo(p, g0)
if T(f) then
_M.E.giveWep(p, f, g0)
end
if (LT(g0.rar, 3) or LE(3, p.fac.bench)) then
_M.E.rankWep(p, g0, R)
end
do
local i
i = 0
while true do
if not LT(i, _M.E.fitN(p, g0)) then break end
do
if ((not T(g0.fit)) or (not T(g0.fit[i]))) then
local l
l = filter(Object_keys(_M.D.PART), function(k)
return (((_M.D.PART[k].on == s) and (not (T(g0.fit) and includes(g0.fit, k)))) and _M.E.canPay(p, _M.D.PART[k].cost))
end)
if TN(LEN(l)) then
_M.E.fitWep(p, g0, i, l[I0((R() * LEN(l)))])
end
end
end
i = i + 1
end
end
end
end
end
end
if ((LE(4, _M.E.lootLv(p)) and LT(24, p.mats.scrap)) and LT(14, p.mats.parts)) then
local l
l = filter(Object_keys(_M.D.FORGE), function(b)
return ((not T(_M.E.forgeLock(p, b))) and _M.E.canPay(p, _M.D.FORGE[b].cost))
end)
if TN(LEN(l)) then
local g
g = _M.E.forgeWep(p, l[I0((R() * LEN(l)))], R)
if (T(g) and T(_M.E.better(p, g))) then
_M.E.equip(p, g)
end
end
end
end
_M.E.autoCamp = function(p)
local best
best = sort(filter(Object_keys(_M.D.DISH), function(k)
return _M.E.canCook(p, k)
end), function(a, b)
return (_M.D.DISH[b].sat - _M.D.DISH[a].sat)
end)[0]
if T(best) then
_M.E.cookDish(p, best)
end
while true do
if not (LT(p.sat, 60) and T(_M.E.nibble(p))) then break end
do
end
end
while true do
if not (LT(p.hyd, 60) and T(_M.E.sip(p))) then break end
do
end
end
if (T(p.guest) and LT(LEN(p.folk), _M.E.folkCap(p))) then
_M.E.takeIn(p, p.guest)
end
_M.E.autoPack(p)
end
return _M
