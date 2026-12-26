-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"knife", "machete", "axe", "crowbar", "bat", "hammer", "pistol", "shotgun", "crossbow", "nailgun", "glock", "deagle", "mp5", "k1a", "k2", "m4", "ak47", "benelli", "k14", "k3", "m79"}),
KEYS({"lv", "name", "desc"}),
KEYS({"name", "color", "icon", "list", "perks"}),
KEYS({"blade", "blunt", "gun"}),
KEYS({"max", "dmg", "spec", "specDmg", "hit", "kill", "elite", "boss", "need"}),
KEYS({"gun", "ammo"}),
KEYS({"spec", "jobs", "trait", "start"}),
KEYS({"spec", "jobs", "trait"}),
KEYS({"t", "m", "pose"}),
KEYS({"t", "m", "pose", "fin"}),
KEYS({"name", "tip", "shoot", "steps"}),
KEYS({"name", "tip", "light", "steps"}),
KEYS({"name", "tip", "trick", "steps"}),
KEYS({"gunkata", "rite", "spook"}),
KEYS({"gun", "crit", "hpPct"}),
KEYS({"name", "tier", "color", "path", "move", "desc", "skill", "st", "next"}),
KEYS({"atk", "skl", "hpPct"}),
KEYS({"burn", "luck", "hpPct"}),
KEYS({"id", "wait", "m"}),
KEYS({"gun", "cdmg", "crit", "hpPct", "armor"}),
KEYS({"name", "tier", "color", "path", "twist", "tip", "desc", "skill", "st"}),
KEYS({"id", "m"}),
KEYS({"gun", "spd", "aspd", "hpPct", "armor"}),
KEYS({"id", "w", "max"}),
KEYS({"armor", "hpPct", "atk"}),
KEYS({"skl", "cdr", "hpPct"}),
KEYS({"id", "wall"}),
KEYS({"atk", "hpPct", "armor"}),
KEYS({"id", "take", "give", "t"}),
KEYS({"cdr", "skl", "hpPct", "armor"}),
KEYS({"gunner", "oath", "goblin", "sniper", "tempest", "paladin", "judge", "wrestler", "shaman"}),
KEYS({"runner", "scav", "medic", "toxic", "guard", "blaster", "phantomist", "racer", "tinker", "dealer", "surgeon", "savior", "plaguedoc", "immune", "castle", "jailer", "razer", "pyro"}),
KEYS({"name", "desc", "cd", "kind", "n", "mul"}),
KEYS({"name", "desc", "cd", "kind", "n", "r", "mul", "heal"}),
KEYS({"name", "desc", "cd", "kind", "mul", "r"}),
KEYS({"name", "desc", "cd", "kind", "dur", "mul"}),
KEYS({"name", "desc", "cd", "kind", "r", "dur", "mul", "cut", "regen"}),
KEYS({"name", "desc", "cd", "kind", "n", "dur", "r", "mul"}),
KEYS({"name", "desc", "cd", "kind", "r", "mul"}),
KEYS({"name", "desc", "cd", "kind", "dur", "r", "mul"}),
KEYS({"fanfire", "pillars", "wisps", "snipe", "bullethell", "sanct", "judgment", "toss", "guardian"}),
KEYS({"max", "mul", "cd", "tiers", "need"}),
KEYS({"name", "icon", "desc"}),
KEYS({"twin", "quick", "giant", "heavy", "long", "more", "pull", "mark", "root", "keen", "load", "blood", "shield", "shade", "spark"}),
KEYS({"rush", "patch", "smash", "fanfire", "vanish", "snare", "pillars", "stim", "flask", "wisps", "bash", "charge", "snipe", "bullethell", "sanct", "judgment", "toss", "guardian", "phantom", "overdrive", "sentry", "bribe", "surgery", "halo", "plague", "tame", "bulwark", "warden", "demolish", "napalm"}),
KEYS({"name", "icon", "color", "desc"}),
KEYS({"ward", "holy", "shadow", "drone", "spook", "powder"}),
KEYS({"max", "cost", "need", "key", "big"}),
KEYS({"name", "icon", "color", "tag", "nodes"}),
KEYS({"bladeD"}),
KEYS({"id", "name", "st", "desc"}),
KEYS({"aspd"}),
KEYS({"id", "name", "desc"}),
KEYS({"atk", "hpPct"}),
KEYS({"bluntD"}),
KEYS({"hp"}),
KEYS({"aspd", "fin"}),
KEYS({"gunD"}),
KEYS({"crit"}),
KEYS({"gunD", "bladeD", "bluntD"}),
KEYS({"armor"}),
KEYS({"spd"}),
KEYS({"sneak", "hush"}),
KEYS({"hpPct"}),
KEYS({"burn"}),
KEYS({"shock"}),
KEYS({"atk"}),
KEYS({"bag"}),
KEYS({"search"}),
KEYS({"sword", "might", "aim", "live", "shade", "element", "loot"}),
KEYS({"f"}),
KEYS({"roam", "moves", "style"}),
KEYS({"roam", "moves", "solid", "style"}),
KEYS({"own", "name", "say", "wind", "rec", "v", "dmg", "min"}),
KEYS({"own", "name", "say", "wind", "rec", "dmg", "min", "out", "far"}),
KEYS({"own", "name", "say", "wind", "rec", "dmg", "n", "gap", "fall", "r"}),
KEYS({"own", "name", "say", "wind", "rec", "dmg", "fuse", "daze"}),
KEYS({"own", "name", "say", "wind", "rec", "dmg", "lanes", "n", "step", "warn"}),
KEYS({"scan", "cleave", "fan", "flash", "beat"}),
KEYS({"name", "tiers", "unit", "per", "keys", "of"}),
KEYS({"foe", "boss", "arm", "wear", "uniq", "skill", "secret"}),
KEYS({"at", "name", "reroll"}),
KEYS({"at", "name", "tp"}),
KEYS({"at", "name", "gear"}),
KEYS({"at", "name", "st"}),
KEYS({"atk", "crit"}),
KEYS({"walker", "runner", "crawler", "spitter", "screamer", "bloater", "riot", "manager", "butcher", "driver", "nurse", "captain", "chorus"})
}
do
local _t1
if ((TYPEOF(G_module) ~= "undefined") and T(G_module.exports)) then
_t1 = G_require("./data.js")
else
_t1 = root.GD
end
_M.D = _t1
end
_M.D.CLS = OBJ({knife = "blade", machete = "blade", axe = "blade", crowbar = "blunt", bat = "blunt", hammer = "blunt", pistol = "gun", shotgun = "gun", crossbow = "gun", nailgun = "gun", glock = "gun", deagle = "gun", mp5 = "gun", k1a = "gun", k2 = "gun", m4 = "gun", ak47 = "gun", benelli = "gun", k14 = "gun", k3 = "gun", m79 = "gun"}, _K[1])
_M.D.CLASS = OBJ({blade = OBJ({name = "날붙이", color = "#ff5a72", icon = "swift", list = "식칼 · 정글도 · 소방도끼", perks = ARR({[0] = OBJ({lv = 3, name = "깊은 상처", desc = "때리면 피가 난다. 다섯 겹까지 쌓인다"}, _K[2]), OBJ({lv = 6, name = "급소를 안다", desc = "치명타 +8%, 치명 피해 +25%"}, _K[2]), (OBJ({lv = 10, name = "잔상 베기", desc = "마무리 타격이 40% 세기로 한 번 더 벤다"}, _K[2]))}, 3)}, _K[3]), blunt = OBJ({name = "둔기", color = "#ffb13d", icon = "fist", list = "쇠지렛대 · 야구방망이 · 해머", perks = ARR({[0] = OBJ({lv = 3, name = "중심 무너뜨리기", desc = "자세를 35% 더 빨리 무너뜨린다"}, _K[2]), OBJ({lv = 6, name = "울리는 타격", desc = "마무리 타격이 주변까지 울린다(피해 35%)"}, _K[2]), (OBJ({lv = 10, name = "무너진 곳을 친다", desc = "비틀거리는 적에게 피해 +25%"}, _K[2]))}, 3)}, _K[3]), gun = OBJ({name = "총", color = "#7fd0ff", icon = "gun", list = "권총 · 소총 · 산탄총 · 저격총", perks = ARR({[0] = OBJ({lv = 3, name = "아껴 쏘기", desc = "20% 확률로 탄약을 쓰지 않는다"}, _K[2]), OBJ({lv = 6, name = "꿰뚫는 탄", desc = "총알이 적 하나를 더 뚫는다"}, _K[2]), (OBJ({lv = 10, name = "조준 사격", desc = "1.2초 쉬었다 쏘는 첫 발은 반드시 치명타, 피해 +60%"}, _K[2]))}, 3)}, _K[3])}, _K[4])
_M.D.MASTER = OBJ({max = 10, dmg = 0.03, spec = 1.7, specDmg = 0.08, hit = 1, kill = 7, elite = 24, boss = 70, need = function(l)
return Mround((42 * Mpow(l, 1.25)))
end}, _K[5])
Object_assign(_M.D.CHARS.hajun, OBJ({spec = "gun", jobs = ARR({[0] = "gunner", "runner", ("scav")}, 3), trait = "총 전문. 마무리 타격으로 탄약을 얻는다", start = OBJ({gun = "pistol", ammo = 14}, _K[6])}, _K[7]))
Object_assign(_M.D.CHARS.soyul, OBJ({spec = "blade", jobs = ARR({[0] = "oath", "medic", ("toxic")}, 3), trait = "날붙이 전문. 때리며 회복, 높은 치명타"}, _K[8]))
Object_assign(_M.D.CHARS.taesik, OBJ({spec = "blunt", jobs = ARR({[0] = "goblin", "guard", ("blaster")}, 3), trait = "둔기 전문. 강한 한 방, 튼튼한 몸"}, _K[8]))
Object_assign(_M.D.MOVES, OBJ({gunkata = OBJ({name = "총검술", tip = "세 번째 공격에서 총알 세 발이 공짜로 나간다", shoot = 3, steps = ARR({[0] = OBJ({t = 0.3, m = 0.9, pose = 1}, _K[9]), OBJ({t = 0.3, m = 0.95, pose = 2}, _K[9]), (OBJ({t = 0.46, m = 1.1, pose = 4, fin = 1}, _K[10]))}, 3)}, _K[11]), rite = OBJ({name = "맹세의 검", tip = "세 번째 공격이 빛의 물결을 내보낸다", light = 1, steps = ARR({[0] = OBJ({t = 0.32, m = 0.95, pose = 1}, _K[9]), OBJ({t = 0.32, m = 1, pose = 2}, _K[9]), (OBJ({t = 0.48, m = 1.45, pose = 3, fin = 1}, _K[10]))}, 3)}, _K[12]), spook = OBJ({name = "뚝딱", tip = "세 번째 공격에서 불, 번개, 기절, 물건 중 하나가 나온다", trick = 1, steps = ARR({[0] = OBJ({t = 0.35, m = 1, pose = 1}, _K[9]), OBJ({t = 0.35, m = 1.05, pose = 2}, _K[9]), (OBJ({t = 0.5, m = 1.6, pose = 3, fin = 1}, _K[10]))}, 3)}, _K[13])}, _K[14]))
Object_assign(_M.D.JOBS, OBJ({gunner = OBJ({name = "총잡이", tier = 1, color = "#7fd0ff", path = "사격", move = "gunkata", desc = "총을 주무기로 쓴다. 거리를 지키며 쏜다", skill = "fanfire", st = OBJ({gun = 0.3, crit = 0.05, hpPct = 0.05}, _K[15]), next = ARR({[0] = "sniper", ("tempest")}, 2)}, _K[16]), oath = OBJ({name = "서약자", tier = 1, color = "#ffe9a0", path = "신성", move = "rite", desc = "칼에 빛을 두른다. 베면서 신성한 힘을 쓴다", skill = "pillars", st = OBJ({atk = 0.05, skl = 0.1, hpPct = 0.06}, _K[17]), next = ARR({[0] = "paladin", ("judge")}, 2)}, _K[16]), goblin = OBJ({name = "도깨비 손님", tier = 1, color = "#5fb4ff", path = "주술", move = "spook", desc = "도깨비에게 방망이를 빌렸다. 푸른 불을 부린다", skill = "wisps", st = OBJ({burn = 0.12, luck = 0.1, hpPct = 0.05}, _K[18]), next = ARR({[0] = "wrestler", ("shaman")}, 2)}, _K[16]), sniper = OBJ({name = "저격수", tier = 2, color = "#a8d8ff", path = "한 발", twist = OBJ({id = "aim", wait = 0.8, m = 0.8}, _K[19]), tip = "가만히 서서 숨을 고르면 다음 공격 피해 +80%", desc = "한 발이면 된다", skill = "snipe", st = OBJ({gun = 0.35, cdmg = 0.35, crit = 0.06, hpPct = 0.12, armor = 0.03}, _K[20])}, _K[21]), tempest = OBJ({name = "난사꾼", tier = 2, color = "#ff9ad0", path = "탄막", twist = OBJ({id = "dual", m = 0.55}, _K[22]), tip = "총이 한 번에 두 발씩 나간다. 둘째 발은 55%", desc = "달리면서 퍼붓는다", skill = "bullethell", st = OBJ({gun = 0.15, spd = 0.1, aspd = 0.1, hpPct = 0.18, armor = 0.04}, _K[23])}, _K[21]), paladin = OBJ({name = "성기사", tier = 2, color = "#fff2c0", path = "수호와 빛", twist = OBJ({id = "bless", w = 0.035, max = 0.14}, _K[24]), tip = "마지막 공격이 맞을 때마다 보호막이 쌓인다", desc = "성역을 세우고 그 안에서 버틴다", skill = "sanct", st = OBJ({armor = 0.08, hpPct = 0.18, atk = 0.06}, _K[25])}, _K[21]), judge = OBJ({name = "심판관", tier = 2, color = "#ffd24a", path = "빛 마법", twist = OBJ({id = "smite", m = 0.55}, _K[22]), tip = "마지막 공격이 맞은 적에게 빛이 떨어진다", desc = "빛의 칼 다섯 자루를 부린다", skill = "judgment", st = OBJ({skl = 0.25, cdr = 0.1, hpPct = 0.06}, _K[26])}, _K[21]), wrestler = OBJ({name = "씨름장사", tier = 2, color = "#ff8a4a", path = "맨몸", twist = OBJ({id = "heave", wall = 3}, _K[27]), tip = "마지막 공격이 적을 높이 띄운다. 벽꽝 피해 3배", desc = "잡아서 던진다", skill = "toss", st = OBJ({atk = 0.1, hpPct = 0.24, armor = 0.05}, _K[28])}, _K[21]), shaman = OBJ({name = "굿잡이", tier = 2, color = "#c58cff", path = "소환", twist = OBJ({id = "hex", take = 0.14, give = 0.18, t = 5}, _K[29]), tip = "마지막 공격에 맞은 적은 저주받는다. 덜 아프게 때리고 더 아프게 맞는다", desc = "커다란 신장을 불러 함께 싸운다", skill = "guardian", st = OBJ({cdr = 0.12, skl = 0.12, hpPct = 0.14, armor = 0.03}, _K[30])}, _K[21])}, _K[31]))
_M.PATH = OBJ({runner = "암영", scav = "도구", medic = "강화", toxic = "독", guard = "방어", blaster = "폭발", phantomist = "암살", racer = "속도", tinker = "기계", dealer = "운", surgeon = "흡혈", savior = "치유", plaguedoc = "전염", immune = "조종", castle = "철벽", jailer = "제압", razer = "철거", pyro = "방화"}, _K[32])
do
local _t2 = Object_keys(_M.PATH)
for _t3 = 0, _t2.n - 1 do
local k = _t2[_t3]
do
_M.D.JOBS[k].path = _M.PATH[k]
end
end
end
Object_assign(_M.D.SKILLS, OBJ({fanfire = OBJ({name = "속사", desc = "가까운 적들에게 총알 여덟 발을 쏟아붓는다. 탄약이 들지 않는다", cd = 8, kind = "salvo", n = 8, mul = 0.62}, _K[33]), pillars = OBJ({name = "빛기둥", desc = "적 셋의 발밑에서 빛이 솟는다. 맞힌 만큼 체력을 회복한다", cd = 9, kind = "pillars", n = 3, r = 62, mul = 1.75, heal = 0.02}, _K[34]), wisps = OBJ({name = "도깨비불", desc = "푸른 불 다섯이 적을 쫓아가 터진다", cd = 8, kind = "wisps", n = 5, mul = 0.95}, _K[33]), snipe = OBJ({name = "한 발", desc = "숨을 고르고 방 끝까지 꿰뚫는 한 발을 쏜다", cd = 19, kind = "snipe", mul = 8.5, r = 46}, _K[35]), bullethell = OBJ({name = "총알 폭풍", desc = "3초 동안 달리면서 사방으로 쏜다", cd = 22, kind = "hell", dur = 3, mul = 0.62}, _K[36]), sanct = OBJ({name = "성역", desc = "9초 동안 빛의 자리를 세운다. 안에서는 덜 아프고 체력이 차오르며, 적은 탄다", cd = 24, kind = "sanct", r = 150, dur = 9, mul = 0.7, cut = 0.4, regen = 0.014}, _K[37]), judgment = OBJ({name = "심판의 칼", desc = "빛의 칼 다섯 자루가 주위를 돌다 적에게 날아간다", cd = 21, kind = "orbit", n = 5, dur = 7, r = 66, mul = 0.85}, _K[38]), toss = OBJ({name = "들배지기", desc = "가까운 적을 번쩍 들어 내던진다. 떨어진 자리의 적도 함께 쓰러진다", cd = 13, kind = "toss", r = 125, mul = 3.9}, _K[39]), guardian = OBJ({name = "신장 내림", desc = "12초 동안 거대한 신장이 곁에서 적을 내리친다", cd = 26, kind = "guardian", dur = 12, r = 92, mul = 1.9}, _K[40])}, _K[41]))
Object_assign(_M.D.TREE.pick, OBJ({fanfire = ARR({[0] = ARR({[0] = "refund", ("탄피 줍기")}, 2), (ARR({[0] = "burn", ("소이탄")}, 2))}, 2), pillars = ARR({[0] = ARR({[0] = "drain", ("은총")}, 2), (ARR({[0] = "echo", ("두 번째 기도")}, 2))}, 2), wisps = ARR({[0] = ARR({[0] = "burn", ("꺼지지 않는 불")}, 2), (ARR({[0] = "chain", ("번개 도깨비")}, 2))}, 2), snipe = ARR({[0] = ARR({[0] = "refund", ("다음 목표")}, 2), (ARR({[0] = "haste", ("자리 옮기기")}, 2))}, 2), bullethell = ARR({[0] = ARR({[0] = "guard", ("탄막 뒤에서")}, 2), (ARR({[0] = "burn", ("달군 총열")}, 2))}, 2), sanct = ARR({[0] = ARR({[0] = "haste", ("축복")}, 2), (ARR({[0] = "drain", ("성찬")}, 2))}, 2), judgment = ARR({[0] = ARR({[0] = "echo", ("판결")}, 2), (ARR({[0] = "guard", ("빛의 갑옷")}, 2))}, 2), toss = ARR({[0] = ARR({[0] = "guard", ("버티고 서기")}, 2), (ARR({[0] = "echo", ("배지기 한 판 더")}, 2))}, 2), guardian = ARR({[0] = ARR({[0] = "haste", ("신바람")}, 2), (ARR({[0] = "chain", ("천둥 북")}, 2))}, 2)}, _K[41]))
_M.D.SKLV = OBJ({max = 10, mul = 0.055, cd = 0.014, tiers = ARR({[0] = 2, 5, (8)}, 3), need = function(l)
return Mround((11 * Mpow(l, 1.3)))
end}, _K[42])
_M.D.TWIST = OBJ({twin = OBJ({name = "한 번 더", icon = "arc", desc = "0.4초 뒤에 절반 세기로 다시 나간다"}, _K[43]), quick = OBJ({name = "손에 익음", icon = "clock", desc = "재사용 시간 -24%"}, _K[43]), giant = OBJ({name = "크게", icon = "box", desc = "범위 +35%, 피해 +8%"}, _K[43]), heavy = OBJ({name = "묵직하게", icon = "fist", desc = "피해 +42%, 재사용 시간 +15%"}, _K[43]), long = OBJ({name = "오래", icon = "clock", desc = "지속 시간 +50%"}, _K[43]), more = OBJ({name = "여럿으로", icon = "swift", desc = "횟수 +40%, 한 번의 피해 -8%"}, _K[43]), pull = OBJ({name = "끌어당김", icon = "swap", desc = "쓰는 순간 주변 적이 앞으로 빨려 온다"}, _K[43]), mark = OBJ({name = "표식", icon = "eye", desc = "스킬에 맞은 적은 5초 동안 피해를 22% 더 받는다"}, _K[43]), root = OBJ({name = "발 묶기", icon = "boot", desc = "쓰는 순간 가까운 적의 발이 1.6초 묶인다"}, _K[43]), keen = OBJ({name = "급소 겨냥", icon = "skull", desc = "이 스킬은 반드시 치명타가 된다"}, _K[43]), load = OBJ({name = "장전", icon = "gun", desc = "탄약 +3, 다음 총 세 발의 피해 +80%"}, _K[43]), blood = OBJ({name = "피의 대가", icon = "drop", desc = "체력 6%를 쓰고 피해 +60%"}, _K[43]), shield = OBJ({name = "보호막", icon = "shield", desc = "쓸 때마다 최대 체력 12%의 보호막"}, _K[43]), shade = OBJ({name = "허깨비", icon = "moon", desc = "제자리에 허깨비가 남아 4초 동안 적을 속인다"}, _K[43]), spark = OBJ({name = "방전", icon = "bolt", desc = "쓰는 순간 가까운 적 셋에게 번개가 친다"}, _K[43])}, _K[44])
_M.D.SKT = OBJ({rush = ARR({[0] = ARR({[0] = "twin", "quick", ("giant")}, 3), (ARR({[0] = "load", "mark", ("shade")}, 3))}, 2), patch = ARR({[0] = ARR({[0] = "quick", "giant", ("heavy")}, 3), (ARR({[0] = "shield", "root", ("spark")}, 3))}, 2), smash = ARR({[0] = ARR({[0] = "twin", "heavy", ("giant")}, 3), (ARR({[0] = "pull", "root", ("keen")}, 3))}, 2), fanfire = ARR({[0] = ARR({[0] = "more", "quick", ("heavy")}, 3), (ARR({[0] = "load", "mark", ("keen")}, 3))}, 2), vanish = ARR({[0] = ARR({[0] = "long", "quick", ("giant")}, 3), (ARR({[0] = "shade", "load", ("shield")}, 3))}, 2), snare = ARR({[0] = ARR({[0] = "more", "quick", ("heavy")}, 3), (ARR({[0] = "pull", "spark", ("mark")}, 3))}, 2), pillars = ARR({[0] = ARR({[0] = "more", "twin", ("giant")}, 3), (ARR({[0] = "mark", "shield", ("root")}, 3))}, 2), stim = ARR({[0] = ARR({[0] = "long", "quick", ("heavy")}, 3), (ARR({[0] = "spark", "shield", ("load")}, 3))}, 2), flask = ARR({[0] = ARR({[0] = "giant", "long", ("twin")}, 3), (ARR({[0] = "pull", "mark", ("root")}, 3))}, 2), wisps = ARR({[0] = ARR({[0] = "more", "twin", ("heavy")}, 3), (ARR({[0] = "spark", "mark", ("shade")}, 3))}, 2), bash = ARR({[0] = ARR({[0] = "giant", "quick", ("heavy")}, 3), (ARR({[0] = "shield", "pull", ("root")}, 3))}, 2), charge = ARR({[0] = ARR({[0] = "giant", "heavy", ("twin")}, 3), (ARR({[0] = "pull", "keen", ("blood")}, 3))}, 2), snipe = ARR({[0] = ARR({[0] = "heavy", "quick", ("twin")}, 3), (ARR({[0] = "keen", "load", ("blood")}, 3))}, 2), bullethell = ARR({[0] = ARR({[0] = "long", "quick", ("heavy")}, 3), (ARR({[0] = "load", "mark", ("pull")}, 3))}, 2), sanct = ARR({[0] = ARR({[0] = "long", "giant", ("heavy")}, 3), (ARR({[0] = "pull", "shield", ("mark")}, 3))}, 2), judgment = ARR({[0] = ARR({[0] = "more", "long", ("heavy")}, 3), (ARR({[0] = "mark", "spark", ("blood")}, 3))}, 2), toss = ARR({[0] = ARR({[0] = "quick", "heavy", ("giant")}, 3), (ARR({[0] = "shield", "pull", ("root")}, 3))}, 2), guardian = ARR({[0] = ARR({[0] = "long", "heavy", ("giant")}, 3), (ARR({[0] = "spark", "shield", ("mark")}, 3))}, 2), phantom = ARR({[0] = ARR({[0] = "more", "quick", ("heavy")}, 3), (ARR({[0] = "mark", "keen", ("shade")}, 3))}, 2), overdrive = ARR({[0] = ARR({[0] = "long", "quick", ("heavy")}, 3), (ARR({[0] = "spark", "shield", ("load")}, 3))}, 2), sentry = ARR({[0] = ARR({[0] = "long", "quick", ("heavy")}, 3), (ARR({[0] = "mark", "load", ("shield")}, 3))}, 2), bribe = ARR({[0] = ARR({[0] = "more", "quick", ("heavy")}, 3), (ARR({[0] = "pull", "load", ("keen")}, 3))}, 2), surgery = ARR({[0] = ARR({[0] = "more", "quick", ("heavy")}, 3), (ARR({[0] = "blood", "mark", ("keen")}, 3))}, 2), halo = ARR({[0] = ARR({[0] = "quick", "heavy", ("giant")}, 3), (ARR({[0] = "mark", "spark", ("root")}, 3))}, 2), plague = ARR({[0] = ARR({[0] = "giant", "long", ("heavy")}, 3), (ARR({[0] = "pull", "root", ("mark")}, 3))}, 2), tame = ARR({[0] = ARR({[0] = "long", "quick", ("more")}, 3), (ARR({[0] = "shade", "shield", ("spark")}, 3))}, 2), bulwark = ARR({[0] = ARR({[0] = "long", "quick", ("heavy")}, 3), (ARR({[0] = "pull", "root", ("spark")}, 3))}, 2), warden = ARR({[0] = ARR({[0] = "twin", "quick", ("heavy")}, 3), (ARR({[0] = "root", "keen", ("mark")}, 3))}, 2), demolish = ARR({[0] = ARR({[0] = "more", "quick", ("heavy")}, 3), (ARR({[0] = "pull", "keen", ("blood")}, 3))}, 2), napalm = ARR({[0] = ARR({[0] = "giant", "long", ("heavy")}, 3), (ARR({[0] = "pull", "blood", ("spark")}, 3))}, 2)}, _K[45])
_M.D.MINOR_LV = 8
_M.D.MINOR = OBJ({ward = OBJ({name = "수호", icon = "shield", color = "#9fc4e0", desc = "방에 들어갈 때마다 최대 체력 14%의 보호막이 생긴다"}, _K[46]), holy = OBJ({name = "신성", icon = "heart", color = "#ffe9a0", desc = "열 번 때릴 때마다 적에게 빛이 떨어지고 체력 2%를 회복한다"}, _K[46]), shadow = OBJ({name = "암영", icon = "moon", color = "#b79aff", desc = "적마다 처음 한 대는 반드시 치명타"}, _K[46]), drone = OBJ({name = "기계", icon = "gun", color = "#d9a441", desc = "작은 드론이 따라다니며 저절로 쏜다"}, _K[46]), spook = OBJ({name = "주술", icon = "fire", color = "#5fb4ff", desc = "적이 쓰러지면 40% 확률로 도깨비불 둘이 나온다"}, _K[46]), powder = OBJ({name = "화약", icon = "bomb", color = "#ff9a3c", desc = "여덟 번 때릴 때마다 맞은 자리가 터진다"}, _K[46])}, _K[47])
_M.F = function(name, icon, color, tag, n)
return OBJ({name = name, icon = icon, color = color, tag = tag, nodes = map(n, function(q, i)
return Object_assign(OBJ({max = (ARR({[0] = 3, 2, 1, 1, (1)}, 5))[i], cost = (ARR({[0] = 1, 1, 2, 2, (3)}, 5))[i], need = (ARR({[0] = 0, 1, 3, 5, (7)}, 5))[i], key = (i == 4), big = LT(1, i)}, _K[48]), q)
end)}, _K[49])
end
_M.D.FIELDS = OBJ({sword = _M.F("검술", "swift", "#ff5a72", "날붙이를 키우는 길", ARR({[0] = OBJ({id = "sw1", name = "날 세우기", st = OBJ({bladeD = 0.05}, _K[50]), desc = "날붙이 피해 +5%"}, _K[51]), OBJ({id = "sw2", name = "빠른 손목", st = OBJ({aspd = 0.03}, _K[52]), desc = "공격 속도 +3%"}, _K[51]), OBJ({id = "sw3", name = "벌어진 상처", desc = "피 흘리는 적에게 피해 +14%. 날붙이가 피를 낼 확률 두 배"}, _K[53]), OBJ({id = "sw4", name = "바람 가르기", desc = "치명타가 나면 25% 확률로 칼바람이 날아간다"}, _K[53]), (OBJ({id = "swk", name = "유리 칼날", st = OBJ({atk = 0.38, hpPct = (-0.25)}, _K[54]), desc = "공격력 +38%. 대신 최대 체력 -25%"}, _K[51]))}, 5)), might = _M.F("괴력", "fist", "#ffb13d", "둔기와 힘의 길", ARR({[0] = OBJ({id = "mi1", name = "손아귀", st = OBJ({bluntD = 0.05}, _K[55]), desc = "둔기 피해 +5%"}, _K[51]), OBJ({id = "mi2", name = "떡 벌어진 어깨", st = OBJ({hp = 10}, _K[56]), desc = "체력 +10"}, _K[51]), OBJ({id = "mi3", name = "지진", desc = "높은 곳에서 떨어지며 착지하면 주변이 울린다"}, _K[53]), OBJ({id = "mi4", name = "벽 부수기", desc = "벽꽝 피해 3배, 마무리 타격이 60% 더 멀리 민다"}, _K[53]), (OBJ({id = "mik", name = "거인의 호흡", st = OBJ({aspd = (-0.15), fin = 0.7}, _K[57]), desc = "마무리 타격 피해 +70%. 대신 공격 속도 -15%"}, _K[51]))}, 5)), aim = _M.F("사격", "gun", "#7fd0ff", "총을 주무기로 쓰는 길", ARR({[0] = OBJ({id = "gn1", name = "총기 손질", st = OBJ({gunD = 0.05}, _K[58]), desc = "총 피해 +5%"}, _K[51]), OBJ({id = "gn2", name = "차분한 손", st = OBJ({crit = 0.02}, _K[59]), desc = "치명타 +2%"}, _K[51]), OBJ({id = "gn3", name = "도탄", desc = "총알이 맞으면 60% 세기로 다른 적에게 튄다"}, _K[53]), OBJ({id = "gn4", name = "재장전 본능", desc = "완벽하게 피하면 탄약 +2, 다음 두 발의 피해 +60%"}, _K[53]), (OBJ({id = "gnk", name = "총만 믿는다", st = OBJ({gunD = 0.6, bladeD = (-0.3), bluntD = (-0.3)}, _K[60]), desc = "총 피해 +60%. 대신 근접 피해 -30%"}, _K[51]))}, 5)), live = _M.F("생존", "heart", "#6df2a0", "끝까지 버티는 길", ARR({[0] = OBJ({id = "s1", name = "체력 단련", st = OBJ({hp = 9}, _K[56]), desc = "체력 +9"}, _K[51]), OBJ({id = "s2", name = "굳은살", st = OBJ({armor = 0.015}, _K[61]), desc = "피해 감소 +1.5%"}, _K[51]), OBJ({id = "s3", name = "두 번째 숨", desc = "판마다 한 번, 쓰러질 때 체력 25%로 일어난다"}, _K[53]), OBJ({id = "lv4", name = "든든한 붕대", desc = "붕대 회복 +40%, 감고 나면 보호막 10%"}, _K[53]), (OBJ({id = "lvk", name = "불굴", desc = "체력 35% 아래에서 받는 피해 -35%. 대신 모든 회복 -30%"}, _K[53]))}, 5)), shade = _M.F("암영", "moon", "#b79aff", "피하고 되갚는 길", ARR({[0] = OBJ({id = "sh1", name = "가벼운 발", st = OBJ({spd = 0.02}, _K[62]), desc = "이동 속도 +2%"}, _K[51]), OBJ({id = "sh2", name = "숨죽이기", st = OBJ({sneak = 0.15, hush = 0.05}, _K[63]), desc = "기습 피해 +15%, 소음 -5%"}, _K[51]), OBJ({id = "f3", name = "숨통 끊기", desc = "체력 30% 아래인 적에게 피해 +20%"}, _K[53]), OBJ({id = "sh4", name = "되갚기", desc = "완벽하게 피하면 다음 세 번의 공격이 치명타"}, _K[53]), (OBJ({id = "shk", name = "한 끗 차이", st = OBJ({hpPct = (-0.18)}, _K[64]), desc = "완벽하게 피하면 체력 7% 회복, 스킬 재사용 -1.5초. 대신 최대 체력 -18%"}, _K[51]))}, 5)), element = _M.F("원소", "fire", "#ff8a2e", "불과 번개의 길", ARR({[0] = OBJ({id = "el1", name = "불씨", st = OBJ({burn = 0.03}, _K[65]), desc = "발화 확률 +3%"}, _K[51]), OBJ({id = "el2", name = "정전기", st = OBJ({shock = 0.03}, _K[66]), desc = "감전 확률 +3%"}, _K[51]), OBJ({id = "el3", name = "번지는 불", desc = "불타는 적이 쓰러지면 가까운 적 둘에게 옮겨붙는다"}, _K[53]), OBJ({id = "el4", name = "합선", desc = "불타는 적이 감전되면 폭발한다"}, _K[53]), (OBJ({id = "elk", name = "과부하", st = OBJ({atk = (-0.15)}, _K[67]), desc = "불, 번개, 독, 피의 피해 2배. 대신 공격력 -15%"}, _K[51]))}, 5)), loot = _M.F("약탈", "bag", "#ffd24a", "더 많이 들고 나오는 길", ARR({[0] = OBJ({id = "lo1", name = "짐 꾸리기", st = OBJ({bag = 2}, _K[68]), desc = "가방 +2칸"}, _K[51]), OBJ({id = "lo2", name = "빠른 손", st = OBJ({search = 0.12}, _K[69]), desc = "수색 속도 +12%"}, _K[51]), OBJ({id = "l3", name = "길눈", desc = "지도에 모든 방과 비밀 방이 처음부터 보인다"}, _K[53]), OBJ({id = "lo4", name = "재활용", desc = "붕대와 화염병을 써도 35% 확률로 남는다"}, _K[53]), (OBJ({id = "lok", name = "한탕", st = OBJ({hpPct = (-0.12)}, _K[64]), desc = "장비가 40% 더 자주, 한 단계 좋게 나온다. 대신 최대 체력 -12%"}, _K[51]))}, 5))}, _K[70])
_M.D.NODE = OBJ({}, nil)
do
local _t4 = Object_keys(_M.D.FIELDS)
for _t5 = 0, _t4.n - 1 do
local f = _t4[_t5]
do
do
local _t6, _t7 = ITER(_M.D.FIELDS[f].nodes), 0
while _t7 < _t6.n do
local n
n = _t6[_t7]
_t7 = _t7 + 1
do
_M.D.NODE[n.id] = Object_assign(n, OBJ({f = f}, _K[71]))
end
end
end
end
end
end
Object_assign(_M.D.BOSSES.manager, OBJ({roam = "keeper", moves = ARR({[0] = "swipe", "volley", ("scan")}, 3), style = "거리를 두고 물러나며 바코드를 긋는다"}, _K[72]))
Object_assign(_M.D.BOSSES.butcher, OBJ({roam = "brute", moves = ARR({[0] = "swipe", "slam", ("cleave")}, 3), solid = 0.6, style = "물러서지 않는다. 피를 볼수록 빨라진다"}, _K[73]))
Object_assign(_M.D.BOSSES.driver, OBJ({roam = "shuttle", moves = ARR({[0] = "charge", "swipe", "summon", ("leap")}, 4), style = "끝에서 끝까지 달린다. 멈출 때가 기회다"}, _K[72]))
Object_assign(_M.D.BOSSES.nurse, OBJ({roam = "ghost", moves = ARR({[0] = "fan", "volley", "swipe", ("summon")}, 4), style = "붙으면 사라져 등 뒤에 나타난다"}, _K[72]))
Object_assign(_M.D.BOSSES.captain, OBJ({roam = "shield", moves = ARR({[0] = "charge", "slam", "swipe", ("flash")}, 4), style = "앞은 방패로 막힌다. 천천히 돌아선다"}, _K[72]))
Object_assign(_M.D.BOSSES.chorus, OBJ({roam = "float", moves = ARR({[0] = "beat", "volley", "summon", ("slam")}, 4), style = "떠서 노래한다. 박자에 맞춰 자리를 옮겨라"}, _K[72]))
Object_assign(_M.D.BOSS_MOVES, OBJ({scan = OBJ({own = 1, name = "바코드", say = "삑.", wind = 0.7, rec = 0.9, v = 430, dmg = 0.6, min = 60}, _K[74]), cleave = OBJ({own = 1, name = "돌아오는 칼", say = "받아.", wind = 0.7, rec = 1, dmg = 0.75, min = 120, out = 0.75, far = 380}, _K[75]), fan = OBJ({own = 1, name = "주사 다섯", say = "따끔합니다.", wind = 0.6, rec = 1, dmg = 0.6, n = 5, gap = 96, fall = 0.85, r = 24}, _K[76]), flash = OBJ({own = 1, name = "섬광탄", say = "눈 감아.", wind = 0.55, rec = 0.7, dmg = 0.4, fuse = 0.95, daze = 1.5}, _K[77]), beat = OBJ({own = 1, name = "세 박자", say = "하나, 둘, 셋.", wind = 0.6, rec = 1.3, dmg = 0.55, lanes = 6, n = 3, step = 0.95, warn = 0.9}, _K[78])}, _K[79]))
_M.D.DEX = OBJ({foe = OBJ({name = "감염자", tiers = ARR({[0] = 5, 25, (80)}, 3), unit = "처치", per = "별마다 이 감염자에게 피해 +3%", keys = function()
return Object_keys(_M.D.ENEMIES)
end, of = function(k)
return _M.D.ENEMIES[k]
end}, _K[80]), boss = OBJ({name = "우두머리", tiers = ARR({[0] = 1, 3, (6)}, 3), unit = "처치", per = "별마다 이 우두머리에게 피해 +3%", keys = function()
return Object_keys(_M.D.BOSSES)
end, of = function(k)
return _M.D.BOSSES[k]
end}, _K[80]), arm = OBJ({name = "무기", tiers = ARR({[0] = 1, 4, (10)}, 3), unit = "획득", per = "별마다 이 무기의 피해 +2%", keys = function()
return concat(Object_keys(_M.D.MELEE), Object_keys(_M.D.GUN))
end, of = function(k)
local _t8 = _M.D.MELEE[k]
if not T(_t8) then
_t8 = _M.D.GUN[k]
end
return _t8
end}, _K[80]), wear = OBJ({name = "장비", tiers = ARR({[0] = 1, 3, (7)}, 3), unit = "획득", per = "별이 모이면 아래 보상을 받는다", keys = function()
return flatMap(ARR({[0] = "HEAD", "ARMOR", "HANDS", "LEGS", "FEET", ("CHARM")}, 6), function(t)
return Object_keys(_M.D[t])
end)
end, of = function(k)
local _t9 = _M.D.HEAD[k]
if not T(_t9) then
_t9 = _M.D.ARMOR[k]
end
local _t10 = _t9
if not T(_t10) then
_t10 = _M.D.HANDS[k]
end
local _t11 = _t10
if not T(_t11) then
_t11 = _M.D.LEGS[k]
end
local _t12 = _t11
if not T(_t12) then
_t12 = _M.D.FEET[k]
end
local _t13 = _t12
if not T(_t13) then
_t13 = _M.D.CHARM[k]
end
return _t13
end}, _K[80]), uniq = OBJ({name = "전설", tiers = ARR({[0] = 1}, 1), unit = "획득", per = "하나가 별 하나", keys = function()
return Object_keys(_M.D.UNIQUES)
end, of = function(k)
return _M.D.UNIQUES[k]
end}, _K[80]), skill = OBJ({name = "스킬", tiers = ARR({[0] = 2, 5, (10)}, 3), unit = "레벨", per = "레벨 2·5·10에 별 하나씩", keys = function()
return Object_keys(_M.D.SKILLS)
end, of = function(k)
return _M.D.SKILLS[k]
end}, _K[80]), secret = OBJ({name = "비밀 방", tiers = ARR({[0] = 1}, 1), unit = "발견", per = "하나가 별 하나", keys = function()
return Object_keys(_M.D.SECRETS)
end, of = function(k)
return _M.D.SECRETS[k]
end}, _K[80])}, _K[81])
_M.D.DEXREW = ARR({[0] = OBJ({at = 6, name = "다시 뽑기 3번", reroll = 3}, _K[82]), OBJ({at = 13, name = "성장 점수 1점", tp = 1}, _K[83]), OBJ({at = 22, name = "희귀 장비 하나", gear = 2}, _K[84]), OBJ({at = 32, name = "성장 점수 1점", tp = 1}, _K[83]), OBJ({at = 43, name = "걸작 장비 하나", gear = 3}, _K[84]), OBJ({at = 55, name = "공격력 +4%", st = OBJ({atk = 0.04}, _K[67])}, _K[85]), OBJ({at = 68, name = "성장 점수 2점", tp = 2}, _K[83]), OBJ({at = 82, name = "최대 체력 +6%", st = OBJ({hpPct = 0.06}, _K[64])}, _K[85]), OBJ({at = 98, name = "전설 장비 하나", gear = 4}, _K[84]), OBJ({at = 116, name = "성장 점수 2점", tp = 2}, _K[83]), OBJ({at = 136, name = "공격력 +6%, 치명타 +4%", st = OBJ({atk = 0.06, crit = 0.04}, _K[86])}, _K[85]), OBJ({at = 158, name = "전설 장비 하나", gear = 4}, _K[84]), (OBJ({at = 180, name = "모든 것을 본 사람: 공격력 +10%, 체력 +10%", st = OBJ({atk = 0.1, hpPct = 0.1}, _K[54])}, _K[85]))}, 13)
_M.D.LORE = OBJ({walker = "아직 어디론가 출근하는 중이다. 느리지만 멈추지 않는다.", runner = "마지막 버스를 놓친 사람들. 먼저 달려들고 먼저 넘어진다.", crawler = "다리를 잃고도 바닥을 긴다. 구석에 엎드려 기다린다.", spitter = "위산을 멀리 뱉는다. 가까이 붙으면 뒤로 물러난다.", screamer = "비명으로 무리를 부른다. 먼저 잡아야 조용해진다.", bloater = "부푼 배가 터진다. 쓰러뜨린 뒤 두 걸음 물러설 것.", riot = "방패를 놓지 않은 진압대. 뒤가 비어 있다.", manager = "손님이 다가오면 물러나며 물건을 던진다. 바코드 불빛은 아래면 뛰고, 위면 가만히 선다.", butcher = "피를 볼수록 빨라진다. 던진 칼은 되돌아온다.", driver = "가만히 서 있는 법이 없다. 끝에서 끝까지 달리며 뒤에 차표를 흘린다.", nurse = "가까이 가면 사라져 등 뒤에 나타난다. 주사기 사이의 틈으로 피한다.", captain = "앞은 방패, 뒤는 사람. 섬광탄이 터질 때는 등을 돌린다.", chorus = "제자리에서 노래한다. 빛나지 않는 자리만 안전하다."}, _K[87])
if ((TYPEOF(G_module) ~= "undefined") and T(G_module.exports)) then
G_module.exports = _M.D
end
return _M
