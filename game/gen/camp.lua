-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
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
KEYS({"vending", "shelf", "box", "stashed", "locker", "car", "trash", "stash"}),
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
KEYS({"coat", "coat2", "pants", "skin", "hair", "scarf", "extra", "build"}),
KEYS({"name", "age", "was", "job", "look", "hi", "say", "aid"}),
KEYS({"okja", "dongsu", "seoyeon", "haneul", "cheol", "minjae"}),
KEYS({"kitchen", "farm", "rain", "clinic", "bench", "radio", "door", "bed"}),
KEYS({"name", "desc", "listen"}),
KEYS({"here", "ask", "song", "quiet"}),
KEYS({"name", "label", "on", "say"}),
KEYS({"name", "a", "b", "done", "bad", "st", "note", "log"}),
KEYS({"fin"}),
KEYS({"hajun", "soyul", "taesik"}),
KEYS({"name", "time", "sp", "label", "tier"}),
KEYS({"habit", "gbox", "gdoor", "ghurt", "gwall"}),
KEYS({"k", "m", "w", "s"}),
KEYS({"scrap"}),
KEYS({"k", "d"}),
KEYS({"sat"}),
KEYS({"hyd"}),
KEYS({"q", "a", "b"}),
KEYS({"t", "c"}),
KEYS({"f", "t", "gift"}),
KEYS({"id", "n", "need", "hp", "t", "on", "done", "bad"}),
KEYS({"lock"}),
KEYS({"elite"}),
KEYS({"t", "st", "id"}),
KEYS({"k", "x", "y"}),
KEYS({"x", "y", "n"}),
KEYS({"s", "x", "y"}),
KEYS({"x", "y", "r"}),
KEYS({"s"}),
KEYS({"who", "x", "y"}),
KEYS({"placeCamp", "load01", "heavy", "slowK", "addGrub", "tossGrub", "eatPocket", "habit", "goalWin", "goalAct", "stepCamp"}),
KEYS({"k", "n", "x", "y"}),
KEYS({"x", "y", "vx", "vy", "kind", "g", "t"}),
KEYS({"x", "y"}),
KEYS({"zi", "gear", "mats", "day"}),
KEYS({"ok", "n"}),
KEYS({"ok", "bad"})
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
_M.D.TOUGH = ARR({[0] = 1.15, (1.25)}, 2)
_M.F1 = function(name, d, desc, eat)
return OBJ({name = name, d = d, desc = desc, eat = eat}, _K[1])
end
_M.D.GRUB = OBJ({ramen = _M.F1("라면", 0, "체력 10%, 포만 +15", OBJ({heal = 0.1, sat = 15}, _K[2])), kimchi = _M.F1("김치", 9, "40초 동안 공격 +12%", OBJ({st = OBJ({atk = 0.12}, _K[3]), t = 40, sat = 8}, _K[4])), ham = _M.F1("통조림 햄", 0, "체력 16%, 포만 +20", OBJ({heal = 0.16, sat = 20}, _K[2])), egg = _M.F1("계란", 4, "체력 8%, 포만 +10", OBJ({heal = 0.08, sat = 10}, _K[2])), rice = _M.F1("즉석밥", 0, "체력 12%, 포만 +25", OBJ({heal = 0.12, sat = 25}, _K[2])), tuna = _M.F1("참치캔", 0, "체력 12%, 포만 +15", OBJ({heal = 0.12, sat = 15}, _K[2])), coffee = _M.F1("캔커피", 0, "45초 동안 이동 +14%", OBJ({st = OBJ({spd = 0.14}, _K[5]), t = 45, hyd = 15}, _K[6])), choco = _M.F1("초코바", 0, "40초 동안 공격 속도 +15%", OBJ({st = OBJ({aspd = 0.15}, _K[7]), t = 40, sat = 8}, _K[4])), milk = _M.F1("딸기우유", 3, "깊은 상처를 없앤다, 수분 +25", OBJ({wound = 1, heal = 0.05, hyd = 25}, _K[8])), mre = _M.F1("전투식량", 0, "체력 28%, 포만 +35", OBJ({heal = 0.28, sat = 35}, _K[2])), lettuce = _M.F1("상추", 4, "체력 6%, 수분 +10", OBJ({heal = 0.06, hyd = 10}, _K[9]))}, _K[10])
_M.D.GRUBZ = OBJ({alley = OBJ({ramen = 4, egg = 3, milk = 3, kimchi = 2, choco = 1}, _K[11]), mart = OBJ({ham = 3, rice = 3, tuna = 3, kimchi = 3, egg = 2, ramen = 2}, _K[12]), metro = OBJ({coffee = 4, choco = 4, tuna = 2, milk = 1}, _K[13]), hospital = OBJ({rice = 3, milk = 3, coffee = 2, egg = 2, choco = 1}, _K[14]), police = OBJ({mre = 4, coffee = 3, ham = 2, ramen = 2}, _K[15]), tower = OBJ({mre = 4, choco = 3, coffee = 3, tuna = 1}, _K[16])}, _K[17])
_M.D.GRUBC = OBJ({vending = 0.7, shelf = 0.5, box = 0.24, stashed = 0.9, locker = 0.2, car = 0.25, trash = 0.08, stash = 0.3}, _K[18])
_M.D.PAIRS = ARR({[0] = ARR({[0] = "ramen", "kimchi", "국룰", OBJ({hpPct = 0.08}, _K[19]), ("체력 +8%")}, 5), ARR({[0] = "ramen", "egg", "계란 탁", OBJ({atk = 0.05}, _K[3]), ("공격 +5%")}, 5), ARR({[0] = "rice", "ham", "밥도둑", OBJ({armor = 0.04}, _K[20]), ("피해 감소 +4%")}, 5), ARR({[0] = "rice", "tuna", "참치마요", OBJ({spd = 0.05}, _K[5]), ("이동 +5%")}, 5), ARR({[0] = "rice", "kimchi", "집밥", OBJ({streg = 0.15}, _K[21]), ("기력 회복 +15%")}, 5), ARR({[0] = "coffee", "choco", "야근 세트", OBJ({aspd = 0.07}, _K[7]), ("공격 속도 +7%")}, 5), ARR({[0] = "choco", "milk", "간식 시간", OBJ({luck = 0.1}, _K[22]), ("행운 +10%")}, 5), ARR({[0] = "ham", "egg", "아침 정식", OBJ({stam = 16}, _K[23]), ("기력 +16")}, 5), ARR({[0] = "mre", "choco", "행군 식량", OBJ({bag = 5}, _K[24]), ("가방 +5")}, 5), ARR({[0] = "mre", "coffee", "불침번", OBJ({crit = 0.05}, _K[25]), ("치명타 +5%")}, 5), ARR({[0] = "ham", "lettuce", "한 쌈", OBJ({leech = 1}, _K[26]), ("처치 회복 +1")}, 5), (ARR({[0] = "tuna", "lettuce", "샐러드", OBJ({cdr = 0.05}, _K[27]), ("재사용 -5%")}, 5))}, 12)
_M.C1 = function(name, k, need, mats, sat, hyd, st, desc, share)
return OBJ({name = name, k = k, need = need, mats = mats, sat = sat, hyd = hyd, st = st, desc = desc, share = share}, _K[28])
end
_M.D.DISH = OBJ({porridge = _M.C1("묽은 죽", 0, OBJ({}, nil), OBJ({food = 2, water = 1}, _K[29]), 40, 25, OBJ({hpPct = 0.03}, _K[19]), "체력 +3%"), ramyun = _M.C1("라면 한 그릇", 0, OBJ({ramen = 1}, _K[30]), OBJ({water = 1}, _K[31]), 45, 20, OBJ({hpPct = 0.08}, _K[19]), "체력 +8%"), eggramyun = _M.C1("계란 라면", 0, OBJ({ramen = 1, egg = 1}, _K[32]), OBJ({water = 1}, _K[31]), 55, 20, OBJ({atk = 0.08, hpPct = 0.05}, _K[33]), "공격 +8% · 체력 +5%"), snack = _M.C1("커피와 초코바", 0, OBJ({coffee = 1, choco = 1}, _K[34]), OBJ({}, nil), 25, 30, OBJ({aspd = 0.08, spd = 0.05}, _K[35]), "공격 속도 +8% · 이동 +5%"), tunarice = _M.C1("참치 비빔밥", 1, OBJ({rice = 1, tuna = 1}, _K[36]), OBJ({food = 1}, _K[37]), 65, 15, OBJ({spd = 0.06, crit = 0.05}, _K[38]), "이동 +6% · 치명타 +5%"), hamegg = _M.C1("햄에그 정식", 1, OBJ({ham = 1, egg = 1}, _K[39]), OBJ({food = 1}, _K[37]), 65, 15, OBJ({aspd = 0.08, stam = 18}, _K[40]), "공격 속도 +8% · 기력 +18"), friedrice = _M.C1("김치볶음밥", 1, OBJ({rice = 1, kimchi = 1}, _K[41]), OBJ({food = 1}, _K[37]), 65, 10, OBJ({gun = 0.12, atk = 0.04}, _K[42]), "총 피해 +12% · 공격 +4%"), pudding = _M.C1("딸기우유 푸딩", 1, OBJ({milk = 1, egg = 1}, _K[43]), OBJ({food = 1}, _K[37]), 35, 40, OBJ({luck = 0.22}, _K[22]), "행운 +22%", 1), stew = _M.C1("김치찌개", 2, OBJ({kimchi = 1, ham = 1}, _K[44]), OBJ({water = 2, food = 1}, _K[45]), 75, 45, OBJ({hpPct = 0.14, armor = 0.03}, _K[46]), "체력 +14% · 피해 감소 +3%", 1), wrap = _M.C1("상추쌈", 2, OBJ({lettuce = 2, ham = 1}, _K[47]), OBJ({food = 1}, _K[37]), 60, 35, OBJ({leech = 2, hpPct = 0.06}, _K[48]), "처치 회복 +2 · 체력 +6%"), budae = _M.C1("부대찌개", 3, OBJ({ramen = 1, ham = 1, kimchi = 1}, _K[49]), OBJ({water = 2}, _K[31]), 95, 55, OBJ({atk = 0.1, hpPct = 0.1, armor = 0.03}, _K[50]), "공격 +10% · 체력 +10% · 피해 감소 +3%", 1), hotpot = _M.C1("전투식량 전골", 3, OBJ({mre = 1, kimchi = 1, rice = 1}, _K[51]), OBJ({water = 2}, _K[31]), 95, 50, OBJ({hpPct = 0.12, crit = 0.06, bag = 6}, _K[52]), "체력 +12% · 치명타 +6% · 가방 +6", 1)}, _K[53])
Object_assign(_M.D.FACILITIES, OBJ({kitchen = OBJ({name = "부엌", desc = ARR({[0] = "기본 요리 4가지", "요리 8가지", "요리 10가지", ("요리 12가지")}, 4), max = 3, cost = ARR({[0] = OBJ({scrap = 8, food = 3}, _K[54]), OBJ({scrap = 18, parts = 5}, _K[55]), (OBJ({scrap = 30, parts = 12}, _K[55]))}, 3)}, _K[56]), door = OBJ({name = "방벽", desc = ARR({[0] = "방어 0", "방어 +3", "방어 +6", ("방어 +10")}, 4), max = 3, cost = ARR({[0] = OBJ({scrap = 10, cloth = 4}, _K[57]), OBJ({scrap = 22, parts = 6}, _K[55]), (OBJ({scrap = 40, parts = 14}, _K[55]))}, 3)}, _K[56])}, _K[58]))
_M.D.FOLK = OBJ({okja = OBJ({name = "박옥자", age = 62, was = "분식집 사장", job = "kitchen", look = OBJ({coat = "#d85a7a", coat2 = "#fff0d8", pants = "#4a3a5a", skin = "#e8b088", hair = "#b8b0b4", scarf = "#ffe08a", extra = "pony", build = ARR({[0] = 0.86, 1.1, (1)}, 3)}, _K[59]), hi = "“불만 있으면 밥은 내가 하지. 떡은 없어도 솜씨는 있어.”", say = ARR({[0] = "“싱거우면 말해. 짜면 말하지 말고.”", "“가게 문 닫던 날 손님이 셋이었어. 다 어디 갔을까.”", ("“네 숟가락은 따로 뒀다. 꼭 돌아와서 써.”")}, 3), aid = "“밥 식는다! 얼른 끝내고 와!”"}, _K[60]), dongsu = OBJ({name = "최동수", age = 51, was = "열쇠공", job = "door", look = OBJ({coat = "#4f6a4a", coat2 = "#d8c08a", pants = "#3a342c", skin = "#c99468", hair = "#2c2620", scarf = "#c8a04a", extra = "cap", build = ARR({[0] = 0.98, 1.12, (1.1)}, 3)}, _K[59]), hi = "“여는 건 자신 있소. 그러니 못 열게 하는 법도 알지.”", say = ARR({[0] = "“경첩이 우는 문은 배신을 안 하오.”", "“딸애 집 열쇠가 아직 주머니에 있소.”", ("“이 문은 당신이 두드릴 때만 열리오.”")}, 3), aid = "“다리 묶었소! 지금이오!”"}, _K[60]), seoyeon = OBJ({name = "윤서연", age = 29, was = "간호사", job = "clinic", look = OBJ({coat = "#9fd8e0", coat2 = "#ffffff", pants = "#3a4a6a", skin = "#f0c4a0", hair = "#3a2a3a", scarf = "#5ab0c0", extra = "pony", build = ARR({[0] = 0.92, 0.88, (0.84)}, 3)}, _K[59]), hi = "“붕대 감는 거, 저보다 못하시네요. 들어가도 되죠?”", say = ARR({[0] = "“상처는 숨기지 마세요. 냄새로 알아요.”", "“병동에 불을 켜 두고 나왔어요. 누가 볼까 봐.”", ("“이제 저도 여기 환자 명단에 이름 적을래요.”")}, 3), aid = "“숨 쉬어요! 아직 버틸 수 있어요!”"}, _K[60]), haneul = OBJ({name = "이하늘", age = 24, was = "원예학과 학생", job = "farm", look = OBJ({coat = "#7fc45a", coat2 = "#f4e06a", pants = "#4a5a7a", skin = "#e8b890", hair = "#5a3a24", scarf = "#ff9a5a", extra = "cap", build = ARR({[0] = 0.94, 0.9, (0.9)}, 3)}, _K[59]), hi = "“씨앗 있어요. 상추, 고추, 토마토. 흙만 있으면 돼요.”", say = ARR({[0] = "“오늘 싹이 셋 났어요. 이름도 지었어요.”", "“졸업 과제가 ‘옥상에서 살아남기’였어요. 진짜로요.”", ("“봄까지만 버티면, 여긴 정원이 돼요.”")}, 3), aid = "“이거 먹고 힘내요! 우리 밭에서 난 거예요!”"}, _K[60]), cheol = OBJ({name = "오철", age = 38, was = "전파사 주인", job = "radio", look = OBJ({coat = "#5a5fae", coat2 = "#ffb84a", pants = "#2c2c3a", skin = "#d8a47a", hair = "#1f1c26", scarf = "#ffb84a", extra = "cap", build = ARR({[0] = 1, 1, (0.96)}, 3)}, _K[59]), hi = "“당신 방송 들었습니다. 잡음이 심하던데, 고쳐 드리죠.”", say = ARR({[0] = "“이 주파수, 매일 같은 시간에 누가 숨을 쉽니다.”", "“고장 난 건 버리는 게 아니라 아직 안 고친 겁니다.”", ("“이제 북쪽까지 들립니다. 당신 목소리요.”")}, 3), aid = "“출력 최대! 귀 막으세요!”"}, _K[60]), minjae = OBJ({name = "강민재", age = 22, was = "배달 아르바이트", job = "bench", look = OBJ({coat = "#e0563a", coat2 = "#2a2a34", pants = "#2a2a34", skin = "#e8b68c", hair = "#2a2028", scarf = "#ffffff", extra = "cap", build = ARR({[0] = 0.97, 0.94, (0.92)}, 3)}, _K[59]), hi = "“오토바이만 고치면 뭐든 구해 옵니다. 진짜로.”", say = ARR({[0] = "“리뷰 별 다섯 개 부탁드려요. 농담이에요.”", "“골목은 제가 형보다 잘 알걸요.”", ("“여기 주소 외웠어요. 우리 집이니까.”")}, 3), aid = "“배달 왔습니다! 받으세요!”"}, _K[60])}, _K[61])
_M.D.WORK = OBJ({kitchen = "요리 효과 +15%", farm = "매일 식량 +1", rain = "매일 물 +1", clinic = "이틀에 붕대 1개", bench = "매일 고철 +2", radio = "청취자 +1, 습격 날짜를 안다", door = "방어 +3", bed = "이웃 모두의 마음이 조금 더 는다"}, _K[62])
_M.D.SAY = OBJ({here = OBJ({name = "“우리 여기 있어요.”", desc = "오늘 밤 누군가 문을 두드린다. 습격 위협 +2", listen = 2}, _K[63]), ask = OBJ({name = "“남는 물자 있습니까.”", desc = "듣는 사람이 많을수록 물자가 온다", listen = 1}, _K[63]), song = OBJ({name = "노래 한 곡", desc = "이웃들의 마음이 풀린다. 청취자 +4, 습격 위협 +1", listen = 4}, _K[63]), quiet = OBJ({name = "조용히 듣기만 한다", desc = "습격 위협 -2. 다시 뽑기 1개를 얻을 때도 있다", listen = 0}, _K[63])}, _K[64])
_M.D.HABIT = OBJ({alley = OBJ({name = "1+1 행사 방송", label = "방송 켜기", on = "감염자들이 계산대 앞에 줄을 섰다", say = ARR({[0] = "…영수증", "…1+1", ("…봉투요")}, 3)}, _K[65]), mart = OBJ({name = "마감 할인 종", label = "종 울리기", on = "마감 할인이다. 모두 줄을 섰다", say = ARR({[0] = "…반값", "…줄 서요", ("…마지막")}, 3)}, _K[65]), metro = OBJ({name = "도착 안내음", label = "안내음 틀기", on = "열차가 들어온다. 모두 노란 선 뒤에 섰다", say = ARR({[0] = "…막차", "…내려요", ("…환승")}, 3)}, _K[65]), hospital = OBJ({name = "번호표 호출기", label = "번호 부르기", on = "번호를 불렀다. 모두 창구로 간다", say = ARR({[0] = "…내 차례", "…37번", ("…보호자")}, 3)}, _K[65]), police = OBJ({name = "집합 호루라기", label = "호루라기 불기", on = "집합이다. 모두 한 줄로 섰다", say = ARR({[0] = "…번호", "…이상 무", ("…충성")}, 3)}, _K[65]), tower = OBJ({name = "퇴근 종", label = "퇴근 종 치기", on = "퇴근이다. 모두 출구에 줄을 섰다", say = ARR({[0] = "…퇴근", "…수고", ("…먼저 갑니다")}, 3)}, _K[65])}, _K[17])
_M.D.GOAL = OBJ({hajun = OBJ({name = "깨지는 물건", a = "소포를 찾아라", b = "받는 집에 두고 와라", done = "배달 완료", bad = "소포가 부서졌다", st = OBJ({spd = 0.02}, _K[5]), note = "세 번 맞으면 부서진다", log = ARR({[0] = "받는 사람: 302호. 문틈으로 쪽지가 나왔다. ‘고맙습니다. 아직 셋이 살아요.’", "받는 사람: 옥상. 상자 안에서 아기 신발이 나왔다. 다행히 맞았다고 한다.", ("오늘로 미배송 0건. 휴대폰에 그렇게 적고 한참 들여다보았다.")}, 3)}, _K[66]), soyul = OBJ({name = "구조 요청", a = "다친 사람을 찾아라", b = "업고 빠져나가라", done = "구조 완료", bad = "시간이 다 됐다", st = OBJ({leech = 0.5}, _K[26]), note = "업으면 느려지고, 시간이 흐른다", log = ARR({[0] = "업힌 사람이 물었다. “몇 분 걸려요?” 이번에는 숫자를 말하지 않았다. “가요, 지금.”", "이송 기록을 다시 쓰기 시작했다. 시각, 상태, 이름. 이름은 꼭 묻는다.", ("“7분 걸렸네요.” 업힌 사람이 웃었다. 나는 조금 울었다.")}, 3)}, _K[66]), taesik = OBJ({name = "막힌 벽", a = "금 간 벽을 부숴라", b = "벽이 하나 남았다", done = "길을 냈다", bad = "", st = OBJ({fin = 0.03}, _K[67]), note = "벽이 무너지면 가까운 적이 깔린다", log = ARR({[0] = "벽 너머에 아이 그림이 있었다. 다리 위에 사람 하나가 서 있었다.", "무너뜨릴 때마다 순서를 센다. 이번에는 사람을 먼저 세었다.", ("동네 사람들이 내가 낸 길에 이름을 붙였다. ‘태식로’. 민망해서 지우라고 했다.")}, 3)}, _K[66])}, _K[68])
_M.D.GOALN = ARR({[0] = 1, 3, (6)}, 3)
Object_assign(_M.D.CONTAINERS, OBJ({habit = OBJ({name = "스피커", time = 0.35, sp = "habit", label = "켜기", tier = 1}, _K[69]), gbox = OBJ({name = "깨지는 소포", time = 0.5, sp = "goal", label = "소포 들기", tier = 2}, _K[69]), gdoor = OBJ({name = "받는 집", time = 0.7, sp = "goal", label = "문 앞에 두기", tier = 2}, _K[69]), ghurt = OBJ({name = "다친 사람", time = 1.2, sp = "goal", label = "업기", tier = 2}, _K[69]), gwall = OBJ({name = "금 간 벽", time = 1.3, sp = "goal", label = "부수기", tier = 2}, _K[69])}, _K[70]))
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
local _t5, _t6 = ITER(_M.at(p, w_)), 0
while _t6 < _t5.n do
local f
f = _t5[_t6]
_t6 = _t6 + 1
do
if LE(1, f.m) then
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
local _t7, _t8 = ITER(p.folk), 0
while _t8 < _t7.n do
local o
o = _t7[_t8]
_t8 = _t8 + 1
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
push(p.folk, OBJ({k = k, m = 3, w = (TN(LEN(_M.at(p, j))) and "" or j), s = 0}, _K[71]))
p.met[k] = 1
p.guest = ""
do
return true
end
end
_M.E.defence = function(p)
return ((((ARR({[0] = 0, 3, 6, (10)}, 4))[p.fac.door] + (_M.E.workMul(p, "door") * 3)) + Mfloor((p.lv / 5))) + (T(p.bar) and 3 or 0))
end
_M.E.cleared = function(p)
local n
n = 0
do
local _t9, _t10 = ITER(_M.D.ZONES), 0
while _t10 < _t9.n do
local z
z = _t9[_t10]
_t10 = _t10 + 1
do
if T(p.zones[z.id].boss) then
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
return Mmax(1, (((2 + (_M.E.cleared(p) * 2)) + Mmin(5, p.raid.n)) + ((p.said == "here") and 2 or ((p.said == "song") and 1 or ((p.said == "quiet") and (-2) or 0)))))
end
_M.E.raidKnown = function(p)
return ((LE(1, p.fac.radio) or LT(0, _M.E.workMul(p, "radio"))) or LE(p.raid.d, 1))
end
_M.E.barricade = function(p)
if (T(p.bar) or (not T(_M.E.canPay(p, OBJ({scrap = 4}, _K[72]))))) then
do
return false
end
end
_M.E.pay(p, OBJ({scrap = 4}, _K[72]))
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
local _t14 = p.larder
local _t13 = k
local _t12
if (d ~= nil) then
_t12 = d
else
local _t11
if T(_M.D.GRUB[k].d) then
_t11 = (p.day + _M.D.GRUB[k].d)
else
_t11 = 0
end
_t12 = _t11
end
return push(_t14, OBJ({k = _t13, d = _t12}, _K[73]))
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
local _t15 = Object_keys(c.need)
for _t16 = 0, _t15.n - 1 do
local k = _t15[_t16]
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
local _t17 = Object_keys(c.need)
for _t18 = 0, _t17.n - 1 do
local k = _t17[_t18]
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
local _t19, _t20 = ITER(p.folk), 0
while _t20 < _t19.n do
local f
f = _t19[_t20]
_t20 = _t20 + 1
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
if (LE(100, p.sat) or (not T(_M.E.canPay(p, OBJ({food = 1}, _K[37]))))) then
do
return false
end
end
_M.E.pay(p, OBJ({food = 1}, _K[37]))
_M.fillUp(p, OBJ({sat = 18}, _K[74]))
do
return true
end
end
_M.E.sip = function(p)
if (LE(100, p.hyd) or (not T(_M.E.canPay(p, OBJ({water = 1}, _K[31]))))) then
do
return false
end
end
_M.E.pay(p, OBJ({water = 1}, _K[31]))
_M.fillUp(p, OBJ({hyd = 22}, _K[75]))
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
local _t21, _t22 = ITER(_M.EDGE), 0
while _t22 < _t21.n do
local e
e = _t21[_t22]
_t22 = _t22 + 1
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
push(out, OBJ({q = q, a = e[0], b = e[1]}, _K[76]))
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
local _t23, _t24 = ITER(order), 0
while _t24 < _t23.n do
local i
i = _t23[_t24]
_t24 = _t24 + 1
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
local _t25, _t26 = ITER(order), 0
while _t26 < _t25.n do
local i
i = _t25[_t26]
_t26 = _t26 + 1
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
local _t29 = last
if T(_t29) then
_t29 = find(_M.D.PAIRS, function(x)
local _t28 = (not includes(own, x))
if _t28 then
local _t27 = ((x[0] == last) and _M.E.grubN(p, x[1]))
if not T(_t27) then
_t27 = ((x[1] == last) and _M.E.grubN(p, x[0]))
end
_t28 = _t27
end
return _t28
end)
end
q = _t29
end
if T(q) then
do
local _t30
if (q[0] == last) then
_t30 = q[1]
else
_t30 = q[0]
end
take(_t30)
end
do break end
end
q = find(_M.D.PAIRS, function(x)
local _t31 = ((not includes(own, x)) and _M.E.grubN(p, x[0]))
if T(_t31) then
_t31 = _M.E.grubN(p, x[1])
end
return _t31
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
local _t32, _t33 = ITER(_M.E.pairsOf(p)), 0
while _t33 < _t32.n do
local o
o = _t32[_t33]
_t33 = _t33 + 1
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
add_(OBJ({luck = 0.04}, _K[22]), r)
end
if LE(10, p.listen) then
add_(OBJ({luck = 0.05}, _K[22]), 1)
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
local R, L, say, F, fo, wa, b, s, rot, ok, free
R = Mrandom
L = ARR({}, 0)
say = function(t, c)
return push(L, OBJ({t = t, c = OR(c, 0)}, _K[77]))
end
F = p.fac
p.day = p.day + 1
p.sat = Mmax(0, (p.sat - 26))
p.hyd = Mmax(0, (p.hyd - 28))
fo = (F.farm + _M.E.workMul(p, "farm"))
wa = (F.rain + _M.E.workMul(p, "rain"))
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
local _t34, _t35 = ITER(p.folk), 0
while _t35 < _t34.n do
local f
f = _t34[_t35]
_t35 = _t35 + 1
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
local _t36, _t37 = ITER(gone), 0
while _t37 < _t36.n do
local f
f = _t36[_t37]
_t37 = _t37 + 1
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
local _t38, _t39 = ITER(p.folk), 0
while _t39 < _t38.n do
local f
f = _t38[_t39]
_t39 = _t39 + 1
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
local _t40, _t41 = ITER(p.folk), 0
while _t41 < _t40.n do
local q
q = _t40[_t41]
_t41 = _t41 + 1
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
local _t42, _t43 = ITER(p.folk), 0
while _t43 < _t42.n do
local f
f = _t42[_t43]
_t43 = _t43 + 1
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
free = filter(Object_keys(_M.D.FOLK), function(k)
return (not T(_M.has_(p, k)))
end)
if (((TN(LEN(free)) and LE(1, p.stats.runs)) and (not T(p.guest))) and ((p.said == "here") or LT(R(), ((0.22 + Mmin(0.2, (p.listen * 0.01))) + (TN(LEN(p.folk)) and 0 or 0.25))))) then
p.guest = free[I0((R() * LEN(free)))]
end
p.said = ""
p.hungry = (LT(p.sat, 30) or LT(p.hyd, 30))
p.report = L
end
_M.E.folkTalk = function(p)
do
local _t44, _t45 = ITER(p.folk), 0
while _t45 < _t44.n do
local f
f = _t44[_t45]
_t45 = _t45 + 1
do
local n
n = (LE(5, f.m) and 3 or (LE(4.2, f.m) and 2 or (LE(3.5, f.m) and 1 or 0)))
if LT(OR(f.s, 0), n) then
f.s = (OR(f.s, 0) + 1)
do
return OBJ({f = f, t = _M.D.FOLK[f.k].say[(f.s - 1)], gift = (f.s == 3)}, _K[78])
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
local dead, gl, r
p.dish = ""
dead = (how == "dead")
do
local _t46 = sack.grub
if not T(_t46) then
_t46 = ARR({}, 0)
end
gl = filter(_t46, function(g, i)
return ((not dead) or (MOD(i, 5) < 2))
end)
end
r = _M.settle0(p, sack, how)
do
local _t47, _t48 = ITER(gl), 0
while _t48 < _t47.n do
local k
k = _t47[_t48]
_t48 = _t48 + 1
do
_M.E.addGrubTo(p, k)
end
end
end
r.grub = gl
do
local _t49 = sack.grub
if not T(_t49) then
_t49 = ARR({}, 0)
end
r.grubLost = (LEN(_t49) - LEN(gl))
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
local _t50 = self.grub
if not T(_t50) then
_t50 = ARR({}, 0)
end
s.grub = slice(_t50)
end
do
return s
end
end
_M.pickW = function(R, t)
local s, r
s = 0
do
local _t51 = Object_keys(t)
for _t52 = 0, _t51.n - 1 do
local k = _t51[_t52]
do
s = (s + t[k])
end
end
end
r = (R() * s)
do
local _t53 = Object_keys(t)
for _t54 = 0, _t53.n - 1 do
local k = _t53[_t54]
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
local _t55, _t56 = ITER(self:spread((T(self.first) and 1 or 3), function(a)
return ((a.kind == "fight") or (a.kind == "elite"))
end)), 0
while _t56 < _t55.n do
local q
q = _t55[_t56]
_t56 = _t56 + 1
do
self:into(q, function()
return self:addCont(X(), 0, "habit")
end)
end
end
end
if (T(self.first) or T(self.deep)) then
do return end
end
c = p.char
do
self.goal = OBJ({id = c, n = 0, need = ((c == "taesik") and 2 or 1), hp = 3, t = 95, on = false, done = false, bad = false}, _K[79])
local _t57 = self.goal
G = _t57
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
put(l[1], "gdoor", OBJ({lock = true}, _K[80]))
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
local _t58 = l[1]
if not T(_t58) then
_t58 = l[0]
end
put(_t58, "gwall")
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
e = self:spawn((LT(2, self.zi) and "runner" or "walker"), _M.clamp(self:freeX(200, (self.len - 200)), 200, (self.len - 200)), 0, OBJ({elite = true}, _K[81]))
e.me = 1
do
e.max = Mround((e.max * 1.35))
local _t59 = e.max
e.hp = _t59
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
local _t60 = Object_keys(self.bag)
for _t61 = 0, _t60.n - 1 do
local m = _t60[_t61]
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
local _t63 = k
local _t62
if T(_M.D.GRUB[k].d) then
_t62 = (self.p.day + _M.D.GRUB[k].d)
else
_t62 = 0
end
self.p.pocket[i] = OBJ({k = _t63, d = _t62}, _K[73])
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
push(p.buffs, OBJ({t = e.t, st = e.st, id = "grub"}, _K[82]))
end
self.p.sat = _M.clamp((self.p.sat + OR(e.sat, 0)), 0, 100)
self.p.hyd = _M.clamp((self.p.hyd + OR(e.hyd, 0)), 0, 100)
self.p.hungry = (LT(self.p.sat, 30) or LT(self.p.hyd, 30))
self:refresh()
self:emit("ate", OBJ({k = g.k, x = p.x, y = p.y}, _K[83]))
do
return f
end
end, habit = function(self, c)
local H, s, i
H = _M.D.HABIT[self.z.id]
s = (LT((self.len / 2), c.x) and (-1) or 1)
i = 0
do
local _t64, _t65 = ITER(sort(filter(self.foes, function(q)
return ((((not T(q.dead)) and (not T(q.boss))) and (not LT(0, q.charm))) and (not LT(0, q.down)))
end), function(a, b)
return (Mabs((a.x - c.x)) - Mabs((b.x - c.x)))
end)), 0
while _t65 < _t64.n do
local e
e = _t64[_t65]
_t65 = _t65 + 1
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
self:emit("habit", OBJ({x = c.x, y = c.y, n = i}, _K[84]))
end, goalWin = function(self)
local G
G = self.goal
if (((not T(G)) or T(G.done)) or T(G.bad)) then
do return end
end
G.done = true
self:emit("goal", OBJ({s = _M.D.GOAL[G.id].done, x = self.pl.x, y = self.pl.y}, _K[85]))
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
local _t66, _t67 = ITER(self.rooms), 0
while _t67 < _t66.n do
local q
q = _t66[_t67]
_t67 = _t67 + 1
do
do
local _t70
if (q == self.room) then
_t70 = self.conts
else
_t70 = q.conts
end
local _t68, _t69 = ITER(_t70), 0
while _t69 < _t68.n do
local a
a = _t68[_t69]
_t69 = _t69 + 1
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
self:emit("goal", OBJ({s = _M.D.GOAL.hajun.b, x = p.x, y = p.y}, _K[85]))
else
if (c.k == "gdoor") then
self:goalWin()
else
if (c.k == "ghurt") then
G.on = true
self:emit("goal", OBJ({s = _M.D.GOAL.soyul.b, x = p.x, y = p.y}, _K[85]))
else
G.n = G.n + 1
self:emit("slam", OBJ({x = c.x, y = 0, r = 230}, _K[86]))
self:noise(c.x, 420)
do
local _t71, _t72 = ITER(self.foes), 0
while _t72 < _t71.n do
local e
e = _t71[_t72]
_t72 = _t72 + 1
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
self:emit("goal", OBJ({s = _M.D.GOAL.taesik.b, x = p.x, y = p.y}, _K[85]))
end
end
end
end
end, stepCamp = function(self, dt)
local G, p, b
G = self.goal
p = self.pl
b = self.boss
do
local _t73, _t74 = ITER(self.foes), 0
while _t74 < _t73.n do
local e
e = _t73[_t74]
_t74 = _t74 + 1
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
self:emit("goalBad", OBJ({s = _M.D.GOAL.soyul.bad}, _K[87]))
end
end
if (((((self.zi == (LEN(_M.D.ZONES) - 1)) and (not T(self.deep))) and T(self.gate)) and T(b)) and (not T(b.dead))) then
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
local _t76 = self.aids
local _t75 = self.aidN
self.aidN = _t75 + 1
a = _t76[_t75]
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
push(p.buffs, OBJ({t = 20, st = OBJ({aspd = 0.2}, _K[7]), id = "aid"}, _K[82]))
else
if (j == "bench") then
self.p.mats.ammo = (self.p.mats.ammo + 16)
self.p.items.molotov = (self.p.items.molotov + 2)
push(p.buffs, OBJ({t = 20, st = OBJ({atk = 0.2}, _K[3]), id = "aid"}, _K[82]))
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
self:emit("aid", OBJ({who = a, x = p.x, y = p.y}, _K[88]))
end
end
end}, _K[89]))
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
if (T(r) and LT(self.R(), r)) then
local k, n
k = _M.pickW(self.R, _M.D.GRUBZ[self.z.id])
n = self:addGrub(k)
self:emit("grub", OBJ({k = k, n = n, x = c.x, y = c.y}, _K[90]))
end
end
_M.step0 = _M.P0.step
_M.P0.step = function(self, inp)
_M.step0(self, inp)
if (((not T(self.over)) and (not T(self.evt))) and (not LT(0, self.stop))) then
self:stepCamp((1 / 60))
end
end
_M.noise0 = _M.P0.noise
_M.P0.noise = function(self, x, r)
_M.noise0(self, x, (r * (ARR({[0] = 1, 1.2, (1.45)}, 3))[self:heavy()]))
end
_M.hurt0 = _M.P0.hurt
_M.P0.hurt = function(self, dmg, x, src, o)
local h, r, G
h = self.pl.hp
r = _M.hurt0(self, dmg, x, src, o)
G = self.goal
if (((((T(G) and (G.id == "hajun")) and T(G.on)) and (not T(G.done))) and (not T(G.bad))) and LT(self.pl.hp, (h - 0.5))) then
G.hp = G.hp - 1
if LE(G.hp, 0) then
G.bad = true
self:emit("goalBad", OBJ({s = _M.D.GOAL.hajun.bad}, _K[87]))
else
self:emit("crack", OBJ({x = self.pl.x, y = self.pl.y, n = G.hp}, _K[84]))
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
if (((T(e.me) and T(e.dead)) and (not T(was))) and T(self.p.grave)) then
local g
g = self.p.grave
self.p.grave = 0
do
local _t77, _t78 = ITER(g.gear), 0
while _t78 < _t77.n do
local q
q = _t77[_t78]
_t78 = _t78 + 1
do
push(self.drops, OBJ({x = e.x, y = (e.y - 30), vx = ((self.R() - 0.5) * 200), vy = (-360), kind = "gear", g = q, t = 0}, _K[91]))
end
end
end
do
local _t79 = Object_keys(g.mats)
for _t80 = 0, _t79.n - 1 do
local k = _t79[_t80]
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
self:emit("grave", OBJ({x = e.x, y = (e.y - 60)}, _K[92]))
end
end
_M.finish0 = _M.P0.finish
_M.P0.finish = function(self, how)
local p, k, full, sk, G, first, r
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
_M.finish0(self, how)
r = self.over
if (not T(r)) then
do return end
end
if T(full) then
r.full = OBJ({}, nil)
do
local _t81 = Object_keys(self.bag)
for _t82 = 0, _t81.n - 1 do
local m = _t81[_t82]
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
p.grave = OBJ({zi = self.zi, gear = gear, mats = r.lost, day = p.day}, _K[93])
r.grave = 1
end
if ((T(G) and T(G.done)) and (how == "extract")) then
local i
p.goals = (OR(p.goals, 0) + 1)
p.mats.parts = (p.mats.parts + 2)
p.mats.food = (p.mats.food + 2)
p.listen = p.listen + 1
r.goal = OBJ({ok = 1, n = p.goals}, _K[94])
i = indexOf(_M.D.GOALN, p.goals)
if LE(0, i) then
r.goal.log = _M.D.GOAL[G.id].log[i]
end
if (MOD(p.goals, 3) == 0) then
local l, a, g
l = ARR({}, 0)
do
local _t83 = Object_keys(_M.E.SLOTS)
for _t84 = 0, _t83.n - 1 do
local s = _t83[_t84]
do
do
local _t85 = Object_keys(_M.D[_M.E.SLOTS[s]])
for _t86 = 0, _t85.n - 1 do
local c = _t85[_t86]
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
r.goal = OBJ({ok = 0, bad = G.bad}, _K[95])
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
