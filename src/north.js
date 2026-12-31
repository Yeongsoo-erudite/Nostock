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

  D.BOSSES.sump = { name: '배수반장', title: '물 빠지면 퇴근', hp: 80000, dmg: 74, rest: 0.95, spd: 80, xp: 640, h: 112, w: 58, moves: ['swipe', 'slam', 'charge', 'leap'], look: 'sump', sig: ['sink', 'burst'], style: '물속에 숨었다가 발밑에서 솟는다. 밸브를 치면 숨을 물이 없다' };
  D.BOSSES.skipper = { name: '선장', title: '정원 초과입니다', hp: 66000, dmg: 92, rest: 1, spd: 82, xp: 380, h: 104, w: 50, moves: ['swipe', 'charge', 'slam', 'anchor'], look: 'skipper', sig: ['turn', 'broadside'], style: '배를 기울이고 닻을 던진다. 항해사와 번갈아 친다' };
  D.BOSSES.navigator = { name: '항해사', title: '항로를 벗어났습니다', hp: 50000, dmg: 80, rest: 1, spd: 92, xp: 320, h: 94, w: 40, roam: 'keeper', moves: ['volley', 'swipe', 'flare'], look: 'navigator', sig: ['star', 'fog'], style: '멀리서 신호탄을 쏜다. 혼자 남으면 거칠어진다' };
  Object.assign(D.BOSS_MOVES, {
    sink: { name: '잠수', say: '밑에서 보자.', wind: 0.7, rec: 1.7, cd: 11, dmg: 0.75, n: 2, v: 330, first: 1.0, next: 0.6, warn: 0.8, r: 58, stun: 2.4 },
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
  D.NORTHMAP = { tunnel: { x: 1.2, y: 0.55 }, pier: { x: 2.8, y: -0.35 }, flats: { x: 4.1, y: 0.6, name: '고층 아파트', lock: 1 }, school: { x: 5.3, y: -0.3, name: '대피소 학교', lock: 1 }, bridge: { x: 6.5, y: 0.35, name: '끊긴 다리', lock: 1 } };
  D.BRIDGE = [
    { name: '밧줄', big: '강철 케이블', zone: 'tunnel', cost: { scrap: 14, parts: 8 }, gain: '강을 건너는 데 드는 25초가 사라진다' },
    { name: '발판', big: '배 엔진', zone: 'pier', cost: { scrap: 18, parts: 10, cloth: 8 }, gain: '이웃 자리 +2' },
    { name: '도르래', lock: 1 }, { name: '난간', lock: 1 }, { name: '완성', lock: 1 },
  ];
  D.TAG = { cd: 2.4, inv: 0.7, m: 1.7, r: 150, regen: 0.007, max: 0.7, rest: 2 };
  D.CROSS = 25;

  // ═════════ 저장과 규칙 ═════════
  const zi2 = (id) => D.ZONES.findIndex((z) => z.id === id);
  const new0 = E.newProfile; E.newProfile = function (c) { const p = new0(c); p.bridge = 0; p.north = 0; p.mate = ''; p.rest = {}; p.rec = {}; return p; };
  E.northOpen = (p) => !!(p.ended && p.north);
  const zone0 = E.zone; E.zone = function (p, i) { const z = D.ZONES[i]; if (!z.p2) return zone0(p, i); const T = E.tough(p, 1); return Object.assign({}, z, { hpK: z.hpK * T[0], dmgK: z.dmgK * T[1], bhp: T[0], bdmg: T[1], time: z.time - (p.bridge > 0 ? 0 : D.CROSS) }); };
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
      this.cp = this.mate; this.mate = was; this.bench = out; arm(this); p.wound = Math.min(this.st.hp * 0.5, b.w * this.st.hp); p.hp = clamp(b.r * this.st.hp, 1, this.cap()); p.stam = this.st.stam; p.cds = b.cds;
      p.atkT = 0; p.atkLock = 0; p.pass = null; p.dive = null; p.lng = 0; p.use = 0; p.search = null; p.flurry = null; p.dash = null; p.snipe = null; p.hell = null; p.salvo = null; p.cast = 0; p.castKind = null; p.combo = 0; p.comboT = 0; p.chg = 0; p.block = 0; p.guard = 0; p.bul = 0; p.stealth = 0; p.hurt = 0; p.held = 0; p.daze = 0; p.dodgeT = 0; p.inv = Math.max(p.inv, down ? 2 : D.TAG.inv); this.tagCd = D.TAG.cd; this.log.tags = (this.log.tags || 0) + 1;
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
    place0.call(this); if (this.mate) this.bench = { r: 1, w: 0, cds: [0, 0, 0], dead: false };
    if (this.rule.id === 'flood') { for (const q of this.spread(4, (a) => a.need)) this.into(q, () => this.props.push({ id: this.pid++, k: 'valve', x: this.freeX(120, this.len - 120), y: 0, w: 40, h: 70, used: 0, cd: 0 })); if (!this.mini) this.into(this.rooms.find((q) => q.kind === 'boss'), () => { for (const x of [330, 760]) this.props.push({ id: this.pid++, k: 'valve', x, y: 0, w: 40, h: 70, used: 0, cd: 0 }); }); }
  };
  const rule0 = P0.stepRule; P0.stepRule = function (dt) {
    const id = this.rule.id; if (id !== 'flood' && id !== 'heel') { rule0.call(this, dt); return; } let ui = null; const say = (text, n, warn) => { ui = { text, n, warn }; }; if (id === 'flood') this.stepFlood(dt, say); else this.stepHeel(dt, say); this.ruleUi = ui;
  };
  const prop0 = P0.hitProp; P0.hitProp = function (q, d) { if (q.k === 'valve') this.drain(q); else prop0.call(this, q, d); };
  const slow0 = P0.slowK; P0.slowK = function () { const p = this.pl; return slow0.call(this) * (p.held > 0 ? 0.12 : p.ground && this.wet(p) ? this.rule.slow : 1); };
  const step0 = P0.step; P0.step = function (inp) {
    if (inp.tag && !this.over && !this.evt && this.mate && !this.dojo) this.tag(); step0.call(this, inp); if (this.over || this.evt || this.stop > 0) return; const p = this.pl; if (this.tagCd > 0) this.tagCd -= E.STEP; if (p.held > 0) { p.held -= E.STEP; if (!p.ground || p.dodgeT > 0) p.held = 0; }
    const b = this.bench; if (b && !b.dead) { if (b.r < D.TAG.max) b.r += D.TAG.regen * E.STEP; for (let i = 0; i < 3; i++) if (b.cds[i] > 0) b.cds[i] -= E.STEP; }
  };
  const save0 = P0.palSave; P0.palSave = function () { if (save0.call(this)) return true; if (this.mate && !this.bench.dead && !this.over) { this.tag(true); return true; } return false; };
  const hurt0 = P0.hurt; P0.hurt = function (dmg, x, src, o) { const p = this.pl; if (src === 'drowned' && p.y < -20) return false; const h = p.hp, c = this.cp, r = hurt0.call(this, dmg, x, src, o); if (src === 'drowned' && !this.over && this.cp === c && p.hp < h - 0.5 && p.ground) { p.held = 0.8; this.emit('snare', { x: p.x, y: p.y }); } return r; };
  const aim0 = P0.canAim; P0.canAim = function (e) { return !e.hide && aim0.call(this, e); };
  const hit0 = P0.hitFoe; P0.hitFoe = function (e, d, o) { if (e.hide) return; return hit0.call(this, e, d, o); };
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
})(typeof window !== 'undefined' ? window : globalThis);
