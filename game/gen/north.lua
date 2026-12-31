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
KEYS({"x", "y", "name", "lock"}),
KEYS({"tunnel", "pier", "flats", "school", "bridge"}),
KEYS({"scrap", "parts"}),
KEYS({"name", "big", "zone", "cost", "gain"}),
KEYS({"scrap", "parts", "cloth"}),
KEYS({"name", "lock"}),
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
KEYS({"m", "id", "chain"})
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
_M.D.BOSSES.sump = OBJ({name = "배수반장", title = "물 빠지면 퇴근", hp = 80000, dmg = 74, rest = 0.95, spd = 80, xp = 640, h = 112, w = 58, moves = ARR({[0] = "swipe", "slam", "charge", ("leap")}, 4), look = "sump", sig = ARR({[0] = "sink", ("burst")}, 2), style = "물속에 숨었다가 발밑에서 솟는다. 밸브를 치면 숨을 물이 없다"}, _K[18])
_M.D.BOSSES.skipper = OBJ({name = "선장", title = "정원 초과입니다", hp = 66000, dmg = 92, rest = 1, spd = 82, xp = 380, h = 104, w = 50, moves = ARR({[0] = "swipe", "charge", "slam", ("anchor")}, 4), look = "skipper", sig = ARR({[0] = "turn", ("broadside")}, 2), style = "배를 기울이고 닻을 던진다. 항해사와 번갈아 친다"}, _K[18])
_M.D.BOSSES.navigator = OBJ({name = "항해사", title = "항로를 벗어났습니다", hp = 50000, dmg = 80, rest = 1, spd = 92, xp = 320, h = 94, w = 40, roam = "keeper", moves = ARR({[0] = "volley", "swipe", ("flare")}, 3), look = "navigator", sig = ARR({[0] = "star", ("fog")}, 2), style = "멀리서 신호탄을 쏜다. 혼자 남으면 거칠어진다"}, _K[19])
Object_assign(_M.D.BOSS_MOVES, OBJ({sink = OBJ({name = "잠수", say = "밑에서 보자.", wind = 0.7, rec = 1.7, cd = 11, dmg = 0.75, n = 2, v = 330, first = 1, next = 0.6, warn = 0.8, r = 58, stun = 2.4}, _K[20]), burst = OBJ({name = "관 터뜨리기", say = "물 들어온다!", wind = 0.9, rec = 1.1, cd = 13, dmg = 0.6, n = 5, gap = 105, step = 0.24, warn = 0.85, r = 40}, _K[21]), turn = OBJ({name = "급선회", say = "꽉 잡으세요.", wind = 0.7, rec = 0.4, cd = 12, dmg = 0, dur = 3.4}, _K[22]), broadside = OBJ({name = "일제 사격", say = "우현, 전부.", wind = 0.9, rec = 1.2, cd = 14, dmg = 0.6, n = 7, step = 0.2, warn = 0.9, r = 44}, _K[23]), star = OBJ({name = "신호탄 셋", say = "위치 표시.", wind = 0.6, rec = 0.9, cd = 10, dmg = 0.55, n = 3, step = 0.5, warn = 0.85, r = 40}, _K[23]), fog = OBJ({name = "연막", say = "앞이 안 보이지?", wind = 0.6, rec = 0.6, cd = 16, dmg = 0, dark = 3.2}, _K[24]), anchor = OBJ({own = 1, name = "닻 던지기", say = "닻 내려!", wind = 0.75, rec = 1, dmg = 0.7, min = 120, out = 0.75, far = 400}, _K[25]), flare = OBJ({own = 1, name = "조명탄", say = "저기다.", wind = 0.6, rec = 0.8, dmg = 0.55, n = 2, gap = 90, warn = 0.75, r = 36, min = 90}, _K[26])}, _K[27]))
Object_assign(_M.D.LORE, OBJ({drowned = "물 밑에 엎드려 발목을 기다린다. 잡히면 점프로 떨친다.", hanger = "천장 전선에 매달려 있다. 바닥의 그림자가 먼저 보인다.", sump = _M.D.BOSSES.sump.style, skipper = _M.D.BOSSES.skipper.style, navigator = _M.D.BOSSES.navigator.style}, _K[28]))
_M.D.BHAB.sump = ARR({[0] = "퇴근 사이렌", ("“벌써 시간이 됐나.”")}, 2)
_M.D.BHAB.skipper = ARR({[0] = "승선 종", ("“어서 오십시오, 손님.”")}, 2)
_M.D.BHAB.navigator = ARR({[0] = "승선 종", ("“출항 시각입니다.”")}, 2)
_M.D.NORTH = OBJ({head = "강 건너에서", call = "“여기 북쪽. 백서른한 명 살아 있다. 식량은 열흘 치. 다리는 끊겼고 배는 묶였다. 듣고 있으면 대답해라.”", hajun = "지우가 라디오 앞에서 먼저 일어났다. “아저씨, 배달할 데가 또 있는 거죠?” 백서른한 건. 주소는 강 건너.", soyul = "윤서 씨가 아기를 안고 말했다. “저 사람들도 구급차를 기다렸을 거예요.” 이번에는 내가 먼저 출발한다.", taesik = "끊은 다리는 순서를 안다. 어디를 먼저 무너뜨렸는지 내가 안다. 그러니 어디부터 놓아야 하는지도 안다.", ["end"] = "셋이 한 은신처에 모였다. 이제 둘이 함께 나가고, 싸우다 언제든 바꿀 수 있다."}, _K[29])
Object_assign(_M.D.STORY.hajun, OBJ({tunnel = "집수정 바닥에서 배달 상자 하나를 건졌다. 받는 곳은 북쪽 대피소 학교. 물에 젖었지만 테이프는 멀쩡하다. 이런 건 꼭 도착한다.", pier = "승객 명단 끝에 연필로 적힌 이름이 있었다. 건너간 사람 열둘. 구명정이 하나 비어 있던 까닭이다."}, _K[12]))
Object_assign(_M.D.STORY.soyul, OBJ({tunnel = "펌프 뒤에 구급함이 열려 있었다. 붕대는 없고 쪽지만 남았다. ‘아이부터 건넜음. 고맙다는 말은 북쪽에서.’", pier = "선장은 끝까지 인원을 셌다. 나도 그 버릇을 안다. 명단을 접어 넣었다. 이번에는 맞는 숫자로 끝내고 싶다."}, _K[12]))
Object_assign(_M.D.STORY.taesik, OBJ({tunnel = "강철 케이블은 내가 고른 규격이었다. 끊을 때 쓴 도면에 그대로 적혀 있다. 이번에는 거꾸로 읽으면 된다.", pier = "배 엔진을 뜯어내며 생각했다. 다리를 끊은 날에도 이 배는 불을 켜고 있었다. 누군가 건널 수 있게."}, _K[12]))
_M.D.RECORD = OBJ({n = 5, tunnel = "“기록 하나. 송신탑 신호는 이쪽에서 보낸 게 아니다. 강을 건너왔다. 북쪽도 우리를 의심하고 있을 거다. 재현.”", pier = "“기록 둘. 배에 탄 사람들은 물리지 않았다. 노래를 듣고 난 뒤에 달라졌다. 라디오를 끈 방만 멀쩡했다. 재현.”"}, _K[30])
_M.D.NORTHMAP = OBJ({tunnel = OBJ({x = 1.2, y = 0.55}, _K[31]), pier = OBJ({x = 2.8, y = (-0.35)}, _K[31]), flats = OBJ({x = 4.1, y = 0.6, name = "고층 아파트", lock = 1}, _K[32]), school = OBJ({x = 5.3, y = (-0.3), name = "대피소 학교", lock = 1}, _K[32]), bridge = OBJ({x = 6.5, y = 0.35, name = "끊긴 다리", lock = 1}, _K[32])}, _K[33])
_M.D.BRIDGE = ARR({[0] = OBJ({name = "밧줄", big = "강철 케이블", zone = "tunnel", cost = OBJ({scrap = 14, parts = 8}, _K[34]), gain = "강을 건너는 데 드는 25초가 사라진다"}, _K[35]), OBJ({name = "발판", big = "배 엔진", zone = "pier", cost = OBJ({scrap = 18, parts = 10, cloth = 8}, _K[36]), gain = "이웃 자리 +2"}, _K[35]), OBJ({name = "도르래", lock = 1}, _K[37]), OBJ({name = "난간", lock = 1}, _K[37]), (OBJ({name = "완성", lock = 1}, _K[37]))}, 5)
_M.D.TAG = OBJ({cd = 2.4, inv = 0.7, m = 1.7, r = 150, regen = 0.007, max = 0.7, rest = 2}, _K[38])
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
local z, T_
z = _M.D.ZONES[i]
if (not T(z.p2)) then
do
return _M.zone0(p, i)
end
end
T_ = _M.E.tough(p, 1)
do
return Object_assign(OBJ({}, nil), z, OBJ({hpK = (z.hpK * T_[0]), dmgK = (z.dmgK * T_[1]), bhp = T_[0], bdmg = T_[1], time = (z.time - (LT(0, p.bridge) and 0 or _M.D.CROSS))}, _K[39]))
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
f0 = (OBJ({gun = "aim", blade = "sword", blunt = "might"}, _K[40]))[_M.D.CHARS[p.char].spec]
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
local p, b, out, was, near, air
if (((not T(self.mate)) or T(self.bench.dead)) or T(self.over)) then
do
return false
end
end
if ((not T(down)) and (not T(self:canTag()))) then
self:emit("deny", OBJ({k = "tag"}, _K[41]))
do
return false
end
end
p = self.pl
b = self.bench
out = OBJ({r = (T(down) and 0 or (p.hp / self.st.hp)), w = (p.wound / self.st.hp), cds = slice(p.cds), dead = (not (not T(down)))}, _K[42])
was = self.cp
if T(down) then
push(self.downs, was.char)
end
self.cp = self.mate
self.mate = was
self.bench = out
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
self:hitFoe(e, (self:wdmg() * (T(down) and 0.8 or _M.D.TAG.m)), OBJ({kx = (_M.sign((e.x - p.x)) * (T(down) and 320 or 90)), ky = ((T(e.launch) and (not T(e.ground))) and (-170) or (-60)), poise = (T(down) and 60 or 30), src = "echo", stun = (T(down) and 0.9 or 0.35)}, _K[43]))
end
end
end
end
self.stop = Mmax(self.stop, 0.05)
self:emit("tagIn", OBJ({c = self.cp.char, x = p.x, y = p.y, d = p.dir, down = (T(down) and 1 or 0), from = was.char}, _K[44]))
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
self:emit("heelWarn", OBJ({d = s.d}, _K[45]))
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
self:emit("heel", OBJ({d = d}, _K[45]))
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
self:emit("hangWarn", OBJ({x = e.x, y = e.y, id = e.id}, _K[46]))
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
self:emit("slam", OBJ({x = e.x, y = 0, r = 46, foe = 1}, _K[47]))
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
push(self.haz, OBJ({k = "tag", tk = k.tk, x = x, t = t, t0 = t, r = k.r, dmg = (self:bite(e) * k.dmg), by = e, n = 0}, _K[48]))
end
end
end
end
end}, _K[49]))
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
self.bench = OBJ({r = 1, w = 0, cds = ARR({[0] = 0, 0, (0)}, 3), dead = false}, _K[42])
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
return push(_t57, OBJ({id = _t56, k = "valve", x = self:freeX(120, (self.len - 120)), y = 0, w = 40, h = 70, used = 0, cd = 0}, _K[50]))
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
push(_t61, OBJ({id = _t60, k = "valve", x = x, y = 0, w = 40, h = 70, used = 0, cd = 0}, _K[50]))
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
ui = OBJ({text = text, n = n, warn = warn}, _K[51])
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
local p, b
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
b = self.bench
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
local _t67 = e.sig
if not T(_t67) then
_t67 = ARR({}, 0)
end
local _t65, _t66 = ITER(_t67), 0
while _t66 < _t65.n do
local s
s = _t65[_t66]
_t66 = _t66 + 1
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
local _t68, _t69 = ITER(self.shots), 0
while _t69 < _t68.n do
local s
s = _t68[_t69]
_t69 = _t69 + 1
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
self:emit("pairDown", OBJ({name = e.b.name, left = q.b.name, id = q.type}, _K[52]))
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
push(self.haz, OBJ({k = "cleave", tk = "anchor", x0 = (e.x + (e.dir * 30)), x = (e.x + (e.dir * 30)), d = e.dir, far = Mmin(k.far, Mmax(200, (Mabs(dx) + 90))), t = 0, dur = ((k.out * 2) + 0.15), dmg = (self:bite(e) * k.dmg), by = e}, _K[53]))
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
local _t70
if LT(0, s) then
_t70 = (self.arena + (w_ * (i + 0.5)))
else
_t70 = (self.len - (w_ * (i + 0.5)))
end
push(l, ARR({[0] = _t70, ((k.warn + (i * k.step)))}, 2))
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
e.mark = OBJ({x = e.x}, _K[54])
e.t = k.warn
self:tags(k, e, ARR({[0] = ARR({[0] = e.x, (k.warn)}, 2)}, 1))
self:emit("tele", OBJ({m = m, id = e.id, chain = 1}, _K[55]))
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
local _t71, _t72 = ITER(self.downs), 0
while _t72 < _t71.n do
local c
c = _t71[_t72]
_t72 = _t72 + 1
do
if (c ~= me.char) then
me.rest[c] = (me.day + _M.D.TAG.rest)
end
end
end
end
end
return _M
