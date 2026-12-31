// 살림: 음식과 도시락, 은신처의 이웃·습격·방송, 습관이 남은 감염자, 짐 무게, 인물별 할 일, 쓰러진 자리의 나, 마지막 싸움의 도움
(function (root) {
  const node = typeof module !== 'undefined' && module.exports, D = node ? require('./data.js') : root.GD, E = node ? require('./engine.js') : root.GE, P0 = E.Run.prototype;
  const clamp = (v, a, b) => (v < a ? a : v > b ? b : v), sign = (v) => (v < 0 ? -1 : 1);
  // ───────── 난이도: 적 체력, 적 공격(첫 구역은 절반만), 습격 위협, 얻는 것
  D.DIFF = [{ name: '쉬움', hp: 1.05, dmg: 1.3, raid: -2, luck: 0, desc: '이야기와 탐험을 편하게. 쓰러져도 물건의 60%를 지킨다', keep: 0.6 }, { name: '보통', hp: 1.35, dmg: 2.7, raid: 0, luck: 0.05, desc: '밥을 챙기고 준비해야 한다. 쓰러지면 40%만 남는다', keep: 0.4 }, { name: '어려움', hp: 1.6, dmg: 4, raid: 2, luck: 0.18, desc: '한 대가 아프다. 대신 좋은 물건이 잘 나온다', keep: 0.25 }];
  E.tough = (p, n) => { const d = D.DIFF[p.diff === undefined ? 1 : p.diff], k = n ? 1 : p.stats.runs ? 0.5 : 0; return [1 + (d.hp - 1) * k, 1 + (d.dmg - 1) * k]; };
  // ───────── 갈림길의 짧은 구역: z 는 배경을 빌리는 구역, cap 은 길목 대장
  D.MINI = { gas: { z: 0, cap: '기름 묻은 자', type: 'bloater' }, bus: { z: 0, cap: '인솔 교사', type: 'screamer' }, stairs: { z: 2, cap: '상가 경비', type: 'riot' }, roof: { z: 1, cap: '옥상 관리인', type: 'walker' }, bridge: { z: 4, cap: '검문병', type: 'riot' }, flood: { z: 2, cap: '물에 불은 자', type: 'bloater' }, heli: { z: 3, cap: '정비사', type: 'runner' }, van: { z: 5, cap: '진행자', type: 'screamer' }, truck: { z: 4, cap: '호송병', type: 'riot' } };
  E.miniZone = function (p, id) { const m = D.MINI[id], z = D.ZONES[m.z], c = Math.max(1, Math.min(4, E.cleared(p))), a = D.ZONES[c - 1], b = D.ZONES[c], T = E.tough(p, 1), mid = (k) => (a[k] + b[k]) / 2; return Object.assign({}, z, { name: D.SPOTS[id].name, lv: Math.round(mid('lv')), hpK: mid('hpK') * T[0], dmgK: mid('dmgK') * T[1] * 1.15, dens: Math.min(1.3, mid('dens')), time: 80 }); };
  // ───────── 날씨: 하루에 하나
  D.WX = {
    clear: { name: '맑음', desc: '평범한 하루', w: 5 }, rain: { name: '비', desc: '발소리가 묻힌다. 소음 절반, 빗물 +2', w: 3 }, dark: { name: '정전', desc: '어둡다. 상자에서 물건이 더 나오고 적도 잘 못 본다', w: 2 }, fog: { name: '안개', desc: '적이 가까이 올 때까지 서로 모른다', w: 2 }, heat: { name: '폭염', desc: '목이 탄다. 수분이 더 줄고 기력 회복 -20%', w: 2 }, herd: { name: '무리 이동', desc: '적이 많다. 대신 경험치 +35%', w: 2 }, drop: { name: '구호품 투하', desc: '붉은 상자가 두 개 떨어졌다', w: 1.6 },
  };
  E.wx = function (p, day) { if (day <= 2) return 'clear'; const R = E.rng(day * 6151 + p.char.length * 97 + 11); let s = 0; for (const k in D.WX) s += D.WX[k].w; let r = R() * s; for (const k in D.WX) { r -= D.WX[k].w; if (r <= 0) return k; } return 'clear'; };
  // ───────── 우두머리의 습관: 방에 있는 물건을 치면 옛 버릇이 나온다
  D.BHAB = { manager: ['손님 종', '“어서 오세요.”'], butcher: ['저울 벨', '“근수 달아 드릴게요.”'], driver: ['정차 신호등', '“정차합니다.”'], nurse: ['호출 단추', '“몇 호실이세요.”'], captain: ['경례 나팔', '“…충성.”'], chorus: ['꺼진 마이크', '“아, 아. 마이크 시험.”'] };
  // ───────── 음식. d 는 며칠 가는지(0 은 안 상한다), eat 은 탐사 중에 먹었을 때
  const F1 = (name, d, desc, eat) => ({ name, d, desc, eat });
  D.GRUB = {
    ramen: F1('라면', 0, '체력 10%, 포만 +15', { heal: 0.1, sat: 15 }), kimchi: F1('김치', 9, '40초 동안 공격 +12%', { st: { atk: 0.12 }, t: 40, sat: 8 }), ham: F1('통조림 햄', 0, '체력 16%, 포만 +20', { heal: 0.16, sat: 20 }), egg: F1('계란', 4, '체력 8%, 포만 +10', { heal: 0.08, sat: 10 }),
    rice: F1('즉석밥', 0, '체력 12%, 포만 +25', { heal: 0.12, sat: 25 }), tuna: F1('참치캔', 0, '체력 12%, 포만 +15', { heal: 0.12, sat: 15 }), coffee: F1('캔커피', 0, '45초 동안 이동 +14%', { st: { spd: 0.14 }, t: 45, hyd: 15 }), choco: F1('초코바', 0, '40초 동안 공격 속도 +15%', { st: { aspd: 0.15 }, t: 40, sat: 8 }),
    milk: F1('딸기우유', 3, '깊은 상처를 없앤다, 수분 +25', { wound: 1, heal: 0.05, hyd: 25 }), mre: F1('전투식량', 0, '체력 28%, 포만 +35', { heal: 0.28, sat: 35 }), lettuce: F1('상추', 4, '체력 6%, 수분 +10', { heal: 0.06, hyd: 10 }),
  };
  // 구역마다 나오는 음식이 다르다
  D.GRUBZ = { alley: { ramen: 4, egg: 3, milk: 3, kimchi: 2, choco: 1 }, mart: { ham: 3, rice: 3, tuna: 3, kimchi: 3, egg: 2, ramen: 2 }, metro: { coffee: 4, choco: 4, tuna: 2, milk: 1 }, hospital: { rice: 3, milk: 3, coffee: 2, egg: 2, choco: 1 }, police: { mre: 4, coffee: 3, ham: 2, ramen: 2 }, tower: { mre: 4, choco: 3, coffee: 3, tuna: 1 } };
  D.GRUBC = { vending: 0.7, shelf: 0.5, box: 0.24, stashed: 0.9, locker: 0.2, car: 0.25, trash: 0.08, stash: 0.3, relief: 1 };
  // 짝꿍: 도시락에서 맞닿으면 먹지 않고 지니는 동안 힘이 된다
  D.PAIRS = [
    ['ramen', 'kimchi', '국룰', { hpPct: 0.08 }, '체력 +8%'], ['ramen', 'egg', '계란 탁', { atk: 0.05 }, '공격 +5%'], ['rice', 'ham', '밥도둑', { armor: 0.04 }, '피해 감소 +4%'], ['rice', 'tuna', '참치마요', { spd: 0.05 }, '이동 +5%'], ['rice', 'kimchi', '집밥', { streg: 0.15 }, '기력 회복 +15%'], ['coffee', 'choco', '야근 세트', { aspd: 0.07 }, '공격 속도 +7%'],
    ['choco', 'milk', '간식 시간', { luck: 0.1 }, '행운 +10%'], ['ham', 'egg', '아침 정식', { stam: 16 }, '기력 +16'], ['mre', 'choco', '행군 식량', { bag: 5 }, '가방 +5'], ['mre', 'coffee', '불침번', { crit: 0.05 }, '치명타 +5%'], ['ham', 'lettuce', '한 쌈', { leech: 1 }, '처치 회복 +1'], ['tuna', 'lettuce', '샐러드', { cdr: 0.05 }, '재사용 -5%'],
  ];
  // 요리: 먹으면 다음 탐사 한 번 동안 힘이 된다. 자주 하면 손에 익어 효과가 커진다
  const C1 = (name, k, need, mats, sat, hyd, st, desc, share) => ({ name, k, need, mats, sat, hyd, st, desc, share });
  D.DISH = {
    porridge: C1('묽은 죽', 0, {}, { food: 2, water: 1 }, 40, 25, { hpPct: 0.03 }, '체력 +3%'), ramyun: C1('라면 한 그릇', 0, { ramen: 1 }, { water: 1 }, 45, 20, { hpPct: 0.08 }, '체력 +8%'), eggramyun: C1('계란 라면', 0, { ramen: 1, egg: 1 }, { water: 1 }, 55, 20, { atk: 0.08, hpPct: 0.05 }, '공격 +8% · 체력 +5%'), snack: C1('커피와 초코바', 0, { coffee: 1, choco: 1 }, {}, 25, 30, { aspd: 0.08, spd: 0.05 }, '공격 속도 +8% · 이동 +5%'),
    tunarice: C1('참치 비빔밥', 1, { rice: 1, tuna: 1 }, { food: 1 }, 65, 15, { spd: 0.06, crit: 0.05 }, '이동 +6% · 치명타 +5%'), hamegg: C1('햄에그 정식', 1, { ham: 1, egg: 1 }, { food: 1 }, 65, 15, { aspd: 0.08, stam: 18 }, '공격 속도 +8% · 기력 +18'), friedrice: C1('김치볶음밥', 1, { rice: 1, kimchi: 1 }, { food: 1 }, 65, 10, { gun: 0.12, atk: 0.04 }, '총 피해 +12% · 공격 +4%'), pudding: C1('딸기우유 푸딩', 1, { milk: 1, egg: 1 }, { food: 1 }, 35, 40, { luck: 0.22 }, '행운 +22%', 1),
    stew: C1('김치찌개', 2, { kimchi: 1, ham: 1 }, { water: 2, food: 1 }, 75, 45, { hpPct: 0.14, armor: 0.03 }, '체력 +14% · 피해 감소 +3%', 1), wrap: C1('상추쌈', 2, { lettuce: 2, ham: 1 }, { food: 1 }, 60, 35, { leech: 2, hpPct: 0.06 }, '처치 회복 +2 · 체력 +6%'),
    budae: C1('부대찌개', 3, { ramen: 1, ham: 1, kimchi: 1 }, { water: 2 }, 95, 55, { atk: 0.1, hpPct: 0.1, armor: 0.03 }, '공격 +10% · 체력 +10% · 피해 감소 +3%', 1), hotpot: C1('전투식량 전골', 3, { mre: 1, kimchi: 1, rice: 1 }, { water: 2 }, 95, 50, { hpPct: 0.12, crit: 0.06, bag: 6 }, '체력 +12% · 치명타 +6% · 가방 +6', 1),
  };
  // ───────── 시설 둘을 더한다
  Object.assign(D.FACILITIES, {
    kitchen: { name: '부엌', desc: ['기본 요리 4가지', '요리 8가지', '요리 10가지', '요리 12가지'], max: 3, cost: [{ scrap: 8, food: 3 }, { scrap: 18, parts: 5 }, { scrap: 30, parts: 12 }] },
    door: { name: '방벽', desc: ['방어 0', '방어 +3', '방어 +6', '방어 +10'], max: 3, cost: [{ scrap: 10, cloth: 4 }, { scrap: 22, parts: 6 }, { scrap: 40, parts: 14 }] },
  });
  // ───────── 이웃: job 은 잘하는 일(두 배). 배고프면 마음이 떠난다
  D.FOLK = {
    okja: { name: '박옥자', age: 62, was: '분식집 사장', job: 'kitchen', look: { pt: ['soyul', 1, 2, 0], coat: '#d85a7a', coat2: '#fff0d8', pants: '#4a3a5a', skin: '#e8b088', hair: '#b8b0b4', scarf: '#ffe08a', extra: 'pony', build: [0.86, 1.1, 1] }, hi: '“불만 있으면 밥은 내가 하지. 떡은 없어도 솜씨는 있어.”', say: ['“싱거우면 말해. 짜면 말하지 말고.”', '“가게 문 닫던 날 손님이 셋이었어. 다 어디 갔을까.”', '“네 숟가락은 따로 뒀다. 꼭 돌아와서 써.”'], aid: '“밥 식는다! 얼른 끝내고 와!”' },
    dongsu: { name: '최동수', age: 51, was: '열쇠공', job: 'door', look: { pt: ['taesik', 0, 0, 0], coat: '#4f6a4a', coat2: '#d8c08a', pants: '#3a342c', skin: '#c99468', hair: '#2c2620', scarf: '#c8a04a', extra: 'cap', build: [0.98, 1.12, 1.1] }, hi: '“여는 건 자신 있소. 그러니 못 열게 하는 법도 알지.”', say: ['“경첩이 우는 문은 배신을 안 하오.”', '“딸애 집 열쇠가 아직 주머니에 있소.”', '“이 문은 당신이 두드릴 때만 열리오.”'], aid: '“다리 묶었소! 지금이오!”' },
    seoyeon: { name: '윤서연', age: 29, was: '간호사', job: 'clinic', look: { pt: ['soyul', 0, 0, 0], coat: '#9fd8e0', coat2: '#ffffff', pants: '#3a4a6a', skin: '#f0c4a0', hair: '#3a2a3a', scarf: '#5ab0c0', extra: 'pony', build: [0.92, 0.88, 0.84] }, hi: '“붕대 감는 거, 저보다 못하시네요. 들어가도 되죠?”', say: ['“상처는 숨기지 마세요. 냄새로 알아요.”', '“병동에 불을 켜 두고 나왔어요. 누가 볼까 봐.”', '“이제 저도 여기 환자 명단에 이름 적을래요.”'], aid: '“숨 쉬어요! 아직 버틸 수 있어요!”' },
    haneul: { name: '이하늘', age: 24, was: '원예학과 학생', job: 'farm', look: { pt: ['hajun', 0, 0, 0], coat: '#7fc45a', coat2: '#f4e06a', pants: '#4a5a7a', skin: '#e8b890', hair: '#5a3a24', scarf: '#ff9a5a', extra: 'cap', build: [0.94, 0.9, 0.9] }, hi: '“씨앗 있어요. 상추, 고추, 토마토. 흙만 있으면 돼요.”', say: ['“오늘 싹이 셋 났어요. 이름도 지었어요.”', '“졸업 과제가 ‘옥상에서 살아남기’였어요. 진짜로요.”', '“봄까지만 버티면, 여긴 정원이 돼요.”'], aid: '“이거 먹고 힘내요! 우리 밭에서 난 거예요!”' },
    cheol: { name: '오철', age: 38, was: '전파사 주인', job: 'radio', look: { pt: ['taesik', 1, 2, 0], coat: '#5a5fae', coat2: '#ffb84a', pants: '#2c2c3a', skin: '#d8a47a', hair: '#1f1c26', scarf: '#ffb84a', extra: 'cap', build: [1, 1, 0.96] }, hi: '“당신 방송 들었습니다. 잡음이 심하던데, 고쳐 드리죠.”', say: ['“이 주파수, 매일 같은 시간에 누가 숨을 쉽니다.”', '“고장 난 건 버리는 게 아니라 아직 안 고친 겁니다.”', '“이제 북쪽까지 들립니다. 당신 목소리요.”'], aid: '“출력 최대! 귀 막으세요!”' },
    minjae: { name: '강민재', age: 22, was: '배달 아르바이트', job: 'bench', look: { pt: ['hajun', 1, 1, 1], coat: '#e0563a', coat2: '#2a2a34', pants: '#2a2a34', skin: '#e8b68c', hair: '#2a2028', scarf: '#ffffff', extra: 'cap', build: [0.97, 0.94, 0.92] }, hi: '“오토바이만 고치면 뭐든 구해 옵니다. 진짜로.”', say: ['“리뷰 별 다섯 개 부탁드려요. 농담이에요.”', '“골목은 제가 형보다 잘 알걸요.”', '“여기 주소 외웠어요. 우리 집이니까.”'], aid: '“배달 왔습니다! 받으세요!”' },
  };
  // 엔딩을 본 사람은 다른 사람의 이웃으로 찾아온다
  Object.assign(D.FOLK, {
    hajun: { name: '서하준', age: 27, was: '배달을 마친 사람', job: 'radio', past: 1, look: {}, hi: '“배달 왔습니다. 받는 사람, 여기 사는 전부요.”', say: ['“지우는 잘 지내요. 생일도 지났고요.”', '“이 동네 주소, 이제 제가 다 외워요.”', '“다음 배달은 같이 가요.”'], aid: '“엎드려요! 제가 맞힐게요!”' },
    soyul: { name: '한소율', age: 31, was: '출동을 마친 사람', job: 'clinic', past: 1, look: {}, hi: '“신고받고 왔어요. 이번엔 안 늦었죠?”', say: ['“윤서 씨 아기, 벌써 웃어요.”', '“맥박 좋네요. 겁도 좀 먹고요. 정상이에요.”', '“같이 돌아갈 사람이 있다는 게 제일 좋은 약이에요.”'], aid: '“붙잡아요! 안 놓쳐요!”' },
    taesik: { name: '마태식', age: 46, was: '길을 낸 사람', job: 'door', past: 1, look: {}, hi: '“벽이 약해 보여서 왔소. 부수러 온 건 아니고.”', say: ['“다리 다시 놨소. 이번엔 튼튼하게.”', '“무너뜨리는 건 순서, 쌓는 건 정성이오.”', '“이 집은 안 무너지오. 내가 봤소.”'], aid: '“비키시오! 한 방이면 되오!”' },
  });
  // 함께 나가면: 특기에 따라 돕는다
  D.PAL = { okja: '방을 비우면 체력 8% 회복', dongsu: '상자와 금고를 두 배 빨리 연다', seoyeon: '쓰러질 때 한 번 살려 낸다', haneul: '음식을 두 배로 찾는다', cheol: '20초마다 전파로 가까운 적을 멈춘다', minjae: '가방 +8, 이동 +6%', hajun: '멀리서 총으로 돕는다', soyul: '쓰러질 때 한 번 살려 내고 함께 벤다', taesik: '묵직한 한 방으로 적을 넘어뜨린다' };
  D.WORK = { kitchen: '요리 효과 +15%', farm: '매일 식량 +1', rain: '매일 물 +1', clinic: '이틀에 붕대 1개', bench: '매일 고철 +2', radio: '청취자 +1, 습격 날짜를 안다', door: '방어 +3', bed: '이웃 모두의 마음이 조금 더 는다' };
  // 밤 방송: 하루 한 번
  D.SAY = {
    here: { name: '“우리 여기 있어요.”', desc: '오늘 밤 누군가 문을 두드린다. 습격 위협 +2', listen: 2 }, ask: { name: '“남는 물자 있습니까.”', desc: '듣는 사람이 많을수록 물자가 온다', listen: 1 },
    song: { name: '노래 한 곡', desc: '이웃들의 마음이 풀린다. 청취자 +4, 습격 위협 +1', listen: 4 }, quiet: { name: '조용히 듣기만 한다', desc: '습격 위협 -2. 다시 뽑기 1개를 얻을 때도 있다', listen: 0 },
  };
  // ───────── 습관이 남은 감염자: 구역마다 몸이 기억하는 소리가 있다
  D.HABIT = {
    alley: { name: '1+1 행사 방송', label: '방송 켜기', on: '감염자들이 계산대 앞에 줄을 섰다', say: ['…영수증', '…1+1', '…봉투요'] }, mart: { name: '마감 할인 종', label: '종 울리기', on: '마감 할인이다. 모두 줄을 섰다', say: ['…반값', '…줄 서요', '…마지막'] }, metro: { name: '도착 안내음', label: '안내음 틀기', on: '열차가 들어온다. 모두 노란 선 뒤에 섰다', say: ['…막차', '…내려요', '…환승'] },
    hospital: { name: '번호표 호출기', label: '번호 부르기', on: '번호를 불렀다. 모두 창구로 간다', say: ['…내 차례', '…37번', '…보호자'] }, police: { name: '집합 호루라기', label: '호루라기 불기', on: '집합이다. 모두 한 줄로 섰다', say: ['…번호', '…이상 무', '…충성'] }, tower: { name: '퇴근 종', label: '퇴근 종 치기', on: '퇴근이다. 모두 출구에 줄을 섰다', say: ['…퇴근', '…수고', '…먼저 갑니다'] },
  };
  // ───────── 사람마다 다른 일
  D.GOAL = {
    hajun: { name: '깨지는 물건', a: '소포를 찾아라', b: '받는 집에 두고 와라', done: '배달 완료', bad: '소포가 부서졌다', st: { spd: 0.02 }, note: '세 번 맞으면 부서진다', log: ['받는 사람: 302호. 문틈으로 쪽지가 나왔다. ‘고맙습니다. 아직 셋이 살아요.’', '받는 사람: 옥상. 상자 안에서 아기 신발이 나왔다. 다행히 맞았다고 한다.', '오늘로 미배송 0건. 휴대폰에 그렇게 적고 한참 들여다보았다.'] },
    soyul: { name: '구조 요청', a: '다친 사람을 찾아라', b: '업고 빠져나가라', done: '구조 완료', bad: '시간이 다 됐다', st: { leech: 0.5 }, note: '업으면 느려지고, 시간이 흐른다', log: ['업힌 사람이 물었다. “몇 분 걸려요?” 이번에는 숫자를 말하지 않았다. “가요, 지금.”', '이송 기록을 다시 쓰기 시작했다. 시각, 상태, 이름. 이름은 꼭 묻는다.', '“7분 걸렸네요.” 업힌 사람이 웃었다. 나는 조금 울었다.'] },
    taesik: { name: '막힌 벽', a: '금 간 벽을 부숴라', b: '벽이 하나 남았다', done: '길을 냈다', bad: '', st: { fin: 0.03 }, note: '벽이 무너지면 가까운 적이 깔린다', log: ['벽 너머에 아이 그림이 있었다. 다리 위에 사람 하나가 서 있었다.', '무너뜨릴 때마다 순서를 센다. 이번에는 사람을 먼저 세었다.', '동네 사람들이 내가 낸 길에 이름을 붙였다. ‘태식로’. 민망해서 지우라고 했다.'] },
  };
  D.GOALN = [1, 3, 6];
  Object.assign(D.CONTAINERS, { relief: { name: '구호 상자', time: 1.2, rolls: [4, 5], gear: 0.5, tier: 1.4, only: ['food', 'water', 'meds', 'ammo'] },
    habit: { name: '스피커', time: 0.35, sp: 'habit', label: '켜기', tier: 1 }, gbox: { name: '깨지는 소포', time: 0.5, sp: 'goal', label: '소포 들기', tier: 2 }, gdoor: { name: '받는 집', time: 0.7, sp: 'goal', label: '문 앞에 두기', tier: 2 }, ghurt: { name: '다친 사람', time: 1.2, sp: 'goal', label: '업기', tier: 2 }, gwall: { name: '금 간 벽', time: 1.3, sp: 'goal', label: '부수기', tier: 2 },
  });

  // ═════════ 은신처 ═════════
  const has = (p, k) => p.folk.find((f) => f.k === k), at = (p, w) => p.folk.filter((f) => f.w === w);
  E.folkCap = (p) => 1 + p.fac.bed; E.folkAt = at;
  E.workMul = (p, w) => { let n = 0; for (const f of at(p, w)) if (f.m >= 1 && !(f.hurt > 0) && !f.out) n += D.FOLK[f.k].job === w ? 2 : 1; return n; };
  E.assign = function (p, k, w) { const f = has(p, k); if (!f) return; for (const o of p.folk) if (o !== f && o.w === w) o.w = f.w === w ? '' : f.w; f.w = f.w === w ? '' : w; };
  E.takeIn = function (p, k) { if (has(p, k) || p.folk.length >= E.folkCap(p)) return false; const j = D.FOLK[k].job; p.folk.push({ k, m: 3, w: at(p, j).length ? '' : j, s: 0 }); p.met[k] = 1; p.guest = ''; return true; };
  E.palOf = (p) => { const f = p.pal && has(p, p.pal); return f && !(f.hurt > 0) ? { k: f.k, x: 110, y: 0, hp: 3, cd: 1, dir: 1, w: 0, act: 0, sk: 8 } : null; };
  E.defence = (p) => [0, 3, 6, 10][p.fac.door] + E.workMul(p, 'door') * 3 + Math.floor(p.lv / 5) + (p.bar ? 3 : 0);
  E.cleared = (p) => { let n = 0; for (const z of D.ZONES) if (p.zones[z.id].boss) n++; return n; };
  E.threat = (p) => Math.max(1, 2 + D.DIFF[p.diff].raid + E.cleared(p) * 2 + Math.min(5, p.raid.n) + (p.said === 'here' ? 2 : p.said === 'song' ? 1 : p.said === 'quiet' ? -2 : 0));
  E.raidKnown = (p) => p.fac.radio >= 1 || E.workMul(p, 'radio') > 0 || p.raid.d <= 1;
  E.barricade = function (p) { if (p.bar || !E.canPay(p, { scrap: 4 })) return false; E.pay(p, { scrap: 4 }); p.bar = 1; return true; };
  E.airSay = function (p, k) { if (p.said) return null; p.said = k; const n = D.SAY[k].listen + (k === 'quiet' ? 0 : E.workMul(p, 'radio')); p.listen += n; return n; };
  // 음식 창고
  E.addGrubTo = (p, k, d) => p.larder.push({ k, d: d !== undefined ? d : D.GRUB[k].d ? p.day + D.GRUB[k].d : 0 });
  E.grubN = (p, k) => p.larder.filter((g) => g.k === k).length;
  E.takeGrub = function (p, k) { let b = -1; p.larder.forEach((g, i) => { if (g.k === k && (b < 0 || (g.d || 9999) < (p.larder[b].d || 9999))) b = i; }); if (b < 0) return null; const g = p.larder[b]; p.larder.splice(b, 1); return g; };
  E.canCook = function (p, id) { const c = D.DISH[id]; if (p.fac.kitchen < c.k || p.dish) return false; for (const k in c.need) if (E.grubN(p, k) < c.need[k]) return false; return E.canPay(p, c.mats); };
  E.cookLv = (p, id) => { const n = p.cook[id] || 0; return n >= 8 ? 2 : n >= 3 ? 1 : 0; };
  E.dishMul = (p, id) => 1 + E.cookLv(p, id) * 0.2 + Math.min(0.3, E.workMul(p, 'kitchen') * 0.15);
  const fillUp = (p, c) => { p.sat = clamp(p.sat + (c.sat || 0), 0, 100); p.hyd = clamp(p.hyd + (c.hyd || 0), 0, 100); p.hungry = p.sat < 30 || p.hyd < 30; };
  E.cookDish = function (p, id) { if (!E.canCook(p, id)) return false; const c = D.DISH[id]; for (const k in c.need) for (let i = 0; i < c.need[k]; i++) E.takeGrub(p, k); E.pay(p, c.mats); fillUp(p, c); p.cook[id] = (p.cook[id] || 0) + 1; p.dish = id; if (c.share) for (const f of p.folk) f.m = Math.min(5, f.m + 0.7); return true; };
  E.nibble = function (p) { if (p.sat >= 100 || !E.canPay(p, { food: 1 })) return false; E.pay(p, { food: 1 }); fillUp(p, { sat: 18 }); return true; };
  E.sip = function (p) { if (p.hyd >= 100 || !E.canPay(p, { water: 1 })) return false; E.pay(p, { water: 1 }); fillUp(p, { hyd: 22 }); return true; };
  // 도시락 여섯 칸(가로 셋, 세로 둘)
  E.packGrub = function (p, k, i) { let at0 = i; if (at0 === undefined || at0 < 0) { at0 = -1; for (let j = 0; j < 6; j++) if (at0 < 0 && !p.pocket[j]) at0 = j; } if (at0 < 0) return false; const g = E.takeGrub(p, k); if (!g) return false; const o = p.pocket[at0]; if (o) p.larder.push(o); p.pocket[at0] = g; return true; };
  E.unpack = function (p, i) { const g = p.pocket[i]; if (!g) return false; p.larder.push(g); p.pocket[i] = 0; return true; };
  E.swapPocket = function (p, i, j) { const a = p.pocket[i]; p.pocket[i] = p.pocket[j]; p.pocket[j] = a; };
  const EDGE = [[0, 1], [1, 2], [3, 4], [4, 5], [0, 3], [1, 4], [2, 5]];
  E.pairsOf = function (p) { const out = []; for (const e of EDGE) { const a = p.pocket[e[0]], b = p.pocket[e[1]]; if (!a || !b) continue; const q = D.PAIRS.find((x) => (x[0] === a.k && x[1] === b.k) || (x[1] === a.k && x[0] === b.k)); if (q && !out.some((o) => o.q === q)) out.push({ q, a: e[0], b: e[1] }); } return out; };
  // 가진 것으로 짝이 가장 많이 맞게 담는다
  E.autoPack = function (p) { for (let i = 0; i < 6; i++) E.unpack(p, i); const order = [0, 1, 2, 5, 4, 3], take = (k) => { for (const i of order) if (!p.pocket[i]) { E.packGrub(p, k, i); return; } }, room = () => order.some((i) => !p.pocket[i]); for (let n = 0; n < 6 && room(); n++) { let last = null; for (const i of order) if (p.pocket[i]) last = p.pocket[i].k; const own = E.pairsOf(p).map((o) => o.q); let q = last && D.PAIRS.find((x) => !own.includes(x) && ((x[0] === last && E.grubN(p, x[1])) || (x[1] === last && E.grubN(p, x[0])))); if (q) { take(q[0] === last ? q[1] : q[0]); continue; } q = D.PAIRS.find((x) => !own.includes(x) && E.grubN(p, x[0]) && E.grubN(p, x[1])); if (q) { take(q[0]); if (room()) take(q[1]); continue; } if (p.larder.length) take(p.larder[0].k); else break; } };
  // 능력치에 더하기: 도시락 짝꿍, 오늘 먹은 요리, 이웃, 청취자, 사람마다의 일
  E.campSt = function (p, add) { for (const o of E.pairsOf(p)) add(o.q[3], 1); if (p.dish && D.DISH[p.dish]) add(D.DISH[p.dish].st, E.dishMul(p, p.dish)); if (p.goals) add(D.GOAL[p.char].st, Math.min(6, p.goals)); const r = E.workMul(p, 'radio'); if (r) add({ luck: 0.04 }, r); if (p.listen >= 10) add({ luck: 0.05 }, 1); if (D.DIFF[p.diff].luck) add({ luck: D.DIFF[p.diff].luck }, 1); if (p.past.length) add({ hpPct: 0.04, atk: 0.03 }, p.past.length); };
  E.satMul = (p) => { const l = Math.min(p.sat, p.hyd); return l < 12 ? [0.78, 0.9] : l < 30 ? [0.9, 0.96] : l >= 70 ? [1.06, 1.03] : [1, 1]; };
  // 하루가 간다. 밤사이 있었던 일을 적어 둔다
  E.nextDay = function (p) {
    const R = Math.random, L = [], say = (t, c) => L.push({ t, c: c || 0 }), F = p.fac; p.day++; p.sat = Math.max(0, p.sat - 26); p.hyd = Math.max(0, p.hyd - 28 - (E.wx(p, p.day - 1) === 'heat' ? 14 : 0));
    const fo = F.farm + E.workMul(p, 'farm'), wa = F.rain + E.workMul(p, 'rain') + (E.wx(p, p.day - 1) === 'rain' ? 2 : 0); p.mats.food += fo; p.mats.water += wa; if (fo || wa) say(`텃밭과 빗물받이에서 ${fo ? `식량 ${fo}` : ''}${fo && wa ? ', ' : ''}${wa ? `물 ${wa}` : ''}`, 1);
    if (F.farm && (F.farm > 1 || p.day % 2 === 0)) { E.addGrubTo(p, 'lettuce'); say('상추를 한 줌 땄다', 1); }
    const b = E.workMul(p, 'clinic'); if (b && (b > 1 || p.day % 2 === 0) && p.items.bandage < E.itemMax(p, 'bandage')) { p.items.bandage++; say('의무실에서 붕대 1개를 만들었다', 1); } const s = E.workMul(p, 'bench'); if (s) { p.mats.scrap += s * 2; if (s > 1) p.mats.parts++; say(`작업대에서 고철 ${s * 2}개${s > 1 ? ', 부품 1개' : ''}`, 1); }
    // 상한 음식은 거름이 된다
    let rot = 0; const ok = (g) => !g.d || g.d > p.day; p.larder = p.larder.filter((g) => { if (ok(g)) return true; rot++; return false; }); for (let i = 0; i < 6; i++) if (p.pocket[i] && !ok(p.pocket[i])) { p.pocket[i] = 0; rot++; } if (rot) { p.mats.chem += rot; say(`상한 음식 ${rot}개를 거름으로 썼다. 화학물 ${rot}`, 0); }
    // 이웃이 먹는다
    if (p.folk.length) { let hungry = 0; for (const f of p.folk) { if (p.mats.food > 0) { p.mats.food--; f.m = Math.min(5, f.m + (f.w && D.FOLK[f.k].job === f.w ? 0.6 : 0.4) + E.workMul(p, 'bed') * 0.2); } else { f.m -= 1; hungry++; } } const w = Math.ceil(p.folk.length / 2); p.mats.water = Math.max(0, p.mats.water - w); if (hungry) say(`식량이 모자라 이웃 ${hungry}명이 굶었다`, 2); else say(`이웃 ${p.folk.length}명이 함께 먹었다`, 0); const gone = p.folk.filter((f) => f.m <= 0); if (gone.length) { say(`${gone.map((f) => D.FOLK[f.k].name).join(', ')}, 쪽지만 남기고 떠났다`, 2); p.folk = p.folk.filter((f) => f.m > 0); for (const f of gone) p.met[f.k] = 0; } }
    // 습격
    if (E.cleared(p) >= 1 && p.stats.runs >= 2) { p.raid.d--; if (p.raid.d <= 0) { const a = E.defence(p), t = E.threat(p); p.raid.n++; p.raid.d = 2 + ((R() * 2) | 0); if (a >= t) { p.mats.scrap += 3; p.mats.ammo += 4; p.listen += 2; for (const f of p.folk) f.m = Math.min(5, f.m + 0.4); say(`밤에 습격이 있었다. 막아 냈다 (방어 ${a}, 위협 ${t}). 고철 3, 탄약 4`, 1); } else { const f = Math.ceil(p.mats.food * 0.3), w = Math.ceil(p.mats.water * 0.3); p.mats.food -= f; p.mats.water -= w; let g = null; if (p.larder.length) { g = p.larder[(R() * p.larder.length) | 0]; p.larder.splice(p.larder.indexOf(g), 1); } for (const q of p.folk) q.m = Math.max(0.5, q.m - 0.6); say(`밤에 습격을 당했다 (방어 ${a}, 위협 ${t}). 식량 ${f}, 물 ${w}${g ? `, ${D.GRUB[g.k].name}` : ''}을 잃었다`, 2); } p.bar = 0; } else if (p.raid.d === 1) say('발소리가 가까워진다. 내일 밤 습격이 온다', 2); }
    // 방송의 답
    if (p.said === 'ask') { const n = 1 + Math.floor(p.listen / 8), ks = ['food', 'water', 'cloth', 'scrap', 'meds']; const got = {}; for (let i = 0; i < Math.min(7, n + 1); i++) { const k = ks[(R() * ks.length) | 0]; p.mats[k]++; got[k] = (got[k] || 0) + 1; } say(`방송을 들은 사람이 두고 갔다. ${Object.entries(got).map((q) => `${D.MATS[q[0]].name} ${q[1]}`).join(', ')}`, 1); } if (p.said === 'song') { for (const f of p.folk) f.m = Math.min(5, f.m + 0.8); say('노래가 끝나고도 한참 아무도 말이 없었다', 0); } if (p.said === 'quiet' && R() < 0.4) { p.rerolls++; say('잡음 속에서 쓸모 있는 말을 건졌다. 다시 뽑기 1', 1); }
    for (const f of p.folk) { if (f.hurt > 0) f.hurt--; f.out = 0; } const free = Object.keys(D.FOLK).filter((k) => !has(p, k) && (!D.FOLK[k].past || p.past.includes(k))), old = free.filter((k) => D.FOLK[k].past); if (free.length && p.stats.runs >= 1 && !p.guest && (old.length || p.said === 'here' || R() < 0.22 + Math.min(0.2, p.listen * 0.01) + (p.folk.length ? 0 : 0.25))) p.guest = old.length ? old[0] : free[(R() * free.length) | 0];
    p.said = ''; p.hungry = p.sat < 30 || p.hyd < 30; p.report = L;
  };
  // 마음이 차면 한마디씩 한다
  E.folkTalk = function (p) { for (const f of p.folk) { const n = f.m >= 5 ? 3 : f.m >= 4.2 ? 2 : f.m >= 3.5 ? 1 : 0; if (n > (f.s || 0)) { f.s = (f.s || 0) + 1; return { f, t: D.FOLK[f.k].say[f.s - 1], gift: f.s === 3 }; } } return null; };

  // ═════════ 탐사 ═════════
  const settle0 = E.settle; E.settle = function (p, sack, how) { p.dish = ''; const dead = how === 'dead', kp = D.DIFF[p.diff].keep, gl = (sack.grub || []).filter((g, i) => !dead || i % 5 < kp * 5), r = settle0(p, sack, how); for (const k of gl) E.addGrubTo(p, k); r.grub = gl; r.grubLost = (sack.grub || []).length - gl.length; return r; };
  const sack0 = P0.sack; P0.sack = function () { const s = sack0.call(this); s.grub = (this.grub || []).slice(); return s; };
  const pickW = (R, t) => { let s = 0; for (const k in t) s += t[k]; let r = R() * s; for (const k in t) { r -= t[k]; if (r <= 0) return k; } return Object.keys(t)[0]; };
  Object.assign(P0, {
    placeCamp() {
      this.grub = []; this.goal = null; this.aidN = 0; const p = this.p, H = D.HABIT[this.z.id], X = () => this.freeX(120, this.len - 120);
      for (const q of this.spread(this.first ? 1 : 3, (a) => a.kind === 'fight' || a.kind === 'elite')) this.into(q, () => this.addCont(X(), 0, 'habit'));
      if (this.wx === 'drop' && !this.first) for (const q of this.spread(2)) this.into(q, () => this.addCont(X(), 0, 'relief'));
      if (this.wx === 'herd' && !this.first) for (const q of this.rooms) if (q.kind === 'fight') this.into(q, () => { this.placeFoe(pickW(this.R, this.z.foes), {}); if (this.R() < 0.5) this.placeFoe(pickW(this.R, this.z.foes), {}); });
      if (this.boss) this.into(this.rooms.find((q) => q.kind === 'boss'), () => this.props.push({ id: this.pid++, k: 'bell', b: this.boss.type, x: 395, y: 0, w: 34, h: 66, hp: 1, used: 0, cd: 0, n: 3 }));
      if (this.mini) { const m = D.MINI[this.mini], q = this.rooms.find((a) => a.kind === 'elite'); this.into(q, () => { const o = this.foes.find((e) => e.elite); if (o) o.dead = o.gone = true; this.foes = this.foes.filter((e) => e !== o); const e = this.placeFoe(m.type, { elite: true }); e.hp = e.max = Math.round((e.max * 2.4 * D.ENEMIES.walker.hp) / D.ENEMIES[m.type].hp); e.cap = m.cap; this.cap0 = e; }); return; }
      if (this.first || this.deep) return; const c = p.char, G = (this.goal = { id: c, n: 0, need: c === 'taesik' ? 2 : 1, hp: 3, t: 95, on: false, done: false, bad: false }), put = (q, k, o) => this.into(q, () => this.addCont(X(), 0, k, o)), l = this.spread(3, (a) => a.kind !== 'secret');
      if (c === 'hajun' && l.length > 1) { put(l[0], 'gbox'); put(l[1], 'gdoor', { lock: true }); G.at = l[0].id; G.to = l[1].id; } else if (c === 'soyul') { put(l[0], 'ghurt'); G.at = l[0].id; } else if (c === 'taesik') { put(l[0], 'gwall'); put(l[1] || l[0], 'gwall'); } else this.goal = null;
      const g = p.grave; if (g && g.zi === this.zi) { const q = this.spread(1, (a) => a.kind === 'fight')[0]; if (q) this.into(q, () => { const e = this.spawn(this.zi > 2 ? 'runner' : 'walker', clamp(this.freeX(200, this.len - 200), 200, this.len - 200), 0, { elite: true }); e.me = 1; e.hp = e.max = Math.round(e.max * 1.35); e.h = 82; e.room = q.id; this.mine = e; }); }
    },
    // 짐이 무거우면 느려지고 소리가 커진다. 대신 가득 채워 나오면 덤이 있다
    load01() { return this.bagN / Math.max(1, this.st.bag); },
    heavy() { const k = this.load01(); return this.first ? 0 : k >= 0.9 ? 2 : k >= 0.65 ? 1 : 0; },
    slowK() { const G = this.goal; return [1, 0.95, 0.89][this.heavy()] * (G && G.id === 'soyul' && G.on && !G.done && !G.bad ? 0.92 : 1); },
    addGrub(k) { if (this.bagN >= this.st.bag) { let w = null; for (const m in this.bag) if (this.bag[m] > 0 && D.MATS[m].val < 2 && !(this.order && this.order.mat === m)) w = m; if (!w) { for (let i = 0; i < 6; i++) if (!this.p.pocket[i]) { this.p.pocket[i] = { k, d: D.GRUB[k].d ? this.p.day + D.GRUB[k].d : 0 }; return 2; } return 0; } this.bag[w]--; this.bagN--; } this.grub.push(k); this.bagN++; return 1; },
    tossGrub(i) { if (i < 0 || i >= this.grub.length) return; this.grub.splice(i, 1); this.bagN--; },
    // 도시락 꺼내 먹기: 싸우는 중에도 한 입은 된다
    eatPocket(i) { const g = this.p.pocket[i], p = this.pl; if (!g) return null; const f = D.GRUB[g.k], e = f.eat; this.p.pocket[i] = 0; if (e.wound) p.wound = 0; if (e.heal) this.heal(this.st.hp * e.heal); if (e.st) p.buffs.push({ t: e.t, st: e.st, id: 'grub' }); this.p.sat = clamp(this.p.sat + (e.sat || 0), 0, 100); this.p.hyd = clamp(this.p.hyd + (e.hyd || 0), 0, 100); this.p.hungry = this.p.sat < 30 || this.p.hyd < 30; this.refresh(); this.emit('ate', { k: g.k, x: p.x, y: p.y }); return f; },
    seeK() { return this.wx === 'fog' ? 0.55 : this.wx === 'dark' ? 0.7 : 1; },
    // 우두머리의 습관
    ringBell(q) { const b = this.boss; q.wob = 0.3; if (!this.gate || !b || b.dead || q.cd > 0) return; q.n--; q.cd = 14; if (q.n <= 0) q.used = 1; b.stagger = Math.max(b.stagger, 2.6); b.atk = null; b.ch = false; b.run = null; b.st = 'chase'; b.bow = 2.6; this.shots = this.shots.filter((s) => s.own); this.log.bell = (this.log.bell || 0) + 1; this.emit('bell', { b: q.b, x: q.x, y: -60 }); },
    // 함께 온 이웃
    palSave() { const a = this.pal; if (!a || a.hp <= 0 || a.saved || (a.k !== 'seoyeon' && a.k !== 'soyul')) return false; a.saved = 1; const p = this.pl; p.hp = this.st.hp * 0.35; p.wound = 0; this.emit('palSave', { k: a.k, x: p.x, y: p.y }); return true; },
    stepPal(dt) {
      const a = this.pal, p = this.pl; if (!a || a.hp <= 0) return; if (a.rm !== this.room.id) { a.rm = this.room.id; a.x = p.x - p.dir * 40; a.y = p.y; }
      const far = a.k === 'hajun' || a.k === 'cheol', big = a.k === 'taesik'; a.cd -= dt; if (a.act > 0) a.act -= dt; const f = this.foes.filter((e) => this.canAim(e) && e.aware && !e.b.lurk && Math.abs(e.x - p.x) < 330 && Math.abs(e.y - p.y) < 90).sort((m, n) => Math.abs(m.x - a.x) - Math.abs(n.x - a.x))[0], rg = far ? 260 : 54, tx = f && Math.abs(f.x - a.x) > rg * 0.8 ? f.x - sign(f.x - a.x) * rg * 0.7 : f ? a.x : p.x - p.dir * 46, d = tx - a.x, mv = Math.abs(d) > 14 ? sign(d) * Math.min(Math.abs(d) / dt, 190 + Math.max(0, Math.abs(d) - 160)) : 0;
      if (!(a.act > 0.15)) { a.x = clamp(a.x + mv * dt, 20, this.len - 20); a.w += Math.abs(mv) * dt; a.run = mv ? 1 : 0; if (mv) a.dir = sign(mv); else a.dir = f ? sign(f.x - a.x) : p.dir; } a.y += (p.y - a.y) * Math.min(1, 7 * dt);
      if (f && a.cd <= 0 && Math.abs(f.x - a.x) < rg + f.w / 2 + 8) { a.cd = big ? 2.1 : far ? 1.3 : 1.15; a.act = 0.35; a.dir = sign(f.x - a.x); if (far) this.emit('zap', { x: a.x + a.dir * 16, y: a.y - 36, x2: f.x, y2: f.y - f.h * 0.6 }); this.hitFoe(f, this.wdmg() * (big ? 0.95 : far ? 0.42 : a.k === 'soyul' ? 0.55 : 0.36), { src: 'echo', kx: a.dir * (big ? 240 : 60), poise: big ? 34 : 6 }); }
      if (a.k === 'cheol' && f && (a.sk -= dt) <= 0) { a.sk = 20; for (const e of this.foes) if (this.canAim(e) && Math.abs(e.x - a.x) < 260) e.stagger = Math.max(e.stagger, e.boss ? 0.8 : 2); this.emit('slam', { x: a.x, y: a.y, r: 240 }); }
      if (a.k === 'okja') { const hot = this.room.hot; if (a.hot && !hot && this.left() === 0) { this.heal(this.st.hp * 0.08); } a.hot = hot; }
    },
    habit(c) {
      const H = D.HABIT[this.z.id], s = c.x > this.len / 2 ? -1 : 1; let i = 0; for (const e of this.foes.filter((q) => !q.dead && !q.boss && !(q.charm > 0) && !(q.down > 0)).sort((a, b) => Math.abs(a.x - c.x) - Math.abs(b.x - c.x))) { e.lure = 8; e.lureX = clamp(c.x + s * (54 + i * 26), 30, this.len - 30); e.aware = false; e.st = 'idle'; e.sus = 0; e.hab = 8; e.hs = H.say[i % H.say.length]; e.atk = null; e.rageN = 0; i++; } this.log.habit = (this.log.habit || 0) + 1; this.emit('habit', { x: c.x, y: c.y, n: i });
    },
    goalWin() { const G = this.goal; if (!G || G.done || G.bad) return; G.done = true; this.emit('goal', { s: D.GOAL[G.id].done, x: this.pl.x, y: this.pl.y }); },
    goalAct(c) {
      const G = this.goal, p = this.pl; if (!G) return; if (c.k === 'gbox') { G.on = true; for (const q of this.rooms) for (const a of q === this.room ? this.conts : q.conts) if (a.k === 'gdoor') a.lock = false; this.emit('goal', { s: D.GOAL.hajun.b, x: p.x, y: p.y }); }
      else if (c.k === 'gdoor') this.goalWin(); else if (c.k === 'ghurt') { G.on = true; this.emit('goal', { s: D.GOAL.soyul.b, x: p.x, y: p.y }); }
      else { G.n++; this.emit('slam', { x: c.x, y: 0, r: 230 }); this.noise(c.x, 420); for (const e of this.foes) if (!e.dead && !(e.charm > 0) && Math.abs(e.x - c.x) < 230) { this.rawHit(e, Math.max(this.wdmg() * 2.6, e.max * (e.elite ? 0.25 : 0.6))); if (!e.dead) e.stagger = Math.max(e.stagger, 1.2); } for (let i = 0; i < 3; i++) this.dropMat(c.x + (i - 1) * 20, -40, i < 2 ? 'scrap' : 'parts', 1, true); if (G.n >= G.need) this.goalWin(); else this.emit('goal', { s: D.GOAL.taesik.b, x: p.x, y: p.y }); }
    },
    // 한동안 아무 일이 없으면 길 앞에 작은 일을 하나 놓는다. 한 판에 다섯 번까지
    stepLull(dt) {
      const p = this.pl; let hot = this.gate || this.room.hot || p.search || this.foes.some((e) => !e.dead && (e.aware || e.boss)); for (const e of this.ev) if (e.t === 'hit' || e.t === 'hurt' || e.t === 'kill' || e.t === 'open' || e.t === 'pick' || e.t === 'gear') hot = 1; this.lull = hot ? 0 : (this.lull || 0) + dt; if (this.lull < 3.2 || (this.lullN || 0) >= 5 || this.t < 5 || Math.abs(p.vx) < 40) return; const x = p.x + p.dir * 210; if (x < 90 || x > this.len - 90) return;
      this.lullN = (this.lullN || 0) + 1; this.lull = 0; if (this.R() < 0.55) { const l = Object.keys(this.z.loot), k = l[(this.R() * l.length) | 0]; this.dropMat(x, -20, k, 1 + ((this.R() * 2) | 0)); this.emit('lull', { x, k: 'find', m: k }); } else { this.spawn('crawler', x + p.dir * 60, 0, {}); this.emit('lull', { x, k: 'crawl' }); }
    },
    stepCamp(dt) {
      this.stepPal(dt); for (const q of this.props) if (q.k === 'bell') { if (q.cd > 0) q.cd -= dt; if (q.wob > 0) q.wob -= dt; } if (this.boss && this.boss.bow > 0) this.boss.bow -= dt;
      const G = this.goal, p = this.pl, b = this.boss; for (const e of this.foes) if (e.hab > 0) { e.hab -= dt; if (e.aware || e.dead || !(e.lure > 0)) e.hab = 0; }
      if (G && G.id === 'soyul' && G.on && !G.done && !G.bad) { G.t -= dt; if (G.t <= 0) { G.bad = true; this.emit('goalBad', { s: D.GOAL.soyul.bad }); } }
      // 마지막 싸움: 마음을 연 이웃과 방송을 듣던 사람들이 돕는다
      if (this.zi === D.ZONES.length - 1 && !this.deep && this.gate && b && !b.dead) {
        if (!this.aids) { this.aids = this.p.folk.filter((f) => f.m >= 3).sort((a, c) => c.m - a.m).slice(0, 3).map((f) => f.k); if (this.p.listen >= 25) this.aids.push('*'); }
        const k = b.hp / b.max; if (this.aids.length > this.aidN && k < [0.8, 0.58, 0.38, 0.2][this.aidN]) { const a = this.aids[this.aidN++], j = a === '*' ? '*' : D.FOLK[a].job;
          if (j === 'kitchen' || j === 'clinic') { if (j === 'clinic') p.wound = 0; this.heal(this.st.hp * (j === 'clinic' ? 0.4 : 0.3)); } else if (j === 'farm') { this.heal(this.st.hp * 0.2); p.stam = this.st.stam; p.buffs.push({ t: 20, st: { aspd: 0.2 }, id: 'aid' }); } else if (j === 'bench') { this.p.mats.ammo += 16; this.p.items.molotov += 2; p.buffs.push({ t: 20, st: { atk: 0.2 }, id: 'aid' }); } else { b.stagger = Math.max(b.stagger, j === 'door' ? 3 : 2); b.atk = null; b.st = 'chase'; if (j !== 'door') this.rawHit(b, b.max * (j === '*' ? 0.1 : 0.07)); }
          this.emit('aid', { who: a, x: p.x, y: p.y }); }
      }
    },
  });
  // 끼워 넣기
  const openSp0 = P0.openSp; P0.openSp = function (c, k) { if (k.sp === 'habit') this.habit(c); else if (k.sp === 'goal') this.goalAct(c); else openSp0.call(this, c, k); };
  const openCont0 = P0.openCont; P0.openCont = function (c) { const r = D.GRUBC[c.k]; openCont0.call(this, c); if (this.wx === 'dark' && !D.CONTAINERS[c.k].sp && this.R() < 0.6) { const m = pickW(this.R, this.roomLoot()); if (this.addMat(m, 1)) this.emit('mat', { id: m, n: 1, x: c.x, y: c.y - 20 }); } if (r && this.R() < r * (this.pal && this.pal.hp > 0 && this.pal.k === 'haneul' ? 2 : 1)) { const k = pickW(this.R, D.GRUBZ[this.z.id]), n = this.addGrub(k); this.emit('grub', { k, n, x: c.x, y: c.y }); } };
  const hitProp0 = P0.hitProp; P0.hitProp = function (q, d) { if (q.k === 'bell') this.ringBell(q); else hitProp0.call(this, q, d); };
  const calc0 = P0.calc; P0.calc = function () { const s = calc0.call(this), a = this.pal; if (this.wx === 'heat') s.streg *= 0.8; if (a && a.hp > 0) { if (a.k === 'minjae') { s.bag += 8; s.spd += 0.06; } if (a.k === 'dongsu') s.search *= 2; } return s; };
  const gain0 = P0.gainXp; P0.gainXp = function (n, x, y) { gain0.call(this, this.wx === 'herd' ? n * 1.35 : n, x, y); };
  const step0 = P0.step; P0.step = function (inp) { step0.call(this, inp); if (!this.over && !this.evt && !(this.stop > 0)) this.stepLull(1 / 60); if (!this.over && !this.evt && !(this.stop > 0)) this.stepCamp(1 / 60); };
  const noise0 = P0.noise; P0.noise = function (x, r) { noise0.call(this, x, r * [1, 1.2, 1.45][this.heavy()] * (this.wx === 'rain' ? 0.5 : 1)); };
  const hurt0 = P0.hurt; P0.hurt = function (dmg, x, src, o) { const h = this.pl.hp, r = hurt0.call(this, dmg, x, src, o), G = this.goal, a = this.pal; if (a && a.hp > 0 && !this.over && this.pl.hp < h - 0.5 && Math.abs(a.x - this.pl.x) < 130 && this.R() < 0.3) { a.hp--; this.emit('palHurt', { k: a.k, n: a.hp }); if (a.hp <= 0) this.refresh(); } if (G && G.id === 'hajun' && G.on && !G.done && !G.bad && this.pl.hp < h - 0.5) { G.hp--; if (G.hp <= 0) { G.bad = true; this.emit('goalBad', { s: D.GOAL.hajun.bad }); } else this.emit('crack', { x: this.pl.x, y: this.pl.y, n: G.hp }); } return r; };
  const kill0 = P0.kill; P0.kill = function (e, o) { const was = e.dead; kill0.call(this, e, o); if (e.cap && e.dead && !was) { this.dropGear(e.x, e.y - 30, 1.2, 1, ['melee', 'gun']); for (let i = 0; i < 3; i++) this.dropMat(e.x, e.y - 30, i ? 'scrap' : 'parts', 2, true); } if (e.me && e.dead && !was && this.p.grave) { const g = this.p.grave; this.p.grave = 0; for (const q of g.gear) this.drops.push({ x: e.x, y: e.y - 30, vx: (this.R() - 0.5) * 200, vy: -360, kind: 'gear', g: q, t: 0 }); for (const k in g.mats) for (let i = 0; i < Math.min(8, g.mats[k]); i++) this.dropMat(e.x, e.y - 30, k, 1, true); this.log.grave = 1; this.emit('grave', { x: e.x, y: e.y - 60 }); } };
  const finish0 = P0.finish; P0.finish = function (how) {
    if (this.over) return; const p = this.p, k = this.load01(), full = how === 'extract' && !this.first && k >= 0.9, sk = this.sack(), G = this.goal, first = this.first; if (G && how === 'extract' && G.id === 'soyul' && G.on && !G.bad) this.goalWin(); const a = this.pal, f0 = a && has(p, a.k); if (f0) { f0.out = 1; if (a.hp <= 0) f0.hurt = 3; else f0.m = Math.min(5, f0.m + 0.4); } finish0.call(this, how); const r = this.over; if (!r) return; if (this.mini && r.how === 'extract' && this.cap0 && this.cap0.dead) { p.pass[this.mini] = 1; r.mini = this.mini; }
    if (full) { r.full = {}; for (const m in this.bag) { const n = Math.floor(this.bag[m] * 0.25 + 0.5); if (n) { r.full[m] = n; p.mats[m] += n; } } }
    if (r.how === 'dead' && !this.deep && !first) { const gear = sk.gear.filter((g) => !p.gear.includes(g)).sort((a, b) => b.rar - a.rar).slice(0, 5); p.grave = { zi: this.zi, gear, mats: r.lost, day: p.day }; r.grave = 1; }
    if (G && G.done && how === 'extract') { p.goals = (p.goals || 0) + 1; p.mats.parts += 2; p.mats.food += 2; p.listen++; r.goal = { ok: 1, n: p.goals }; const i = D.GOALN.indexOf(p.goals); if (i >= 0) r.goal.log = D.GOAL[G.id].log[i]; if (p.goals % 3 === 0) { const l = []; for (const s in E.SLOTS) for (const c in D[E.SLOTS[s]]) if (D[E.SLOTS[s]][c].who === p.char) l.push([s, c]); const a = l[(this.R() * l.length) | 0], g = E.makeGear(p, this.R, a[0], a[1], 3, this.elv + 1); p.gear.push(g); E.dexGear(p, g); r.goal.g = g; r.gear.push(g); } } else if (G) r.goal = { ok: 0, bad: G.bad };
  };
  // 엔딩: 누구와 함께였는가
  D.ENDS = [['아무도 없는 은신처에 불을 켰다. 대답은 하나뿐이었지만, 하나는 있었다.', '혼자 닿은 목소리'], ['은신처로 돌아오자 이웃들이 문 앞에 나와 있었다. 밥이 식기 전이었다.', '함께 먹는 저녁'], ['그날 밤 도시 곳곳에서 창문이 하나씩 켜졌다. 세다가 그만두었다. 셀 수 없이 많았다.', '도시가 대답한 밤']];
  E.endOf = (p) => { const n = p.folk.filter((f) => f.m >= 3).length; return n >= 2 && p.listen >= 25 ? 2 : n >= 1 ? 1 : 0; };
  // 은신처로 돌아와 스스로 고를 때(시험용 자동 살림)
  // ───── 무기 작업대: 만들기, 승급, 부품 끼우기, 강화 물려받기
  // 부품은 무기 하나에 둘까지. 얻는 것이 있으면 잃는 것도 있다
  D.PART = {
    wire: { name: '철조망', pre: '철조망 감은', on: 'melee', c: '#c9d2d8', st: { crit: 0.12, cdmg: 0.25, aspd: -0.05 }, d: '치명타 +12%, 치명 피해 +25%, 공격 속도 -5%', cost: { scrap: 6, parts: 3 } },
    torch: { name: '기름 천', pre: '불붙은', on: 'melee', c: '#ff8a3a', st: { burn: 0.28, hush: -0.12 }, d: '발화 +28%, 소음 +12%', cost: { cloth: 5, chem: 5 } },
    prod: { name: '전기 충격기', pre: '전기 흐르는', on: 'melee', c: '#7fd8ff', st: { shock: 0.26, cdmg: -0.1 }, d: '감전 +26%, 치명 피해 -10%', cost: { parts: 7, chem: 2 } },
    lead: { name: '납 무게추', pre: '묵직한', on: 'melee', c: '#8f98a4', st: { atk: 0.16, fin: 0.2, aspd: -0.08 }, d: '공격력 +16%, 마무리 +20%, 공격 속도 -8%', cost: { scrap: 14, ammo: 10 } },
    wrap: { name: '손잡이 감기', pre: '손에 익은', on: 'melee', c: '#e0b48a', st: { aspd: 0.14, atk: -0.04 }, d: '공격 속도 +14%, 공격력 -4%', cost: { cloth: 10, meds: 2 } },
    hook: { name: '갈고리', pre: '갈고리 단', on: 'melee', c: '#ff6a72', st: { leech: 3, reach: 0.1, spd: -0.02 }, d: '처치 회복 +3, 사거리 +10%, 이동 -2%', cost: { scrap: 8, meds: 6 } },
    muffle: { name: '소음기', pre: '조용한', on: 'gun', c: '#4a5260', st: { hush: 0.35, sneak: 0.25, gun: -0.05 }, d: '소음 -35%, 기습 +25%, 총 피해 -5%', cost: { scrap: 8, parts: 6 } },
    mag: { name: '대용량 탄창', pre: '넉넉한', on: 'gun', c: '#c9a24a', st: { saver: 0.35, spd: -0.02 }, d: '탄약 안 쓸 확률 +35%, 이동 -2%', cost: { scrap: 10, ammo: 16 } },
    optic: { name: '조준경', pre: '조준경 단', on: 'gun', c: '#7fffd0', st: { crit: 0.12, cdmg: 0.2, aspd: -0.05 }, d: '치명타 +12%, 치명 피해 +20%, 공격 속도 -5%', cost: { parts: 9, chem: 2 } },
    barrel: { name: '강화 총열', pre: '강한', on: 'gun', c: '#a9b4bd', st: { gun: 0.18, hush: -0.12 }, d: '총 피해 +18%, 소음 +12%', cost: { scrap: 14, parts: 7 } },
    flame: { name: '소이탄', pre: '소이탄 쏘는', on: 'gun', c: '#ff8a3a', st: { burn: 0.26, gun: -0.06 }, d: '발화 +26%, 총 피해 -6%', cost: { chem: 9, ammo: 12 } },
    coil: { name: '감전탄', pre: '감전탄 쏘는', on: 'gun', c: '#7fd8ff', st: { shock: 0.24, gun: -0.06 }, d: '감전 +24%, 총 피해 -6%', cost: { parts: 8, ammo: 12 } },
  };
  // 만들 수 있는 무기: b 작업대 단계, 재료
  D.FORGE = {
    knife: { b: 0, cost: { scrap: 8, cloth: 2 } }, bat: { b: 0, cost: { scrap: 6, cloth: 5 } }, crowbar: { b: 0, cost: { scrap: 11 } }, machete: { b: 1, cost: { scrap: 16, cloth: 4, parts: 2 } }, axe: { b: 1, cost: { scrap: 20, cloth: 3, parts: 2 } }, hammer: { b: 1, cost: { scrap: 24, parts: 2 } },
    nailgun: { b: 0, cost: { scrap: 10, parts: 5 } }, crossbow: { b: 1, cost: { scrap: 14, cloth: 6, parts: 4 } }, pistol: { b: 1, cost: { scrap: 12, parts: 6, ammo: 6 } }, glock: { b: 1, cost: { scrap: 12, parts: 7, ammo: 8 } }, shotgun: { b: 1, cost: { scrap: 20, parts: 7, ammo: 8 } }, mp5: { b: 2, cost: { scrap: 18, parts: 11, ammo: 14 } }, k1a: { b: 2, cost: { scrap: 20, parts: 12, ammo: 14 } }, k2: { b: 2, cost: { scrap: 22, parts: 13, ammo: 16 } }, deagle: { b: 2, cost: { scrap: 22, parts: 12, chem: 4 } },
    m4: { b: 2, cost: { scrap: 24, parts: 15, ammo: 20 } }, ak47: { b: 3, cost: { scrap: 28, parts: 17, ammo: 24 } }, benelli: { b: 3, cost: { scrap: 28, parts: 17, ammo: 20 } }, k14: { b: 3, cost: { scrap: 26, parts: 20, ammo: 24 } }, k3: { b: 3, cost: { scrap: 30, parts: 18, ammo: 34 } }, m79: { b: 3, cost: { scrap: 26, parts: 16, chem: 16 } },
  };
  E.isWep = (g) => g.slot === 'melee' || g.slot === 'gun';
  E.forgeSlot = (b) => (D.MELEE[b] ? 'melee' : 'gun');
  // 만들지 못하는 까닭. 빈 글자면 만들 수 있다(재료는 따로 본다)
  E.forgeLock = (p, b) => (p.fac.bench < D.FORGE[b].b ? `작업대 ${D.FORGE[b].b}단계부터` : D.GUN[b] && D.GUN[b].lv > E.lootLv(p) + 2 ? `적 Lv ${D.GUN[b].lv - 2} 구역을 가면 열린다` : '');
  E.forgeRar = (p) => [1, 1, 2, 2][p.fac.bench];
  E.forgeWep = function (p, b, R) { if (E.forgeLock(p, b) || !E.canPay(p, D.FORGE[b].cost)) return null; R = R || Math.random; E.pay(p, D.FORGE[b].cost); const r = E.forgeRar(p) + (R() < 0.12 + p.fac.bench * 0.05 ? 1 : 0), g = E.makeGear(p, R, E.forgeSlot(b), b, r, E.lootLv(p) + 1); g.made = 1; p.gear.push(g); E.dexGear(p, g); return g; };
  // 승급: 등급을 한 칸 올린다. 걸작에서 전설로 갈 때만 강화 +5 가 있어야 한다
  D.RANK = [{ b: 0, cost: { scrap: 6, parts: 2 } }, { b: 1, cost: { scrap: 12, parts: 5, chem: 3 } }, { b: 2, cost: { scrap: 20, parts: 11, chem: 6 } }, { b: 3, plus: 5, cost: { scrap: 30, parts: 22, chem: 12, meds: 8 } }];
  E.rankLock = (p, g) => { const q = D.RANK[g.rar]; if (!q) return '가장 높은 등급이다'; return p.fac.bench < q.b ? `작업대 ${q.b}단계부터` : q.plus && g.plus < q.plus ? `강화 +${q.plus}부터` : ''; };
  E.rankWep = function (p, g, R) { if (E.rankLock(p, g) || !E.canPay(p, D.RANK[g.rar].cost)) return false; R = R || Math.random; E.pay(p, D.RANK[g.rar].cost); g.rar++; const t = E.makeGear(p, R, g.slot, g.base, g.rar, g.il); p.gid--; for (const a of t.aff) if (g.aff.length < D.RARITY[g.rar].aff && !g.aff.some((q) => q.id === a.id)) g.aff.push(a); if (g.rar >= 4) { g.u = t.u; E.dexGear(p, g); } return true; };
  // 부품
  E.fitN = (p, g) => (g.rar >= 3 || p.fac.bench >= 2 ? 2 : p.fac.bench >= 1 || g.rar >= 1 ? 1 : 0);
  E.fitWep = function (p, g, i, k) { if (!E.isWep(g) || i >= E.fitN(p, g) || D.PART[k].on !== g.slot || (g.fit && g.fit.includes(k)) || !E.canPay(p, D.PART[k].cost)) return false; E.pay(p, D.PART[k].cost); if (!g.fit) g.fit = ['', '']; g.fit[i] = k; return true; };
  E.fitOf = (g) => (g && g.fit ? g.fit.filter((k) => k) : []);
  // 강화 물려받기: 헌 무기를 녹여 새 무기에 강화를 옮긴다. 한 단계만 잃는다
  E.giveCost = (from) => ({ parts: 1 + Math.floor(from.plus / 2) });
  E.giveTo = function (p, g) { let b = 0; for (const q of p.gear) if (q !== g && q.slot === g.slot && q.plus - 1 > g.plus && (!b || q.plus > b.plus)) b = q; return b; };
  E.giveWep = function (p, from, to) { if (!from || from === to || from.slot !== to.slot || from.plus - 1 <= to.plus || !E.canPay(p, E.giveCost(from))) return false; E.pay(p, E.giveCost(from)); to.plus = Math.min(12, from.plus - 1); if (p.eq[from.slot] === from.id) p.eq[from.slot] = to.id; p.gear = p.gear.filter((q) => q !== from); return true; };
  // 은신처를 스스로 꾸리는 봇이 쓰는 작업대
  E.autoForge = function (p, R) {
    for (const s of ['melee', 'gun']) { const g0 = E.gearOf(p, s); if (g0) { const f = E.giveTo(p, g0); if (f) E.giveWep(p, f, g0); if (g0.rar < 3 || p.fac.bench >= 3) E.rankWep(p, g0, R); for (let i = 0; i < E.fitN(p, g0); i++) if (!g0.fit || !g0.fit[i]) { const l = Object.keys(D.PART).filter((k) => D.PART[k].on === s && !(g0.fit && g0.fit.includes(k)) && E.canPay(p, D.PART[k].cost)); if (l.length) E.fitWep(p, g0, i, l[(R() * l.length) | 0]); } } }
    if (E.lootLv(p) >= 4 && p.mats.scrap > 24 && p.mats.parts > 14) { const l = Object.keys(D.FORGE).filter((b) => !E.forgeLock(p, b) && E.canPay(p, D.FORGE[b].cost)); if (l.length) { const g = E.forgeWep(p, l[(R() * l.length) | 0], R); if (g && E.better(p, g)) E.equip(p, g); } }
  };
  E.autoCamp = function (p) { const best = Object.keys(D.DISH).filter((k) => E.canCook(p, k)).sort((a, b) => D.DISH[b].sat - D.DISH[a].sat)[0]; if (best) E.cookDish(p, best); while (p.sat < 60 && E.nibble(p)) { /* 먹는다 */ } while (p.hyd < 60 && E.sip(p)) { /* 마신다 */ } if (p.guest && p.folk.length < E.folkCap(p)) E.takeIn(p, p.guest); E.autoPack(p); };
})(typeof window !== 'undefined' ? window : globalThis);
