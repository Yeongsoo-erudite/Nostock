// 강 건너(2부): 강 밑 공동구와 유람선 선착장, 두 사람 교대, 다리 놓기, 새 적 둘, 북쪽 무전
(function (root) {
  const node = typeof module !== 'undefined' && module.exports, D = node ? require('./data.js') : root.GD, E = node ? require('./engine.js') : root.GE, P0 = E.Run.prototype;
  const clamp = (v, a, b) => (v < a ? a : v > b ? b : v), sign = (v) => (v < 0 ? -1 : 1);

  // ═════════ 자료 ═════════
  D.ENEMIES.drowned = { name: '잠긴 자', hp: 48, dmg: 13, spd: 62, range: 40, wind: 0.56, rec: 0.8, xp: 20, poise: 14, h: 28, w: 42, lurk: true };
  D.ENEMIES.hanger = { name: '매달린 자', hp: 40, dmg: 15, spd: 96, range: 38, wind: 0.5, rec: 0.6, xp: 20, poise: 10, h: 62, w: 24 };
  D.HANG = { y: -136, see: 250, v: 88, warn: 0.62, fall: 860, r: 30, wait: 8 };
  D.ZONES.push(
    { id: 'tunnel', p2: 1, name: '강 밑 공동구', lv: 14, chunks: 9, boss: 'sump', time: 125, hpK: 1.8, dmgK: 8.2, foes: { drowned: 4, hanger: 3, walker: 2, runner: 3, spitter: 2 }, dens: 1.45, loot: { parts: 5, scrap: 5, chem: 3, water: 3, ammo: 3 }, theme: 'tunnel', rule: { id: 'flood', name: '차오르는 물', tip: '물이 차면 발이 느려진다. 밸브를 치면 잠깐 빠진다', h: 46, every: 15, warn: 2.5, rise: 1.6, dur: 10, drain: 10, slow: 0.66 }, part: null, big: '강철 케이블' },
    { id: 'pier', p2: 1, name: '유람선 선착장', lv: 17, chunks: 9, boss: 'skipper', time: 128, hpK: 1.9, dmgK: 8.4, foes: { hanger: 3, drowned: 1, riot: 2, runner: 4, screamer: 2, spitter: 2 }, dens: 1.5, loot: { food: 4, parts: 5, cloth: 4, meds: 3, ammo: 3 }, theme: 'pier', rule: { id: 'heel', name: '기우는 배', tip: '배가 기울면 모두 미끄러진다. 적이 몰리는 쪽을 노린다', every: 12, warn: 1.4, dur: 4.2, push: 62, foe: 105 }, part: null, big: '배 엔진' });
  Object.assign(D.PALETTE, { tunnel: { c: ['box', 'locker', 'trash', 'locker'], p: ['pipe', 'pipe', 'scaffold', 'crate'] }, pier: { c: ['locker', 'box', 'vending', 'box'], p: ['crate', 'balcony', 'scaffold', 'crate'] } });
  Object.assign(D.ROOMS, {
    tunnel: { start: [['점검구', 'tunnel']], main: [['케이블 통로', 'tunnel', 'scrap,parts'], ['펌프실', 'boiler', 'parts,scrap', 'furnace'], ['갈라진 관', 'tunnel', 'water,scrap'], ['배전 통로', 'tunnel', 'parts,ammo']], up: [['감시실', 'office', 'ammo,parts', 'monitors'], ['환기구', 'boiler', 'chem,scrap', 'fan'], ['인부 숙소', 'home', 'cloth,food', 'bunk']], down: [['침전조', 'boiler', 'chem,water', 'oxygen'], ['자재 창고', 'depot', 'scrap,parts', 'drums'], ['맨 아랫길', 'tunnel', 'water,parts']], exit: [['사다리', 'tunnel']], secret: [['재현이 머문 자리', 'home']], boss: [['큰 집수정', 'tunnel']] },
    pier: { start: [['매표소', 'pier', '', 0, '한강 유람선']], main: [['갑판', 'pier', 'cloth,scrap'], ['선상 식당', 'store', 'food,water', 'tables', '뷔페'], ['객실 복도', 'pier', 'cloth,food'], ['구명정 갑판', 'pier', 'parts,cloth']], up: [['조타실', 'office', 'ammo,parts', 'routemap'], ['전망 갑판', 'roof', 'water,food', 'telescope'], ['선원실', 'home', 'cloth,meds', 'bunk']], down: [['기관실', 'boiler', 'parts,scrap', 'generator'], ['화물칸', 'depot', 'food,cloth', 'drums'], ['선창', 'depot', 'chem,scrap', 'wheels']], exit: [['현문 사다리', 'pier']], secret: [['선장의 금고방', 'office']], boss: [['뱃머리', 'pier']] },
  });
  D.SHAPES.pipes = { zone: 'tunnel', p: [[20, -56, 150, 0], [200, -110, 130, 1], [360, -56, 110, 0]], c: [[265, -110, 'locker'], [90, -56, 'a'], [415, 0, 'a']] };
  D.SHAPES.deck = { zone: 'pier', p: [[40, -84, 170, 1], [260, -84, 170, 1], [170, -168, 130, 2]], c: [[235, -168, 'locker'], [120, -84, 'a'], [345, 0, 'a']] };
  D.WAYTX.tunnel = '강 밑을 지나는 전선 통로. 물이 차올랐다 빠진다'; D.WAYTX.pier = '밧줄이 풀린 유람선. 배가 기울면 모두 미끄러진다';
  D.BOUNTY.tunnel = '마지막 교대조'; D.BOUNTY.pier = '표 없는 승객'; D.ORDER_FEE.push(10, 10);
  D.GRUBZ.tunnel = { mre: 4, coffee: 3, tuna: 3, choco: 2 }; D.GRUBZ.pier = { tuna: 4, ham: 3, rice: 3, coffee: 2, choco: 2 };
  D.HABIT.tunnel = { name: '교대 사이렌', label: '사이렌 켜기', on: '교대 시간이다. 모두 사다리 앞에 섰다', say: ['…교대', '…안전모', '…하나 둘'] }; D.HABIT.pier = { name: '출항 고동', label: '고동 울리기', on: '출항한다. 모두 난간에 줄을 섰다', say: ['…표요', '…사진', '…갈매기'] };
  D.NOTES.tunnel = ['“물은 두 시간마다 찬다. 밸브를 칠 것. 재현.”', '“북쪽에서 불빛 세 번. 나도 세 번 켰다.”', '“천장을 봐라. 바닥만 보던 사람이 먼저 없어졌다.”']; D.NOTES.pier = ['“선장님은 아직도 손님을 센다. 정원 이백 명. 지금은 이백열둘.”', '“배가 기울 때 난간을 잡지 마라. 난간이 먼저 떨어진다.”', '“구명정 하나가 없다. 누군가는 건너갔다는 뜻이다.”'];

  D.BOSSES.sump = { name: '배수반장', title: '물 빠지면 퇴근', hp: 78000, dmg: 58, rest: 0.95, spd: 80, xp: 640, h: 112, w: 58, moves: ['swipe', 'slam', 'charge', 'leap'], look: 'sump', sig: ['sink', 'burst'], style: '물속에 숨었다가 발밑에서 솟는다. 밸브를 치면 숨을 물이 없다' };
  D.BOSSES.skipper = { name: '선장', title: '정원 초과입니다', hp: 66000, dmg: 80, rest: 1, spd: 82, xp: 380, h: 104, w: 50, moves: ['swipe', 'charge', 'slam', 'anchor'], look: 'skipper', sig: ['turn', 'broadside'], style: '배를 기울이고 닻을 던진다. 항해사와 번갈아 친다' };
  D.BOSSES.navigator = { name: '항해사', title: '항로를 벗어났습니다', hp: 50000, dmg: 70, rest: 1, spd: 92, xp: 320, h: 94, w: 40, roam: 'keeper', moves: ['volley', 'swipe', 'flare'], look: 'navigator', sig: ['star', 'fog'], style: '멀리서 신호탄을 쏜다. 혼자 남으면 거칠어진다' };
  Object.assign(D.BOSS_MOVES, {
    sink: { name: '잠수', say: '밑에서 보자.', wind: 0.7, rec: 1.7, cd: 11, dmg: 0.75, n: 2, v: 330, first: 1.0, next: 0.6, warn: 0.9, r: 56, stun: 2.4 },
    burst: { name: '관 터뜨리기', say: '물 들어온다!', wind: 0.9, rec: 1.1, cd: 13, dmg: 0.6, n: 5, gap: 105, step: 0.24, warn: 0.85, r: 40 },
    turn: { name: '급선회', say: '꽉 잡으세요.', wind: 0.7, rec: 0.4, cd: 12, dmg: 0, dur: 3.4 },
    broadside: { name: '일제 사격', say: '우현, 전부.', wind: 0.9, rec: 1.2, cd: 14, dmg: 0.6, n: 7, step: 0.2, warn: 0.9, r: 44 },
    star: { name: '신호탄 셋', say: '위치 표시.', wind: 0.6, rec: 0.9, cd: 10, dmg: 0.55, n: 3, step: 0.5, warn: 0.85, r: 40 },
    fog: { name: '연막', say: '앞이 안 보이지?', wind: 0.6, rec: 0.6, cd: 16, dmg: 0, dark: 3.2 },
    anchor: { own: 1, name: '닻 던지기', say: '닻 내려!', wind: 0.75, rec: 1, dmg: 0.7, min: 120, out: 0.75, far: 400 },
    flare: { own: 1, name: '조명탄', say: '저기다.', wind: 0.6, rec: 0.8, dmg: 0.55, n: 2, gap: 90, warn: 0.75, r: 36, min: 90 },
  });
  Object.assign(D.LORE, { drowned: '물 밑에 엎드려 발목을 기다린다. 잡히면 점프로 떨친다.', hanger: '천장 전선에 매달려 있다. 바닥의 그림자가 먼저 보인다.', sump: D.BOSSES.sump.style, skipper: D.BOSSES.skipper.style, navigator: D.BOSSES.navigator.style });
  D.BHAB.sump = ['퇴근 사이렌', '“벌써 시간이 됐나.”']; D.BHAB.skipper = ['승선 종', '“어서 오십시오, 손님.”']; D.BHAB.navigator = ['승선 종', '“출항 시각입니다.”'];

  // ───── 이야기
  D.NORTH = {
    head: '강 건너에서', call: '“여기 북쪽. 백서른한 명 살아 있다. 식량은 열흘 치. 다리는 끊겼고 배는 묶였다. 듣고 있으면 대답해라.”',
    hajun: '지우가 라디오 앞에서 먼저 일어났다. “아저씨, 배달할 데가 또 있는 거죠?” 백서른한 건. 주소는 강 건너.',
    soyul: '윤서 씨가 아기를 안고 말했다. “저 사람들도 구급차를 기다렸을 거예요.” 이번에는 내가 먼저 출발한다.',
    taesik: '끊은 다리는 순서를 안다. 어디를 먼저 무너뜨렸는지 내가 안다. 그러니 어디부터 놓아야 하는지도 안다.',
    end: '셋이 한 은신처에 모였다. 이제 둘이 함께 나가고, 싸우다 언제든 바꿀 수 있다.',
  };
  Object.assign(D.STORY.hajun, { tunnel: '집수정 바닥에서 배달 상자 하나를 건졌다. 받는 곳은 북쪽 대피소 학교. 물에 젖었지만 테이프는 멀쩡하다. 이런 건 꼭 도착한다.', pier: '승객 명단 끝에 연필로 적힌 이름이 있었다. 건너간 사람 열둘. 구명정이 하나 비어 있던 까닭이다.' });
  Object.assign(D.STORY.soyul, { tunnel: '펌프 뒤에 구급함이 열려 있었다. 붕대는 없고 쪽지만 남았다. ‘아이부터 건넜음. 고맙다는 말은 북쪽에서.’', pier: '선장은 끝까지 인원을 셌다. 나도 그 버릇을 안다. 명단을 접어 넣었다. 이번에는 맞는 숫자로 끝내고 싶다.' });
  Object.assign(D.STORY.taesik, { tunnel: '강철 케이블은 내가 고른 규격이었다. 끊을 때 쓴 도면에 그대로 적혀 있다. 이번에는 거꾸로 읽으면 된다.', pier: '배 엔진을 뜯어내며 생각했다. 다리를 끊은 날에도 이 배는 불을 켜고 있었다. 누군가 건널 수 있게.' });
  // 재현의 무전 기록: 모두 다섯
  D.RECORD = { n: 5, tunnel: '“기록 하나. 송신탑 신호는 이쪽에서 보낸 게 아니다. 강을 건너왔다. 북쪽도 우리를 의심하고 있을 거다. 재현.”', pier: '“기록 둘. 배에 탄 사람들은 물리지 않았다. 노래를 듣고 난 뒤에 달라졌다. 라디오를 끈 방만 멀쩡했다. 재현.”' };
  D.NORTHMAP = { tunnel: { x: 1.2, y: 0.55 }, pier: { x: 2.8, y: -0.35 }, flats: { x: 4.1, y: 0.6 }, school: { x: 5.3, y: -0.3 }, span: { x: 6.5, y: 0.35 } };
  D.BRIDGE = [
    { name: '밧줄', big: '강철 케이블', zone: 'tunnel', cost: { scrap: 6, parts: 4 }, gain: '강을 건너는 데 드는 25초가 사라진다' },
    { name: '발판', big: '배 엔진', zone: 'pier', cost: { scrap: 8, parts: 5, cloth: 4 }, gain: '이웃 자리 +2' },
    { name: '도르래', big: '승강기 도르래', zone: 'flats', cost: { scrap: 9, parts: 6 }, gain: '가방 +6' }, { name: '난간', big: '철골과 일손', zone: 'school', cost: { scrap: 10, parts: 7, cloth: 4 }, gain: '북쪽 상인이 날마다 건너온다' }, { name: '완성', big: '이어 붙일 일손', zone: 'school', cost: { scrap: 12, parts: 8, cloth: 5 }, gain: '다리 한가운데로 갈 수 있다. 마지막 싸움이다' },
  ];
  D.TAG = { cd: 2.4, inv: 0.7, m: 1.7, r: 150, regen: 0.007, max: 0.7, rest: 2 };
  D.CROSS = 25;

  // ═════════ 저장과 규칙 ═════════
  const zi2 = (id) => D.ZONES.findIndex((z) => z.id === id);
  const new0 = E.newProfile; E.newProfile = function (c) { const p = new0(c); p.bridge = 0; p.north = 0; p.mate = ''; p.rest = {}; p.rec = {}; return p; };
  E.northOpen = (p) => !!(p.ended && p.north);
  const zone0 = E.zone; E.zone = function (p, i) { const z = D.ZONES[i]; if (!z.p2) return zone0(p, i); const T = E.tough(p, 1), v = i > 7 ? 1.24 : i > 6 ? 1.18 : 1; return Object.assign({}, z, { hpK: z.hpK * v * 1.08 * T[0], dmgK: z.dmgK * v * v * 1.2 * T[1], bhp: 1.08 * v * T[0], bdmg: 1.13 * v * T[1], time: z.time - (p.bridge > 0 ? 0 : D.CROSS) }); };
  const open0 = E.zoneOpen; E.zoneOpen = function (p, i) { const z = D.ZONES[i]; if (!z.p2) return open0(p, i); return !!p.ended && (z.id === 'tunnel' || p.zones.tunnel.boss); };
  const slot0 = E.slotOf; E.slotOf = (p, i) => (D.ZONES[i].p2 ? i : slot0(p, i));
  const cap0 = E.folkCap; E.folkCap = (p) => cap0(p) + (p.bridge > 1 ? 2 : 0);
  E.bridgeWhy = function (p) { const b = D.BRIDGE[p.bridge]; if (!b || b.lock) return 'end'; if (!p.zones[b.zone].boss) return 'big'; return E.canPay(p, b.cost) ? '' : 'mat'; };
  E.bridgeUp = function (p) { if (E.bridgeWhy(p)) return false; E.pay(p, D.BRIDGE[p.bridge].cost); p.bridge++; return true; };

  // ───── 함께 갈 사람. 따로 키운 기록이 있으면 그 장비와 능력, 없으면 지금 레벨에 맞춰 자란 모습
  E.mateList = (p) => (p.ended && p.north ? Object.keys(D.CHARS).filter((c) => c !== p.char) : []);
  E.mateRest = (p, c) => Math.max(0, (p.rest[c] || 0) - p.day);
  E.mateOf = (p) => (p.mate && E.mateList(p).includes(p.mate) && !E.mateRest(p, p.mate) ? p.mate : '');
  E.autoGrow = function (p, R) {
    while (E.jobPending(p)) { const c = E.jobChoices(p); E.chooseJob(p, c[(R() * c.length) | 0]); } if (E.minorPend(p)) { const m = Object.keys(D.MINOR); p.minor = m[(R() * m.length) | 0]; }
    for (const q of E.twPend(p)) { const o = E.twOpts(q.id, q.t); E.twSet(p, q.id, q.t, o[(R() * o.length) | 0]); }
    let g = 90; while (p.pend > 0 && g-- > 0) { const l = E.rollCards(p, R); if (!l.length) { p.pend = 0; break; } let b = l[0], bs = -1; for (const q of l) { const s = q.evo ? 99 : (p.cards[q.card] || 0) + R(); if (s > bs) { bs = s; b = q; } } E.pickCard(p, b); }
    const f0 = { gun: 'aim', blade: 'sword', blunt: 'might' }[D.CHARS[p.char].spec], fs = [f0].concat(Object.keys(D.FIELDS).filter((k) => k !== f0)); g = 60;
    while (E.treePts(p) > 0 && g-- > 0) { let ok = false; for (const f of fs) { for (const n of D.FIELDS[f].nodes) if (!ok && (p.tree[n.id] || 0) < n.max && E.treeUp(p, n.id)) ok = true; if (ok) break; } if (!ok) break; }
  };
  E.makeMate = function (p, c, src) {
    let q = null; if (src && src.char === c && src.lv >= p.lv - 2) q = JSON.parse(JSON.stringify(src));
    else {
      const R = E.rng(c.length * 977 + p.lv * 31 + 5), worn = Object.values(p.eq).map((id) => p.gear.find((g) => g.id === id)).filter(Boolean); let il = 0, pl = 0, rr = 0; for (const g of worn) { il += g.il; pl += g.plus; rr += g.rar; } const n = Math.max(1, worn.length); il = Math.max(1, Math.round(il / n)); pl = Math.round(pl / n); rr = clamp(Math.round(rr / n), 1, 3);
      q = E.newProfile(c); q.lv = p.lv; q.pend = p.lv - 1; q.tp = p.tp; for (const k in q.wm) q.wm[k] = p.wm[k]; const lk = p.lv; for (let i = 0; i < 3; i++) E.autoGrow(q, R); let best = 0; for (const k in p.sk) best = Math.max(best, p.sk[k]); for (const k of E.skillsOf(q)) q.sk[k] = best; q.lv = lk; E.autoGrow(q, R);
      for (const s in E.SLOTS) { let b = null, bs = -1; for (let i = 0; i < 3; i++) { const g = E.makeGear(q, R, s, null, rr, il); g.plus = pl; q.gear.push(g); const v = E.power(E.withGear(q, g)); if (v > bs) { bs = v; b = g; } } if (b) q.eq[s] = b.id; }
    }
    for (const k of ['fac', 'diff', 'stats', 'dex', 'dexGot', 'fed', 'hungry', 'dish', 'sat', 'hyd', 'folk', 'goals', 'pocket', 'items', 'mats']) q[k] = p[k];
    return q;
  };

  // ═════════ 탐사 ═════════
  const calc0 = P0.calc; P0.calc = function () { const s = calc0.call(this); s.bag = Math.floor(s.bag); return s; };
  const arm = (r) => { r.st = r.calc(); r.wep = E.gearOf(r.cp, 'melee'); r.gun = E.gearOf(r.cp, 'gun'); };
  Object.assign(P0, {
    canTag() { const p = this.pl; return !!this.mate && !this.bench.dead && !(this.tagCd > 0) && !(p.hold > 0) && !p.exe && !p.drag && !this.grab && !this.over; },
    tag(down) {
      if (!this.mate || this.bench.dead || this.over) return false; if (!down && !this.canTag()) { this.emit('deny', { k: 'tag' }); return false; }
      const p = this.pl, b = this.bench, out = { r: down ? 0 : p.hp / this.st.hp, w: p.wound / this.st.hp, cds: p.cds.slice(), dead: !!down }, was = this.cp; if (down) this.downs.push(was.char);
      this.cp = this.mate; const th = this.third; if (th && th.b && !th.b.dead) { this.mate = th.cp; this.bench = th.b; th.cp = was; th.b = out; } else { this.mate = was; this.bench = out; } arm(this); p.wound = Math.min(this.st.hp * 0.5, b.w * this.st.hp); p.hp = clamp(b.r * this.st.hp, 1, this.cap()); p.stam = this.st.stam; p.cds = b.cds;
      p.atkT = 0; p.atkLock = 0; p.pass = null; p.dive = null; p.lng = 0; p.use = 0; p.search = null; p.flurry = null; p.dash = null; p.snipe = null; p.hell = null; p.salvo = null; p.cast = 0; p.castKind = null; p.combo = 0; p.comboT = 0; p.chg = 0; p.block = 0; p.guard = 0; p.aimed = false; p.still = 0; p.load = 0; p.sure = 0; p.bst = null; p.heat = 0; p.spin = 0; p.rip = 0; p.turn = 0; p.step = null; p.fk = null; p.acc = 0; p.accT = 0; p.counter = 0; p.atkHit = null; p.bul = 0; p.stealth = 0; p.hurt = 0; p.held = 0; p.daze = 0; p.dodgeT = 0; p.inv = Math.max(p.inv, down ? 2 : D.TAG.inv); this.tagCd = D.TAG.cd; this.log.tags = (this.log.tags || 0) + 1;
      const near = this.foes.filter((e) => this.canAim(e) && !(e.hang > 0) && Math.abs(e.x - p.x) < D.TAG.r).sort((a, q) => Math.abs(a.x - p.x) - Math.abs(q.x - p.x)); if (near.length && !down) p.dir = sign(near[0].x - p.x); const air = near.find((e) => e.launch && !e.ground); if (air && !down) { p.y = Math.min(p.y, air.y + 14); p.vy = -140; p.ground = false; }
      for (const e of near) if (down || (e.x - p.x) * p.dir > -30) this.hitFoe(e, this.wdmg() * (down ? 0.8 : D.TAG.m), { kx: sign(e.x - p.x) * (down ? 320 : 90), ky: e.launch && !e.ground ? -170 : -60, poise: down ? 60 : 30, src: 'echo', stun: down ? 0.9 : 0.35 }); this.stop = Math.max(this.stop, 0.05);
      this.emit('tagIn', { c: this.cp.char, x: p.x, y: p.y, d: p.dir, down: down ? 1 : 0, from: was.char }); return true;
    },
    wetK() { return this.rule.id === 'flood' && (this.rs.w || 0) > 0.5; },
    wet(o) { return this.wetK() && o.y > -this.rule.h * this.rs.w * 0.5; },
    // 물: 차올랐다가 빠진다. 밸브를 치면 바로 빠지고 한동안 들어오지 않는다
    stepFlood(dt, say) {
      const r = this.rule, s = this.rs; if (s.w === undefined) { s.w = 0; s.cd = r.every; s.on = 0; }
      for (const q of this.props) if (q.k === 'valve') { if (q.wob > 0) q.wob -= dt; if (q.cd > 0) q.cd -= dt; }
      if (s.on > 0) { s.on -= dt; s.w = Math.min(1, s.w + dt / r.rise); say('물이 찼다', Math.ceil(s.on), 1); if (s.on <= 0) { s.on = 0; s.cd = r.every; this.emit('ebb'); } }
      else { s.w = Math.max(0, s.w - dt / r.rise); s.cd -= dt; if (s.cd <= r.warn) { if (!s.k) { s.k = 1; this.emit('floodWarn'); } say('물이 차오른다', Math.max(1, Math.ceil(s.cd)), 1); } if (s.cd <= 0) this.flood(r.dur); }
      if (s.w > 0.5) for (const e of this.foes) if (e.burn > 0 && this.wet(e)) e.burn = 0;
    },
    flood(t) { const s = this.rs; s.on = t; s.k = 0; s.cd = 0; this.log.rule++; this.emit('flood'); },
    drain(q) {
      const r = this.rule, s = this.rs; if (q.cd > 0) { q.wob = 0.2; return; } q.wob = 0.35; q.cd = r.drain; s.on = 0; s.k = 0; s.cd = r.every; this.log.rule++; this.emit('drain', { x: q.x, y: -40 });
      const b = this.boss; if (b && b.hide && !b.dead) { b.hide = 0; b.mark = null; b.atk = null; b.ch = false; b.st = 'chase'; b.stagger = D.BOSS_MOVES.sink.stun; this.haz = this.haz.filter((h) => h.tk !== 'geyser'); this.emit('break', { x: b.x, y: b.y - b.h }); }
    },
    // 배: 한쪽으로 기울면 땅을 디딘 것은 모두 그쪽으로 밀린다
    stepHeel(dt, say) {
      const r = this.rule, s = this.rs, p = this.pl; if (s.a === undefined) { s.a = 0; s.cd = r.every; s.on = 0; s.d = 0; } const to = s.on > 0 ? s.d : s.cd <= r.warn ? s.d * 0.25 : 0; s.a += (to - s.a) * Math.min(1, dt * 3.2);
      if (s.on > 0) {
        s.on -= dt; say(`배가 기운다 ${s.d > 0 ? '→' : '←'}`, Math.ceil(s.on), 1); if (p.ground && !(p.dodgeT > 0) && !p.dash) p.x = clamp(p.x + s.d * r.push * Math.abs(s.a) * dt, this.gate ? this.arena + 10 : 14, this.len - 14);
        for (const e of this.foes) if (!e.dead && e.ground && !(e.hang > 0) && !(e.charm > 0) && (e.aware || !e.boss)) { e.x += s.d * (e.boss ? 40 : r.foe) * Math.abs(s.a) * dt; if (!e.boss && e.slid !== s.n && (e.x < (this.gate ? this.arena + 24 : 22) || e.x > this.len - 28)) { e.slid = s.n; e.stagger = Math.max(e.stagger, 0.8); e.atk = null; if (e.st === 'wind') e.st = 'chase'; this.emit('wobble', { x: e.x, y: -40 }); } }
        if (s.on <= 0) { s.on = 0; s.cd = r.every; }
      } else { s.cd -= dt; if (s.cd <= r.warn) { if (!s.k) { s.k = 1; s.d = this.R() < 0.5 ? 1 : -1; this.emit('heelWarn', { d: s.d }); } say(`배가 삐걱댄다 ${s.d > 0 ? '→' : '←'}`, 0, 1); } if (s.cd <= 0) this.heel(s.d, r.dur); }
    },
    heel(d, t) { const s = this.rs; s.d = d; s.on = t; s.k = 0; s.cd = 0; s.n = (s.n || 0) + 1; this.log.rule++; this.emit('heel', { d }); },
    // 매달린 자: 천장을 기어 따라오다가 그림자를 드리우고 떨어진다
    stepHang(e, dt) {
      const H = D.HANG, p = this.pl, dx = p.x - e.x; e.walkT += Math.abs(e.vx) * dt; if (e.flash > 0) e.flash -= dt;
      if (e.hang < 3 && (e.hp < e.max || e.stagger > 0)) { e.hang = 3; e.free = 1; }
      if (e.hang === 1) { e.y = H.y; e.vy = 0; e.vx = 0; if (this.room.hot || Math.abs(dx) < H.see || e.aware) { e.aware = true; e.hangT = (e.hangT || 0) + dt; e.dir = sign(dx); if (Math.abs(dx) > 14) { e.vx = sign(dx) * H.v; e.x += e.vx * dt; } else e.hangT += dt * 3; if ((Math.abs(dx) < 18 && e.hangT > 1) || e.hangT > H.wait) { e.hang = 2; e.t = H.warn; this.emit('hangWarn', { x: e.x, y: e.y, id: e.id }); } } return; }
      if (e.hang === 2) { e.t -= dt; e.vx = 0; if (e.t > H.warn * 0.55) e.x += clamp(dx, -60 * dt, 60 * dt); if (e.t <= 0) e.hang = 3; return; }
      e.y += H.fall * dt; if (!e.did && !e.free && Math.abs(p.x - e.x) < H.r && Math.abs(p.y - 30 - (e.y - 20)) < 46) { e.did = true; this.hurt(this.bite(e), e.x, e.type); if (this.over) return; }
      if (e.y >= 0) { e.y = 0; e.vy = 0; e.hang = 0; e.ground = true; e.plat = null; e.aware = true; e.did = false; e.st = 'rec'; e.t = e.free ? 1.2 : 0.8; e.hitT = 0; e.atkCd = 0.9; this.emit('slam', { x: e.x, y: 0, r: 46, foe: 1 }); }
    },
    tags(k, e, l) { for (const [x, t] of l) if (x > this.arena + 6 && x < this.len - 8) this.haz.push({ k: 'tag', tk: k.tk, x, t, t0: t, r: k.r, dmg: this.bite(e) * k.dmg, by: e, n: 0 }); },
  });
  D.BOSS_MOVES.sink.tk = D.BOSS_MOVES.burst.tk = 'geyser'; D.BOSS_MOVES.broadside.tk = 'shell'; D.BOSS_MOVES.star.tk = D.BOSS_MOVES.flare.tk = 'flare';

  // ───── 끼워 넣기
  const place0 = P0.placeRule; P0.placeRule = function () {
    place0.call(this); if (this.mate) this.bench = { r: 1, w: 0, cds: [0, 0, 0], dead: false }; if (this.third) this.third.b = { r: 1, w: 0, cds: [0, 0, 0], dead: false };
    if (this.rule.id === 'flood') { for (const q of this.spread(4, (a) => a.need)) this.into(q, () => this.props.push({ id: this.pid++, k: 'valve', x: this.freeX(120, this.len - 120), y: 0, w: 40, h: 70, used: 0, cd: 0 })); if (!this.mini) this.into(this.rooms.find((q) => q.kind === 'boss'), () => { for (const x of [330, 760]) this.props.push({ id: this.pid++, k: 'valve', x, y: 0, w: 40, h: 70, used: 0, cd: 0 }); }); }
  };
  const rule0 = P0.stepRule; P0.stepRule = function (dt) {
    const id = this.rule.id; if (id !== 'flood' && id !== 'heel') { rule0.call(this, dt); return; } let ui = null; const say = (text, n, warn) => { ui = { text, n, warn }; }; if (id === 'flood') this.stepFlood(dt, say); else this.stepHeel(dt, say); this.ruleUi = ui;
  };
  const prop0 = P0.hitProp; P0.hitProp = function (q, d) { if (q.k === 'valve') this.drain(q); else prop0.call(this, q, d); };
  const slow0 = P0.slowK; P0.slowK = function () { const p = this.pl; return slow0.call(this) * (p.held > 0 ? 0.12 : p.ground && this.wet(p) ? this.rule.slow : 1); };
  const step0 = P0.step; P0.step = function (inp) {
    if (inp.tag && !this.over && !this.evt && this.mate && !this.dojo) this.tag(); step0.call(this, inp); if (this.over || this.evt || this.stop > 0) return; const p = this.pl; if (this.tagCd > 0) this.tagCd -= E.STEP; if (p.held > 0) { p.held -= E.STEP; if (!p.ground || p.dodgeT > 0) p.held = 0; }
    for (const b of [this.bench, this.third && this.third.b]) if (b && !b.dead) { if (b.r < D.TAG.max) b.r += D.TAG.regen * E.STEP; for (let i = 0; i < 3; i++) if (b.cds[i] > 0) b.cds[i] -= E.STEP; }
  };
  const save0 = P0.palSave; P0.palSave = function () { if (save0.call(this)) return true; if (this.mate && !this.bench.dead && !this.over) { this.tag(true); return true; } return false; };
  const hurt0 = P0.hurt; P0.hurt = function (dmg, x, src, o) { const p = this.pl; if (src === 'drowned' && p.y < -20) return false; if (!(dmg >= 0)) dmg = 0; const h = p.hp, c = this.cp, r = hurt0.call(this, dmg, x, src, o); if (src === 'drowned' && !this.over && this.cp === c && p.hp < h - 0.5 && p.ground) { p.held = 0.8; this.emit('snare', { x: p.x, y: p.y }); } return r; };
  const aim0 = P0.canAim; P0.canAim = function (e) { return !e.hide && aim0.call(this, e); };
  const hit0 = P0.hitFoe; P0.hitFoe = function (e, d, o) { if (e.hide) return; if (!(d >= 0)) d = 0; return hit0.call(this, e, d, o); };
  const raw0 = P0.rawHit; P0.rawHit = function (e, d) { if (!e.hide) raw0.call(this, e, d); };
  const apart0 = P0.apart; P0.apart = function (e, dt) { if (!e.hide) apart0.call(this, e, dt); };
  const foe0 = P0.stepFoe; P0.stepFoe = function (e, dt) {
    if (e.type === 'hanger' && !e.dead) { if (e.hang === undefined) { e.hang = e.aware || this.dojo ? 0 : 1; if (e.hang) { e.plat = null; e.ground = false; e.st = 'idle'; } } if (e.hang > 0 && !(e.hold > 0)) { this.stepHang(e, dt); return; } if (e.hang > 0) { e.hold -= dt; return; } }
    if (e.type === 'drowned' && !e.dead && this.wet(e)) { const s = e.spd; e.spd = s * 2.1; foe0.call(this, e, dt); e.spd = s; return; }
    foe0.call(this, e, dt);
  };
  const spawn0 = P0.spawn; P0.spawn = function (type, x, y, o) { const e = spawn0.call(this, type, x, y, o); if (type === 'skipper' && o && o.boss) { const n = spawn0.call(this, 'navigator', x + 120, y, o); e.pair = n; n.pair = e; } return e; };
  const boss0 = P0.stepBoss; P0.stepBoss = function (e, dt) {
    const q = e.pair; if (q && !q.dead) { if (!e.aware && q.aware) { e.aware = true; e.st = 'chase'; e.atkCd = 2.4; } if (e.aware && e.st === 'chase' && (q.st === 'wind' || q.st === 'act')) { e.atkCd = Math.max(e.atkCd, 0.45); for (const s of e.sig || []) s.cd = Math.max(s.cd, 0.45); } } boss0.call(this, e, dt);
  };
  const down0 = P0.bossDown; P0.bossDown = function (e) {
    const q = e.pair; if (!q || q.dead) { down0.call(this, e); return; }
    q.pair = null; e.pair = null; this.boss = q; q.mad = 1; q.spd *= 1.25; q.phase = 2; q.atk = null; q.ch = false; q.tp = null; q.st = 'rage'; q.t = 1.3; q.stagger = 0; this.haz = []; this.stop = 0.2; this.slow = 0.6; for (const s of this.shots) if (!s.own) s.life = 0; this.pl.inv = Math.max(this.pl.inv, 1.2); this.heal(this.st.hp * 0.12); this.emit('rage', { x: q.x, y: q.y - q.h }); this.emit('pairDown', { name: e.b.name, left: q.b.name, id: q.type });
  };
  const wind0 = P0.ownWind; P0.ownWind = function (e, m) { wind0.call(this, e, m); };
  const act0 = P0.ownAct; P0.ownAct = function (e, m, dx) {
    const k = D.BOSS_MOVES[m]; if (m === 'anchor') { this.haz.push({ k: 'cleave', tk: 'anchor', x0: e.x + e.dir * 30, x: e.x + e.dir * 30, d: e.dir, far: Math.min(k.far, Math.max(200, Math.abs(dx) + 90)), t: 0, dur: k.out * 2 + 0.15, dmg: this.bite(e) * k.dmg, by: e }); e.t = k.out * 2 + 0.2; }
    else if (m === 'flare') { const l = [], n = k.n + (e.phase === 2 ? 1 : 0), x = this.pl.x; for (let i = 0; i < n; i++) l.push([x + (i ? (i % 2 ? 1 : -1) * k.gap : 0), k.warn + i * 0.16]); this.tags(k, e, l); e.t = 0.35; } else act0.call(this, e, m, dx);
  };
  const actS0 = P0.actSig; P0.actSig = function (e) {
    const m = e.atk, k = D.BOSS_MOVES[m], p = this.pl; actS0.call(this, e);
    if (m === 'sink') { e.hide = 1; e.n = 0; e.mark = null; e.t = k.first; this.emit('plunge', { x: e.x, y: 0 }); if (this.rule.id === 'flood' && !(this.rs.on > 0)) this.flood(6); }
    else if (m === 'burst') { const l = [], s = this.R() < 0.5 ? 1 : -1; for (let i = 0; i < k.n; i++) l.push([p.x + s * (i - 2) * k.gap, k.warn + i * k.step]); this.tags(k, e, l); if (this.rule.id === 'flood') this.flood(7); this.sigDone(e, k.rec); }
    else if (m === 'turn') { if (this.rule.id === 'heel') this.heel(sign(e.x - p.x), k.dur); this.sigDone(e, k.rec); }
    else if (m === 'broadside') { const s = this.R() < 0.5 ? 1 : -1, w = (this.len - this.arena) / k.n, l = []; for (let i = 0; i < k.n; i++) l.push([s > 0 ? this.arena + w * (i + 0.5) : this.len - w * (i + 0.5), k.warn + i * k.step]); this.tags(k, e, l); this.sigDone(e, k.rec + 0.6); }
    else if (m === 'star') { e.t = 0; e.n = 0; }
    else if (m === 'fog') { this.blind = k.dark; this.emit('lightsOff'); this.sigDone(e, k.rec); }
  };
  const doS0 = P0.doSig; P0.doSig = function (e, dt) {
    const m = e.atk, k = D.BOSS_MOVES[m], p = this.pl;
    if (m === 'sink') {
      e.vx = 0; e.t -= dt; if (!e.mark) { e.x = clamp(e.x + clamp(p.x - e.x, -k.v * dt, k.v * dt), this.arena + 30, this.len - 30); if (e.t <= 0) { e.mark = { x: e.x }; e.t = k.warn; this.tags(k, e, [[e.x, k.warn]]); this.emit('tele', { m, id: e.id, chain: 1 }); } }
      else if (e.t <= 0) { e.mark = null; e.n++; if (e.n < k.n + (e.phase === 2 ? 1 : 0)) e.t = k.next; else { e.hide = 0; e.vy = -420; e.ground = false; this.sigDone(e, k.rec); } } return;
    }
    if (m === 'star') { e.t -= dt; if (e.t <= 0) { if (e.n < k.n + (e.phase === 2 ? 1 : 0)) { e.n++; e.t = k.step; this.tags(k, e, [[p.x, k.warn]]); this.emit('spit', { x: e.x, y: e.y - 70 }); } else this.sigDone(e, k.rec); } return; }
    doS0.call(this, e, dt);
  };
  const fin0 = P0.finish; P0.finish = function (how) { if (this.over) return; fin0.call(this, how); const r = this.over, me = this.p; if (!r) return; r.lv = me.lv; r.downs = this.downs.slice(); for (const c of this.downs) if (c !== me.char) me.rest[c] = me.day + D.TAG.rest; };
  // ═════════ 2차: 고층 아파트, 대피소 학교 ═════════
  D.ENEMIES.carrier = { name: '짊어진 자', hp: 84, dmg: 17, spd: 46, range: 44, wind: 0.7, rec: 0.85, xp: 28, poise: 32, h: 76, w: 34 };
  D.ENEMIES.caller = { name: '부르는 자', hp: 44, dmg: 9, spd: 62, range: 36, wind: 0.6, rec: 0.7, xp: 28, poise: 8, h: 64, w: 22 };
  D.CALL = { every: 5.5, wind: 1, r: 380, rush: 3, heal: 0.12, away: 170 };
  D.ZONES.push(
    { id: 'flats', p2: 1, name: '고층 아파트', lv: 17, chunks: 9, boss: 'janitor', time: 135, hpK: 2, dmgK: 9, foes: { carrier: 3, hanger: 2, walker: 3, runner: 3, caller: 2 }, dens: 1.45, loot: { cloth: 5, food: 4, parts: 4, water: 3, meds: 3 }, theme: 'flats', rule: { id: 'pots', name: '떨어지는 화분', tip: '위층에서 물건이 떨어진다. 그림자 밑으로 적을 끌어들인다', every: 9, warn: 1.5, n: 3, r: 46, pl: 0.14, foe: 0.5, elite: 0.25, bossPct: 0.02 }, part: null, big: '승강기 도르래' },
    { id: 'school', p2: 1, name: '대피소 학교', lv: 21, chunks: 9, boss: 'lunch', time: 135, hpK: 2.1, dmgK: 9.6, foes: { caller: 3, carrier: 2, runner: 4, screamer: 1, bloater: 2, drowned: 0, riot: 2 }, dens: 1.55, loot: { food: 5, meds: 4, parts: 4, chem: 3, ammo: 4 }, theme: 'school', rule: { id: 'guard', name: '숨은 교실', tip: '문 뒤에 사람이 있다. 감염자가 문을 부수기 전에 막는다', n: 3, hp: 4, heal: 0.12 }, part: null, big: '철골과 일손' });
  Object.assign(D.PALETTE, { flats: { c: ['box', 'locker', 'trash', 'box'], p: ['balcony', 'scaffold', 'balcony', 'crate'] }, school: { c: ['locker', 'locker', 'box', 'medkit'], p: ['desk', 'crate', 'balcony', 'desk'] } });
  Object.assign(D.ROOMS, {
    flats: { start: [['1층 현관', 'flats']], main: [['복도식 복도', 'flats', 'cloth,scrap'], ['우편함 앞', 'flats', 'scrap,food'], ['경비실', 'office', 'ammo,parts', 'monitors'], ['무너진 층', 'flats', 'scrap,parts']], up: [['1204호', 'home', 'food,cloth', 'hanger'], ['윗집', 'home', 'cloth,water', 'guitar'], ['베란다 길', 'flats', 'water,food'], ['1402호', 'home', 'meds,food', 'cans']], down: [['지하 주차장', 'depot', 'parts,scrap', 'wheels']], exit: [['승강기 앞', 'flats']], secret: [['벽 속 신혼집', 'home']], boss: [['꼭대기 층 복도', 'flats']] },
    school: { start: [['교문', 'school', '', 0, '북부초등학교']], main: [['1층 복도', 'school', 'cloth,food'], ['과학실', 'office', 'chem,meds', 'skeleton'], ['급식 줄', 'school', 'food,water'], ['체육관', 'school', 'cloth,meds']], up: [['교무실', 'office', 'ammo,parts', 'monitors'], ['방송실', 'office', 'parts,ammo', 'onair'], ['옥상 텃밭', 'roof', 'food,water', 'jars']], down: [['체육 창고', 'depot', 'scrap,cloth', 'drums'], ['보일러실', 'boiler', 'chem,scrap', 'furnace'], ['식자재 창고', 'depot', 'food,water', 'meat']], exit: [['후문', 'school']], secret: [['아이들의 비밀 기지', 'home']], boss: [['급식실', 'school']] },
  });
  D.SHAPES.veranda = { zone: 'flats', p: [[20, -78, 130, 0], [180, -150, 130, 0], [340, -78, 120, 0]], c: [[245, -150, 'locker'], [85, -78, 'a'], [400, 0, 'a']] };
  D.SHAPES.desks = { zone: 'school', p: [[30, -48, 120, 0], [190, -48, 120, 0], [350, -48, 110, 0], [190, -140, 130, 2]], c: [[255, -140, 'locker'], [90, -48, 'a'], [405, 0, 'a']] };
  D.WAYTX.flats = '층을 하나씩 올라간다. 위에서 살림이 떨어진다'; D.WAYTX.school = '백서른한 명이 숨은 곳. 교실 문을 지킨다';
  D.BOUNTY.flats = '층간소음'; D.BOUNTY.school = '전학생'; D.ORDER_FEE.push(10, 12);
  D.GRUBZ.flats = { rice: 4, kimchi: 4, egg: 3, ramen: 3 }; D.GRUBZ.school = { milk: 5, rice: 3, ham: 2, choco: 3 };
  D.HABIT.flats = { name: '택배 초인종', label: '초인종 누르기', on: '택배다. 모두 문 앞에 섰다', say: ['…택배요', '…경비실에', '…누구세요'] }; D.HABIT.school = { name: '점심 종', label: '종 치기', on: '점심시간이다. 모두 줄을 섰다', say: ['…줄 서', '…몇 반', '…우유'] };
  D.NOTES.flats = ['“관리사무소입니다. 문을 열지 마십시오. 저도 열지 않겠습니다.”', '“윗집이 쿵쿵거려서 고맙다. 아직 살아 있다는 뜻이니까.”', '“14층에서 노래가 들린 날, 13층부터 조용해졌다.”']; D.NOTES.school = ['“3학년 2반 전원 출석. 선생님이 매일 센다.”', '“급식은 하루 한 번. 아이들 먼저, 어른은 물.”', '“밖에서 엄마 목소리가 나도 열지 말 것. 엄마는 암호를 안다.”'];
  D.BOSSES.janitor = { name: '관리소장', title: '관리사무소에서 알립니다', hp: 116000, dmg: 94, rest: 1, spd: 84, xp: 700, h: 104, w: 50, moves: ['swipe', 'slam', 'mop', 'leap'], look: 'janitor', sig: ['notice', 'keys'], style: '방송으로 피할 쪽을 알려 준다. 반대쪽이 무너진다' };
  D.BOSSES.lunch = { name: '급식 당번', title: '남기면 안 돼요', hp: 150000, dmg: 110, rest: 0.95, spd: 88, xp: 820, h: 112, w: 60, roam: 'trail', moves: ['swipe', 'slam', 'charge', 'volley'], look: 'lunch', sig: ['pour', 'serve'], style: '지나간 자리에 불이 남는다. 종을 치면 먹이가 될 감염자부터 잡는다' };
  Object.assign(D.BOSS_MOVES, {
    notice: { name: '안내 방송', say: '이쪽 라인, 철거합니다.', wind: 0.7, rec: 1.3, cd: 12, dmg: 0.75, warn: 1.25, step: 1.15, lanes: 6 },
    keys: { name: '열쇠 꾸러미', say: '몇 호였더라.', wind: 0.6, rec: 1, cd: 11, dmg: 0.55, n: 5, warn: 0.85, step: 0.2, r: 38, tk: 'key' },
    mop: { own: 1, name: '물걸레', say: '바닥 미끄럽습니다.', wind: 0.65, rec: 0.9, v: 400, dmg: 0.55, min: 60 },
    pour: { name: '국 엎지르기', say: '뜨거워요, 비켜요.', wind: 0.8, rec: 1.3, cd: 11, dmg: 0.65, n: 4, gap: 98, warn: 0.75, step: 0.22, r: 40, tk: 'soup', burn: 2.6 },
    serve: { name: '배식 종', say: '줄 서세요.', wind: 0.8, rec: 0.8, cd: 17, dmg: 0, n: 3, t: 8, heal: 0.03 },
  });
  Object.assign(D.LORE, { carrier: '등에 업은 사람을 끝까지 내려놓지 않았다. 쓰러지면 업힌 쪽이 뛰어내린다.', caller: '아는 사람 목소리로 부른다. 듣고 달려오는 것은 감염자다. 먼저 끊어야 한다.', janitor: D.BOSSES.janitor.style, lunch: D.BOSSES.lunch.style });
  D.BHAB.janitor = ['민원 전화', '“네, 관리사무소입니다.”']; D.BHAB.lunch = ['빈 식판', '“더 줄까?”'];
  Object.assign(D.STORY.hajun, { flats: '1204호 문 앞에 내가 두고 간 상자가 그대로 있었다. ‘문 앞에 두고 가세요.’ 안쪽에서 누가 세 번 두드렸다. 이번에는 직접 건넸다.', school: '젖은 상자의 받는 사람은 3학년 2반이었다. 안에는 색연필 서른 자루. 아이들이 내 얼굴을 그려 줬다. 모자가 좀 컸다.' });
  Object.assign(D.STORY.soyul, { flats: '14층 신고는 내가 받은 마지막 전화였다. 그날은 7분이 모자랐다. 오늘은 계단으로 6분. 문을 연 사람이 말했다. “늦지 않았어요.”', school: '보건실에 환자 스물셋. 약은 반이 모자랐다. 밤을 새우고 나니 스물셋 그대로였다. 숫자가 맞는 밤은 처음이었다.' });
  Object.assign(D.STORY.taesik, { flats: '이 동은 내가 철근을 넣었다. 그래서 어느 벽이 버티는지 안다. 버틴 벽 뒤에 여덟 식구가 있었다.', school: '일손 서른이 줄을 섰다. 망치를 쥐어 본 사람은 둘. 못 하나 박는 법부터 가르쳤다. 다리는 그렇게 놓는 거다.' });
  D.RECORD.flats = '“기록 셋. 노래는 사람을 잠재우려고 만든 신호였다. 잠 못 드는 도시를 위해서. 강 건너 연구동에서. 재현.”'; D.RECORD.school = '“기록 넷. 신호를 끄는 열쇠는 다리 한가운데 중계소에 있다. 나는 그리로 간다. 첫 번째 환자도 거기 있다. 재현.”';
  // 북쪽 상인: 날마다 물건 셋. 산 것은 그날 다시 나오지 않는다
  D.SHOP = [
    { id: 'gear', name: '걸작 장비 하나', cost: { scrap: 24, parts: 12 } }, { id: 'reroll', name: '다시 뽑기 3번', cost: { food: 4, water: 4 } }, { id: 'ammo', name: '탄약 24발', cost: { scrap: 10, chem: 2 } },
    { id: 'aid', name: '붕대 4개', cost: { food: 3, cloth: 2 } }, { id: 'fire', name: '화염병 4개', cost: { water: 4, scrap: 4 } }, { id: 'legend', name: '전설 장비 하나', cost: { scrap: 60, parts: 40 } }, { id: 'tp', name: '성장 점수 1점', cost: { parts: 26, meds: 8 } },
  ];
  E.shopOf = function (p) { if (p.bridge < 4) return []; if (!p.shop || p.shop.d !== p.day) p.shop = { d: p.day, got: {} }; const R = E.rng(p.day * 7717 + 3), l = D.SHOP.slice(), o = []; if (p.day % 4) l.splice(5, 2); while (o.length < 3) o.push(l.splice((R() * l.length) | 0, 1)[0]); return o; };
  E.shopBuy = function (p, id, R) {
    const q = E.shopOf(p).find((x) => x.id === id); if (!q || p.shop.got[id] || !E.canPay(p, q.cost)) return null; E.pay(p, q.cost); p.shop.got[id] = 1; const out = { g: null };
    if (id === 'gear' || id === 'legend') { out.g = E.makeGear(p, R || Math.random, E.rollSlot(R || Math.random), null, id === 'gear' ? 3 : 4, E.lootLv(p) + 1); p.gear.push(out.g); E.dexGear(p, out.g); } else if (id === 'reroll') p.rerolls += 3; else if (id === 'ammo') p.mats.ammo += 24; else if (id === 'aid') p.items.bandage += 4; else if (id === 'fire') p.items.molotov += 4; else p.tp += 1; return out;
  };

  // ───── 순서: 선착장과 아파트는 어느 쪽부터 가도 된다. 두 번째로 가는 곳이 더 세다
  const new1 = E.newProfile; E.newProfile = function (c) { const p = new1(c); p.second = ''; p.shop = null; return p; };
  E.isSecond = (p, id) => { const o = id === 'pier' ? 'flats' : id === 'flats' ? 'pier' : ''; return !!o && (p.second === id || (!p.second && p.zones[o].boss && !p.zones[id].boss)); };
  const zone1 = E.zone; E.zone = function (p, i) { const z = zone1(p, i); if (!z.p2 || !E.isSecond(p, z.id)) return z; z.lv += 2; z.hpK *= 1.06; z.dmgK *= 1.05; z.bhp *= 1.12; z.bdmg *= 1.05; return z; };
  const open1 = E.zoneOpen; E.zoneOpen = function (p, i) { const id = D.ZONES[i].id; if (id === 'flats') return !!p.ended && p.zones.tunnel.boss; if (id === 'school') return !!p.ended && p.zones.pier.boss && p.zones.flats.boss; return open1(p, i); };
  const down1 = P0.bossDown; P0.bossDown = function (e) { const id = this.z.id, p = this.p; if (!this.deep && !(e.pair && !e.pair.dead) && !p.zones[id].boss && E.isSecond(p, id)) p.second = id; down1.call(this, e); };
  const calc1 = P0.calc; P0.calc = function () { const s = calc1.call(this); if (this.p.bridge > 2) s.bag += 6; return s; };

  // ───── 아파트의 방은 위로 쌓인다: 네 층, 계단 둘
  const lay0 = P0.layout; P0.layout = function () {
    if (this.z.id !== 'flats' || this.mini) { lay0.call(this); return; }
    const R = this.R, rooms = [], links = [], add = (c, r, kind) => { const q = { id: rooms.length, c, r, kind, visited: false, cleared: false, hot: false, t: 0, from: null, waves: 0 }; rooms.push(q); return q; }, link = (a, b, hid) => links.push({ a: a.id, b: b.id, hid: !!hid }), f = R() < 0.5;
    const s = add(0, 0, 'start'), a = add(1, 0, 'fight'), b = add(1, -1, 'ambush'), c = add(0, -1, f ? 'store' : 'fight'), d = add(2, -1, f ? 'fight' : 'store'), e = add(0, -2, f ? 'elite' : 'fight'), g = add(1, -2, 'fight'), h = add(2, -2, f ? 'store' : 'elite'), x = add(1, -3, 'exit'), k = add(2, -3, 'boss'), w = add(0, -3, 'secret');
    link(s, a); link(a, b); link(b, c); link(b, d); link(c, e); link(d, h); link(e, g); link(g, h); link(g, x); link(x, k); link(e, w, true); if (R() < 0.7) { const q = add(2, 0, 'store'); link(a, q); }
    const N = D.ROOMS.flats, used = {}; for (const q of rooms) { const key = N[q.kind] ? q.kind : q.r < -1 ? 'up' : q.r === 0 && q.kind === 'store' ? 'down' : 'main', l = N[key]; if (used[key] === undefined) used[key] = (R() * l.length) | 0; const v = l[used[key]++ % l.length]; q.name = v[0]; q.look = v[1]; q.goods = v[2] ? v[2].split(',') : null; q.art = v[3] || 0; q.sign = v[4] ? v[4].split('|') : null; if (q.kind === 'secret') { const ks = Object.keys(D.SECRETS); q.sec = ks[(R() * ks.length) | 0]; q.art = D.SECRETS[q.sec].art; } }
    this.rooms = rooms; this.links = links;
  };

  // ───── 규칙
  const place1 = P0.placeRule; P0.placeRule = function () { place1.call(this); if (this.rule.id === 'guard') for (const q of this.spread(this.rule.n, (a) => a.kind === 'fight' || a.kind === 'elite')) this.into(q, () => this.props.push({ id: this.pid++, k: 'class', x: this.freeX(150, this.len - 150), y: 0, w: 64, h: 104, used: 0, hp: this.rule.hp, max: this.rule.hp, st: 0 })); };
  const rule1 = P0.stepRule; P0.stepRule = function (dt) {
    const r = this.rule, s = this.rs; if (r.id !== 'pots' && r.id !== 'guard') { rule1.call(this, dt); return; } this.ruleUi = null;
    if (r.id === 'pots') {
      if (s.cd === undefined) s.cd = r.every; s.cd -= dt; if (s.cd > 0) return; s.cd = r.every * (0.85 + this.R() * 0.3); const l = [this.pl.x], near = this.foes.filter((e) => !e.dead && e.aware && !(e.hang > 0)); if (near.length) l.push(near[(this.R() * near.length) | 0].x); while (l.length < r.n) l.push(this.pl.x + (this.R() - 0.5) * 420);
      l.forEach((x, i) => this.haz.push({ k: 'pot', v: (this.R() * 3) | 0, x: clamp(x, this.gate ? this.arena + 20 : 20, this.len - 20), t: r.warn + i * 0.22, t0: r.warn + i * 0.22, r: r.r })); this.log.rule++; this.emit('potWarn');
    } else {
      const q = this.props.find((a) => a.k === 'class'); if (!q) return; if (q.wob > 0) q.wob -= dt; if (q.st === 0 && this.room.hot) { q.st = 1; q.wv = 3; q.wt = 0.5; this.emit('classOn', { x: q.x, y: -60 }); }
      if (q.st === 1 && q.wv > 0 && this.room.hot) { q.wt -= dt; if (q.wt <= 0 || this.left() < 2) { q.wv--; q.wt = 4; const s = this.pl.x > q.x ? 1 : -1; for (let i = 0; i < 2; i++) { const e = this.spawn(this.R() < 0.6 ? 'runner' : 'walker', clamp(q.x - s * (260 + i * 46), 30, this.len - 34), 0, { aware: true }); e.rm = 1; e.toDoor = 1; e.rush = this.t + 6; } } }
      if (q.st === 1) { this.ruleUi = { text: `교실 문 ${q.hp}/${q.max}`, n: 0, warn: q.hp <= q.max * 0.4 ? 1 : 0 }; if (!this.room.hot) { q.st = 2; this.log.rule++; this.log.saved = (this.log.saved || 0) + 1; this.heal(this.st.hp * r.heal, true); this.dropMat(q.x, -40, 'food', 2, true); this.dropMat(q.x, -40, 'meds', 2, true); this.dropGear(q.x, -50, 1, 1); this.emit('classSafe', { x: q.x, y: -60 }); } }
    }
  };
  const prop1 = P0.hitProp; P0.hitProp = function (q, d) { if (q.k !== 'class') prop1.call(this, q, d); };
  const hazN = P0.haz2; P0.haz2 = function (h, dt, sdt) {
    if (h.k !== 'pot') return hazN.call(this, h, dt, sdt); h.t -= sdt; if (h.t > 0) return 1; h.end = 1; const r = this.rule, p = this.pl; this.emit('potFall', { x: h.x, y: 0, v: h.v });
    if (Math.abs(p.x - h.x) < h.r && !(p.y < -150)) this.hurt(this.st.hp * r.pl, h.x, 'cart', { min: 1 }); for (const e of this.foes) if (!e.dead && !(e.charm > 0) && !(e.hang > 0) && Math.abs(e.x - h.x) < h.r + e.w * 0.3) { this.rawHit(e, e.max * (e.boss ? r.bossPct : e.elite ? r.elite : r.foe)); if (!e.dead) { e.stagger = Math.max(e.stagger, e.boss ? 0.5 : 1.1); e.aware = true; if (!e.boss) e.st = 'chase'; } } return 1;
  };
  const foe1 = P0.stepFoe; P0.stepFoe = function (e, dt) {
    // 교실 문을 두드리는 감염자: 절반은 문으로 간다. 가까이 있는 사람을 먼저 문다
    if (this.rule.id === 'guard' && !e.dead && !e.boss && !(e.charm > 0) && !(e.hang > 0) && (e.toDoor || e.id % 3) && e.type !== 'caller') { const q = this.props.find((a) => a.k === 'class' && a.st === 1); if (q && e.aware && Math.abs(e.x - this.pl.x) > 80 && !this.decoy) { this.decoy = { x: q.x, y: 0, t: 9 }; foe1.call(this, e, dt); this.decoy = null; if (e.hitT > 0 && !e.gnaw && Math.abs(e.x - q.x) < 62) { e.gnaw = 1; q.hp--; q.wob = 0.25; this.emit('classHit', { x: q.x, y: -60, n: q.hp }); if (q.hp <= 0) { q.st = 3; q.used = 1; this.emit('classLost', { x: q.x, y: -60 }); this.spawn('runner', q.x, 0, { aware: true }).rm = 1; this.spawn('runner', q.x + 20, 0, { aware: true }).rm = 1; } } if (!(e.hitT > 0)) e.gnaw = 0; return; } }
    if (e.type === 'caller' && !e.dead && e.aware && !(e.stagger > 0) && !(e.charm > 0) && !(e.hold > 0) && e.ground) {
      const C = D.CALL, dx = this.pl.x - e.x; e.call = (e.call === undefined ? 2 : e.call) - dt; if (e.calling > 0) { e.calling -= dt; e.vx = 0; e.dir = sign(dx); if (e.flash > 0) e.flash -= dt; if (e.poise > 0) e.poise = Math.max(0, e.poise - 14 * dt); if (e.calling <= 0) { e.call = C.every; this.emit('called', { x: e.x, y: e.y - e.h }); this.noise(e.x, C.r); for (const f of this.foes) if (f !== e && !f.dead && !f.boss && !(f.hang > 0) && Math.abs(f.x - e.x) < C.r) { f.rush = this.t + C.rush; f.hp = Math.min(f.max, f.hp + f.max * C.heal); f.aware = true; if (f.st === 'idle' || f.st === 'lurk') f.st = 'chase'; } } return; }
      if (e.call <= 0 && e.st === 'chase' && this.onView(e.x) && this.foes.some((f) => f !== e && !f.dead && !f.boss)) { e.calling = C.wind; this.emit('callWind', { x: e.x, y: e.y - e.h, id: e.id }); return; } if (Math.abs(dx) < C.away && e.st === 'chase' && this.foes.some((f) => f !== e && !f.dead && !f.boss)) { const wall = dx > 0 ? e.x < 60 : e.x > this.len - 70; if (!wall) { foe1.call(this, e, dt); if (e.st === 'chase') { e.vx = -sign(dx) * e.spd * 1.2; } return; } }
    } else if (e.type === 'caller' && e.stagger > 0 && e.calling > 0) { e.calling = 0; e.call = D.CALL.every; }
    foe1.call(this, e, dt);
  };
  const kill1 = P0.kill; P0.kill = function (e, o) { const was = e.dead; kill1.call(this, e, o); if (e.type === 'carrier' && e.dead && !was && !e.solo) { const n = this.spawn('runner', e.x - e.dir * 6, Math.min(0, e.y) - 46, { aware: true }); n.vy = -330; n.vx = -e.dir * 130; n.ground = false; n.rm = e.rm; n.inv0 = 1; n.atkCd = 0.7; this.emit('dropOff', { x: e.x, y: e.y - 60 }); } if (e.meal && e.dead && !was) e.meal = null; };

  // ───── 우두머리
  const roam1 = P0.roam; P0.roam = function (e, dx, dt) { if (e.b.roam === 'trail' && this.gate) { if (e.fx === undefined) e.fx = e.x; if (Math.abs(e.x - e.fx) > 62 && e.ground) { e.fx = e.x; this.clouds.push({ x: e.x, y: 0, r: 26, t: e.phase === 2 ? 3.6 : 2.6, dmg: this.bite(e) * 0.22, own: 0, fire: 1, color: '#ff8a3c', tick: 0.6, src: e.type }); } return 0; } return roam1.call(this, e, dx, dt); };
  const act2 = P0.ownAct; P0.ownAct = function (e, m, dx) { const k = D.BOSS_MOVES[m]; if (m === 'mop') { const n = e.phase === 2 ? 2 : 1; for (let j = 0; j < n; j++) this.haz.push({ k: 'scan', tk: 'mop', x: e.x + e.dir * 24, d: e.dir, v: k.v, lo: true, wait: j * 0.6, dmg: this.bite(e) * k.dmg, by: e }); e.t = 0.2; } else act2.call(this, e, m, dx); };
  const actS1 = P0.actSig; P0.actSig = function (e) {
    const m = e.atk, k = D.BOSS_MOVES[m], p = this.pl; actS1.call(this, e);
    if (m === 'notice') { const n = k.lanes, w = (this.len - this.arena) / n, l0 = p.x < (this.len + this.arena) / 2, N = e.phase === 2 ? 2 : 1; for (let b = 0; b < N; b++) for (let i = 0; i < n; i++) if ((i < n / 2) === (b ? !l0 : l0)) this.haz.push({ k: 'beam', x: this.arena + w * (i + 0.5), w, wait: b * k.step, t: k.warn, t0: k.warn, dmg: this.bite(e) * k.dmg, by: e, n: b }); this.sigDone(e, k.rec + k.warn * 0.6); }
    else if (m === 'keys') { const l = []; for (let i = 0; i < k.n; i++) l.push([p.x + (i ? (i % 2 ? 1 : -1) * Math.ceil(i / 2) * 92 : 0), k.warn + i * k.step]); this.tags(k, e, l); this.sigDone(e, k.rec); }
    else if (m === 'pour') { const l = []; for (let i = 1; i <= k.n; i++) for (const s of [-1, 1]) { const x = e.x + s * i * k.gap; l.push([x, k.warn + i * k.step]); if (x > this.arena + 6 && x < this.len - 8) this.later.push({ t: k.warn + i * k.step + 0.02, f: () => { if (this.gate) this.clouds.push({ x, y: 0, r: 30, t: k.burn, dmg: this.bite(e) * 0.22, own: 0, fire: 1, color: '#ff8a3c', tick: 0.6, src: e.type }); } }); } this.tags(k, e, l); this.sigDone(e, k.rec); }
    else if (m === 'serve') { for (let i = 0; i < k.n; i++) { const n = this.spawn('walker', clamp(e.x + (i - 1) * 150, this.arena + 40, this.len - 40), 0, { aware: true }); n.meal = e; n.hp = n.max = Math.round(n.max * 0.6); } this.emit('serve', { x: e.x, y: e.y }); this.later.push({ t: k.t, f: () => { let c = 0; for (const f of this.foes) if (f.meal === e && !f.dead) { f.meal = null; this.kill(f, {}); c++; } if (c && !e.dead) { e.hp = Math.min(e.max, e.hp + e.max * k.heal * c); this.emit('fedBoss', { x: e.x, y: e.y - e.h, n: c }); } } }); this.sigDone(e, k.rec); }
  };

  // ═════════ 3차: 끊긴 다리, 진짜 엔딩, 재대결 ═════════
  D.ZONES.push({ id: 'span', p2: 1, name: '끊긴 다리', lv: 23, chunks: 9, boss: 'patient', time: 170, hpK: 2.2, dmgK: 10.6, foes: { carrier: 2, caller: 2, runner: 4, riot: 3, hanger: 2, bloater: 1 }, dens: 1.55, loot: { parts: 5, meds: 5, scrap: 4, ammo: 5, food: 3 }, theme: 'span', rule: { id: 'holes', name: '꺼지는 상판', tip: '금이 간 상판은 곧 꺼진다. 적을 그 위에 세워 두자', every: 8, warn: 1.7, open: 3.6, w: 128, pl: 0.15, foe: 1, elite: 0.4, bossPct: 0.02 }, part: null, big: '중계소 열쇠' });
  D.PALETTE.span = { c: ['car', 'box', 'locker', 'car'], p: ['car', 'crate', 'scaffold', 'scaffold'] };
  D.ROOMS.span = { start: [['남쪽 진입로', 'span']], main: [['멈춘 차들', 'span', 'scrap,parts'], ['검문소', 'office', 'ammo,meds', 'monitors'], ['무너진 난간', 'span', 'parts,scrap'], ['주탑 아래', 'span', 'ammo,parts']], up: [['주탑 계단', 'boiler', 'parts,scrap', 'cables']], down: [['점검 통로', 'depot', 'meds,food', 'drums']], exit: [['북쪽 불빛이 보이는 곳', 'span']], secret: [['재현의 마지막 야영지', 'home']], boss: [['다리 한가운데 중계소', 'span']] };
  D.SHAPES.wreck = { zone: 'span', p: [[30, -58, 110, 0], [190, -58, 110, 0], [340, -110, 120, 2]], c: [[395, -110, 'locker'], [85, -58, 'a'], [250, 0, 'a']] };
  D.WAYTX.span = '이어 놓은 다리의 한가운데. 세 사람이 함께 간다'; D.BOUNTY.span = '돌아오지 못한 검문병'; D.ORDER_FEE.push(12); D.GRUBZ.span = { mre: 5, coffee: 4, choco: 3 };
  D.HABIT.span = { name: '검문 확성기', label: '확성기 켜기', on: '검문이다. 모두 손을 들고 섰다', say: ['…신분증', '…건너가야 해', '…뒤로'] };
  D.NOTES.span = ['“마흔 명이 건넜고 문을 닫았다. 닫은 사람은 나다.”', '“노래가 다리 가운데서 난다. 처음부터 거기 있었다.”', '“재현이다. 여기까지 왔으면 켜지 말고 꺼 줘.”'];
  D.BOSSES.patient = { name: '첫 번째 환자', title: '아직 안 자요', hp: 400000, dmg: 165, rest: 1, spd: 92, xp: 1200, h: 118, w: 52, moves: ['swipe', 'leap', 'charge', 'slam', 'sob'], look: 'patient', sig: ['lullaby', 'recall'], style: '자장가가 새어 나온다. 낮은 고리는 뛰고, 높은 고리는 바닥에 선다' };
  Object.assign(D.BOSS_MOVES, {
    lullaby: { name: '자장가', say: '재워 줄게요.', wind: 0.9, rec: 1.4, cd: 12, dmg: 0.5, n: 4, step: 0.72, v: 320 },
    recall: { name: '남의 기억', say: '전부 기억나요.', wind: 0.8, rec: 1, cd: 13, dmg: 0.6, of: ['burst', 'broadside', 'notice', 'pour'] },
    sob: { own: 1, name: '흐느낌', say: '흑…', wind: 0.65, rec: 0.9, v: 410, dmg: 0.55, min: 60 },
  });
  D.LORE.patient = D.BOSSES.patient.style; D.BHAB.patient = ['취침 종', '“벌써 잘 시간이에요?”'];
  D.RELAY = { hajun: '“여기부터는 제가 받을게요. 배송 주소, 저기 맞죠?”', soyul: '“교대. 지금부터 제 환자예요.”', taesik: '“비키시오. 이런 건 순서대로 무너뜨리는 거요.”' };
  Object.assign(D.STORY.hajun, { span: '중계소 스위치에 이름표가 붙어 있었다. ‘끄는 사람에게.’ 내 평생 가장 짧은 배송이었다. 한 걸음, 딸깍.' }); Object.assign(D.STORY.soyul, { span: '그 아이는 잠들지 못한 첫 번째 사람이었다. 맥을 짚고 시간을 적었다. 노래가 멎자, 비로소 눈을 감았다.' }); Object.assign(D.STORY.taesik, { span: '중계소 기둥은 하나였다. 이번에는 폭약을 쓰지 않았다. 스위치 하나를 내리고, 다리는 그대로 두었다.' });
  D.RECORD.span = '“기록 다섯. 이걸 듣는다면 노래는 꺼졌겠지. 남쪽이 우리를 무서워한 만큼 우리도 남쪽을 무서워했다. 다리를 끊은 건 양쪽 다였다. 그러니 놓는 것도 양쪽이 하면 된다. 나는 북쪽 끝에서 불을 켜고 기다린다. 재현.”';
  D.ENDING2 = { hajun: '100일째 아침, 다리 한가운데에서 두 줄이 만났다. 지우가 먼저 뛰어나가 상자를 내밀었다. “생일 선물이에요. 다 같이 늦은 생일요.”', soyul: '100일째 아침, 백서른한 명이 걸어왔다. 윤서 씨의 아기가 처음으로 강 건너 아이의 손을 잡았다. 나는 숫자를 세다가 그만두었다. 셀 필요가 없었다.', taesik: '100일째 아침, 끊은 자리에 사람들이 섰다. 누가 물었다. “이 다리, 또 끊을 겁니까?” 나는 망치를 강에 던졌다.', all: '재현은 북쪽 끝에서 불을 세 번 켰다. 남쪽도 세 번 켰다. 멸망 100일째, 도시는 하나가 되었다.' };

  const new2 = E.newProfile; E.newProfile = function (c) { const p = new2(c); p.done2 = false; p.rep = {}; p.dday = 0; return p; };
  const open2 = E.zoneOpen; E.zoneOpen = function (p, i) { if (D.ZONES[i].id === 'span') return !!p.ended && p.bridge >= 5 && p.zones.school.boss; return open2(p, i); };
  E.thirdOf = (p) => { const m = E.mateOf(p); return m ? E.mateList(p).find((c) => c !== m && !E.mateRest(p, c)) || '' : ''; };
  const lay1 = P0.layout; P0.layout = function () {
    if (this.z.id !== 'span' || this.mini) { lay1.call(this); return; }
    const R = this.R, rooms = [], links = [], add = (c, r, kind) => { const q = { id: rooms.length, c, r, kind, visited: false, cleared: false, hot: false, t: 0, from: null, waves: 0 }; rooms.push(q); return q; }, link = (a, b, hid) => links.push({ a: a.id, b: b.id, hid: !!hid }), l = ['start', 'fight', 'ambush', 'elite', 'fight', 'exit', 'boss'].map((k, i) => add(i, 0, k)); for (let i = 1; i < l.length; i++) link(l[i - 1], l[i]);
    const u = add(2, -1, 'store'), d = add(4, 1, 'store'), w = add(3, -1, 'secret'); link(l[2], u); link(l[4], d); link(u, w, true);
    const N = D.ROOMS.span; let n = (R() * 4) | 0; for (const q of rooms) { const key = N[q.kind] ? q.kind : q.r < 0 ? 'up' : q.r > 0 ? 'down' : 'main', v = key === 'main' ? N.main[n++ % 4] : N[key][0]; q.name = v[0]; q.look = v[1]; q.goods = v[2] ? v[2].split(',') : null; q.art = v[3] || 0; q.sign = null; if (q.kind === 'secret') { q.sec = 'trace'; q.art = D.SECRETS.trace.art; } } this.rooms = rooms; this.links = links;
  };
  const rule2 = P0.stepRule; P0.stepRule = function (dt) {
    const r = this.rule, s = this.rs; if (r.id !== 'holes') { rule2.call(this, dt); return; } this.ruleUi = null; if (s.cd === undefined) s.cd = r.every * 0.7; s.cd -= dt; if (s.cd > 0) return; s.cd = r.every * (0.85 + this.R() * 0.3); const near = this.foes.filter((e) => !e.dead && e.aware && !(e.hang > 0)), x = near.length && this.R() < 0.45 ? near[(this.R() * near.length) | 0].x : this.pl.x + this.pl.dir * 30; this.haz.push({ k: 'hole', x: clamp(x, (this.gate ? this.arena : 0) + 90, this.len - 90), w: r.w, t: r.warn, t0: r.warn, on: 0, hit: new Set() }); this.log.rule++; this.emit('crackWarn');
  };
  const hazM = P0.haz2; P0.haz2 = function (h, dt, sdt) {
    if (h.k !== 'hole') return hazM.call(this, h, dt, sdt); const r = this.rule, p = this.pl; if (h.t > 0) { h.t -= sdt; if (h.t <= 0) { h.on = r.open; this.emit('holeOpen', { x: h.x, y: 0, w: h.w }); } return 1; } h.on -= sdt; if (h.on <= 0) { h.end = 1; return 1; }
    if (p.y > -4 && p.ground && Math.abs(p.x - h.x) < h.w / 2 - 6 && !(p.dodgeT > 0.04) && !p.dash) { this.hurt(this.st.hp * r.pl, h.x, 'cart', { min: 1 }); if (!this.over) { const s = p.x < h.x ? -1 : 1; p.vy = -560; p.ground = false; p.x = clamp(h.x + s * (h.w / 2 + 16), 16, this.len - 18); p.inv = Math.max(p.inv, 1); } }
    for (const e of this.foes) if (!e.dead && !(e.charm > 0) && !(e.hang > 0) && !e.hide && e.y > -4 && !h.hit.has(e.id) && Math.abs(e.x - h.x) < h.w / 2 - 4) { h.hit.add(e.id); this.emit('fell', { x: e.x, y: -30 }); this.rawHit(e, e.max * (e.boss ? r.bossPct : e.elite ? r.elite : r.foe)); if (!e.dead) { e.vy = -420; e.ground = false; e.stagger = Math.max(e.stagger, e.boss ? 0.7 : 1.2); } } return 1;
  };
  // 첫 번째 환자: 체력 셋째 토막마다 다음 사람이 나선다
  const boss3 = P0.stepBoss; P0.stepBoss = function (e, dt) {
    if (e.type === 'patient' && this.gate && e.st !== 'rage') { const n = e.turnN || 0, k = e.hp / e.max; if (n < 2 && k < (n ? 0.34 : 0.67)) { e.turnN = n + 1; e.atk = null; e.ch = false; e.st = 'rage'; e.t = 1.5; e.vx = 0; this.haz = this.haz.filter((h) => h.k === 'hole'); for (const c of this.clouds) if (!c.own) c.t = 0; const b = this.bench, th = this.third; if (b) { for (const q of [b, th && th.b]) if (q && !q.dead) { q.r = Math.max(q.r, 0.8); q.w = 0; } if (!b.dead) { this.tagCd = 0; this.pl.hold = 0; this.pl.exe = null; this.pl.drag = null; this.grab = null; if (this.tag()) this.emit('relay', { c: this.cp.char }); } else this.heal(this.st.hp * 0.3); } this.pl.inv = Math.max(this.pl.inv, 1.4); this.emit('rage', { x: e.x, y: e.y - e.h }); return; } }
    boss3.call(this, e, dt);
  };
  const act3 = P0.ownAct; P0.ownAct = function (e, m, dx) { const k = D.BOSS_MOVES[m]; if (m === 'sob') { const n = 1 + (e.turnN || 0); let lo = this.R() < 0.5; for (let j = 0; j < Math.min(2, n); j++) { this.haz.push({ k: 'scan', tk: 'sob', x: e.x + e.dir * 24, d: e.dir, v: k.v, lo, wait: j * 0.75, dmg: this.bite(e) * k.dmg, by: e }); lo = !lo; } e.t = 0.2; } else act3.call(this, e, m, dx); };
  const actS2 = P0.actSig; P0.actSig = function (e) {
    const m = e.atk, k = D.BOSS_MOVES[m]; if (m === 'recall') { const l = k.of.filter((q) => q !== e.lastR), q = l[(this.R() * l.length) | 0]; e.lastR = q; const n = D.BOSS_MOVES[q]; e.say = { text: n.say, t: 1.8, name: n.name, show: 1 }; e.atk = q; actS2.call(this, e); return; }
    actS2.call(this, e); if (m === 'lullaby') { let a = this.R() < 0.5; for (let i = 0; i < k.n + (e.turnN || 0); i++) { if (i && this.R() < 0.65) a = !a; this.haz.push({ k: 'ring', x: e.x, r: 24, wait: 0.3 + i * k.step, v: k.v, lo: a, dmg: this.bite(e) * k.dmg, by: e }); } this.emit('voice', { x: e.x, y: e.y - e.h, lo: true }); this.sigDone(e, k.rec + (k.n + (e.turnN || 0)) * k.step * 0.7); }
  };

  // ───── 재대결과 오늘의 의뢰: 이긴 우두머리를 지금 내 레벨에서 다시 만난다. 이길수록 한 단계씩 세진다
  D.REP = { hp: 142000, dmg: 96, up: 0.12, upD: 0.05, hpK: 2.1, dmgK: 9.2, part: { skipper: 0.52, navigator: 0.42, patient: 1.9 } };
  E.repOf = (p, i) => p.rep[D.ZONES[i].id] || 0;
  E.reZone = function (p, i) { const z = Object.assign({}, D.ZONES[i]), T = E.tough(p, 1), n = E.repOf(p, i), q = D.REP, b = D.BOSSES[z.boss], k = 1 + q.up * n; z.lv = Math.max(z.lv, p.lv); z.hpK = q.hpK * T[0]; z.dmgK = q.dmgK * T[1] * (1 + q.upD * n); z.dens = Math.max(z.dens, 1.45); z.chunks = Math.min(8, z.chunks); z.time = Math.max(120, z.time); z.bhp = (q.hp * k * T[0] * (q.part[z.boss] || 1)) / b.hp; z.bdmg = (q.dmg * (1 + q.upD * n) * T[1]) / b.dmg; z.bxp = 700 / b.xp; return z; };
  E.daily = function (p) { const R = E.rng(p.day * 3331 + 17), l = D.ZONES.map((_, i) => i).filter((i) => D.ZONES[i].id !== 'span'), m = ['angry', 'thin', 'empty'], i = l[(R() * l.length) | 0], a = m.splice((R() * 3) | 0, 1)[0]; return { i, mods: [a, m[(R() * 2) | 0]], done: p.dday === p.day }; };
  const spawn2 = P0.spawn; P0.spawn = function (type, x, y, o) { const e = spawn2.call(this, type, x, y, o); if (type === 'skipper' && e.pair && this.deep) for (const q of [e, e.pair]) q.hp = q.max = Math.round(q.max * 0.52); return e; };
  const fin1 = P0.finish; P0.finish = function (how) {
    if (this.over) return; const d0 = this.p.day; fin1.call(this, how); const r = this.over, p = this.p; if (r && !this.re && !this.deep && this.firstBoss && this.z.p2 && this.z.id !== 'span') { p.mats.scrap += 7; p.mats.parts += 5; p.mats.cloth += 4; r.gift = 1; } if (!r || !this.re) return; const id = this.z.id, win = how === 'extract' && !!(this.boss && this.boss.dead), n = p.rep[id] || 0; r.re = { win, n, daily: this.daily, got: null, up: win };
    if (win) { p.rep[id] = n + 1; const leg = this.R() < (this.daily ? 0.4 : 0.1) + 0.04 * n, g = E.makeGear(p, this.R, E.rollSlot(this.R), null, leg ? 4 : 3, p.lv + 1 + Math.min(5, n)); p.gear.push(g); E.dexGear(p, g); r.re.got = g; p.rerolls += this.daily ? 3 : 1; if (this.daily) { p.dday = p.day > d0 ? p.day : d0; p.dday = d0; p.tp += 1; } }
  };

  // ═════════ 강 건너 길목 여섯: 짧은 구역 하나를 뚫으면 셋 중 하나를 고른다. 얻은 능력은 끝까지 남는다
  const P2 = (label, res, o) => Object.assign({ label, res }, o);
  D.NSPOT = {
    pump: { x: 1.98, y: 0.02, lv: 15, after: ['tunnel'], rule: { every: 7, dur: 7, drain: 8, tip: '물이 자주 들어온다. 밸브를 아껴 치자' }, to: 'pier', rooms: { start: ['펌프장 계단', 'tunnel'], fight: ['돌지 않는 펌프', 'boiler', 'furnace'], store: ['수문 조작실', 'office', 'monitors'], elite: ['저수조', 'tunnel'], exit: ['수문 밖', 'tunnel'] } },
    shop: { x: 2.65, y: 0.86, lv: 16, after: ['tunnel'], to: 'flats', rooms: { start: ['상가 뒷문', 'store'], fight: ['반찬 가게', 'store', 'jars', '반찬'], store: ['세탁소', 'home', 'hanger'], elite: ['지하 슈퍼', 'store', 'cans', '할인'], exit: ['놀이터 옆', 'flats'] } },
    dock: { x: 4.05, y: -0.62, lv: 18, after: ['pier'], rule: { every: 7, dur: 4.6, push: 78, foe: 135, tip: '작은 배라 더 크게 기운다' }, to: 'school', rooms: { start: ['부잔교', 'pier'], fight: ['예인선 갑판', 'pier'], store: ['잠수 장비실', 'depot', 'oxygen'], elite: ['구명정 창고', 'pier'], exit: ['선착장 끝', 'pier'] } },
    crane: { x: 4.85, y: 0.98, lv: 18, after: ['flats'], rule: { name: '떨어지는 자재', every: 5, n: 4, tip: '위에서 자재가 쉬지 않고 떨어진다' }, to: 'school', rooms: { start: ['공사장 울타리', 'depot', 'drums'], fight: ['뼈대만 선 층', 'flats'], store: ['현장 사무소', 'office', 'routemap'], elite: ['크레인 밑', 'flats'], exit: ['비계 끝', 'flats'] } },
    lane: { x: 5.72, y: 0.92, lv: 21, after: ['school'], rule: { n: 2, hp: 5 }, to: 'span', rooms: { start: ['문방구 앞', 'school'], fight: ['통학로', 'school'], store: ['문방구', 'store', 'cans', '문방구'], elite: ['운동장', 'school'], exit: ['정류장', 'school'] } },
    toll: { x: 6.42, y: -0.62, lv: 22, after: ['school'], rule: { every: 5.5, open: 3, tip: '상판이 많이 상했다. 발밑을 계속 본다' }, to: 'span', rooms: { start: ['진입로', 'span'], fight: ['요금소', 'span'], store: ['관제실', 'office', 'monitors'], elite: ['차단기 앞', 'span'], exit: ['다리 입구', 'span'] } },
  };
  Object.assign(D.MINI, { pump: { z: 6, cap: '수문지기', type: 'drowned' }, shop: { z: 1, cap: '반찬 가게 사장', type: 'carrier' }, dock: { z: 7, cap: '예인선 기관장', type: 'riot' }, crane: { z: 8, cap: '신호수', type: 'caller' }, lane: { z: 9, cap: '교통 지도 선생님', type: 'screamer' }, toll: { z: 10, cap: '요금 징수원', type: 'riot' } });
  Object.assign(D.SPOTS, {
    pump: { name: '배수 펌프장', text: '커다란 펌프 셋이 멈춰 있다. 하나만 돌아도 강 밑의 물이 반으로 준다.', pick: [P2('펌프를 다시 돌린다', '낮은 진동이 발밑까지 울렸다. 몸이 가벼워졌다.', { st: { stam: 16, spd: 0.03 } }), P2('공구함을 챙긴다', '기름칠이 잘 된 공구가 가득했다.', { gear: 3, mats: { parts: 4 } })], who: { hajun: P2('수문 틈으로 지름길을 낸다', '젖긴 했지만 십 분은 벌었다.', { st: { spd: 0.05, cdr: 0.04 } }), soyul: P2('정수제를 만든다', '맑은 물 한 통. 아이들이 먼저 마셨다.', { st: { hpPct: 0.07 }, mats: { water: 6 } }), taesik: P2('펌프 축을 뽑아 든다', '들어 보니 손에 맞았다.', { st: { atk: 0.05, fin: 0.1 } }) } },
    shop: { name: '아파트 상가', text: '지하 슈퍼 셔터 너머에서 라디오 소리가 난다. 반찬 가게 간판에는 아직 불이 들어온다.', pick: [P2('반찬을 싸 간다', '멸치볶음은 오래간다. 모두가 한 숟갈씩 먹었다.', { mats: { food: 8, water: 4 }, st: { hpPct: 0.05 } }), P2('세탁소 옷을 고른다', '주인 없는 옷 중에 질긴 것이 있었다.', { gear: 3, st: { armor: 0.02 } })], who: { hajun: P2('외상 장부를 정리한다', '배달 단골이 여기 다 있었다. 가방끈도 새로 달았다.', { st: { bag: 5, luck: 0.06 } }), soyul: P2('약국 서랍을 연다', '유통기한이 한 달 남았다. 충분하다.', { items: { bandage: 4 }, mats: { meds: 8 }, st: { leech: 1 } }), taesik: P2('정육점 칼을 간다', '날이 서는 소리에 뒤가 조용해졌다.', { st: { cdmg: 0.12, crit: 0.03 } }) } },
    dock: { name: '구명정 창고', text: '예인선 한 척이 밧줄 하나로 버틴다. 창고에는 구명정 다섯 척이 그대로 있다.', pick: [P2('구명정을 띄워 둔다', '돌아갈 길이 하나 더 생겼다.', { rr: 3, st: { luck: 0.06 } }), P2('작살총을 뜯는다', '녹을 벗기니 쓸 만하다.', { st: { gun: 0.08 }, mats: { ammo: 14 } })], who: { hajun: P2('물수제비를 던져 본다', '강 건너에서 누가 받아 던졌다. 손끝이 풀렸다.', { st: { aspd: 0.05, crit: 0.03 } }), soyul: P2('잠수병 환자를 돕는다', '그가 산소통을 나눠 주었다.', { st: { cdr: 0.06 }, items: { bandage: 3 } }), taesik: P2('닻줄을 손으로 감는다', '손바닥이 다시 두꺼워졌다.', { st: { armor: 0.03, hpPct: 0.04 } }) } },
    crane: { name: '크레인 공사장', text: '타워크레인이 아파트 위로 기울어 있다. 운전석에 앉은 사람은 석 달째 내려오지 않았다.', pick: [P2('운전석까지 올라간다', '북쪽이 한눈에 보였다. 어디로 가야 할지 알겠다.', { tp: 2 }), P2('안전 창고를 연다', '새 안전모와 장갑이 상자째 있었다.', { gear: 3, st: { armor: 0.02 } })], who: { hajun: P2('비계를 타고 내려온다', '한 번도 땅을 밟지 않았다.', { st: { spd: 0.04, stam: 10 } }), soyul: P2('운전사를 데리고 내려온다', '그는 살아 있었다. 내려오는 법을 잊었을 뿐이다.', { st: { hpPct: 0.06, leech: 1 } }), taesik: P2('해체 순서를 적어 준다', '젊은 사람이 받아 적었다. 이제 나 혼자 아는 일이 아니다.', { st: { fin: 0.12, atk: 0.04 } }) } },
    lane: { name: '통학로 문방구', text: '문방구 앞 뽑기 기계에 불이 들어와 있다. 횡단보도 끝에서 호루라기 소리가 난다.', pick: [P2('뽑기를 한 번 돌린다', '당첨. 석 달 만에 처음 웃었다.', { rr: 4, st: { luck: 0.08 } }), P2('실험 재료를 담는다', '과학 시간에 쓰던 것들이다. 잘 탄다.', { items: { molotov: 5 }, st: { burn: 0.12 } })], who: { hajun: P2('준비물을 배달한다', '서른 명 몫이다. 한 번에 들었다.', { st: { bag: 4, stam: 10 } }), soyul: P2('보건 선생님의 공책을 읽는다', '아이들 이름 옆에 모두 동그라미가 있었다.', { st: { cdr: 0.05, leech: 1 } }), taesik: P2('철봉을 뽑는다', '아이들에게는 새로 하나 세워 주기로 했다.', { st: { atk: 0.07 } }) } },
    toll: { name: '다리 앞 요금소', text: '차단기가 모두 내려와 있다. 한 칸에만 불이 켜져 있고, 안에서 누가 동전을 센다.', pick: [P2('통행료를 낸다', '“좋은 하루 되세요.” 차단기가 올라갔다.', { st: { hpPct: 0.06, atk: 0.04 } }), P2('검문소 무기함을 연다', '마지막 싸움에 쓰라고 남겨 둔 것 같았다.', { gear: 4 })], who: { hajun: P2('마지막 송장을 붙인다', '받는 곳: 북쪽 끝. 보내는 사람: 우리.', { st: { spd: 0.04, atk: 0.05 } }), soyul: P2('남은 약을 모두 센다', '이번에는 남았다. 처음 있는 일이다.', { st: { hpPct: 0.08, leech: 1 } }), taesik: P2('차단기를 부러뜨린다', '다시는 아무도 막지 못한다.', { st: { fin: 0.1, cdmg: 0.12 } }) } },
  });
  E.nspotOpen = (p, id) => !!p.north && p.ended && D.NSPOT[id].after.every((k) => p.zones[k].boss); E.nspotTodo = (p) => Object.keys(D.NSPOT).find((k) => p.pass[k] && p.picks[k] === undefined) || '';
  const mini0 = E.miniZone; E.miniZone = function (p, id) {
    const n = D.NSPOT[id]; if (!n) return mini0(p, id); const z = D.ZONES[D.MINI[id].z], T = E.tough(p, 1), k = clamp((n.lv - 15) / 7, 0, 1); return Object.assign({}, z, { name: D.SPOTS[id].name, lv: n.lv, hpK: (2.5 + 0.6 * k) * T[0], dmgK: (16 + 4 * k) * T[1], dens: 1.7, time: 95, rule: Object.assign({}, z.rule, n.rule || {}) });
  };
  const take0 = E.takeSpot; E.takeSpot = function (p, id, k, R) { if (!D.NSPOT[id]) return take0(p, id, k, R); const w0 = E.wayNext, l = p.path.length; E.wayNext = () => [id]; const o = take0(p, id, k, R); E.wayNext = w0; while (p.path.length > l) p.path.pop(); return o; };
  // 길목 대장은 반쯤 깎이면 한 번 무리를 부른다
  const step9 = P0.step; P0.step = function (i) {
    const r = step9.call(this, i), c = this.cap0;
    if (c && this.mini && D.NSPOT[this.mini] && !c.dead) {
      if (!c.nup) { c.nup = 1; c.hp = c.max = Math.round(c.max * 1.7); }
      else if (c.nup === 1 && c.hp < c.max * 0.55 && !this.over) { c.nup = 2; const z = Object.keys(this.z.foes); for (let k = 0; k < 4; k++) { const e = this.spawn(z[(this.R() * z.length) | 0], clamp(c.x + (k % 2 ? 1 : -1) * (150 + k * 30), 60, this.len - 60), 0, { aware: true }); if (e) e.rm = 1; } this.room.hot = true; this.emit('nrally', { x: c.x, y: c.y - c.h, name: c.cap }); }
    }
    return r;
  };
  const lay2 = P0.layout; P0.layout = function () { lay2.call(this); const n = D.NSPOT[this.mini]; if (n) for (const q of this.rooms) { const v = n.rooms[q.kind]; if (v) { q.name = v[0]; q.look = v[1]; q.art = v[2] || 0; q.sign = v[3] ? [v[3]] : null; } } };

  // ═════════ 새로 시작: 진짜 엔딩을 본 뒤 41일째로 돌아간다. 셋을 가져가고, 세상은 조금씩 달라진다
  D.CYCLE = { hp: 0.45, dmg: 0.5, bhp: 0.75, bdmg: 0.27, up: 0.3, max: 8, keep: 3, echo: 9 };
  D.LEGACY = [
    { id: 'melee', name: '지금 든 무기', desc: '등급과 효과는 그대로, 레벨만 처음으로' }, { id: 'gun', name: '지금 든 총', desc: '등급과 효과는 그대로. 탄약 20발도 함께' },
    { id: 'armor', name: '지금 입은 옷', desc: '등급과 효과는 그대로, 레벨만 처음으로' }, { id: 'body', name: '몸의 기억', desc: '5레벨에서 시작한다. 첫 직업을 바로 고른다' },
    { id: 'tree', name: '익힌 요령', desc: '성장 점수 6점을 가지고 시작한다' }, { id: 'camp', name: '은신처 설계도', desc: '시설 레벨의 절반을 되살린다' },
  ];
  D.OMEN = {
    angry: { name: '성난 거리', desc: '정예의 성질이 둘이다' }, thin: { name: '얇은 붕대', desc: '붕대 회복 절반. 완벽하게 피하면 체력 3% 회복' }, empty: { name: '빈 선반', desc: '상자가 절반. 나오는 장비는 희귀 이상' },
    swarm: { name: '몰려든 무리', desc: '적이 많다. 대신 경험치 +25%' }, dusk: { name: '짧은 해', desc: '해가 일찍 진다. 밤 상자가 더 좋다' }, swift: { name: '마른 발소리', desc: '적이 빠르다. 대신 조금 약하다' },
  };
  D.MEMO = {
    alley: '점장의 앞치마에 근무표가 있었다. 마지막 칸까지 같은 이름이다. 대신 나와 줄 사람이 없어서, 그는 41일째 퇴근을 못 하고 있었다.',
    mart: '정육 담당의 칼집 안쪽에 아이 글씨가 있다. “아빠 손 조심.” 그는 끝까지 칼등으로 문을 두드렸다. 안에 사람이 있는지 묻는 소리였다.',
    metro: '기관사의 수첩. “승객 412명 전원 하차 확인.” 그는 빈 열차를 몰고 되돌아왔다. 못 탄 사람이 있을까 봐.',
    hospital: '수간호사는 병실마다 이름을 불렀다. 대답이 없는 방에서는 한 번 더 불렀다. 차트의 마지막 줄은 자기 이름이었다.',
    police: '진압대장의 무전은 “발포하지 마”에서 끊겼다. 그 말을 들은 대원 일곱이 지금도 그의 방패 뒤에 줄을 서 있다.',
    tower: '합창은 원래 노래가 아니었다. 송신탑에 모인 사람들이 동시에 가족의 이름을 불렀다. 신호가 섞여서, 우리에게는 노래로 들렸다.',
    tunnel: '배수반장은 재현의 사수였다. 물이 차던 밤, 그는 사다리 아래에서 재현을 먼저 밀어 올렸다.',
    pier: '선장과 항해사는 마지막 구명정을 띄우고 남았다. 정원 이백 명. 그날 배에는 이백한 명이 타고 있었다.',
    flats: '관리소장의 방송 원고에는 집집마다 사는 사람이 적혀 있다. 1204호 할머니는 귀가 어두우니 두 번 말할 것.',
    school: '급식 당번은 전교생 식판을 세고 있었다. 하나가 남을 때마다 처음부터 다시 셌다. 남은 하나는 자기 딸의 것이었다.',
    span: '첫 번째 환자는 잠들지 않으려고 자장가를 불렀다. 잠들면 옆 침대 아이를 물 것 같아서. 그 아이가 오늘 다리를 건너온다.',
    all: '열한 사람의 이름을 모두 적었다. 그들은 괴물이 되기 전에 저마다 마지막까지 자리를 지킨 사람들이었다. 무전기에서 다시 신호가 온다. 이번에는 우리가 먼저 불렀다.',
  };
  const new9 = E.newProfile; E.newProfile = function (c) { const p = new9(c); p.cyc = 0; p.mem = {}; p.memo = ''; return p; };
  E.memN = (p) => Object.keys(p.mem || {}).length;
  const camp9 = E.campSt; E.campSt = function (p, add) { camp9(p, add); const n = E.memN(p); if (n) add({ atk: 0.012, hpPct: 0.01 }, n); };
  const mate9 = E.makeMate; E.makeMate = function (p, c, src) { const q = mate9(p, c, src); q.cyc = p.cyc; q.mem = p.mem; return q; };
  E.omen = function (p, i) { if (!(p.cyc > 0)) return []; const R = E.rng(p.cyc * 131 + i * 977 + p.char.length * 7), l = Object.keys(D.OMEN).filter((k) => i > 0 || k !== 'angry'), out = [l.splice((R() * l.length) | 0, 1)[0]]; if (p.cyc > 2) out.push(l[(R() * l.length) | 0]); return out; };
  const zone9 = E.zone; E.zone = function (p, i) {
    const z = zone9(p, i); if (!(p.cyc > 0)) return z; const C9 = D.CYCLE, n = 1 + (Math.min(C9.max, p.cyc) - 1) * C9.up, o = E.omen(p, i), f = Object.assign({}, z.foes), put = (k, v) => { f[k] = (f[k] || 0) + v; };
    if (!z.p2) { if (i > 0) { put('hanger', 2); put('drowned', 1); } if (i > 3) { put('carrier', 1); put('caller', 1); } } else { put('riot', 1); put('screamer', 1); }
    z.foes = f; z.hpK *= 1 + C9.hp * n; z.dmgK *= 1 + C9.dmg * n; z.bhp = (z.bhp || 1) * (1 + C9.bhp * n); z.bdmg = (z.bdmg || 1) * (1 + C9.bdmg * n); if (z.id === 'hospital') { z.dmgK *= 0.8; z.bdmg *= 0.86; }
    if (o.includes('swarm')) z.dens = (z.dens || 1) * 1.35; if (o.includes('dusk')) z.time = Math.round(z.time * 0.6); return z;
  };
  E.nextLife = function (p, keep) {
    const q = E.newProfile(p.char), has9 = (k) => keep.includes(k); q.cyc = (p.cyc || 0) + 1;
    for (const k of ['dex', 'dexGot', 'wm', 'coach', 'mem', 'rec', 'rep', 'diff', 'stats', 'second']) if (p[k] !== undefined) q[k] = p[k];
    q.intro = true; for (const z of D.ZONES) q.heard[z.id] = 1; q.rerolls = 3 + Math.min(4, q.cyc);
    for (const s of ['melee', 'gun', 'armor']) if (has9(s)) { const g0 = E.gearOf(p, s); if (g0) { const g = JSON.parse(JSON.stringify(g0)); g.id = q.gid++; g.il = 1; g.plus = 0; const old = q.eq[s]; q.gear = q.gear.filter((v) => v.id !== old); q.gear.push(g); q.eq[s] = g.id; } }
    if (has9('gun')) q.mats.ammo += 20; if (has9('tree')) q.tp += 6; if (has9('body')) { q.lv = 5; q.pend = 4; } if (has9('camp')) for (const k in q.fac) q.fac[k] = Math.floor((p.fac[k] || 0) / 2);
    return q;
  };
  const lay9 = P0.layout; P0.layout = function () { if (this.p.cyc > 0 && !this.deep && !this.re && !this.mini) for (const k of E.omen(this.p, this.zi)) this.dm[k] = 1; lay9.call(this); };
  // 우두머리는 다른 우두머리의 기술을 하나씩 섞어 쓴다
  D.BOSS_MOVES.echo = { cd: 9 }; D.ECHO = { till: 'manager', markdown: 'manager', hook: 'butcher', lights: 'nurse', gas: 'captain', burst: 'sump', star: 'navigator' };
  const spawn9 = P0.spawn; P0.spawn = function (type, x, y, o) {
    const e = spawn9.call(this, type, x, y, o); if (!e || !(this.p.cyc > 0) || this.deep || this.re) return e;
    if (e.boss) { if (type !== 'navigator') e.sig = e.b.sig.map((m, i) => ({ m, cd: i ? 1.5 + this.R() * 2 : 3.6 + this.R() * 1.8, n: 0 })).concat([{ m: 'echo', cd: 2.6 + this.R() * 1.2, n: 0 }]); return e; }
    if (this.dm.swift) { e.spd *= 1.25; e.dmg *= 0.92; e.hp = e.max = Math.round(e.max * 0.88); } if (this.dm.swarm) e.xp = Math.round(e.xp * 1.25); return e;
  };
  const start9 = P0.startSig; P0.startSig = function (e, s, lent) {
    if (s.m !== 'echo') return start9.call(this, e, s, lent);
    const l = Object.keys(D.ECHO).filter((m) => !e.b.sig.includes(m) && m !== e.lastEcho && !(m === 'hook' && Math.abs(this.pl.x - e.x) > 320)), m = (e.lastEcho = l[(this.R() * l.length) | 0]); s.n++; s.cd = D.CYCLE.echo * (e.phase === 2 ? 0.85 : 1);
    start9.call(this, e, { m, cd: 0, n: 5 }, 1); if (e.say) { e.say.from = D.BOSSES[D.ECHO[m]].name; e.say.show = true; }
  };
  const step8 = P0.step; P0.step = function (i) { const r = step8.call(this, i), b = this.boss; if (this.p.cyc > 0 && b && !b.dead && b.sig && this.gate && b.phase !== 2 && !(this.stop > 0)) { const s = b.sig[b.sig.length - 1]; if (s.m === 'echo') s.cd -= 1 / 60; } return r; };
  const fin9 = P0.finish; P0.finish = function (how) { if (this.over) return; fin9.call(this, how); const p = this.p, id = this.z.id; if (this.over && p.cyc > 0 && this.firstBoss && this.boss && this.boss.dead && !this.mini && !this.deep && !this.re && D.MEMO[id] && !p.mem[id]) { p.mem[id] = 1; p.memo = id; } };
})(typeof window !== 'undefined' ? window : globalThis);
