// 재고 없음 — 게임 데이터. 수치 조정은 대부분 이 파일에서 끝난다.
(function (root) {
  const D = {};
  D.VERSION = '3.0';

  // ───────── 등급
  D.RARITY = [
    { name: '낡은', color: '#b9b4ae', mul: 1.0, aff: 0 },
    { name: '쓸만한', color: '#7fd08a', mul: 1.14, aff: 1 },
    { name: '희귀한', color: '#5fb4ff', mul: 1.3, aff: 2 },
    { name: '걸작', color: '#c98bff', mul: 1.5, aff: 3 },
    { name: '전설의', color: '#ffb13d', mul: 1.8, aff: 4 },
  ];

  // ───────── 재료
  D.MATS = {
    scrap: { name: '고철', color: '#a9b4bd', val: 1 },
    cloth: { name: '천', color: '#d9a7a0', val: 1 },
    parts: { name: '부품', color: '#7fd6e8', val: 2 },
    chem: { name: '화학물', color: '#b6e36a', val: 2 },
    food: { name: '식량', color: '#f0c36b', val: 2 },
    water: { name: '물', color: '#6fb6ff', val: 2 },
    meds: { name: '약품', color: '#ff8d8d', val: 3 },
    ammo: { name: '탄약', color: '#e8d27a', val: 2 },
  };

  // ───────── 장비 기본형
  D.MELEE = {
    crowbar: { name: '쇠지렛대', dmg: 15, spd: 1.0, range: 52, poise: 10, wt: 1, cut: 0, kb: 0.95, look: 'crowbar' },
    bat: { name: '야구방망이', dmg: 14, spd: 0.92, range: 58, poise: 14, wt: 1.15, cut: 0, kb: 1.3, look: 'bat' },
    knife: { name: '식칼', dmg: 10.5, spd: 1.42, range: 42, poise: 5, crit: 0.08, wt: 0.6, cut: 1, kb: 0.45, look: 'knife' },
    axe: { name: '소방도끼', dmg: 20, spd: 0.72, range: 60, poise: 20, wt: 1.35, cut: 1, kb: 0.95, look: 'axe' },
    hammer: { name: '해머', dmg: 23, spd: 0.6, range: 56, poise: 30, wt: 1.6, cut: 0, kb: 1.55, look: 'hammer' },
    machete: { name: '정글도', dmg: 15, spd: 1.08, range: 56, poise: 9, wt: 0.95, cut: 1, kb: 0.65, look: 'machete' },
  };
  // 실제 총기. lv: 이 레벨 이상 물건부터 나온다 · mode: 쏘는 방식 · burst 점사 · heat 연사할수록 벌어짐 · kb 밀어냄 · boom 폭발
  D.GUN = {
    pistol: { name: 'K5', cls: '권총', cal: '9mm', mode: '단발', tip: '반동이 작고 다루기 쉽다', dmg: 26, cd: 0.42, pellets: 1, spread: 0.02, noise: 420, look: 'pistol', lv: 1, mz: 0.8, kick: 3 },
    glock: { name: '글록 17', cls: '권총', cal: '9mm', mode: '속사', tip: '누르는 만큼 빨리 나간다', dmg: 17, cd: 0.22, pellets: 1, spread: 0.04, noise: 380, ammoEvery: 2, look: 'glock', lv: 1, mz: 0.7, kick: 2.4 },
    deagle: { name: '데저트 이글', cls: '권총', cal: '.50 AE', mode: '강한 단발', tip: '한 발이 무겁다. 맞은 적이 밀려난다', dmg: 62, cd: 0.74, pellets: 1, spread: 0.02, noise: 620, pierce: 1, kb: 3.2, poise: 30, look: 'deagle', lv: 6, mz: 1.3, kick: 8 },
    mp5: { name: 'MP5', cls: '기관단총', cal: '9mm', mode: '연사', tip: '반동 없이 흩뿌린다. 가까울수록 좋다', dmg: 8.5, cd: 0.095, pellets: 1, spread: 0.05, heat: 0.05, noise: 300, ammoEvery: 4, auto: 1, reach: 420, look: 'mp5', long: 1, lv: 2, mz: 0.6, kick: 1.2 },
    k1a: { name: 'K1A', cls: '기관단총', cal: '5.56mm', mode: '연사', tip: '짧고 빠르다. 쏘면서 물러나기 좋다', dmg: 11, cd: 0.115, pellets: 1, spread: 0.06, heat: 0.07, noise: 420, ammoEvery: 3, auto: 1, look: 'k1a', long: 1, lv: 4, mz: 0.85, kick: 1.8 },
    k2: { name: 'K2 소총', cls: '돌격소총', cal: '5.56mm', mode: '3점사', tip: '한 번에 세 발. 멀리서도 모인다', dmg: 18, cd: 0.56, pellets: 1, burst: 3, gap: 0.065, spread: 0.014, noise: 520, ammoEvery: 3, reach: 640, look: 'k2', long: 1, lv: 5, mz: 1, kick: 2.6 },
    m4: { name: 'M4A1', cls: '돌격소총', cal: '5.56mm', mode: '연사', tip: '고르게 모여 맞는 연사', dmg: 12, cd: 0.125, pellets: 1, spread: 0.02, heat: 0.035, noise: 500, ammoEvery: 3, auto: 1, reach: 620, look: 'm4', long: 1, lv: 8, mz: 0.9, kick: 1.7 },
    ak47: { name: 'AK-47', cls: '돌격소총', cal: '7.62mm', mode: '강한 연사', tip: '세지만 오래 쏘면 튄다. 끊어 쏘자', dmg: 19, cd: 0.16, pellets: 1, spread: 0.03, heat: 0.12, noise: 600, ammoEvery: 2, auto: 1, pierce: 1, kb: 1.6, look: 'ak47', long: 1, lv: 9, mz: 1.15, kick: 3.4 },
    shotgun: { name: '레밍턴 870', cls: '산탄총', cal: '12게이지', mode: '펌프', tip: '가까이서 여섯 알을 한꺼번에', dmg: 15, cd: 0.95, pellets: 6, spread: 0.2, noise: 620, reach: 280, kb: 2.4, look: 'shotgun', long: 1, lv: 1, mz: 1.35, kick: 9 },
    benelli: { name: '베넬리 M4', cls: '산탄총', cal: '12게이지', mode: '자동 산탄', tip: '펌프질 없이 연달아 쏜다', dmg: 10, cd: 0.54, pellets: 6, spread: 0.24, noise: 600, reach: 250, kb: 1.8, look: 'benelli', long: 1, lv: 10, mz: 1.25, kick: 7 },
    k14: { name: 'K14', cls: '저격소총', cal: '7.62mm', mode: '저격', tip: '화면 끝까지 줄지은 적을 꿰뚫는다', dmg: 140, cd: 1.5, pellets: 1, spread: 0, pierce: 6, cost: 2, noise: 760, reach: 900, kb: 3, poise: 40, look: 'k14', long: 1, lv: 11, mz: 1.5, kick: 11 },
    k3: { name: 'K3', cls: '경기관총', cal: '5.56mm', mode: '제압 사격', tip: '오래 쏠수록 빨라진다', dmg: 9.5, cd: 0.125, pellets: 1, spread: 0.055, heat: 0.02, spin: 0.45, noise: 640, ammoEvery: 4, auto: 1, reach: 600, look: 'k3', long: 1, lv: 12, mz: 1.05, kick: 2 },
    m79: { name: 'M79', cls: '유탄발사기', cal: '40mm', mode: '폭발', tip: '포물선으로 날아가 터진다', dmg: 88, cd: 1.7, pellets: 1, spread: 0, boom: 92, cost: 3, noise: 800, reach: 460, look: 'm79', long: 1, lv: 13, mz: 1, kick: 8 },
    crossbow: { name: '석궁', cls: '석궁', cal: '볼트', mode: '조용한 관통', tip: '소리가 거의 없다. 두 명을 꿰뚫는다', dmg: 52, cd: 1.05, pellets: 1, spread: 0, pierce: 2, noise: 60, look: 'crossbow', long: 1, lv: 1, mz: 0, kick: 3 },
    nailgun: { name: '네일건', cls: '공구', cal: '못', mode: '연사', tip: '조용하고 못이 싸다', dmg: 11, cd: 0.14, pellets: 1, spread: 0.06, noise: 160, ammoEvery: 3, auto: 1, look: 'nailgun', lv: 1, mz: 0.5, kick: 1.4 },
  };
  D.gunHit = (q) => q.dmg * q.pellets * (q.burst || 1) * (q.boom ? 1.3 : 1);
  D.ARMOR = {
    jacket: { name: '작업 재킷', hp: 16, armor: 0.03 },
    vest: { name: '방검 조끼', hp: 8, armor: 0.08 },
    padding: { name: '오토바이 보호대', hp: 24, armor: 0.02 },
    raincoat: { name: '방호 우의', hp: 12, armor: 0.05 },
  };
  D.CHARM = {
    watch: { name: '멈춘 손목시계', st: { cdr: 0.06 } },
    photo: { name: '가족사진', st: { hpPct: 0.06 } },
    lighter: { name: '지포 라이터', st: { burn: 0.1 } },
    coin: { name: '행운의 동전', st: { luck: 0.12 } },
    whistle: { name: '호루라기', st: { crit: 0.05 } },
  };
  // 머리·손·다리·발: 작은 능력 하나. 덧붙는 능력은 큰 장비의 절반쯤
  D.HEAD = { hardhat: { name: '안전모', st: { hp: 9, armor: 0.01 } }, gasmask: { name: '방독면', st: { armor: 0.025 } }, goggles: { name: '야간 고글', st: { luck: 0.07 } }, beanie: { name: '털모자', st: { hp: 6, streg: 0.08 } } };
  D.HANDS = { work: { name: '작업 장갑', st: { atk: 0.04 } }, leather: { name: '가죽 장갑', st: { aspd: 0.035 } }, tactical: { name: '전술 장갑', st: { crit: 0.03 } }, rubber: { name: '고무장갑', st: { shock: 0.05 } } };
  D.LEGS = { cargo: { name: '카고 바지', st: { bag: 2 } }, knee: { name: '무릎 보호대', st: { armor: 0.02, hp: 4 } }, denim: { name: '청바지', st: { hp: 11 } } };
  D.FEET = { boots: { name: '안전화', st: { hp: 7, armor: 0.01 } }, sneakers: { name: '운동화', st: { spd: 0.035 } }, hiking: { name: '등산화', st: { stam: 9 } }, soft: { name: '고무창 신발', st: { hush: 0.1 } } };
  // 부위 순서와 이름. w 는 전리품 추첨 무게
  D.SLOT = { head: { name: '머리', w: 9 }, armor: { name: '몸', w: 17 }, hands: { name: '손', w: 9 }, legs: { name: '다리', w: 9 }, feet: { name: '발', w: 9 }, charm: { name: '장신구', w: 12 }, melee: { name: '근접', w: 24 }, gun: { name: '총', w: 15 } };
  // 작은 장비의 버릇: 종류마다 하나. 수치가 아니라 쓰는 방식이 달라진다(효과는 engine 의 this.pk)
  D.PERK = {
    hardhat: '방에 들어와 처음 맞는 한 대는 피해가 절반', gasmask: '독과 가스에 다치지 않고, 붕대 회복 +20%', goggles: '완벽 회피 뒤 4초 동안 치명타 확률 +18%', beanie: '체력이 40% 아래면 받는 피해 -16%',
    work: '마무리 타격 피해 +12%', leather: '회피한 뒤 3초 동안 공격 속도 +15%', tactical: '빈틈이나 비틀거리는 적에게 피해 +12%', rubber: '맞으면 때린 적이 감전되어 멈칫한다',
    cargo: '바로 쓰기의 회복이 두 배, 한 번 더 쓸 수 있다', knee: '맞은 뒤 무적 시간 +0.25초', denim: '붕대를 절반 시간에 감고, 감는 동안 받는 피해 -40%',
    boots: '회피로 스치는 적을 밀쳐 비틀거리게 한다', sneakers: '회피에 드는 기력 -30%, 회피 직후 첫 타 피해 +20%', hiking: '회피한 뒤 2.5초 동안 받는 피해 -15%', soft: '적이 알아채기 전 첫 타 피해 +60%, 소리로 덜 깨운다',
  };
  D.STAT = { hp: '체력', armor: '피해 감소', luck: '행운', streg: '기력 회복', atk: '공격력', aspd: '공격 속도', crit: '치명타', shock: '감전', bag: '가방', spd: '이동', stam: '기력', hush: '소음 감소', cdr: '재사용 감소', hpPct: '최대 체력', burn: '발화' };
  D.AFFIX = [
    { id: 'atk', name: '공격력', lo: 0.05, hi: 0.13, pct: 1 },
    { id: 'aspd', name: '공격 속도', lo: 0.04, hi: 0.09, pct: 1 },
    { id: 'crit', name: '치명타', lo: 0.03, hi: 0.07, pct: 1 },
    { id: 'cdmg', name: '치명 피해', lo: 0.1, hi: 0.28, pct: 1 },
    { id: 'hp', name: '체력', lo: 6, hi: 18, pct: 0 },
    { id: 'armor', name: '피해 감소', lo: 0.02, hi: 0.05, pct: 1 },
    { id: 'spd', name: '이동 속도', lo: 0.02, hi: 0.06, pct: 1 },
    { id: 'luck', name: '행운', lo: 0.05, hi: 0.13, pct: 1 },
    { id: 'burn', name: '발화 확률', lo: 0.05, hi: 0.12, pct: 1 },
    { id: 'shock', name: '감전 확률', lo: 0.05, hi: 0.11, pct: 1 },
    { id: 'cdr', name: '재사용 감소', lo: 0.03, hi: 0.08, pct: 1 },
    { id: 'leech', name: '처치 회복', lo: 1, hi: 3, pct: 0 },
  ];

  // ───────── 능력 카드 (레벨업마다 3장 중 1장)
  D.CARDS = {
    heavy: { name: '묵직한 손', desc: '근접·총기 피해 +12%', max: 5, st: { atk: 0.12 }, icon: 'fist' },
    quick: { name: '빠른 손놀림', desc: '공격 속도 +8%', max: 5, st: { aspd: 0.08 }, icon: 'swift' },
    vital: { name: '급소 찌르기', desc: '치명타 확률 +6%', max: 5, st: { crit: 0.06 }, icon: 'eye' },
    cruel: { name: '무자비', desc: '치명타 피해 +25%', max: 4, st: { cdmg: 0.25 }, icon: 'skull' },
    tough: { name: '맷집', desc: '최대 체력 +18', max: 5, st: { hp: 18 }, icon: 'heart' },
    thick: { name: '겹쳐 입기', desc: '6초 동안 안 맞으면 보호막이 생긴다. 최대 체력의 {w}%. 받는 피해 -2%', max: 4, st: { armor: 0.02, ward: 1 }, icon: 'shield' },
    light: { name: '잽싼 발', desc: '회피하면서 공격하면 달려가며 벤다. 피해 {c}%. 이동 속도 +2%', max: 4, st: { spd: 0.02, cut: 1 }, icon: 'boot' },
    breath: { name: '깊은 호흡', desc: '기력 회복 +25%, 최대 기력 +10', max: 3, st: { streg: 0.25, stam: 10 }, icon: 'lung' },
    rummage: { name: '뒤지기 고수', desc: '수색 속도 +30%, 수색 경험치 +20%', max: 3, st: { search: 0.3, sxp: 0.2 }, icon: 'box' },
    lucky: { name: '매의 눈', desc: '행운 +12% (좋은 물건이 더 잘 나온다)', max: 4, st: { luck: 0.12 }, icon: 'clover' },
    pack: { name: '큰 배낭', desc: '가방 칸 +5, 최대 체력 +10', max: 3, st: { bag: 5, hp: 10 }, icon: 'bag' },
    feast: { name: '악착같이', desc: '처치할 때마다 체력 +3', max: 4, st: { leech: 3 }, icon: 'drop' },
    hush: { name: '발소리 죽이기', desc: '소음 -25%, 기습 피해 +35%', max: 3, st: { hush: 0.25, sneak: 0.35 }, icon: 'moon' },
    counter: { name: '되받아치기', desc: '회피 직후 첫 타격 피해 +45%', max: 4, st: { counter: 0.45 }, icon: 'swap' },
    flame: { name: '기름 묻은 날', desc: '타격 시 15% 확률로 불을 붙인다', max: 4, st: { burn: 0.15 }, icon: 'fire' },
    volt: { name: '전기 충격', desc: '타격 시 13% 확률로 번개가 옮겨 간다. 옮겨 갈 적이 없으면 그 적을 다시 때린다', max: 4, st: { shock: 0.13 }, icon: 'bolt' },
    boom: { name: '터지는 시체', desc: '쓰러뜨리면 {b}% 확률로 시체가 터진다. 우두머리와 정예는 마무리 타격이 터질 수 있다', max: 4, st: { boom: 0.25 }, icon: 'bomb' },
    saver: { name: '아껴 쏘기', desc: '세 번 때리면 다음 한 발은 공짜, 피해 +{s}%', max: 3, st: { charge: 1 }, icon: 'gun' },
    focus: { name: '침착함', desc: '스킬로 처치하거나 빈틈을 맞히면 모든 스킬 {f}초 단축. 재사용 -8%, 스킬 피해 +15%', max: 4, st: { cdr: 0.08, focus: 1, skl: 0.15 }, icon: 'clock' },
    wide: { name: '크게 휘두르기', desc: '세 번째 타격이 등 뒤까지 벤다. 마무리 타격 피해 +20%', max: 4, st: { back: 1, fin: 0.2 }, icon: 'arc' },
  };
  // 두 카드를 각각 need 단계까지 올리면 등장하는 진화
  // 단계에 따라 달라지는 값 (n: 고른 뒤 단계)
  D.GRADE = [{ name: '일반', color: '#c9c2d2', b: 0, w: 58 }, { name: '희귀', color: '#5fb4ff', b: 0.5, w: 27 }, { name: '영웅', color: '#c98bff', b: 1, w: 11 }, { name: '전설', color: '#ffb13d', b: 2, w: 4 }];
  // 갈래와 하는 일(수치 없이). 수치는 등급에 따라 달라 화면에서 계산해 보여 준다
  D.CARDK = { heavy: ['공격'], quick: ['공격'], vital: ['공격'], cruel: ['공격'], tough: ['생존'], thick: ['방어', '6초 동안 안 맞으면 보호막이 생긴다'], light: ['기동', '회피하면서 공격하면 달려가며 벤다'], breath: ['기동'], rummage: ['탐색'], lucky: ['탐색', '좋은 물건이 더 잘 나온다'], pack: ['탐색'], feast: ['생존', '쓰러뜨릴 때마다 회복한다'], hush: ['기동', '발소리가 작아지고 기습이 세진다'], counter: ['공격', '회피 직후 첫 타격이 세진다'], flame: ['원소', '때리면 불이 붙는다'], volt: ['원소', '때리면 번개가 옮겨 간다'], boom: ['원소', '쓰러진 적이 터진다'], saver: ['사격', '세 번 때리면 다음 한 발은 공짜로 세게 나간다'], focus: ['기술', '스킬로 처치하거나 빈틈을 맞히면 스킬이 빨리 돌아온다'], wide: ['공격', '세 번째 타격이 등 뒤까지 벤다'] };
  D.CARD_VAL = { ward: (n) => 2 + n, cut: (n) => 70 + 40 * n, charge: (n) => 60 + 70 * n, focus: (n) => 1 + n, boom: (n) => 25 * n };
  D.cardDesc = (c, n) => D.CARDS[c].desc.replace('{w}', D.CARD_VAL.ward(n)).replace('{c}', D.CARD_VAL.cut(n)).replace('{s}', D.CARD_VAL.charge(n)).replace('{f}', D.CARD_VAL.focus(n)).replace('{b}', D.CARD_VAL.boom(n));
  D.EVOS = {
    inferno: { name: '업화', from: ['flame', 'boom'], need: 2, desc: '불타는 적을 처치하면 반드시 폭발하고 불이 번진다', icon: 'fire' },
    storm: { name: '뇌우', from: ['volt', 'quick'], need: 2, desc: '번개가 4명까지 튀고 매 10번째 타격은 벼락', icon: 'bolt' },
    reaper: { name: '사신', from: ['vital', 'cruel'], need: 2, desc: '체력 25% 이하의 적은 치명타로 즉사(보스 제외)', icon: 'skull' },
    ghost: { name: '그림자 걸음', from: ['counter', 'light'], need: 2, desc: '회피가 적을 베고 지나가며 기력 소모 절반', icon: 'moon' },
    fortress: { name: '강철 피부', from: ['tough', 'thick'], need: 2, desc: '20초마다 피해 1회를 완전히 막는다', icon: 'shield' },
    jackpot: { name: '대박 체질', from: ['lucky', 'rummage'], need: 2, desc: '수색할 때 20% 확률로 물건이 두 배', icon: 'clover' },
    quake: { name: '땅울림', from: ['wide', 'heavy'], need: 3, desc: '마무리 타격이 충격파를 내보낸다', icon: 'arc' },
    vampire: { name: '생존 본능', from: ['feast', 'tough'], need: 2, desc: '체력 40% 이하일 때 피해 +30%, 처치 회복 두 배', icon: 'drop' },
  };

  // ───────── 스킬 (kind 는 engine.castSkill 에서 처리)
  D.SKILLS = {
    rush: { name: '총알 배송', desc: '앞으로 돌진하며 지나친 적을 벤다', cd: 6, kind: 'dash', dist: 210, mul: 1.7 },
    patch: { name: '응급 처치', desc: '충격기로 주변 적을 때려 밀어내고 체력 7%를 회복한다. 맞은 적마다 3%씩 더(셋까지)', cd: 7, kind: 'heal', pct: 0.07, per: 0.03, push: 270, mul: 1.75 },
    smash: { name: '철거 망치', desc: '땅을 내리쳐 주변을 모두 때린다', cd: 7, kind: 'slam', r: 130, mul: 2.1 },

    vanish: { name: '잠적', desc: '3초간 적이 나를 놓친다. 첫 타격은 치명타', cd: 13, kind: 'stealth', dur: 3 },
    snare: { name: '올가미 덫', desc: '덫 3개를 뿌려 적을 묶고 때린다', cd: 9, kind: 'trap', n: 3, mul: 1.5 },
    stim: { name: '각성 주사', desc: '6초간 공격 속도·이동 속도 증가, 초당 체력 회복', cd: 15, kind: 'buff', dur: 6, st: { aspd: 0.35, spd: 0.2, atk: 0.15 }, regen: 2 },
    flask: { name: '독성 플라스크', desc: '독 웅덩이를 만드는 병을 던진다', cd: 7, kind: 'cloud', r: 85, dur: 5, mul: 0.55, color: '#a4e05a' },
    bash: { name: '방패 돌격', desc: '방패로 밀고 나가며 피해를 막는다', cd: 8, kind: 'dash', dist: 170, mul: 1.5, stun: 1.4, guard: 1.5 },
    charge: { name: '발파 장약', desc: '잠시 뒤 터지는 폭탄을 붙인다', cd: 7, kind: 'bomb', r: 120, mul: 2.8, delay: 0.9 },

    phantom: { name: '유령 난무', desc: '화면 안의 적을 차례로 벤다', cd: 26, kind: 'blink', n: 7, mul: 3 },
    overdrive: { name: '초과 근무', desc: '8초간 폭주. 달리는 동안 가까운 적에게 번개가 친다', cd: 28, kind: 'buff', dur: 8, style: 'clock', trail: 70, trailR: 160, trailMul: 0.75, st: { spd: 0.45, aspd: 0.4, shock: 0.5 } },
    sentry: { name: '고물 포탑', desc: '12초간 자동으로 쏘는 포탑을 세운다', cd: 20, kind: 'turret', dur: 12, mul: 0.95 },
    bribe: { name: '물량 공세', desc: '하늘에서 택배 상자가 쏟아져 터진다. 절반은 가까운 적에게', cd: 24, kind: 'barrage', n: 9, mul: 2.15, aim: 5, style: 'parcel', safe: 0.4 },
    surgery: { name: '정밀 절개', desc: '전방을 7번 베고 입힌 피해의 일부를 회복', cd: 18, kind: 'flurry', n: 7, mul: 1.15, leech: 0.11 },
    halo: { name: '구원의 빛', desc: '체력 24% 회복, 큰 충격파, 3초간 무적에 가까운 보호', cd: 30, kind: 'heal', pct: 0.24, push: 460, mul: 5, guard: 3, style: 'halo' },
    plague: { name: '역병', desc: '넓은 독안개. 안에서 죽은 적은 다시 독을 퍼뜨린다', cd: 22, kind: 'cloud', r: 190, dur: 8, mul: 0.95, boss: 1.25, spread: true, color: '#8fdc4a' },
    tame: { name: '면역 반응', desc: '가까운 감염자 둘을 15초간 아군으로 만든다. 강한 감염자는 6초', cd: 24, kind: 'charm', n: 2, dur: 15, durElite: 6 },
    bulwark: { name: '철옹성', desc: '5초간 피해 80% 감소, 끝나면 모은 충격을 터뜨린다', cd: 24, kind: 'bulwark', dur: 5, mul: 3.5, r: 200, style: 'steel' },
    warden: { name: '일망타진', desc: '사슬로 주변 적을 끌어모아 내리친다. 우두머리는 느려진다', cd: 20, kind: 'pull', r: 300, mul: 3.6, style: 'chain', safe: 0.4 },
    demolish: { name: '구역 철거', desc: '땅에서 콘크리트가 줄지어 솟는다. 강한 적에게는 뒤쪽이 모인다', cd: 24, kind: 'line', n: 6, mul: 3.4, style: 'rubble', safe: 0.4 },
    napalm: { name: '불바다', desc: '바닥을 불길로 뒤덮는다', cd: 22, kind: 'cloud', r: 200, dur: 7, mul: 1.6, boss: 1.25, fire: true, color: '#ff8a3a' },
  };

  // ───────── 직업: 5레벨 1차, 12레벨 2차
  D.JOBS = {
    runner: { name: '그림자 배달부', tier: 1, color: '#3fe0d0', move: 'slip', desc: '소음과 거리를 지배한다. 회피와 기습 특화', skill: 'vanish', st: { spd: 0.08, sneak: 0.4, crit: 0.06, hpPct: 0.06 }, next: ['phantomist', 'racer'] },
    scav: { name: '수집가', tier: 1, color: '#c98a4b', move: 'packswing', desc: '덫과 배낭. 누구보다 많이 들고 나온다', skill: 'snare', st: { luck: 0.15, bag: 8, search: 0.3, hpPct: 0.06 }, next: ['tinker', 'dealer'] },
    medic: { name: '전투 의무병', tier: 1, color: '#ff5a5a', move: 'jab', desc: '스스로를 강화하며 끝까지 버틴다', skill: 'stim', st: { leech: 1, aspd: 0.05 }, next: ['surgeon', 'savior'] },
    toxic: { name: '독성 연구원', tier: 1, color: '#a4e05a', move: 'coat', desc: '독으로 넓은 자리를 잠식한다', skill: 'flask', st: { cdr: 0.1, atk: 0.06 }, next: ['plaguedoc', 'immune'] },
    guard: { name: '방패꾼', tier: 1, color: '#9fc4e0', move: 'parry', desc: '막고 밀어붙인다. 단단한 최전선', skill: 'bash', st: { armor: 0.08, hpPct: 0.12 }, next: ['castle', 'jailer'] },
    blaster: { name: '폭파 전문가', tier: 1, color: '#ff9a3c', move: 'nail', desc: '한 방의 폭발에 모든 것을 건다', skill: 'charge', st: { atk: 0.1, boom: 0.12 }, next: ['razer', 'pyro'] },

    phantomist: { name: '유령', tier: 2, color: '#b58cff', twist: { id: 'after', delay: 0.25, m: 0.22 }, tip: '마지막 공격을 그림자가 한 번 더 벤다', desc: '보이지 않는 사이에 끝낸다', skill: 'phantom', st: { crit: 0.1, cdmg: 0.4, hpPct: 0.2, armor: 0.06 } },
    racer: { name: '질주자', tier: 2, color: '#ffe14d', twist: { id: 'accel', v: 0.02, max: 5, dur: 1.8, lunge: 200 }, tip: '맞힐수록 손이 빨라진다', desc: '멈추지 않는 번개', skill: 'overdrive', st: { spd: 0.08, aspd: 0.12, shock: 0.12, leech: 2, hpPct: 0.24, armor: 0.07 } },
    tinker: { name: '고물 기술자', tier: 2, color: '#d9a441', twist: { id: 'cog', m: 0.3, n: 2, r: 260 }, tip: '마지막 공격에서 톱니가 튀어 나간다', desc: '포탑이 대신 싸운다', skill: 'sentry', st: { cdr: 0.12, gun: 0.25, hpPct: 0.26, armor: 0.08 } },
    dealer: { name: '암거래상', tier: 2, color: '#ffcf5a', twist: { id: 'haggle', v: [0.9, 1, 1.1, 1.45, 2] }, tip: '마지막 공격의 피해를 흥정한다. 대박이면 두 배', desc: '운과 물량으로 밀어붙인다', skill: 'bribe', st: { luck: 0.25, boom: 0.15, hpPct: 0.37, armor: 0.1 } },
    surgeon: { name: '야전 외과의', tier: 2, color: '#ff4a6a', twist: { id: 'suture', low: 0.4 }, tip: '약해진 적에게 마지막 공격은 반드시 치명타', desc: '베면서 살아난다', skill: 'surgery', st: { aspd: 0.05, crit: 0.04, hpPct: 0.18, armor: 0.04, leech: 2 } },
    savior: { name: '구원자', tier: 2, color: '#ffe08a', twist: { id: 'warmth', max: 0.05 }, tip: '넘친 회복이 보호막이 된다', desc: '쓰러지지 않는 빛', skill: 'halo', st: { atk: 0.27, armor: 0.03, hpPct: 0.13 } },
    plaguedoc: { name: '역병 의사', tier: 2, color: '#7fd02f', twist: { id: 'spread', need: 3, r: 120, n: 2 }, tip: '독이 밴 적이 죽으면 옆으로 옮는다', desc: '죽음이 죽음을 부른다', skill: 'plague', st: { atk: 0.2, cdr: 0.08, hpPct: 0.18, armor: 0.07 } },
    immune: { name: '면역자', tier: 2, color: '#5fe0a0', twist: { id: 'train', need: 3, cut: 0.25, boss: 0.1 }, tip: '독이 밴 적은 나를 약하게 때린다', desc: '감염자를 부린다', skill: 'tame', st: { hpPct: 0.14, atk: 0.09 } },
    castle: { name: '요새', tier: 2, color: '#c6d6e4', twist: { id: 'ring', win: 0.22, r: 90, m: 0.8 }, tip: '막는 시간이 길고, 막으면 충격이 되돌아간다', desc: '걸어 다니는 벽', skill: 'bulwark', st: { armor: 0.02 } },
    jailer: { name: '교도관', tier: 2, color: '#8f9fd0', twist: { id: 'drag', r: 150, slow: 0.6 }, tip: '마지막 공격이 앞의 적을 끌어온다', desc: '모아서 한 번에', skill: 'warden', st: { atk: 0.21, reach: 0.12, hpPct: 0.12, armor: 0.02 } },
    razer: { name: '해체왕', tier: 2, color: '#c4b8a8', twist: { id: 'crack', dx: 70, m: 0.35 }, tip: '폭발이 앞에서 한 번 더 터진다', desc: '구역째로 날려 버린다', skill: 'demolish', st: { atk: 0.12, boom: 0.2, hpPct: 0.28, armor: 0.04 } },
    pyro: { name: '방화광', tier: 2, color: '#ff6a2a', twist: { id: 'ember', r: 45, t: 1.5, m: 0.2 }, tip: '폭발한 자리에 불이 남는다', desc: '모두 태운다', skill: 'napalm', st: { burn: 0.25, atk: 0.1, hpPct: 0.24, armor: 0.07 } },
  };
  // ───────── 스킬 트리: 레벨마다 1점. 스킬 셋은 위력→숙련·범위→갈림길, 몸은 세 갈래
  D.TREE = {
    skill: { p: { name: '위력', max: 3, up: 0.12 }, c: { name: '숙련', max: 2, up: 0.08 }, s: { name: '범위', max: 2, up: 0.14 }, fork: 4 },
    body: {
      fight: { name: '전투', icon: 'fist', nodes: [{ id: 'f1', name: '단련', max: 3, st: { atk: 0.03 }, desc: '공격력 +3%' }, { id: 'f2', name: '급소 공부', max: 2, st: { crit: 0.02 }, desc: '치명타 +2%' }, { id: 'f3', name: '숨통 끊기', max: 1, desc: '체력 30% 아래인 적에게 피해 +20%' }] },
      live: { name: '생존', icon: 'heart', nodes: [{ id: 's1', name: '체력 단련', max: 3, st: { hp: 8 }, desc: '체력 +8' }, { id: 's2', name: '굳은살', max: 2, st: { armor: 0.015 }, desc: '피해 감소 +1.5%' }, { id: 's3', name: '두 번째 숨', max: 1, desc: '판마다 한 번, 쓰러질 때 체력 25%로 일어난다' }] },
      loot: { name: '수색', icon: 'bag', nodes: [{ id: 'l1', name: '짐 꾸리기', max: 3, st: { bag: 2 }, desc: '가방 +2칸' }, { id: 'l2', name: '빠른 손', max: 2, st: { search: 0.12 }, desc: '수색 속도 +12%' }, { id: 'l3', name: '길눈', max: 1, desc: '지도에 모든 방과 비밀 방이 처음부터 보인다' }] },
    },
    // 갈림길: 둘 중 하나. 효과는 engine 의 fork(). 자주 못 쓰는 스킬일수록 세고 길다(E.forkVal)
    forks: {
      echo: '조금 뒤 가장 가까운 적 발밑이 한 번 더 터진다. 피해 {v}%', guard: '쓴 뒤 {t}초 동안 피해를 {c}% 막고, 때린 적에게 {v}%로 되돌린다', haste: '쓴 뒤 {t}초 동안 이동 +20%, 공격 속도 +{v}%', drain: '쓴 뒤 {t}초 동안 때릴 때마다 회복하고, 넘친 만큼 보호막이 된다', chain: '쓴 뒤 때리는 {n}번에 번개가 함께 친다. 피해 {v}%', refund: '쓴 뒤 {t}초 동안 처치하거나 우두머리를 때리면 재사용이 {v}%씩 줄어든다(두 번까지)', burn: '쓴 뒤 {t}초 동안 때리면 불이 붙고, 불길이 피해 {v}%를 더한다',
    },
    tune: { rush: { refund: { v: 35 } }, snare: { echo: { v: 260 }, refund: { v: 35 } }, halo: { burn: { v: 45, t: 10 }, haste: { v: 50, t: 10 } }, warden: { echo: { v: 640 }, refund: { v: 35 } }, demolish: { burn: { v: 38 }, guard: { t: 6 } }, napalm: { haste: { v: 50 }, echo: { v: 620 } }, bribe: { burn: { v: 55 }, drain: { m: 0.34, t: 9 } }, surgery: { chain: { v: 110 }, haste: { v: 45 } }, sentry: { chain: { v: 130 } }, tame: { haste: { v: 50 } }, overdrive: { chain: { v: 110 } }, smash: { echo: { v: 180 } } }, // 갈림길 세기 고침: { 스킬: { 효과: { 값 } } }
    pick: {
      rush: [['refund', '당일 배송'], ['chain', '착불']], patch: [['haste', '다시 현장으로'], ['guard', '감싸 안기']], smash: [['echo', '여진'], ['drain', '흔들림 없이']],
      vanish: [['haste', '빈 골목'], ['burn', '불씨 남기기']], snare: [['echo', '이중 덫'], ['refund', '덫 회수']], stim: [['chain', '과각성'], ['drain', '안정제']], flask: [['echo', '깨진 유리'], ['refund', '연속 투약']], bash: [['guard', '버티기'], ['echo', '벽 허물기']], charge: [['burn', '백린'], ['echo', '이중 장약']],
      phantom: [['drain', '산 자의 숨'], ['refund', '다음 사람']], overdrive: [['chain', '정전기'], ['guard', '잔상']], sentry: [['guard', '엄폐물'], ['chain', '방전 코일']], bribe: [['burn', '유류 할증'], ['drain', '뒷돈']], surgery: [['haste', '수술 리듬'], ['chain', '제세동']], halo: [['haste', '빛을 따라'], ['burn', '타는 빛']],
      plague: [['drain', '항체'], ['refund', '전염']], tame: [['guard', '인간 방패'], ['haste', '무리의 피']], bulwark: [['drain', '재정비'], ['burn', '달군 철판']], warden: [['echo', '추가 형량'], ['refund', '다음 수감자']], demolish: [['guard', '방폭벽'], ['burn', '잔불']], napalm: [['haste', '열기'], ['echo', '유폭']],
    },
  };
  D.JOB_LV = [5, 12];

  // ───────── 기본 공격: 1차 직업마다 하나. t 시간 · m 피해 · rng 사거리 · lunge 전진 · kx·ky 밀침 · poise 무너짐 · fin 마무리 · pose 자세
  // 판정은 동작의 34~62%, 62%부터는 이동·점프로 끊고 나갈 수 있다. 회피는 언제나 끊는다
  D.MOVES = {
    base: { name: '세 번 치기', tip: '세 번째가 세다', steps: [{ t: 0.34, m: 1, pose: 1 }, { t: 0.34, m: 1.08, pose: 2 }, { t: 0.46, m: 1.55, pose: 3, fin: 1 }] },
    slip: { name: '스쳐 베기', tip: '세 번째 공격이 적을 지나쳐 등 뒤로 간다', turn: 0.15, steps: [{ t: 0.28, m: 0.8, pose: 1 }, { t: 0.28, m: 0.85, pose: 2 }, { t: 0.42, m: 1.5, pose: 3, fin: 1, pass: 110, behind: 40, dash: 60, kx: 0, ky: 0 }] },
    packswing: { name: '배낭 후리기', tip: '세 번째는 배낭으로 멀리 날린다', matP: 0.6, steps: [{ t: 0.32, m: 0.95, pose: 1 }, { t: 0.32, m: 1, pose: 2 }, { t: 0.5, m: 1.65, pose: 6, fin: 1, rng: 1.35, kx: 380, bag: 1 }] },
    jab: { name: '잰걸음 찌르기', tip: '네 번 찌르고 조금 회복한다', proc: 0.72, heal: 0.008, steps: [{ t: 0.24, m: 0.66, pose: 4, lunge: 90 }, { t: 0.24, m: 0.66, pose: 4, lunge: 90 }, { t: 0.24, m: 0.7, pose: 4, lunge: 90 }, { t: 0.4, m: 1.5, pose: 5, fin: 1 }] },
    coat: { name: '바른 날', tip: '때릴수록 독이 쌓인다', tox: { max: 5, dur: 3, m: 0.05 }, steps: [{ t: 0.3, m: 0.85, pose: 1 }, { t: 0.3, m: 0.9, pose: 2 }, { t: 0.44, m: 1.35, pose: 3, fin: 1 }] },
    parry: { name: '막고 치기', tip: '때리는 순간 맞으면 막아 낸다', block: { win: 0.18, cut: 0.7, up: 0.4 }, steps: [{ t: 0.36, m: 0.9, pose: 7, poise: 1.8 }, { t: 0.34, m: 1.1, pose: 2 }, { t: 0.5, m: 1.75, pose: 3, fin: 1 }] },
    nail: { name: '못 박고 터뜨리기', tip: '세 번째 공격이 터진다', blast: { delay: 0.12, r: 60, m: 0.45, noise: 160 }, steps: [{ t: 0.34, m: 0.95, pose: 1 }, { t: 0.34, m: 1, pose: 2 }, { t: 0.46, m: 1.3, pose: 3, fin: 1 }] },
  };

  // ───────── 주인공 3명
  D.CHARS = {
    hajun: {
      name: '서하준', age: 27, role: '택배 기사', line: '배달지는 전부 외웠다. 이제 남은 건 물건을 되찾아 오는 일.',
      base: { hp: 100, atk: 1.0, spd: 1.12, crit: 0.08, bag: 28, luck: 0.05 }, weapon: 'crowbar', skill: 'rush', jobs: ['runner', 'scav'],
      look: { coat: '#2fb7a0', coat2: '#1d7f72', pants: '#3a3550', skin: '#f0c3a0', hair: '#241a26', extra: 'cap', scarf: '#ff4d36' },
      trait: '빠른 발, 넓은 가방',
    },
    soyul: {
      name: '한소율', age: 31, role: '응급구조사', line: '마지막 출동은 아직 끝나지 않았다.',
      base: { hp: 100, atk: 1.0, spd: 1.04, crit: 0.12, bag: 24, luck: 0 }, weapon: 'knife', skill: 'patch', jobs: ['medic', 'toxic'],
      look: { coat: '#f2f0ea', coat2: '#e4483f', pants: '#2c3b58', skin: '#f5cfb4', hair: '#4a2320', extra: 'pony', scarf: '#2fcfae' },
      trait: '때리며 회복, 높은 치명타',
    },
    taesik: {
      name: '마태식', age: 46, role: '철거 기사', line: '부수는 건 평생 해 온 일이다. 이번엔 길을 내려고 부순다.',
      base: { hp: 118, atk: 1.1, spd: 0.93, crit: 0.05, bag: 24, luck: 0 }, weapon: 'hammer', skill: 'smash', jobs: ['guard', 'blaster'],
      look: { coat: '#f08a24', coat2: '#b55b12', pants: '#4a4038', skin: '#d9a27c', hair: '#6b645f', extra: 'helmet', scarf: '#c9302c' },
      trait: '강한 한 방, 튼튼한 몸',
    },
  };

  // ───────── 감염자
  D.ENEMIES = {
    walker: { name: '걷는 자', hp: 42, dmg: 11, spd: 46, range: 38, wind: 0.55, rec: 0.7, xp: 9, poise: 12, h: 62, w: 24 },
    runner: { name: '뛰는 자', hp: 30, dmg: 9, spd: 138, range: 36, wind: 0.46, rec: 0.5, xp: 12, poise: 8, h: 60, w: 22 },
    crawler: { name: '기는 자', hp: 26, dmg: 10, spd: 72, range: 40, wind: 0.48, rec: 0.64, xp: 10, poise: 8, h: 26, w: 40, lurk: true },
    spitter: { name: '뱉는 자', hp: 34, dmg: 10, spd: 40, range: 270, wind: 0.75, rec: 1.3, xp: 14, poise: 8, h: 64, w: 24, ranged: 'acid' },
    bloater: { name: '부푼 자', hp: 78, dmg: 24, spd: 34, range: 46, wind: 0.95, rec: 0.9, xp: 18, poise: 30, h: 70, w: 44, burst: 100 },
    screamer: { name: '비명꾼', hp: 32, dmg: 4, spd: 60, range: 210, wind: 0.9, rec: 3.2, xp: 18, poise: 6, h: 64, w: 22, scream: true },
    riot: { name: '진압복', hp: 95, dmg: 16, spd: 52, range: 42, wind: 0.6, rec: 0.8, xp: 24, poise: 36, h: 66, w: 28, front: 0.7 },
  };
  D.BOSSES = {
    manager: { name: '점장', title: '24시간 영업 중', hp: 1650, dmg: 28, spd: 74, xp: 90, h: 92, w: 46, moves: ['swipe', 'charge', 'volley'], look: 'manager', sig: ['till', 'markdown'] },
    butcher: { name: '정육 담당', title: '오늘의 특가', hp: 3685, dmg: 37.3, spd: 66, xp: 140, h: 104, w: 58, moves: ['swipe', 'slam', 'charge'], tune: { swipe: 1.15, slam: 1.1 }, look: 'butcher', sig: ['hook', 'chop'] },
    driver: { name: '막차 기관사', title: '종착역입니다', hp: 8700, dmg: 60, spd: 96, xp: 190, h: 96, w: 44, moves: ['charge', 'swipe', 'summon', 'leap'], look: 'driver', sig: ['train', 'transfer'] },
    nurse: { name: '수간호사', title: '면회 사절', hp: 15200, dmg: 72, spd: 80, xp: 240, h: 98, w: 42, moves: ['volley', 'swipe', 'leap', 'summon'], tune: { swipe: 0.9 }, look: 'nurse', sig: ['lights', 'drip'] },
    captain: { name: '진압대장', title: '해산하라', hp: 33858, dmg: 98.8, spd: 78, xp: 300, h: 106, w: 60, moves: ['charge', 'slam', 'swipe', 'volley'], tune: { slam: 1.1, charge: 0.95 }, look: 'captain', sig: ['wall', 'gas'] },
    chorus: { name: '합창', title: '모든 주파수의 목소리', hp: 64000, dmg: 158, rest: 0.88, spd: 84, xp: 600, h: 128, w: 72, moves: ['slam', 'volley', 'summon', 'leap', 'charge'], look: 'chorus', sig: ['voices', 'borrow'] },
  };

  // ───────── 우두머리 스킬. wind 예고 · rec 끝난 뒤 쉬는 시간(빈틈) · cd 다시 쓰기까지 · min·max 쓸 수 있는 거리 · dmg 우두머리 피해의 배수
  // 고유 스킬(sig): 1번은 싸움 시작부터, 2번은 체력 절반 아래에서만
  D.BOSS_MOVES = {
    swipe: { wind: 0.5, max: 100, rec: 0.5 }, slam: { wind: 0.8, max: 220, rec: 0.85 }, charge: { wind: 0.75, min: 130, rec: 0.8 }, volley: { wind: 0.65, rec: 0.5 }, summon: { wind: 0.8, rec: 0.5 }, leap: { wind: 0.55, rec: 0.5 },
    till: { name: '계산대 밀기', say: '계산은 하고 가셔야죠.', wind: 0.9, rec: 1.2, cd: 9, dmg: 0.9, v: 380, w: 70, h: 44, foe: 0.3, lend: 1 },
    markdown: { name: '마감 떨이', say: '마감합니다. 전부 떨이.', wind: 0.7, rec: 0.9, cd: 11, dmg: 0.7, gap: 110, fall: 0.9, step: 0.3, r: 42 },
    hook: { name: '갈고리', say: '이리 와. 달아 줄게.', wind: 0.95, rec: 1.5, cd: 10, dmg: 0.5, len: 330, h: 34, max: 330, pull: 60, then: 0.55, lend: 1 },
    chop: { name: '토막 내기', say: '한 근만 더.', wind: 0.7, next: 0.42, rec: 1.8, cd: 12, dmg: 0.8, n: 3, step: 70, w: 90, max: 260 },
    train: { name: '임시 열차', say: '열차가 들어옵니다. 물러서 주십시오.', wind: 1.6, rec: 0.6, cd: 13, dmg: 0.8, v: 1050, w: 330, h: 48, self: 1.1 },
    transfer: { name: '환승 돌진', say: '갈아타실 분은, 지금.', wind: 0.8, next: 0.6, rec: 0.5, cd: 15, dmg: 0.8, n: 3, v: 540, stuck: 1.9 },
    lights: { name: '소등', say: '소등 시간입니다.', wind: 0.7, rec: 1.1, cd: 13, dmg: 0.9, dark: 4, wait: 0.8, sting: 0.9, len: 170, sick: 4, lend: 1 },
    drip: { name: '수액 걸기', say: '움직이면 바늘이 부러져요.', wind: 0.7, rec: 0.7, cd: 14, gap: 180, heal: 0.005, dur: 8, cap: 0.05, uses: 2, stun: 1.4 },
    wall: { name: '방패 벽', say: '밀어.', wind: 0.7, rec: 1.2, cd: 13, dmg: 0.9, v: 60, dur: 3, front: 0.2, back: 1.25, shove: 0.6, len: 105, max: 330, lend: 1 },
    gas: { name: '최루탄', say: '해산하라. 마지막 경고다.', wind: 0.8, rec: 0.9, cd: 14, dmg: 0.2, r: 70, dur: 4, gap: 310 },
    voices: { name: '두 성부', say: '따라 불러.', wind: 1, rec: 1.3, cd: 14, dmg: 0.5, n: 4, step: 0.75, v: 330, swell: 0.35 },
    borrow: { name: '빌려 온 목소리', cd: 12, slow: 1.15 },
  };

  // ───────── 전투·밤 규칙
  D.RULES = {
    bossOpen: 1.75, bossGuard: 0.8, // 빈틈일 때 / 아닐 때 우두머리가 받는 피해(지속 피해 제외)
    bossOver: { hp: 0, dmg: 0, max: 4, first: 0.68 }, // 0 유지: 레벨을 올린 만큼 확실히 유리해야 한다(총괄 결정). first 는 생애 첫 탐사 보정
    bossLv: 0.06, bossXp: 0.6, chain: 0.5, // 레벨당 피해 증가, 경험치 배율, 체력 절반 뒤 연속 공격 확률
    chainWind: { swipe: 0.44, slam: 0.55, leap: 0.45 },
    last: 0.22, // 공격 직전 이 시간 동안 안 끊긴다
    cue: 0.38, // 맞기 이만큼 전부터 하얗게 빛난다. 보고 0.2~0.33초 뒤에 회피를 누르면 피해진다
    gap: 25, gapV: 120, // 적끼리 이만큼은 벌려 선다(예고가 겹쳐 보이지 않게)
    hurtCut: 0.9, // 날로 마무리하면 이 시간 동안 다리가 풀려 절반 속도로 걷는다
    lvHeal: 0.15, meal: 0.12,
    dusk: 15, nightGear: 1.6, nightTier: 1, nightXp: 1.4, nightSpawn: 4.4, nightMin: 2.4, nightStep: 0.35, nightDmg: 1.3, nightSpawnFirst: 12, // 밤이 길수록 더 자주 온다
    elite: { dmg: 1.55, hp: 1.35, rest: 0.45 }, // 위험한 방의 정예
    petBoss: 0.45, // 아군이 된 감염자가 우두머리에게 주는 피해
    wound: { at: 0.18, part: 0.4, max: 0.4 }, // 깊은 상처: 한 번에 최대 체력의 at 넘게 맞으면 그 피해의 part 는 이번 판에 회복되지 않는다
    chaser: { zone: 2, hp: 3, spd: 105, warn: 2 }, // 추격자: 해가 지면 화면 밖의 적 하나가 끝까지 쫓아온다
    evoWeight: 4, // 짝 카드가 준비된 진화 재료의 등장 가중치
  };

  // ───────── 구역 (time 해 질 때까지 초, hpK·dmgK 일반 적 배율)
  D.ZONES = [
    { id: 'alley', name: '편의점 골목', lv: 1, chunks: 7, boss: 'manager', time: 94, hpK: 1.25, dmgK: 1.35, foes: { walker: 6, crawler: 2 }, dens: 1.0, loot: { food: 4, water: 4, scrap: 3, cloth: 3, ammo: 1 }, theme: 'alley', rule: { id: 'alarm', name: '경보기', tip: '차나 라디오를 때리면 적이 몰려간다', on: '감염자가 소리에 끌렸다', none: '소리가 울린다', n: 2, r: 520, dur: 6 }, part: '안테나' },
    { id: 'mart', name: '대형마트', lv: 3, chunks: 8, boss: 'butcher', time: 100, hpK: 1.25, dmgK: 3.39, foes: { walker: 5, runner: 3, crawler: 2 }, dens: 1.15, loot: { food: 5, water: 4, cloth: 4, scrap: 3, chem: 2 }, theme: 'mart', rule: { id: 'rack', name: '기우는 진열대', tip: '진열대는 두 번 치면 넘어간다', warnText: '기운다', on: '와르르', n: 3, reach: 130, mul: 3, stun: 1.6, boss: 1.1, delay: 0.5 }, part: '배터리' },
    { id: 'metro', name: '지하철 환승역', lv: 6, chunks: 8, boss: 'driver', time: 106, hpK: 1.45, dmgK: 5.1, foes: { walker: 4, runner: 4, spitter: 2, crawler: 2 }, dens: 1.3, loot: { scrap: 5, parts: 4, water: 2, ammo: 3, cloth: 2 }, theme: 'metro', rule: { id: 'cart', name: '무인 정비차', tip: '불이 들어오면 발판 위로', every: 22, first: 15, warn: 2.5, v: 1500, h: 48, w: 420, pl: 0.28, foe: 0.6, elite: 0.35, bossPct: 0.05 }, part: '진공관' },
    { id: 'hospital', name: '종합병원', lv: 9, chunks: 9, boss: 'nurse', time: 109, hpK: 1.52, dmgK: 5.1, foes: { walker: 3, spitter: 3, screamer: 2, bloater: 2, runner: 2 }, dens: 1.35, loot: { meds: 5, chem: 4, cloth: 3, parts: 2, water: 2 }, theme: 'hospital', rule: { id: 'dark', name: '정전', tip: '어두우면 서로 안 보인다', every: 14, dur: 7, warn: 2, lose: 110, see: 170 }, part: '증폭기' },
    { id: 'police', name: '경찰서', lv: 12, chunks: 9, boss: 'captain', time: 111, hpK: 1.63, dmgK: 4.6, foes: { riot: 4, runner: 3, walker: 2, screamer: 1, spitter: 2 }, dens: 1.4, loot: { ammo: 6, parts: 4, scrap: 4, meds: 2, food: 2 }, theme: 'police', rule: { id: 'wire', name: '경보선', tip: '붉은 선을 건드리지 않으면 무기고가 열린다', on: '경보. 무기고가 잠겼다', n: 3, r: 600 }, part: '암호표' },
    { id: 'tower', name: '송신탑', lv: 15, chunks: 9, boss: 'chorus', time: 112, hpK: 1.78, dmgK: 8.2, foes: { riot: 3, bloater: 2, screamer: 2, runner: 4, spitter: 3 }, dens: 1.5, loot: { parts: 6, chem: 4, meds: 3, ammo: 3, food: 2 }, theme: 'tower', rule: { id: 'gust', name: '돌풍', tip: '바람을 등지고 싸운다', every: 16, warn: 1.5, dur: 4, with: 1.4, against: 0.7, drift: 26, push: 2, fall: 90, fallPct: 0.3 }, part: null },
  ];

  D.TOWER = 5; // 1부의 마지막 구역. 뒤에 붙는 구역은 강 건너(p2)다
  // ───────── 뒤질 수 있는 것 (tier: 좋은 물건 확률 보정)
  D.CONTAINERS = {
    trash: { name: '쓰레기통', time: 0.7, rolls: [1, 2], gear: 0.03, tier: 0 },
    box: { name: '택배 상자', time: 0.8, rolls: [1, 2], gear: 0.08, tier: 0 },
    car: { name: '버려진 차', time: 1.2, rolls: [2, 3], gear: 0.1, tier: 0 },
    shelf: { name: '진열대', time: 1.0, rolls: [1, 3], gear: 0.05, tier: 0 },
    vending: { name: '자판기', time: 1.3, rolls: [1, 3], gear: 0.02, tier: 0, only: ['food', 'water'] },
    locker: { name: '사물함', time: 1.3, rolls: [1, 2], gear: 0.2, tier: 1 },
    medkit: { name: '구급함', time: 1.0, rolls: [1, 3], gear: 0.04, tier: 0, only: ['meds', 'cloth', 'chem'] },
    stash: { name: '숨긴 상자', time: 0.9, rolls: [2, 3], gear: 0.4, tier: 1 },
    safe: { name: '금고', time: 2.4, rolls: [2, 3], gear: 0.9, tier: 2 },
    arms: { name: '무기 상자', time: 1.8, rolls: [2, 3], gear: 1, tier: 1.4, only: ['ammo', 'scrap'], slots: ['melee', 'gun'] },
    aidbox: { name: '진료 가방', time: 1.4, rolls: [3, 4], gear: 0.1, tier: 1, only: ['meds', 'cloth'], item: 'bandage' },
    vault: { name: '함정 금고', time: 2.6, rolls: [3, 4], gear: 1, tier: 2.6, min: 2, trap: 1 },
    stashed: { name: '남긴 가방', time: 1.0, rolls: [3, 5], gear: 0.35, tier: 1, only: ['food', 'water', 'cloth'] },
    note: { name: '쪽지', time: 0.3, sp: 'note', label: '읽기', tier: 0 },
    // sp: 물건이 나오는 상자가 아니라 하는 일이 있는 것
    armory: { name: '무기고', time: 1.6, sp: 'armory', label: '무기고 열기', tier: 2 },
    mailbox: { name: '배달함', time: 0.6, sp: 'order', label: '배달하기', tier: 0 },
    relay: { name: '중계기', time: 2.5, sp: 'order', label: '고치기', tier: 0, noise: 280 },
    event: { name: '무언가', time: 0.25, sp: 'event', label: '살펴보기', tier: 2 },
  };

  // ───────── 칸 모양. p: [x, y, 너비, 그림번호] · c: [x, y, 종류, 나올 확률, 바뀔 종류, 바뀔 확률]
  // x 는 칸 안쪽 0~470. 종류 a 는 그 구역에서 흔한 상자. 한 단은 100 이하, 틈은 90 이하(점프 실측 높이 111, 거리 136)
  D.SHAPES = {
    low: { p: [[120, -58, 120, 0]], c: [[330, 0, 'a'], [180, -58, 'box', 0.6]] },
    steps: { p: [[60, -60, 110, 3], [200, -152, 190, 2]], c: [[320, -152, 'a', 1, 'locker', 0.35], [380, 0, 'a']] },
    high: { p: [[40, -62, 100, 0], [170, -150, 130, 1], [320, -240, 150, 2]], c: [[410, -240, 'locker', 1, 'safe', 0.5], [250, 0, 'a']] },
    floor2: { p: [[130, -98, 240, 2]], c: [[190, -98, 'a'], [320, -98, 'a'], [260, 0, 'a']] },
    open: { p: [[200, -58, 130, 0]], c: [[90, 0, 'a'], [420, 0, 'a']] },
    bridge: { p: [[20, -58, 80, 3], [130, -130, 110, 2], [320, -130, 110, 2]], c: [[375, -130, 'a'], [185, -130, 'locker', 0.4], [280, 0, 'a']] },
    roofs: { zone: 'alley', line: 1, p: [[10, -58, 90, 3], [120, -130, 110, 2], [260, -190, 90, 2], [380, -130, 90, 2]], c: [[305, -190, 'locker'], [425, -130, 'a'], [200, 0, 'a']] },
    aisle: { zone: 'mart', p: [[30, -76, 180, 0], [260, -76, 180, 0]], c: [[120, -76, 'a'], [350, -76, 'a'], [235, 0, 'a']] },
    platform: { zone: 'metro', p: [[20, -58, 430, 1]], c: [[110, -58, 'a'], [350, -58, 'a'], [230, 0, 'a']] },
    ward: { zone: 'hospital', p: [[20, -42, 100, 0], [180, -42, 100, 0], [340, -42, 100, 0], [120, -128, 220, 2]], c: [[230, -128, 'medkit'], [150, 0, 'a']] },
    cells: { zone: 'police', p: [[60, -92, 360, 2], [180, -180, 150, 2]], c: [[255, -180, 'locker'], [110, -92, 'a'], [370, 0, 'a']] },
    climb: { zone: 'tower', p: [[20, -70, 110, 1], [180, -150, 100, 2], [330, -230, 120, 2], [170, -310, 110, 2]], c: [[225, -310, 'safe'], [390, -230, 'a'], [420, 0, 'a']] },
  };

  // ───────── 의뢰: 출발 전에 고르는 목표. 살아서 나와야 보상을 받는다
  D.ORDERS = {
    parcel: { name: '문 앞에 두고 가세요', say: '초인종은 누르지 마세요. 제발요.', desc: '배달함 2곳에 소포를 넣는다. 3번 맞으면 찌그러진다', short: '배달', star: 1, need: 2 },
    stock: { name: '재고 확보', say: '{mat} {n}개. 유통기한은 안 따진다.', desc: '{mat} {n}개를 챙겨 나온다', short: '{mat}', star: 1, need: 7, needRare: 5 },
    relay: { name: '끊긴 중계기', say: '세 군데만 살리면 옆 동네 목소리가 들린다.', desc: '중계기 3곳을 고친다. 다 고치면 소리가 난다', short: '중계기', star: 2, need: 3 },
    bounty: { name: '반품 대상', say: '그 사람, 우리 직원이었어요. 이제 보내 주세요.', desc: '구역 안쪽에서 ‘{who}’라 불리는 정예를 쓰러뜨린다', short: '반품 대상', star: 2, need: 1 },
    night: { name: '야간 근무', say: '해 지고 30초. 시급은 확실히 쳐준다.', desc: '해가 진 뒤 30초를 버티고 나온다. 적이 바로 알아챈다', short: '야간 근무', star: 3, need: 30 },
  };
  D.BOUNTY = { alley: '마지막 손님', mart: '1+1 손님', metro: '막차 놓친 사람', hospital: '퇴원 거부자', police: '근무 이탈자', tower: '잡음' };
  // 별 0~4 (4 는 별 셋에 웃돈). gear: 최소 등급, mw: 걸작 확률, xp: 다음 레벨 필요량 대비
  D.ORDER_REWARD = [
    { gear: 0, mw: 0, xp: 0.05 }, { gear: 1, mw: 0, xp: 0.16 }, { gear: 2, mw: 0, xp: 0.26, reroll: 1 },
    { gear: 2, mw: 0.25, xp: 0.4, reroll: 1, ammo: 6 }, { gear: 2, mw: 0.5, xp: 0.4, reroll: 1, ammo: 6 },
  ];
  D.ORDER_FEE = [4, 4, 6, 6, 8, 8]; // 웃돈(부품)

  // ───────── 우연한 사건
  D.EVENTS = {
    van: { name: '서 있는 배달차', text: '짐칸이 잠겨 있다. 안에서 뭔가 굴러다닌다.', a: { label: '문을 부순다', note: '장비 1개. 큰 소리가 난다' }, b: { label: '조용히 딴다', cost: { parts: 3 }, note: '더 좋은 장비 1개' } },
    vend: { name: '아직 켜진 자판기', text: '단추 하나만 불이 들어와 있다.', a: { label: '고철을 넣는다', cost: { scrap: 3 }, note: '무엇이 나올지는 모른다' }, b: { label: '발로 찬다', note: '공짜로 나오거나, 경보가 울리거나' } },
    pack: { name: '주인 없는 배낭', text: '이름표에 ‘금방 올게’라고 적혀 있다.', a: { label: '통째로 멘다', note: '재료 8개. 이번 판은 발이 느려진다' }, b: { label: '가벼운 것만', note: '부품 2, 약품 1' } },
  };
  D.EVENT_RATE = 0.7;
  // ───────── 방: 구역마다 층별 이름과 배경. 배경은 벽 그림·발판·상자 종류를 함께 정한다
  // 움직임: 띄우기 · 공중전 · 내려찍기 · 부딪히기 · 처형 · 파고들기 · 적의 순번
  D.ACT = { lift: 430, jug: 3, airV: -200, foeV: -235, airN: 4, apex: 0.5, hang: 0.32, dive: { v: 880, r: 98, m: 1.35, min: 38, rest: 0.2, cd: 0.45 }, bowl: { v: 125, m: 0.4, stun: 0.6 }, up: 0.5, exe: { hp: 0.36, p: 0.7, t: 1.7, r: 125, dur: 0.46, at: 0.24, heal: 0.05 }, lunge: { max: 110, v: 640 }, turn: { n: [1, 2, 3], calm: [1.4, 0.7, 0.4], rush: 1.7 } };
  D.TRAVEL = 2; D.WALL = { v: 170, m: 0.5, stun: 0.6 }; D.AMBUSH = 0.95; D.CLEAR_XP = 7; D.CLEAR_HEAL = 0;
  D.PALETTE = {
    alley: { c: ['trash', 'box', 'vending', 'car'], p: ['car', 'awning', 'balcony', 'dumpster'] }, mart: { c: ['shelf', 'shelf', 'box', 'vending'], p: ['shelf', 'shelf', 'balcony', 'crate'] }, metro: { c: ['locker', 'vending', 'trash', 'box'], p: ['bench', 'train', 'balcony', 'crate'] }, hospital: { c: ['medkit', 'locker', 'box', 'trash'], p: ['bed', 'scaffold', 'balcony', 'crate'] }, police: { c: ['locker', 'locker', 'box', 'trash'], p: ['desk', 'crate', 'balcony', 'scaffold'] }, tower: { c: ['locker', 'box', 'medkit', 'box'], p: ['crate', 'scaffold', 'balcony', 'scaffold'] },
    store: { c: ['shelf', 'vending', 'box', 'shelf'], p: ['shelf', 'balcony', 'balcony', 'crate'] }, home: { c: ['box', 'locker', 'trash', 'box'], p: ['sofa', 'balcony', 'balcony', 'desk'] }, roof: { c: ['box', 'trash', 'locker', 'box'], p: ['tank', 'scaffold', 'scaffold', 'crate'] }, boiler: { c: ['box', 'locker', 'trash', 'box'], p: ['crate', 'pipe', 'pipe', 'scaffold'] }, office: { c: ['locker', 'box', 'trash', 'locker'], p: ['desk', 'balcony', 'balcony', 'crate'] }, depot: { c: ['box', 'box', 'shelf', 'locker'], p: ['crate', 'scaffold', 'scaffold', 'crate'] },
  };
  // 방 한 줄: [이름, 배경, 잘 나오는 재료(앞이 가장 많다), 대표 물건, 간판]. 문 표지·지도·상자·벽 그림이 모두 이 표를 본다
  D.ROOMS = {
    alley: { start: [['골목 어귀', 'alley']], main: [['뒷골목', 'alley', 'scrap,cloth'], ['편의점', 'store', 'food,water', 'counter', '24시'], ['분식집 골목', 'alley', 'food,water', 0, '분식|떡볶이|김밥'], ['세탁소', 'store', 'cloth,chem', 'washers', '빨래방']], up: [['302호', 'home', 'cloth,food', 'hanger'], ['옥상', 'roof', 'water,food', 'jars'], ['옥탑방', 'home', 'food,cloth', 'guitar']], down: [['지하 창고', 'depot', 'scrap,chem', 'coal'], ['보일러실', 'boiler', 'scrap,parts', 'furnace'], ['반지하방', 'home', 'cloth,water', 'bucket']], exit: [['버스 정류장', 'alley']], secret: [['점장의 비밀 창고', 'depot']], boss: [['편의점 앞', 'alley', '', 0, '24시 편의점']] },
    mart: { start: [['정문', 'mart']], main: [['식품 매장', 'mart', 'food,water', 0, '채소|1+1'], ['계산대', 'mart', 'scrap,food', 0, '계산대'], ['생활용품', 'mart', 'cloth,chem', 0, '생활용품|반값'], ['푸드코트', 'store', 'food,water', 'tables', '국수·덮밥']], up: [['직원 휴게실', 'home', 'cloth,food', 'uniforms'], ['옥상 주차장', 'roof', 'parts,scrap', 'carts'], ['관리 사무실', 'office', 'parts,meds', 'monitors']], down: [['물류 창고', 'depot', 'food,cloth', 'forklift'], ['냉동 창고', 'depot', 'food,water', 'meat'], ['기계실', 'boiler', 'parts,scrap', 'fan']], exit: [['비상계단', 'depot']], secret: [['압수품 보관실', 'depot']], boss: [['정육 코너', 'mart', '', 0, '정육']] },
    metro: { start: [['3번 출구', 'metro', '', 0, '나가는 곳 3']], main: [['대합실', 'metro', 'water,food', 0, '표 사는 곳'], ['환승 통로', 'metro', 'scrap,cloth', 0, '갈아타는 곳'], ['지하상가', 'store', 'cloth,food', 'mannequins', '옷·신발'], ['승강장', 'metro', 'scrap,ammo', 0, '2호선|열차 운행 중단']], up: [['역무실', 'office', 'ammo,parts', 'routemap'], ['분실물 센터', 'depot', 'cloth,scrap', 'umbrellas', '분실물'], ['숙직실', 'home', 'cloth,water', 'bunk']], down: [['선로 아래', 'boiler', 'scrap,ammo', 'tunnel'], ['변전실', 'boiler', 'parts,chem', 'transformer'], ['정비고', 'depot', 'parts,scrap', 'wheels']], exit: [['환기구 앞', 'metro']], secret: [['닫힌 승강장', 'metro']], boss: [['종착 승강장', 'metro', '', 0, '종착역']] },
    hospital: { start: [['응급실 입구', 'hospital', '', 0, '응급의료센터']], main: [['접수처', 'hospital', 'water,cloth', 0, '접수·수납'], ['병동 복도', 'hospital', 'cloth,water', 0, '격리 구역'], ['약국', 'store', 'meds,cloth', 'drawers', '약'], ['수술실', 'hospital', 'meds,chem', 0, '수술실']], up: [['원장실', 'office', 'meds,parts', 'skeleton'], ['당직실', 'home', 'cloth,food', 'gowns'], ['헬기장', 'roof', 'meds,parts', 'helipad']], down: [['보일러실', 'boiler', 'chem,parts', 'oxygen'], ['세탁실', 'depot', 'cloth,water', 'linen'], ['약품 창고', 'depot', 'chem,meds', 'vials']], exit: [['구급차 통로', 'hospital']], secret: [['잠긴 약제실', 'store', '', 0, '약']], boss: [['격리 병동', 'hospital', '', 0, '격리 구역']] },
    police: { start: [['정문 로비', 'police', '', 0, '민원실']], main: [['민원실', 'police', 'water,cloth', 0, '민원실'], ['형사과', 'office', 'food,ammo', 'caseboard'], ['유치장', 'police', 'cloth,scrap', 0, '유치장'], ['상황실', 'police', 'parts,ammo', 0, '상황실']], up: [['서장실', 'office', 'ammo,meds', 'trophies'], ['당직실', 'home', 'cloth,food', 'helmets'], ['옥상', 'roof', 'scrap,ammo', 'searchlight']], down: [['증거 보관실', 'depot', 'parts,meds', 'evidence'], ['사격장', 'boiler', 'ammo,scrap', 'targets'], ['취조실', 'police', 'food,water', 'mirror', '출입 통제']], exit: [['주차장 문', 'depot']], secret: [['뒷돈 금고', 'office']], boss: [['무기고 앞', 'police', '', 0, '무기고']] },
    tower: { start: [['철문', 'tower']], main: [['철골 계단', 'tower', 'scrap,cloth'], ['장비층', 'boiler', 'parts,chem', 'servers'], ['송출실', 'office', 'ammo,parts', 'onair'], ['난간', 'tower', 'cloth,scrap']], up: [['정비 난간', 'roof', 'parts,scrap', 'dish'], ['관측실', 'office', 'water,meds', 'telescope'], ['숙직실', 'home', 'food,cloth', 'cans']], down: [['발전기실', 'boiler', 'chem,scrap', 'generator'], ['자재 창고', 'depot', 'cloth,scrap', 'drums'], ['배선실', 'boiler', 'parts,ammo', 'cables']], exit: [['승강기', 'tower']], secret: [['지우 아빠의 방', 'home']], boss: [['꼭대기', 'tower']] },
  };
  // 재료에 어울리는 상자
  D.GOODS_BOX = { food: ['shelf', 'vending'], water: ['vending', 'shelf'], cloth: ['locker', 'box'], meds: ['medkit', 'medkit'], chem: ['medkit', 'box'], parts: ['box', 'locker'], scrap: ['box', 'trash'], ammo: ['locker', 'box'] };
  D.STOCK = [0.8, 0.48]; // 재고 확보 의뢰의 재료가 나오는 몫: 그 재료를 내세운 방, 다른 방
  D.GOODS = [0.55, 0.25]; // 방 재료 두 가지의 몫. 나머지는 구역 재료에서 나온다
  D.MICON = { scrap: 'M17 5h12l2 7 7 3v12l-7 4-2 9H17l-2-9-7-4V15l7-3zM23 16a7 7 0 1 0 .1 0z', cloth: 'M6 10l12-5c2 5 8 5 10 0l12 5-4 11-5-2v22H15V19l-5 2z', parts: 'M12 12h22v22H12zM17 3h3v8h-3zM26 3h3v8h-3zM17 35h3v8h-3zM26 35h3v8h-3zM3 17h8v3H3zM3 26h8v3H3zM35 17h8v3h-8zM35 26h8v3h-8zM18 18v10h10V18z', chem: 'M17 4h12v4h-2v10l11 20c1 3-1 5-4 5H12c-3 0-5-2-4-5l11-20V8h-2zM17 28h12l-3-6h-6z', food: 'M10 9c0-5 26-5 26 0v28c0 6-26 6-26 0zM14 18v13h18V18z', water: 'M18 3h10v6l4 6v26H14V15l4-6zM18 22v12h10V22z', meds: 'M6 15h34v26H6zM16 7h14v7h-4v-3h-6v3h-4zM20 19v5h-6v6h6v6h6v-6h6v-6h-6v-5z', ammo: 'M8 18c0-8 4-13 5-13s5 5 5 13v22H8zM20 18c0-8 4-13 5-13s5 5 5 13v22H20zM32 18c0-8 3-13 4-13s5 5 5 13v22h-9z' };

  // ───────── 비밀 방: 벽을 부수면 다섯 가지 가운데 하나다
  D.SECRETS = {
    cache: { name: '숨겨 둔 물자', w: 3, art: 0, c: [['safe', 150], ['box', 235], ['box', 320]] },
    arms: { name: '무기 보관', w: 2, art: 'gunrack', c: [['arms', 160], ['locker', 290]] },
    aid: { name: '숨은 진료실', w: 2, art: 'cot', c: [['medkit', 150], ['aidbox', 235], ['medkit', 320]] },
    trap: { name: '함정이 있는 금고', w: 2, art: 'vault', trap: 2, c: [['vault', 235]] },
    trace: { name: '누군가 살던 자리', w: 3, art: 'camp', c: [['note', 200], ['stashed', 310]] },
  };
  // 먼저 살던 사람들이 남긴 글. 구역마다 셋
  D.NOTES = {
    alley: ['“새벽마다 배달 오토바이 소리가 난다. 아무도 안 타고 있다.”', '“옆집 애가 벽을 두드리면 나도 두드렸다. 어제부터 대답이 없다.”', '“점장님은 마지막까지 불을 켜 놨다. 그게 문제였다.”'],
    mart: ['“냉동 창고가 제일 안전하다. 추운 것만 빼면. 사흘째.”', '“방송이 계속 폐점 안내를 한다. 끌 줄 아는 사람이 물렸다.”', '“계산은 했다. 돈은 서랍에 있다. 나는 도둑이 아니다.”'],
    metro: ['“첫차를 기다린다. 전광판은 아직도 3분 뒤라고 한다.”', '“터널로 간 사람 여섯. 돌아온 발소리는 하나.”', '“우산을 두고 갑니다. 밖에 비가 오면 쓰세요.”'],
    hospital: ['“환자 명단에 내 이름을 적었다. 열이 38도를 넘었다.”', '“수간호사님이 매일 밤 순찰을 돈다. 이제 숨도 안 쉬면서.”', '“약은 아이들 먼저. 남으면 그다음 사람.”'],
    police: ['“열쇠는 내가 삼켰다. 안에 있는 것들은 못 나온다.”', '“대장이 문을 열라고 한다. 목소리는 대장이 맞다.”', '“총알은 셌다. 우리 숫자보다 하나 적다.”'],
    tower: ['“지우야, 아빠는 위에 있다. 노래가 들리면 귀를 막아라.”', '“주파수마다 같은 목소리다. 내 목소리도 있다.”', '“여기서는 도시가 조용해 보인다. 불빛이 하나 늘었다. 너니?”'],
  };
  // ───────── 가방에서 바로 쓰기: 안전한 방에서, 가방 안의 재료로. max 는 한 판에 쓸 수 있는 횟수
  D.FIELD = {
    eat: { name: '한 끼 먹기', cost: { food: 1, water: 1 }, max: 3, heal: 0.08, desc: '체력 8%' },
    wrap: { name: '붕대 감아 두기', cost: { cloth: 3 }, item: 'bandage', desc: '붕대 +1' },
    dose: { name: '약 챙겨 먹기', cost: { meds: 2 }, max: 2, heal: 0.05, wound: 1, desc: '깊은 상처를 없애고 체력 5%' },
    fuse: { name: '화염병 채우기', cost: { chem: 2 }, item: 'molotov', desc: '화염병 +1' },
    load: { name: '탄약 만들기', cost: { scrap: 2, parts: 1 }, ammo: 6, desc: '탄약 +6' },
  };
  D.TRADE = 3; // 은신처 교환: 이만큼 주고 하나를 받는다
  // 문에 적힌 귀띔. 습격 방과 창고는 똑같이 조용하다. 다만 습격 방 문틀에는 긁힌 자국이 있다
  D.HINT = { start: '처음 온 곳', fight: '안에서 발소리', ambush: '안은 조용', store: '안은 조용', elite: '안은 위험', exit: '나가는 쪽', boss: '우두머리', secret: '?' };

  // ───────── 첫 안내: 할 일이 생긴 순간에 한 번만 나온다. r 판, f 안내가 뜬 뒤 일어난 일의 횟수
  const seeFoe = (r, d, n) => r.foes.filter((e) => !e.dead && e.st !== 'lurk' && !(e.charm > 0) && !(e.boss && !r.gate) && Math.abs(e.x - r.pl.x) < d && Math.abs(e.y - r.pl.y) < 120).length >= (n || 1);
  D.COACH = [
    { id: 'dodge', bt: 'dodge', pri: 9, text: '하얗게 빛나면 회피!', key: '하얗게 빛나면 회피! K', when: (r) => r.foes.some((e) => e.now && !e.dead && Math.abs(e.x - r.pl.x) < 150), done: (r, f) => f.dodge },
    { id: 'boss', boss: 1, pri: 8, text: '피하고, 쉴 때 때린다', when: (r) => r.gate, done: (r, f) => f.open },
    { id: 'open', boss: 1, pri: 9, bt: 'atk', text: '청록으로 빛날 때 더 아프다', when: (r) => r.gate && r.foes.some((e) => e.boss && e.open), done: (r, f) => f.openHit },
    { id: 'heal', boss: 1, pri: 7, bt: 'heal', text: '떨어져서 붕대를 감자', key: '떨어져서 붕대를 감자 Q', when: (r) => r.pl.hp < r.st.hp * 0.45 && r.p.items.bandage > 0, done: (r, f) => f.useStart },
    { id: 'move', pri: 6, text: '왼쪽을 끌어 움직인다', key: '방향키로 움직인다', when: (r) => r.t > 1.5 && r.pl.walkT < 20, done: (r) => r.pl.walkT > 60 },
    { id: 'atk', pri: 5, bt: 'atk', text: '공격을 이어 누르면 마지막이 세다', key: 'J를 이어 누르면 마지막이 세다', when: (r) => seeFoe(r, 160), done: (r, f) => f.swing >= 3 },
    { id: 'skill', pri: 4, bt: 'q', text: '청록 테두리 단추가 스킬이다', key: 'U가 스킬이다', now: (r) => r.first && r.room.kind === 'exit', when: (r) => r.pl.cds[0] <= 0 && ((r.first && r.room.kind === 'exit') || seeFoe(r, 200, 2) || r.foes.some((e) => e.elite && !e.dead && Math.abs(e.x - r.pl.x) < 200)), done: (r, f) => f.skill },
    { id: 'search', pri: 3, bt: 'use', text: '뒤지기를 누르면 물건을 챙긴다', key: 'E로 뒤지면 물건을 챙긴다', when: (r) => r.near, done: (r, f) => f.search },
    { id: 'alarm', pri: 3, sec: 6, text: '차를 때리면 적이 소리로 몰린다. 뒤를 치자', when: (r) => r.props.some((q) => q.k === 'car' && !q.used && Math.abs(q.x - r.pl.x) < 200), done: (r, f) => f.carAlarm },
    { id: 'radio', pri: 3, sec: 6, text: '라디오를 때리면 적이 소리로 몰린다. 뒤를 치자', when: (r) => r.props.some((q) => q.k === 'radio' && !q.used && Math.abs(q.x - r.pl.x) < 200), done: (r, f) => f.carAlarm },
    { id: 'drop', pri: 2, bt: 'jump', text: '아래로 끌고 점프하면 내려온다', key: '아래 방향키와 점프로 내려온다', when: (r) => r.platT > 4, done: (r) => !r.pl.plat || r.pl.y > -20 },
    { id: 'jump', pri: 1, bt: 'jump', text: '점프로 올라간다. 위에 좋은 게 있다', key: 'Space로 올라간다. 위에 좋은 게 있다', when: (r) => r.t > 6 && r.pl.y > -10 && r.plats.some((q) => q.x > r.pl.x && q.x - r.pl.x < 120 && q.y > -112), done: (r) => r.pl.ground && r.pl.y < -30 },
    { id: 'locked', pri: 5, text: '감염자를 모두 잡으면 문이 열린다', when: (r) => r.room.hot && r.room.t > 1.2, done: (r) => !r.room.hot },
    { id: 'door', pri: 2, text: '문으로 걸어가면 다음 방이다', when: (r) => r.t > 8 && !r.room.hot && !r.near && r.room.id === 0, done: (r) => r.room.id !== 0 },
    { id: 'map', pri: 2, sec: 6, text: '왼쪽 위 지도를 누르면 아는 방으로 바로 간다', key: 'M을 누르면 지도에서 아는 방으로 바로 간다', when: (r) => (r.log.rooms || 1) >= 4 && !r.room.hot && r.room.t > 1.5, done: () => false },
    { id: 'crack', pri: 4, bt: 'atk', text: '벽에 금이 갔다. 세 번 치자', when: (r) => !r.room.hot && r.props.some((q) => q.k === 'crack' && !q.used && Math.abs(q.x - r.pl.x) < 150), done: (r, f) => f.secret },
    { id: 'stash', pri: 4, text: '반짝이는 곳에 상자가 숨어 있다. 다가가 보자', when: (r) => !r.room.hot && r.conts.some((c) => c.hid && Math.abs(c.x - r.pl.x) < 170 && Math.abs(c.y - r.pl.y) < 130), done: (r, f) => f.found },
    { id: 'goods', pri: 2, sec: 6, text: '문에 그려진 것이 그 방에서 잘 나온다', when: (r) => r.t > 7 && !r.room.hot && r.room.id === 0 && r.exits.some((x) => x.kind === 'door' && r.rooms[x.to].goods && Math.abs(x.x - r.pl.x) < 260), done: () => false },
    { id: 'field', pri: 3, sec: 6, text: '가방이 찼다. 가방을 눌러 먹거나 만들어 비우자', key: '가방이 찼다. B를 눌러 먹거나 만들어 비우자', when: (r) => r.bagN >= r.st.bag && !r.room.hot && r.fieldList().some((q) => q.ok), done: (r, f) => f.field },
    { id: 'exit', pri: 2, text: '나가면 물건은 모두 내 것', when: (r) => r.view && r.t > 6 && r.exits.some((x) => x.kind !== 'start' && x.kind !== 'door' && x.x > r.view[0] && x.x < r.view[1]), done: () => false },
    { id: 'goal' }, { id: 'evo' }, { id: 'order' }, { id: 'gear' },
  ];

  // ───────── 이야기: 첫 판 전 한 화면, 우두머리를 처음 이기고 돌아온 뒤 한 번씩, 엔딩
  D.INTRO = {
    hajun: '도시가 멈춘 날, 내 트럭에서 상자 하나가 사라졌다. 무전기를 고치면 받을 사람을 부를 수 있다. 부품은 세 개.',
    soyul: '도시가 멈춘 날, 나는 신고자에게 7분이면 간다고 했다. 무전기를 고치면 늦었다는 말이라도 할 수 있다. 부품은 세 개.',
    taesik: '도시가 멈춘 날, 북쪽 다리를 끊은 건 나였다. 무전기를 고치면 건너편에 물을 수 있다. 부품은 세 개.',
  };
  D.STORY = {
    hajun: {
      name: '미배송 1건',
      alley: '계산대 밑에서 내 단말기를 찾았다. 그날 배송 완료 211건, 미배송 1건. 받는 사람, 오지우.',
      mart: '“택배 아저씨예요? 저 지우예요. 아빠가 생일 선물 보냈다고 했어요.” 생일은 도시가 멈춘 그날이었다.',
      metro: '분실물 보관함에 상자가 있었다. 한쪽이 찌그러졌지만 테이프는 그대로다. 보낸 곳은 송신탑 야간 근무실.',
      hospital: '“아저씨가 먼저 열어 봐도 돼요.” 손바닥만 한 라디오와 쪽지가 들어 있었다. ‘아빠 목소리 듣고 싶을 때 켜.’',
      police: '실종자 명단에서 지우 아빠를 찾았다. 마지막 신고 내용은 이랬다. ‘저는 안 나갑니다. 딸이 라디오를 켤 때까지 방송을 켜 둘 겁니다.’',
      tower: '방송실 의자에 작업복이 걸려 있었다. 옆에는 녹음테이프 하나, 이름표에 ‘지우에게’. 나는 테이프를 걸고 라디오 주파수를 맞췄다.',
    },
    soyul: {
      name: '7분',
      alley: '구급차 무전기에 그날 기록이 남아 있었다. 신고자 윤서, 만삭. 도착 예정 7분. 나는 아직 도착하지 못했다.',
      mart: '유아용품 진열대에 글씨가 있었다. ‘구급차 기다리다 먼저 가요. 지하철로. 윤서.’ 글씨가 반듯해서 조금 마음이 놓였다.',
      metro: '“소율아, 재현이다. 여기 산모 한 명 있어. 네가 안 온 게 아니라 길이 없었던 거야.” 선배 목소리는 거기서 끊겼다.',
      hospital: '분만실에 차트가 남아 있었다. 여자아이, 3.1킬로그램, 둘 다 건강. 보호자 칸에는 ‘구급대원 한소율, 오는 중’이라고 적혀 있었다.',
      police: '잠긴 유치장 문에 쪽지가 붙어 있었다. ‘산모랑 아기는 북쪽으로 보냈다. 문은 내가 안에서 잠갔다. 재현.’ 나는 문 앞에 붕대 하나를 두고 왔다.',
      tower: '“구급대원님 맞죠? 저 윤서예요. 아기 이름, 소율이라고 지어도 돼요?” 뒤에서 아기가 울었다. 아주 크게.',
    },
    taesik: {
      name: '끊은 다리',
      alley: '“북쪽 다리 누가 끊었는지 아는 사람 있습니까.” 무전 속 누군가가 물었다. 나는 안다. 단추를 누른 게 나니까.',
      mart: '물류 창고에 그날 지시서가 있었다. ‘다리 위 인원 없음.’ 확인란에 내 이름이 적혀 있다. 나는 눈으로 보지 않았다.',
      metro: '역무실 일지에 버스 한 대가 적혀 있었다. 다리 앞에서 멈춤, 승객 스물셋, 전원 걸어서 돌아감. 그날 밤 처음으로 잠을 잤다.',
      hospital: '“그 버스 내가 몰았소. 당신이 끊어서 놈들도 못 건너왔지. 이제 우리가 건너야 하는데, 길 낼 줄 아시오?”',
      police: '증거 보관실에서 오래된 도면을 찾았다. 강 밑으로 공동구가 지나간다. 막힌 벽은 하나. 하나쯤은 내가 제일 잘 부순다.',
      tower: '꼭대기에서 강 건너가 보였다. 불빛이 세 번 깜박였다. 나도 손전등을 세 번 깜박였다.',
    },
  };
  D.ENDING = {
    hajun: '“지우야, 라디오 켜 봐. …배송 완료.”',
    soyul: '“늦어서 미안합니다. 이제 제가 갈게요. 7분이면 됩니다.”',
    taesik: '“벽 하나 텄습니다. 길 났어요. 천천히들 건너오세요.”',
  };
  // 먼저 깬 사람이 다음 사람의 방송에 답한다
  D.REPLY = { hajun: '“거기 상자 필요한 사람 있어요?”', soyul: '“다친 사람 있으면 말해 주세요.”', taesik: '“길은 이쪽이오.”' };

  // ───────── 정예의 성질(두 번째 구역부터)
  D.TRAITS = {
    rise: { name: '끈질긴', color: '#c3c7cf', tip: '한 번 다시 일어난다. 누워 있을 때 때리면 끝', down: 1.2, hp: 0.35 },
    rage: { name: '성난', color: '#ff5b4a', tip: '맞을수록 빨라진다. 한 번에 몰아친다', v: 0.06, max: 5, wind: 0.4 },
    hard: { name: '질긴', color: '#9fc4e0', tip: '앞이 단단하다. 뒤로 돌아 친다', front: 0.5 },
    rot: { name: '썩은', color: '#b9e04a', tip: '맞으면 독이 고인다. 치고 빠진다', r: 40, t: 1.2, cd: 1 },
  };

  // ───────── 완주 뒤: 깊은 밤
  D.DEEP = { lv: 17, lvUp: 1.5, hp: 1.15, dmg: 1.165, bossHp: 0.95, bossUp: 1.28, time: 45, base: { hpK: 1.63, dmgK: 4.03, hp: 48657, dmg: 120.4 }, /* 깊은 밤의 바닥. 송신탑을 고쳐도 깊은 밤은 그대로다 */ tier: 1.6, tierUp: 0.2, legend: [3, 6, 9] };
  D.DEEP_MODS = {
    long: { name: '긴 밤', desc: '처음부터 밤이다. 상자에는 좋은 물건' },
    angry: { name: '성난 도시', desc: '정예의 성질이 둘이다' },
    thin: { name: '얇은 붕대', desc: '붕대 회복 절반. 완벽하게 피하면 체력 3% 회복' },
    guest: { name: '낯선 손님', desc: '다른 구역의 우두머리가 기다린다' },
    empty: { name: '재고 없음', desc: '상자가 절반. 나오는 장비는 희귀 이상' },
  };
  D.DEEP_SAY = { 3: '“거기도 아직 불이 켜져 있군요.”', 6: '“북쪽입니다. 당신 방송, 매일 듣고 있어요.”', 10: '“교대합시다. 오늘은 우리가 지킬게요.”' };

  // ───────── 전설 장비의 고유 효과
  D.UNIQUES = {
    carry: { slot: 'melee', name: '반품 불가', desc: '쓰러뜨리고 넘친 피해의 70%가 가까운 적에게 옮겨 간다' },
    lasttrain: { slot: 'melee', name: '막차 시간', desc: '완벽하게 피한 뒤 2초 동안 모든 공격이 마무리 타격' },
    receipt: { slot: 'melee', name: '두 번째 영수증', desc: '스킬을 쓰면 다음 세 번의 공격이 한 번 더 맞는다(50%)' },
    laststock: { slot: 'gun', name: '마지막 재고', desc: '탄약이 5발 아래면 총 피해 +80%' },
    onemore: { slot: 'gun', name: '한 발 더', desc: '빈틈을 맞힌 총알은 탄약을 쓰지 않는다' },
    fragile: { slot: 'armor', name: '파손 주의', desc: '판마다 한 번, 쓰러질 피해를 체력 1로 버틴다' },
    padded: { slot: 'armor', name: '두꺼운 완충재', desc: '깊은 상처가 생기지 않는다' },
    stopped: { slot: 'charm', name: '멈춘 초침', desc: '완벽하게 피하면 모든 스킬이 1.5초 빨리 돌아온다' },
    stamp: { slot: 'charm', name: '단골 도장', desc: '상자 8개를 뒤질 때마다 장비 1개' },
    lamp: { slot: 'head', name: '막차 전등', desc: '밤에는 모든 피해 +15%' },
    grip: { slot: 'hands', name: '놓지 않는 손', desc: '마무리 타격의 치명타 확률 +30%' },
    stance: { slot: 'legs', name: '버티는 다리', desc: '맞아도 공격이 끊기거나 밀리지 않는다' },
    heel: { slot: 'feet', name: '재빠른 뒷굽', desc: '완벽하게 피하면 기력이 모두 찬다' },
    ember: { slot: 'charm', name: '꺼지지 않는 불', desc: '불붙은 적이 죽으면 불이 둘에게 옮겨 간다' },
  };

  // ───────── 은신처
  D.FACILITIES = {
    bench: { name: '작업대', desc: ['장비 강화 +2까지', '장비 강화 +5까지', '장비 강화 +8까지', '장비 강화 +12까지'], max: 3, cost: [{ scrap: 10, parts: 2 }, { scrap: 22, parts: 7 }, { scrap: 40, parts: 16 }] },
    bed: { name: '침상', desc: ['효과 없음', '최대 체력 +12', '최대 체력 +26', '최대 체력 +45'], max: 3, cost: [{ cloth: 8, scrap: 4 }, { cloth: 18, scrap: 10 }, { cloth: 32, scrap: 20, parts: 4 }] },
    farm: { name: '옥상 텃밭', desc: ['효과 없음', '매일 식량 +1', '매일 식량 +2', '매일 식량 +3'], max: 3, cost: [{ scrap: 6, water: 4 }, { scrap: 14, chem: 4 }, { scrap: 26, chem: 10 }] },
    rain: { name: '빗물받이', desc: ['효과 없음', '매일 물 +1', '매일 물 +2', '매일 물 +3'], max: 3, cost: [{ scrap: 8, cloth: 3 }, { scrap: 16, parts: 3 }, { scrap: 28, parts: 8 }] },
    clinic: { name: '의무실', desc: ['붕대 회복 35', '붕대 회복 50', '붕대 회복 70', '붕대 회복 95, 소지 +2'], max: 3, cost: [{ cloth: 6, meds: 3 }, { cloth: 12, meds: 8 }, { cloth: 20, meds: 16, chem: 6 }] },
    radio: { name: '감청기', desc: ['효과 없음', '행운 +8%', '행운 +16%', '행운 +26%, 우두머리 보상 추가'], max: 3, cost: [{ parts: 4, scrap: 6 }, { parts: 10, scrap: 14 }, { parts: 22, scrap: 26 }] },
  };
  D.CRAFTS = {
    bandage: { name: '붕대', cost: { cloth: 2 }, max: 4, desc: '체력을 회복한다' },
    salve: { name: '소독 붕대', cost: { meds: 4 }, max: 4, as: 'bandage', desc: '천이 없을 때 약품으로 만드는 붕대' },
    molotov: { name: '화염병', cost: { cloth: 1, chem: 1 }, max: 4, desc: '던진 자리에 불길이 남는다' },
    ammo: { name: '탄약 6발', cost: { scrap: 2, chem: 1 }, desc: '총을 쏠 때 쓴다' },
    mind: { name: '맑은 정신', cost: { meds: 5 }, max: 5, desc: '능력 카드 다시 뽑기 +1' },
    crate: { name: '수상한 상자', cost: { scrap: 6, parts: 2 }, desc: '무작위 장비 1개. 7번 안에 걸작 이상이 반드시 나온다' },
  };

  // ───────── 기술 설명과 연습. {이름}은 단추 이름으로 바뀐다. dr: 연습장에서 채울 것
  D.TECH = [
    { id: 'combo', name: '이어치기', how: '{atk} 연달아 누르기', tip: '마지막 타가 가장 세다. 가벼운 적은 이 한 방에 떠오르거나 날아간다. 중간에 멈추면 처음부터 다시 친다.', dr: { n: 2, foes: 1, say: '{atk} 끝까지 이어 눌러 마지막 타를 맞힌다' } },
    { id: 'lunge', name: '파고들기', how: '적이 조금 떨어져 있을 때 적 쪽으로 움직이며 {atk}', tip: '한 걸음쯤 떨어진 적에게는 저절로 파고들며 친다. 헛치는 일이 줄지만 무리 속으로 들어갈 수 있으니 조심하자.' },
    { id: 'dodge', name: '완벽 회피와 반격', how: '적이 때리기 직전에 {dodge}', tip: '늦게 피할수록 좋다. 아슬아슬하게 피하면 시간이 느려지고 기력이 돌아온다. 바로 이어지는 첫 타는 반격이라 더 아프다.', dr: { n: 1, foes: 1, hit: 1, say: '적이 팔을 휘두르기 직전에 {dodge}' } },
    { id: 'upper', name: '띄우기', how: '{dodge} 직후 {atk}', tip: '회피하고 곧바로 치면 적을 올려 친다. 이어치기의 마지막 타로도 뜬다. 우두머리와 몸집이 큰 적은 뜨지 않는다.', dr: { n: 2, foes: 1, say: '{dodge} 누르고 곧바로 {atk}' } },
    { id: 'air', name: '공중 연속 공격', how: '적을 띄우고 {jump}, 공중에서 {atk} 연달아', tip: '공중에서 맞히는 동안 나도 적도 떠 있다. 마지막 타는 적을 바닥에 내리꽂는다.', dr: { n: 4, foes: 1, say: '띄운 다음 {jump}, 공중에서 {atk} 이어 누르기' } },
    { id: 'dive', name: '내려찍기', how: '공중에서 {down} 누른 채 {atk}', tip: '떨어지며 둘레의 적을 한꺼번에 때린다. 둘러싸였을 때 좋다. 내린 뒤에는 잠깐 굳는다.', dr: { n: 2, foes: 3, say: '{jump} 누르고, 공중에서 {down} + {atk}' } },
    { id: 'bowl', name: '부딪히기', how: '적이 늘어선 쪽이나 벽 쪽으로 이어치기 마지막 타', tip: '날아간 적은 다른 적이나 벽에 부딪혀 한 번 더 다친다. 부딪힌 적도 비틀거린다. 무거운 무기일수록 멀리 날아간다.', dr: { n: 2, foes: 3, line: 1, say: '적을 한쪽에 모으고 마지막 타로 날려 부딪힌다' } },
    { id: 'exe', name: '처형', how: '머리 위에 ‘처형’이 뜬 적에게 {atk}', tip: '많이 다친 적은 비틀거릴 때가 있다. 이때 치면 바로 끝난다. 다쳤으면 체력이 돌아오고, 멀쩡하면 탄약을 얻는다. 처형하는 동안에는 다치지 않는다.', dr: { n: 2, foes: 1, weak: 1, say: '때려서 ‘처형’이 뜨면 가까이서 {atk}' } },
    { id: 'sneak', name: '기습', how: '나를 못 본 적에게 먼저 {atk}', tip: '아직 눈치채지 못한 적은 첫 타가 훨씬 아프다. 총소리나 경보는 멀리 있는 적까지 깨운다.' },
    { id: 'open', name: '우두머리의 빈틈', how: '큰 공격을 피한 뒤 우두머리가 멈췄을 때 {atk}', tip: '우두머리는 평소에는 단단하다. 공격이 끝난 직후 푸른 숫자가 뜰 때 몰아쳐야 한다. 방에 있는 옛 물건을 쳐서 멈추게 할 수도 있다.' },
  ];

  if (typeof module !== 'undefined' && module.exports) { module.exports = D; require('./grow.js'); }
  else root.GD = D;
})(typeof window !== 'undefined' ? window : globalThis);
