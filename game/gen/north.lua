-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"name", "hp", "dmg", "spd", "range", "wind", "rec", "xp", "poise", "h", "w", "lurk"}),
KEYS({"name", "hp", "dmg", "spd", "range", "wind", "rec", "xp", "poise", "h", "w"}),
KEYS({"y", "see", "v", "warn", "fall", "r", "wait"}),
KEYS({"drowned", "hanger", "walker", "runner", "spitter"}),
KEYS({"parts", "scrap", "chem", "water", "ammo"}),
KEYS({"id", "name", "tip", "h", "every", "warn", "rise", "dur", "drain", "slow"}),
KEYS({"id", "p2", "name", "lv", "chunks", "boss", "time", "hpK", "dmgK", "foes", "dens", "loot", "theme", "rule", "part", "big"}),
KEYS({"hanger", "drowned", "riot", "runner", "screamer", "spitter"}),
KEYS({"food", "parts", "cloth", "meds", "ammo"}),
KEYS({"id", "name", "tip", "every", "warn", "dur", "push", "foe"}),
KEYS({"c", "p"}),
KEYS({"tunnel", "pier"}),
KEYS({"start", "main", "up", "down", "exit", "secret", "boss"}),
KEYS({"zone", "p", "c"}),
KEYS({"mre", "coffee", "tuna", "choco"}),
KEYS({"tuna", "ham", "rice", "coffee", "choco"}),
KEYS({"name", "label", "on", "say"}),
KEYS({"name", "title", "hp", "dmg", "rest", "spd", "xp", "h", "w", "moves", "look", "sig", "style"}),
KEYS({"name", "title", "hp", "dmg", "rest", "spd", "xp", "h", "w", "roam", "moves", "look", "sig", "style"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "n", "v", "first", "next", "warn", "r", "stun"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "n", "gap", "step", "warn", "r"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "dur"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "n", "step", "warn", "r"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "dark"}),
KEYS({"own", "name", "say", "wind", "rec", "dmg", "min", "out", "far"}),
KEYS({"own", "name", "say", "wind", "rec", "dmg", "n", "gap", "warn", "r", "min"}),
KEYS({"sink", "burst", "turn", "broadside", "star", "fog", "anchor", "flare"}),
KEYS({"drowned", "hanger", "sump", "skipper", "navigator"}),
KEYS({"head", "call", "hajun", "soyul", "taesik", "end"}),
KEYS({"n", "tunnel", "pier"}),
KEYS({"x", "y"}),
KEYS({"tunnel", "pier", "flats", "school", "span"}),
KEYS({"scrap", "parts"}),
KEYS({"name", "big", "zone", "cost", "gain"}),
KEYS({"scrap", "parts", "cloth"}),
KEYS({"cd", "inv", "m", "r", "regen", "max", "rest"}),
KEYS({"hpK", "dmgK", "bhp", "bdmg", "time"}),
KEYS({"gun", "blade", "blunt"}),
KEYS({"k"}),
KEYS({"r", "w", "cds", "dead"}),
KEYS({"kx", "ky", "poise", "src", "stun"}),
KEYS({"c", "x", "y", "d", "down", "from"}),
KEYS({"d"}),
KEYS({"x", "y", "id"}),
KEYS({"x", "y", "r", "foe"}),
KEYS({"k", "tk", "x", "t", "t0", "r", "dmg", "by", "n"}),
KEYS({"canTag", "tag", "wetK", "wet", "stepFlood", "flood", "drain", "stepHeel", "heel", "stepHang", "tags"}),
KEYS({"id", "k", "x", "y", "w", "h", "used", "cd"}),
KEYS({"text", "n", "warn"}),
KEYS({"name", "left", "id"}),
KEYS({"k", "tk", "x0", "x", "d", "far", "t", "dur", "dmg", "by"}),
KEYS({"x"}),
KEYS({"m", "id", "chain"}),
KEYS({"every", "wind", "r", "rush", "heal", "away"}),
KEYS({"carrier", "hanger", "walker", "runner", "caller"}),
KEYS({"cloth", "food", "parts", "water", "meds"}),
KEYS({"id", "name", "tip", "every", "warn", "n", "r", "pl", "foe", "elite", "bossPct"}),
KEYS({"caller", "carrier", "runner", "screamer", "bloater", "drowned", "riot"}),
KEYS({"food", "meds", "parts", "chem", "ammo"}),
KEYS({"id", "name", "tip", "n", "hp", "heal"}),
KEYS({"flats", "school"}),
KEYS({"rice", "kimchi", "egg", "ramen"}),
KEYS({"milk", "rice", "ham", "choco"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "warn", "step", "lanes"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "n", "warn", "step", "r", "tk"}),
KEYS({"own", "name", "say", "wind", "rec", "v", "dmg", "min"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "n", "gap", "warn", "step", "r", "tk", "burn"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "n", "t", "heal"}),
KEYS({"notice", "keys", "mop", "pour", "serve"}),
KEYS({"carrier", "caller", "janitor", "lunch"}),
KEYS({"id", "name", "cost"}),
KEYS({"food", "water"}),
KEYS({"scrap", "chem"}),
KEYS({"food", "cloth"}),
KEYS({"water", "scrap"}),
KEYS({"parts", "meds"}),
KEYS({"d", "got"}),
KEYS({"g"}),
KEYS({"id", "c", "r", "kind", "visited", "cleared", "hot", "t", "from", "waves"}),
KEYS({"a", "b", "hid"}),
KEYS({"id", "k", "x", "y", "w", "h", "used", "hp", "max", "st"}),
KEYS({"k", "v", "x", "t", "t0", "r"}),
KEYS({"aware"}),
KEYS({"x", "y", "v"}),
KEYS({"min"}),
KEYS({"x", "y", "t"}),
KEYS({"x", "y", "n"}),
KEYS({"x", "y", "r", "t", "dmg", "own", "fire", "color", "tick", "src"}),
KEYS({"k", "tk", "x", "d", "v", "lo", "wait", "dmg", "by"}),
KEYS({"k", "x", "w", "wait", "t", "t0", "dmg", "by", "n"}),
KEYS({"t", "f"}),
KEYS({"carrier", "caller", "runner", "riot", "hanger", "bloater"}),
KEYS({"parts", "meds", "scrap", "ammo", "food"}),
KEYS({"id", "name", "tip", "every", "warn", "open", "w", "pl", "foe", "elite", "bossPct"}),
KEYS({"mre", "coffee", "choco"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "n", "step", "v"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "of"}),
KEYS({"lullaby", "recall", "sob"}),
KEYS({"hajun", "soyul", "taesik"}),
KEYS({"span"}),
KEYS({"hajun", "soyul", "taesik", "all"}),
KEYS({"k", "x", "w", "t", "t0", "on", "hit"}),
KEYS({"x", "y", "w"}),
KEYS({"c"}),
KEYS({"text", "t", "name", "show"}),
KEYS({"k", "x", "r", "wait", "v", "lo", "dmg", "by"}),
KEYS({"x", "y", "lo"}),
KEYS({"skipper", "navigator", "patient"}),
KEYS({"hp", "dmg", "up", "upD", "hpK", "dmgK", "part"}),
KEYS({"i", "mods", "done"}),
KEYS({"win", "n", "daily", "got", "up"}),
KEYS({"label", "res"}),
KEYS({"every", "dur", "drain", "tip"}),
KEYS({"start", "fight", "store", "elite", "exit"}),
KEYS({"x", "y", "lv", "after", "rule", "to", "rooms"}),
KEYS({"x", "y", "lv", "after", "to", "rooms"}),
KEYS({"every", "dur", "push", "foe", "tip"}),
KEYS({"name", "every", "n", "tip"}),
KEYS({"n", "hp"}),
KEYS({"every", "open", "tip"}),
KEYS({"pump", "shop", "dock", "crane", "lane", "toll"}),
KEYS({"z", "cap", "type"}),
KEYS({"stam", "spd"}),
KEYS({"st"}),
KEYS({"parts"}),
KEYS({"gear", "mats"}),
KEYS({"spd", "cdr"}),
KEYS({"hpPct"}),
KEYS({"water"}),
KEYS({"st", "mats"}),
KEYS({"atk", "fin"}),
KEYS({"name", "text", "pick", "who"}),
KEYS({"mats", "st"}),
KEYS({"armor"}),
KEYS({"gear", "st"}),
KEYS({"bag", "luck"}),
KEYS({"bandage"}),
KEYS({"meds"}),
KEYS({"leech"}),
KEYS({"items", "mats", "st"}),
KEYS({"cdmg", "crit"}),
KEYS({"luck"}),
KEYS({"rr", "st"}),
KEYS({"gun"}),
KEYS({"ammo"}),
KEYS({"aspd", "crit"}),
KEYS({"cdr"}),
KEYS({"st", "items"}),
KEYS({"armor", "hpPct"}),
KEYS({"tp"}),
KEYS({"spd", "stam"}),
KEYS({"hpPct", "leech"}),
KEYS({"fin", "atk"}),
KEYS({"molotov"}),
KEYS({"burn"}),
KEYS({"items", "st"}),
KEYS({"bag", "stam"}),
KEYS({"cdr", "leech"}),
KEYS({"atk"}),
KEYS({"hpPct", "atk"}),
KEYS({"gear"}),
KEYS({"spd", "atk"}),
KEYS({"fin", "cdmg"}),
KEYS({"name", "lv", "hpK", "dmgK", "dens", "time", "rule"}),
KEYS({"x", "y", "name"}),
KEYS({"hp", "dmg", "bhp", "bdmg", "up", "max", "keep", "echo"}),
KEYS({"id", "name", "desc"}),
KEYS({"name", "desc"}),
KEYS({"angry", "thin", "empty", "swarm", "dusk", "swift"}),
KEYS({"alley", "mart", "metro", "hospital", "police", "tower", "tunnel", "pier", "flats", "school", "span", "all"}),
KEYS({"atk", "hpPct"}),
KEYS({"cd"}),
KEYS({"till", "markdown", "hook", "lights", "gas", "burst", "star"}),
KEYS({"m", "cd", "n"})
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
_M.D.ENEMIES.drowned = OBJ({name = "잠긴 자", hp = 48, dmg = 13, spd = 62, range = 40, wind = 0.56, rec = 0.8, xp = 20, poise = 14, h = 28, w = 42, lurk = true}, _K[1])
_M.D.ENEMIES.hanger = OBJ({name = "매달린 자", hp = 40, dmg = 15, spd = 96, range = 38, wind = 0.5, rec = 0.6, xp = 20, poise = 10, h = 62, w = 24}, _K[2])
_M.D.HANG = OBJ({y = (-136), see = 250, v = 88, warn = 0.62, fall = 860, r = 30, wait = 8}, _K[3])
push(_M.D.ZONES, OBJ({id = "tunnel", p2 = 1, name = "강 밑 공동구", lv = 14, chunks = 9, boss = "sump", time = 125, hpK = 1.8, dmgK = 8.2, foes = OBJ({drowned = 4, hanger = 3, walker = 2, runner = 3, spitter = 2}, _K[4]), dens = 1.45, loot = OBJ({parts = 5, scrap = 5, chem = 3, water = 3, ammo = 3}, _K[5]), theme = "tunnel", rule = OBJ({id = "flood", name = "차오르는 물", tip = "물이 차면 발이 느려진다. 밸브를 치면 잠깐 빠진다", h = 46, every = 15, warn = 2.5, rise = 1.6, dur = 10, drain = 10, slow = 0.66}, _K[6]), part = nil, big = "강철 케이블"}, _K[7]), OBJ({id = "pier", p2 = 1, name = "유람선 선착장", lv = 17, chunks = 9, boss = "skipper", time = 128, hpK = 1.9, dmgK = 8.4, foes = OBJ({hanger = 3, drowned = 1, riot = 2, runner = 4, screamer = 2, spitter = 2}, _K[8]), dens = 1.5, loot = OBJ({food = 4, parts = 5, cloth = 4, meds = 3, ammo = 3}, _K[9]), theme = "pier", rule = OBJ({id = "heel", name = "기우는 배", tip = "배가 기울면 모두 미끄러진다. 적이 몰리는 쪽을 노린다", every = 12, warn = 1.4, dur = 4.2, push = 62, foe = 105}, _K[10]), part = nil, big = "배 엔진"}, _K[7]))
Object_assign(_M.D.PALETTE, OBJ({tunnel = OBJ({c = ARR({[0] = "box", "locker", "trash", ("locker")}, 4), p = ARR({[0] = "pipe", "pipe", "scaffold", ("crate")}, 4)}, _K[11]), pier = OBJ({c = ARR({[0] = "locker", "box", "vending", ("box")}, 4), p = ARR({[0] = "crate", "balcony", "scaffold", ("crate")}, 4)}, _K[11])}, _K[12]))
Object_assign(_M.D.ROOMS, OBJ({tunnel = OBJ({start = ARR({[0] = ARR({[0] = "점검구", ("tunnel")}, 2)}, 1), main = ARR({[0] = ARR({[0] = "케이블 통로", "tunnel", ("scrap,parts")}, 3), ARR({[0] = "펌프실", "boiler", "parts,scrap", ("furnace")}, 4), ARR({[0] = "갈라진 관", "tunnel", ("water,scrap")}, 3), (ARR({[0] = "배전 통로", "tunnel", ("parts,ammo")}, 3))}, 4), up = ARR({[0] = ARR({[0] = "감시실", "office", "ammo,parts", ("monitors")}, 4), ARR({[0] = "환기구", "boiler", "chem,scrap", ("fan")}, 4), (ARR({[0] = "인부 숙소", "home", "cloth,food", ("bunk")}, 4))}, 3), down = ARR({[0] = ARR({[0] = "침전조", "boiler", "chem,water", ("oxygen")}, 4), ARR({[0] = "자재 창고", "depot", "scrap,parts", ("drums")}, 4), (ARR({[0] = "맨 아랫길", "tunnel", ("water,parts")}, 3))}, 3), exit = ARR({[0] = ARR({[0] = "사다리", ("tunnel")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "재현이 머문 자리", ("home")}, 2)}, 1), boss = ARR({[0] = ARR({[0] = "큰 집수정", ("tunnel")}, 2)}, 1)}, _K[13]), pier = OBJ({start = ARR({[0] = ARR({[0] = "매표소", "pier", "", 0, ("한강 유람선")}, 5)}, 1), main = ARR({[0] = ARR({[0] = "갑판", "pier", ("cloth,scrap")}, 3), ARR({[0] = "선상 식당", "store", "food,water", "tables", ("뷔페")}, 5), ARR({[0] = "객실 복도", "pier", ("cloth,food")}, 3), (ARR({[0] = "구명정 갑판", "pier", ("parts,cloth")}, 3))}, 4), up = ARR({[0] = ARR({[0] = "조타실", "office", "ammo,parts", ("routemap")}, 4), ARR({[0] = "전망 갑판", "roof", "water,food", ("telescope")}, 4), (ARR({[0] = "선원실", "home", "cloth,meds", ("bunk")}, 4))}, 3), down = ARR({[0] = ARR({[0] = "기관실", "boiler", "parts,scrap", ("generator")}, 4), ARR({[0] = "화물칸", "depot", "food,cloth", ("drums")}, 4), (ARR({[0] = "선창", "depot", "chem,scrap", ("wheels")}, 4))}, 3), exit = ARR({[0] = ARR({[0] = "현문 사다리", ("pier")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "선장의 금고방", ("office")}, 2)}, 1), boss = ARR({[0] = ARR({[0] = "뱃머리", ("pier")}, 2)}, 1)}, _K[13])}, _K[12]))
_M.D.SHAPES.pipes = OBJ({zone = "tunnel", p = ARR({[0] = ARR({[0] = 20, (-56), 150, (0)}, 4), ARR({[0] = 200, (-110), 130, (1)}, 4), (ARR({[0] = 360, (-56), 110, (0)}, 4))}, 3), c = ARR({[0] = ARR({[0] = 265, (-110), ("locker")}, 3), ARR({[0] = 90, (-56), ("a")}, 3), (ARR({[0] = 415, 0, ("a")}, 3))}, 3)}, _K[14])
_M.D.SHAPES.deck = OBJ({zone = "pier", p = ARR({[0] = ARR({[0] = 40, (-84), 170, (1)}, 4), ARR({[0] = 260, (-84), 170, (1)}, 4), (ARR({[0] = 170, (-168), 130, (2)}, 4))}, 3), c = ARR({[0] = ARR({[0] = 235, (-168), ("locker")}, 3), ARR({[0] = 120, (-84), ("a")}, 3), (ARR({[0] = 345, 0, ("a")}, 3))}, 3)}, _K[14])
_M.D.WAYTX.tunnel = "강 밑을 지나는 전선 통로. 물이 차올랐다 빠진다"
_M.D.WAYTX.pier = "밧줄이 풀린 유람선. 배가 기울면 모두 미끄러진다"
_M.D.BOUNTY.tunnel = "마지막 교대조"
_M.D.BOUNTY.pier = "표 없는 승객"
push(_M.D.ORDER_FEE, 10, 10)
_M.D.GRUBZ.tunnel = OBJ({mre = 4, coffee = 3, tuna = 3, choco = 2}, _K[15])
_M.D.GRUBZ.pier = OBJ({tuna = 4, ham = 3, rice = 3, coffee = 2, choco = 2}, _K[16])
_M.D.HABIT.tunnel = OBJ({name = "교대 사이렌", label = "사이렌 켜기", on = "교대 시간이다. 모두 사다리 앞에 섰다", say = ARR({[0] = "…교대", "…안전모", ("…하나 둘")}, 3)}, _K[17])
_M.D.HABIT.pier = OBJ({name = "출항 고동", label = "고동 울리기", on = "출항한다. 모두 난간에 줄을 섰다", say = ARR({[0] = "…표요", "…사진", ("…갈매기")}, 3)}, _K[17])
_M.D.NOTES.tunnel = ARR({[0] = "“물은 두 시간마다 찬다. 밸브를 칠 것. 재현.”", "“북쪽에서 불빛 세 번. 나도 세 번 켰다.”", ("“천장을 봐라. 바닥만 보던 사람이 먼저 없어졌다.”")}, 3)
_M.D.NOTES.pier = ARR({[0] = "“선장님은 아직도 손님을 센다. 정원 이백 명. 지금은 이백열둘.”", "“배가 기울 때 난간을 잡지 마라. 난간이 먼저 떨어진다.”", ("“구명정 하나가 없다. 누군가는 건너갔다는 뜻이다.”")}, 3)
_M.D.BOSSES.sump = OBJ({name = "배수반장", title = "물 빠지면 퇴근", hp = 78000, dmg = 58, rest = 0.95, spd = 80, xp = 640, h = 112, w = 58, moves = ARR({[0] = "swipe", "slam", "charge", ("leap")}, 4), look = "sump", sig = ARR({[0] = "sink", ("burst")}, 2), style = "물속에 숨었다가 발밑에서 솟는다. 밸브를 치면 숨을 물이 없다"}, _K[18])
_M.D.BOSSES.skipper = OBJ({name = "선장", title = "정원 초과입니다", hp = 66000, dmg = 80, rest = 1, spd = 82, xp = 380, h = 104, w = 50, moves = ARR({[0] = "swipe", "charge", "slam", ("anchor")}, 4), look = "skipper", sig = ARR({[0] = "turn", ("broadside")}, 2), style = "배를 기울이고 닻을 던진다. 항해사와 번갈아 친다"}, _K[18])
_M.D.BOSSES.navigator = OBJ({name = "항해사", title = "항로를 벗어났습니다", hp = 50000, dmg = 70, rest = 1, spd = 92, xp = 320, h = 94, w = 40, roam = "keeper", moves = ARR({[0] = "volley", "swipe", ("flare")}, 3), look = "navigator", sig = ARR({[0] = "star", ("fog")}, 2), style = "멀리서 신호탄을 쏜다. 혼자 남으면 거칠어진다"}, _K[19])
Object_assign(_M.D.BOSS_MOVES, OBJ({sink = OBJ({name = "잠수", say = "밑에서 보자.", wind = 0.7, rec = 1.7, cd = 11, dmg = 0.75, n = 2, v = 330, first = 1, next = 0.6, warn = 0.9, r = 56, stun = 2.4}, _K[20]), burst = OBJ({name = "관 터뜨리기", say = "물 들어온다!", wind = 0.9, rec = 1.1, cd = 13, dmg = 0.6, n = 5, gap = 105, step = 0.24, warn = 0.85, r = 40}, _K[21]), turn = OBJ({name = "급선회", say = "꽉 잡으세요.", wind = 0.7, rec = 0.4, cd = 12, dmg = 0, dur = 3.4}, _K[22]), broadside = OBJ({name = "일제 사격", say = "우현, 전부.", wind = 0.9, rec = 1.2, cd = 14, dmg = 0.6, n = 7, step = 0.2, warn = 0.9, r = 44}, _K[23]), star = OBJ({name = "신호탄 셋", say = "위치 표시.", wind = 0.6, rec = 0.9, cd = 10, dmg = 0.55, n = 3, step = 0.5, warn = 0.85, r = 40}, _K[23]), fog = OBJ({name = "연막", say = "앞이 안 보이지?", wind = 0.6, rec = 0.6, cd = 16, dmg = 0, dark = 3.2}, _K[24]), anchor = OBJ({own = 1, name = "닻 던지기", say = "닻 내려!", wind = 0.75, rec = 1, dmg = 0.7, min = 120, out = 0.75, far = 400}, _K[25]), flare = OBJ({own = 1, name = "조명탄", say = "저기다.", wind = 0.6, rec = 0.8, dmg = 0.55, n = 2, gap = 90, warn = 0.75, r = 36, min = 90}, _K[26])}, _K[27]))
Object_assign(_M.D.LORE, OBJ({drowned = "물 밑에 엎드려 발목을 기다린다. 잡히면 점프로 떨친다.", hanger = "천장 전선에 매달려 있다. 바닥의 그림자가 먼저 보인다.", sump = _M.D.BOSSES.sump.style, skipper = _M.D.BOSSES.skipper.style, navigator = _M.D.BOSSES.navigator.style}, _K[28]))
_M.D.BHAB.sump = ARR({[0] = "퇴근 사이렌", ("“벌써 시간이 됐나.”")}, 2)
_M.D.BHAB.skipper = ARR({[0] = "승선 종", ("“어서 오십시오, 손님.”")}, 2)
_M.D.BHAB.navigator = ARR({[0] = "승선 종", ("“출항 시각입니다.”")}, 2)
_M.D.NORTH = OBJ({head = "강 건너에서", call = "“여기 북쪽. 백서른한 명 살아 있다. 식량은 열흘 치. 다리는 끊겼고 배는 묶였다. 듣고 있으면 대답해라.”", hajun = "지우가 라디오 앞에서 먼저 일어났다. “아저씨, 배달할 데가 또 있는 거죠?” 백서른한 건. 주소는 강 건너.", soyul = "윤서 씨가 아기를 안고 말했다. “저 사람들도 구급차를 기다렸을 거예요.” 이번에는 내가 먼저 출발한다.", taesik = "끊은 다리는 순서를 안다. 어디를 먼저 무너뜨렸는지 내가 안다. 그러니 어디부터 놓아야 하는지도 안다.", ["end"] = "셋이 한 은신처에 모였다. 이제 둘이 함께 나가고, 싸우다 언제든 바꿀 수 있다."}, _K[29])
Object_assign(_M.D.STORY.hajun, OBJ({tunnel = "집수정 바닥에서 배달 상자 하나를 건졌다. 받는 곳은 북쪽 대피소 학교. 물에 젖었지만 테이프는 멀쩡하다. 이런 건 꼭 도착한다.", pier = "승객 명단 끝에 연필로 적힌 이름이 있었다. 건너간 사람 열둘. 구명정이 하나 비어 있던 까닭이다."}, _K[12]))
Object_assign(_M.D.STORY.soyul, OBJ({tunnel = "펌프 뒤에 구급함이 열려 있었다. 붕대는 없고 쪽지만 남았다. ‘아이부터 건넜음. 고맙다는 말은 북쪽에서.’", pier = "선장은 끝까지 인원을 셌다. 나도 그 버릇을 안다. 명단을 접어 넣었다. 이번에는 맞는 숫자로 끝내고 싶다."}, _K[12]))
Object_assign(_M.D.STORY.taesik, OBJ({tunnel = "강철 케이블은 내가 고른 규격이었다. 끊을 때 쓴 도면에 그대로 적혀 있다. 이번에는 거꾸로 읽으면 된다.", pier = "배 엔진을 뜯어내며 생각했다. 다리를 끊은 날에도 이 배는 불을 켜고 있었다. 누군가 건널 수 있게."}, _K[12]))
_M.D.RECORD = OBJ({n = 5, tunnel = "“기록 하나. 송신탑 신호는 이쪽에서 보낸 게 아니다. 강을 건너왔다. 북쪽도 우리를 의심하고 있을 거다. 재현.”", pier = "“기록 둘. 배에 탄 사람들은 물리지 않았다. 노래를 듣고 난 뒤에 달라졌다. 라디오를 끈 방만 멀쩡했다. 재현.”"}, _K[30])
_M.D.NORTHMAP = OBJ({tunnel = OBJ({x = 1.2, y = 0.55}, _K[31]), pier = OBJ({x = 2.8, y = (-0.35)}, _K[31]), flats = OBJ({x = 4.1, y = 0.6}, _K[31]), school = OBJ({x = 5.3, y = (-0.3)}, _K[31]), span = OBJ({x = 6.5, y = 0.35}, _K[31])}, _K[32])
_M.D.BRIDGE = ARR({[0] = OBJ({name = "밧줄", big = "강철 케이블", zone = "tunnel", cost = OBJ({scrap = 6, parts = 4}, _K[33]), gain = "강을 건너는 데 드는 25초가 사라진다"}, _K[34]), OBJ({name = "발판", big = "배 엔진", zone = "pier", cost = OBJ({scrap = 8, parts = 5, cloth = 4}, _K[35]), gain = "이웃 자리 +2"}, _K[34]), OBJ({name = "도르래", big = "승강기 도르래", zone = "flats", cost = OBJ({scrap = 9, parts = 6}, _K[33]), gain = "가방 +6"}, _K[34]), OBJ({name = "난간", big = "철골과 일손", zone = "school", cost = OBJ({scrap = 10, parts = 7, cloth = 4}, _K[35]), gain = "북쪽 상인이 날마다 건너온다"}, _K[34]), (OBJ({name = "완성", big = "이어 붙일 일손", zone = "school", cost = OBJ({scrap = 12, parts = 8, cloth = 5}, _K[35]), gain = "다리 한가운데로 갈 수 있다. 마지막 싸움이다"}, _K[34]))}, 5)
_M.D.TAG = OBJ({cd = 2.4, inv = 0.7, m = 1.7, r = 150, regen = 0.007, max = 0.7, rest = 2}, _K[36])
_M.D.CROSS = 25
_M.zi2 = function(id)
return findIndex(_M.D.ZONES, function(z)
return (z.id == id)
end)
end
_M.new0 = _M.E.newProfile
_M.E.newProfile = function(c)
local p
p = _M.new0(c)
p.bridge = 0
p.north = 0
p.mate = ""
p.rest = OBJ({}, nil)
p.rec = OBJ({}, nil)
do
return p
end
end
_M.E.northOpen = function(p)
return (not (not (T(p.ended) and T(p.north))))
end
_M.zone0 = _M.E.zone
_M.E.zone = function(p, i)
local z, T_, v
z = _M.D.ZONES[i]
if (not T(z.p2)) then
do
return _M.zone0(p, i)
end
end
T_ = _M.E.tough(p, 1)
v = (LT(7, i) and 1.24 or (LT(6, i) and 1.18 or 1))
do
return Object_assign(OBJ({}, nil), z, OBJ({hpK = (((z.hpK * v) * 1.08) * T_[0]), dmgK = ((((z.dmgK * v) * v) * 1.2) * T_[1]), bhp = ((1.08 * v) * T_[0]), bdmg = ((1.13 * v) * T_[1]), time = (z.time - (LT(0, p.bridge) and 0 or _M.D.CROSS))}, _K[37]))
end
end
_M.open0 = _M.E.zoneOpen
_M.E.zoneOpen = function(p, i)
local z
z = _M.D.ZONES[i]
if (not T(z.p2)) then
do
return _M.open0(p, i)
end
end
do
return ((not (not T(p.ended))) and ((z.id == "tunnel") or p.zones.tunnel.boss))
end
end
_M.slot0 = _M.E.slotOf
_M.E.slotOf = function(p, i)
local _t5
if T(_M.D.ZONES[i].p2) then
_t5 = i
else
_t5 = _M.slot0(p, i)
end
return _t5
end
_M.cap0 = _M.E.folkCap
_M.E.folkCap = function(p)
return (_M.cap0(p) + (LT(1, p.bridge) and 2 or 0))
end
_M.E.bridgeWhy = function(p)
local b
b = _M.D.BRIDGE[p.bridge]
if ((not T(b)) or T(b.lock)) then
do
return "end"
end
end
if (not T(p.zones[b.zone].boss)) then
do
return "big"
end
end
do
return (T(_M.E.canPay(p, b.cost)) and "" or "mat")
end
end
_M.E.bridgeUp = function(p)
if T(_M.E.bridgeWhy(p)) then
do
return false
end
end
_M.E.pay(p, _M.D.BRIDGE[p.bridge].cost)
p.bridge = p.bridge + 1
do
return true
end
end
_M.E.mateList = function(p)
return ((T(p.ended) and T(p.north)) and filter(Object_keys(_M.D.CHARS), function(c)
return (c ~= p.char)
end) or ARR({}, 0))
end
_M.E.mateRest = function(p, c)
return Mmax(0, (OR(p.rest[c], 0) - p.day))
end
_M.E.mateOf = function(p)
local _t6
if ((T(p.mate) and includes(_M.E.mateList(p), p.mate)) and (not T(_M.E.mateRest(p, p.mate)))) then
_t6 = p.mate
else
_t6 = ""
end
return _t6
end
_M.E.autoGrow = function(p, R)
local g, f0, fs
while true do
if not T(_M.E.jobPending(p)) then break end
do
local c
c = _M.E.jobChoices(p)
_M.E.chooseJob(p, c[I0((R() * LEN(c)))])
end
end
if T(_M.E.minorPend(p)) then
local m
m = Object_keys(_M.D.MINOR)
p.minor = m[I0((R() * LEN(m)))]
end
do
local _t7, _t8 = ITER(_M.E.twPend(p)), 0
while _t8 < _t7.n do
local q
q = _t7[_t8]
_t8 = _t8 + 1
do
local o
o = _M.E.twOpts(q.id, q.t)
_M.E.twSet(p, q.id, q.t, o[I0((R() * LEN(o)))])
end
end
end
g = 90
while true do
do
local _t10 = LT(0, p.pend)
if _t10 then
local _t9 = g
g = _t9 - 1
_t10 = (_t9 > 0)
end
if not _t10 then break end
end
do
local l, b, bs
l = _M.E.rollCards(p, R)
if (not TN(LEN(l))) then
p.pend = 0
do break end
end
b = l[0]
bs = (-1)
do
local _t11, _t12 = ITER(l), 0
while _t12 < _t11.n do
local q
q = _t11[_t12]
_t12 = _t12 + 1
do
local s
s = (T(q.evo) and 99 or (OR(p.cards[q.card], 0) + R()))
if LT(bs, s) then
bs = s
b = q
end
end
end
end
_M.E.pickCard(p, b)
end
end
f0 = (OBJ({gun = "aim", blade = "sword", blunt = "might"}, _K[38]))[_M.D.CHARS[p.char].spec]
fs = concat(ARR({[0] = f0}, 1), filter(Object_keys(_M.D.FIELDS), function(k)
return (k ~= f0)
end))
g = 60
while true do
do
local _t14 = LT(0, _M.E.treePts(p))
if _t14 then
local _t13 = g
g = _t13 - 1
_t14 = (_t13 > 0)
end
if not _t14 then break end
end
do
local ok
ok = false
do
local _t15, _t16 = ITER(fs), 0
while _t16 < _t15.n do
local f
f = _t15[_t16]
_t16 = _t16 + 1
do
do
local _t17, _t18 = ITER(_M.D.FIELDS[f].nodes), 0
while _t18 < _t17.n do
local n
n = _t17[_t18]
_t18 = _t18 + 1
do
if (((not T(ok)) and LT(OR(p.tree[n.id], 0), n.max)) and T(_M.E.treeUp(p, n.id))) then
ok = true
end
end
end
end
if T(ok) then
do break end
end
end
end
end
if (not T(ok)) then
do break end
end
end
end
end
_M.E.makeMate = function(p, c, src)
local q
q = nil
if ((T(src) and (src.char == c)) and LE((p.lv - 2), src.lv)) then
q = JSON_parse(JSON_stringify(src))
else
local R, worn, il, pl, rr, n, lk, best
R = _M.E.rng((((LEN(c) * 977) + (p.lv * 31)) + 5))
worn = filter(map(Object_values(p.eq), function(id)
return find(p.gear, function(g)
return (g.id == id)
end)
end), G_Boolean)
il = 0
pl = 0
rr = 0
do
local _t19, _t20 = ITER(worn), 0
while _t20 < _t19.n do
local g
g = _t19[_t20]
_t20 = _t20 + 1
do
il = (il + g.il)
pl = (pl + g.plus)
rr = (rr + g.rar)
end
end
end
n = Mmax(1, LEN(worn))
il = Mmax(1, Mround((il / n)))
pl = Mround((pl / n))
rr = _M.clamp(Mround((rr / n)), 1, 3)
q = _M.E.newProfile(c)
q.lv = p.lv
q.pend = (p.lv - 1)
q.tp = p.tp
do
local _t21 = Object_keys(q.wm)
for _t22 = 0, _t21.n - 1 do
local k = _t21[_t22]
do
q.wm[k] = p.wm[k]
end
end
end
lk = p.lv
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
_M.E.autoGrow(q, R)
end
i = i + 1
end
end
best = 0
do
local _t23 = Object_keys(p.sk)
for _t24 = 0, _t23.n - 1 do
local k = _t23[_t24]
do
best = Mmax(best, p.sk[k])
end
end
end
do
local _t25, _t26 = ITER(_M.E.skillsOf(q)), 0
while _t26 < _t25.n do
local k
k = _t25[_t26]
_t26 = _t26 + 1
do
q.sk[k] = best
end
end
end
q.lv = lk
_M.E.autoGrow(q, R)
do
local _t27 = Object_keys(_M.E.SLOTS)
for _t28 = 0, _t27.n - 1 do
local s = _t27[_t28]
do
local b, bs
b = nil
bs = (-1)
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
local g, v
g = _M.E.makeGear(q, R, s, nil, rr, il)
g.plus = pl
push(q.gear, g)
v = _M.E.power(_M.E.withGear(q, g))
if LT(bs, v) then
bs = v
b = g
end
end
i = i + 1
end
end
if T(b) then
q.eq[s] = b.id
end
end
end
end
end
do
local _t29, _t30 = ITER(ARR({[0] = "fac", "diff", "stats", "dex", "dexGot", "fed", "hungry", "dish", "sat", "hyd", "folk", "goals", "pocket", "items", ("mats")}, 15)), 0
while _t30 < _t29.n do
local k
k = _t29[_t30]
_t30 = _t30 + 1
do
q[k] = p[k]
end
end
end
do
return q
end
end
_M.calc0 = _M.P0.calc
_M.P0.calc = function(self)
local s
s = _M.calc0(self)
s.bag = Mfloor(s.bag)
do
return s
end
end
_M.arm = function(r)
r.st = r:calc()
r.wep = _M.E.gearOf(r.cp, "melee")
r.gun = _M.E.gearOf(r.cp, "gun")
end
Object_assign(_M.P0, OBJ({canTag = function(self)
local p
p = self.pl
do
return ((((((((not (not T(self.mate))) and (not T(self.bench.dead))) and (not LT(0, self.tagCd))) and (not LT(0, p.hold))) and (not T(p.exe))) and (not T(p.drag))) and (not T(self.grab))) and (not T(self.over)))
end
end, tag = function(self, down)
local p, b, out, was, th, near, air
if (((not T(self.mate)) or T(self.bench.dead)) or T(self.over)) then
do
return false
end
end
if ((not T(down)) and (not T(self:canTag()))) then
self:emit("deny", OBJ({k = "tag"}, _K[39]))
do
return false
end
end
p = self.pl
b = self.bench
out = OBJ({r = (T(down) and 0 or (p.hp / self.st.hp)), w = (p.wound / self.st.hp), cds = slice(p.cds), dead = (not (not T(down)))}, _K[40])
was = self.cp
if T(down) then
push(self.downs, was.char)
end
self.cp = self.mate
th = self.third
if ((T(th) and T(th.b)) and (not T(th.b.dead))) then
self.mate = th.cp
self.bench = th.b
th.cp = was
th.b = out
else
self.mate = was
self.bench = out
end
_M.arm(self)
p.wound = Mmin((self.st.hp * 0.5), (b.w * self.st.hp))
p.hp = _M.clamp((b.r * self.st.hp), 1, self:cap())
p.stam = self.st.stam
p.cds = b.cds
p.atkT = 0
p.atkLock = 0
p.pass = nil
p.dive = nil
p.lng = 0
p.use = 0
p.search = nil
p.flurry = nil
p.dash = nil
p.snipe = nil
p.hell = nil
p.salvo = nil
p.cast = 0
p.castKind = nil
p.combo = 0
p.comboT = 0
p.chg = 0
p.block = 0
p.guard = 0
p.aimed = false
p.still = 0
p.load = 0
p.sure = 0
p.bst = nil
p.heat = 0
p.spin = 0
p.rip = 0
p.turn = 0
p.step = nil
p.fk = nil
p.acc = 0
p.accT = 0
p.counter = 0
p.atkHit = nil
p.bul = 0
p.stealth = 0
p.hurt = 0
p.held = 0
p.daze = 0
p.dodgeT = 0
p.inv = Mmax(p.inv, (T(down) and 2 or _M.D.TAG.inv))
self.tagCd = _M.D.TAG.cd
self.log.tags = (OR(self.log.tags, 0) + 1)
near = sort(filter(self.foes, function(e)
local _t31 = self:canAim(e)
if T(_t31) then
_t31 = (not LT(0, e.hang))
end
local _t32 = _t31
if T(_t32) then
_t32 = LT(Mabs((e.x - p.x)), _M.D.TAG.r)
end
return _t32
end), function(a, q)
return (Mabs((a.x - p.x)) - Mabs((q.x - p.x)))
end)
if (TN(LEN(near)) and (not T(down))) then
p.dir = _M.sign((near[0].x - p.x))
end
air = find(near, function(e)
local _t33 = e.launch
if T(_t33) then
_t33 = (not T(e.ground))
end
return _t33
end)
if (T(air) and (not T(down))) then
p.y = Mmin(p.y, (air.y + 14))
p.vy = (-140)
p.ground = false
end
do
local _t34, _t35 = ITER(near), 0
while _t35 < _t34.n do
local e
e = _t34[_t35]
_t35 = _t35 + 1
do
if (T(down) or (((e.x - p.x) * p.dir) > (-30))) then
self:hitFoe(e, (self:wdmg() * (T(down) and 0.8 or _M.D.TAG.m)), OBJ({kx = (_M.sign((e.x - p.x)) * (T(down) and 320 or 90)), ky = ((T(e.launch) and (not T(e.ground))) and (-170) or (-60)), poise = (T(down) and 60 or 30), src = "echo", stun = (T(down) and 0.9 or 0.35)}, _K[41]))
end
end
end
end
self.stop = Mmax(self.stop, 0.05)
self:emit("tagIn", OBJ({c = self.cp.char, x = p.x, y = p.y, d = p.dir, down = (T(down) and 1 or 0), from = was.char}, _K[42]))
do
return true
end
end, wetK = function(self)
do
return ((self.rule.id == "flood") and LT(0.5, OR(self.rs.w, 0)))
end
end, wet = function(self, o)
do
local _t36 = self:wetK()
if T(_t36) then
_t36 = LT((((-self.rule.h) * self.rs.w) * 0.5), o.y)
end
return _t36
end
end, stepFlood = function(self, dt, say)
local r, s
r = self.rule
s = self.rs
if (s.w == nil) then
s.w = 0
s.cd = r.every
s.on = 0
end
do
local _t37, _t38 = ITER(self.props), 0
while _t38 < _t37.n do
local q
q = _t37[_t38]
_t38 = _t38 + 1
do
if (q.k == "valve") then
if LT(0, q.wob) then
q.wob = (q.wob - dt)
end
if LT(0, q.cd) then
q.cd = (q.cd - dt)
end
end
end
end
end
if LT(0, s.on) then
s.on = (s.on - dt)
s.w = Mmin(1, (s.w + (dt / r.rise)))
say("물이 찼다", Mceil(s.on), 1)
if LE(s.on, 0) then
s.on = 0
s.cd = r.every
self:emit("ebb")
end
else
s.w = Mmax(0, (s.w - (dt / r.rise)))
s.cd = (s.cd - dt)
if LE(s.cd, r.warn) then
if (not T(s.k)) then
s.k = 1
self:emit("floodWarn")
end
say("물이 차오른다", Mmax(1, Mceil(s.cd)), 1)
end
if LE(s.cd, 0) then
self:flood(r.dur)
end
end
if LT(0.5, s.w) then
do
local _t39, _t40 = ITER(self.foes), 0
while _t40 < _t39.n do
local e
e = _t39[_t40]
_t40 = _t40 + 1
do
if (LT(0, e.burn) and T(self:wet(e))) then
e.burn = 0
end
end
end
end
end
end, flood = function(self, t)
local s
s = self.rs
s.on = t
s.k = 0
s.cd = 0
self.log.rule = self.log.rule + 1
self:emit("flood")
end, drain = function(self, q)
local r, s, b
r = self.rule
s = self.rs
if LT(0, q.cd) then
q.wob = 0.2
do return end
end
q.wob = 0.35
q.cd = r.drain
s.on = 0
s.k = 0
s.cd = r.every
self.log.rule = self.log.rule + 1
self:emit("drain", OBJ({x = q.x, y = (-40)}, _K[31]))
b = self.boss
if ((T(b) and T(b.hide)) and (not T(b.dead))) then
b.hide = 0
b.mark = nil
b.atk = nil
b.ch = false
b.st = "chase"
b.stagger = _M.D.BOSS_MOVES.sink.stun
self.haz = filter(self.haz, function(h)
return (h.tk ~= "geyser")
end)
self:emit("break", OBJ({x = b.x, y = (b.y - b.h)}, _K[31]))
end
end, stepHeel = function(self, dt, say)
local r, s, p, to
r = self.rule
s = self.rs
p = self.pl
if (s.a == nil) then
s.a = 0
s.cd = r.every
s.on = 0
s.d = 0
end
do
local _t41
if LT(0, s.on) then
_t41 = s.d
else
_t41 = (LE(s.cd, r.warn) and (s.d * 0.25) or 0)
end
to = _t41
end
s.a = (s.a + ((to - s.a) * Mmin(1, (dt * 3.2))))
if LT(0, s.on) then
s.on = (s.on - dt)
say(("배가 기운다 " .. (LT(0, s.d) and "→" or "←")), Mceil(s.on), 1)
if ((T(p.ground) and (not LT(0, p.dodgeT))) and (not T(p.dash))) then
do
local _t43 = (p.x + (((s.d * r.push) * Mabs(s.a)) * dt))
local _t42
if T(self.gate) then
_t42 = (self.arena + 10)
else
_t42 = 14
end
p.x = _M.clamp(_t43, _t42, (self.len - 14))
end
end
do
local _t44, _t45 = ITER(self.foes), 0
while _t45 < _t44.n do
local e
e = _t44[_t45]
_t45 = _t45 + 1
do
if (((((not T(e.dead)) and T(e.ground)) and (not LT(0, e.hang))) and (not LT(0, e.charm))) and (T(e.aware) or (not T(e.boss)))) then
e.x = (e.x + (((s.d * (T(e.boss) and 40 or r.foe)) * Mabs(s.a)) * dt))
do
local _t48 = ((not T(e.boss)) and (e.slid ~= s.n))
if _t48 then
local _t47 = e.x
local _t46
if T(self.gate) then
_t46 = (self.arena + 24)
else
_t46 = 22
end
_t48 = (LT(_t47, _t46) or LT((self.len - 28), e.x))
end
if _t48 then
e.slid = s.n
e.stagger = Mmax(e.stagger, 0.8)
e.atk = nil
if (e.st == "wind") then
e.st = "chase"
end
self:emit("wobble", OBJ({x = e.x, y = (-40)}, _K[31]))
end
end
end
end
end
end
if LE(s.on, 0) then
s.on = 0
s.cd = r.every
end
else
s.cd = (s.cd - dt)
if LE(s.cd, r.warn) then
if (not T(s.k)) then
s.k = 1
s.d = (LT(self.R(), 0.5) and 1 or (-1))
self:emit("heelWarn", OBJ({d = s.d}, _K[43]))
end
say(("배가 삐걱댄다 " .. (LT(0, s.d) and "→" or "←")), 0, 1)
end
if LE(s.cd, 0) then
self:heel(s.d, r.dur)
end
end
end, heel = function(self, d, t)
local s
s = self.rs
s.d = d
s.on = t
s.k = 0
s.cd = 0
s.n = (OR(s.n, 0) + 1)
self.log.rule = self.log.rule + 1
self:emit("heel", OBJ({d = d}, _K[43]))
end, stepHang = function(self, e, dt)
local H, p, dx
H = _M.D.HANG
p = self.pl
dx = (p.x - e.x)
e.walkT = (e.walkT + (Mabs(e.vx) * dt))
if LT(0, e.flash) then
e.flash = (e.flash - dt)
end
if (LT(e.hang, 3) and (LT(e.hp, e.max) or LT(0, e.stagger))) then
e.hang = 3
e.free = 1
end
if (e.hang == 1) then
e.y = H.y
e.vy = 0
e.vx = 0
if ((T(self.room.hot) or LT(Mabs(dx), H.see)) or T(e.aware)) then
e.aware = true
e.hangT = (OR(e.hangT, 0) + dt)
e.dir = _M.sign(dx)
if (Mabs(dx) > 14) then
e.vx = (_M.sign(dx) * H.v)
e.x = (e.x + (e.vx * dt))
else
e.hangT = (e.hangT + (dt * 3))
end
if (((Mabs(dx) < 18) and LT(1, e.hangT)) or LT(H.wait, e.hangT)) then
e.hang = 2
e.t = H.warn
self:emit("hangWarn", OBJ({x = e.x, y = e.y, id = e.id}, _K[44]))
end
end
do return end
end
if (e.hang == 2) then
e.t = (e.t - dt)
e.vx = 0
if LT((H.warn * 0.55), e.t) then
e.x = (e.x + _M.clamp(dx, ((-60) * dt), (60 * dt)))
end
if LE(e.t, 0) then
e.hang = 3
end
do return end
end
e.y = (e.y + (H.fall * dt))
if ((((not T(e.did)) and (not T(e.free))) and LT(Mabs((p.x - e.x)), H.r)) and (Mabs(((p.y - 30) - (e.y - 20))) < 46)) then
e.did = true
self:hurt(self:bite(e), e.x, e.type)
if T(self.over) then
do return end
end
end
if LE(0, e.y) then
e.y = 0
e.vy = 0
e.hang = 0
e.ground = true
e.plat = nil
e.aware = true
e.did = false
e.st = "rec"
e.t = (T(e.free) and 1.2 or 0.8)
e.hitT = 0
e.atkCd = 0.9
self:emit("slam", OBJ({x = e.x, y = 0, r = 46, foe = 1}, _K[45]))
end
end, tags = function(self, k, e, l)
do
local _t49, _t50 = ITER(l), 0
while _t50 < _t49.n do
local x, t
local _t51 = _t49[_t50]
x = _t51[0]
t = _t51[1]
_t50 = _t50 + 1
do
if (LT((self.arena + 6), x) and LT(x, (self.len - 8))) then
push(self.haz, OBJ({k = "tag", tk = k.tk, x = x, t = t, t0 = t, r = k.r, dmg = (self:bite(e) * k.dmg), by = e, n = 0}, _K[46]))
end
end
end
end
end}, _K[47]))
do
_M.D.BOSS_MOVES.burst.tk = "geyser"
local _t52 = _M.D.BOSS_MOVES.burst.tk
_M.D.BOSS_MOVES.sink.tk = _t52
end
_M.D.BOSS_MOVES.broadside.tk = "shell"
do
_M.D.BOSS_MOVES.flare.tk = "flare"
local _t53 = _M.D.BOSS_MOVES.flare.tk
_M.D.BOSS_MOVES.star.tk = _t53
end
_M.place0 = _M.P0.placeRule
_M.P0.placeRule = function(self)
_M.place0(self)
if T(self.mate) then
self.bench = OBJ({r = 1, w = 0, cds = ARR({[0] = 0, 0, (0)}, 3), dead = false}, _K[40])
end
if T(self.third) then
self.third.b = OBJ({r = 1, w = 0, cds = ARR({[0] = 0, 0, (0)}, 3), dead = false}, _K[40])
end
if (self.rule.id == "flood") then
do
local _t54, _t55 = ITER(self:spread(4, function(a)
return a.need
end)), 0
while _t55 < _t54.n do
local q
q = _t54[_t55]
_t55 = _t55 + 1
do
self:into(q, function()
local _t57 = self.props
local _t56 = self.pid
self.pid = _t56 + 1
return push(_t57, OBJ({id = _t56, k = "valve", x = self:freeX(120, (self.len - 120)), y = 0, w = 40, h = 70, used = 0, cd = 0}, _K[48]))
end)
end
end
end
if (not T(self.mini)) then
self:into(find(self.rooms, function(q)
return (q.kind == "boss")
end), function()
do
local _t58, _t59 = ITER(ARR({[0] = 330, (760)}, 2)), 0
while _t59 < _t58.n do
local x
x = _t58[_t59]
_t59 = _t59 + 1
do
do
local _t61 = self.props
local _t60 = self.pid
self.pid = _t60 + 1
push(_t61, OBJ({id = _t60, k = "valve", x = x, y = 0, w = 40, h = 70, used = 0, cd = 0}, _K[48]))
end
end
end
end
end)
end
end
end
_M.rule0 = _M.P0.stepRule
_M.P0.stepRule = function(self, dt)
local id, ui, say
id = self.rule.id
if ((id ~= "flood") and (id ~= "heel")) then
_M.rule0(self, dt)
do return end
end
ui = nil
say = function(text, n, warn)
ui = OBJ({text = text, n = n, warn = warn}, _K[49])
end
if (id == "flood") then
self:stepFlood(dt, say)
else
self:stepHeel(dt, say)
end
self.ruleUi = ui
end
_M.prop0 = _M.P0.hitProp
_M.P0.hitProp = function(self, q, d)
if (q.k == "valve") then
self:drain(q)
else
_M.prop0(self, q, d)
end
end
_M.slow0 = _M.P0.slowK
_M.P0.slowK = function(self)
local p
p = self.pl
do
local _t64 = _M.slow0(self)
local _t63
if LT(0, p.held) then
_t63 = 0.12
else
local _t62
if (T(p.ground) and T(self:wet(p))) then
_t62 = self.rule.slow
else
_t62 = 1
end
_t63 = _t62
end
return (_t64 * _t63)
end
end
_M.step0 = _M.P0.step
_M.P0.step = function(self, inp)
local p
if ((((T(inp.tag) and (not T(self.over))) and (not T(self.evt))) and T(self.mate)) and (not T(self.dojo))) then
self:tag()
end
_M.step0(self, inp)
if ((T(self.over) or T(self.evt)) or LT(0, self.stop)) then
do return end
end
p = self.pl
if LT(0, self.tagCd) then
self.tagCd = (self.tagCd - _M.E.STEP)
end
if LT(0, p.held) then
p.held = (p.held - _M.E.STEP)
if ((not T(p.ground)) or LT(0, p.dodgeT)) then
p.held = 0
end
end
do
local _t68 = self.bench
local _t67 = self.third
if T(_t67) then
_t67 = self.third.b
end
local _t65, _t66 = ITER(ARR({[0] = _t68, (_t67)}, 2)), 0
while _t66 < _t65.n do
local b
b = _t65[_t66]
_t66 = _t66 + 1
do
if (T(b) and (not T(b.dead))) then
if LT(b.r, _M.D.TAG.max) then
b.r = (b.r + (_M.D.TAG.regen * _M.E.STEP))
end
do
local i
i = 0
while true do
if not LT(i, 3) then break end
do
if LT(0, b.cds[i]) then
b.cds[i] = (b.cds[i] - _M.E.STEP)
end
end
i = i + 1
end
end
end
end
end
end
end
_M.save0 = _M.P0.palSave
_M.P0.palSave = function(self)
if T(_M.save0(self)) then
do
return true
end
end
if ((T(self.mate) and (not T(self.bench.dead))) and (not T(self.over))) then
self:tag(true)
do
return true
end
end
do
return false
end
end
_M.hurt0 = _M.P0.hurt
_M.P0.hurt = function(self, dmg, x, src, o)
local p, h, c, r
p = self.pl
if ((src == "drowned") and LT(p.y, (-20))) then
do
return false
end
end
if (not LE(0, dmg)) then
dmg = 0
end
h = p.hp
c = self.cp
r = _M.hurt0(self, dmg, x, src, o)
if (((((src == "drowned") and (not T(self.over))) and (self.cp == c)) and LT(p.hp, (h - 0.5))) and T(p.ground)) then
p.held = 0.8
self:emit("snare", OBJ({x = p.x, y = p.y}, _K[31]))
end
do
return r
end
end
_M.aim0 = _M.P0.canAim
_M.P0.canAim = function(self, e)
do
return ((not T(e.hide)) and _M.aim0(self, e))
end
end
_M.hit0 = _M.P0.hitFoe
_M.P0.hitFoe = function(self, e, d, o)
if T(e.hide) then
do return end
end
if (not LE(0, d)) then
d = 0
end
do
return _M.hit0(self, e, d, o)
end
end
_M.raw0 = _M.P0.rawHit
_M.P0.rawHit = function(self, e, d)
if (not T(e.hide)) then
_M.raw0(self, e, d)
end
end
_M.apart0 = _M.P0.apart
_M.P0.apart = function(self, e, dt)
if (not T(e.hide)) then
_M.apart0(self, e, dt)
end
end
_M.foe0 = _M.P0.stepFoe
_M.P0.stepFoe = function(self, e, dt)
if ((e.type == "hanger") and (not T(e.dead))) then
if (e.hang == nil) then
e.hang = ((T(e.aware) or T(self.dojo)) and 0 or 1)
if T(e.hang) then
e.plat = nil
e.ground = false
e.st = "idle"
end
end
if (LT(0, e.hang) and (not LT(0, e.hold))) then
self:stepHang(e, dt)
do return end
end
if LT(0, e.hang) then
e.hold = (e.hold - dt)
do return end
end
end
if (((e.type == "drowned") and (not T(e.dead))) and T(self:wet(e))) then
local s
s = e.spd
e.spd = (s * 2.1)
_M.foe0(self, e, dt)
e.spd = s
do return end
end
_M.foe0(self, e, dt)
end
_M.spawn0 = _M.P0.spawn
_M.P0.spawn = function(self, type_, x, y, o)
local e
e = _M.spawn0(self, type_, x, y, o)
if (((type_ == "skipper") and T(o)) and T(o.boss)) then
local n
n = _M.spawn0(self, "navigator", (x + 120), y, o)
e.pair = n
n.pair = e
end
do
return e
end
end
_M.boss0 = _M.P0.stepBoss
_M.P0.stepBoss = function(self, e, dt)
local q
q = e.pair
if (T(q) and (not T(q.dead))) then
if ((not T(e.aware)) and T(q.aware)) then
e.aware = true
e.st = "chase"
e.atkCd = 2.4
end
if ((T(e.aware) and (e.st == "chase")) and ((q.st == "wind") or (q.st == "act"))) then
e.atkCd = Mmax(e.atkCd, 0.45)
do
local _t71 = e.sig
if not T(_t71) then
_t71 = ARR({}, 0)
end
local _t69, _t70 = ITER(_t71), 0
while _t70 < _t69.n do
local s
s = _t69[_t70]
_t70 = _t70 + 1
do
s.cd = Mmax(s.cd, 0.45)
end
end
end
end
end
_M.boss0(self, e, dt)
end
_M.down0 = _M.P0.bossDown
_M.P0.bossDown = function(self, e)
local q
q = e.pair
if ((not T(q)) or T(q.dead)) then
_M.down0(self, e)
do return end
end
q.pair = nil
e.pair = nil
self.boss = q
q.mad = 1
q.spd = (q.spd * 1.25)
q.phase = 2
q.atk = nil
q.ch = false
q.tp = nil
q.st = "rage"
q.t = 1.3
q.stagger = 0
self.haz = ARR({}, 0)
self.stop = 0.2
self.slow = 0.6
do
local _t72, _t73 = ITER(self.shots), 0
while _t73 < _t72.n do
local s
s = _t72[_t73]
_t73 = _t73 + 1
do
if (not T(s.own)) then
s.life = 0
end
end
end
end
self.pl.inv = Mmax(self.pl.inv, 1.2)
self:heal((self.st.hp * 0.12))
self:emit("rage", OBJ({x = q.x, y = (q.y - q.h)}, _K[31]))
self:emit("pairDown", OBJ({name = e.b.name, left = q.b.name, id = q.type}, _K[50]))
end
_M.wind0 = _M.P0.ownWind
_M.P0.ownWind = function(self, e, m)
_M.wind0(self, e, m)
end
_M.act0 = _M.P0.ownAct
_M.P0.ownAct = function(self, e, m, dx)
local k
k = _M.D.BOSS_MOVES[m]
if (m == "anchor") then
push(self.haz, OBJ({k = "cleave", tk = "anchor", x0 = (e.x + (e.dir * 30)), x = (e.x + (e.dir * 30)), d = e.dir, far = Mmin(k.far, Mmax(200, (Mabs(dx) + 90))), t = 0, dur = ((k.out * 2) + 0.15), dmg = (self:bite(e) * k.dmg), by = e}, _K[51]))
e.t = ((k.out * 2) + 0.2)
else
if (m == "flare") then
local l, n, x
l = ARR({}, 0)
n = (k.n + ((e.phase == 2) and 1 or 0))
x = self.pl.x
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
push(l, ARR({[0] = (x + (T(i) and ((TN(MOD(i, 2)) and 1 or (-1)) * k.gap) or 0)), ((k.warn + (i * 0.16)))}, 2))
end
i = i + 1
end
end
self:tags(k, e, l)
e.t = 0.35
else
_M.act0(self, e, m, dx)
end
end
end
_M.actS0 = _M.P0.actSig
_M.P0.actSig = function(self, e)
local m, k, p
m = e.atk
k = _M.D.BOSS_MOVES[m]
p = self.pl
_M.actS0(self, e)
if (m == "sink") then
e.hide = 1
e.n = 0
e.mark = nil
e.t = k.first
self:emit("plunge", OBJ({x = e.x, y = 0}, _K[31]))
if ((self.rule.id == "flood") and (not LT(0, self.rs.on))) then
self:flood(6)
end
else
if (m == "burst") then
local l, s
l = ARR({}, 0)
s = (LT(self.R(), 0.5) and 1 or (-1))
do
local i
i = 0
while true do
if not LT(i, k.n) then break end
do
push(l, ARR({[0] = (p.x + ((s * (i - 2)) * k.gap)), ((k.warn + (i * k.step)))}, 2))
end
i = i + 1
end
end
self:tags(k, e, l)
if (self.rule.id == "flood") then
self:flood(7)
end
self:sigDone(e, k.rec)
else
if (m == "turn") then
if (self.rule.id == "heel") then
self:heel(_M.sign((e.x - p.x)), k.dur)
end
self:sigDone(e, k.rec)
else
if (m == "broadside") then
local s, w_, l
s = (LT(self.R(), 0.5) and 1 or (-1))
w_ = ((self.len - self.arena) / k.n)
l = ARR({}, 0)
do
local i
i = 0
while true do
if not LT(i, k.n) then break end
do
do
local _t74
if LT(0, s) then
_t74 = (self.arena + (w_ * (i + 0.5)))
else
_t74 = (self.len - (w_ * (i + 0.5)))
end
push(l, ARR({[0] = _t74, ((k.warn + (i * k.step)))}, 2))
end
end
i = i + 1
end
end
self:tags(k, e, l)
self:sigDone(e, (k.rec + 0.6))
else
if (m == "star") then
e.t = 0
e.n = 0
else
if (m == "fog") then
self.blind = k.dark
self:emit("lightsOff")
self:sigDone(e, k.rec)
end
end
end
end
end
end
end
_M.doS0 = _M.P0.doSig
_M.P0.doSig = function(self, e, dt)
local m, k, p
m = e.atk
k = _M.D.BOSS_MOVES[m]
p = self.pl
if (m == "sink") then
e.vx = 0
e.t = (e.t - dt)
if (not T(e.mark)) then
e.x = _M.clamp((e.x + _M.clamp((p.x - e.x), ((-k.v) * dt), (k.v * dt))), (self.arena + 30), (self.len - 30))
if LE(e.t, 0) then
e.mark = OBJ({x = e.x}, _K[52])
e.t = k.warn
self:tags(k, e, ARR({[0] = ARR({[0] = e.x, (k.warn)}, 2)}, 1))
self:emit("tele", OBJ({m = m, id = e.id, chain = 1}, _K[53]))
end
else
if LE(e.t, 0) then
e.mark = nil
e.n = e.n + 1
if LT(e.n, (k.n + ((e.phase == 2) and 1 or 0))) then
e.t = k.next
else
e.hide = 0
e.vy = (-420)
e.ground = false
self:sigDone(e, k.rec)
end
end
end
do return end
end
if (m == "star") then
e.t = (e.t - dt)
if LE(e.t, 0) then
if LT(e.n, (k.n + ((e.phase == 2) and 1 or 0))) then
e.n = e.n + 1
e.t = k.step
self:tags(k, e, ARR({[0] = ARR({[0] = p.x, (k.warn)}, 2)}, 1))
self:emit("spit", OBJ({x = e.x, y = (e.y - 70)}, _K[31]))
else
self:sigDone(e, k.rec)
end
end
do return end
end
_M.doS0(self, e, dt)
end
_M.fin0 = _M.P0.finish
_M.P0.finish = function(self, how)
local r, me
if T(self.over) then
do return end
end
_M.fin0(self, how)
r = self.over
me = self.p
if (not T(r)) then
do return end
end
r.lv = me.lv
r.downs = slice(self.downs)
do
local _t75, _t76 = ITER(self.downs), 0
while _t76 < _t75.n do
local c
c = _t75[_t76]
_t76 = _t76 + 1
do
if (c ~= me.char) then
me.rest[c] = (me.day + _M.D.TAG.rest)
end
end
end
end
end
_M.D.ENEMIES.carrier = OBJ({name = "짊어진 자", hp = 84, dmg = 17, spd = 46, range = 44, wind = 0.7, rec = 0.85, xp = 28, poise = 32, h = 76, w = 34}, _K[2])
_M.D.ENEMIES.caller = OBJ({name = "부르는 자", hp = 44, dmg = 9, spd = 62, range = 36, wind = 0.6, rec = 0.7, xp = 28, poise = 8, h = 64, w = 22}, _K[2])
_M.D.CALL = OBJ({every = 5.5, wind = 1, r = 380, rush = 3, heal = 0.12, away = 170}, _K[54])
push(_M.D.ZONES, OBJ({id = "flats", p2 = 1, name = "고층 아파트", lv = 17, chunks = 9, boss = "janitor", time = 135, hpK = 2, dmgK = 9, foes = OBJ({carrier = 3, hanger = 2, walker = 3, runner = 3, caller = 2}, _K[55]), dens = 1.45, loot = OBJ({cloth = 5, food = 4, parts = 4, water = 3, meds = 3}, _K[56]), theme = "flats", rule = OBJ({id = "pots", name = "떨어지는 화분", tip = "위층에서 물건이 떨어진다. 그림자 밑으로 적을 끌어들인다", every = 9, warn = 1.5, n = 3, r = 46, pl = 0.14, foe = 0.5, elite = 0.25, bossPct = 0.02}, _K[57]), part = nil, big = "승강기 도르래"}, _K[7]), OBJ({id = "school", p2 = 1, name = "대피소 학교", lv = 21, chunks = 9, boss = "lunch", time = 135, hpK = 2.1, dmgK = 9.6, foes = OBJ({caller = 3, carrier = 2, runner = 4, screamer = 1, bloater = 2, drowned = 0, riot = 2}, _K[58]), dens = 1.55, loot = OBJ({food = 5, meds = 4, parts = 4, chem = 3, ammo = 4}, _K[59]), theme = "school", rule = OBJ({id = "guard", name = "숨은 교실", tip = "문 뒤에 사람이 있다. 감염자가 문을 부수기 전에 막는다", n = 3, hp = 4, heal = 0.12}, _K[60]), part = nil, big = "철골과 일손"}, _K[7]))
Object_assign(_M.D.PALETTE, OBJ({flats = OBJ({c = ARR({[0] = "box", "locker", "trash", ("box")}, 4), p = ARR({[0] = "balcony", "scaffold", "balcony", ("crate")}, 4)}, _K[11]), school = OBJ({c = ARR({[0] = "locker", "locker", "box", ("medkit")}, 4), p = ARR({[0] = "desk", "crate", "balcony", ("desk")}, 4)}, _K[11])}, _K[61]))
Object_assign(_M.D.ROOMS, OBJ({flats = OBJ({start = ARR({[0] = ARR({[0] = "1층 현관", ("flats")}, 2)}, 1), main = ARR({[0] = ARR({[0] = "복도식 복도", "flats", ("cloth,scrap")}, 3), ARR({[0] = "우편함 앞", "flats", ("scrap,food")}, 3), ARR({[0] = "경비실", "office", "ammo,parts", ("monitors")}, 4), (ARR({[0] = "무너진 층", "flats", ("scrap,parts")}, 3))}, 4), up = ARR({[0] = ARR({[0] = "1204호", "home", "food,cloth", ("hanger")}, 4), ARR({[0] = "윗집", "home", "cloth,water", ("guitar")}, 4), ARR({[0] = "베란다 길", "flats", ("water,food")}, 3), (ARR({[0] = "1402호", "home", "meds,food", ("cans")}, 4))}, 4), down = ARR({[0] = ARR({[0] = "지하 주차장", "depot", "parts,scrap", ("wheels")}, 4)}, 1), exit = ARR({[0] = ARR({[0] = "승강기 앞", ("flats")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "벽 속 신혼집", ("home")}, 2)}, 1), boss = ARR({[0] = ARR({[0] = "꼭대기 층 복도", ("flats")}, 2)}, 1)}, _K[13]), school = OBJ({start = ARR({[0] = ARR({[0] = "교문", "school", "", 0, ("북부초등학교")}, 5)}, 1), main = ARR({[0] = ARR({[0] = "1층 복도", "school", ("cloth,food")}, 3), ARR({[0] = "과학실", "office", "chem,meds", ("skeleton")}, 4), ARR({[0] = "급식 줄", "school", ("food,water")}, 3), (ARR({[0] = "체육관", "school", ("cloth,meds")}, 3))}, 4), up = ARR({[0] = ARR({[0] = "교무실", "office", "ammo,parts", ("monitors")}, 4), ARR({[0] = "방송실", "office", "parts,ammo", ("onair")}, 4), (ARR({[0] = "옥상 텃밭", "roof", "food,water", ("jars")}, 4))}, 3), down = ARR({[0] = ARR({[0] = "체육 창고", "depot", "scrap,cloth", ("drums")}, 4), ARR({[0] = "보일러실", "boiler", "chem,scrap", ("furnace")}, 4), (ARR({[0] = "식자재 창고", "depot", "food,water", ("meat")}, 4))}, 3), exit = ARR({[0] = ARR({[0] = "후문", ("school")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "아이들의 비밀 기지", ("home")}, 2)}, 1), boss = ARR({[0] = ARR({[0] = "급식실", ("school")}, 2)}, 1)}, _K[13])}, _K[61]))
_M.D.SHAPES.veranda = OBJ({zone = "flats", p = ARR({[0] = ARR({[0] = 20, (-78), 130, (0)}, 4), ARR({[0] = 180, (-150), 130, (0)}, 4), (ARR({[0] = 340, (-78), 120, (0)}, 4))}, 3), c = ARR({[0] = ARR({[0] = 245, (-150), ("locker")}, 3), ARR({[0] = 85, (-78), ("a")}, 3), (ARR({[0] = 400, 0, ("a")}, 3))}, 3)}, _K[14])
_M.D.SHAPES.desks = OBJ({zone = "school", p = ARR({[0] = ARR({[0] = 30, (-48), 120, (0)}, 4), ARR({[0] = 190, (-48), 120, (0)}, 4), ARR({[0] = 350, (-48), 110, (0)}, 4), (ARR({[0] = 190, (-140), 130, (2)}, 4))}, 4), c = ARR({[0] = ARR({[0] = 255, (-140), ("locker")}, 3), ARR({[0] = 90, (-48), ("a")}, 3), (ARR({[0] = 405, 0, ("a")}, 3))}, 3)}, _K[14])
_M.D.WAYTX.flats = "층을 하나씩 올라간다. 위에서 살림이 떨어진다"
_M.D.WAYTX.school = "백서른한 명이 숨은 곳. 교실 문을 지킨다"
_M.D.BOUNTY.flats = "층간소음"
_M.D.BOUNTY.school = "전학생"
push(_M.D.ORDER_FEE, 10, 12)
_M.D.GRUBZ.flats = OBJ({rice = 4, kimchi = 4, egg = 3, ramen = 3}, _K[62])
_M.D.GRUBZ.school = OBJ({milk = 5, rice = 3, ham = 2, choco = 3}, _K[63])
_M.D.HABIT.flats = OBJ({name = "택배 초인종", label = "초인종 누르기", on = "택배다. 모두 문 앞에 섰다", say = ARR({[0] = "…택배요", "…경비실에", ("…누구세요")}, 3)}, _K[17])
_M.D.HABIT.school = OBJ({name = "점심 종", label = "종 치기", on = "점심시간이다. 모두 줄을 섰다", say = ARR({[0] = "…줄 서", "…몇 반", ("…우유")}, 3)}, _K[17])
_M.D.NOTES.flats = ARR({[0] = "“관리사무소입니다. 문을 열지 마십시오. 저도 열지 않겠습니다.”", "“윗집이 쿵쿵거려서 고맙다. 아직 살아 있다는 뜻이니까.”", ("“14층에서 노래가 들린 날, 13층부터 조용해졌다.”")}, 3)
_M.D.NOTES.school = ARR({[0] = "“3학년 2반 전원 출석. 선생님이 매일 센다.”", "“급식은 하루 한 번. 아이들 먼저, 어른은 물.”", ("“밖에서 엄마 목소리가 나도 열지 말 것. 엄마는 암호를 안다.”")}, 3)
_M.D.BOSSES.janitor = OBJ({name = "관리소장", title = "관리사무소에서 알립니다", hp = 116000, dmg = 94, rest = 1, spd = 84, xp = 700, h = 104, w = 50, moves = ARR({[0] = "swipe", "slam", "mop", ("leap")}, 4), look = "janitor", sig = ARR({[0] = "notice", ("keys")}, 2), style = "방송으로 피할 쪽을 알려 준다. 반대쪽이 무너진다"}, _K[18])
_M.D.BOSSES.lunch = OBJ({name = "급식 당번", title = "남기면 안 돼요", hp = 150000, dmg = 110, rest = 0.95, spd = 88, xp = 820, h = 112, w = 60, roam = "trail", moves = ARR({[0] = "swipe", "slam", "charge", ("volley")}, 4), look = "lunch", sig = ARR({[0] = "pour", ("serve")}, 2), style = "지나간 자리에 불이 남는다. 종을 치면 먹이가 될 감염자부터 잡는다"}, _K[19])
Object_assign(_M.D.BOSS_MOVES, OBJ({notice = OBJ({name = "안내 방송", say = "이쪽 라인, 철거합니다.", wind = 0.7, rec = 1.3, cd = 12, dmg = 0.75, warn = 1.25, step = 1.15, lanes = 6}, _K[64]), keys = OBJ({name = "열쇠 꾸러미", say = "몇 호였더라.", wind = 0.6, rec = 1, cd = 11, dmg = 0.55, n = 5, warn = 0.85, step = 0.2, r = 38, tk = "key"}, _K[65]), mop = OBJ({own = 1, name = "물걸레", say = "바닥 미끄럽습니다.", wind = 0.65, rec = 0.9, v = 400, dmg = 0.55, min = 60}, _K[66]), pour = OBJ({name = "국 엎지르기", say = "뜨거워요, 비켜요.", wind = 0.8, rec = 1.3, cd = 11, dmg = 0.65, n = 4, gap = 98, warn = 0.75, step = 0.22, r = 40, tk = "soup", burn = 2.6}, _K[67]), serve = OBJ({name = "배식 종", say = "줄 서세요.", wind = 0.8, rec = 0.8, cd = 17, dmg = 0, n = 3, t = 8, heal = 0.03}, _K[68])}, _K[69]))
Object_assign(_M.D.LORE, OBJ({carrier = "등에 업은 사람을 끝까지 내려놓지 않았다. 쓰러지면 업힌 쪽이 뛰어내린다.", caller = "아는 사람 목소리로 부른다. 듣고 달려오는 것은 감염자다. 먼저 끊어야 한다.", janitor = _M.D.BOSSES.janitor.style, lunch = _M.D.BOSSES.lunch.style}, _K[70]))
_M.D.BHAB.janitor = ARR({[0] = "민원 전화", ("“네, 관리사무소입니다.”")}, 2)
_M.D.BHAB.lunch = ARR({[0] = "빈 식판", ("“더 줄까?”")}, 2)
Object_assign(_M.D.STORY.hajun, OBJ({flats = "1204호 문 앞에 내가 두고 간 상자가 그대로 있었다. ‘문 앞에 두고 가세요.’ 안쪽에서 누가 세 번 두드렸다. 이번에는 직접 건넸다.", school = "젖은 상자의 받는 사람은 3학년 2반이었다. 안에는 색연필 서른 자루. 아이들이 내 얼굴을 그려 줬다. 모자가 좀 컸다."}, _K[61]))
Object_assign(_M.D.STORY.soyul, OBJ({flats = "14층 신고는 내가 받은 마지막 전화였다. 그날은 7분이 모자랐다. 오늘은 계단으로 6분. 문을 연 사람이 말했다. “늦지 않았어요.”", school = "보건실에 환자 스물셋. 약은 반이 모자랐다. 밤을 새우고 나니 스물셋 그대로였다. 숫자가 맞는 밤은 처음이었다."}, _K[61]))
Object_assign(_M.D.STORY.taesik, OBJ({flats = "이 동은 내가 철근을 넣었다. 그래서 어느 벽이 버티는지 안다. 버틴 벽 뒤에 여덟 식구가 있었다.", school = "일손 서른이 줄을 섰다. 망치를 쥐어 본 사람은 둘. 못 하나 박는 법부터 가르쳤다. 다리는 그렇게 놓는 거다."}, _K[61]))
_M.D.RECORD.flats = "“기록 셋. 노래는 사람을 잠재우려고 만든 신호였다. 잠 못 드는 도시를 위해서. 강 건너 연구동에서. 재현.”"
_M.D.RECORD.school = "“기록 넷. 신호를 끄는 열쇠는 다리 한가운데 중계소에 있다. 나는 그리로 간다. 첫 번째 환자도 거기 있다. 재현.”"
_M.D.SHOP = ARR({[0] = OBJ({id = "gear", name = "걸작 장비 하나", cost = OBJ({scrap = 24, parts = 12}, _K[33])}, _K[71]), OBJ({id = "reroll", name = "다시 뽑기 3번", cost = OBJ({food = 4, water = 4}, _K[72])}, _K[71]), OBJ({id = "ammo", name = "탄약 24발", cost = OBJ({scrap = 10, chem = 2}, _K[73])}, _K[71]), OBJ({id = "aid", name = "붕대 4개", cost = OBJ({food = 3, cloth = 2}, _K[74])}, _K[71]), OBJ({id = "fire", name = "화염병 4개", cost = OBJ({water = 4, scrap = 4}, _K[75])}, _K[71]), OBJ({id = "legend", name = "전설 장비 하나", cost = OBJ({scrap = 60, parts = 40}, _K[33])}, _K[71]), (OBJ({id = "tp", name = "성장 점수 1점", cost = OBJ({parts = 26, meds = 8}, _K[76])}, _K[71]))}, 7)
_M.E.shopOf = function(p)
local R, l, o
if LT(p.bridge, 4) then
do
return ARR({}, 0)
end
end
if ((not T(p.shop)) or (p.shop.d ~= p.day)) then
p.shop = OBJ({d = p.day, got = OBJ({}, nil)}, _K[77])
end
R = _M.E.rng(((p.day * 7717) + 3))
l = slice(_M.D.SHOP)
o = ARR({}, 0)
if TN(MOD(p.day, 4)) then
splice(l, 5, 2)
end
while true do
if not (LEN(o) < 3) then break end
do
push(o, splice(l, I0((R() * LEN(l))), 1)[0])
end
end
do
return o
end
end
_M.E.shopBuy = function(p, id, R)
local q, out
q = find(_M.E.shopOf(p), function(x)
return (x.id == id)
end)
if (((not T(q)) or T(p.shop.got[id])) or (not T(_M.E.canPay(p, q.cost)))) then
do
return nil
end
end
_M.E.pay(p, q.cost)
p.shop.got[id] = 1
out = OBJ({g = nil}, _K[78])
if ((id == "gear") or (id == "legend")) then
do
local _t79 = p
local _t77 = R
if not T(_t77) then
_t77 = Mrandom
end
local _t80 = _t77
local _t78 = R
if not T(_t78) then
_t78 = Mrandom
end
out.g = _M.E.makeGear(_t79, _t80, _M.E.rollSlot(_t78), nil, ((id == "gear") and 3 or 4), (_M.E.lootLv(p) + 1))
end
push(p.gear, out.g)
_M.E.dexGear(p, out.g)
else
if (id == "reroll") then
p.rerolls = (p.rerolls + 3)
else
if (id == "ammo") then
p.mats.ammo = (p.mats.ammo + 24)
else
if (id == "aid") then
p.items.bandage = (p.items.bandage + 4)
else
if (id == "fire") then
p.items.molotov = (p.items.molotov + 4)
else
p.tp = (p.tp + 1)
end
end
end
end
end
do
return out
end
end
_M.new1 = _M.E.newProfile
_M.E.newProfile = function(c)
local p
p = _M.new1(c)
p.second = ""
p.shop = nil
do
return p
end
end
_M.E.isSecond = function(p, id)
local o
o = ((id == "pier") and "flats" or ((id == "flats") and "pier" or ""))
do
local _t83 = (not (not T(o)))
if _t83 then
local _t82 = (p.second == id)
if not _t82 then
local _t81 = ((not T(p.second)) and p.zones[o].boss)
if T(_t81) then
_t81 = (not T(p.zones[id].boss))
end
_t82 = _t81
end
_t83 = _t82
end
return _t83
end
end
_M.zone1 = _M.E.zone
_M.E.zone = function(p, i)
local z
z = _M.zone1(p, i)
if ((not T(z.p2)) or (not T(_M.E.isSecond(p, z.id)))) then
do
return z
end
end
z.lv = (z.lv + 2)
z.hpK = (z.hpK * 1.06)
z.dmgK = (z.dmgK * 1.05)
z.bhp = (z.bhp * 1.12)
z.bdmg = (z.bdmg * 1.05)
do
return z
end
end
_M.open1 = _M.E.zoneOpen
_M.E.zoneOpen = function(p, i)
local id
id = _M.D.ZONES[i].id
if (id == "flats") then
do
return ((not (not T(p.ended))) and p.zones.tunnel.boss)
end
end
if (id == "school") then
do
local _t84 = ((not (not T(p.ended))) and p.zones.pier.boss)
if T(_t84) then
_t84 = p.zones.flats.boss
end
return _t84
end
end
do
return _M.open1(p, i)
end
end
_M.down1 = _M.P0.bossDown
_M.P0.bossDown = function(self, e)
local id, p
id = self.z.id
p = self.p
if ((((not T(self.deep)) and (not (T(e.pair) and (not T(e.pair.dead))))) and (not T(p.zones[id].boss))) and T(_M.E.isSecond(p, id))) then
p.second = id
end
_M.down1(self, e)
end
_M.calc1 = _M.P0.calc
_M.P0.calc = function(self)
local s
s = _M.calc1(self)
if LT(2, self.p.bridge) then
s.bag = (s.bag + 6)
end
do
return s
end
end
_M.lay0 = _M.P0.layout
_M.P0.layout = function(self)
local R, rooms, links, add_, link, f, s, a, b, c, d, e, g, h, x, k, w_, N, used
if ((self.z.id ~= "flats") or T(self.mini)) then
_M.lay0(self)
do return end
end
R = self.R
rooms = ARR({}, 0)
links = ARR({}, 0)
add_ = function(c, r, kind)
local q
q = OBJ({id = LEN(rooms), c = c, r = r, kind = kind, visited = false, cleared = false, hot = false, t = 0, from = nil, waves = 0}, _K[79])
push(rooms, q)
do
return q
end
end
link = function(a, b, hid)
return push(links, OBJ({a = a.id, b = b.id, hid = (not (not T(hid)))}, _K[80]))
end
f = LT(R(), 0.5)
s = add_(0, 0, "start")
a = add_(1, 0, "fight")
b = add_(1, (-1), "ambush")
c = add_(0, (-1), (f and "store" or "fight"))
d = add_(2, (-1), (f and "fight" or "store"))
e = add_(0, (-2), (f and "elite" or "fight"))
g = add_(1, (-2), "fight")
h = add_(2, (-2), (f and "store" or "elite"))
x = add_(1, (-3), "exit")
k = add_(2, (-3), "boss")
w_ = add_(0, (-3), "secret")
link(s, a)
link(a, b)
link(b, c)
link(b, d)
link(c, e)
link(d, h)
link(e, g)
link(g, h)
link(g, x)
link(x, k)
link(e, w_, true)
if LT(R(), 0.7) then
local q
q = add_(2, 0, "store")
link(a, q)
end
N = _M.D.ROOMS.flats
used = OBJ({}, nil)
do
local _t85, _t86 = ITER(rooms), 0
while _t86 < _t85.n do
local q
q = _t85[_t86]
_t86 = _t86 + 1
do
local key, l, v
do
local _t87
if T(N[q.kind]) then
_t87 = q.kind
else
_t87 = (LT(q.r, (-1)) and "up" or (((q.r == 0) and (q.kind == "store")) and "down" or "main"))
end
key = _t87
end
l = N[key]
if (used[key] == nil) then
used[key] = I0((R() * LEN(l)))
end
do
local _t88 = used[key]
used[key] = _t88 + 1
v = l[MOD(_t88, LEN(l))]
end
q.name = v[0]
q.look = v[1]
do
local _t89
if T(v[2]) then
_t89 = split(v[2], ",")
else
_t89 = nil
end
q.goods = _t89
end
q.art = OR(v[3], 0)
do
local _t90
if T(v[4]) then
_t90 = split(v[4], "|")
else
_t90 = nil
end
q.sign = _t90
end
if (q.kind == "secret") then
local ks
ks = Object_keys(_M.D.SECRETS)
q.sec = ks[I0((R() * LEN(ks)))]
q.art = _M.D.SECRETS[q.sec].art
end
end
end
end
self.rooms = rooms
self.links = links
end
_M.place1 = _M.P0.placeRule
_M.P0.placeRule = function(self)
_M.place1(self)
if (self.rule.id == "guard") then
do
local _t91, _t92 = ITER(self:spread(self.rule.n, function(a)
return ((a.kind == "fight") or (a.kind == "elite"))
end)), 0
while _t92 < _t91.n do
local q
q = _t91[_t92]
_t92 = _t92 + 1
do
self:into(q, function()
local _t94 = self.props
local _t93 = self.pid
self.pid = _t93 + 1
return push(_t94, OBJ({id = _t93, k = "class", x = self:freeX(150, (self.len - 150)), y = 0, w = 64, h = 104, used = 0, hp = self.rule.hp, max = self.rule.hp, st = 0}, _K[81]))
end)
end
end
end
end
end
_M.rule1 = _M.P0.stepRule
_M.P0.stepRule = function(self, dt)
local r, s
r = self.rule
s = self.rs
if ((r.id ~= "pots") and (r.id ~= "guard")) then
_M.rule1(self, dt)
do return end
end
self.ruleUi = nil
if (r.id == "pots") then
local l, near
if (s.cd == nil) then
s.cd = r.every
end
s.cd = (s.cd - dt)
if LT(0, s.cd) then
do return end
end
s.cd = (r.every * (0.85 + (self.R() * 0.3)))
l = ARR({[0] = self.pl.x}, 1)
near = filter(self.foes, function(e)
local _t95 = ((not T(e.dead)) and e.aware)
if T(_t95) then
_t95 = (not LT(0, e.hang))
end
return _t95
end)
if TN(LEN(near)) then
push(l, near[I0((self.R() * LEN(near)))].x)
end
while true do
if not LT(LEN(l), r.n) then break end
do
push(l, (self.pl.x + ((self.R() - 0.5) * 420)))
end
end
forEach(l, function(x, i)
local _t99 = self.haz
local _t98 = I0((self.R() * 3))
local _t97 = x
local _t96
if T(self.gate) then
_t96 = (self.arena + 20)
else
_t96 = 20
end
return push(_t99, OBJ({k = "pot", v = _t98, x = _M.clamp(_t97, _t96, (self.len - 20)), t = (r.warn + (i * 0.22)), t0 = (r.warn + (i * 0.22)), r = r.r}, _K[82]))
end)
self.log.rule = self.log.rule + 1
self:emit("potWarn")
else
local q
q = find(self.props, function(a)
return (a.k == "class")
end)
if (not T(q)) then
do return end
end
if LT(0, q.wob) then
q.wob = (q.wob - dt)
end
if ((q.st == 0) and T(self.room.hot)) then
q.st = 1
q.wv = 3
q.wt = 0.5
self:emit("classOn", OBJ({x = q.x, y = (-60)}, _K[31]))
end
if (((q.st == 1) and LT(0, q.wv)) and T(self.room.hot)) then
q.wt = (q.wt - dt)
if (LE(q.wt, 0) or LT(self:left(), 2)) then
local s
q.wv = q.wv - 1
q.wt = 4
s = (LT(q.x, self.pl.x) and 1 or (-1))
do
local i
i = 0
while true do
if not LT(i, 2) then break end
do
local e
e = self:spawn((LT(self.R(), 0.6) and "runner" or "walker"), _M.clamp((q.x - (s * (260 + (i * 46)))), 30, (self.len - 34)), 0, OBJ({aware = true}, _K[83]))
e.rm = 1
e.toDoor = 1
e.rush = (self.t + 6)
end
i = i + 1
end
end
end
end
if (q.st == 1) then
self.ruleUi = OBJ({text = ("교실 문 " .. S(q.hp) .. "/" .. S(q.max)), n = 0, warn = (LE(q.hp, (q.max * 0.4)) and 1 or 0)}, _K[49])
if (not T(self.room.hot)) then
q.st = 2
self.log.rule = self.log.rule + 1
self.log.saved = (OR(self.log.saved, 0) + 1)
self:heal((self.st.hp * r.heal), true)
self:dropMat(q.x, (-40), "food", 2, true)
self:dropMat(q.x, (-40), "meds", 2, true)
self:dropGear(q.x, (-50), 1, 1)
self:emit("classSafe", OBJ({x = q.x, y = (-60)}, _K[31]))
end
end
end
end
_M.prop1 = _M.P0.hitProp
_M.P0.hitProp = function(self, q, d)
if (q.k ~= "class") then
_M.prop1(self, q, d)
end
end
_M.hazN = _M.P0.haz2
_M.P0.haz2 = function(self, h, dt, sdt)
local r, p
if (h.k ~= "pot") then
do
return _M.hazN(self, h, dt, sdt)
end
end
h.t = (h.t - sdt)
if LT(0, h.t) then
do
return 1
end
end
h["end"] = 1
r = self.rule
p = self.pl
self:emit("potFall", OBJ({x = h.x, y = 0, v = h.v}, _K[84]))
if (LT(Mabs((p.x - h.x)), h.r) and (not LT(p.y, (-150)))) then
self:hurt((self.st.hp * r.pl), h.x, "cart", OBJ({min = 1}, _K[85]))
end
do
local _t100, _t101 = ITER(self.foes), 0
while _t101 < _t100.n do
local e
e = _t100[_t101]
_t101 = _t101 + 1
do
if ((((not T(e.dead)) and (not LT(0, e.charm))) and (not LT(0, e.hang))) and LT(Mabs((e.x - h.x)), (h.r + (e.w * 0.3)))) then
do
local _t105 = e
local _t104 = e.max
local _t103
if T(e.boss) then
_t103 = r.bossPct
else
local _t102
if T(e.elite) then
_t102 = r.elite
else
_t102 = r.foe
end
_t103 = _t102
end
self:rawHit(_t105, (_t104 * _t103))
end
if (not T(e.dead)) then
e.stagger = Mmax(e.stagger, (T(e.boss) and 0.5 or 1.1))
e.aware = true
if (not T(e.boss)) then
e.st = "chase"
end
end
end
end
end
end
do
return 1
end
end
_M.foe1 = _M.P0.stepFoe
_M.P0.stepFoe = function(self, e, dt)
if (((((((self.rule.id == "guard") and (not T(e.dead))) and (not T(e.boss))) and (not LT(0, e.charm))) and (not LT(0, e.hang))) and (T(e.toDoor) or TN(MOD(e.id, 3)))) and (e.type ~= "caller")) then
local q
q = find(self.props, function(a)
return ((a.k == "class") and (a.st == 1))
end)
if (((T(q) and T(e.aware)) and (Mabs((e.x - self.pl.x)) > 80)) and (not T(self.decoy))) then
self.decoy = OBJ({x = q.x, y = 0, t = 9}, _K[86])
_M.foe1(self, e, dt)
self.decoy = nil
if ((LT(0, e.hitT) and (not T(e.gnaw))) and (Mabs((e.x - q.x)) < 62)) then
e.gnaw = 1
q.hp = q.hp - 1
q.wob = 0.25
self:emit("classHit", OBJ({x = q.x, y = (-60), n = q.hp}, _K[87]))
if LE(q.hp, 0) then
q.st = 3
q.used = 1
self:emit("classLost", OBJ({x = q.x, y = (-60)}, _K[31]))
self:spawn("runner", q.x, 0, OBJ({aware = true}, _K[83])).rm = 1
self:spawn("runner", (q.x + 20), 0, OBJ({aware = true}, _K[83])).rm = 1
end
end
if (not LT(0, e.hitT)) then
e.gnaw = 0
end
do return end
end
end
if (((((((e.type == "caller") and (not T(e.dead))) and T(e.aware)) and (not LT(0, e.stagger))) and (not LT(0, e.charm))) and (not LT(0, e.hold))) and T(e.ground)) then
local C, dx
C = _M.D.CALL
dx = (self.pl.x - e.x)
e.call = (((e.call == nil) and 2 or e.call) - dt)
if LT(0, e.calling) then
e.calling = (e.calling - dt)
e.vx = 0
e.dir = _M.sign(dx)
if LT(0, e.flash) then
e.flash = (e.flash - dt)
end
if LT(0, e.poise) then
e.poise = Mmax(0, (e.poise - (14 * dt)))
end
if LE(e.calling, 0) then
e.call = C.every
self:emit("called", OBJ({x = e.x, y = (e.y - e.h)}, _K[31]))
self:noise(e.x, C.r)
do
local _t106, _t107 = ITER(self.foes), 0
while _t107 < _t106.n do
local f
f = _t106[_t107]
_t107 = _t107 + 1
do
if (((((f ~= e) and (not T(f.dead))) and (not T(f.boss))) and (not LT(0, f.hang))) and LT(Mabs((f.x - e.x)), C.r)) then
f.rush = (self.t + C.rush)
f.hp = Mmin(f.max, (f.hp + (f.max * C.heal)))
f.aware = true
if ((f.st == "idle") or (f.st == "lurk")) then
f.st = "chase"
end
end
end
end
end
end
do return end
end
if (((LE(e.call, 0) and (e.st == "chase")) and T(self:onView(e.x))) and some(self.foes, function(f)
return (((f ~= e) and (not T(f.dead))) and (not T(f.boss)))
end)) then
e.calling = C.wind
self:emit("callWind", OBJ({x = e.x, y = (e.y - e.h), id = e.id}, _K[44]))
do return end
end
if ((LT(Mabs(dx), C.away) and (e.st == "chase")) and some(self.foes, function(f)
return (((f ~= e) and (not T(f.dead))) and (not T(f.boss)))
end)) then
local wall
do
local _t108
if (dx > 0) then
_t108 = LT(e.x, 60)
else
_t108 = LT((self.len - 70), e.x)
end
wall = _t108
end
if (not T(wall)) then
_M.foe1(self, e, dt)
if (e.st == "chase") then
e.vx = (((-_M.sign(dx)) * e.spd) * 1.2)
end
do return end
end
end
else
if (((e.type == "caller") and LT(0, e.stagger)) and LT(0, e.calling)) then
e.calling = 0
e.call = _M.D.CALL.every
end
end
_M.foe1(self, e, dt)
end
_M.kill1 = _M.P0.kill
_M.P0.kill = function(self, e, o)
local was
was = e.dead
_M.kill1(self, e, o)
if ((((e.type == "carrier") and T(e.dead)) and (not T(was))) and (not T(e.solo))) then
local n
n = self:spawn("runner", (e.x - (e.dir * 6)), (Mmin(0, e.y) - 46), OBJ({aware = true}, _K[83]))
n.vy = (-330)
n.vx = ((-e.dir) * 130)
n.ground = false
n.rm = e.rm
n.inv0 = 1
n.atkCd = 0.7
self:emit("dropOff", OBJ({x = e.x, y = (e.y - 60)}, _K[31]))
end
if ((T(e.meal) and T(e.dead)) and (not T(was))) then
e.meal = nil
end
end
_M.roam1 = _M.P0.roam
_M.P0.roam = function(self, e, dx, dt)
if ((e.b.roam == "trail") and T(self.gate)) then
if (e.fx == nil) then
e.fx = e.x
end
if ((Mabs((e.x - e.fx)) > 62) and T(e.ground)) then
e.fx = e.x
push(self.clouds, OBJ({x = e.x, y = 0, r = 26, t = ((e.phase == 2) and 3.6 or 2.6), dmg = (self:bite(e) * 0.22), own = 0, fire = 1, color = "#ff8a3c", tick = 0.6, src = e.type}, _K[88]))
end
do
return 0
end
end
do
return _M.roam1(self, e, dx, dt)
end
end
_M.act2 = _M.P0.ownAct
_M.P0.ownAct = function(self, e, m, dx)
local k
k = _M.D.BOSS_MOVES[m]
if (m == "mop") then
local n
n = ((e.phase == 2) and 2 or 1)
do
local j
j = 0
while true do
if not LT(j, n) then break end
do
push(self.haz, OBJ({k = "scan", tk = "mop", x = (e.x + (e.dir * 24)), d = e.dir, v = k.v, lo = true, wait = (j * 0.6), dmg = (self:bite(e) * k.dmg), by = e}, _K[89]))
end
j = j + 1
end
end
e.t = 0.2
else
_M.act2(self, e, m, dx)
end
end
_M.actS1 = _M.P0.actSig
_M.P0.actSig = function(self, e)
local m, k, p
m = e.atk
k = _M.D.BOSS_MOVES[m]
p = self.pl
_M.actS1(self, e)
if (m == "notice") then
local n, w_, l0, N
n = k.lanes
w_ = ((self.len - self.arena) / n)
l0 = LT(p.x, ((self.len + self.arena) / 2))
N = ((e.phase == 2) and 2 or 1)
do
local b
b = 0
while true do
if not LT(b, N) then break end
do
do
local i
i = 0
while true do
if not LT(i, n) then break end
do
do
local _t110 = LT(i, (n / 2))
local _t109
if T(b) then
_t109 = (not l0)
else
_t109 = l0
end
if (_t110 == _t109) then
push(self.haz, OBJ({k = "beam", x = (self.arena + (w_ * (i + 0.5))), w = w_, wait = (b * k.step), t = k.warn, t0 = k.warn, dmg = (self:bite(e) * k.dmg), by = e, n = b}, _K[90]))
end
end
end
i = i + 1
end
end
end
b = b + 1
end
end
self:sigDone(e, (k.rec + (k.warn * 0.6)))
else
if (m == "keys") then
local l
l = ARR({}, 0)
do
local i
i = 0
while true do
if not LT(i, k.n) then break end
do
push(l, ARR({[0] = (p.x + (T(i) and (((TN(MOD(i, 2)) and 1 or (-1)) * Mceil((i / 2))) * 92) or 0)), ((k.warn + (i * k.step)))}, 2))
end
i = i + 1
end
end
self:tags(k, e, l)
self:sigDone(e, k.rec)
else
if (m == "pour") then
local l
l = ARR({}, 0)
do
local i
i = 1
while true do
if not LE(i, k.n) then break end
do
do
local _t111, _t112 = ITER(ARR({[0] = (-1), (1)}, 2)), 0
while _t112 < _t111.n do
local s
s = _t111[_t112]
_t112 = _t112 + 1
do
local x
x = (e.x + ((s * i) * k.gap))
push(l, ARR({[0] = x, ((k.warn + (i * k.step)))}, 2))
if (LT((self.arena + 6), x) and LT(x, (self.len - 8))) then
push(self.later, OBJ({t = ((k.warn + (i * k.step)) + 0.02), f = function()
if T(self.gate) then
push(self.clouds, OBJ({x = x, y = 0, r = 30, t = k.burn, dmg = (self:bite(e) * 0.22), own = 0, fire = 1, color = "#ff8a3c", tick = 0.6, src = e.type}, _K[88]))
end
end}, _K[91]))
end
end
end
end
end
i = i + 1
end
end
self:tags(k, e, l)
self:sigDone(e, k.rec)
else
if (m == "serve") then
do
local i
i = 0
while true do
if not LT(i, k.n) then break end
do
local n
n = self:spawn("walker", _M.clamp((e.x + ((i - 1) * 150)), (self.arena + 40), (self.len - 40)), 0, OBJ({aware = true}, _K[83]))
n.meal = e
do
n.max = Mround((n.max * 0.6))
local _t113 = n.max
n.hp = _t113
end
end
i = i + 1
end
end
self:emit("serve", OBJ({x = e.x, y = e.y}, _K[31]))
push(self.later, OBJ({t = k.t, f = function()
local c
c = 0
do
local _t114, _t115 = ITER(self.foes), 0
while _t115 < _t114.n do
local f
f = _t114[_t115]
_t115 = _t115 + 1
do
if ((f.meal == e) and (not T(f.dead))) then
f.meal = nil
self:kill(f, OBJ({}, nil))
c = c + 1
end
end
end
end
if (T(c) and (not T(e.dead))) then
e.hp = Mmin(e.max, (e.hp + ((e.max * k.heal) * c)))
self:emit("fedBoss", OBJ({x = e.x, y = (e.y - e.h), n = c}, _K[87]))
end
end}, _K[91]))
self:sigDone(e, k.rec)
end
end
end
end
end
push(_M.D.ZONES, OBJ({id = "span", p2 = 1, name = "끊긴 다리", lv = 23, chunks = 9, boss = "patient", time = 170, hpK = 2.2, dmgK = 10.6, foes = OBJ({carrier = 2, caller = 2, runner = 4, riot = 3, hanger = 2, bloater = 1}, _K[92]), dens = 1.55, loot = OBJ({parts = 5, meds = 5, scrap = 4, ammo = 5, food = 3}, _K[93]), theme = "span", rule = OBJ({id = "holes", name = "꺼지는 상판", tip = "금이 간 상판은 곧 꺼진다. 적을 그 위에 세워 두자", every = 8, warn = 1.7, open = 3.6, w = 128, pl = 0.15, foe = 1, elite = 0.4, bossPct = 0.02}, _K[94]), part = nil, big = "중계소 열쇠"}, _K[7]))
_M.D.PALETTE.span = OBJ({c = ARR({[0] = "car", "box", "locker", ("car")}, 4), p = ARR({[0] = "car", "crate", "scaffold", ("scaffold")}, 4)}, _K[11])
_M.D.ROOMS.span = OBJ({start = ARR({[0] = ARR({[0] = "남쪽 진입로", ("span")}, 2)}, 1), main = ARR({[0] = ARR({[0] = "멈춘 차들", "span", ("scrap,parts")}, 3), ARR({[0] = "검문소", "office", "ammo,meds", ("monitors")}, 4), ARR({[0] = "무너진 난간", "span", ("parts,scrap")}, 3), (ARR({[0] = "주탑 아래", "span", ("ammo,parts")}, 3))}, 4), up = ARR({[0] = ARR({[0] = "주탑 계단", "boiler", "parts,scrap", ("cables")}, 4)}, 1), down = ARR({[0] = ARR({[0] = "점검 통로", "depot", "meds,food", ("drums")}, 4)}, 1), exit = ARR({[0] = ARR({[0] = "북쪽 불빛이 보이는 곳", ("span")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "재현의 마지막 야영지", ("home")}, 2)}, 1), boss = ARR({[0] = ARR({[0] = "다리 한가운데 중계소", ("span")}, 2)}, 1)}, _K[13])
_M.D.SHAPES.wreck = OBJ({zone = "span", p = ARR({[0] = ARR({[0] = 30, (-58), 110, (0)}, 4), ARR({[0] = 190, (-58), 110, (0)}, 4), (ARR({[0] = 340, (-110), 120, (2)}, 4))}, 3), c = ARR({[0] = ARR({[0] = 395, (-110), ("locker")}, 3), ARR({[0] = 85, (-58), ("a")}, 3), (ARR({[0] = 250, 0, ("a")}, 3))}, 3)}, _K[14])
_M.D.WAYTX.span = "이어 놓은 다리의 한가운데. 세 사람이 함께 간다"
_M.D.BOUNTY.span = "돌아오지 못한 검문병"
push(_M.D.ORDER_FEE, 12)
_M.D.GRUBZ.span = OBJ({mre = 5, coffee = 4, choco = 3}, _K[95])
_M.D.HABIT.span = OBJ({name = "검문 확성기", label = "확성기 켜기", on = "검문이다. 모두 손을 들고 섰다", say = ARR({[0] = "…신분증", "…건너가야 해", ("…뒤로")}, 3)}, _K[17])
_M.D.NOTES.span = ARR({[0] = "“마흔 명이 건넜고 문을 닫았다. 닫은 사람은 나다.”", "“노래가 다리 가운데서 난다. 처음부터 거기 있었다.”", ("“재현이다. 여기까지 왔으면 켜지 말고 꺼 줘.”")}, 3)
_M.D.BOSSES.patient = OBJ({name = "첫 번째 환자", title = "아직 안 자요", hp = 400000, dmg = 165, rest = 1, spd = 92, xp = 1200, h = 118, w = 52, moves = ARR({[0] = "swipe", "leap", "charge", "slam", ("sob")}, 5), look = "patient", sig = ARR({[0] = "lullaby", ("recall")}, 2), style = "자장가가 새어 나온다. 낮은 고리는 뛰고, 높은 고리는 바닥에 선다"}, _K[18])
Object_assign(_M.D.BOSS_MOVES, OBJ({lullaby = OBJ({name = "자장가", say = "재워 줄게요.", wind = 0.9, rec = 1.4, cd = 12, dmg = 0.5, n = 4, step = 0.72, v = 320}, _K[96]), recall = OBJ({name = "남의 기억", say = "전부 기억나요.", wind = 0.8, rec = 1, cd = 13, dmg = 0.6, of = ARR({[0] = "burst", "broadside", "notice", ("pour")}, 4)}, _K[97]), sob = OBJ({own = 1, name = "흐느낌", say = "흑…", wind = 0.65, rec = 0.9, v = 410, dmg = 0.55, min = 60}, _K[66])}, _K[98]))
_M.D.LORE.patient = _M.D.BOSSES.patient.style
_M.D.BHAB.patient = ARR({[0] = "취침 종", ("“벌써 잘 시간이에요?”")}, 2)
_M.D.RELAY = OBJ({hajun = "“여기부터는 제가 받을게요. 배송 주소, 저기 맞죠?”", soyul = "“교대. 지금부터 제 환자예요.”", taesik = "“비키시오. 이런 건 순서대로 무너뜨리는 거요.”"}, _K[99])
Object_assign(_M.D.STORY.hajun, OBJ({span = "중계소 스위치에 이름표가 붙어 있었다. ‘끄는 사람에게.’ 내 평생 가장 짧은 배송이었다. 한 걸음, 딸깍."}, _K[100]))
Object_assign(_M.D.STORY.soyul, OBJ({span = "그 아이는 잠들지 못한 첫 번째 사람이었다. 맥을 짚고 시간을 적었다. 노래가 멎자, 비로소 눈을 감았다."}, _K[100]))
Object_assign(_M.D.STORY.taesik, OBJ({span = "중계소 기둥은 하나였다. 이번에는 폭약을 쓰지 않았다. 스위치 하나를 내리고, 다리는 그대로 두었다."}, _K[100]))
_M.D.RECORD.span = "“기록 다섯. 이걸 듣는다면 노래는 꺼졌겠지. 남쪽이 우리를 무서워한 만큼 우리도 남쪽을 무서워했다. 다리를 끊은 건 양쪽 다였다. 그러니 놓는 것도 양쪽이 하면 된다. 나는 북쪽 끝에서 불을 켜고 기다린다. 재현.”"
_M.D.ENDING2 = OBJ({hajun = "100일째 아침, 다리 한가운데에서 두 줄이 만났다. 지우가 먼저 뛰어나가 상자를 내밀었다. “생일 선물이에요. 다 같이 늦은 생일요.”", soyul = "100일째 아침, 백서른한 명이 걸어왔다. 윤서 씨의 아기가 처음으로 강 건너 아이의 손을 잡았다. 나는 숫자를 세다가 그만두었다. 셀 필요가 없었다.", taesik = "100일째 아침, 끊은 자리에 사람들이 섰다. 누가 물었다. “이 다리, 또 끊을 겁니까?” 나는 망치를 강에 던졌다.", all = "재현은 북쪽 끝에서 불을 세 번 켰다. 남쪽도 세 번 켰다. 멸망 100일째, 도시는 하나가 되었다."}, _K[101])
_M.new2 = _M.E.newProfile
_M.E.newProfile = function(c)
local p
p = _M.new2(c)
p.done2 = false
p.rep = OBJ({}, nil)
p.dday = 0
do
return p
end
end
_M.open2 = _M.E.zoneOpen
_M.E.zoneOpen = function(p, i)
if (_M.D.ZONES[i].id == "span") then
do
return (((not (not T(p.ended))) and LE(5, p.bridge)) and p.zones.school.boss)
end
end
do
return _M.open2(p, i)
end
end
_M.E.thirdOf = function(p)
local m
m = _M.E.mateOf(p)
do
local _t116
if T(m) then
_t116 = OR(find(_M.E.mateList(p), function(c)
return ((c ~= m) and (not T(_M.E.mateRest(p, c))))
end), "")
else
_t116 = ""
end
return _t116
end
end
_M.lay1 = _M.P0.layout
_M.P0.layout = function(self)
local R, rooms, links, add_, link, l, u, d, w_, N, n
if ((self.z.id ~= "span") or T(self.mini)) then
_M.lay1(self)
do return end
end
R = self.R
rooms = ARR({}, 0)
links = ARR({}, 0)
add_ = function(c, r, kind)
local q
q = OBJ({id = LEN(rooms), c = c, r = r, kind = kind, visited = false, cleared = false, hot = false, t = 0, from = nil, waves = 0}, _K[79])
push(rooms, q)
do
return q
end
end
link = function(a, b, hid)
return push(links, OBJ({a = a.id, b = b.id, hid = (not (not T(hid)))}, _K[80]))
end
l = map(ARR({[0] = "start", "fight", "ambush", "elite", "fight", "exit", ("boss")}, 7), function(k, i)
return add_(i, 0, k)
end)
do
local i
i = 1
while true do
if not LT(i, LEN(l)) then break end
do
link(l[(i - 1)], l[i])
end
i = i + 1
end
end
u = add_(2, (-1), "store")
d = add_(4, 1, "store")
w_ = add_(3, (-1), "secret")
link(l[2], u)
link(l[4], d)
link(u, w_, true)
N = _M.D.ROOMS.span
n = I0((R() * 4))
do
local _t117, _t118 = ITER(rooms), 0
while _t118 < _t117.n do
local q
q = _t117[_t118]
_t118 = _t118 + 1
do
local key, v
do
local _t119
if T(N[q.kind]) then
_t119 = q.kind
else
_t119 = (LT(q.r, 0) and "up" or (LT(0, q.r) and "down" or "main"))
end
key = _t119
end
do
local _t122
if (key == "main") then
local _t121 = N.main
local _t120 = n
n = _t120 + 1
_t122 = _t121[MOD(_t120, 4)]
else
_t122 = N[key][0]
end
v = _t122
end
q.name = v[0]
q.look = v[1]
do
local _t123
if T(v[2]) then
_t123 = split(v[2], ",")
else
_t123 = nil
end
q.goods = _t123
end
q.art = OR(v[3], 0)
q.sign = nil
if (q.kind == "secret") then
q.sec = "trace"
q.art = _M.D.SECRETS.trace.art
end
end
end
end
self.rooms = rooms
self.links = links
end
_M.rule2 = _M.P0.stepRule
_M.P0.stepRule = function(self, dt)
local r, s, near, x
r = self.rule
s = self.rs
if (r.id ~= "holes") then
_M.rule2(self, dt)
do return end
end
self.ruleUi = nil
if (s.cd == nil) then
s.cd = (r.every * 0.7)
end
s.cd = (s.cd - dt)
if LT(0, s.cd) then
do return end
end
s.cd = (r.every * (0.85 + (self.R() * 0.3)))
near = filter(self.foes, function(e)
local _t124 = ((not T(e.dead)) and e.aware)
if T(_t124) then
_t124 = (not LT(0, e.hang))
end
return _t124
end)
do
local _t125
if (TN(LEN(near)) and LT(self.R(), 0.45)) then
_t125 = near[I0((self.R() * LEN(near)))].x
else
_t125 = (self.pl.x + (self.pl.dir * 30))
end
x = _t125
end
do
local _t128 = self.haz
local _t127 = x
local _t126
if T(self.gate) then
_t126 = self.arena
else
_t126 = 0
end
push(_t128, OBJ({k = "hole", x = _M.clamp(_t127, (_t126 + 90), (self.len - 90)), w = r.w, t = r.warn, t0 = r.warn, on = 0, hit = NewSet()}, _K[102]))
end
self.log.rule = self.log.rule + 1
self:emit("crackWarn")
end
_M.hazM = _M.P0.haz2
_M.P0.haz2 = function(self, h, dt, sdt)
local r, p
if (h.k ~= "hole") then
do
return _M.hazM(self, h, dt, sdt)
end
end
r = self.rule
p = self.pl
if LT(0, h.t) then
h.t = (h.t - sdt)
if LE(h.t, 0) then
h.on = r.open
self:emit("holeOpen", OBJ({x = h.x, y = 0, w = h.w}, _K[103]))
end
do
return 1
end
end
h.on = (h.on - sdt)
if LE(h.on, 0) then
h["end"] = 1
do
return 1
end
end
if ((((LT((-4), p.y) and T(p.ground)) and (Mabs((p.x - h.x)) < ((h.w / 2) - 6))) and (not LT(0.04, p.dodgeT))) and (not T(p.dash))) then
self:hurt((self.st.hp * r.pl), h.x, "cart", OBJ({min = 1}, _K[85]))
if (not T(self.over)) then
local s
s = (LT(p.x, h.x) and (-1) or 1)
p.vy = (-560)
p.ground = false
p.x = _M.clamp((h.x + (s * ((h.w / 2) + 16))), 16, (self.len - 18))
p.inv = Mmax(p.inv, 1)
end
end
do
local _t129, _t130 = ITER(self.foes), 0
while _t130 < _t129.n do
local e
e = _t129[_t130]
_t130 = _t130 + 1
do
if (((((((not T(e.dead)) and (not LT(0, e.charm))) and (not LT(0, e.hang))) and (not T(e.hide))) and LT((-4), e.y)) and (not has(h.hit, e.id))) and (Mabs((e.x - h.x)) < ((h.w / 2) - 4))) then
add(h.hit, e.id)
self:emit("fell", OBJ({x = e.x, y = (-30)}, _K[31]))
do
local _t134 = e
local _t133 = e.max
local _t132
if T(e.boss) then
_t132 = r.bossPct
else
local _t131
if T(e.elite) then
_t131 = r.elite
else
_t131 = r.foe
end
_t132 = _t131
end
self:rawHit(_t134, (_t133 * _t132))
end
if (not T(e.dead)) then
e.vy = (-420)
e.ground = false
e.stagger = Mmax(e.stagger, (T(e.boss) and 0.7 or 1.2))
end
end
end
end
end
do
return 1
end
end
_M.boss3 = _M.P0.stepBoss
_M.P0.stepBoss = function(self, e, dt)
if (((e.type == "patient") and T(self.gate)) and (e.st ~= "rage")) then
local n, k
n = OR(e.turnN, 0)
k = (e.hp / e.max)
if (LT(n, 2) and (k < (T(n) and 0.34 or 0.67))) then
local b, th
e.turnN = (n + 1)
e.atk = nil
e.ch = false
e.st = "rage"
e.t = 1.5
e.vx = 0
self.haz = filter(self.haz, function(h)
return (h.k == "hole")
end)
do
local _t135, _t136 = ITER(self.clouds), 0
while _t136 < _t135.n do
local c
c = _t135[_t136]
_t136 = _t136 + 1
do
if (not T(c.own)) then
c.t = 0
end
end
end
end
b = self.bench
th = self.third
if T(b) then
do
local _t140 = b
local _t139 = th
if T(_t139) then
_t139 = th.b
end
local _t137, _t138 = ITER(ARR({[0] = _t140, (_t139)}, 2)), 0
while _t138 < _t137.n do
local q
q = _t137[_t138]
_t138 = _t138 + 1
do
if (T(q) and (not T(q.dead))) then
q.r = Mmax(q.r, 0.8)
q.w = 0
end
end
end
end
if (not T(b.dead)) then
self.tagCd = 0
self.pl.hold = 0
self.pl.exe = nil
self.pl.drag = nil
self.grab = nil
if T(self:tag()) then
self:emit("relay", OBJ({c = self.cp.char}, _K[104]))
end
else
self:heal((self.st.hp * 0.3))
end
end
self.pl.inv = Mmax(self.pl.inv, 1.4)
self:emit("rage", OBJ({x = e.x, y = (e.y - e.h)}, _K[31]))
do return end
end
end
_M.boss3(self, e, dt)
end
_M.act3 = _M.P0.ownAct
_M.P0.ownAct = function(self, e, m, dx)
local k
k = _M.D.BOSS_MOVES[m]
if (m == "sob") then
local n, lo
n = (1 + OR(e.turnN, 0))
lo = LT(self.R(), 0.5)
do
local j
j = 0
while true do
if not LT(j, Mmin(2, n)) then break end
do
push(self.haz, OBJ({k = "scan", tk = "sob", x = (e.x + (e.dir * 24)), d = e.dir, v = k.v, lo = lo, wait = (j * 0.75), dmg = (self:bite(e) * k.dmg), by = e}, _K[89]))
lo = (not T(lo))
end
j = j + 1
end
end
e.t = 0.2
else
_M.act3(self, e, m, dx)
end
end
_M.actS2 = _M.P0.actSig
_M.P0.actSig = function(self, e)
local m, k
m = e.atk
k = _M.D.BOSS_MOVES[m]
if (m == "recall") then
local l, q, n
l = filter(k.of, function(q)
return (q ~= e.lastR)
end)
q = l[I0((self.R() * LEN(l)))]
e.lastR = q
n = _M.D.BOSS_MOVES[q]
e.say = OBJ({text = n.say, t = 1.8, name = n.name, show = 1}, _K[105])
e.atk = q
_M.actS2(self, e)
do return end
end
_M.actS2(self, e)
if (m == "lullaby") then
local a
a = LT(self.R(), 0.5)
do
local i
i = 0
while true do
if not LT(i, (k.n + OR(e.turnN, 0))) then break end
do
if (T(i) and LT(self.R(), 0.65)) then
a = (not T(a))
end
push(self.haz, OBJ({k = "ring", x = e.x, r = 24, wait = (0.3 + (i * k.step)), v = k.v, lo = a, dmg = (self:bite(e) * k.dmg), by = e}, _K[106]))
end
i = i + 1
end
end
self:emit("voice", OBJ({x = e.x, y = (e.y - e.h), lo = true}, _K[107]))
self:sigDone(e, (k.rec + (((k.n + OR(e.turnN, 0)) * k.step) * 0.7)))
end
end
_M.D.REP = OBJ({hp = 142000, dmg = 96, up = 0.12, upD = 0.05, hpK = 2.1, dmgK = 9.2, part = OBJ({skipper = 0.52, navigator = 0.42, patient = 1.9}, _K[108])}, _K[109])
_M.E.repOf = function(p, i)
return OR(p.rep[_M.D.ZONES[i].id], 0)
end
_M.E.reZone = function(p, i)
local z, T_, n, q, b, k
z = Object_assign(OBJ({}, nil), _M.D.ZONES[i])
T_ = _M.E.tough(p, 1)
n = _M.E.repOf(p, i)
q = _M.D.REP
b = _M.D.BOSSES[z.boss]
k = (1 + (q.up * n))
z.lv = Mmax(z.lv, p.lv)
z.hpK = (q.hpK * T_[0])
z.dmgK = ((q.dmgK * T_[1]) * (1 + (q.upD * n)))
z.dens = Mmax(z.dens, 1.45)
z.chunks = Mmin(8, z.chunks)
z.time = Mmax(120, z.time)
z.bhp = ((((q.hp * k) * T_[0]) * OR(q.part[z.boss], 1)) / b.hp)
z.bdmg = (((q.dmg * (1 + (q.upD * n))) * T_[1]) / b.dmg)
z.bxp = (700 / b.xp)
do
return z
end
end
_M.E.daily = function(p)
local R, l, m, i, a
R = _M.E.rng(((p.day * 3331) + 17))
l = filter(map(_M.D.ZONES, function(_, i)
return i
end), function(i)
return (_M.D.ZONES[i].id ~= "span")
end)
m = ARR({[0] = "angry", "thin", ("empty")}, 3)
i = l[I0((R() * LEN(l)))]
a = splice(m, I0((R() * 3)), 1)[0]
do
return OBJ({i = i, mods = ARR({[0] = a, (m[I0((R() * 2))])}, 2), done = (p.dday == p.day)}, _K[110])
end
end
_M.spawn2 = _M.P0.spawn
_M.P0.spawn = function(self, type_, x, y, o)
local e
e = _M.spawn2(self, type_, x, y, o)
if (((type_ == "skipper") and T(e.pair)) and T(self.deep)) then
do
local _t141, _t142 = ITER(ARR({[0] = e, (e.pair)}, 2)), 0
while _t142 < _t141.n do
local q
q = _t141[_t142]
_t142 = _t142 + 1
do
do
q.max = Mround((q.max * 0.52))
local _t143 = q.max
q.hp = _t143
end
end
end
end
end
do
return e
end
end
_M.fin1 = _M.P0.finish
_M.P0.finish = function(self, how)
local d0, r, p, id, win, n
if T(self.over) then
do return end
end
d0 = self.p.day
_M.fin1(self, how)
r = self.over
p = self.p
if (((((T(r) and (not T(self.re))) and (not T(self.deep))) and T(self.firstBoss)) and T(self.z.p2)) and (self.z.id ~= "span")) then
p.mats.scrap = (p.mats.scrap + 7)
p.mats.parts = (p.mats.parts + 5)
p.mats.cloth = (p.mats.cloth + 4)
r.gift = 1
end
if ((not T(r)) or (not T(self.re))) then
do return end
end
id = self.z.id
win = ((how == "extract") and (not (not (T(self.boss) and T(self.boss.dead)))))
n = OR(p.rep[id], 0)
r.re = OBJ({win = win, n = n, daily = self.daily, got = nil, up = win}, _K[111])
if T(win) then
local leg, g
p.rep[id] = (n + 1)
leg = LT(self.R(), ((T(self.daily) and 0.4 or 0.1) + (0.04 * n)))
g = _M.E.makeGear(p, self.R, _M.E.rollSlot(self.R), nil, (leg and 4 or 3), ((p.lv + 1) + Mmin(5, n)))
push(p.gear, g)
_M.E.dexGear(p, g)
r.re.got = g
p.rerolls = (p.rerolls + (T(self.daily) and 3 or 1))
if T(self.daily) then
do
local _t144
if LT(d0, p.day) then
_t144 = p.day
else
_t144 = d0
end
p.dday = _t144
end
p.dday = d0
p.tp = (p.tp + 1)
end
end
end
_M.P2 = function(label, res, o)
return Object_assign(OBJ({label = label, res = res}, _K[112]), o)
end
_M.D.NSPOT = OBJ({pump = OBJ({x = 1.98, y = 0.02, lv = 15, after = ARR({[0] = "tunnel"}, 1), rule = OBJ({every = 7, dur = 7, drain = 8, tip = "물이 자주 들어온다. 밸브를 아껴 치자"}, _K[113]), to = "pier", rooms = OBJ({start = ARR({[0] = "펌프장 계단", ("tunnel")}, 2), fight = ARR({[0] = "돌지 않는 펌프", "boiler", ("furnace")}, 3), store = ARR({[0] = "수문 조작실", "office", ("monitors")}, 3), elite = ARR({[0] = "저수조", ("tunnel")}, 2), exit = ARR({[0] = "수문 밖", ("tunnel")}, 2)}, _K[114])}, _K[115]), shop = OBJ({x = 2.65, y = 0.86, lv = 16, after = ARR({[0] = "tunnel"}, 1), to = "flats", rooms = OBJ({start = ARR({[0] = "상가 뒷문", ("store")}, 2), fight = ARR({[0] = "반찬 가게", "store", "jars", ("반찬")}, 4), store = ARR({[0] = "세탁소", "home", ("hanger")}, 3), elite = ARR({[0] = "지하 슈퍼", "store", "cans", ("할인")}, 4), exit = ARR({[0] = "놀이터 옆", ("flats")}, 2)}, _K[114])}, _K[116]), dock = OBJ({x = 4.05, y = (-0.62), lv = 18, after = ARR({[0] = "pier"}, 1), rule = OBJ({every = 7, dur = 4.6, push = 78, foe = 135, tip = "작은 배라 더 크게 기운다"}, _K[117]), to = "school", rooms = OBJ({start = ARR({[0] = "부잔교", ("pier")}, 2), fight = ARR({[0] = "예인선 갑판", ("pier")}, 2), store = ARR({[0] = "잠수 장비실", "depot", ("oxygen")}, 3), elite = ARR({[0] = "구명정 창고", ("pier")}, 2), exit = ARR({[0] = "선착장 끝", ("pier")}, 2)}, _K[114])}, _K[115]), crane = OBJ({x = 4.85, y = 0.98, lv = 18, after = ARR({[0] = "flats"}, 1), rule = OBJ({name = "떨어지는 자재", every = 5, n = 4, tip = "위에서 자재가 쉬지 않고 떨어진다"}, _K[118]), to = "school", rooms = OBJ({start = ARR({[0] = "공사장 울타리", "depot", ("drums")}, 3), fight = ARR({[0] = "뼈대만 선 층", ("flats")}, 2), store = ARR({[0] = "현장 사무소", "office", ("routemap")}, 3), elite = ARR({[0] = "크레인 밑", ("flats")}, 2), exit = ARR({[0] = "비계 끝", ("flats")}, 2)}, _K[114])}, _K[115]), lane = OBJ({x = 5.72, y = 0.92, lv = 21, after = ARR({[0] = "school"}, 1), rule = OBJ({n = 2, hp = 5}, _K[119]), to = "span", rooms = OBJ({start = ARR({[0] = "문방구 앞", ("school")}, 2), fight = ARR({[0] = "통학로", ("school")}, 2), store = ARR({[0] = "문방구", "store", "cans", ("문방구")}, 4), elite = ARR({[0] = "운동장", ("school")}, 2), exit = ARR({[0] = "정류장", ("school")}, 2)}, _K[114])}, _K[115]), toll = OBJ({x = 6.42, y = (-0.62), lv = 22, after = ARR({[0] = "school"}, 1), rule = OBJ({every = 5.5, open = 3, tip = "상판이 많이 상했다. 발밑을 계속 본다"}, _K[120]), to = "span", rooms = OBJ({start = ARR({[0] = "진입로", ("span")}, 2), fight = ARR({[0] = "요금소", ("span")}, 2), store = ARR({[0] = "관제실", "office", ("monitors")}, 3), elite = ARR({[0] = "차단기 앞", ("span")}, 2), exit = ARR({[0] = "다리 입구", ("span")}, 2)}, _K[114])}, _K[115])}, _K[121])
Object_assign(_M.D.MINI, OBJ({pump = OBJ({z = 6, cap = "수문지기", type = "drowned"}, _K[122]), shop = OBJ({z = 1, cap = "반찬 가게 사장", type = "carrier"}, _K[122]), dock = OBJ({z = 7, cap = "예인선 기관장", type = "riot"}, _K[122]), crane = OBJ({z = 8, cap = "신호수", type = "caller"}, _K[122]), lane = OBJ({z = 9, cap = "교통 지도 선생님", type = "screamer"}, _K[122]), toll = OBJ({z = 10, cap = "요금 징수원", type = "riot"}, _K[122])}, _K[121]))
Object_assign(_M.D.SPOTS, OBJ({pump = OBJ({name = "배수 펌프장", text = "커다란 펌프 셋이 멈춰 있다. 하나만 돌아도 강 밑의 물이 반으로 준다.", pick = ARR({[0] = _M.P2("펌프를 다시 돌린다", "낮은 진동이 발밑까지 울렸다. 몸이 가벼워졌다.", OBJ({st = OBJ({stam = 16, spd = 0.03}, _K[123])}, _K[124])), (_M.P2("공구함을 챙긴다", "기름칠이 잘 된 공구가 가득했다.", OBJ({gear = 3, mats = OBJ({parts = 4}, _K[125])}, _K[126])))}, 2), who = OBJ({hajun = _M.P2("수문 틈으로 지름길을 낸다", "젖긴 했지만 십 분은 벌었다.", OBJ({st = OBJ({spd = 0.05, cdr = 0.04}, _K[127])}, _K[124])), soyul = _M.P2("정수제를 만든다", "맑은 물 한 통. 아이들이 먼저 마셨다.", OBJ({st = OBJ({hpPct = 0.07}, _K[128]), mats = OBJ({water = 6}, _K[129])}, _K[130])), taesik = _M.P2("펌프 축을 뽑아 든다", "들어 보니 손에 맞았다.", OBJ({st = OBJ({atk = 0.05, fin = 0.1}, _K[131])}, _K[124]))}, _K[99])}, _K[132]), shop = OBJ({name = "아파트 상가", text = "지하 슈퍼 셔터 너머에서 라디오 소리가 난다. 반찬 가게 간판에는 아직 불이 들어온다.", pick = ARR({[0] = _M.P2("반찬을 싸 간다", "멸치볶음은 오래간다. 모두가 한 숟갈씩 먹었다.", OBJ({mats = OBJ({food = 8, water = 4}, _K[72]), st = OBJ({hpPct = 0.05}, _K[128])}, _K[133])), (_M.P2("세탁소 옷을 고른다", "주인 없는 옷 중에 질긴 것이 있었다.", OBJ({gear = 3, st = OBJ({armor = 0.02}, _K[134])}, _K[135])))}, 2), who = OBJ({hajun = _M.P2("외상 장부를 정리한다", "배달 단골이 여기 다 있었다. 가방끈도 새로 달았다.", OBJ({st = OBJ({bag = 5, luck = 0.06}, _K[136])}, _K[124])), soyul = _M.P2("약국 서랍을 연다", "유통기한이 한 달 남았다. 충분하다.", OBJ({items = OBJ({bandage = 4}, _K[137]), mats = OBJ({meds = 8}, _K[138]), st = OBJ({leech = 1}, _K[139])}, _K[140])), taesik = _M.P2("정육점 칼을 간다", "날이 서는 소리에 뒤가 조용해졌다.", OBJ({st = OBJ({cdmg = 0.12, crit = 0.03}, _K[141])}, _K[124]))}, _K[99])}, _K[132]), dock = OBJ({name = "구명정 창고", text = "예인선 한 척이 밧줄 하나로 버틴다. 창고에는 구명정 다섯 척이 그대로 있다.", pick = ARR({[0] = _M.P2("구명정을 띄워 둔다", "돌아갈 길이 하나 더 생겼다.", OBJ({rr = 3, st = OBJ({luck = 0.06}, _K[142])}, _K[143])), (_M.P2("작살총을 뜯는다", "녹을 벗기니 쓸 만하다.", OBJ({st = OBJ({gun = 0.08}, _K[144]), mats = OBJ({ammo = 14}, _K[145])}, _K[130])))}, 2), who = OBJ({hajun = _M.P2("물수제비를 던져 본다", "강 건너에서 누가 받아 던졌다. 손끝이 풀렸다.", OBJ({st = OBJ({aspd = 0.05, crit = 0.03}, _K[146])}, _K[124])), soyul = _M.P2("잠수병 환자를 돕는다", "그가 산소통을 나눠 주었다.", OBJ({st = OBJ({cdr = 0.06}, _K[147]), items = OBJ({bandage = 3}, _K[137])}, _K[148])), taesik = _M.P2("닻줄을 손으로 감는다", "손바닥이 다시 두꺼워졌다.", OBJ({st = OBJ({armor = 0.03, hpPct = 0.04}, _K[149])}, _K[124]))}, _K[99])}, _K[132]), crane = OBJ({name = "크레인 공사장", text = "타워크레인이 아파트 위로 기울어 있다. 운전석에 앉은 사람은 석 달째 내려오지 않았다.", pick = ARR({[0] = _M.P2("운전석까지 올라간다", "북쪽이 한눈에 보였다. 어디로 가야 할지 알겠다.", OBJ({tp = 2}, _K[150])), (_M.P2("안전 창고를 연다", "새 안전모와 장갑이 상자째 있었다.", OBJ({gear = 3, st = OBJ({armor = 0.02}, _K[134])}, _K[135])))}, 2), who = OBJ({hajun = _M.P2("비계를 타고 내려온다", "한 번도 땅을 밟지 않았다.", OBJ({st = OBJ({spd = 0.04, stam = 10}, _K[151])}, _K[124])), soyul = _M.P2("운전사를 데리고 내려온다", "그는 살아 있었다. 내려오는 법을 잊었을 뿐이다.", OBJ({st = OBJ({hpPct = 0.06, leech = 1}, _K[152])}, _K[124])), taesik = _M.P2("해체 순서를 적어 준다", "젊은 사람이 받아 적었다. 이제 나 혼자 아는 일이 아니다.", OBJ({st = OBJ({fin = 0.12, atk = 0.04}, _K[153])}, _K[124]))}, _K[99])}, _K[132]), lane = OBJ({name = "통학로 문방구", text = "문방구 앞 뽑기 기계에 불이 들어와 있다. 횡단보도 끝에서 호루라기 소리가 난다.", pick = ARR({[0] = _M.P2("뽑기를 한 번 돌린다", "당첨. 석 달 만에 처음 웃었다.", OBJ({rr = 4, st = OBJ({luck = 0.08}, _K[142])}, _K[143])), (_M.P2("실험 재료를 담는다", "과학 시간에 쓰던 것들이다. 잘 탄다.", OBJ({items = OBJ({molotov = 5}, _K[154]), st = OBJ({burn = 0.12}, _K[155])}, _K[156])))}, 2), who = OBJ({hajun = _M.P2("준비물을 배달한다", "서른 명 몫이다. 한 번에 들었다.", OBJ({st = OBJ({bag = 4, stam = 10}, _K[157])}, _K[124])), soyul = _M.P2("보건 선생님의 공책을 읽는다", "아이들 이름 옆에 모두 동그라미가 있었다.", OBJ({st = OBJ({cdr = 0.05, leech = 1}, _K[158])}, _K[124])), taesik = _M.P2("철봉을 뽑는다", "아이들에게는 새로 하나 세워 주기로 했다.", OBJ({st = OBJ({atk = 0.07}, _K[159])}, _K[124]))}, _K[99])}, _K[132]), toll = OBJ({name = "다리 앞 요금소", text = "차단기가 모두 내려와 있다. 한 칸에만 불이 켜져 있고, 안에서 누가 동전을 센다.", pick = ARR({[0] = _M.P2("통행료를 낸다", "“좋은 하루 되세요.” 차단기가 올라갔다.", OBJ({st = OBJ({hpPct = 0.06, atk = 0.04}, _K[160])}, _K[124])), (_M.P2("검문소 무기함을 연다", "마지막 싸움에 쓰라고 남겨 둔 것 같았다.", OBJ({gear = 4}, _K[161])))}, 2), who = OBJ({hajun = _M.P2("마지막 송장을 붙인다", "받는 곳: 북쪽 끝. 보내는 사람: 우리.", OBJ({st = OBJ({spd = 0.04, atk = 0.05}, _K[162])}, _K[124])), soyul = _M.P2("남은 약을 모두 센다", "이번에는 남았다. 처음 있는 일이다.", OBJ({st = OBJ({hpPct = 0.08, leech = 1}, _K[152])}, _K[124])), taesik = _M.P2("차단기를 부러뜨린다", "다시는 아무도 막지 못한다.", OBJ({st = OBJ({fin = 0.1, cdmg = 0.12}, _K[163])}, _K[124]))}, _K[99])}, _K[132])}, _K[121]))
_M.E.nspotOpen = function(p, id)
local _t145 = ((not (not T(p.north))) and p.ended)
if T(_t145) then
_t145 = every(_M.D.NSPOT[id].after, function(k)
return p.zones[k].boss
end)
end
return _t145
end
_M.E.nspotTodo = function(p)
return OR(find(Object_keys(_M.D.NSPOT), function(k)
local _t146 = p.pass[k]
if T(_t146) then
_t146 = (p.picks[k] == nil)
end
return _t146
end), "")
end
_M.mini0 = _M.E.miniZone
_M.E.miniZone = function(p, id)
local n, z, T_, k
n = _M.D.NSPOT[id]
if (not T(n)) then
do
return _M.mini0(p, id)
end
end
z = _M.D.ZONES[_M.D.MINI[id].z]
T_ = _M.E.tough(p, 1)
k = _M.clamp(((n.lv - 15) / 7), 0, 1)
do
local _t154 = OBJ({}, nil)
local _t155 = z
local _t150 = _M.D.SPOTS[id].name
local _t151 = n.lv
local _t152 = ((2.5 + (0.6 * k)) * T_[0])
local _t153 = ((16 + (4 * k)) * T_[1])
local _t148 = OBJ({}, nil)
local _t149 = z.rule
local _t147 = n.rule
if not T(_t147) then
_t147 = OBJ({}, nil)
end
return Object_assign(_t154, _t155, OBJ({name = _t150, lv = _t151, hpK = _t152, dmgK = _t153, dens = 1.7, time = 95, rule = Object_assign(_t148, _t149, _t147)}, _K[164]))
end
end
_M.take0 = _M.E.takeSpot
_M.E.takeSpot = function(p, id, k, R)
local w0, l, o
if (not T(_M.D.NSPOT[id])) then
do
return _M.take0(p, id, k, R)
end
end
w0 = _M.E.wayNext
l = LEN(p.path)
_M.E.wayNext = function()
return ARR({[0] = id}, 1)
end
o = _M.take0(p, id, k, R)
_M.E.wayNext = w0
while true do
if not LT(l, LEN(p.path)) then break end
do
pop(p.path)
end
end
do
return o
end
end
_M.step9 = _M.P0.step
_M.P0.step = function(self, i)
local r, c
r = _M.step9(self, i)
c = self.cap0
if (((T(c) and T(self.mini)) and T(_M.D.NSPOT[self.mini])) and (not T(c.dead))) then
if (not T(c.nup)) then
c.nup = 1
do
c.max = Mround((c.max * 1.7))
local _t156 = c.max
c.hp = _t156
end
else
if (((c.nup == 1) and LT(c.hp, (c.max * 0.55))) and (not T(self.over))) then
local z
c.nup = 2
z = Object_keys(self.z.foes)
do
local k
k = 0
while true do
if not LT(k, 4) then break end
do
local e
e = self:spawn(z[I0((self.R() * LEN(z)))], _M.clamp((c.x + ((TN(MOD(k, 2)) and 1 or (-1)) * (150 + (k * 30)))), 60, (self.len - 60)), 0, OBJ({aware = true}, _K[83]))
if T(e) then
e.rm = 1
end
end
k = k + 1
end
end
self.room.hot = true
self:emit("nrally", OBJ({x = c.x, y = (c.y - c.h), name = c.cap}, _K[165]))
end
end
end
do
return r
end
end
_M.lay2 = _M.P0.layout
_M.P0.layout = function(self)
local n
_M.lay2(self)
n = _M.D.NSPOT[self.mini]
if T(n) then
do
local _t157, _t158 = ITER(self.rooms), 0
while _t158 < _t157.n do
local q
q = _t157[_t158]
_t158 = _t158 + 1
do
local v
v = n.rooms[q.kind]
if T(v) then
q.name = v[0]
q.look = v[1]
q.art = OR(v[2], 0)
q.sign = (T(v[3]) and ARR({[0] = v[3]}, 1) or nil)
end
end
end
end
end
end
_M.D.CYCLE = OBJ({hp = 0.45, dmg = 0.5, bhp = 0.75, bdmg = 0.27, up = 0.3, max = 8, keep = 3, echo = 9}, _K[166])
_M.D.LEGACY = ARR({[0] = OBJ({id = "melee", name = "지금 든 무기", desc = "등급과 효과는 그대로, 레벨만 처음으로"}, _K[167]), OBJ({id = "gun", name = "지금 든 총", desc = "등급과 효과는 그대로. 탄약 20발도 함께"}, _K[167]), OBJ({id = "armor", name = "지금 입은 옷", desc = "등급과 효과는 그대로, 레벨만 처음으로"}, _K[167]), OBJ({id = "body", name = "몸의 기억", desc = "5레벨에서 시작한다. 첫 직업을 바로 고른다"}, _K[167]), OBJ({id = "tree", name = "익힌 요령", desc = "성장 점수 6점을 가지고 시작한다"}, _K[167]), (OBJ({id = "camp", name = "은신처 설계도", desc = "시설 레벨의 절반을 되살린다"}, _K[167]))}, 6)
_M.D.OMEN = OBJ({angry = OBJ({name = "성난 거리", desc = "정예의 성질이 둘이다"}, _K[168]), thin = OBJ({name = "얇은 붕대", desc = "붕대 회복 절반. 완벽하게 피하면 체력 3% 회복"}, _K[168]), empty = OBJ({name = "빈 선반", desc = "상자가 절반. 나오는 장비는 희귀 이상"}, _K[168]), swarm = OBJ({name = "몰려든 무리", desc = "적이 많다. 대신 경험치 +25%"}, _K[168]), dusk = OBJ({name = "짧은 해", desc = "해가 일찍 진다. 밤 상자가 더 좋다"}, _K[168]), swift = OBJ({name = "마른 발소리", desc = "적이 빠르다. 대신 조금 약하다"}, _K[168])}, _K[169])
_M.D.MEMO = OBJ({alley = "점장의 앞치마에 근무표가 있었다. 마지막 칸까지 같은 이름이다. 대신 나와 줄 사람이 없어서, 그는 41일째 퇴근을 못 하고 있었다.", mart = "정육 담당의 칼집 안쪽에 아이 글씨가 있다. “아빠 손 조심.” 그는 끝까지 칼등으로 문을 두드렸다. 안에 사람이 있는지 묻는 소리였다.", metro = "기관사의 수첩. “승객 412명 전원 하차 확인.” 그는 빈 열차를 몰고 되돌아왔다. 못 탄 사람이 있을까 봐.", hospital = "수간호사는 병실마다 이름을 불렀다. 대답이 없는 방에서는 한 번 더 불렀다. 차트의 마지막 줄은 자기 이름이었다.", police = "진압대장의 무전은 “발포하지 마”에서 끊겼다. 그 말을 들은 대원 일곱이 지금도 그의 방패 뒤에 줄을 서 있다.", tower = "합창은 원래 노래가 아니었다. 송신탑에 모인 사람들이 동시에 가족의 이름을 불렀다. 신호가 섞여서, 우리에게는 노래로 들렸다.", tunnel = "배수반장은 재현의 사수였다. 물이 차던 밤, 그는 사다리 아래에서 재현을 먼저 밀어 올렸다.", pier = "선장과 항해사는 마지막 구명정을 띄우고 남았다. 정원 이백 명. 그날 배에는 이백한 명이 타고 있었다.", flats = "관리소장의 방송 원고에는 집집마다 사는 사람이 적혀 있다. 1204호 할머니는 귀가 어두우니 두 번 말할 것.", school = "급식 당번은 전교생 식판을 세고 있었다. 하나가 남을 때마다 처음부터 다시 셌다. 남은 하나는 자기 딸의 것이었다.", span = "첫 번째 환자는 잠들지 않으려고 자장가를 불렀다. 잠들면 옆 침대 아이를 물 것 같아서. 그 아이가 오늘 다리를 건너온다.", all = "열한 사람의 이름을 모두 적었다. 그들은 괴물이 되기 전에 저마다 마지막까지 자리를 지킨 사람들이었다. 무전기에서 다시 신호가 온다. 이번에는 우리가 먼저 불렀다."}, _K[170])
_M.new9 = _M.E.newProfile
_M.E.newProfile = function(c)
local p
p = _M.new9(c)
p.cyc = 0
p.mem = OBJ({}, nil)
p.memo = ""
do
return p
end
end
_M.E.memN = function(p)
local _t159 = p.mem
if not T(_t159) then
_t159 = OBJ({}, nil)
end
return LEN(Object_keys(_t159))
end
_M.camp9 = _M.E.campSt
_M.E.campSt = function(p, add_)
local n
_M.camp9(p, add_)
n = _M.E.memN(p)
if T(n) then
add_(OBJ({atk = 0.012, hpPct = 0.01}, _K[171]), n)
end
end
_M.mate9 = _M.E.makeMate
_M.E.makeMate = function(p, c, src)
local q
q = _M.mate9(p, c, src)
q.cyc = p.cyc
q.mem = p.mem
do
return q
end
end
_M.E.omen = function(p, i)
local R, l, out
if (not LT(0, p.cyc)) then
do
return ARR({}, 0)
end
end
R = _M.E.rng((((p.cyc * 131) + (i * 977)) + (LEN(p.char) * 7)))
l = filter(Object_keys(_M.D.OMEN), function(k)
return (LT(0, i) or (k ~= "angry"))
end)
out = ARR({[0] = splice(l, I0((R() * LEN(l))), 1)[0]}, 1)
if LT(2, p.cyc) then
push(out, l[I0((R() * LEN(l)))])
end
do
return out
end
end
_M.zone9 = _M.E.zone
_M.E.zone = function(p, i)
local z, C9, n, o, f, put
z = _M.zone9(p, i)
if (not LT(0, p.cyc)) then
do
return z
end
end
C9 = _M.D.CYCLE
n = (1 + ((Mmin(C9.max, p.cyc) - 1) * C9.up))
o = _M.E.omen(p, i)
f = Object_assign(OBJ({}, nil), z.foes)
put = function(k, v)
f[k] = (OR(f[k], 0) + v)
end
if (not T(z.p2)) then
if LT(0, i) then
put("hanger", 2)
put("drowned", 1)
end
if LT(3, i) then
put("carrier", 1)
put("caller", 1)
end
else
put("riot", 1)
put("screamer", 1)
end
z.foes = f
z.hpK = (z.hpK * (1 + (C9.hp * n)))
z.dmgK = (z.dmgK * (1 + (C9.dmg * n)))
z.bhp = (OR(z.bhp, 1) * (1 + (C9.bhp * n)))
z.bdmg = (OR(z.bdmg, 1) * (1 + (C9.bdmg * n)))
if (z.id == "hospital") then
z.dmgK = (z.dmgK * 0.8)
z.bdmg = (z.bdmg * 0.86)
end
if includes(o, "swarm") then
z.dens = (OR(z.dens, 1) * 1.35)
end
if includes(o, "dusk") then
z.time = Mround((z.time * 0.6))
end
do
return z
end
end
_M.E.nextLife = function(p, keep)
local q, has9
q = _M.E.newProfile(p.char)
has9 = function(k)
return includes(keep, k)
end
q.cyc = (OR(p.cyc, 0) + 1)
do
local _t160, _t161 = ITER(ARR({[0] = "dex", "dexGot", "wm", "coach", "mem", "rec", "rep", "diff", "stats", ("second")}, 10)), 0
while _t161 < _t160.n do
local k
k = _t160[_t161]
_t161 = _t161 + 1
do
if (p[k] ~= nil) then
q[k] = p[k]
end
end
end
end
q.intro = true
do
local _t162, _t163 = ITER(_M.D.ZONES), 0
while _t163 < _t162.n do
local z
z = _t162[_t163]
_t163 = _t163 + 1
do
q.heard[z.id] = 1
end
end
end
q.rerolls = (3 + Mmin(4, q.cyc))
do
local _t164, _t165 = ITER(ARR({[0] = "melee", "gun", ("armor")}, 3)), 0
while _t165 < _t164.n do
local s
s = _t164[_t165]
_t165 = _t165 + 1
do
if T(has9(s)) then
local g0
g0 = _M.E.gearOf(p, s)
if T(g0) then
local g, old
g = JSON_parse(JSON_stringify(g0))
do
local _t166 = q.gid
q.gid = _t166 + 1
g.id = _t166
end
g.il = 1
g.plus = 0
old = q.eq[s]
q.gear = filter(q.gear, function(v)
return (v.id ~= old)
end)
push(q.gear, g)
q.eq[s] = g.id
end
end
end
end
end
if T(has9("gun")) then
q.mats.ammo = (q.mats.ammo + 20)
end
if T(has9("tree")) then
q.tp = (q.tp + 6)
end
if T(has9("body")) then
q.lv = 5
q.pend = 4
end
if T(has9("camp")) then
do
local _t167 = Object_keys(q.fac)
for _t168 = 0, _t167.n - 1 do
local k = _t167[_t168]
do
q.fac[k] = Mfloor((OR(p.fac[k], 0) / 2))
end
end
end
end
do
return q
end
end
_M.lay9 = _M.P0.layout
_M.P0.layout = function(self)
if (((LT(0, self.p.cyc) and (not T(self.deep))) and (not T(self.re))) and (not T(self.mini))) then
do
local _t169, _t170 = ITER(_M.E.omen(self.p, self.zi)), 0
while _t170 < _t169.n do
local k
k = _t169[_t170]
_t170 = _t170 + 1
do
self.dm[k] = 1
end
end
end
end
_M.lay9(self)
end
_M.D.BOSS_MOVES.echo = OBJ({cd = 9}, _K[172])
_M.D.ECHO = OBJ({till = "manager", markdown = "manager", hook = "butcher", lights = "nurse", gas = "captain", burst = "sump", star = "navigator"}, _K[173])
_M.spawn9 = _M.P0.spawn
_M.P0.spawn = function(self, type_, x, y, o)
local e
e = _M.spawn9(self, type_, x, y, o)
if ((((not T(e)) or (not LT(0, self.p.cyc))) or T(self.deep)) or T(self.re)) then
do
return e
end
end
if T(e.boss) then
if (type_ ~= "navigator") then
e.sig = concat(map(e.b.sig, function(m, i)
return OBJ({m = m, cd = (T(i) and (1.5 + (self.R() * 2)) or (3.6 + (self.R() * 1.8))), n = 0}, _K[174])
end), ARR({[0] = OBJ({m = "echo", cd = (2.6 + (self.R() * 1.2)), n = 0}, _K[174])}, 1))
end
do
return e
end
end
if T(self.dm.swift) then
e.spd = (e.spd * 1.25)
e.dmg = (e.dmg * 0.92)
do
e.max = Mround((e.max * 0.88))
local _t171 = e.max
e.hp = _t171
end
end
if T(self.dm.swarm) then
e.xp = Mround((e.xp * 1.25))
end
do
return e
end
end
_M.start9 = _M.P0.startSig
_M.P0.startSig = function(self, e, s, lent)
local l, m
if (s.m ~= "echo") then
do
return _M.start9(self, e, s, lent)
end
end
l = filter(Object_keys(_M.D.ECHO), function(m)
return (((not includes(e.b.sig, m)) and (m ~= e.lastEcho)) and (not ((m == "hook") and (Mabs((self.pl.x - e.x)) > 320))))
end)
do
e.lastEcho = l[I0((self.R() * LEN(l)))]
local _t172 = e.lastEcho
m = _t172
end
s.n = s.n + 1
s.cd = (_M.D.CYCLE.echo * ((e.phase == 2) and 0.85 or 1))
_M.start9(self, e, OBJ({m = m, cd = 0, n = 5}, _K[174]), 1)
if T(e.say) then
e.say.from = _M.D.BOSSES[_M.D.ECHO[m]].name
e.say.show = true
end
end
_M.step8 = _M.P0.step
_M.P0.step = function(self, i)
local r, b
r = _M.step8(self, i)
b = self.boss
if ((((((LT(0, self.p.cyc) and T(b)) and (not T(b.dead))) and T(b.sig)) and T(self.gate)) and (b.phase ~= 2)) and (not LT(0, self.stop))) then
local s
s = b.sig[(LEN(b.sig) - 1)]
if (s.m == "echo") then
s.cd = (s.cd - (1 / 60))
end
end
do
return r
end
end
_M.fin9 = _M.P0.finish
_M.P0.finish = function(self, how)
local p, id
if T(self.over) then
do return end
end
_M.fin9(self, how)
p = self.p
id = self.z.id
if (((((((((T(self.over) and LT(0, p.cyc)) and T(self.firstBoss)) and T(self.boss)) and T(self.boss.dead)) and (not T(self.mini))) and (not T(self.deep))) and (not T(self.re))) and T(_M.D.MEMO[id])) and (not T(p.mem[id]))) then
p.mem[id] = 1
p.memo = id
end
end
return _M
