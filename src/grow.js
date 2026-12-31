// 재고 없음 — 성장 자료: 무기 숙련, 스킬 레벨과 변형, 새 직업, 일곱 분야, 도감
(function (root) {
  const D = typeof module !== 'undefined' && module.exports ? require('./data.js') : root.GD;
  // ───────── 무기 갈래와 숙련
  D.CLS = { knife: 'blade', machete: 'blade', axe: 'blade', crowbar: 'blunt', bat: 'blunt', hammer: 'blunt', pistol: 'gun', shotgun: 'gun', crossbow: 'gun', nailgun: 'gun', glock: 'gun', deagle: 'gun', mp5: 'gun', k1a: 'gun', k2: 'gun', m4: 'gun', ak47: 'gun', benelli: 'gun', k14: 'gun', k3: 'gun', m79: 'gun' };
  D.CLASS = {
    blade: { name: '날붙이', color: '#ff5a72', icon: 'swift', list: '식칼 · 정글도 · 소방도끼', perks: [{ lv: 3, name: '깊은 상처', desc: '때리면 피가 난다. 다섯 겹까지 쌓인다' }, { lv: 6, name: '급소를 안다', desc: '치명타 +8%, 치명 피해 +25%' }, { lv: 10, name: '잔상 베기', desc: '마무리 타격이 40% 세기로 한 번 더 벤다' }] },
    blunt: { name: '둔기', color: '#ffb13d', icon: 'fist', list: '쇠지렛대 · 야구방망이 · 해머', perks: [{ lv: 3, name: '중심 무너뜨리기', desc: '자세를 35% 더 빨리 무너뜨린다' }, { lv: 6, name: '울리는 타격', desc: '마무리 타격이 주변까지 울린다(피해 35%)' }, { lv: 10, name: '무너진 곳을 친다', desc: '비틀거리는 적에게 피해 +25%' }] },
    gun: { name: '총', color: '#7fd0ff', icon: 'gun', list: '권총 · 소총 · 산탄총 · 저격총', perks: [{ lv: 3, name: '아껴 쏘기', desc: '20% 확률로 탄약을 쓰지 않는다' }, { lv: 6, name: '꿰뚫는 탄', desc: '총알이 적 하나를 더 뚫는다' }, { lv: 10, name: '조준 사격', desc: '1.2초 쉬었다 쏘는 첫 발은 반드시 치명타, 피해 +60%' }] },
  };
  D.MASTER = { max: 10, dmg: 0.03, spec: 1.7, specDmg: 0.08, hit: 1, kill: 7, elite: 24, boss: 70, need: (l) => Math.round(42 * Math.pow(l, 1.25)) };
  Object.assign(D.CHARS.hajun, { spec: 'gun', jobs: ['gunner', 'runner', 'scav'], trait: '총 전문. 마무리 타격으로 탄약을 얻는다', start: { gun: 'pistol', ammo: 14 } });
  Object.assign(D.CHARS.soyul, { spec: 'blade', jobs: ['oath', 'medic', 'toxic'], trait: '날붙이 전문. 때리며 회복, 높은 치명타' });
  Object.assign(D.CHARS.taesik, { spec: 'blunt', jobs: ['goblin', 'guard', 'blaster'], trait: '둔기 전문. 강한 한 방, 튼튼한 몸' });

  // ───────── 새 직업: 인물마다 전혀 다른 길 하나씩
  Object.assign(D.MOVES, {
    gunkata: { name: '총검술', tip: '세 번째 공격에서 총알 세 발이 공짜로 나간다', shoot: 3, steps: [{ t: 0.3, m: 0.9, pose: 1 }, { t: 0.3, m: 0.95, pose: 2 }, { t: 0.46, m: 1.1, pose: 4, fin: 1 }] },
    rite: { name: '맹세의 검', tip: '세 번째 공격이 빛의 물결을 내보낸다', light: 1, steps: [{ t: 0.32, m: 0.95, pose: 1 }, { t: 0.32, m: 1, pose: 2 }, { t: 0.48, m: 1.45, pose: 3, fin: 1 }] },
    spook: { name: '뚝딱', tip: '세 번째 공격에서 불, 번개, 기절, 물건 중 하나가 나온다', trick: 1, steps: [{ t: 0.35, m: 1, pose: 1 }, { t: 0.35, m: 1.05, pose: 2 }, { t: 0.5, m: 1.6, pose: 3, fin: 1 }] },
  });
  Object.assign(D.JOBS, {
    gunner: { name: '총잡이', tier: 1, color: '#7fd0ff', path: '사격', move: 'gunkata', desc: '총을 주무기로 쓴다. 거리를 지키며 쏜다', skill: 'fanfire', st: { gun: 0.3, crit: 0.05, hpPct: 0.05 }, next: ['sniper', 'tempest'] },
    oath: { name: '서약자', tier: 1, color: '#ffe9a0', path: '신성', move: 'rite', desc: '칼에 빛을 두른다. 베면서 신성한 힘을 쓴다', skill: 'pillars', st: { atk: 0.05, skl: 0.1, hpPct: 0.06 }, next: ['paladin', 'judge'] },
    goblin: { name: '도깨비 손님', tier: 1, color: '#5fb4ff', path: '주술', move: 'spook', desc: '도깨비에게 방망이를 빌렸다. 푸른 불을 부린다', skill: 'wisps', st: { burn: 0.12, luck: 0.1, hpPct: 0.05 }, next: ['wrestler', 'shaman'] },
    sniper: { name: '저격수', tier: 2, color: '#a8d8ff', path: '한 발', twist: { id: 'aim', wait: 0.8, m: 0.8 }, tip: '가만히 서서 숨을 고르면 다음 공격 피해 +80%', desc: '한 발이면 된다', skill: 'snipe', st: { gun: 0.35, cdmg: 0.35, crit: 0.06, hpPct: 0.12, armor: 0.03 } },
    tempest: { name: '난사꾼', tier: 2, color: '#ff9ad0', path: '탄막', twist: { id: 'dual', m: 0.55 }, tip: '총이 한 번에 두 발씩 나간다. 둘째 발은 55%', desc: '달리면서 퍼붓는다', skill: 'bullethell', st: { gun: 0.15, spd: 0.1, aspd: 0.1, hpPct: 0.18, armor: 0.04 } },
    paladin: { name: '성기사', tier: 2, color: '#fff2c0', path: '수호와 빛', twist: { id: 'bless', w: 0.035, max: 0.14 }, tip: '마지막 공격이 맞을 때마다 보호막이 쌓인다', desc: '성역을 세우고 그 안에서 버틴다', skill: 'sanct', st: { armor: 0.08, hpPct: 0.18, atk: 0.06 } },
    judge: { name: '심판관', tier: 2, color: '#ffd24a', path: '빛 마법', twist: { id: 'smite', m: 0.55 }, tip: '마지막 공격이 맞은 적에게 빛이 떨어진다', desc: '빛의 칼 다섯 자루를 부린다', skill: 'judgment', st: { skl: 0.25, cdr: 0.1, hpPct: 0.06 } },
    wrestler: { name: '씨름장사', tier: 2, color: '#ff8a4a', path: '맨몸', twist: { id: 'heave', wall: 3 }, tip: '마지막 공격이 적을 높이 띄운다. 벽꽝 피해 3배', desc: '잡아서 던진다', skill: 'toss', st: { atk: 0.1, hpPct: 0.24, armor: 0.05 } },
    shaman: { name: '굿잡이', tier: 2, color: '#c58cff', path: '소환', twist: { id: 'hex', take: 0.14, give: 0.18, t: 5 }, tip: '마지막 공격에 맞은 적은 저주받는다. 덜 아프게 때리고 더 아프게 맞는다', desc: '커다란 신장을 불러 함께 싸운다', skill: 'guardian', st: { cdr: 0.12, skl: 0.12, hpPct: 0.14, armor: 0.03 } },
  });
  const PATH = { runner: '암영', scav: '도구', medic: '강화', toxic: '독', guard: '방어', blaster: '폭발', phantomist: '암살', racer: '속도', tinker: '기계', dealer: '운', surgeon: '흡혈', savior: '치유', plaguedoc: '전염', immune: '조종', castle: '철벽', jailer: '제압', razer: '철거', pyro: '방화' }; for (const k in PATH) D.JOBS[k].path = PATH[k];
  Object.assign(D.SKILLS, {
    fanfire: { name: '속사', desc: '가까운 적들에게 총알 여덟 발을 쏟아붓는다. 탄약이 들지 않는다', cd: 8, kind: 'salvo', n: 8, mul: 0.62 },
    pillars: { name: '빛기둥', desc: '적 셋의 발밑에서 빛이 솟는다. 맞힌 만큼 체력을 회복한다', cd: 9, kind: 'pillars', n: 3, r: 62, mul: 1.75, heal: 0.02 },
    wisps: { name: '도깨비불', desc: '푸른 불 다섯이 적을 쫓아가 터진다', cd: 8, kind: 'wisps', n: 5, mul: 0.95 },
    snipe: { name: '한 발', desc: '숨을 고르고 방 끝까지 꿰뚫는 한 발을 쏜다', cd: 19, kind: 'snipe', mul: 8.5, r: 46 },
    bullethell: { name: '총알 폭풍', desc: '3초 동안 달리면서 사방으로 쏜다', cd: 22, kind: 'hell', dur: 3, mul: 0.62 },
    sanct: { name: '성역', desc: '9초 동안 빛의 자리를 세운다. 안에서는 덜 아프고 체력이 차오르며, 적은 탄다', cd: 24, kind: 'sanct', r: 150, dur: 9, mul: 0.7, cut: 0.4, regen: 0.014 },
    judgment: { name: '심판의 칼', desc: '빛의 칼 다섯 자루가 주위를 돌다 적에게 날아간다', cd: 21, kind: 'orbit', n: 5, dur: 7, r: 66, mul: 0.85 },
    toss: { name: '들배지기', desc: '가까운 적을 번쩍 들어 내던진다. 떨어진 자리의 적도 함께 쓰러진다', cd: 13, kind: 'toss', r: 125, mul: 3.9 },
    guardian: { name: '신장 내림', desc: '12초 동안 거대한 신장이 곁에서 적을 내리친다', cd: 26, kind: 'guardian', dur: 12, r: 92, mul: 1.9 },
  });
  Object.assign(D.TREE.pick, { fanfire: [['refund', '탄피 줍기'], ['burn', '소이탄']], pillars: [['drain', '은총'], ['echo', '두 번째 기도']], wisps: [['burn', '꺼지지 않는 불'], ['chain', '번개 도깨비']], snipe: [['refund', '다음 목표'], ['haste', '자리 옮기기']], bullethell: [['guard', '탄막 뒤에서'], ['burn', '달군 총열']], sanct: [['haste', '축복'], ['drain', '성찬']], judgment: [['echo', '판결'], ['guard', '빛의 갑옷']], toss: [['guard', '버티고 서기'], ['echo', '배지기 한 판 더']], guardian: [['haste', '신바람'], ['chain', '천둥 북']] });

  // ───────── 스킬 레벨과 변형. 2·5·8레벨에 하나씩 고른다
  D.SKLV = { max: 10, mul: 0.055, cd: 0.014, tiers: [2, 5, 8], need: (l) => Math.round(11 * Math.pow(l, 1.3)) };
  D.TWIST = {
    twin: { name: '한 번 더', icon: 'arc', desc: '0.4초 뒤에 절반 세기로 다시 나간다' }, quick: { name: '손에 익음', icon: 'clock', desc: '재사용 시간 -24%' }, giant: { name: '크게', icon: 'box', desc: '범위 +35%, 피해 +8%' }, heavy: { name: '묵직하게', icon: 'fist', desc: '피해 +42%, 재사용 시간 +15%' }, long: { name: '오래', icon: 'clock', desc: '지속 시간 +50%' }, more: { name: '여럿으로', icon: 'swift', desc: '횟수 +40%, 한 번의 피해 -8%' },
    pull: { name: '끌어당김', icon: 'swap', desc: '쓰는 순간 주변 적이 앞으로 빨려 온다' }, mark: { name: '표식', icon: 'eye', desc: '스킬에 맞은 적은 5초 동안 피해를 22% 더 받는다' }, root: { name: '발 묶기', icon: 'boot', desc: '쓰는 순간 가까운 적의 발이 1.6초 묶인다' }, keen: { name: '급소 겨냥', icon: 'skull', desc: '이 스킬은 반드시 치명타가 된다' }, load: { name: '장전', icon: 'gun', desc: '탄약 +3, 다음 총 세 발의 피해 +80%' }, blood: { name: '피의 대가', icon: 'drop', desc: '체력 6%를 쓰고 피해 +60%' }, shield: { name: '보호막', icon: 'shield', desc: '쓸 때마다 최대 체력 12%의 보호막' }, shade: { name: '허깨비', icon: 'moon', desc: '제자리에 허깨비가 남아 4초 동안 적을 속인다' }, spark: { name: '방전', icon: 'bolt', desc: '쓰는 순간 가까운 적 셋에게 번개가 친다' },
  };
  D.SKT = {
    rush: [['twin', 'quick', 'giant'], ['load', 'mark', 'shade']], patch: [['quick', 'giant', 'heavy'], ['shield', 'root', 'spark']], smash: [['twin', 'heavy', 'giant'], ['pull', 'root', 'keen']],
    fanfire: [['more', 'quick', 'heavy'], ['load', 'mark', 'keen']], vanish: [['long', 'quick', 'giant'], ['shade', 'load', 'shield']], snare: [['more', 'quick', 'heavy'], ['pull', 'spark', 'mark']],
    pillars: [['more', 'twin', 'giant'], ['mark', 'shield', 'root']], stim: [['long', 'quick', 'heavy'], ['spark', 'shield', 'load']], flask: [['giant', 'long', 'twin'], ['pull', 'mark', 'root']],
    wisps: [['more', 'twin', 'heavy'], ['spark', 'mark', 'shade']], bash: [['giant', 'quick', 'heavy'], ['shield', 'pull', 'root']], charge: [['giant', 'heavy', 'twin'], ['pull', 'keen', 'blood']],
    snipe: [['heavy', 'quick', 'twin'], ['keen', 'load', 'blood']], bullethell: [['long', 'quick', 'heavy'], ['load', 'mark', 'pull']], sanct: [['long', 'giant', 'heavy'], ['pull', 'shield', 'mark']], judgment: [['more', 'long', 'heavy'], ['mark', 'spark', 'blood']], toss: [['quick', 'heavy', 'giant'], ['shield', 'pull', 'root']], guardian: [['long', 'heavy', 'giant'], ['spark', 'shield', 'mark']],
    phantom: [['more', 'quick', 'heavy'], ['mark', 'keen', 'shade']], overdrive: [['long', 'quick', 'heavy'], ['spark', 'shield', 'load']], sentry: [['long', 'quick', 'heavy'], ['mark', 'load', 'shield']], bribe: [['more', 'quick', 'heavy'], ['pull', 'load', 'keen']], surgery: [['more', 'quick', 'heavy'], ['blood', 'mark', 'keen']], halo: [['quick', 'heavy', 'giant'], ['mark', 'spark', 'root']], plague: [['giant', 'long', 'heavy'], ['pull', 'root', 'mark']], tame: [['long', 'quick', 'more'], ['shade', 'shield', 'spark']], bulwark: [['long', 'quick', 'heavy'], ['pull', 'root', 'spark']], warden: [['twin', 'quick', 'heavy'], ['root', 'keen', 'mark']], demolish: [['more', 'quick', 'heavy'], ['pull', 'keen', 'blood']], napalm: [['giant', 'long', 'heavy'], ['pull', 'blood', 'spark']],
  };

  // ───────── 8레벨 부전공: 본래 직업과 상관없는 힘 하나
  D.MINOR_LV = 8;
  D.MINOR = {
    ward: { name: '수호', icon: 'shield', color: '#9fc4e0', desc: '방에 들어갈 때마다 최대 체력 14%의 보호막이 생긴다' }, holy: { name: '신성', icon: 'heart', color: '#ffe9a0', desc: '열 번 때릴 때마다 적에게 빛이 떨어지고 체력 2%를 회복한다' }, shadow: { name: '암영', icon: 'moon', color: '#b79aff', desc: '적마다 처음 한 대는 반드시 치명타' },
    drone: { name: '기계', icon: 'gun', color: '#d9a441', desc: '작은 드론이 따라다니며 저절로 쏜다' }, spook: { name: '주술', icon: 'fire', color: '#5fb4ff', desc: '적이 쓰러지면 40% 확률로 도깨비불 둘이 나온다' }, powder: { name: '화약', icon: 'bomb', color: '#ff9a3c', desc: '여덟 번 때릴 때마다 맞은 자리가 터진다' },
  };

  // ───────── 일곱 분야. a 세 번, b 두 번, c·d 는 큰 능력, k 는 대가가 따르는 핵심 능력
  const F = (name, icon, color, tag, n) => ({ name, icon, color, tag, nodes: n.map((q, i) => Object.assign({ max: [3, 2, 1, 1, 1][i], cost: [1, 1, 2, 2, 3][i], need: [0, 1, 3, 5, 7][i], key: i === 4, big: i > 1 }, q)) });
  D.FIELDS = {
    sword: F('검술', 'swift', '#ff5a72', '날붙이를 키우는 길', [{ id: 'sw1', name: '날 세우기', st: { bladeD: 0.05 }, desc: '날붙이 피해 +5%' }, { id: 'sw2', name: '빠른 손목', st: { aspd: 0.03 }, desc: '공격 속도 +3%' }, { id: 'sw3', name: '벌어진 상처', desc: '피 흘리는 적에게 피해 +14%. 날붙이가 피를 낼 확률 두 배' }, { id: 'sw4', name: '바람 가르기', desc: '치명타가 나면 25% 확률로 칼바람이 날아간다' }, { id: 'swk', name: '유리 칼날', st: { atk: 0.38, hpPct: -0.25 }, desc: '공격력 +38%. 대신 최대 체력 -25%' }]),
    might: F('괴력', 'fist', '#ffb13d', '둔기와 힘의 길', [{ id: 'mi1', name: '손아귀', st: { bluntD: 0.05 }, desc: '둔기 피해 +5%' }, { id: 'mi2', name: '떡 벌어진 어깨', st: { hp: 10 }, desc: '체력 +10' }, { id: 'mi3', name: '지진', desc: '높은 곳에서 떨어지며 착지하면 주변이 울린다' }, { id: 'mi4', name: '벽 부수기', desc: '벽꽝 피해 3배, 마무리 타격이 60% 더 멀리 민다' }, { id: 'mik', name: '거인의 호흡', st: { aspd: -0.15, fin: 0.7 }, desc: '마무리 타격 피해 +70%. 대신 공격 속도 -15%' }]),
    aim: F('사격', 'gun', '#7fd0ff', '총을 주무기로 쓰는 길', [{ id: 'gn1', name: '총기 손질', st: { gunD: 0.05 }, desc: '총 피해 +5%' }, { id: 'gn2', name: '차분한 손', st: { crit: 0.02 }, desc: '치명타 +2%' }, { id: 'gn3', name: '도탄', desc: '총알이 맞으면 60% 세기로 다른 적에게 튄다' }, { id: 'gn4', name: '재장전 본능', desc: '완벽하게 피하면 탄약 +2, 다음 두 발의 피해 +60%' }, { id: 'gnk', name: '총만 믿는다', st: { gunD: 0.6, bladeD: -0.3, bluntD: -0.3 }, desc: '총 피해 +60%. 대신 근접 피해 -30%' }]),
    live: F('생존', 'heart', '#6df2a0', '끝까지 버티는 길', [{ id: 's1', name: '체력 단련', st: { hp: 9 }, desc: '체력 +9' }, { id: 's2', name: '굳은살', st: { armor: 0.015 }, desc: '피해 감소 +1.5%' }, { id: 's3', name: '두 번째 숨', desc: '판마다 한 번, 쓰러질 때 체력 25%로 일어난다' }, { id: 'lv4', name: '든든한 붕대', desc: '붕대 회복 +40%, 감고 나면 보호막 10%' }, { id: 'lvk', name: '불굴', desc: '체력 35% 아래에서 받는 피해 -35%. 대신 모든 회복 -30%' }]),
    shade: F('암영', 'moon', '#b79aff', '피하고 되갚는 길', [{ id: 'sh1', name: '가벼운 발', st: { spd: 0.02 }, desc: '이동 속도 +2%' }, { id: 'sh2', name: '숨죽이기', st: { sneak: 0.15, hush: 0.05 }, desc: '기습 피해 +15%, 소음 -5%' }, { id: 'f3', name: '숨통 끊기', desc: '체력 30% 아래인 적에게 피해 +20%' }, { id: 'sh4', name: '되갚기', desc: '완벽하게 피하면 다음 세 번의 공격이 치명타' }, { id: 'shk', name: '한 끗 차이', st: { hpPct: -0.18 }, desc: '완벽하게 피하면 체력 7% 회복, 스킬 재사용 -1.5초. 대신 최대 체력 -18%' }]),
    element: F('원소', 'fire', '#ff8a2e', '불과 번개의 길', [{ id: 'el1', name: '불씨', st: { burn: 0.03 }, desc: '발화 확률 +3%' }, { id: 'el2', name: '정전기', st: { shock: 0.03 }, desc: '감전 확률 +3%' }, { id: 'el3', name: '번지는 불', desc: '불타는 적이 쓰러지면 가까운 적 둘에게 옮겨붙는다' }, { id: 'el4', name: '합선', desc: '불타는 적이 감전되면 폭발한다' }, { id: 'elk', name: '과부하', st: { atk: -0.15 }, desc: '불, 번개, 독, 피의 피해 2배. 대신 공격력 -15%' }]),
    loot: F('약탈', 'bag', '#ffd24a', '더 많이 들고 나오는 길', [{ id: 'lo1', name: '짐 꾸리기', st: { bag: 2 }, desc: '가방 +2칸' }, { id: 'lo2', name: '빠른 손', st: { search: 0.12 }, desc: '수색 속도 +12%' }, { id: 'l3', name: '길눈', desc: '지도에 모든 방과 비밀 방이 처음부터 보인다' }, { id: 'lo4', name: '재활용', desc: '붕대와 화염병을 써도 35% 확률로 남는다' }, { id: 'lok', name: '한탕', st: { hpPct: -0.12 }, desc: '장비가 40% 더 자주, 한 단계 좋게 나온다. 대신 최대 체력 -12%' }]),
  };
  D.NODE = {}; for (const f in D.FIELDS) for (const n of D.FIELDS[f].nodes) D.NODE[n.id] = Object.assign(n, { f });

  // ───────── 우두머리: 저마다 다른 움직임과 전용 공격
  Object.assign(D.BOSSES.manager, { roam: 'keeper', moves: ['swipe', 'volley', 'scan'], style: '거리를 두고 물러나며 바코드를 긋는다' });
  Object.assign(D.BOSSES.butcher, { roam: 'brute', moves: ['swipe', 'slam', 'cleave'], solid: 0.6, style: '물러서지 않는다. 피를 볼수록 빨라진다' });
  Object.assign(D.BOSSES.driver, { roam: 'shuttle', moves: ['charge', 'swipe', 'summon', 'leap'], style: '끝에서 끝까지 달린다. 멈출 때가 기회다' });
  Object.assign(D.BOSSES.nurse, { roam: 'ghost', moves: ['fan', 'volley', 'swipe', 'summon'], style: '붙으면 사라져 등 뒤에 나타난다' });
  Object.assign(D.BOSSES.captain, { roam: 'shield', moves: ['charge', 'slam', 'swipe', 'flash'], style: '앞은 방패로 막힌다. 천천히 돌아선다' });
  Object.assign(D.BOSSES.chorus, { roam: 'float', moves: ['beat', 'volley', 'summon', 'slam'], style: '떠서 노래한다. 박자에 맞춰 자리를 옮겨라' });
  Object.assign(D.BOSS_MOVES, {
    scan: { own: 1, name: '바코드', say: '삑.', wind: 0.7, rec: 0.9, v: 430, dmg: 0.6, min: 60 },
    cleave: { own: 1, name: '돌아오는 칼', say: '받아.', wind: 0.7, rec: 1, dmg: 0.75, min: 120, out: 0.75, far: 380 },
    fan: { own: 1, name: '주사 다섯', say: '따끔합니다.', wind: 0.6, rec: 1, dmg: 0.6, n: 5, gap: 96, fall: 0.85, r: 24 },
    flash: { own: 1, name: '섬광탄', say: '눈 감아.', wind: 0.55, rec: 0.7, dmg: 0.4, fuse: 0.95, daze: 1.5 },
    beat: { own: 1, name: '세 박자', say: '하나, 둘, 셋.', wind: 0.6, rec: 1.3, dmg: 0.55, lanes: 6, n: 3, step: 0.95, warn: 0.9 },
  });

  // ───────── 도감
  D.DEX = {
    foe: { name: '감염자', tiers: [5, 25, 80], unit: '처치', per: '별마다 이 감염자에게 피해 +3%', keys: () => Object.keys(D.ENEMIES), of: (k) => D.ENEMIES[k] },
    boss: { name: '우두머리', tiers: [1, 3, 6], unit: '처치', per: '별마다 이 우두머리에게 피해 +3%', keys: () => Object.keys(D.BOSSES), of: (k) => D.BOSSES[k] },
    arm: { name: '무기', tiers: [1, 4, 10], unit: '획득', per: '별마다 이 무기의 피해 +2%', keys: () => Object.keys(D.MELEE).concat(Object.keys(D.GUN)), of: (k) => D.MELEE[k] || D.GUN[k] },
    wear: { name: '장비', tiers: [1, 3, 7], unit: '획득', per: '별이 모이면 아래 보상을 받는다', keys: () => ['HEAD', 'ARMOR', 'HANDS', 'LEGS', 'FEET', 'CHARM'].flatMap((t) => Object.keys(D[t]).filter((k) => !D[t][k].who)), of: (k) => D.HEAD[k] || D.ARMOR[k] || D.HANDS[k] || D.LEGS[k] || D.FEET[k] || D.CHARM[k] },
    uniq: { name: '전설', tiers: [1], unit: '획득', per: '하나가 별 하나', keys: () => Object.keys(D.UNIQUES), of: (k) => D.UNIQUES[k] },
    skill: { name: '스킬', tiers: [2, 5, 10], unit: '레벨', per: '레벨 2·5·10에 별 하나씩', keys: () => Object.keys(D.SKILLS), of: (k) => D.SKILLS[k] },
    secret: { name: '비밀 방', tiers: [1], unit: '발견', per: '하나가 별 하나', keys: () => Object.keys(D.SECRETS), of: (k) => D.SECRETS[k] },
  };
  D.DEXREW = [
    { at: 6, name: '다시 뽑기 3번', reroll: 3 }, { at: 13, name: '성장 점수 1점', tp: 1 }, { at: 22, name: '희귀 장비 하나', gear: 2 }, { at: 32, name: '성장 점수 1점', tp: 1 }, { at: 43, name: '걸작 장비 하나', gear: 3 }, { at: 55, name: '공격력 +4%', st: { atk: 0.04 } }, { at: 68, name: '성장 점수 2점', tp: 2 },
    { at: 82, name: '최대 체력 +6%', st: { hpPct: 0.06 } }, { at: 98, name: '전설 장비 하나', gear: 4 }, { at: 116, name: '성장 점수 2점', tp: 2 }, { at: 136, name: '공격력 +6%, 치명타 +4%', st: { atk: 0.06, crit: 0.04 } }, { at: 158, name: '전설 장비 하나', gear: 4 }, { at: 180, name: '모든 것을 본 사람: 공격력 +10%, 체력 +10%', st: { atk: 0.1, hpPct: 0.1 } },
  ];
  D.LORE = {
    walker: '아직 어디론가 출근하는 중이다. 느리지만 멈추지 않는다.', runner: '마지막 버스를 놓친 사람들. 먼저 달려들고 먼저 넘어진다.', crawler: '다리를 잃고도 바닥을 긴다. 구석에 엎드려 기다린다.', spitter: '위산을 멀리 뱉는다. 가까이 붙으면 뒤로 물러난다.', screamer: '비명으로 무리를 부른다. 먼저 잡아야 조용해진다.', bloater: '부푼 배가 터진다. 쓰러뜨린 뒤 두 걸음 물러설 것.', riot: '방패를 놓지 않은 진압대. 뒤가 비어 있다.',
    manager: '손님이 다가오면 물러나며 물건을 던진다. 바코드 불빛은 아래면 뛰고, 위면 가만히 선다.', butcher: '피를 볼수록 빨라진다. 던진 칼은 되돌아온다.', driver: '가만히 서 있는 법이 없다. 끝에서 끝까지 달리며 뒤에 차표를 흘린다.', nurse: '가까이 가면 사라져 등 뒤에 나타난다. 주사기 사이의 틈으로 피한다.', captain: '앞은 방패, 뒤는 사람. 섬광탄이 터질 때는 등을 돌린다.', chorus: '제자리에서 노래한다. 빛나지 않는 자리만 안전하다.',
  };
  // ───────── 인물 전용 장비: 그 사람만 얻고, 여섯 부위를 모을수록 몸에 밴 일솜씨가 살아난다. as 는 같은 버릇을 가진 공용 장비
  const own = (T, k, w, name, as, o) => { D[T][k] = Object.assign({ name, who: w, as }, o); D.PERK[k] = D.PERK[as]; };
  own('HEAD', 'scoot', 'hajun', '배달 헬멧', 'goggles', { st: { hp: 5, spd: 0.02 } }); own('ARMOR', 'courier', 'hajun', '반사 배달복', null, { hp: 15, armor: 0.04 }); own('HANDS', 'halfg', 'hajun', '반손가락 장갑', 'leather', { st: { aspd: 0.04 } }); own('LEGS', 'tights', 'hajun', '러닝 타이츠', 'cargo', { st: { spd: 0.03, bag: 1 } }); own('FEET', 'aircush', 'hajun', '에어 러닝화', 'sneakers', { st: { spd: 0.045 } }); own('CHARM', 'invoice', 'hajun', '송장 뭉치', null, { st: { luck: 0.14 } });
  own('HEAD', 'rescue', 'soyul', '구조 헬멧', 'gasmask', { st: { hp: 6, crit: 0.015 } }); own('ARMOR', 'medcoat', 'soyul', '구급대 롱코트', null, { hp: 12, armor: 0.055 }); own('HANDS', 'latex', 'soyul', '의료 장갑', 'tactical', { st: { crit: 0.035 } }); own('LEGS', 'resq', 'soyul', '구조대 바지', 'denim', { st: { hp: 13 } }); own('FEET', 'duty', 'soyul', '구급 단화', 'soft', { st: { stam: 8, hush: 0.05 } }); own('CHARM', 'steth', 'soyul', '청진기', null, { st: { cdr: 0.07 } });
  own('HEAD', 'weld', 'taesik', '용접 마스크', 'hardhat', { st: { armor: 0.03 } }); own('ARMOR', 'plate', 'taesik', '철판 앞치마', null, { hp: 28, armor: 0.03 }); own('HANDS', 'iron', 'taesik', '철근 건틀릿', 'work', { st: { atk: 0.05 } }); own('LEGS', 'chaps', 'taesik', '용접 바지', 'knee', { st: { armor: 0.02, hp: 6 } }); own('FEET', 'steelt', 'taesik', '철심 안전화', 'boots', { st: { hp: 10, armor: 0.01 } }); own('CHARM', 'tape', 'taesik', '줄자', null, { st: { hpPct: 0.07 } });
  // 전용 장비 3벌 · 6벌
  D.SET = {
    hajun: { name: '당일 배송', color: '#2fe0c0', two: { spd: 0.06, gun: 0.1 }, all: { aspd: 0.1, gun: 0.15 }, d2: '이동 +6%, 총 피해 +10%', d6: '공격 속도 +10%, 총 피해 +15%' },
    soyul: { name: '출동 태세', color: '#ff5a5a', two: { crit: 0.05, leech: 2 }, all: { cdmg: 0.25, leech: 3 }, d2: '치명타 +5%, 처치 회복 +2', d6: '치명 피해 +25%, 처치 회복 +3' },
    taesik: { name: '현장 소장', color: '#ffa23a', two: { armor: 0.04, fin: 0.1 }, all: { hpPct: 0.12, fin: 0.15 }, d2: '피해 감소 +4%, 마무리 피해 +10%', d6: '체력 +12%, 마무리 피해 +15%' },
  };
  // 첫 화면에 보이는 성격: 속도 · 힘 · 맷집 · 거리 (5점)
  Object.assign(D.CHARS.hajun, { job: '택배 기사', style: '달리며 쏜다', bars: [5, 2, 2, 5], kit: ['scoot', 'courier', 'aircush'], why: '트럭에서 사라진 상자 하나. 받는 사람은 일곱 살 지우다.', go: '배달을 끝내려고' });
  Object.assign(D.CHARS.soyul, { job: '응급구조사', style: '파고들어 급소를 벤다', bars: [4, 3, 2, 2], kit: ['rescue', 'medcoat', 'latex'], why: '7분이면 간다고 했다. 만삭의 신고자에게 아직 도착하지 못했다.', go: '늦은 출동을 마치려고' });
  Object.assign(D.CHARS.taesik, { job: '철거 기사', style: '버티고 한 방에 부순다', bars: [2, 5, 5, 1], kit: ['weld', 'plate', 'iron'], why: '북쪽 다리를 끊은 건 나다. 건너편에 누가 있었는지 모른다.', go: '끊은 길을 다시 내려고' });
  D.CHARS.hajun.base.spd = 1.16; D.CHARS.taesik.base.hp = 126; D.CHARS.taesik.base.spd = 0.92;
  Object.assign(D.CHARS.hajun.look, { pt: ['hajun', 0, 0, 0], coat: '#1fb5a2', coat2: '#ffd52e', pants: '#23222e', hair: '#2a1c22', scarf: '#ffd52e', back: null, pack: 'box', build: [1, 0.96, 0.92] });
  Object.assign(D.CHARS.soyul.look, { pt: ['soyul', 0, 0, 0], coat: '#f6f3ee', coat2: '#e4332f', pants: '#1f2a48', hair: '#8a2f24', scarf: '#e4332f', pack: 'medbag', build: [0.96, 0.86, 0.82] });
  Object.assign(D.CHARS.taesik.look, { pt: ['taesik', 0, 0, 0], coat: '#d9641c', coat2: '#5b636e', pants: '#4a3a2c', skin: '#c98a60', hair: '#3a3230', scarf: '#7a2a1e', pack: 'tank', build: [1.06, 1.24, 1.42], bare: 1 });
  // ───────── 송신탑까지의 길. x 는 앞으로 간 만큼, y 는 북쪽(-1)과 남쪽(1). 갈림길(sp)에서 고른 것은 끝까지 남는다
  D.WAY = {
    home: { x: 0, y: 0, to: ['alley'], name: '은신처' }, alley: { x: 1, y: 0, z: 0, to: ['gas', 'bus', 'stairs'] },
    gas: { x: 2, y: -1, sp: 1, to: ['mart'] }, bus: { x: 2, y: 0, sp: 1, to: ['mart', 'metro'] }, stairs: { x: 2, y: 1, sp: 1, to: ['metro'] },
    mart: { x: 3, y: -0.6, z: 1, to: ['roof', 'bridge'] }, metro: { x: 3, y: 0.6, z: 2, to: ['bridge', 'flood'] },
    roof: { x: 4, y: -1, sp: 1, to: ['hospital'] }, bridge: { x: 4, y: 0, sp: 1, to: ['hospital', 'police'] }, flood: { x: 4, y: 1, sp: 1, to: ['police'] },
    hospital: { x: 5, y: -0.6, z: 3, to: ['heli', 'van'] }, police: { x: 5, y: 0.6, z: 4, to: ['van', 'truck'] },
    heli: { x: 6, y: -1, sp: 1, to: ['tower'] }, van: { x: 6, y: 0, sp: 1, to: ['tower'] }, truck: { x: 6, y: 1, sp: 1, to: ['tower'] }, tower: { x: 7, y: 0, z: 5, to: [] },
  };
  // 구역 한 줄 소개: 어느 길인지 고를 때 읽는다
  D.WAYTX = { alley: '모든 길이 시작되는 곳. 첫 부품이 여기 있다', mart: '넓고 물건이 많다. 진열대를 넘어뜨려 싸운다', metro: '어둡고 빠른 적이 많다. 정비차를 피해 발판을 탄다', hospital: '약품이 넉넉하다. 불이 꺼지면 서로 안 보인다', police: '총과 탄약이 있다. 방패 든 적이 앞을 막는다', tower: '마지막 목적지. 모든 길이 여기서 만난다' };
  const P1 = (label, res, o) => Object.assign({ label, res }, o);
  D.SPOTS = {
    gas: { name: '불 꺼진 주유소', text: '기름 냄새가 아직 난다. 사무실 안쪽에서 무언가 유리를 긁고 있다.', pick: [P1('기름을 뺀다', '통 두 개를 채웠다. 불이 필요한 날이 올 것이다.', { items: { molotov: 2 }, mats: { chem: 4 }, st: { burn: 0.06 } }), P1('사무실 문을 연다', '점장의 금고는 열려 있었다. 안에 쓸 만한 것이 있다.', { gear: 2, st: { luck: 0.06 } })], who: { hajun: P1('배달 오토바이를 고친다', '시동이 한 번에 걸렸다. 역시 배달은 두 바퀴다.', { st: { spd: 0.06, bag: 3 } }), soyul: P1('쓰러진 직원을 살핀다', '숨이 붙어 있었다. 그가 구급함 열쇠를 건넸다.', { items: { bandage: 2 }, mats: { meds: 3 }, st: { leech: 1 } }), taesik: P1('용접기에 가스를 채운다', '파란 불꽃이 다시 살아났다.', { st: { atk: 0.05, fin: 0.08 } }) } },
    bus: { name: '멈춘 스쿨버스', text: '노란 버스가 길을 막고 서 있다. 창문마다 손자국이 있고, 지붕에서는 양쪽 길이 다 보인다.', pick: [P1('지붕에 올라 길을 살핀다', '마트 쪽도 지하철 쪽도 갈 수 있겠다. 위험한 곳을 적어 두었다.', { rr: 2, st: { crit: 0.03 } }), P1('가방을 뒤진다', '도시락과 체육복. 주인은 무사할까.', { mats: { food: 4, water: 4, cloth: 6 } })], who: { hajun: P1('명단에서 지우를 찾는다', '‘오지우, 결석’. 다행히 그날 버스에 없었다.', { tp: 1, st: { luck: 0.05 } }), soyul: P1('남은 아이를 달랜다', '아이가 웃었다. 근처 어른들이 데려가며 약을 나눠 주었다.', { mats: { meds: 4 }, st: { hpPct: 0.05 } }), taesik: P1('버스를 밀어 길을 낸다', '어깨로 밀었다. 버스가 밀렸다.', { st: { hpPct: 0.06, armor: 0.02 } }) } },
    stairs: { name: '지하상가 계단', text: '셔터가 반쯤 내려온 계단이다. 아래에서 찬 바람과 라디오 소리가 올라온다.', pick: [P1('조용히 내려간다', '발소리를 죽이는 법을 익혔다.', { st: { hush: 0.12, crit: 0.03 } }), P1('셔터를 뜯는다', '요란했지만 고철과 부품이 한 아름이다.', { mats: { scrap: 8, parts: 4 } })], who: { hajun: P1('지름길로 달린다', '상가 배달은 매일 하던 일이다. 뒷문 위치도 안다.', { st: { spd: 0.04, aspd: 0.04 } }), soyul: P1('어둠 속 신음을 따라간다', '다리를 다친 상인을 묶어 주었다. 답례로 칼을 갈아 주었다.', { st: { crit: 0.05, cdmg: 0.1 } }), taesik: P1('기둥을 받쳐 둔다', '무너질 곳은 보면 안다. 먼저 지나간 사람들이 고맙다고 남겨 둔 것이 있다.', { own: 2 }) } },
    roof: { name: '옥상 텃밭', text: '누군가 옥상에서 상추를 키우고 있다. 물통 옆에 ‘한 줌씩만’이라고 적혀 있다.', pick: [P1('한 줌만 받는다', '오랜만에 신선한 것을 먹었다.', { mats: { food: 5, water: 5 }, st: { hpPct: 0.05 } }), P1('물건과 바꾼다', '주인은 솜씨 좋은 수선공이었다.', { gear: 2, st: { armor: 0.02 } })], who: { hajun: P1('이웃에게 배달해 준다', '옥상 다섯 곳을 돌았다. 주소가 늘었다.', { rr: 1, st: { luck: 0.08, spd: 0.03 } }), soyul: P1('약초를 배운다', '붕대만으로 안 되는 상처가 있다.', { items: { bandage: 2 }, st: { leech: 2 } }), taesik: P1('물탱크를 고친다', '주인이 창고 문을 열어 주었다.', { own: 2 }) } },
    bridge: { name: '고가도로 검문소', text: '버려진 검문소에서 병원과 경찰서가 모두 내려다보인다. 무전기에서 짧은 신호가 반복된다.', pick: [P1('신호를 받아 적는다', '송신탑의 주파수다. 가까워지고 있다.', { tp: 1, st: { cdr: 0.04 } }), P1('초소를 뒤진다', '군용 상자 하나를 찾았다.', { gear: 3 })], who: { hajun: P1('난간에 기대 쏜다', '스무 발을 쏴서 열여덟 발을 맞혔다.', { mats: { ammo: 16 }, st: { gun: 0.1 } }), soyul: P1('구급차 무전을 켠다', '아직 응답하는 대원이 있었다. 서로 요령을 나눴다.', { st: { aspd: 0.05, leech: 1 } }), taesik: P1('차단벽을 부순다', '세 번 만에 갈라졌다. 자세가 돌아온다.', { st: { fin: 0.14, atk: 0.03 } }) } },
    flood: { name: '물에 잠긴 통로', text: '허리까지 물이 찼다. 건너편에 파란 비상등이 돌고, 물 밑으로 무언가 지나간다.', pick: [P1('물길을 따라 빠르게', '숨이 찼지만 아무것도 따라오지 못했다.', { st: { stam: 14, spd: 0.03 } }), P1('배전함을 되살린다', '물속의 것들이 떠올랐다. 부품도 건졌다.', { mats: { parts: 7 }, st: { shock: 0.07 } })], who: { hajun: P1('상자를 머리에 이고 건넌다', '물건은 한 방울도 젖지 않았다.', { own: 2 }), soyul: P1('떠내려온 구급 가방을 건진다', '동료의 이름이 적혀 있었다. 이어서 쓰기로 한다.', { own: 2 }), taesik: P1('벽을 뚫어 물을 뺀다', '강 쪽으로 물이 빠졌다. 길이 드러났다.', { st: { hpPct: 0.05, atk: 0.04 } }) } },
    heli: { name: '구급 헬기장', text: '헬기는 날지 못하지만 무전 장비는 멀쩡하다. 병원 옥상 너머로 송신탑이 보인다.', pick: [P1('조명탄을 챙긴다', '밤이 와도 겁나지 않는다.', { items: { molotov: 3 }, st: { burn: 0.08, atk: 0.03 } }), P1('응급 상자를 연다', '마지막 싸움에 쓸 만큼은 된다.', { items: { bandage: 3 }, mats: { meds: 6 } })], who: { hajun: P1('화물칸을 연다', '수취인 없는 상자. 이번만 내가 받는다.', { gear: 3 }), soyul: P1('조종석에 남은 동료의 자리에 앉는다', '이륙 허가를 불러 보았다. 손이 떨리지 않는다.', { st: { crit: 0.06, hpPct: 0.05 } }), taesik: P1('로터를 떼어 낸다', '이만한 쇳덩이는 드물다.', { own: 3 }) } },
    van: { name: '라디오 방송차', text: '안테나가 부러진 방송차다. 마이크 옆에 ‘살아 있으면 노래 한 곡’이라고 적혀 있다.', pick: [P1('노래 한 곡을 튼다', '골목마다 창문이 하나씩 열렸다.', { rr: 2, st: { luck: 0.08, cdr: 0.04 } }), P1('장비를 뜯는다', '무전기에 맞는 부품이 잔뜩 나왔다.', { mats: { parts: 10, scrap: 8 } })], who: { hajun: P1('“미배송 1건, 지금 갑니다.”', '답은 없었다. 그래도 속도가 붙었다.', { st: { gun: 0.08, spd: 0.04 } }), soyul: P1('“출동 중입니다. 조금만 버텨요.”', '말하고 나니 정말 그럴 수 있을 것 같았다.', { st: { cdmg: 0.18, leech: 1 } }), taesik: P1('“다리 끊은 사람, 여기 있습니다.”', '숨기지 않기로 했다. 몸이 가벼워졌다.', { st: { hpPct: 0.08, fin: 0.06 } }) } },
    truck: { name: '무기 수송 트럭', text: '경찰서에서 나가던 트럭이 전봇대에 박혀 있다. 짐칸 자물쇠는 아직 잠겨 있다.', pick: [P1('자물쇠를 부순다', '포장도 뜯지 않은 새것이다.', { gear: 3 }), P1('탄약만 챙긴다', '무거운 것은 두고 간다.', { mats: { ammo: 24 }, st: { gun: 0.05 } })], who: { hajun: P1('송장을 확인한다', '받는 곳, 북쪽 송신탑. 그럼 내가 배달하면 된다.', { mats: { ammo: 12 }, own: 3 }), soyul: P1('운전사의 상처를 본다', '방탄 천을 덧대는 법을 배웠다.', { st: { armor: 0.03, crit: 0.04 } }), taesik: P1('짐칸을 통째로 뜯는다', '문짝 하나는 방패로 쓸 만하다.', { st: { armor: 0.04, atk: 0.04 } }) } },
  };
  Object.assign(D.STAT, { gun: '총 피해', fin: '마무리 피해', cdmg: '치명 피해', leech: '처치 회복' });
  // 고른 길에 따라 달라지는 이야기: 앞 구역을 들르지 않았을 때
  D.STORY2 = {
    hajun: { hospital: { no: 'metro', t: '접수대에 상자가 맡겨져 있었다. 받는 사람, 오지우. “아저씨가 먼저 열어 봐도 돼요.” 손바닥만 한 라디오와 쪽지가 들어 있었다. ‘아빠 목소리 듣고 싶을 때 켜.’' }, metro: { no: 'mart', t: '분실물 보관함에 상자가 있었다. 무전기에서 아이 목소리가 났다. “택배 아저씨예요? 저 지우예요. 그거 제 생일 선물이에요.” 보낸 곳은 송신탑 야간 근무실.' } },
    taesik: { hospital: { no: 'metro', t: '“다리 앞에 섰던 버스, 내가 몰았소. 스물셋 다 걸어서 돌아갔지. 당신이 끊어서 놈들도 못 건너왔고. 이제 우리가 건너야 하는데, 길 낼 줄 아시오?”' } },
  };
  // 엔딩에 남는 한 줄: 지나온 길이 어떻게 되었나
  D.AFTER = { mart: '대형마트에는 매주 장이 선다.', metro: '지하철 선로로 사람들이 오간다.', hospital: '병원 3층에 불이 켜졌다.', police: '경찰서 문이 안에서 열렸다.' };
  if (typeof module !== 'undefined' && module.exports) module.exports = D;
})(typeof window !== 'undefined' ? window : globalThis);
