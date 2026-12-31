// 재고 없음 — 게임 규칙 (화면과 무관, 브라우저·Node 공용)
(function (root) {
  const D = typeof module !== 'undefined' && module.exports ? require('./data.js') : root.GD;
  const E = {}, C = D.RULES;
  const clamp = (v, a, b) => (v < a ? a : v > b ? b : v);
  const sign = (v) => (v < 0 ? -1 : 1);
  E.rng = function (seed) {
    let a = seed >>> 0;
    return function () {
      a |= 0; a = (a + 0x6d2b79f5) | 0;
      let t = Math.imul(a ^ (a >>> 15), 1 | a);
      t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
      return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
    };
  };
  function wpick(R, table) {
    let s = 0; for (const k in table) s += table[k];
    let r = R() * s; for (const k in table) { r -= table[k]; if (r <= 0) return k; }
    return Object.keys(table)[0];
  }

  // ═════════ 프로필(세이브) ═════════
  E.noEq = () => { const o = {}; for (const k in D.SLOT) o[k] = null; return o; };
  E.newProfile = function (char) {
    const p = {
      v: 1, char, lv: 1, xp: 0, pend: 0, cards: {}, evos: [], jobs: [], rerolls: 2,
      mats: { scrap: 4, cloth: 4, parts: 0, chem: 1, food: 3, water: 3, meds: 0, ammo: 0 },
      gear: [], eq: E.noEq(), tree: {}, tv: 2, tp: 0, minor: null, wm: { blade: 0, blunt: 0, gun: 0 }, sk: {}, tw: {}, dex: { foe: {}, boss: {}, arm: {}, wear: {}, uniq: {}, secret: {} }, dexGot: [],
      fac: { bench: 0, bed: 0, farm: 0, rain: 0, clinic: 0, radio: 0, kitchen: 0, door: 0 },
      items: { bandage: 2, molotov: 1, meal: 0 }, fed: false, day: 1, zones: {}, path: [], picks: {}, slot: {}, larder: [{ k: 'ramen', d: 0 }, { k: 'choco', d: 0 }], pocket: [0, 0, 0, 0, 0, 0], sat: 80, hyd: 80, cook: {}, dish: '', folk: [], met: {}, guest: '', raid: { d: 3, n: 0 }, bar: 0, said: '', listen: 0, grave: 0, goals: 0, report: 0, diff: 1, pass: {}, pal: '', past: [], pity: 0, hungry: false, won: false, ended: false, coach: {}, intro: false, heard: {}, deep: { cur: 1, best: 0 }, away: null, gid: 1,
      stats: { kills: 0, runs: 0, deaths: 0, loot: 0, bosses: 0, time: 0 },
    };
    for (const z of D.ZONES) p.zones[z.id] = { visits: 0, boss: false };
    const g = E.makeGear(p, Math.random, 'melee', D.CHARS[char].weapon, 0, 1);
    p.gear.push(g); p.eq.melee = g.id; for (const k of D.CHARS[char].kit) { const sl = Object.keys(E.SLOTS).find((x) => D[E.SLOTS[x]][k]), q = E.makeGear(p, Math.random, sl, k, 0, 1); p.gear.push(q); p.eq[sl] = q.id; } const S = D.CHARS[char].start; if (S) { const q = E.makeGear(p, Math.random, 'gun', S.gun, 0, 1); p.gear.push(q); p.eq.gun = q.id; p.mats.ammo = S.ammo; } for (const q of p.gear) E.dexGear(p, q);
    return p;
  };
  // 옛 세이브에 없는 칸을 기본값으로 채운다. 읽을 수 없는 세이브면 null
  E.migrate = function (p) {
    if (!p || typeof p !== 'object' || !D.CHARS[p.char] || !Array.isArray(p.gear) || !p.eq) return null;
    const d = E.newProfile(p.char), oldWay = !p.path; if (!p.coach && p.stats && p.stats.runs >= 3) { p.coach = {}; for (const c of D.COACH) p.coach[c.id] = 1; }
    if (!p.heard || typeof p.heard !== 'object') { p.heard = {}; p.intro = true; for (const z of D.ZONES) if (p.zones && p.zones[z.id] && p.zones[z.id].boss) p.heard[z.id] = 1; } // 이미 이긴 구역의 이야기는 능력 탭에서 읽는다
    const fill = (o, q) => { for (const k in q) { if (o[k] === undefined) o[k] = q[k]; else if (q[k] && typeof q[k] === 'object' && !Array.isArray(q[k]) && o[k] && typeof o[k] === 'object') fill(o[k], q[k]); } };
    const eq = d.eq, old = p.tv !== 2; d.eq = E.noEq(); if (old) for (const k of ['wm', 'sk', 'tw', 'dex', 'dexGot', 'tp', 'minor']) delete p[k]; d.dex = E.newDex(); fill(p, d); if (old) E.upgrade2(p);
    if (p.items.meal > 0) { p.items.meal = 0; p.mats.food += 4; p.mats.water += 4; }
    if (oldWay) { const has = (k) => p.zones[k].boss, go = (k) => p.path.push(k); D.ZONES.forEach((z, i) => { if (has(z.id)) p.slot[z.id] = i; }); if (has('alley')) go('alley'); const m = has('metro') ? 'metro' : has('mart') ? 'mart' : null, h = has('police') ? 'police' : has('hospital') ? 'hospital' : null; if (m) { go('bus'); go(m); } if (h) { go('bridge'); go(h); } if (p.won) { go('van'); go('tower'); } for (const k of p.path) if (D.WAY[k].sp) p.picks[k] = -1; for (const k of D.CHARS[p.char].kit) { const sl = Object.keys(E.SLOTS).find((x) => D[E.SLOTS[x]][k]), q = E.makeGear(p, Math.random, sl, k, 1, E.lootLv(p)); p.gear.push(q); if (!E.gearOf(p, sl)) p.eq[sl] = q.id; } }
    if (!E.gearOf(p, 'melee')) { let g = p.gear.find((x) => x.slot === 'melee'); if (!g) { g = d.gear.find((x) => x.id === eq.melee); g.id = p.gid++; p.gear.push(g); } p.eq.melee = g.id; }
    for (const g of p.gear) if (g.rar >= 4 && !D.UNIQUES[g.u]) g.u = E.uniqueFor(g);
    p.fed = false; return p;
  };
  // ───── 저장소: 인물마다 한 칸. get(이름) 은 저장된 글이나 null 을 돌려준다
  // v2 가 없거나 못 읽으면 v1 을 그 인물 칸으로 옮긴다. v1 은 건드리지 않는다. 못 읽은 것은 bad·broken 에 원문을 남긴다
  E.KEY1 = 'nostock_v1'; E.KEY2 = 'nostock_v2';
  E.loadStore = function (get) {
    const read = (k) => { try { return get(k) || null; } catch (e) { return null; } }, parse = (t) => { try { return t ? JSON.parse(t) : null; } catch (e) { return null; } }, mig = (q) => { try { return E.migrate(q); } catch (e) { return null; } };
    const S = { v: 2, last: null, slots: {}, meta: { cleared: {} } }, raw = read(E.KEY2), o = parse(raw), ok = !!(o && typeof o === 'object' && o.slots && typeof o.slots === 'object'); S.from = ok ? 2 : 0;
    if (ok) {
      if (o.meta && o.meta.cleared && typeof o.meta.cleared === 'object') S.meta = o.meta; if (o.broken) S.broken = o.broken;
      for (const c in D.CHARS) { const q = o.slots[c]; if (!q) continue; const t = JSON.stringify(q), p = q.char === c ? mig(q) : null; if (p) S.slots[c] = p; else (S.broken = S.broken || {})[c] = t; }
      if (S.slots[o.last]) S.last = o.last;
    } else { if (raw) S.bad = raw; const p = mig(parse(read(E.KEY1))); if (p) { S.slots[p.char] = p; S.last = p.char; S.from = 1; } }
    for (const c in S.slots) if (S.slots[c].won && !S.meta.cleared[c]) S.meta.cleared[c] = E.clearedN(S) + 1;
    if (!S.last) S.last = Object.keys(S.slots)[0] || null; return S;
  };
  E.clearedN = (S) => Object.keys(S.meta.cleared).length;
  E.dumpStore = (S) => JSON.stringify({ v: 2, last: S.last, slots: S.slots, meta: S.meta, broken: S.broken });
  // 새 사람. 먼저 깬 사람이 있으면 다시 뽑기를 두 번 더 갖고 시작한다
  E.startSlot = function (S, c) { const p = E.newProfile(c); if (Object.keys(S.meta.cleared).some((k) => k !== c)) p.rerolls += 2; S.slots[c] = p; S.last = c; return p; };
  E.SLOTS = { head: 'HEAD', armor: 'ARMOR', hands: 'HANDS', legs: 'LEGS', feet: 'FEET', charm: 'CHARM', melee: 'MELEE', gun: 'GUN' };
  E.small = (slot) => slot === 'head' || slot === 'hands' || slot === 'legs' || slot === 'feet';
  E.rollSlot = (R, noGun) => { const w = {}; for (const k in D.SLOT) w[k] = D.SLOT[k].w * (k === 'gun' && noGun ? 1.6 : 1); return wpick(R, w); };
  // 장신구와 작은 장비가 주는 능력. 칸·기력처럼 딱 떨어지는 값은 반올림
  E.gearSt = (g) => { const m = E.gearPower(g), st = D[E.SLOTS[g.slot]][g.base].st, o = {}; for (const k in st) o[k] = k === 'hp' ? Math.round(st[k] * m) : k === 'bag' || k === 'stam' ? Math.round(st[k] * Math.sqrt(m)) : st[k] * Math.sqrt(m); return o; };
  E.makeGear = function (p, R, slot, base, rar, il) {
    const table = D[E.SLOTS[slot]];
    if (!base) { const mine = Object.keys(table).filter((k) => table[k].who === p.char), ks = mine.length && R() < 0.5 ? mine : Object.keys(table).filter((k) => !table[k].who); if (slot === 'gun') { const l = ks.filter((k) => D.GUN[k].lv <= il + 1); if (l.length) { const hi = l.filter((k) => D.GUN[k].lv >= il - 6); base = R() < 0.6 && hi.length ? hi[(R() * hi.length) | 0] : l[(R() * l.length) | 0]; } } else base = ks[(R() * ks.length) | 0]; if (slot === 'melee' && D.CLS[base] !== D.CHARS[p.char].spec && R() < 0.5) { const l = ks.filter((k) => D.CLS[k] === D.CHARS[p.char].spec); if (l.length) base = l[(R() * l.length) | 0]; } } // 전문 무기가 조금 더 자주 나온다
    const g = { id: p.gid++, slot, base, rar, il: Math.max(1, Math.round(il)), plus: 0, aff: [] };
    const pool = D.AFFIX.slice();
    for (let i = 0; i < (E.small(slot) ? Math.ceil(D.RARITY[rar].aff / 2) : D.RARITY[rar].aff); i++) {
      const a = pool.splice((R() * pool.length) | 0, 1)[0]; g.aff.push(rollAff(a, g.il, R, E.small(slot) ? 0.6 : 1));
    }
    if (rar >= 4) g.u = E.uniqueFor(g, R); return g;
  };
  function rollAff(a, il, R, k) { const v = (k || 1) * (a.lo + (a.hi - a.lo) * R()) * (1 + (a.pct ? 0 : 0.08 * (il - 1))); return { id: a.id, v: a.pct ? Math.round(v * 100) / 100 : Math.round(v) }; }
  E.uniqueFor = (g, R) => { const l = Object.keys(D.UNIQUES).filter((k) => D.UNIQUES[k].slot === g.slot); return l[R ? (R() * l.length) | 0 : Math.abs(g.id | 0) % l.length]; };
  E.uniqOf = (p, slot) => { const g = E.gearOf(p, slot); return (g && g.u) || null; };
  // ───── 개조: 덧붙은 능력 한 줄을 다시 뽑고, 지금 것과 비교해 고른다. 뽑은 줄은 고를 때까지 장비에 남아 있다
  E.modCost = (g) => ({ parts: 3 + g.rar * 2 + (g.mod ? g.mod.n : 0) * 2 });
  E.modCan = (p, g, i) => p.fac.bench >= 1 && !!g.aff[i] && !(g.mod && (g.mod.i !== i || g.mod.a));
  E.modRoll = function (p, g, i, R) {
    if (!E.modCan(p, g, i) || !E.canPay(p, E.modCost(g))) return null; R = R || Math.random; E.pay(p, E.modCost(g));
    const has = new Set(g.aff.map((a) => a.id)), pool = D.AFFIX.filter((a) => !has.has(a.id) || a.id === g.aff[i].id), a = rollAff(pool[(R() * pool.length) | 0], g.il, R, E.small(g.slot) ? 0.6 : 1); g.mod = { i, n: (g.mod ? g.mod.n : 0) + 1, a }; return a;
  };
  E.modPick = function (g, yes) { if (!g.mod || !g.mod.a) return false; if (yes) g.aff[g.mod.i] = g.mod.a; delete g.mod.a; return true; };
  // ───── 깊은 밤: 단계 n 의 조건(두 단계마다 하나, 최대 셋)과 갈 수 있는 구역 둘
  E.deepMods = function (n) { const ks = Object.keys(D.DEEP_MODS), k = Math.floor(n / 2), out = []; for (let j = Math.max(0, k - 3); j < k; j++) out.push(ks[j % ks.length]); return out; };
  E.deepZones = function (p, n) { const R = E.rng(n * 977 + p.stats.runs * 31 + 7), a = D.ZONES.map((_, i) => i).filter((i) => i <= D.TOWER || (p.done2 && D.ZONES[i].id !== 'span')), o = []; while (o.length < 2) o.push(a.splice((R() * a.length) | 0, 1)[0]); return o; };
  E.rollRarity = function (R, luck, tier) {
    const l = 1 + luck + tier * 0.7, r = R();
    if (r < 0.006 * l * l) return 4;
    if (r < 0.03 * l * l) return 3;
    if (r < 0.14 * l) return 2;
    if (r < 0.46 * l) return 1;
    return 0;
  };
  E.gearPower = function (g) {
    const m = D.RARITY[g.rar].mul * (1 + 0.13 * (g.il - 1)) * (1 + 0.08 * g.plus);
    return m;
  };
  E.gearScore = function (g) {
    let s = E.gearPower(g) * 100;
    if (g.slot === 'melee') { const b = D.MELEE[g.base]; s *= (b.dmg * b.spd) / 14; }
    if (g.slot === 'gun') { const b = D.GUN[g.base]; s *= (D.gunHit(b) * 0.8) / (40 * Math.sqrt(Math.max(0.1, b.cd) / 0.42)); }
    return Math.round(s + g.aff.length * 12);
  };
  E.gearOf = (p, slot) => p.gear.find((g) => g.id === p.eq[slot]) || null;
  E.xpNeed = (lv) => Math.round((26 + lv * 17 + Math.pow(lv, 1.75) * 3) * (lv < 3 ? 1 + (lv - 1) * 0.5 : lv < 5 ? 2.15 : 2.6));

  E.setN = function (p) { let n = 0; for (const k in p.eq) { const g = E.gearOf(p, k); if (g && D[E.SLOTS[k]][g.base].who === p.char) n++; } return n; };
  E.stats = function (p) {
    const b = D.CHARS[p.char].base;
    const s = { hp: b.hp + (p.lv - 1) * 6, atk: b.atk + (p.lv - 1) * 0.05, spd: b.spd, crit: b.crit, bag: b.bag, luck: b.luck,
      aspd: 1, cdmg: 0.6, armor: 0, stam: 100, streg: 1, search: 1, sxp: 1, leech: 0, hush: 0, sneak: 0, counter: 0.3,
      burn: 0, shock: 0, boom: 0, saver: 0, gun: 1, cdr: 0, reach: 1, fin: 1, hpPct: 0, ward: 0, cut: 0, charge: 0, focus: 0, back: 0, skl: 0, bladeD: 0, bluntD: 0, gunD: 0 };
    const add = (st, n) => { for (const k in st) s[k] = (s[k] || 0) + st[k] * n; };
    for (const c in p.cards) add(D.CARDS[c].st, E.cardN(p, c));
    for (const j of p.jobs) add(D.JOBS[j].st, 1);
    for (const id in p.tree) if (D.NODE[id] && D.NODE[id].st) add(D.NODE[id].st, p.tree[id]);
    for (const i of p.dexGot) if (D.DEXREW[i] && D.DEXREW[i].st) add(D.DEXREW[i].st, 1);
    for (const slot in p.eq) {
      const g = E.gearOf(p, slot); if (!g) continue;
      const m = E.gearPower(g);
      if (slot === 'armor') { const a = D.ARMOR[g.base]; s.hp += Math.round(a.hp * m); s.armor += a.armor * Math.min(2, Math.sqrt(m)); }
      if (slot === 'charm' || E.small(slot)) add(E.gearSt(g), 1);
      for (const a of g.aff) s[a.id] += a.v; if (g.fit) for (const k of g.fit) if (k) add(D.PART[k].st, 1);
      if (slot === 'melee' && D.MELEE[g.base].crit) s.crit += D.MELEE[g.base].crit;
    }
    for (const id in p.picks) if (p.picks[id] >= 0) { const o = E.spotOf(p, id, p.picks[id]); if (o && o.st) add(o.st, 1); }
    E.campSt(p, add);
    { const n = E.setN(p), S = D.SET[p.char]; if (n >= 3) add(S.two, 1); if (n >= 6) add(S.all, 1); }
    { const w = E.gearOf(p, 'melee'); if (w && D.CLS[w.base] === 'blade' && E.msLv(p, 'blade') >= 6) { s.crit += 0.08; s.cdmg += 0.25; } }
    s.hp += [0, 12, 26, 45][p.fac.bed]; s.luck += [0, 0.08, 0.16, 0.26][p.fac.radio];
    s.hp = Math.round(s.hp * (1 + s.hpPct) * E.satMul(p)[0]);
    s.atk *= E.satMul(p)[1];
    s.armor = Math.min(0.6, s.armor); s.cdr = Math.min(0.5, s.cdr); s.hush = Math.min(0.75, s.hush); s.crit = Math.min(0.85, s.crit);
    return s;
  };
  // ───── 스킬 트리. 칸 이름: 몸 f1·s2 …, 스킬 q/e/r + p(위력) c(숙련) s(범위) a·b(갈림길)
  // 장비를 바꿨다고 치고 능력을 센다. 원래 것은 건드리지 않는다
  E.withGear = (p, g) => { const q = Object.assign({}, p); q.eq = Object.assign({}, p.eq, { [g.slot]: g.id }); q.gear = p.gear.includes(g) ? p.gear : p.gear.concat(g); return q; };
  E.cardN = (p, c) => (p.cards[c] || 0) + ((p.cg && p.cg[c]) || 0);
  E.withCard = (p, c, evo, gr) => { const q = Object.assign({}, p); if (evo) q.evos = p.evos.concat(evo); else { q.cards = Object.assign({}, p.cards, { [c]: (p.cards[c] || 0) + 1 }); q.cg = Object.assign({}, p.cg || {}, { [c]: ((p.cg && p.cg[c]) || 0) + D.GRADE[gr || 0].b }); } return q; };
  E.rollGrade = (p, R) => { const s = E.stats(p), up = 1 + p.lv * 0.035 + s.luck * 0.8, w = D.GRADE.map((g, i) => g.w * (i ? Math.pow(up, i * 0.6 + 0.4) : 1)); let r = R() * w.reduce((a, b) => a + b, 0); for (let i = 0; i < w.length; i++) { r -= w[i]; if (r <= 0) return i; } return 0; };
  // 싸움에 쓰는 값 한 장: 이름, 값, 적는 법(n 정수, p 백분율, x 소수)
  E.sheet = function (p) {
    const s = E.stats(p), w = E.gearOf(p, 'melee'), gn = E.gearOf(p, 'gun'), b = w ? D.MELEE[w.base] : { dmg: 0, spd: 1, range: 0 }, o = [];
    const add = (id, name, v, f, k) => o.push({ id, name, v, f: f || 'p', k: k || 1 });
    add('dmg', '근접 피해', w ? b.dmg * 1.2 * E.gearPower(w) * s.atk * E.armMul(p, s, w) : 0, 'n', 9); add('spd1', '공격 속도', b.spd * s.aspd, 'x', 8); if (gn) { const q = D.GUN[gn.base]; add('gun', '총 피해', D.gunHit(q) * E.gearPower(gn) * s.atk * s.gun * E.armMul(p, s, gn), 'n', 5); add('gspd', '총 연사', (1 + (s.aspd - 1) * 0.6) / q.cd, 'x', 4); }
    add('hp', '체력', s.hp, 'n', 9); add('armor', '피해 감소', s.armor, 'p', 8); add('crit', '치명타', s.crit, 'p', 7); add('cdmg', '치명 피해', s.cdmg, 'p', 5); add('cdr', '재사용 감소', s.cdr, 'p', 6); add('skl', '스킬 피해', 1 + s.skl, 'p', 5); add('leech', '처치 회복', s.leech, 'n', 4); add('burn', '발화', s.burn, 'p', 5); add('shock', '감전', s.shock, 'p', 5); add('boom', '시체 폭발', s.boom, 'p', 5);
    add('spd', '이동 속도', s.spd, 'p', 4); add('reach', '사거리', b.range * s.reach, 'n', 3); add('stam', '기력', s.stam, 'n', 2); add('streg', '기력 회복', s.streg, 'p', 2); add('luck', '행운', s.luck, 'p', 3); add('bag', '가방', s.bag, 'n', 3); add('search', '수색 속도', s.search, 'p', 2); add('hush', '소음 감소', s.hush, 'p', 1); add('counter', '회피 뒤 첫 타', s.counter, 'p', 3); add('fin', '마무리 피해', s.fin, 'p', 4); return o;
  };
  E.fmt = (r, v) => (r.f === 'n' ? String(Math.round(v)) : r.f === 'x' ? v.toFixed(2) : Math.round(v * 100) + '%');
  // 바뀌는 것만: [{ name, a, b, up }]. 많이 바뀌고 싸움에 중요한 것부터
  E.diff = function (p, q) { const A = E.sheet(p), B = E.sheet(q), o = []; for (const b of B) { const a = A.find((x) => x.id === b.id) || Object.assign({}, b, { v: 0 }), x = E.fmt(b, a.v), y = E.fmt(b, b.v); if (x !== y) o.push({ id: b.id, name: b.name, a: x, b: y, up: b.v > a.v, w: b.k * Math.min(1, Math.abs(b.v - a.v) / Math.max(0.12, Math.abs(a.v)) + 0.15) }); } for (const a of A) if (!B.some((x) => x.id === a.id)) o.push({ id: a.id, name: a.name, a: E.fmt(a, a.v), b: '없음', up: false, w: a.k }); return o.sort((x, y) => y.w - x.w); };
  // 전투력: 주는 피해와 버티는 힘을 곱한 것. 같은 자리의 장비를 견주는 데만 쓴다. 1.10 은 열에 하나쯤 세다는 뜻
  E.power = function (p) {
    const s = E.stats(p), w = E.gearOf(p, 'melee'), gn = E.gearOf(p, 'gun'), b = w ? D.MELEE[w.base] : { dmg: 1, spd: 1 }, has = (k) => Object.values(p.eq).some((id) => id && (p.gear.find((g) => g.id === id) || {}).base === k);
    const gk = D.CHARS[p.char].spec === 'gun' ? 2.2 : 1; let off = (w ? b.dmg * E.gearPower(w) * E.armMul(p, s, w) : 1) * s.atk * b.spd * s.aspd * (1 + s.crit * s.cdmg) * (1 + 0.55 * s.burn + 0.35 * s.shock + 0.12 * s.boom); off *= 0.68 + 0.32 * (1 + s.skl) / (1 - Math.min(0.5, s.cdr)); if (gn) { const q = D.GUN[gn.base]; off += 0.18 * gk * q.dmg * Math.min(3, q.pellets) * (q.burst || 1) * (q.boom ? 1.4 : 1) * E.gearPower(gn) * E.armMul(p, s, gn) * s.atk * s.gun / Math.max(0.08, q.cd) * 0.6; }
    let ehp = (s.hp / (1 - s.armor)) * (1 + 0.012 * s.leech); let m = 1 + 0.12 * (s.spd - 1) + 0.04 * s.luck + 0.0012 * s.bag + 0.0004 * s.stam + 0.02 * s.streg + 0.03 * s.hush; for (const k in PV) if (has(k)) m *= 1 + PV[k]; for (const k in p.eq) { const g = E.gearOf(p, k); if (g && g.u) m *= 1.12; }
    return off * Math.pow(ehp, 0.9) * m;
  };
  const PV = { hardhat: 0.03, gasmask: 0.02, goggles: 0.03, beanie: 0.035, work: 0.035, leather: 0.04, tactical: 0.04, rubber: 0.025, cargo: 0.02, knee: 0.04, denim: 0.025, boots: 0.025, sneakers: 0.03, hiking: 0.045, soft: 0.02, scoot: 0.03, halfg: 0.04, tights: 0.02, aircush: 0.03, rescue: 0.02, latex: 0.04, resq: 0.025, duty: 0.02, weld: 0.03, iron: 0.035, chaps: 0.04, steelt: 0.025 };
  // 지금 낀 것과 바꿔 끼면 전투력이 몇 배가 되나
  E.gain = (p, g) => E.power(E.withGear(p, g)) / E.power(p) - 1;
  E.better = (p, g) => { const c = E.gearOf(p, g.slot); return c !== g && (!c || E.gain(p, g) > 0.004); };
  E.bestOf = (p, slot, pool) => (pool || p.gear).filter((x) => x.slot === slot).map((x) => [x, E.power(E.withGear(p, x))]).sort((a, b) => b[1] - a[1]).map((x) => x[0]);
  const SK = ['q', 'e', 'r'];
  // 갈림길의 세기: 재사용이 긴 스킬일수록 세다
  E.forkVal = function (id, f) {
    const z = Math.max(1, Math.min(3.2, D.SKILLS[id].cd / 8)), r1 = (v) => Math.round(v * 10) / 10, o = { z };
    if (f === 'echo') o.v = Math.round(125 * z); if (f === 'guard') { o.t = r1(2.2 + 0.9 * z); o.c = 60; o.v = Math.round(90 + 40 * z); } if (f === 'haste') { o.t = r1(2.4 + 1.9 * z); o.v = 30; } if (f === 'drain') { o.t = r1(2.6 + 1.4 * z); o.v = 2.2; o.m = 0.08 + 0.05 * z; }
    if (f === 'chain') { o.n = Math.round(2 + 3 * z); o.v = 75; } if (f === 'refund') { o.t = r1(3 + 2 * z); o.v = 22; } if (f === 'burn') { o.t = r1(3 + 1.8 * z); o.v = 24; } const t = (D.TREE.tune[id] || {})[f]; return Object.assign(o, t);
  };
  E.forkDesc = (id, f) => { const v = E.forkVal(id, f); return D.TREE.forks[f].replace(/\{(\w)\}/g, (_, k) => v[k]); };
  // ───── 일곱 분야. 칸마다 드는 점수가 다르고, 같은 분야에 쓴 점수가 쌓여야 다음 칸이 열린다
  E.treeUsed = (p, f) => { let n = 0; for (const id in p.tree) { const q = D.NODE[id]; if (q && (!f || q.f === f)) n += q.cost * p.tree[id]; } return n; };
  E.treePts = (p) => p.lv - 1 + (p.tp || 0) - E.treeUsed(p);
  E.treeNode = function (p, id) { const n = D.NODE[id], rank = p.tree[id] || 0, used = E.treeUsed(p, n.f), left = n.need - used; return { max: n.max, rank, cost: n.cost, open: left <= 0, why: left > 0 ? `${D.FIELDS[n.f].name}에 ${left}점 더 쓰면 열린다` : '' }; };
  E.treeUp = function (p, id) { const n = E.treeNode(p, id); if (E.treePts(p) < n.cost || !n.open || n.rank >= n.max) return false; p.tree[id] = n.rank + 1; return true; };
  E.treeReset = (p) => { p.tree = {}; };
  // ───── 숙련: 쌓인 값에서 단계를 센다
  const lvOf = (xp, T) => { let l = 1, r = xp || 0; while (l < T.max && r >= T.need(l)) r -= T.need(l++); return { lv: l, xp: r, need: l < T.max ? T.need(l) : 0 }; }, sumOf = (l, T) => { let n = 0; for (let i = 1; i < l; i++) n += T.need(i); return n; };
  E.ms = (p, c) => lvOf(p.wm[c], D.MASTER); E.msLv = (p, c) => E.ms(p, c).lv; E.sk = (p, id) => lvOf(p.sk[id], D.SKLV); E.skLv = (p, id) => E.sk(p, id).lv;
  E.armMul = function (p, s, g) { const c = D.CLS[g.base]; return (1 + (E.msLv(p, c) - 1) * D.MASTER.dmg) * (1 + (s[c + 'D'] || 0)) * (D.CHARS[p.char].spec === c ? 1 + D.MASTER.specDmg : 1) * (1 + 0.02 * E.dexStar(p, 'arm', g.base)); };
  // 오르면 새 단계를 돌려준다
  E.addMs = function (p, c, n) { const a = E.msLv(p, c); if (a >= D.MASTER.max) return 0; p.wm[c] += n * (D.CHARS[p.char].spec === c ? D.MASTER.spec : 1); const b = E.msLv(p, c); return b > a ? b : 0; };
  E.addSk = function (p, id, n) { const a = E.skLv(p, id); if (a >= D.SKLV.max) return 0; p.sk[id] = (p.sk[id] || 0) + n; const b = E.skLv(p, id); return b > a ? b : 0; };
  // 변형: 0·1 은 셋 중 하나, 2 는 갈림길 둘 중 하나
  E.twOpts = (id, t) => (t < 2 ? D.SKT[id][t] : D.TREE.pick[id].map((q) => q[0]));
  E.twName = (id, t, w) => (t < 2 ? D.TWIST[w].name : (D.TREE.pick[id].find((q) => q[0] === w) || [])[1]);
  E.twDesc = function (id, t, w) { if (t > 1) return E.forkDesc(id, w); const K = D.SKILLS[id]; if (!K.mul && w === 'heavy') return '효과 +30%, 재사용 시간 +15%'; if (!K.mul && w === 'giant') return K.r || K.push || K.dist ? '범위 +35%' : '효과 +20%'; if (!K.mul && w === 'more') return '횟수 +40%'; return D.TWIST[w].desc; };
  E.twOf = (p, id) => p.tw[id] || [];
  E.twSet = function (p, id, t, w) { if (E.skLv(p, id) < D.SKLV.tiers[t] || !E.twOpts(id, t).includes(w)) return false; (p.tw[id] = p.tw[id] || [null, null, null])[t] = w; return true; };
  E.twPend = function (p) { const o = []; for (const id of E.skillsOf(p)) D.SKLV.tiers.forEach((l, t) => { if (E.skLv(p, id) >= l && !E.twOf(p, id)[t]) o.push({ id, t }); }); return o; };
  E.minorPend = (p) => !p.minor && p.jobs.length > 0 && p.lv >= D.MINOR_LV;
  // ───── 도감
  E.newDex = () => ({ foe: {}, boss: {}, arm: {}, wear: {}, uniq: {}, secret: {} });
  E.dexN = (p, c, k) => (c === 'skill' ? (p.sk[k] === undefined ? 0 : E.skLv(p, k)) : (p.dex[c] || {})[k] || 0);
  E.dexStar = (p, c, k) => { const n = E.dexN(p, c, k); return D.DEX[c].tiers.filter((t) => n >= t).length; };
  E.dexAdd = function (p, c, k, n) { const a = E.dexStar(p, c, k); p.dex[c][k] = (p.dex[c][k] || 0) + (n || 1); return E.dexStar(p, c, k) > a; };
  E.dexGear = function (p, g) { let up = E.dexAdd(p, g.slot === 'melee' || g.slot === 'gun' ? 'arm' : 'wear', g.base); if (g.u) up = E.dexAdd(p, 'uniq', g.u) || up; return up; };
  E.dexTotal = (p) => { let n = 0; for (const c in D.DEX) for (const k of D.DEX[c].keys()) n += E.dexStar(p, c, k); return n; };
  E.dexReady = (p) => { const n = E.dexTotal(p); return D.DEXREW.map((_, i) => i).filter((i) => D.DEXREW[i].at <= n && !p.dexGot.includes(i)); };
  E.dexClaim = function (p, i, R) { const w = D.DEXREW[i]; if (!w || !E.dexReady(p).includes(i)) return null; p.dexGot.push(i); if (w.reroll) p.rerolls += w.reroll; if (w.tp) p.tp += w.tp; if (w.gear) { R = R || Math.random; const g = E.makeGear(p, R, E.rollSlot(R), null, w.gear, E.lootLv(p) + 0.5); p.gear.push(g); E.dexGear(p, g); return { g }; } return {}; };
  // 옛 기록(트리 1판)을 새 성장으로 옮긴다: 쓴 점수는 모두 돌려주고, 골라 둔 갈림길은 8레벨 변형으로 남긴다
  E.upgrade2 = function (p) {
    const old = p.tree || {}, ids = E.skillsOf(p), spec = D.CHARS[p.char].spec, L = (m, k) => Math.max(1, Math.min(m, Math.floor(1 + p.lv * k)));
    p.tree = {}; p.tv = 2; p.wm[spec] = sumOf(L(8, 0.38), D.MASTER); const w = E.gearOf(p, 'melee'); if (w && D.CLS[w.base] !== spec) p.wm[D.CLS[w.base]] = sumOf(L(7, 0.34), D.MASTER);
    ids.forEach((id, i) => { const k = SK[i], f = old[k + 'a'] ? 0 : old[k + 'b'] ? 1 : -1, l = Math.max(f >= 0 ? 8 : 1, L(8, [0.38, 0.33, 0.26][i])); p.sk[id] = sumOf(l, D.SKLV); if (f >= 0) p.tw[id] = [null, null, D.TREE.pick[id][f][0]]; });
    for (const g of p.gear) E.dexGear(p, g); for (const z of D.ZONES) if (p.zones[z.id] && p.zones[z.id].boss) p.dex.boss[z.boss] = 1; const n = (p.stats && p.stats.kills) || 0; for (const [k, m] of [['walker', 0.4], ['runner', 0.2], ['crawler', 0.13], ['spitter', 0.1], ['screamer', 0.05], ['bloater', 0.06], ['riot', 0.04]]) if (n * m >= 1) p.dex.foe[k] = Math.floor(n * m);
    p.moved = Object.keys(old).length ? 2 : 1;
  };
  // 레벨과 변형을 반영한 스킬 값
  E.skill = function (p, i) {
    const id = E.skillsOf(p)[i]; if (!id) return null; const k = Object.assign({}, D.SKILLS[id]), lv = E.skLv(p, id), tw = E.twOf(p, id), has = (q) => tw[0] === q || tw[1] === q; k.id = id; k.lv = lv; k.tw = tw;
    const all = (v, soft) => { if (k.mul) k.mul *= v; if (k.pct) k.pct *= 1 + (v - 1) * 0.6; if (k.st) { k.st = Object.assign({}, k.st); for (const q in k.st) k.st[q] *= 1 + (v - 1) * 0.7; } if (!k.mul && !k.pct && !k.st && k.dur) k.dur *= 1 + (v - 1) * (soft || 0.6); };
    all(1 + (lv - 1) * D.SKLV.mul); k.cd *= 1 - (lv - 1) * D.SKLV.cd;
    if (has('quick')) k.cd *= 0.76; if (has('heavy')) { all(1.42, 0.75); k.cd *= 1.15; } if (has('blood')) all(1.6); if (has('long') && k.dur) k.dur *= 1.5; if (has('more') && k.n) { k.n = Math.ceil(k.n * 1.4); if (k.mul) k.mul *= 0.92; }
    if (has('giant')) { let hit = false; for (const q of ['r', 'dist', 'push']) if (k[q]) { k[q] *= 1.35; hit = true; } if (k.mul) k.mul *= hit ? 1.08 : 1.2; else if (!hit) all(1.3); }
    k.fork = tw[2] || null; return k;
  };
  E.skillsOf = function (p) {
    const a = [D.CHARS[p.char].skill]; for (const j of p.jobs) a.push(D.JOBS[j].skill); return a;
  };
  E.addXp = function (p, n) {
    p.xp += n; let up = 0;
    while (p.xp >= E.xpNeed(p.lv)) { p.xp -= E.xpNeed(p.lv); p.lv++; p.pend++; up++; if (p.lv % 3 === 0) p.rerolls++; }
    return up;
  };
  E.jobPending = (p) => p.jobs.length < D.JOB_LV.length && p.lv >= D.JOB_LV[p.jobs.length];
  E.jobChoices = (p) => (p.jobs.length === 0 ? D.CHARS[p.char].jobs : D.JOBS[p.jobs[0]].next);
  E.chooseJob = function (p, j) { if (E.jobPending(p) && E.jobChoices(p).includes(j)) p.jobs.push(j); };
  // 카드 c 가 재료인 진화들. left: 이 카드를 고른 뒤 더 필요한 장수, mate: 짝 카드가 이미 필요 단계인가
  E.evoHints = function (p, c) {
    const out = [];
    for (const e in D.EVOS) {
      const v = D.EVOS[e]; if (p.evos.includes(e) || !v.from.includes(c) || (p.cards[c] || 0) >= v.need) continue;
      const o = v.from.find((x) => x !== c), oh = Math.min(v.need, p.cards[o] || 0);
      out.push({ evo: e, other: o, mate: oh >= v.need, left: v.need - (p.cards[c] || 0) - 1 + v.need - oh });
    }
    return out.sort((a, b) => a.left - b.left);
  };
  E.rollCards = function (p, R) {
    const out = [];
    for (const e in D.EVOS) {
      if (p.evos.includes(e)) continue;
      const v = D.EVOS[e];
      if (v.from.every((c) => (p.cards[c] || 0) >= v.need)) { out.push({ evo: e }); break; }
    }
    const pool = {};
    for (const c in D.CARDS) {
      const r = p.cards[c] || 0; if (r >= D.CARDS[c].max || (c === 'saver' && !p.eq.gun)) continue; // 총이 없으면 총 카드는 안 나온다
      pool[c] = r > 0 ? 1.7 : 1; // 이미 고른 카드가 더 자주 나와 빌드가 모인다
      if (E.evoHints(p, c).some((h) => h.mate)) pool[c] = C.evoWeight; // 짝이 준비됐으면 마지막 조각이 잘 나온다
    }
    while (out.length < 3 && Object.keys(pool).length) { const c = wpick(R, pool); delete pool[c]; out.push({ card: c, gr: E.rollGrade(p, R) }); }
    return out;
  };
  E.pickCard = function (p, c) {
    if (p.pend <= 0) return;
    if (c.evo) p.evos.push(c.evo); else { p.cards[c.card] = (p.cards[c.card] || 0) + 1; if (c.gr) { if (!p.cg) p.cg = {}; p.cg[c.card] = (p.cg[c.card] || 0) + D.GRADE[c.gr].b; } }
    p.pend--;
  };
  // 되돌리기: 카드 전부를 다시 고른다
  E.respecCost = (p) => ({ meds: 2 + Math.floor(p.lv / 4), water: 2 });
  E.respec = function (p, jobsToo) {
    const c = E.respecCost(p); if (!E.canPay(p, c)) return false; E.pay(p, c);
    let n = p.evos.length; for (const k in p.cards) n += p.cards[k];
    p.cards = {}; p.cg = {}; p.evos = []; p.pend += n; if (jobsToo) { p.jobs = []; p.minor = null; } return true;
  };
  E.canPay = (p, c) => { for (const k in c) if ((p.mats[k] || 0) < c[k]) return false; return true; };
  E.pay = (p, c) => { for (const k in c) p.mats[k] -= c[k]; };
  E.upgradeFacility = function (p, f) {
    const F = D.FACILITIES[f], l = p.fac[f]; if (l >= F.max || !E.canPay(p, F.cost[l])) return false;
    E.pay(p, F.cost[l]); p.fac[f]++; return true;
  };
  E.itemMax = (p, i) => D.CRAFTS[i].max + ((D.CRAFTS[i].as || i) === 'bandage' && p.fac.clinic >= 3 ? 2 : 0);
  // 남는 재료를 이웃과 바꾼다
  E.trade = (p, give, get) => { if (give === get || !D.MATS[give] || !D.MATS[get] || (p.mats[give] || 0) < D.TRADE) return false; p.mats[give] -= D.TRADE; p.mats[get] = (p.mats[get] || 0) + 1; return true; };
  E.craft = function (p, id, R) {
    const c = D.CRAFTS[id]; if (!c || !E.canPay(p, c.cost)) return null; if (c.as) id = c.as;
    if (c.max && (id === 'mind' ? p.rerolls : p.items[id]) >= E.itemMax(p, id)) return null;
    E.pay(p, c.cost);
    if (id === 'ammo') { p.mats.ammo += 6; return true; } if (id === 'mind') { p.rerolls++; return true; }
    if (id === 'crate') {
      R = R || Math.random;
      const slot = E.rollSlot(R);
      let rar = E.rollRarity(R, E.stats(p).luck, 1.2);
      p.pity++; if (p.pity >= 7 && rar < 3) rar = 3; if (rar >= 3) p.pity = 0;
      const g = E.makeGear(p, R, slot, null, rar, E.lootLv(p)); p.gear.push(g); E.dexGear(p, g); return g;
    }
    p.items[id]++; return true;
  };
  E.lootLv = function (p) { let l = 1; for (const z of D.ZONES) if (p.zones[z.id].visits) l = Math.max(l, E.zone(p, D.ZONES.indexOf(z)).lv); return Math.max(l, Math.min(p.lv, l + 3)); };
  E.plusMax = (p) => [2, 5, 8, 12][p.fac.bench];
  E.plusCost = (g) => ({ scrap: 2 + g.plus * 2 + g.rar, parts: Math.floor(g.plus / 2) + (g.rar >= 3 ? 1 : 0) });
  E.enhance = function (p, g) { if (g.plus >= E.plusMax(p)) return false; const c = E.plusCost(g); if (!E.canPay(p, c)) return false; E.pay(p, c); g.plus++; g.il = Math.max(g.il, Math.min(E.lootLv(p), g.il + 1)); return true; };
  E.salvage = function (p, g) {
    if (Object.values(p.eq).includes(g.id)) return null;
    p.gear = p.gear.filter((x) => x !== g);
    const got = { scrap: 2 + g.rar * 2 + Math.round(g.plus * (g.plus + 1) * 0.6), parts: g.rar + Math.floor((g.plus * g.plus) / 8) + E.fitOf(g).length * 2 }; for (const k in got) p.mats[k] += got[k]; return got;
  };
  E.equip = (p, g) => { p.eq[g.slot] = g.id; };
  E.unequip = (p, slot) => { if (slot !== 'melee') p.eq[slot] = null; };
  // ───── 길: path 는 지나온 곳, picks 는 갈림길에서 고른 것(0·1 공용, 2 그 사람만의 것), slot 은 몇 번째로 만난 구역인가(난이도)
  E.wayAt = (p) => (p.path.length ? p.path[p.path.length - 1] : 'home'); E.wayNext = (p) => D.WAY[E.wayAt(p)].to;
  E.zoneOpen = (p, i) => { const id = D.ZONES[i].id; return !!(p.ended || p.zones[id].boss || p.path.includes(id) || E.wayNext(p).includes(id)); };
  E.slotOf = function (p, i) { const id = D.ZONES[i].id; if (p.slot[id] !== undefined) return p.slot[id]; let n = 0; for (const z of D.ZONES) if (p.zones[z.id].boss) n++; return Math.min(D.TOWER, n); };
  // 구역의 난이도는 몇 번째로 만났는지로 정한다. 어느 길로 가도 같은 만큼 어렵다
  E.zone = function (p, i) { const z0 = D.ZONES[i], n = E.slotOf(p, i), q = D.ZONES[n]; const T = E.tough(p, n); if (!n) return Object.assign({}, z0, { hpK: z0.hpK * T[0], dmgK: z0.dmgK * T[1], bhp: T[0], bdmg: T[1] }); const z = z0; const a = D.BOSSES[z.boss], b = D.BOSSES[q.boss]; const last = i === D.TOWER ? 1.2 : 1; return Object.assign({}, z, { lv: q.lv, hpK: q.hpK * T[0], dmgK: q.dmgK * T[1], dens: q.dens, bhp: (b.hp / a.hp) * last * T[0], bdmg: (b.dmg / a.dmg) * Math.sqrt(last) * T[1], bxp: b.xp / a.xp }); };
  E.spotOf = (p, id, k) => (k === 2 ? D.SPOTS[id].who[p.char] : D.SPOTS[id].pick[k]);
  E.takeSpot = function (p, id, k, R) {
    if (!E.wayNext(p).includes(id) || p.picks[id] !== undefined || !p.pass[id]) return null; R = R || Math.random; const o = E.spotOf(p, id, k), out = { o, g: null }; p.picks[id] = k; p.path.push(id);
    for (const m in o.mats || {}) p.mats[m] = (p.mats[m] || 0) + o.mats[m]; for (const m in o.items || {}) p.items[m] = (p.items[m] || 0) + o.items[m]; if (o.rr) p.rerolls += o.rr; if (o.tp) p.tp += o.tp;
    if (o.gear || o.own) { let sl = E.rollSlot(R), b = null; if (o.own) { const l = []; for (const q in E.SLOTS) for (const c in D[E.SLOTS[q]]) if (D[E.SLOTS[q]][c].who === p.char) l.push([q, c]); const no = l.filter((q) => { const g = E.gearOf(p, q[0]); return !g || g.base !== q[1]; }), v = no.length ? no : l, a = v[(R() * v.length) | 0]; sl = a[0]; b = a[1]; } out.g = E.makeGear(p, R, sl, b, o.gear || o.own, E.lootLv(p) + 1); p.gear.push(out.g); E.dexGear(p, out.g); }
    return out;
  };
  E.healAmt = (p) => [35, 50, 70, 95][p.fac.clinic] + p.lv * 2;
  E.nextDay = function (p) {
    p.day++;
    p.mats.food += p.fac.farm; p.mats.water += p.fac.rain;
    const f = p.mats.food > 0, w = p.mats.water > 0;
    if (f) p.mats.food--; if (w) p.mats.water--;
    p.hungry = !(f && w);
  };

  // 자루(sack: 가방·우두머리 재료·장비)를 은신처로 옮기고 하루를 넘긴다. how 가 dead 면 재료 40%와 장비 절반만 남는다
  E.settle = function (p, sack, how) {
    const keep = how === 'dead' ? D.DIFF[p.diff].keep : 1, bag = Object.assign({}, sack.bag), worn = sack.worn || [], all = sack.gear || [], got = all.filter((g) => !worn.includes(g.id)), res = { how, mats: {}, lost: {}, gear: got, gearLost: 0 };
    for (const k in sack.free) bag[k] = (bag[k] || 0) + sack.free[k];
    p.fed = false; for (const k in bag) { const g = Math.floor(bag[k] * keep + 1e-6); res.mats[k] = g; if (bag[k] - g) res.lost[k] = bag[k] - g; p.mats[k] = (p.mats[k] || 0) + g; }
    if (how === 'dead') { p.stats.deaths++; res.gear = got.filter((g, i) => g.rar >= 3 || i % 2 === 0); res.gearLost = got.length - res.gear.length; }
    for (const g of res.gear) p.gear.push(g); if (worn.length) res.gear = all.filter((g) => worn.includes(g.id)).concat(res.gear); res.worn = worn; p.stats.time += sack.t || 0; p.away = null; E.nextDay(p); res.day = p.day; return res;
  };
  // 탐사 도중 앱이 꺼졌던 세이브. 마지막 저장이 안전한 때(safe)였으면 짐이 그대로고, 싸우거나 쫓기던 중이면 쓰러진 것과 같다. safe 가 없는 옛 저장은 전과 같이 센다
  E.settleAway = function (p) { const a = p.away; if (!a) return null; const fee = a.order && a.order.up ? a.order.fee : 0; const r = E.settle(p, a, a.first || a.safe ? 'escape' : 'dead'); p.mats.parts += fee; r.order = a.order || null; r.fee = fee; return r; };

  // 오늘의 의뢰 3장. 날짜와 구역으로 정해지므로 창을 닫았다 열어도 그대로다. 첫 탐사에는 없다
  E.offers = function (p, zi) {
    if (!p.stats.runs) return []; const R = E.rng(p.day * 7919 + zi * 131 + p.stats.runs * 17 + 5), z = D.ZONES[zi], ids = Object.keys(D.ORDERS), out = [];
    while (out.length < 3) { const id = ids.splice((R() * ids.length) | 0, 1)[0], o = D.ORDERS[id], f = { id, star: o.star, need: o.need }; if (id === 'stock') { f.mat = wpick(R, z.loot); if (D.MATS[f.mat].val > 2) f.need = o.needRare; } out.push(f); }
    return out.sort((a, b) => a.star - b.star);
  };
  E.orderText = (f, zi, k) => D.ORDERS[f.id][k].replace('{mat}', f.mat ? D.MATS[f.mat].name : '').replace('{n}', f.need).replace('{who}', D.BOUNTY[D.ZONES[zi].id]);

  // ═════════ 탐사 한 판 ═════════
  const G = 1750, STEP = 1 / 60;
  const PW = 24, PH = 62;
  E.STEP = STEP;

  const KEEP = ['plats', 'conts', 'foes', 'drops', 'props', 'wires', 'exits', 'clouds'], zone1 = (r) => r.zi > 0;
  // 배경마다 어울리는 상자와 발판
  const PALETTE = D.PALETTE;
  class Run {
    constructor(p, zoneIdx, seed, opt) { // opt: { order: E.offers 의 한 장, up: 웃돈 }
      opt = opt || {};
      if (p.items.meal > 0) { p.items.meal--; p.fed = true; } else p.fed = false;
      this.p = this.cp = p; this.mate = opt.mate || null; this.bench = null; this.downs = []; this.zi = zoneIdx; this.mini = opt.mini || ''; this.wx = E.wx(p, p.day); this.pal = E.palOf(p); this.z = this.mini ? E.miniZone(p, this.mini) : opt.deep ? D.ZONES[zoneIdx] : opt.re ? E.reZone(p, zoneIdx) : E.zone(p, zoneIdx); this.deep = opt.deep || 0; this.dm = {}; this.re = opt.re ? 1 : 0; this.daily = opt.daily ? 1 : 0; for (const k of opt.mods || []) this.dm[k] = 1; this.third = opt.third ? { cp: opt.third, b: null } : null; if (this.deep) for (const k of E.deepMods(this.deep)) this.dm[k] = 1; this.R = E.rng(seed); this.seed = seed;
      this.mod = {}; this.rule = this.z.rule; this.rs = {}; this.props = []; this.wires = []; this.ruleUi = null; this.order = null; this.evt = null;
      this.st = this.calc(); this.t = 0; this.time = this.z.time; this.night = false; this.dusk = false; this.first = p.stats.runs === 0; this.nightSpawn = 0;
      this.ev = []; this.over = null; this.stop = 0; this.slow = 0;
      const visits = this.mini ? 0 : p.zones[this.z.id].visits; this.elv = this.deep ? D.DEEP.lv + D.DEEP.lvUp * this.deep : this.z.lv + Math.min(6, visits * 0.5); if (this.deep) this.time = this.dm.long ? 0.01 : D.DEEP.time; this.span = this.deep ? 90 : this.z.time;
      this.plats = []; this.conts = []; this.foes = []; this.shots = []; this.clouds = []; this.bombs = []; this.traps = []; this.haz = []; this.blind = 0; this.turrets = []; this.drops = []; this.exits = []; this.deco = [];
      this.bag = {}; this.bagN = 0; this.free = {}; this.swapped = {}; this.clear2(); this.gearGot = []; this.worn = []; this.kit = Object.values(p.eq).filter(Boolean); this.offer = null; this.eid = 1; this.hits = 0;
      this.log = { kills: 0, dmgTaken: 0, dmgDealt: 0, searched: 0, dodges: 0, perfect: 0, bandages: 0, skills: 0, xp: 0, levels: 0, idle: 0, by: {}, bossTime: 0, fullBag: 0, swaps: 0, bossMat: 0, bossMatGot: 0, contDay: 0, contNight: 0, gearDay: [], gearNight: [], opens: 0, rule: 0, ruleHit: 0, event: null };
      this.streak = 0; this.streakT = 0; this.bestStreak = 0;
      this.build(); this.placeRule(); if (!this.deep) this.placeOrder(opt); this.placeEvent(); this.placeCamp();
      this.pl = { x: 150, y: 0, vx: 0, vy: 0, dir: 1, ground: true, hp: this.st.hp, stam: this.st.stam, combo: 0, atkT: 0, atkDur: 0, atkHit: null, atkBuf: 0, comboT: 0, air: false,
        atkLock: 0, turn: 0, rip: 0, block: 0, acc: 0, accT: 0, pass: null, step: null, ward: 0, calm: 0, chg: 0, runD: 0, jumpBuf: 0, coyote: 0, dodgeT: 0, dodgeCd: 0, inv: 0, hurt: 0, cds: [0, 0, 0], gunCd: 0, gunN: 0, guard: 0, counter: 0, stealth: 0, buffs: [], bul: 0, bulStore: 0, fort: 0, wound: 0, finT: 0, echo: 0, dbl: false,
        search: null, use: 0, drop: 0, cast: 0, castKind: null, flurry: null, w: PW, h: PH, walkT: 0 };
      this.wep = E.gearOf(p, 'melee'); this.gun = E.gearOf(p, 'gun');
      if (!this.mini) p.zones[this.z.id].visits++; p.stats.runs++;
    }
    emit(t, o) { o = Object.assign({}, o); o.t = t; this.ev.push(o); } // 사본에 이름을 달아 원래 객체의 t 를 덮지 않는다
    // ───── 구역 생성: 구역 하나는 방 여러 개로 이루어진 지도다. 가운데 줄, 위층, 아래층이 계단으로 이어지고 우두머리까지 길이 둘 이상이다
    layout() {
      const R = this.R, n = this.z.chunks, zi = this.zi, M = this.first ? 3 : n <= 7 ? 4 : n === 8 ? 4 + (R() < 0.5 ? 1 : 0) : 5, rooms = [], links = [];
      const at = (c, r) => rooms.find((q) => q.c === c && q.r === r), add = (c, r, kind) => { const q = { id: rooms.length, c, r, kind, visited: false, cleared: false, hot: false, t: 0, from: null, waves: 0 }; rooms.push(q); return q; }, link = (a, b, hid) => links.push({ a: a.id, b: b.id, hid: !!hid });
      if (this.mini) { const a = add(0, 0, 'start'), b = add(1, 0, 'fight'), c = add(2, 0, 'elite'), d = add(3, 0, 'exit'), e = add(1, R() < 0.5 ? -1 : 1, 'store'); link(a, b); link(b, c); link(c, d); link(b, e); }
      else for (let c = 0; c <= M + 1; c++) add(c, 0, c === 0 ? 'start' : c === M ? 'exit' : c === M + 1 ? 'boss' : 'mid');
      if (!this.mini) {
      const u0 = 1 + ((R() * (M - 2)) | 0), u1 = Math.min(M - 1, u0 + 1 + (M > 4 && R() < 0.5 ? 1 : 0)); for (let c = u0; c <= u1; c++) add(c, -1, 'mid');
      let d0 = 0, d1 = 0; if (!this.first) { d0 = 1 + ((R() * (M - 1)) | 0); d1 = Math.min(M, d0 + 1); if (d1 < d0 + 1 || R() < 0.25) d1 = d0; for (let c = d0; c <= d1; c++) add(c, 1, 'mid'); }
      const cut = !this.first && R() < 0.6 ? u0 : -1; for (let c = 0; c <= M; c++) if (c !== cut) link(at(c, 0), at(c + 1, 0)); for (let c = u0; c < u1; c++) link(at(c, -1), at(c + 1, -1)); link(at(u0, 0), at(u0, -1)); link(at(u1, 0), at(u1, -1));
      if (d0) { link(at(d0, 0), at(d0, 1)); if (d1 > d0) { link(at(d0, 1), at(d1, 1)); if (R() < 0.75) link(at(d1, 0), at(d1, 1)); } }
      // 곁길에는 물자와 강적을, 가운데 줄에는 싸움과 습격을 더 놓는다
      const sh = (l) => { for (let i = l.length - 1; i > 0; i--) { const j = (R() * (i + 1)) | 0; [l[i], l[j]] = [l[j], l[i]]; } return l; }, mid = rooms.filter((q) => q.kind === 'mid'), one = at(1, 0); one.kind = 'fight'; const side = sh(mid.filter((q) => q.r)), main = sh(mid.filter((q) => !q.r && q !== one));
      const deck = this.first ? ['store', 'ambush'] : ['store', zi > 0 || this.deep || this.p.stats.runs > 2 ? 'elite' : 'ambush', 'ambush', 'fight', 'store']; side.forEach((q, i) => (q.kind = deck[i] || 'fight')); const d2 = ['ambush', 'fight', 'fight', 'store']; main.forEach((q, i) => (q.kind = d2[i] || 'fight'));
      // 비밀 방: 지도의 빈칸 하나(뒤쪽 구역은 둘). 금이 간 벽을 부수면 열린다
      for (let k = zi > 1 && !this.first ? 2 : 1; k > 0; k--) { const c = []; for (const q of mid) if (!links.some((l) => l.hid && (l.a === q.id || l.b === q.id))) for (const [dc, dr] of [[1, 0], [-1, 0], [0, 1], [0, -1]]) if (q.c + dc > 0 && q.c + dc <= M + 1 && Math.abs(q.r + dr) < 3 && !at(q.c + dc, q.r + dr)) c.push([q, q.c + dc, q.r + dr]); if (!c.length) break; const [q, cc, rr] = c[(R() * c.length) | 0]; link(q, add(cc, rr, 'secret'), true); }
      }
      const N = D.ROOMS[this.z.id], used = {}; for (const q of rooms) { const key = N[q.kind] ? q.kind : q.r < 0 ? 'up' : q.r > 0 ? 'down' : 'main', l = N[key]; if (used[key] === undefined) used[key] = (R() * l.length) | 0; const v = l[used[key]++ % l.length]; q.name = v[0]; q.look = v[1]; q.goods = v[2] ? v[2].split(',') : null; q.art = v[3] || 0; q.sign = v[4] ? v[4].split('|') : null; if (q.kind === 'secret') { const w = {}; for (const k in D.SECRETS) w[k] = D.SECRETS[k].w; q.sec = wpick(R, w); q.art = D.SECRETS[q.sec].art; } }
      this.rooms = rooms; this.links = links;
    }
    // 방을 꺼내 쓰고 다시 넣어 둔다. 지금 있는 방의 것만 this.foes 같은 이름으로 움직인다
    load(q) { for (const k of KEEP) this[k] = q[k]; this.room = q; this.len = q.len; this.arena = q.gate ? 60 : 1e9; }
    stash() { for (const k of KEEP) this.room[k] = this[k]; }
    into(q, f) { const o = this.room; if (o) this.stash(); this.load(q); f(q); this.stash(); if (o && o !== q) this.load(o); }
    doorX(q, id) { const e = q.exits.find((x) => x.to === id); return e ? e.x : q.len / 2; }
    build() {
      const R = this.R, z = this.z; this.gate = false; this.cid = 0; this.pid = 0; this.shapes = []; this.follow = null; this.push = 0; this.lockT = 0; this.layout();
      const own = Object.keys(D.SHAPES).find((k) => D.SHAPES[k].zone === z.id); let prev = null, ownN = 0; const fresh = !this.p.zones[z.id].boss || this.deep || this.re;
      const step = (a, b) => (a.c < b.c ? 'r' : a.c > b.c ? 'l' : a.r < b.r ? 'd' : 'u');
      for (const q of this.rooms) {
        for (const k of KEEP) q[k] = []; const K = q.kind, big = (K === 'fight' || K === 'ambush') && R() < 0.34 ? 2 : 1; q.len = K === 'boss' ? 960 : K === 'secret' ? 460 : K === 'start' ? 560 : 120 + 500 * big; q.gate = K === 'boss' && fresh; q.seed = (R() * 1e6) | 0;
        this.load(q); const T = q.look, W = PALETTE[T], pick = (y) => { const B = q.goods && R() < 0.55 ? D.GOODS_BOX[q.goods[R() < 0.65 ? 0 : 1] || q.goods[0]] : W.c, k = B[(R() * B.length) | 0]; return y < 0 && k === 'car' ? 'box' : k; }, plat = (x, y, w, kind) => { const o = { x, y, w, kind }; this.plats.push(o); return o; }, cont = (x, y, k, o) => this.addCont(x, y, k, o);
        const nb = this.links.filter((l) => l.a === q.id || l.b === q.id).map((l) => ({ l, o: this.rooms[l.a === q.id ? l.b : l.a] })), door = (o, hid) => ({ x: 0, kind: 'door', dir: step(q, o), to: o.id });
        for (const { l, o } of nb) if (!l.hid || K === 'secret') { const d = door(o); if (d.dir === 'l' || d.dir === 'r') { d.x = d.dir === 'l' ? 34 : q.len - 34; this.exits.push(d); } else if (K === 'secret') { d.x = 80; this.exits.push(d); } }
        if (K === 'start') this.exits.push({ x: 90, kind: 'start' }); if (K === 'boss') this.exits.push({ x: q.len - 60, kind: 'end' });
        if (K === 'boss') {
          plat(230, -92, 130, W.p[1] === 'awning' ? 'crate' : W.p[1]); plat(530, -92, 130, W.p[1] === 'awning' ? 'crate' : W.p[1]); let bk = z.boss; if (this.dm.guest) { const l = D.ZONES.filter((a) => !a.p2).map((a) => a.boss).filter((a) => a !== bk); bk = l[(R() * l.length) | 0]; }
          if (fresh) this.boss = this.spawn(bk, this.first ? 780 : 620, 0, { boss: true }); else for (const x of [480, 620]) this.spawn(wpick(R, z.foes), x, 0, { elite: true }).rm = 1;
          cont(q.len - 170, 0, 'safe'); if (!fresh) cont(q.len - 250, 0, 'locker'); if (!fresh) q.need = true;
        } else if (K === 'secret') { for (const [k, x] of D.SECRETS[q.sec].c) cont(x, 0, k === 'box' && zone1(this) ? 'locker' : k); }
        else {
          for (let i = 0; i < big; i++) {
            const x0 = 80 + i * 500, pool = {}; for (const k in D.SHAPES) if (k !== prev && k !== own) pool[k] = D.SHAPES[k].zone ? 0.45 : 1; const wantOwn = K !== 'start' && K !== 'exit' && ownN < 2 && prev !== own && R() < 0.34, sh = K === 'start' || K === 'exit' ? (R() < 0.5 ? 'low' : 'open') : wantOwn ? own : wpick(R, pool), Q = D.SHAPES[sh]; prev = sh; if (wantOwn) ownN++; this.shapes.push(sh); const rich = K === 'store' || K === 'elite';
            for (const [x, y, w, k] of Q.p) plat(x0 + x, y, w, W.p[k]).line = Q.line && D.ZONES[this.zi].theme === T ? 1 : 0;
            let cn = 0; for (const [x, y, k, pr, k2, p2] of Q.c) if (rich || ((pr === undefined || R() < pr) && (cn < 1 || R() < (K === 'fight' ? 0.45 : 0.7)))) { const kk = k2 && R() < p2 ? k2 : k; cn++; cont(x0 + x + (y === 0 ? (R() - 0.5) * 24 : 0), y, kk === 'a' ? pick(y) : kk); if (K === 'start') break; }
          }
          for (const { l, o } of nb) if (!l.hid) { const d = door(o); if (d.dir === 'u' || d.dir === 'd') { d.x = this.doorAt(110, q.len - 110); this.exits.push(d); } }
          if (K === 'exit') this.exits.push({ x: this.doorAt(110, q.len - 110), kind: 'mid' });
          for (const { l, o } of nb) if (l.hid) { const d = door(o), x = d.dir === 'l' ? this.doorAt(90, 240) : d.dir === 'r' ? this.doorAt(q.len - 240, q.len - 90) : this.doorAt(110, q.len - 110); this.props.push({ id: this.pid++, k: 'crack', x, y: 0, w: 46, h: 88, hp: 3, used: 0, to: o.id, dir: d.dir }); }
          if (K === 'elite') { cont(this.freeX(120, q.len - 120), 0, 'safe'); } if (K === 'store') { cont(this.freeX(120, q.len - 120), 0, pick(0)); if (this.zi > 0 && R() < 0.5) cont(this.freeX(120, q.len - 120), 0, 'locker'); }
          if ((K === 'fight' || K === 'ambush' || K === 'store') && R() < 0.3) { const ps = this.plats.filter((a) => a.y < -100 && a.w > 80), a = ps.length && R() < 0.5 ? ps[(R() * ps.length) | 0] : null; cont(a ? a.x + a.w * 0.5 : this.freeX(110, q.len - 110), a ? a.y : 0, 'stash', { hid: 1 }); }
          const f = z.dens * (0.95 + R() * 0.7) * big ** 0.6; let cnt = clamp(Math.floor(f) + (R() < f % 1 ? 1 : 0) + (this.first ? 0 : 1), 1, 4);
          if (K === 'fight') { q.need = true; for (let j = 0; j < cnt; j++) this.placeFoe(wpick(R, z.foes), {}); if (this.zi > 0 && !this.first && R() < 0.3) q.waves = 1; }
          if (K === 'elite') { q.need = true; const e = this.placeFoe(wpick(R, z.foes), { elite: true }); e.mean = 1; e.dmg *= C.elite.dmg; e.hp = e.max = Math.round(e.max * C.elite.hp); for (let j = this.zi > 0 ? 3 : 2; j > 0; j--) this.placeFoe(wpick(R, z.foes), {}); } // 위험한 방의 정예는 쉬지 않고 몰아친다
          if (K === 'ambush') { q.need = true; q.amb = { n: Math.min(3, cnt), by: R() < 0.55 ? 'mid' : 'search', on: false, t: 0, pts: [] }; }
        }
        for (const c of this.conts.slice()) if (c.y === 0 && this.exits.some((e) => (e.dir === 'u' || e.dir === 'd' || e.kind !== 'door') && Math.abs(e.x - c.x) < 52)) { this.conts = this.conts.filter((a) => a !== c); const x = this.freeX(110, q.len - 110); if (!this.exits.some((e) => Math.abs(e.x - x) < 52) && !this.conts.some((a) => a.y === 0 && Math.abs(a.x - x) < 46)) { c.x = x; this.conts.push(c); } } // 문 앞은 비운다
        if (this.dm.empty) this.conts = this.conts.filter((c, i) => c.k === 'safe' || i % 2 === 0);
        q.tot = this.conts.length; this.stash();
      }
      this.room = null; this.load(this.rooms[0]); this.room.visited = true; this.room.cleared = true;
    }
    // 들어오는 문에서 떨어진 곳에 적을 놓는다. 넷 중 하나는 발판 위에 있다
    placeFoe(type, o) {
      const R = this.R, q = this.room, onP = R() < 0.25 && type !== 'crawler' && type !== 'bloater', ps = this.plats.filter((a) => a.y < -90), a = onP && ps.length ? ps[(R() * ps.length) | 0] : null; let x = a ? a.x + a.w * (0.3 + R() * 0.4) : 0; if (!a) { let b = -1; for (let i = 0; i < 5; i++) { const c = 220 + R() * (q.len - 440), s = Math.min(...this.exits.map((e) => Math.abs(e.x - c)), ...this.foes.map((e) => Math.abs(e.x - c) * 1.6)); if (s > b) { b = s; x = c; } } }
      const e = this.spawn(type, x, a ? a.y : 0, o); e.rm = 1; return e;
    }
    // ───── 방 이동
    // 우두머리와 싸움이 시작되는 선. 첫 탐사에서는 경고를 읽을 만큼 더 안쪽에 있다
    gateX() { return this.arena + (this.first ? 420 : 90); }
    left() { let n = 0; for (const e of this.foes) if (e.rm && !e.dead && !(e.charm > 0)) n++; const a = this.room.amb; return n + (a && a.on && a.t > 0 ? a.n : 0); }
    canPass(e) { if (e.kind !== 'door') return !this.gate; if (this.gate) return false; const q = this.room; return !q.hot || (e.to === q.from && !(q.amb && q.amb.on)); }
    enter(id, quiet) {
      const a = this.room, q = this.rooms[id], p = this.pl, pets = this.foes.filter((e) => e.charm > 0 && !e.dead), hunt = this.foes.find((e) => e.chaser && !e.dead && !(e.charm > 0)); this.foes = this.foes.filter((e) => !e.dead && !(e.charm > 0) && e !== hunt); this.stash(); this.load(q);
      const d = q.exits.find((e) => e.to === a.id) || q.exits[0]; p.x = d.dir === 'l' ? 88 : d.dir === 'r' ? q.len - 88 : d.x; if (d.dir === 'l') p.dir = 1; else if (d.dir === 'r') p.dir = -1; p.y = 0; p.vx = p.vy = 0; p.ground = true; p.plat = null; p.search = p.pass = p.dash = p.flurry = p.blink = p.drag = null; p.atkT = 0; p.dodgeT = 0; p.use = 0; p.bf = {}; p.inv = Math.max(p.inv, 0.7);
      this.clear2(); this.shots = []; this.bombs = []; this.haz = []; this.traps = []; this.turrets = []; this.pulls = null; this.after = null; this.near = null; this.nearExit = null; this.view = null; this.push = 0; const s = this.rs; s.px = undefined; if (this.rule.id === 'cart') { s.cart = null; s.d = 0; s.cd = Math.max(s.cd, 6); }
      for (const e of this.foes) if (!e.boss) { e.aware = false; e.st = e.b.lurk ? 'lurk' : 'idle'; e.sus = 0; e.atk = null; e.hitT = 0; e.lure = 0; } for (const e of pets) { e.x = clamp(p.x - p.dir * 40, 20, q.len - 24); e.y = 0; e.vy = 0; e.plat = null; this.foes.push(e); } if (hunt) this.follow = { t: 1.8, e: hunt, x: d.x, id };
      const neu = !q.visited; q.visited = true; q.t = 0; if (neu) { this.log.rooms = (this.log.rooms || 1) + 1; if (q.kind === 'secret') { this.log.secret = (this.log.secret || 0) + 1; this.dex('secret', q.sec); } if (this.minor === 'ward') this.shield(0.14); } if (q.need && !q.cleared && !q.amb) q.hot = true; if (q.hot) q.from = a.id;
      if (!quiet) this.emit('room', { id, neu, name: q.name, kind: q.kind, dir: d.dir, n: this.left() });
    }
    // 지도에서 고른 방으로 간다. 아는 길로만 가고, 방 하나를 지날 때마다 시간이 든다
    known(id) { const q = this.rooms[id]; return q.visited || this.links.some((l) => !l.hid && (l.a === id || l.b === id) && this.rooms[l.a === id ? l.b : l.a].visited); }
    path(id, all) { const from = this.room.id; if (id === from) return []; const prev = { [from]: from }, q = [from]; while (q.length) { const c = q.shift(); for (const l of this.links) { if (l.hid || (l.a !== c && l.b !== c)) continue; const o = l.a === c ? l.b : l.a; if (prev[o] !== undefined) continue; if (o !== id && !all && (!this.rooms[o].visited || this.rooms[o].hot || (this.rooms[o].need && !this.rooms[o].cleared))) continue; prev[o] = c; if (o === id) { const r = []; let x = id; while (x !== from) { r.unshift(x); x = prev[x]; } return r; } q.push(o); } } return null; }
    canTravel(id) { if (this.over || this.gate || this.room.hot || id === this.room.id || !this.known(id) || this.foes.some((e) => e.aware && !e.dead && !e.boss && !(e.charm > 0))) return 0; const w = this.path(id); return w ? w.length : 0; }
    travel(id) { const n = this.canTravel(id); if (!n) return false; const w = this.path(id); this.time -= Math.max(0, n - 1) * D.TRAVEL; w.forEach((r, i) => this.enter(r, i < w.length - 1)); return true; }
    // 습격: 문이 잠기고, 잠깐 조짐이 보인 뒤 나타난다
    spring(n) { const q = this.room, p = this.pl, a = q.amb || (q.amb = { n }); a.on = true; a.n = n; a.t = a.t0 = D.AMBUSH; a.pts = []; if (!q.hot) { q.hot = true; q.from = null; } for (let i = 0; i < n; i++) { const s = i % 2 ? -1 : 1; let x = p.x + s * p.dir * (165 + i * 38 + this.R() * 40); if (x < 60 || x > this.len - 60) x = p.x - s * p.dir * (165 + i * 38); a.pts.push({ x: clamp(x, 50, this.len - 50), type: wpick(this.R, this.z.foes) }); } this.emit('ambush', { n, wave: !!q.wave, pts: a.pts }); }
    stepRoom(dt) {
      if (this.dojo) return; const q = this.room, p = this.pl, a = q.amb; q.t += dt; if (this.lockT > 0) this.lockT -= dt;
      if (this.follow && (this.follow.t -= dt) <= 0) { const f = this.follow; this.follow = null; if (!this.gate && f.id === q.id) { f.e.x = clamp(f.x, 20, this.len - 24); f.e.y = 0; f.e.vy = 0; f.e.plat = null; f.e.aware = true; f.e.st = 'chase'; f.e.atkCd = 0.6; this.foes.push(f.e); this.emit('chaser', { x: f.e.x, y: -f.e.h }); } else if (!this.gate) { f.t = 1.2; f.id = q.id; f.x = q.exits[0].x; this.follow = f; } }
      if (a && !a.on && !q.cleared && q.t > 0.7 && (a.by === 'mid' ? Math.abs(p.x - this.len / 2) < 90 : p.search && p.search.prog > 0.45)) { p.search = null; this.spring(a.n); }
      if (a && a.on && a.t > 0 && (a.t -= dt) <= 0) { a.on = false; a.done = true; for (const s of a.pts) { const heavy = s.type === 'bloater' || s.type === 'riot' || s.type === 'crawler', e = this.spawn(s.type, s.x, heavy ? 0 : -270, { aware: true }); e.rm = 1; e.atkCd = 0.75; e.ground = heavy; e.dir = sign(p.x - e.x); this.emit('burst', { x: s.x, up: !heavy }); } a.n = 0; }
      if (q.hot && !(a && a.on) && this.left() === 0) { if (q.waves > 0) { q.waves--; q.wave = true; this.spring(1 + (this.R() < 0.5 ? 1 : 0)); } else { q.hot = false; q.cleared = true; this.pl.stam = this.st.stam; this.emit('clear', { x: p.x, y: p.y, left: this.conts.filter((c) => !c.done && !c.hid).length }); this.gainXp(D.CLEAR_XP * (1 + 0.09 * (this.elv - 1)), p.x, p.y - 60); this.heal(this.st.hp * D.CLEAR_HEAL, true); } }
      if (!q.hot) for (const c of this.conts) if (c.hid && Math.abs(c.x - p.x) < 62 && Math.abs(c.y - p.y) < 12) { c.hid = 0; this.emit('found', { x: c.x, y: c.y }); }
    }
    // 바닥의 빈자리: 상자·문·물건과 가장 멀리 떨어진 곳. wide 면 발판 밑도 피한다
    freeX(a, b, wide) {
      let best = (a + b) / 2, bs = -1; for (let i = 0; i < 24; i++) { const x = a + ((b - a) * i) / 23; let s = 220; for (const c of this.conts) if (c.y > -20) s = Math.min(s, Math.abs(c.x - x)); for (const q of this.exits) s = Math.min(s, Math.abs(q.x - x) * 0.55); for (const q of this.props) s = Math.min(s, Math.abs(q.x - x) * 0.8); for (const q of this.wires) s = Math.min(s, Math.abs(q.x - x)); if (wide) for (const q of this.plats) s = Math.min(s, Math.max(q.x - x, x - q.x - q.w, 0) * 1.4); s += this.R() * 4; if (s > bs) { bs = s; best = x; } }
      return best;
    }
    // 계단·출구 자리: 다른 문과 90px 넘게 떨어지는 것이 먼저, 그다음이 발판 밑을 피하는 것
    doorAt(a, b) { let best = a, bs = -1; for (let i = 0; i <= 30; i++) { const x = a + ((b - a) * i) / 30; let d = 999, c = 60; for (const e of this.exits) d = Math.min(d, Math.abs(e.x - x)); for (const q of this.plats) if (q.y > -130) c = Math.min(c, Math.max(q.x - x, x - q.x - q.w, 0)); const s = Math.min(d, 96) * 5 + c + this.R() * 20; if (s > bs) { bs = s; best = x; } } return best; }
    addCont(x, y, k, o) { const c = Object.assign({ x, y, k, done: false, prog: 0, id: this.cid++, room: this.room.id }, o); this.conts.push(c); return c; }
    // 방 n 개를 고르게 고른다(시작·출구·비밀·우두머리 방은 뺀다)
    spread(n, ok) { const l = this.rooms.filter((q) => !['start', 'exit', 'secret', 'boss'].includes(q.kind) && (!ok || ok(q))).map((q) => [q, this.R()]).sort((a, b) => a[1] - b[1]).map((a) => a[0]); return l.slice(0, n); }
    placeRule() {
      const r = this.rule, s = this.rs, X = (w) => this.freeX(120, this.len - 120, w);
      if (r.id === 'alarm') for (const q of this.spread(2, (a) => a.kind === 'fight')) this.into(q, () => this.props.push(Object.assign({ id: this.pid++, x: X(), y: 0, used: 0 }, q.look === 'alley' ? { k: 'car', w: 104, h: 52 } : { k: 'radio', w: 60, h: 62 })));
      if (r.id === 'rack') { for (const q of this.spread(3, (a) => a.need)) this.into(q, () => this.props.push({ id: this.pid++, k: 'rack', x: X(true), y: 0, w: 40, h: 150, hp: 2, used: 0 })); if (!this.mini) this.into(this.rooms.find((q) => q.kind === 'boss'), () => this.props.push({ id: this.pid++, k: 'rack', x: 450, y: 0, w: 40, h: 150, hp: 2, used: 0 })); }
      if (r.id === 'cart') s.cd = r.first; if (r.id === 'dark' || r.id === 'gust') s.cd = r.every;
      if (r.id === 'wire') { this.spread(3).forEach((q, i) => this.into(q, () => this.wires.push({ x: X(true), low: i !== 1, done: false }))); this.into(this.rooms.find((q) => q.kind === 'exit'), () => (this.armory = this.addCont(X(), 0, 'armory'))); }
    }
    placeOrder(opt) {
      const f = opt.order; if (!f) return; const fee = { parts: D.ORDER_FEE[this.zi] }, up = !!opt.up && E.canPay(this.p, fee); if (up) E.pay(this.p, fee);
      const o = (this.order = { id: f.id, star: f.star, mat: f.mat, need: f.need, n: 0, up, done: false, broken: false, hits: 0, pts: [] });
      const put = (q, k, high) => this.into(q, () => { const ps = high ? this.plats.filter((a) => a.y < -50 && a.y > -160) : []; for (const c of ps) for (const m of [0.8, 0.2, 0.5]) { const x = c.x + c.w * m; if (!this.conts.some((d) => d.y === c.y && Math.abs(d.x - x) < 44)) { o.pts.push(this.addCont(x, c.y, k)); return; } } o.pts.push(this.addCont(this.freeX(120, this.len - 120), 0, k)); });
      if (f.id === 'parcel') this.spread(2).forEach((q, i) => put(q, 'mailbox', i));
      if (f.id === 'relay') this.spread(3).forEach((q) => put(q, 'relay'));
      if (f.id === 'bounty') { const l = this.rooms.filter((q) => q.kind === 'elite' || q.kind === 'fight').sort((a, b) => (b.kind === 'elite') - (a.kind === 'elite') || b.c - a.c); this.into(l[0], () => { const e = this.foes.find((q) => q.elite) || this.foes[0]; const k = e.elite ? 1.5 : 3.15; if (!e.elite) { e.elite = true; e.dmg *= 1.55; e.xp = Math.round(e.xp * 2.6); this.trait(e); } e.hp = e.max = Math.round(e.max * k); e.tag = D.BOUNTY[this.z.id]; e.room = l[0].id; o.foe = e; }); }
    }
    placeEvent() { const ks = Object.keys(D.EVENTS); if (this.first || this.R() > D.EVENT_RATE) return; const q = this.spread(1, (a) => a.kind !== 'elite')[0]; if (q) this.into(q, () => this.addCont(this.freeX(120, this.len - 120), 0, 'event', { ev: ks[(this.R() * ks.length) | 0] })); }
    calc() { this.uq = {}; this.pk = {}; for (const k in this.cp.eq) { const g = E.gearOf(this.cp, k); if (g && D.PERK[g.base]) { this.pk[g.base] = 1; const as = D[E.SLOTS[k]][g.base].as; if (as) this.pk[as] = 1; } } for (const k in this.cp.eq) { const u = E.uniqOf(this.cp, k); if (u) this.uq[u] = 1; } const J = this.cp.jobs; this.mv = D.MOVES[(J[0] && D.JOBS[J[0]].move) || 'base']; this.tw = (J[1] && D.JOBS[J[1]].twist) || {}; const s = E.stats(this.cp); if (this.mod.atk) s.atk *= this.mod.atk; if (this.mod.spd) s.spd *= this.mod.spd;
      { const P = this.cp, w = E.gearOf(P, 'melee'), g = E.gearOf(P, 'gun'); this.km = w ? E.armMul(P, s, w) : 1; this.kg = g ? E.armMul(P, s, g) : 1; this.ks = Math.max(this.km, this.kg); this.cls = w ? D.CLS[w.base] : 'blunt'; this.ml = { blade: E.msLv(P, 'blade'), blunt: E.msLv(P, 'blunt'), gun: E.msLv(P, 'gun') }; this.T = P.tree; this.minor = P.minor; this.stars = {}; } return s; }
    // ───── 의뢰 진행
    orderTick(kind, n) { const o = this.order; if (!o || o.id !== kind || o.done) return; o.n = Math.min(o.need, o.n + n); if (o.n >= o.need) { o.done = true; this.emit('order', { done: 1 }); } else if (kind !== 'night') this.emit('order', { n: o.n, need: o.need }); }
    orderStock() { const o = this.order; if (!o || o.id !== 'stock') return; o.n = (this.bag[o.mat] || 0) + (this.free[o.mat] || 0); const was = o.done; o.done = o.n >= o.need; if (o.done && !was) this.emit('order', { done: 1 }); }
    // 보상 별: 기본 별 + 웃돈 - 파손
    orderStar() { const o = this.order; return Math.max(0, Math.min(4, o.star + (o.up ? 1 : 0) - (o.broken ? 1 : 0))); }
    payOrder() {
      const p = this.p, W = D.ORDER_REWARD[this.orderStar()], R = this.R; const slot = E.rollSlot(R), rar = Math.max(W.gear, W.mw && R() < W.mw ? 3 : E.rollRarity(R, this.st.luck, 0.6)), g = E.makeGear(p, R, slot, null, rar, this.elv + 0.5 + R() * 1.5);
      p.gear.push(g); E.dexGear(p, g); const xp = Math.round(E.xpNeed(p.lv) * W.xp); this.log.xp += xp; const up = E.addXp(p, xp); this.log.levels += up; if (W.reroll) p.rerolls += W.reroll; if (W.ammo) p.mats.ammo += W.ammo; return { g, xp, up, reroll: W.reroll || 0, ammo: W.ammo || 0 };
    }
    // ───── 구역 규칙
    rawHit(e, dmg) { if (e.dead || e.down > 0) return; dmg = Math.max(1, Math.round(dmg)); e.hp -= dmg; e.flash = 0.12; this.log.dmgDealt += dmg; this.emit('hit', { x: e.x, y: e.y - e.h * 0.6, dmg, src: 'rule', id: e.id, boss: e.boss }); if (e.hp <= 0) this.kill(e, {}); }
    hitProp(q, d) {
      if (q.used) return; const r = this.rule; if (q.k === 'iv') { q.wob = 0.25; if (--q.hp <= 0) { q.used = 1; q.gone = 1; this.emit('ivBreak', { x: q.x, y: -50 }); const b = q.by; if (!b.dead && !this.props.some((o) => o.k === 'iv' && !o.used)) { b.stagger = Math.max(b.stagger, D.BOSS_MOVES.drip.stun); b.atk = null; b.ch = false; b.st = 'chase'; this.emit('break', { x: b.x, y: b.y - b.h }); } } else this.emit('wobble', { x: q.x, y: -50 }); return; }
      if (q.k === 'crack') { if (this.room.hot) { q.wob = 0.2; return; } q.wob = 0.25; if (--q.hp > 0) { this.emit('crackHit', { x: q.x, y: -44, n: q.hp }); return; } q.used = 1; q.gone = 1; this.exits.push({ x: q.x, kind: 'door', dir: q.dir, to: q.to, secret: 1 }); for (const l of this.links) if (l.hid && (l.a === q.to || l.b === q.to)) l.hid = false; this.emit('secret', { x: q.x, y: -44 }); return; }
      if (q.k === 'car' || q.k === 'radio') { q.used = 1; q.ring = r.dur; this.log.rule++; for (const e of this.foes) if (!e.dead && !e.boss && !e.charm && Math.abs(e.x - q.x) < r.r) { e.lure = r.dur; e.lureX = q.x; e.aware = false; e.st = 'idle'; e.sus = 0; } this.emit('carAlarm', { x: q.x, y: q.y - 50, r: r.r, k: q.k }); }
      else if (q.k === 'rack') { q.wob = 0.25; if (--q.hp <= 0) this.tip(q, d); else this.emit('wobble', { x: q.x, y: -q.h * 0.6 }); }
    }
    tip(q, d) { q.used = 1; q.tilt = this.rule.delay; q.fd = d; this.log.rule++; this.emit('tilt', { x: q.x, y: -q.h }); }
    hitProps(test, d) { for (const q of this.props) if (!q.used && test(q)) this.hitProp(q, d || sign(q.x - this.pl.x)); }
    stepRule(dt) {
      const r = this.rule, s = this.rs, p = this.pl; let ui = null; const say = (text, n, warn) => (ui = { text, n, warn });
      if (r.id === 'alarm') { for (const q of this.props) if (q.ring > 0) { q.ring -= dt; say(this.foes.some((e) => e.lure > 0 && !e.dead) ? r.on : r.none, Math.ceil(q.ring), 0); } }
      else if (r.id === 'rack') {
        const b = this.boss; for (const q of this.props) {
          if (q.wob > 0) q.wob -= dt; if (!q.used && b && this.gate && !b.dead && b.st === 'act' && b.atk === 'charge' && Math.abs(b.x - q.x) < 34) { this.tip(q, b.dir); b.stagger = r.boss; b.t = 0; this.emit('crash', { x: b.x, y: 0 }); }
          if (q.tilt > 0) { q.tilt -= dt; say(r.warnText, 0, 1); if (q.tilt <= 0) { q.fallen = 1; s.say = 1.2; for (const e of this.foes) { const dx = (e.x - q.x) * q.fd; if (e.dead || e.charm > 0 || dx < -20 || dx > r.reach + e.w / 2 || e.y < -150) continue; this.hitFoe(e, this.wdmg() * r.mul, { poise: 40, src: 'echo', stun: r.stun }); if (e.boss && this.gate && !e.dead) { e.stagger = Math.max(e.stagger, r.boss); e.atk = null; e.st = 'chase'; } } for (let i = 0; i < 2; i++) this.dropMat(q.x + q.fd * (50 + i * 40), -30, 'food', 1); this.noise(q.x, 200); this.emit('rackDown', { x: q.x + q.fd * 70, y: 0 }); } }
        } if (s.say > 0) { s.say -= dt; say(r.on, 0, 0); }
      } else if (r.id === 'cart') {
        if (!s.cart) { s.cd -= dt; if (s.cd <= r.warn && !s.d) { s.d = this.R() < 0.5 ? 1 : -1; this.emit('cartWarn', { d: s.d }); } if (s.cd <= r.warn) say('정비차', Math.max(1, Math.ceil(s.cd)), 1); else if (s.cd < 7) say('정비차', Math.ceil(s.cd), 0);
          if (s.cd <= 0) { s.cart = { x: s.d > 0 ? -r.w : this.len, d: s.d }; s.hit = new Set(); s.pl = false; this.log.rule++; this.emit('cartGo', { d: s.d }); } }
        else { const c = s.cart; c.x += c.d * r.v * dt; say('정비차', 0, 1); const a = c.x, b = c.x + r.w;
          for (const e of this.foes) if (!e.dead && !(e.charm > 0) && !s.hit.has(e.id) && e.y > -r.h && e.x > a && e.x < b && Math.abs(e.x - p.x) < 600 && !(e.boss && !this.gate)) { s.hit.add(e.id); this.rawHit(e, e.max * (e.boss ? r.bossPct : e.elite ? r.elite : r.foe)); if (!e.dead) { e.stagger = Math.max(e.stagger, 1.1); e.aware = true; e.st = 'chase'; e.atk = null; if (!e.boss) { e.vy = -300; e.ground = false; e.vx = c.d * 160; } } }
          if (!s.pl && p.y > -r.h && p.x + 8 > a && p.x - 8 < b) { const roll = p.dodgeT > 0.04 || p.dash || p.blink; if (this.hurt(this.st.hp * r.pl, a, 'cart', { min: 1 })) { s.pl = true; this.log.ruleHit++; p.vy = -300; p.vx = c.d * 200; p.ground = false; } else if (roll) s.pl = true; }
          if (c.x > this.len + 60 || c.x < -r.w - 60) { s.cart = null; s.d = 0; s.cd = r.every; } }
      } else if (r.id === 'dark') {
        if (this.gate) { s.dark = 0; s.cd = r.every; } else if (s.dark > 0) { s.dark -= dt; say('정전', Math.ceil(s.dark), 0); for (const e of this.foes) if (!e.dead && !e.boss && !(e.charm > 0) && !e.chaser && e.aware && (e.st === 'chase' || e.st === 'rec') && !(e.hitT > 0) && Math.abs(e.x - p.x) > r.lose) { e.aware = false; e.st = 'idle'; e.sus = 0; e.t = 1; } if (s.dark <= 0) { s.dark = 0; s.cd = r.every; this.emit('lightsOn'); } }
        else { s.cd -= dt; if (s.cd <= r.warn) { if (!s.w) { s.w = 1; this.emit('flicker'); } say('불이 깜박인다', 0, 1); } if (s.cd <= 0) { s.w = 0; s.dark = r.dur; this.log.rule++; this.emit('lightsOff'); } }
      } else if (r.id === 'wire') {
        const x0 = s.px === undefined ? p.x : s.px, mv = p.x - x0; if (mv && Math.abs(mv) < 24 && !(p.dodgeT > 0) && !p.dash && !p.blink) for (const w of this.wires) if (!w.done && (x0 - w.x) * (p.x - w.x) <= 0 && (w.low ? p.y > -26 : p.y < -22 && p.y > -84)) { w.done = true; this.log.ruleHit++; if (!s.trip) { s.trip = true; if (!this.armory.done) this.armory.lock = true; } this.emit('wire', { x: w.x, y: w.low ? -20 : -84 }); for (const e of this.foes) if (!e.dead && !e.boss && !(e.charm > 0) && Math.abs(e.x - w.x) < r.r && !e.aware) { e.aware = true; e.st = 'chase'; this.emit('alert', { x: e.x, y: e.y - e.h }); } }
        s.px = p.x; if (s.trip) say('무기고 잠김', 0, 0);
      } else if (r.id === 'gust') {
        if (s.gust > 0) { s.gust -= dt; say('돌풍 ' + (s.d > 0 ? '→' : '←'), Math.ceil(s.gust), 1); for (const q of this.shots) if (!q.own && q.kind !== 'wave') q.vx += s.d * 260 * dt; if (!p.ground) p.x = clamp(p.x + s.d * r.drift * dt, this.gate ? this.arena + 10 : 14, this.len - 14); if (s.gust <= 0) { s.gust = 0; s.d = 0; s.cd = r.every; } }
        else { s.cd -= dt; if (s.cd <= r.warn) { if (!s.d) { s.d = this.R() < 0.5 ? 1 : -1; this.emit('windWarn', { d: s.d }); } say('바람이 분다 ' + (s.d > 0 ? '→' : '←'), 0, 1); } if (s.cd <= 0) { s.gust = r.dur; this.log.rule++; this.emit('gust', { d: s.d }); } }
      }
      this.ruleUi = ui;
    }
    wind() { return this.rs.gust > 0 ? this.rs.d : 0; }
    // ───── 배달함·중계기·무기고·사건
    openSp(c, k) {
      if (k.sp === 'order') { this.emit('fixed', { x: c.x, y: c.y, k: c.k }); this.orderTick(c.k === 'mailbox' ? 'parcel' : 'relay', 1); if (k.noise) this.noise(c.x, k.noise); }
      else if (k.sp === 'armory') { this.log.armory = 1; this.p.mats.ammo += 6; this.dropGear(c.x, -30, 3); this.emit('armory', { x: c.x, y: c.y }); }
      else if (k.sp === 'note') { const l = D.NOTES[this.z.id], seen = this.p.notes || (this.p.notes = {}), id = this.z.id, i = (seen[id] || 0) % l.length, neu = (seen[id] || 0) < l.length; seen[id] = (seen[id] || 0) + 1; if (neu) this.p.rerolls++; this.emit('note', { x: c.x, y: c.y, text: l[i], neu }); }
      else if (k.sp === 'event') { this.evt = c; this.emit('event', { ev: c.ev }); }
    }
    // 사건에서 고른다. 고를 때까지 판은 멈춰 있다. 돌려주는 글은 화면에 짧게 띄운다
    choose(w) {
      const c = this.evt; if (!c) return null; const V = D.EVENTS[c.ev], o = V[w], p = this.p, R = this.R; if (o.cost && !E.canPay(p, o.cost)) return null; if (o.cost) E.pay(p, o.cost); this.evt = null; this.log.event = c.ev + ':' + w;
      const loud = () => { this.noise(c.x, 520 / Math.max(0.25, 1 - this.st.hush)); }, give = (id, n) => { this.free[id] = (this.free[id] || 0) + n; this.orderStock(); };
      const pull = () => { const r = R(); if (r < 0.4) { if (p.items.bandage < E.itemMax(p, 'bandage')) p.items.bandage++; else give('meds', 1); return '덜컹. 붕대가 나왔다'; } if (r < 0.7) { this.mod.atk = 1.2; this.refresh(); return '정신이 번쩍 든다. 이번 판 공격력 +20%'; } if (r < 0.9) return '꽝. 불만 꺼졌다'; this.dropGear(c.x, -30, 1, 2); return '덜컹. 쓸 만한 게 있다'; };
      if (c.ev === 'van') { this.dropGear(c.x, -30, w === 'a' ? 0 : 1.5); if (w === 'a') { loud(); return '문이 뜯겼다. 소리가 컸다'; } return '덜컹. 쓸 만한 게 있다'; }
      if (c.ev === 'vend') { if (w === 'a' || R() < 0.5) return pull(); loud(); return '경보다. 다 깼다'; }
      if (w === 'a') { for (let i = 0; i < 8; i++) give(wpick(R, this.z.loot), 1); this.mod.spd = 0.88; this.refresh(); return '어깨가 무겁다'; } give('parts', 2); give('meds', 1); return '가볍게 챙겼다';
    }
    spawn(type, x, y, o) {
      o = o || {}; const b = o.boss ? D.BOSSES[type] : D.ENEMIES[type]; const dn = this.deep, DP = D.DEEP, top = D.ZONES[D.TOWER], Z = dn ? Object.assign({}, top, DP.base) : this.z, L = (o.boss ? Z.lv : this.elv) - 1; // 우두머리는 다시 도전해도 더 세지지 않는다
      const ov = o.boss && !dn ? clamp(this.p.lv - this.z.lv, 0, C.bossOver.max) : 0, bh = !o.boss ? 1 : dn ? (DP.base.hp / b.hp) * DP.bossHp * Math.pow(DP.bossUp, dn - 1)   : (1 + ov * C.bossOver.hp) * (this.z.bhp || 1), bd = !o.boss ? 1 : dn ? DP.base.dmg / b.dmg : (1 + ov * C.bossOver.dmg) * (this.z.bdmg || 1) * (this.first ? C.bossOver.first : 1), nh = o.boss || !dn ? 1 : Math.pow(DP.hp, dn), nd = Math.pow(DP.dmg, dn);
      const hs = (1 + 0.17 * L + 0.006 * L * L) * Z.hpK * nh, ds = (1 + 0.085 * L) * Z.dmgK;
      const e = { id: this.eid++, type, b, boss: !!o.boss, elite: !!o.elite && !o.boss, x, y, vx: 0, vy: 0, dir: this.R() < 0.5 ? -1 : 1, w: b.w, h: b.h, ground: true,
        dmg: b.dmg * nd * bd * (o.boss ? 1 + C.bossLv * L : ds) * (o.elite ? 1.55 : 1), spd: b.spd * (0.9 + this.R() * 0.2) * (o.elite ? 1.12 : 1), xp: Math.round(b.xp * (o.boss ? C.bossXp * (dn ? 1 : this.z.bxp || 1) : 1) * (1 + 0.09 * L) * (o.elite ? 2.6 : 1)),
        st: 'idle', t: this.R() * 2, aware: false, sus: 0, flash: 0, poise: 0, stagger: 0, burn: 0, burnD: 0, slow: 0, root: 0, charm: 0, climb: 0, walkT: this.R() * 9, atkCd: 0, home: x, phase: 1 };
      e.hp = e.max = Math.round(b.hp * bh * (o.boss ? 1 + 0.02 * L : hs) * (o.elite ? 2.1 : 1));
      if (o.aware) { e.aware = true; e.st = 'chase'; }
      if (b.lurk && !o.aware) e.st = 'lurk'; if (e.elite) this.trait(e);
      this.foes.push(e); return e;
    }
    // 정예의 성질: 두 번째 구역부터 하나, '성난 도시'에서는 둘
    trait(e) { if (e.tr || (this.zi < 1 && !this.deep)) return; const ks = Object.keys(D.TRAITS); e.tr = {}; for (let i = this.dm.angry ? 2 : 1; i > 0; i--) e.tr[ks.splice((this.R() * ks.length) | 0, 1)[0]] = 1; e.trName = Object.keys(D.TRAITS).filter((k) => e.tr[k]).map((k) => D.TRAITS[k].name).join(' '); e.trColor = D.TRAITS[Object.keys(e.tr)[0]].color; }
    // 해가 지면 화면 밖에 이미 있던 적 하나가 추격자가 된다
    startChase() {
      const p = this.pl, K = C.chaser, ok = (e) => !e.dead && !e.boss && !e.elite && !e.tag && !(e.charm > 0) && !e.b.ranged && !e.b.scream && !e.b.burst && e.x < this.arena && Math.abs(e.x - p.x) > 300; const e = this.foes.filter(ok).sort((a, b) => Math.abs(a.x - p.x) - Math.abs(b.x - p.x))[0] || this.spawn(this.zi > 2 ? 'runner' : 'walker', p.x > this.len / 2 ? 30 : this.len - 30, 0, { aware: true });
      e.chaser = true; e.max = Math.round(e.max * K.hp); e.hp = e.max; e.spd = K.spd; e.aware = true; e.st = 'chase'; e.atkCd = 0.5; e.lure = 0; this.log.chaser = 1; this.emit('chaser', { x: e.x, y: e.y - e.h });
    }
    // 지금 채울 수 있는 체력의 끝(깊은 상처만큼 모자란다)
    cap() { return this.st.hp - this.pl.wound; }
    noise(x, r) { r *= 1 - this.st.hush; for (const e of this.foes) if (!e.aware && !e.boss && !e.dead && !(e.lure > 0) && Math.abs(e.x - x) < r) { e.aware = true; e.st = 'chase'; this.emit('alert', { x: e.x, y: e.y - e.h }); } if (r > 100) this.emit('noise', { x, r }); }
    // 겨눌 수 있는 적인가 (문 밖에서는 우두머리를 겨누지 않는다)
    canAim(e) { return !e.dead && !(e.charm > 0) && !(e.boss && !this.gate); }
    buff(k) { let v = 0; for (const b of this.pl.buffs) v += b.st[k] || 0; return v; }
    buffOf(id) { return this.pl.buffs.find((b) => b.id === id); }
    // ───── 한 프레임
    step(inp) {
      this.ev.length = 0; if (this.over || this.evt) return;
      const dt = STEP;
      if (this.stop > 0) { this.stop -= dt; this.bufferInput(inp); return; }
      let sdt = dt; if (this.slow > 0) { this.slow -= dt; sdt = dt * 0.35; }
      this.t += dt; this.time -= dt;
      if (this.time <= C.dusk && !this.dusk) { this.dusk = true; this.emit('dusk', { gate: this.gate }); if ((this.zi >= C.chaser.zone || this.p.stats.runs > 3 || this.deep) && !this.gate) { this.chaseT = C.chaser.warn; this.emit('steps'); } }
      if (this.chaseT > 0 && (this.chaseT -= dt) <= 0 && !this.gate) this.startChase();
      if (this.night && this.order && this.order.id === 'night' && !this.order.done && (this.wakeT = (this.wakeT || 0) - dt) <= 0) { this.wakeT = 1; for (const e of this.foes) if (!e.dead && !e.boss && !e.aware && !(e.charm > 0) && Math.abs(e.x - this.pl.x) < 700) { e.aware = true; e.st = 'chase'; } }
      if (this.time <= 0 && !this.night) { this.night = true; this.nightShut = this.gate; this.emit('night', { gate: this.gate }); }
      if (this.night) { this.nightSpawn -= dt; if (this.nightSpawn <= 0 && this.foes.length < 14 && !this.gate) { this.nightN = (this.nightN || 0) + 1; this.nightSpawn = this.first ? C.nightSpawnFirst : Math.max(C.nightMin, C.nightSpawn - C.nightStep * this.nightN); const s = this.R() < 0.5 ? -1 : 1; const x = clamp(this.pl.x + s * 520, 20, this.len - 24); if (Math.abs(x - this.pl.x) > 220) this.spawn(this.R() < 0.6 ? 'runner' : 'walker', x, 0, { aware: true }); } }
      this.stepPlus(dt, sdt); if (this.over) return;
      if (this.streakT > 0) { this.streakT -= dt; if (this.streakT <= 0) this.streak = 0; }
      { const k = this.pl.fk; if (k) { if (k.t > 0) k.t -= dt; if (k.cd > 0) k.cd -= dt; if (k.t <= 0) this.pl.fk = null; } } this.stepPlayer(inp, dt); if (this.over) return; this.stepRoom(dt); this.stepRule(dt); if (this.night) this.orderTick('night', dt);
      this.pressFoes(sdt); for (const e of this.foes) this.stepFoe(e, sdt); this.spread2(sdt);
      this.stepStuff(dt, sdt); this.stepHaz(dt, sdt); if (this.over) return;
      this.foes = this.foes.filter((e) => !e.gone); if (this.dojo) this.stepDojo(dt);
      if (this.boss && this.boss.aware && !this.boss.dead) this.log.bossTime += dt;
    }
    bufferInput(inp) {
      const p = this.pl, B = p.bf || (p.bf = {}), W = 0.16; // 멈춘 동안이나 준비되기 직전에 누른 것도 잠깐 기억한다. 쓰면 지워지므로 두 번 나가지 않는다
      SK.forEach((k, i) => { if (!inp[k] || !E.skillsOf(this.cp)[i]) return; if (p.cds[i] > W - 0.005) this.emit('deny', { k }); else B[k] = W; });
      if (inp.heal) { if (this.p.items.bandage > 0 && p.hp < this.cap() - 0.5) B.heal = W; else if (!(p.use > 0)) this.emit('deny', { k: 'heal' }); }
      if (inp.bomb) { if (this.p.items.molotov > 0) B.bomb = W; else this.emit('deny', { k: 'bomb' }); }
      if (inp.use) B.use = W; if (inp.swap) B.swap = W; if (inp.gun && (this.stop > 0 || this.pl.hold > 0)) B.gun = W;
      if (inp.atk) p.atkBuf = 0.22; if (inp.jump) p.jumpBuf = 0.13; if (inp.dodge) p.dodgeBuf = 0.2; }
    // 화면에 보이는가. 화면이 범위를 알려 주지 않으면(자동 플레이) 세로 화면 기준으로 어림한다
    onView(x) { if (this.view) return x > this.view[0] + 12 && x < this.view[1] - 12; const d = (x - this.pl.x) * this.pl.dir; return d < 275 && d > -130; }
    floorAt(x, y) { let f = 0; for (const q of this.plats) if (x > q.x - 4 && x < q.x + q.w + 4 && q.y >= y - 4 && q.y < f) f = q.y; return f; }
    land(o, w, prevY) { // 한쪽만 막힌 발판
      o.ground = false;
      if (o.y >= 0) { o.y = 0; if (o.vy > 0) o.vy = 0; o.ground = true; o.plat = null; return; }
      if (o.vy < 0 || o.drop > 0) return;
      for (const q of this.plats) if (o.x > q.x - w * 0.3 && o.x < q.x + q.w + w * 0.3 && prevY <= q.y + 1 && o.y >= q.y) { o.y = q.y; o.vy = 0; o.ground = true; o.plat = q; return; }
    }
    stepPlayer(inp, dt) {
      const p = this.pl, s = this.st; this.bufferInput(inp); if (p.hold > 0) { p.hold -= dt; if (p.dodgeBuf > 0) p.hold = 0; else return; }
      const B = p.bf; for (const k in B) if (B[k] > 0) B[k] -= dt;
      for (const k of ['jumpBuf', 'coyote', 'dodgeCd', 'dodgeBuf', 'inv', 'hurt', 'gunCd', 'guard', 'counter', 'stealth', 'atkBuf', 'comboT', 'drop', 'cast', 'fort', 'tired', 'atkLock', 'turn', 'rip', 'block', 'accT', 'sick', 'finT']) if (p[k] > 0) p[k] -= dt;
      for (let i = 0; i < 3; i++) if (p.cds[i] > 0) p.cds[i] -= dt; if (p.airT > 0) p.airT -= dt; if (p.diveCd > 0) p.diveCd -= dt; if (p.exe) { this.stepExec(dt); return; }
      for (const b of p.buffs) { b.t -= dt; if (b.regen) p.hp = Math.min(Math.max(p.hp, this.cap()), p.hp + b.regen * dt * (1 + this.cp.lv * 0.12)); } p.buffs = p.buffs.filter((b) => b.t > 0);
      if (p.bul > 0) { p.bul -= dt; if (p.bul <= 0) { this.blast(p.x, p.y - 30, 200, (this.wdmg(1) * 3.5 + p.bulStore * 1.2) * (p.bulK || 1), { src: 'skill' }); this.emit('slam', { x: p.x, y: p.y, r: 200, style: 'steel' }); p.bulStore = 0; } }
      if (s.ward) { p.calm += dt; if (p.calm >= 6 && !p.wardOn) { p.wardOn = true; p.ward = (s.hp * D.CARD_VAL.ward(s.ward)) / 100; this.emit('ward', { x: p.x, y: p.y }); } }
      const od = this.buffOf('overdrive'); if (od) { p.runD += Math.abs(p.vx) * dt; if (p.runD > od.k.trail) { p.runD = 0; const b = this.foes.filter((e) => this.canAim(e) && e.st !== 'lurk' && Math.abs(e.x - p.x) < od.k.trailR && Math.abs(e.y - p.y) < 130).sort((a, b) => Math.abs(a.x - p.x) - Math.abs(b.x - p.x))[0]; if (b) { this.emit('zap', { x: p.x, y: p.y - 30, x2: b.x, y2: b.y - b.h * 0.6 }); this.hitFoe(b, this.wdmg() * od.k.trailMul, { src: 'skill', poise: 6 }); } } }
      p.stam = Math.min(s.stam, p.stam + 34 * s.streg * dt * (p.dodgeT > 0 ? 0 : 1));
      const spd = 178 * this.slowK() * (s.spd + this.buff('spd')) * (p.stealth > 0 ? 1.15 : 1) * (p.daze > 0 ? 0.6 : 1) * (p.snipe ? 0 : 1);
      const mx = clamp(inp.mx || 0, -1, 1);
      const busy = p.atkT > 0 || p.use > 0 || p.cast > 0 || p.flurry;
      // 회피
      const dcost = (this.cp.evos.includes('ghost') ? 14 : 28) * (this.pk.sneakers ? 0.7 : 1);
      if (p.dodgeBuf > 0 && p.dodgeT <= 0 && p.dodgeCd <= 0 && p.stam < dcost && !(p.tired > 0)) { p.tired = 0.8; this.emit('tired'); }
      if (p.dodgeBuf > 0 && p.dodgeT <= 0 && p.dodgeCd <= 0 && p.stam >= dcost) { // 회피는 언제나 다른 동작을 끊는다
        p.dodgeBuf = 0; p.dodgeT = 0.34; p.dodgeCd = 0.42; p.stam -= dcost; p.atkT = 0; p.atkLock = 0; p.pass = null; p.dive = null; p.lng = 0; p.use = 0; p.search = null; p.flurry = null; if (Math.abs(mx) > 0.2) p.dir = sign(mx); this.log.dodges++; this.dodgeAt = this.t; p.bootHit = null; if (this.pk.leather) p.buffs.push({ t: 3, st: { aspd: 0.15 }, id: 'leather' }); p.perf = false; p.cutHit = null; p.ghostHit = new Set(); this.emit('dodge', { x: p.x, y: p.y, d: p.dir });
      }
      if (p.dash) { // 돌진 스킬
        const d = p.dash; const mv = Math.min(d.left, 900 * dt); d.left -= mv; p.x += p.dir * mv; p.vx = 0; p.inv = Math.max(p.inv, 0.08);
        for (const e of this.foes) if (!e.dead && !e.charm && !d.hit.has(e.id) && Math.abs(e.x - p.x) < 34 + e.w / 2 && Math.abs(e.y - e.h / 2 - (p.y - 31)) < 60) { d.hit.add(e.id); this.hitFoe(e, d.dmg, { kx: p.dir * 220, poise: 40, src: 'skill', stun: d.stun }); }
        if (d.left <= 0) p.dash = null;
      } else if (p.dodgeT > 0) {
        p.dodgeT -= dt; p.vx = p.dir * 430 * Math.min(1.25, s.spd); if (this.pk.boots) { if (!p.bootHit) p.bootHit = new Set(); for (const e of this.foes) if (this.canAim(e) && !e.boss && !p.bootHit.has(e.id) && Math.abs(e.x - p.x) < 24 + e.w / 2 && Math.abs(e.y - p.y) < 50) { p.bootHit.add(e.id); if (!this.armored(e)) { e.stagger = Math.max(e.stagger, 0.5); if (e.st === 'wind') e.st = 'chase'; e.vx += p.dir * 170; this.emit('hitSoft', { x: e.x, y: e.y - 20 }); } } }
        if (s.cut && p.atkBuf > 0 && !p.cutHit) { p.atkBuf = 0; p.cutHit = new Set(); this.emit('swing', { x: p.x, y: p.y, d: p.dir, c: 2, cut: 1 }); }
        if (p.cutHit) { p.atkBuf = 0; for (const e of this.foes) if (!e.dead && !(e.charm > 0) && !p.cutHit.has(e.id) && Math.abs(e.x - p.x) < 40 + e.w / 2 && Math.abs(e.y - p.y) < 66) { p.cutHit.add(e.id); this.hitFoe(e, (this.wdmg() * D.CARD_VAL.cut(s.cut)) / 100, { kx: p.dir * 60, poise: 14, src: 'melee' }); } }
        if (this.cp.evos.includes('ghost')) for (const e of this.foes) if (!e.dead && !p.ghostHit.has(e.id) && Math.abs(e.x - p.x) < 26 + e.w / 2 && Math.abs(e.y - p.y) < 60) { p.ghostHit.add(e.id); this.hitFoe(e, this.wdmg() * 0.9, { kx: 0, poise: 14, src: 'echo' }); }
      } else {
        if (p.atkT > 0 && p.atkBuf <= 0 && !p.pass && 1 - p.atkT / p.atkDur > 0.62 && (Math.abs(mx) > 0.2 || p.jumpBuf > 0)) { p.atkLock = p.atkT; p.atkT = 0; p.quaked = false; p.noised = false; } // 판정이 끝나면 이동·점프로 끊는다. 다음 공격까지의 간격은 그대로다
        const k = p.search ? 0 : p.use > 0 ? 0.35 : p.atkT > 0 ? (p.ground ? 0.28 : 0.8) : 1;
        const wd = this.wind(), tgt = mx * spd * k * (wd && mx && p.ground ? (sign(mx) === wd ? this.rule.with : this.rule.against) : 1), acc = p.ground ? 2300 : 1300; p.vx += clamp(tgt - p.vx, -acc * dt, acc * dt); if (p.lng > 0) { p.lng -= dt; if (p.atkT > 0 && p.ground) p.vx = p.lngV; else p.lng = 0; }
        if (p.chase) { const q = p.chase; q.t -= dt; if (q.t <= 0 || p.ground || q.e.dead || q.e.ground) p.chase = null; else p.vx = clamp((q.e.x - p.dir * 34 - p.x) * 9, -430, 430); }
        if (Math.abs(mx) > 0.2 && p.atkT <= 0 && !p.flurry) p.dir = sign(mx);
        if (p.search && Math.abs(mx) > 0.3) p.search = null;
      }
      p.walkT += Math.abs(p.vx) * dt;
      // 점프
      if (p.ground) p.coyote = 0.1;
      if (inp.down && inp.jump && p.plat) { p.drop = 0.22; p.ground = false; p.y += 2; p.jumpBuf = 0; p.coyote = 0; }
      else if (p.jumpBuf > 0 && p.coyote > 0 && p.dodgeT <= 0 && !p.dash) { p.vy = -640; p.jumpBuf = 0; p.coyote = 0; p.ground = false; p.airN = 0; { const t = this.foes.find((e) => e.launch && !e.dead && !e.ground && Math.abs(e.x - p.x) < 190 && e.y > p.y - 170); if (t) { p.dir = sign(t.x - p.x); p.chase = { e: t, t: 0.4 }; } } p.search = null; p.use = 0; this.emit('jump', { x: p.x, y: p.y }); }
      if (!inp.jumpHeld && p.vy < -260) p.vy += 2600 * dt;
      p.vy = Math.min(900, p.vy + G * dt * (p.dive ? 1 : p.airT > 0 ? D.ACT.hang : inp.jumpHeld && Math.abs(p.vy) < 95 ? D.ACT.apex : 1)); if (p.dive) { p.vy = D.ACT.dive.v; p.vx = p.dir * 95; } const py = p.y; const wasAir = !p.ground;
      if (p.dash) p.vy = 0; else p.y += p.vy * dt; p.x += p.vx * dt;
      if (!p.ground) p.topY = Math.min(p.topY === undefined ? p.y : p.topY, p.y); this.land(p, PW, py); if (p.ground && wasAir) { this.emit('land', { x: p.x, y: p.y }); if (this.T.mi3 && p.y - (p.topY || 0) > 70 && !(this.quakeAt > this.t)) { this.quakeAt = this.t + 1.2; this.blast(p.x, p.y - 20, 115, this.wdmg() * 1.1, { src: 'echo', poise: 30 }); this.emit('slam', { x: p.x, y: p.y, r: 115 }); } } if (p.ground) { p.topY = undefined; if (p.dive) this.diveLand(); }
      p.x = clamp(p.x, this.gate ? this.arena + 10 : 14, this.len - 14);
      // 우두머리 구역
      if (this.boss && !this.boss.dead && !this.gate && p.x > this.gateX() && !(this.first && this.room.t < 1.9)) { this.gate = true; p.wound *= 0.5; this.boss.aware = true; this.boss.st = 'chase'; this.boss.atkCd = 1.2; this.bossAt = this.t; this.emit('boss', { name: this.boss.b.name, title: this.boss.b.title }); }
      // 근접 공격
      const w = D.MELEE[this.wep.base];
      const M = this.mv, tw = this.tw; if (p.accT <= 0) p.acc = 0;
      if (p.atkBuf > 0 && p.dodgeT <= 0 && !p.dash && !p.dive && p.use <= 0 && !p.flurry && !(p.diveCd > 0) && inp.down && !p.ground && this.floorAt(p.x, p.y) - p.y > D.ACT.dive.min) { p.atkBuf = 0; p.atkT = 0; p.pass = null; p.airT = 0; p.dive = { y: p.y }; this.emit('dive', { x: p.x, y: p.y, d: p.dir }); }
      if (p.atkBuf > 0 && p.ground && p.dodgeT <= 0 && !p.dash && p.use <= 0 && !p.flurry && this.tryExec(mx)) return;
      if (p.atkBuf > 0 && p.atkT <= 0 && !p.dive && !(p.atkLock > 0) && p.dodgeT <= 0 && !p.dash && p.use <= 0 && !p.flurry) {
        p.atkBuf = 0; p.search = null; if (Math.abs(mx) > 0.2) p.dir = sign(mx);
        const n = M.steps.length; p.combo = p.comboT > 0 ? (p.combo % n) + 1 : 1; p.air = !p.ground; p.up = p.ground && !p.block && this.t - (this.dodgeAt || -9) < 0.34 + D.ACT.up && this.upAt !== this.dodgeAt; if (p.up) { this.upAt = this.dodgeAt; this.emit('upper', { x: p.x, y: p.y, d: p.dir }); } const S = (p.step = M.steps[p.combo - 1]), rg = w.range * s.reach;
        if (p.turn > 0) { const nr = (d) => this.foes.some((f) => this.canAim(f) && (f.x - p.x) * d > -f.w * 0.3 && (f.x - p.x) * d < rg + f.w / 2 && Math.abs(f.y - p.y) < 70); if (!nr(p.dir) && nr(-p.dir)) p.dir = -p.dir; } // 지나친 뒤에는 뒤의 적에게 저절로 돌아선다
        p.swK = (p.turn > 0 ? 1 + (M.turn || 0) : 1) * (p.rip > 0 ? 1 + M.block.up : 1); p.turn = 0; p.rip = 0; if (M.block && p.combo === 1) p.block = tw.win || M.block.win;
        p.atkDur = S.t / (w.spd * (s.aspd + this.buff('aspd') + p.acc * (tw.v && tw.id === 'accel' ? tw.v : 0))); p.atkT = p.atkDur; p.atkHit = null; p.first = false; p.dbl = p.echo > 0; if (p.dbl) p.echo--; p.allFin = p.finT > 0; p.comboT = p.atkDur + 0.45;
        if (S.pass) { let b = null, bd = S.pass; for (const f of this.foes) if (this.canAim(f) && f.st !== 'lurk' && Math.abs(f.y - p.y) < 60) { const dx = (f.x - p.x) * p.dir; if (dx > -10 && dx - f.w / 2 < bd) { bd = dx - f.w / 2; b = f; } } const off = b ? Math.max(S.behind, b.boss ? b.w * 0.35 + 26 : 0) : 0; let x1 = b ? b.x + p.dir * off : p.x + p.dir * S.dash; if (p.ground && p.plat) x1 = clamp(x1, p.plat.x + 4, p.plat.x + p.plat.w - 4); x1 = clamp(x1, this.gate ? this.arena + 12 : 16, this.len - 16); if (b && (x1 - b.x) * p.dir < 20) x1 = (b.x - p.x) * p.dir > 44 ? b.x - p.dir * 40 : p.x; if (p.ground && p.plat) x1 = clamp(x1, Math.min(p.x, p.plat.x + 4), Math.max(p.x, p.plat.x + p.plat.w - 4)); p.pass = { x0: p.x, x1, e: b }; p.vx = 0; this.emit('pass', { x: p.x, y: p.y, x2: x1, d: p.dir }); }
        else if (p.ground) { p.vx = p.dir * (tw.lunge && p.combo === 1 ? tw.lunge : S.lunge || (S.fin ? 210 : 120)); this.lungeTo(rg, mx); } this.emit('swing', { x: p.x, y: p.y, d: p.dir, c: S.pose === 2 ? 2 : S.fin ? 3 : 1, back: S.fin && s.back, mv: this.cp.jobs[0], dur: p.atkDur, n: p.combo, fin: S.fin, wt: w.wt });
      }
      if (p.atkT > 0) {
        p.atkT -= dt; const q = 1 - p.atkT / p.atkDur, S = p.step, fin = !!S.fin || p.allFin, Sm = fin && !S.fin ? Math.max(S.m, M.steps[M.steps.length - 1].m) : S.m;
        if (p.pass) { const k = Math.min(1, q / 0.56), P = p.pass; p.x = P.x0 + (P.x1 - P.x0) * k * (2 - k); p.vx = 0; if (q > 0.62) { if (P.e && !P.e.dead && (p.x - P.e.x) * p.dir > 0) { p.dir = -p.dir; p.turn = 0.6 + p.atkT; } p.pass = null; } }
        if (q > 0.34 && q < 0.62) {
          if (!p.atkHit) p.atkHit = new Set();
          const rng = w.range * s.reach * (S.rng || (fin ? 1.15 : 1)), n0 = p.atkHit.size;
          for (const e of this.foes) {
            if (e.dead || e.charm > 0 || p.atkHit.has(e.id)) continue;
            const dx = (e.x - p.x) * p.dir; if (dx < ((fin && s.back) || p.pass ? -rng - e.w / 2 : -e.w * 0.6) || dx > rng + e.w / 2) continue;
            if (e.y - e.h > p.y + 6 || e.y < p.y - 78) continue;
            p.atkHit.add(e.id); let m = Sm * (fin ? s.fin : 1) * p.swK; if (p.air) m *= 1.12; if (p.aimed) m *= 1 + tw.m; const o = { kx: (dx < 0 && fin ? -1 : 1) * p.dir * (S.kx !== undefined ? S.kx : fin ? (tw.id === 'drag' ? 30 : 260 * w.kb * (this.T.mi4 ? 1.6 : 1)) : 90 * w.kb), ky: p.up ? this.liftV(e) : S.ky !== undefined ? S.ky : fin && !p.air ? this.liftV(e) : 0, poise: w.poise * (S.poise || (fin ? 2 : 1)), src: 'melee', fin, proc: M.proc, matP: S.bag ? M.matP : 0 };
            const one = !p.first; p.first = true; if (one) m = this.onSwing(e, m, o, S, fin);
            if (tw.id === 'suture' && fin && (e.stagger > 0 || this.isOpen(e) || e.hp < e.max * tw.low)) o.crit = true;
            this.hitFoe(e, this.wdmg() * m, o); if (p.air) this.airHit(e, fin); if (p.dbl && !e.dead) { this.hitFoe(e, this.wdmg() * m * 0.5, { src: 'echo', kx: 0, poise: 4 }); this.emit('after', { x: p.x, y: p.y, d: p.dir, r: rng }); } if (fin) this.finHit(e, one); if (M.tox && !e.dead) { e.tox = Math.min(M.tox.max, (e.tox || 0) + 1); e.toxT = M.tox.dur; }
          }
          this.hitProps((q) => { const dx = (q.x - p.x) * p.dir; if (p.atkHit.has('p' + q.id) || dx < -q.w * 0.4 || dx > rng + q.w / 2 || p.y < q.y - q.h - 10) return false; p.atkHit.add('p' + q.id); return true; }, p.dir);
          if (fin && !p.quaked) { p.quaked = true; if (this.cp.evos.includes('quake')) this.shots.push({ x: p.x + p.dir * 30, y: p.y - 10, vx: p.dir * 420, vy: 0, life: 0.75, dmg: this.wdmg() * 0.9, own: 1, kind: 'wave', pierce: 9, hit: new Set(), r: 26 }); this.onFin(); if (this.cls === 'blade' && this.ml.blade >= 10 && tw.id !== 'after') this.after = { t: 0.24, x: p.pass ? p.pass.x0 : p.x, y: p.y, d: p.dir, r: rng, dmg: this.wdmg() * S.m * s.fin * 0.4, reach: p.pass ? Math.abs(p.pass.x1 - p.pass.x0) : 0 }; if (tw.id === 'after') this.after = { t: tw.delay, x: p.pass ? p.pass.x0 : p.x, y: p.y, d: p.dir, r: rng, dmg: this.wdmg() * S.m * s.fin * tw.m, reach: p.pass ? Math.abs(p.pass.x1 - p.pass.x0) : 0 }; }
          if (p.atkHit.size > n0) p.aimed = false; if (p.atkHit.size > n0 && !p.noised) { p.noised = true; this.noise(p.x, 130); }
        }
        if (p.atkT <= 0) { p.quaked = false; p.noised = false; p.pass = null; }
      }
      if (this.after) { const a = this.after; a.t -= dt; if (a.t <= 0) { this.after = null; this.emit('after', { x: a.x, y: a.y, d: a.d, r: a.r }); for (const e of this.foes) { const dx = (e.x - a.x) * a.d; if (this.canAim(e) && dx > -e.w && dx < a.r + a.reach + e.w / 2 && Math.abs(e.y - a.y) < 70) this.hitFoe(e, a.dmg, { kx: 0, poise: 6, src: 'echo' }); } } }
      // 연속 베기
      if (p.flurry) { const f = p.flurry; f.t -= dt; if (f.t <= 0) { f.t = 0.085; f.n--; let tot = 0; for (const e of this.foes) if (!e.dead && !e.charm) { const dx = (e.x - p.x) * p.dir; if (dx > -20 && dx < 105 + e.w / 2 && Math.abs(e.y - p.y) < 80) tot += this.hitFoe(e, f.dmg, { kx: p.dir * 20, poise: 12, src: 'skill' }) || 0; } this.heal(tot * f.leech, true); this.emit('swing', { x: p.x, y: p.y, d: p.dir, c: 1 + (f.n % 3), fast: true }); if (f.n <= 0) p.flurry = null; } }
      if (p.blink) { const b = p.blink; b.t -= dt; p.inv = Math.max(p.inv, 0.2); if (b.t <= 0) { b.t = 0.11; b.n--; const c = this.foes.filter((e) => this.canAim(e) && Math.abs(e.x - p.x) < 430); if (c.length) { const e = c[(this.R() * c.length) | 0]; this.emit('blink', { x: p.x, y: p.y, x2: e.x, y2: e.y }); p.dir = this.R() < 0.5 ? 1 : -1; p.x = clamp(e.x - p.dir * 34, this.gate ? this.arena + 10 : 14, this.len - 14); p.y = e.y; p.vy = 0; this.hitFoe(e, b.dmg, { kx: 0, poise: 20, src: 'skill' }); } else b.n = 0; if (b.n <= 0) p.blink = null; } }
      // 총
      if (p.bst) { const b = p.bst; b.t -= dt; if (!this.gun || p.dodgeT > 0 || p.use > 0) p.bst = null; else if (b.t <= 0) { b.t += b.g.gap; this.fireGun(b.g, b.dmg, b.cost, b.calm); if (--b.n <= 0) p.bst = null; } }
      if ((inp.gun || B.gun > 0) && this.gun && p.gunCd <= 0 && p.dodgeT <= 0 && p.use <= 0 && !p.flurry) { B.gun = 0; this.shoot(); }
      // 스킬
      SK.forEach((k, i) => { if (B[k] > 0 && this.castSkill(i) !== false) B[k] = 0; });
      // 소모품
      if (B.heal > 0 && p.use <= 0 && this.p.items.bandage > 0 && p.hp < this.cap() - 0.5 && p.ground) { B.heal = 0; p.use = this.pk.denim ? 0.45 : 0.85; this.emit('useStart'); }
      if (p.use > 0) { p.use -= dt; if (p.use <= 0) { if (!(this.T.lo4 && this.R() < 0.35)) this.p.items.bandage--; this.log.bandages++; if (this.T.lv4) this.shield(0.1); this.heal(E.healAmt(this.p) * (this.T.lv4 ? 1.4 : 1) * (this.dm.thin ? 0.5 : 1) * (this.pk.gasmask ? 1.2 : 1)); } }
      if (B.bomb > 0 && this.p.items.molotov > 0 && p.cast <= 0) { B.bomb = 0; if (!(this.T.lo4 && this.R() < 0.35)) this.p.items.molotov--; p.cast = 0.3; const [vx, vy, ty] = this.lob(); this.shots.push({ x: p.x + p.dir * 14, y: p.y - 48, vx, vy, ty, g: 1100, life: 3, own: 1, kind: 'molotov', dmg: this.wdmg(), r: 8 }); this.emit('throw', { x: p.x, y: p.y }); }
      // 수색 · 탈출
      this.near = null; let best = 46;
      if (p.ground && !this.gate) for (const c of this.conts) { if (c.done || c.lock || c.hid) continue; const d = Math.abs(c.x - p.x); if (d < best && Math.abs(c.y - p.y) < 8) { best = d; this.near = c; } }
      this.nearExit = null; let bx = 44; for (const x of this.exits) { const d = Math.abs(x.x - p.x); if (d < bx && p.y > -20 && !(x.kind === 'end' && this.boss && !this.boss.dead) && !this.gate) { bx = d; this.nearExit = x; } }
      // 양옆 문은 걸어 들어가기만 해도 넘어간다. 싸우는 중에는 단추를 눌러야 물러난다
      { const e = mx < -0.3 && p.x < 20 ? 'l' : mx > 0.3 && p.x > this.len - 20 ? 'r' : null, d = e && p.y > -20 && !p.dash && this.exits.find((x) => x.dir === e && !x.secret); if (d && !this.gate) { if (this.canPass(d) && !this.room.hot) { if ((this.push += dt) > 0.08) { this.enter(d.to); return; } } else if (!(this.lockT > 0)) { this.lockT = 1.6; this.emit('locked', { x: p.x, y: p.y - 60, n: this.left(), back: this.canPass(d) }); } } else this.push = 0; }
      if (this.offer) { if (B.swap > 0) this.wear(this.offer.g); else if (!this.near && !this.nearExit && !p.search && (this.offer.t -= dt) <= 0) this.offer = null; }
      if (B.use > 0 && !p.search && p.atkT <= 0) {
        if (this.near) { B.use = 0; p.search = this.near; p.vx = 0; this.emit('search', { x: this.near.x, y: this.near.y }); }
        else if (this.nearExit && this.nearExit.kind === 'door') { B.use = 0; if (this.canPass(this.nearExit)) { this.enter(this.nearExit.to); return; } if (!(this.lockT > 0)) { this.lockT = 1; this.emit('locked', { x: p.x, y: p.y - 60, n: this.left() }); } }
        else if (this.nearExit && (this.nearExit.kind !== 'start' || this.t > 4)) { this.finish('extract'); return; }
      }
      if (p.search) { const c = p.search, k = D.CONTAINERS[c.k]; c.prog += (dt * s.search) / k.time; if (c.prog >= 1) { p.search = null; c.done = true; this.openCont(c); } }
      if (Math.abs(p.vx) < 10 && !p.search && !busy) this.log.idle += dt;
    }
    // 한 번 휘두를 때 처음 맞은 적에게 한 번: 직업마다 다른 덤
    onSwing(e, m, o, S, fin) {
      const p = this.pl, M = this.mv, tw = this.tw, W = this.wdmg(), R = this.R;
      if (tw.id === 'accel') { p.acc = Math.min(tw.max, p.acc + 1); p.accT = tw.dur; }
      if (!fin) return m;
      if (M.heal) { const n = this.st.hp * M.heal, over = Math.max(0, n - Math.max(0, this.cap() - p.hp)); this.heal(n, true); if (tw.id === 'warmth' && over > 0) { const cap = this.st.hp * tw.max; if (p.ward < cap) p.ward = Math.min(cap, p.ward + over * 2); } }
      if (M.blast) { const x = e.x - p.dir * Math.min(10, e.w / 3), y = e.y - Math.min(34, e.h / 2), b = { y, t: M.blast.delay, r: M.blast.r, dmg: W * M.blast.m, echo: 1, style: 'pop', o: { src: 'echo', kx: 0, ky: -40, poise: 8 } }; this.bombs.push(Object.assign({ x }, b)); if (tw.id === 'crack') this.bombs.push(Object.assign({}, b, { x: x + p.dir * tw.dx, t: b.t + 0.14, dmg: W * tw.m, style: 'crack' })); if (tw.id === 'ember') this.clouds.push({ x, y: this.floorAt(x, e.y - 2), r: tw.r, t: tw.t + M.blast.delay, dmg: W * tw.m * 0.5, own: 1, fire: true, soft: 1, color: '#ff8a3a', tick: M.blast.delay + 0.1 }); this.noise(x, M.blast.noise); }
      if (tw.id === 'haggle') { const k = tw.v[(R() * tw.v.length) | 0]; m *= k; if (k === 2) this.addMat('scrap', 1); this.emit('deal', { x: e.x, y: e.y - e.h, k }); }
      if (tw.id === 'cog') { const l = this.foes.filter((f) => this.canAim(f) && f.st !== 'lurk' && (f.x - p.x) * p.dir > 0 && (f.x - p.x) * p.dir < tw.r && Math.abs(f.y - p.y) < 90).sort((a, b) => Math.abs(b.x - p.x) - Math.abs(a.x - p.x)).slice(0, tw.n); for (const f of l) { this.emit('cog', { x: p.x + p.dir * 30, y: p.y - 34, x2: f.x, y2: f.y - f.h * 0.5 }); this.hitFoe(f, W * tw.m, { src: 'echo', poise: 3 }); } for (const t of this.turrets) t.cd = 0; }
      if (tw.id === 'drag') { const l = this.foes.filter((f) => this.canAim(f) && !f.boss && (f.x - p.x) * p.dir > 45 && (f.x - p.x) * p.dir < tw.r && Math.abs(f.y - p.y) < 60); if (e.boss) { e.slow = tw.slow; e.poise = Math.max(1, e.poise); } if (l.length) { this.pulls = { t: 0.14, l, x: p.x }; for (const f of l) { f.stagger = Math.max(f.stagger, 0.25); f.aware = true; } } this.emit('chain', { x: p.x, y: p.y - 30, l: l.concat(e.boss ? [e] : []).map((f) => f.id) }); }
      return m;
    }
    // 독이 밴 적(면역자)은 나를 약하게 때린다
    bite(e) { const w = this.tw; return e.dmg * (w.id === 'train' && (e.tox || 0) >= w.need ? 1 - (e.boss ? w.boss : w.cut) : 1) * (e.hex > this.t ? 1 - (w.take || 0) : 1); }
    // 던지기: 앞쪽 가장 가까운 적에게 떨어지게, 없으면 앞으로 약 240px
    lob() {
      const p = this.pl; let b = null, bd = 330; for (const e of this.foes) if (this.canAim(e) && e.st !== 'lurk') { const dx = (e.x - p.x) * p.dir; if (dx > -10 && dx < bd && Math.abs(e.y - p.y) < 130) { bd = dx; b = e; } }
      if (!b) return [p.dir * 330 + p.vx * 0.4, -330, undefined];
      const dx = b.x - p.x - p.dir * 14, vy = bd < 90 ? -90 : -330, dy = Math.max(-40, b.y - b.h * 0.4 - (p.y - 48)), T = (-vy + Math.sqrt(vy * vy + 2200 * Math.max(0, dy + 30))) / 1100;
      return [clamp((dx + b.vx * T * 0.6) / Math.max(0.2, T), -560, 560), vy, b.y]; // ty: 바닥의 적을 노리면 그 위 발판에는 걸리지 않는다
    }
    wdmg(sk) { const w = this.wep, b = D.MELEE[w.base]; let a = this.st.atk + this.buff('atk'); if (this.cp.evos.includes('vampire') && this.pl.hp < this.st.hp * 0.4) a *= 1.3; return b.dmg * E.gearPower(w) * a * (sk ? this.ks : this.km * 1.2); }
    heal(n, quiet) { if (n <= 0) return; const p = this.pl; if (p.sick > 0) n *= 0.5; if (this.T.lvk) n *= 0.7; const h = Math.min(n, this.cap() - p.hp); if (h <= 0) return; p.hp += h; if (!quiet || h > 4) this.emit('heal', { x: p.x, y: p.y, n: Math.round(h) }); }
    shoot() {
      const p = this.pl, g = D.GUN[this.gun.base]; const m = this.p.mats;
      const need = g.cost || 1, free = (this.st.charge && p.chg >= 3) || (this.ml.gun >= 3 && this.R() < 0.2); if (m.ammo <= 0 && !free) { if (!p.dry) { this.emit('dry'); p.dry = true; } p.gunCd = 0.4; return; } p.dry = false;
      const cost = { on: false }, low = this.uq.laststock && m.ammo < 5 ? 1.8 : 1; const gap = this.t - (p.shotAt || -9), calm = this.ml.gun >= 10 && gap > 1.2, load = p.load > 0 ? p.loadK : 1; p.heat = Math.max(0, (p.heat || 0) - gap * 2.4); p.spin = gap < 0.4 ? Math.min(1, (p.spin || 0) + (g.spin ? 0.05 : 0)) : 0; p.shotAt = this.t; if (p.load > 0) p.load--; const full = this.st.charge && p.chg >= 3; if (free) { if (full) p.chg = 0; } else { p.gunN++; if (p.gunN % (g.burst ? 1 : g.ammoEvery || 1) === 0) { m.ammo = Math.max(0, m.ammo - need); cost.on = true; } }
      p.gunCd = (g.cd * (1 - (g.spin || 0) * p.spin)) / (1 + (this.st.aspd - 1) * 0.6); p.search = null;
      const dmg = g.dmg * E.gearPower(this.gun) * (this.st.atk + this.buff('atk')) * this.st.gun * this.kg * low * load * (calm ? 1.6 : 1) * (p.aimed ? 1 + this.tw.m : 1) * (full ? 1 + D.CARD_VAL.charge(this.st.charge) / 100 : 1);
      p.aimed = false; this.fireGun(g, dmg, cost, calm); if (g.burst) p.bst = { n: g.burst - 1, t: g.gap, g, dmg, cost, calm };
    }
    // 한 번 격발: 가까운 적을 향해 자동 조준하고, 총마다 다른 탄을 낸다
    fireGun(g, dmg, cost, calm) {
      const p = this.pl; p.shootT = 0.18; let ang = 0, bd = g.reach ? g.reach + 60 : 520, tgt = null;
      for (const e of this.foes) { if (!this.canAim(e) || e.st === 'lurk') continue; const dx = (e.x - p.x) * p.dir; if (dx > 0 && dx < bd && Math.abs(e.y - p.y) < 170) { bd = dx; tgt = e; } }
      if (tgt) ang = clamp(Math.atan2(tgt.y - tgt.h * 0.6 - (p.y - 48), Math.abs(tgt.x - p.x)), -0.75, 0.75);
      const sp = g.spread + (p.heat || 0) * 0.12; p.heat = Math.min(1.6, (p.heat || 0) + (g.heat || 0)); const kind = g.boom ? 'nade' : g.look === 'crossbow' ? 'bolt' : 'bullet', life = (g.reach || 560) / 980, pierce = (g.pierce || 0) + (this.ml.gun >= 6 && !g.boom ? 1 : 0);
      if (g.boom) { const dist = tgt ? Math.max(60, Math.abs(tgt.x - p.x)) : 260, T = Math.max(0.3, dist / 620), ty = tgt ? tgt.y - tgt.h * 0.4 : -10; this.shots.push({ x: p.x + p.dir * 22, y: p.y - 48, vx: (dist / T) * p.dir, vy: (ty - (p.y - 48) - 0.5 * 900 * T * T) / T, ty: p.y, g: 900, life: 2.5, dmg, own: 1, kind, boom: g.boom, hit: new Set(), r: 7, cost }); }
      else for (let i = 0; i < g.pellets; i++) { const a = ang + (this.R() - 0.5) * 2 * sp - (p.heat || 0) * 0.02; this.shots.push({ x: p.x + p.dir * 22, y: p.y - 48, vx: Math.cos(a) * 980 * p.dir, vy: Math.sin(a) * 980, life, dmg, own: 1, kind, gun: g.look, kb: g.kb || 1, poise: g.poise, pierce, hit: new Set(), r: 5, cost, crit: calm, gx: 1 / g.pellets }); if (this.tw.id === 'dual') this.shots.push({ x: p.x + p.dir * 10, y: p.y - 40, vx: Math.cos(a + 0.05) * 980 * p.dir, vy: Math.sin(a + 0.05) * 980, life, dmg: dmg * this.tw.m, own: 1, kind, pierce: 0, hit: new Set(), r: 5, gx: 0 }); }
      this.emit('shot', { x: p.x + p.dir * 26, y: p.y - 42, d: p.dir, look: g.look }); this.noise(p.x, g.noise);
    }
    // ───── 피해 처리
    isOpen(e) { return e.boss && !e.dead && ((e.st === 'rec' && !e.did) || e.stagger > 0); }
    // 일반 적은 때리기 직전 잠깐 안 끊긴다(하얗게 빛나는 동안). 뱉는 자와 비명꾼은 언제든 끊을 수 있다
    armored(e) { return !e.boss && e.st === 'wind' && e.t < C.last && !e.b.ranged && !e.b.scream; }
    hitFoe(e, dmg, o) {
      if (e.dead || (e.down > 0 && (o.src === 'dot' || e.down > D.TRAITS.rise.down - 0.25))) return 0; if (e.boss && !this.gate) { if (!(this.sealT > this.t)) { this.sealT = this.t + 1.5; this.emit('sealed', { x: e.x, y: e.y - e.h }); } return 0; } // 우두머리는 문이 닫힌 뒤에만 싸울 수 있다
      const p = this.pl, s = this.st; const K = this.pk; let crit = this.R() < s.crit + (K.goggles && this.perfAt > this.t - 4 ? 0.18 : 0) || !!o.crit, m = this.hitMul(e, o); if (o.crit2) { crit = true; o.crit2 = 0; } if (o.src === 'skill') m *= 1 + s.skl; if (K.work && o.fin) m *= 1.12; if (K.tactical && o.src !== 'dot' && (e.stagger > 0 || this.isOpen(e))) m *= 1.12; { const k = p.fk; if (k && k.f === 'burn' && k.t > 0 && (o.src === 'melee' || o.src === 'shot')) m *= 1 + k.v; }
      if (!e.aware && !e.boss) { m *= 1.6 + s.sneak + (K.soft ? 0.6 : 0); this.emit('sneak', { x: e.x, y: e.y - e.h }); }
      if (p.stealth > 0 && o.src === 'melee') { crit = true; p.stealth = 0; m *= 1 + s.sneak * 0.5; }
      if (p.counter > 0 && o.src === 'melee') { m *= 1 + s.counter + (K.sneakers ? 0.2 : 0); p.counter = 0; this.emit('counter', { x: e.x, y: e.y - e.h }); }
      const fr = Math.max(e.b.front || 0, e.tr && e.tr.hard ? D.TRAITS.hard.front : 0); if (fr && !o.ignore && e.stagger <= 0 && e.st !== 'rec' && (p.x - e.x) * e.dir > 0 && o.src !== 'dot') { m *= 1 - fr; this.emit('block', { x: e.x + e.dir * 14, y: e.y - 40 }); }
      if (e.boss && e.atk === 'wall' && e.st === 'act' && o.src !== 'dot') { const k = D.BOSS_MOVES.wall; if ((p.x - e.x) * e.dir > 0) { m *= k.front; o = Object.assign({}, o, { poise: 0 }); this.emit('block', { x: e.x + e.dir * 24, y: e.y - 50 }); } else m *= k.back; }
      if (e.stagger > 0) m *= 1.2; if (this.T.f3 && e.hp < e.max * 0.3) m *= 1.2; if (this.uq.lamp && this.night) m *= 1.15; if (o.fin && this.uq.grip && this.R() < 0.3) crit = true;
      const open = e.boss && o.src !== 'dot' && this.isOpen(e); if (e.boss && o.src !== 'dot') m *= open ? C.bossOpen : C.bossGuard;
      if (crit) m *= 1 + s.cdmg;
      dmg = Math.max(1, dmg * m * (0.94 + this.R() * 0.12));
      if (crit && this.cp.evos.includes('reaper') && !e.boss && e.hp - dmg < e.max * 0.25 && o.src !== 'dot') { dmg = e.hp + 1; this.emit('reap', { x: e.x, y: e.y - e.h / 2 }); }
      if (e.tr && o.src !== 'dot') { if (e.tr.rage) e.rageN = Math.min(D.TRAITS.rage.max, (e.rageN || 0) + 1); if (e.tr.rot && !(e.rotT > this.t)) { const k = D.TRAITS.rot; e.rotT = this.t + k.cd; this.clouds.push({ x: e.x, y: this.floorAt(e.x, e.y - 2), r: k.r, t: k.t, t0: k.t, dmg: e.dmg * 0.4, own: 0, color: '#b9e04a', tick: 0.45, src: e.type }); } }
      e.hp -= dmg; e.flash = 0.12; e.aware = true; if (e.st === 'idle' || e.st === 'lurk') e.st = 'chase'; this.log.dmgDealt += dmg;
      this.emit('hit', { x: e.x, y: e.y - e.h * 0.6, dmg: Math.round(dmg), crit, fin: o.fin, src: o.src, tox: o.tox, id: e.id, boss: e.boss, open, w: o.src === 'melee' ? this.wep.base : undefined });
      if (o.src === 'melee' && s.charge && p.chg < 3 && ++p.chg === 3) this.emit('charged', { x: p.x, y: p.y });
      if (s.focus && o.src === 'skill' && this.castN && this.focusN !== this.castN && (open || e.hp <= 0)) { this.focusN = this.castN; const f = D.CARD_VAL.focus(s.focus); for (let i = 0; i < 3; i++) p.cds[i] = Math.max(0, p.cds[i] - f); this.emit('focus', { x: p.x, y: p.y, n: f }); }
      this.onHit(e, o, crit, dmg);
      if (o.src !== 'dot') {
        if (o.src === 'melee') { const h = Math.min(0.14, (o.fin || crit ? 0.082 : 0.042) * (0.45 + 0.55 * D.MELEE[this.wep.base].wt)); if (!p.exe) p.hold = Math.max(p.hold || 0, h); e.hold = Math.max(e.hold || 0, h); if (crit) { this.stop = Math.max(this.stop, 0.017); this.slow = Math.max(this.slow, 0.15); } } else if (o.src === 'shot') e.hold = Math.max(e.hold || 0, 0.03); // 때린 쪽과 맞은 쪽만 멈춘다
        const hv = this.heavy(e); if (!e.boss && ((o.src === 'melee' && o.fin) || Math.abs(o.kx || 0) >= 200)) { e.fly = this.t + 0.9; e.bowled = []; }
        e.poise += (o.poise || 0) * (o.src === 'melee' && this.cls === 'blunt' && this.ml.blunt >= 3 ? 1.35 : 1) * (e.b.solid || 1);
        const lim = e.b.poise ? e.b.poise * (e.elite ? 1.6 : 1) : 130 + e.max * 0.03;
        const arm = this.armored(e), wnd = !e.boss && e.st === 'wind'; if (e.poise >= lim && !arm) { e.poise = 0; e.stagger = e.boss ? 1.1 : 0.45; e.st = 'chase'; e.atk = null; if (e.boss) this.emit('break', { x: e.x, y: e.y - e.h }); }
        if (o.stun && !e.boss) { e.stagger = Math.max(e.stagger, o.stun); if (e.st === 'wind') e.st = 'chase'; }
        if (wnd && e.hp > 0) this.emit(e.st === 'wind' ? 'held' : 'cut', { id: e.id, x: e.x, y: e.y - e.h, src: o.src });
        if (o.fin && !e.boss && o.src === 'melee' && D.MELEE[this.wep.base].cut) { e.slow = Math.max(e.slow || 0, C.hurtCut); this.emit('gashed', { id: e.id }); }
        if (!e.boss && !arm) { if (o.kx) e.shoved = true; const wd = this.wind(); e.vx += ((o.kx || 0) / (hv ? 2 : e.b.poise <= 8 ? 0.8 : 1)) * (wd && sign(o.kx || 0) === wd ? this.rule.push : 1);
          if (o.ky && (e.ground || e.launch)) { e.vy = o.ky; e.ground = false; if (o.ky < -200) { if (!e.launch) this.log.lift = (this.log.lift || 0) + 1; e.launch = 1; e.jug = (e.jug || 0) + 1; e.stagger = Math.max(e.stagger, 0.6); if (e.st === 'wind') e.st = 'chase'; this.emit('lift', { x: e.x, y: e.y }); } }
          else if (e.launch && !e.ground && (e.jug || 0) < D.ACT.jug + 2 && (o.src === 'melee' || o.src === 'shot')) { e.jug = (e.jug || 0) + (o.src === 'shot' ? 0.25 : 0.5); e.vy = Math.min(e.vy, o.src === 'shot' ? -80 : -170); } }
        // 무거운 적은 버티다 세 번째에 되받아친다
        if (hv && !e.boss && o.src === 'melee' && !arm && e.hp > 0 && e.stagger <= 0 && e.st !== 'wind') { e.grit = (e.grit || 0) + 1; if (e.grit >= 3) { e.grit = 0; e.dir = sign(p.x - e.x); e.st = 'wind'; e.t = e.tot = Math.max(0.36, e.b.wind * 0.62); e.vx = 0; this.emit('wind', { id: e.id }); this.emit('grit', { x: e.x, y: e.y - e.h }); } }
        if (!e.boss && !e.grogged && !hv && e.hp > 0 && (o.src === 'melee' || o.src === 'shot') && e.hp < e.max * D.ACT.exe.hp * (e.elite ? 0.55 : 1) && !e.b.burst) { e.grogged = 1; if (this.dojo || this.R() < D.ACT.exe.p) { const gt = this.dojo ? 6 : D.ACT.exe.t; e.grog = this.t + gt; e.stagger = Math.max(e.stagger, gt); if (e.st === 'wind') e.st = 'chase'; e.atk = null; this.emit('grog', { x: e.x, y: e.y - e.h, id: e.id }); } }
        if (o.src === 'melee' || o.src === 'shot') {
          const pr = o.proc || 1; if (this.R() < (s.burn + 0) * pr) this.ignite(e, dmg);
          if (this.R() < (s.shock + this.buff('shock')) * pr) this.spark(e, dmg * 0.6), this.zap(e, dmg * 0.6, this.cp.evos.includes('storm') ? 4 : 2);
          this.hits++; if (this.cp.evos.includes('storm') && this.hits % 10 === 0) { this.emit('thunder', { x: e.x, y: e.y }); this.blast(e.x, e.y - 20, 80, this.wdmg() * 2, { src: 'echo' }); }
        }
      }
      this.forkHit(e, o); if (o.fin && o.src === 'melee' && (e.boss || e.elite) && !e.dead && e.hp > 0 && this.st.boom > 0 && this.R() < this.st.boom) this.bombs.push({ x: e.x - p.dir * 10, y: e.y - e.h * 0.5, t: 0.1, r: 80, dmg: this.wdmg() * 1.5, own: 1 });
      if (e.hp <= 0) { const over = -e.hp; this.kill(e, o); if (e.dead && this.uq.carry && o.src === 'melee' && over > 4) { const f = this.foes.filter((q) => this.canAim(q) && q !== e && Math.hypot(q.x - e.x, q.y - e.y) < 220).sort((a, b) => Math.abs(a.x - e.x) - Math.abs(b.x - e.x))[0]; if (f) { this.emit('zap', { x: e.x, y: e.y - 30, x2: f.x, y2: f.y - f.h * 0.5 }); this.hitFoe(f, over * 0.7, { src: 'echo', poise: 8 }); } } }
      return dmg;
    }
    ignite(e, d) { if (this.T.el4) e.fireBy = 1; e.burn = 3; e.burnD = Math.max(e.burnD, d * 0.28); }
    zap(e, d, n, solo) { let cur = e; const seen = new Set([e.id]); for (let i = 0; i < n; i++) { let b = null, bd = 210; for (const f of this.foes) if (!f.dead && !f.charm && !seen.has(f.id)) { const q = Math.hypot(f.x - cur.x, f.y - cur.y); if (q < bd) { bd = q; b = f; } } if (!b) { if (i === 0 && !solo) { this.hitFoe(e, d * 1.15, { src: 'dot' }); this.emit('zap', { x: e.x - 14, y: e.y - e.h - 40, x2: e.x, y2: e.y - e.h * 0.5 }); } break; } seen.add(b.id); this.spark(b, d); this.emit('zap', { x: cur.x, y: cur.y - cur.h * 0.6, x2: b.x, y2: b.y - b.h * 0.6 }); this.hitFoe(b, d, { src: 'dot' }); cur = b; } }
    blast(x, y, r, dmg, o) { this.hitProps((q) => Math.abs(q.x - x) < r + q.w / 2 && y > -q.h - r, 0); for (const e of this.foes) if (!e.dead && !e.charm && Math.hypot(e.x - x, e.y - e.h / 2 - y) < r + e.w / 2) this.hitFoe(e, dmg, Object.assign({ kx: sign(e.x - x) * 260, ky: -160, poise: 40 }, o)); }
    kill(e, o) { if (!e.dead) this.refund(e);
      if (e.dead) return; if (e.tr && e.tr.rise && !e.risen) { e.risen = true; e.down = D.TRAITS.rise.down; e.hp = 1; e.st = 'chase'; e.atk = null; e.hitT = 0; e.stagger = 0; e.burn = 0; this.emit('downed', { x: e.x, y: e.y - 20 }); return; }
      e.dead = true; e.deadT = 0; e.down = 0; e.grog = 0; if (o && (o.src === 'melee' || o.src === 'shot')) this.stop = Math.max(this.stop, 0.025); const p = this.pl; this.log.kills++; this.p.stats.kills++; this.log.by[e.type] = (this.log.by[e.type] || 0) + 1;
      this.streak++; this.streakT = 9; this.bestStreak = Math.max(this.bestStreak, this.streak);
      this.gainXp(e.xp * (1 + Math.min(0.5, (this.streak - 1) * 0.08)) * (this.night ? C.nightXp : 1), e.x, e.y - e.h); if (e.tag) this.orderTick('bounty', 1);
      let l = this.st.leech; if (this.cp.evos.includes('vampire')) l *= 2; this.heal(l, true);
      if (e.rm && this.room.hot && !e.boss && this.left() === 0 && !(this.room.waves > 0)) { this.stop = Math.max(this.stop, 0.12); this.slow = Math.max(this.slow, 0.5); this.emit('last', { x: e.x, y: e.y }); }
      this.emit('kill', { x: e.x, y: e.y, type: e.type, boss: e.boss, streak: this.streak, w: e.w, h: e.h });
      this.onKill(e, o); if (this.tw.id === 'spread' && (e.tox || 0) >= this.tw.need) { const l = this.foes.filter((f) => this.canAim(f) && Math.hypot(f.x - e.x, f.y - e.y) < this.tw.r); for (const f of l) { f.tox = Math.min(5, (f.tox || 0) + this.tw.n); f.toxT = 3; } this.emit('spread', { x: e.x, y: e.y - e.h / 2, l: l.map((f) => f.id) }); }
      const inferno = this.cp.evos.includes('inferno') && e.burn > 0;
      if (inferno || this.R() < this.st.boom) { this.bombs.push({ x: e.x, y: e.y - 20, t: 0.12, r: 105, dmg: this.wdmg() * 1.9 + e.max * 0.1, fire: inferno }); }
      if (e.b.burst) this.bombs.push({ x: e.x, y: e.y - 20, t: 0.55, r: e.b.burst, dmg: this.wdmg() * 1.5 + e.max * 0.3, hurt: e.dmg, gas: true });
      if (this.uq.ember && e.burn > 0) for (const f of this.foes.filter((q) => this.canAim(q) && !(q.burn > 0) && Math.hypot(q.x - e.x, q.y - e.y) < 220).slice(0, 2)) { this.ignite(f, e.burnD / 0.28); this.emit('zap', { x: e.x, y: e.y - 30, x2: f.x, y2: f.y - 30 }); }
      for (const c of this.clouds) if (c.spread && Math.abs(c.x - e.x) < c.r) { this.clouds.push({ x: e.x, y: e.y, r: 90, t: 4, dmg: c.dmg, own: 1, color: c.color, tick: 0 }); break; }
      if (e.boss) { this.bossDown(e); return; }
      if (e.chaser) this.dropGear(e.x, e.y - 30, 1.2, 2); else if (e.elite) this.dropGear(e.x, e.y - 30, 1.1);
      else if (this.R() < (o.matP || 0.3)) this.dropMat(e.x, e.y - 30, wpick(this.R, this.z.loot), 1);
    }
    bossDown(e) {
      this.gate = false; const z = this.p.zones[this.z.id]; this.firstBoss = !z.boss; if (!this.deep) { const id = this.z.id; if (this.p.slot[id] === undefined) this.p.slot[id] = E.slotOf(this.p, this.zi); if (E.wayNext(this.p).includes(id)) this.p.path.push(id); } z.boss = true; this.p.stats.bosses++; this.stop = 0.25; this.slow = 0.8;
      for (const s of this.shots) if (!s.own) s.life = 0; for (const c of this.clouds) if (!c.own) c.t = 0; for (const b of this.bombs) b.hurt = 0; this.haz = []; this.blind = 0; this.pl.drag = null; this.pl.inv = Math.max(this.pl.inv, 2.5); // 이긴 뒤 날아오던 것에 맞지 않는다
      for (const f of this.foes) if (!f.dead && !f.boss && f.x > this.arena) f.stagger = 2;
      this.dropGear(e.x, e.y - 60, 2.4, 2); this.dropGear(e.x + 20, e.y - 60, 1.2, 1); if (this.p.fac.radio >= 3) this.dropGear(e.x - 20, e.y - 60, 2.4, 2);
      for (let i = 0; i < 6; i++) this.dropMat(e.x + (i - 3) * 14, e.y - 50, i < 2 ? 'parts' : wpick(this.R, this.z.loot), 2, true); this.log.bossMat += 12;
      this.emit('bossDown', { x: e.x, y: e.y, name: e.b.name, part: this.z.part, first: this.firstBoss, dark: this.nightShut }); if (this.zi === D.TOWER && !this.deep) this.p.won = true;
    }
    gainXp(n, x, y) { if (this.dojo) return; n = Math.round(n); this.log.xp += n; const up = E.addXp(this.p, n); this.emit('xp', { x, y, n }); if (up) { this.log.levels += up; const h0 = this.st.hp; this.st = this.calc(); this.pl.wound *= 0.5; this.pl.hp = Math.min(Math.max(this.pl.hp, this.cap()), this.pl.hp + (this.st.hp - h0) + this.st.hp * C.lvHeal); this.emit('level', { lv: this.p.lv }); } }
    refresh() { const h0 = this.st.hp; this.st = this.calc(); this.wep = E.gearOf(this.cp, 'melee'); this.gun = E.gearOf(this.cp, 'gun'); this.pl.hp = clamp(this.pl.hp + Math.max(0, this.st.hp - h0), 1, Math.max(1, this.cap())); }
    dropMat(x, y, id, n, free) { this.drops.push({ x, y, vx: (this.R() - 0.5) * 180, vy: -260 - this.R() * 120, kind: 'mat', id, n, t: 0, free }); }
    dropGear(x, y, tier, minR, slots) { if (this.T.lok) tier += 0.7; const slot = slots ? slots[(this.R() * slots.length) | 0] : E.rollSlot(this.R, !this.gun); const rar = Math.max(minR || 0, E.rollRarity(this.R, this.st.luck, tier)); const g = E.makeGear(this.p, this.R, slot, null, rar, this.elv + this.R() * 1.5); this.drops.push({ x, y, vx: (this.R() - 0.5) * 220, vy: -380, kind: 'gear', g, t: 0 }); this.emit('gearDrop', { x, y, rar }); return rar; }
    // 가득 차면 더 싼 물건을 버리고 챙긴다. 우두머리 재료(free)는 칸을 쓰지 않는다
    addMat(id, n, free) { if (free) { this.free[id] = (this.free[id] || 0) + n; this.log.bossMatGot += n; this.orderStock(); return n; } let got = 0; while (n-- > 0) { if (this.bagN >= this.st.bag) { let w = null; for (const k in this.bag) if (this.bag[k] > 0 && !(this.order && this.order.mat === k) && D.MATS[k].val < D.MATS[id].val + (this.order && this.order.mat === id && !this.order.done ? 99 : 0) && (!w || D.MATS[k].val < D.MATS[w].val)) w = k; if (!w) { this.log.fullBag++; break; } this.bag[w]--; this.bagN--; this.log.swaps++; this.swapped[w] = (this.swapped[w] || 0) + 1; } this.bag[id] = (this.bag[id] || 0) + 1; this.bagN++; got++; } this.orderStock(); return got; }
    tellSwap(ids) { if (Object.keys(this.swapped).length) this.emit('swap', { out: this.swapped, ids }); this.swapped = {}; }
    // 가방에서 바로 쓰기: 안전할 때만. 되는 것과 안 되는 까닭을 함께 돌려준다
    fieldList() {
      const p = this.pl, N = this.fieldN || (this.fieldN = {}), hot = this.room.hot || this.gate || this.foes.some((e) => e.aware && !e.dead && !e.boss && !(e.charm > 0));
      return Object.entries(D.FIELD).map(([k, f0]) => { const f = this.pk.cargo && f0.heal ? Object.assign({}, f0, { heal: f0.heal * 2, max: f0.max + 1, desc: f0.desc.replace(/(\d+)%/, (_, n) => n * 2 + '%') }) : f0; let why = ''; for (const m in f.cost) if ((this.bag[m] || 0) < f.cost[m]) why = '재료 부족'; if (f.item && this.p.items[f.item] >= E.itemMax(this.p, f.item)) why = '가득'; if (f.heal && !(f.wound && p.wound > 0) && p.hp >= this.cap() - 0.5) why = '체력 가득'; if (f.max && (N[k] || 0) >= f.max) why = '이번 판엔 끝'; if (hot) why = '싸우는 중'; return { k, f, left: f.max ? f.max - (N[k] || 0) : null, ok: !why, why }; });
    }
    field(k) { const q = this.fieldList().find((a) => a.k === k); if (!q || !q.ok) return false; const f = q.f, p = this.pl; for (const m in f.cost) { this.bag[m] -= f.cost[m]; this.bagN -= f.cost[m]; } this.fieldN[k] = (this.fieldN[k] || 0) + 1; if (f.wound) p.wound = 0; if (f.heal) this.heal(this.st.hp * f.heal); if (f.item) this.p.items[f.item]++; if (f.ammo) this.p.mats.ammo += f.ammo; this.log.field = (this.log.field || 0) + 1; this.orderStock(); this.emit('field', { k, x: p.x, y: p.y }); return true; }
    bagLow() { for (const k in this.bag) if (this.bag[k] > 0 && D.MATS[k].val < 2) return true; return false; }
    // 재고 확보 의뢰를 받으면 그 재료가 더 눈에 띈다
    roomLoot() { const b = this.z.loot, G = this.room.goods || []; const o = this.order && this.order.id === 'stock' ? this.order.mat : '', key = this.room.id + o; if (this.rl && this.rl.key === key) return this.rl.t; let sum = 0; for (const k in b) sum += b[k]; const t = {}, rest = 1 - (G[0] ? D.GOODS[0] : 0) - (G[1] ? D.GOODS[1] : 0); for (const k in b) t[k] = (b[k] / sum) * rest; G.forEach((k, i) => (t[k] = (t[k] || 0) + D.GOODS[i])); if (o) { const w = Math.max(t[o] || 0, D.STOCK[G.includes(o) ? 0 : 1]), m = (1 - w) / Math.max(1e-6, 1 - (t[o] || 0)); for (const k in t) t[k] *= m; t[o] = w; } /* 의뢰한 재료는 어느 방에서나 웬만큼, 그 재료의 방에서는 많이 나온다 */ this.rl = { key, t }; return t; } // 방 이름에 맞는 재료가 먼저 나온다
    openCont(c) {
      const k = D.CONTAINERS[c.k], R = this.R; if (k.sp) return this.openSp(c, k); this.log.searched++; this.p.stats.loot++; let n = k.rolls[0] + ((R() * (k.rolls[1] - k.rolls[0] + 1)) | 0); const got = {};
      if (R() < this.st.luck) n++; if (this.room.kind === 'store') n++; const dbl = this.cp.evos.includes('jackpot') && R() < 0.2; if (dbl) n *= 2;
      for (let i = 0; i < n; i++) { const id = k.only ? k.only[(R() * k.only.length) | 0] : wpick(R, this.roomLoot()); if (this.addMat(id, id === 'ammo' ? 2 : 1)) got[id] = (got[id] || 0) + 1; }
      this.emit('loot', { x: c.x, y: c.y, got, dbl, full: this.bagN >= this.st.bag, k: c.k, night: this.night }); this.tellSwap(Object.keys(got));
      const N = this.night; this.log[N ? 'contNight' : 'contDay']++;
      if (R() < k.gear * (this.T.lok ? 1.4 : 1) * (1 + this.st.luck) * (N ? C.nightGear : 1)) this.log[N ? 'gearNight' : 'gearDay'].push(this.dropGear(c.x, c.y - 30, k.tier + (N ? C.nightTier : 0), k.min || (this.dm.empty ? 2 : 0), k.slots)); if (k.item && this.p.items[k.item] < E.itemMax(this.p, k.item)) this.p.items[k.item]++; if (k.trap) this.spring(this.zi > 2 ? 3 : 2); if (this.uq.stamp && this.log.searched % 8 === 0) this.dropGear(c.x, c.y - 30, 0.8);
      this.gainXp((5 + k.tier * 4) * (1 + 0.09 * (this.elv - 1)) * this.st.sxp, c.x, c.y - 40); this.noise(c.x, 90);
    }
    hurt(dmg, x, src, o) { // o.min: 이 아래로는 체력이 내려가지 않는다
      if (this.night && !this.first && !this.gate && src !== 'cart') dmg *= C.nightDmg;
      const sb = this.boss; this.sigHit = !!(sb && sb.b.name && src === sb.type && (this.hazNow || sb.atk === 'needle' || sb.atk === 'shove' || (sb.atk && (D.BOSS_MOVES[sb.atk] || {}).cd)));
      const p = this.pl; if (this.over) return false;
      if (p.dodgeT > 0.04 || p.dash) { if (!p.perf && p.dodgeT > 0) { p.perf = true; p.counter = 1.6; p.stam = Math.min(this.st.stam, p.stam + 22); this.slow = 0.42; this.log.perfect++; this.perfAt = this.t; if (this.dm.thin) this.heal(this.st.hp * 0.03); if (this.uq.lasttrain) p.finT = 2; if (this.uq.heel) p.stam = this.st.stam; this.onPerfect(); if (this.uq.stopped) for (let i = 0; i < 3; i++) p.cds[i] = Math.max(0, p.cds[i] - 1.5); this.emit('perfect', { x: p.x, y: p.y }); } return false; }
      if (p.inv > 0) return false;
      if (this.cp.evos.includes('fortress') && p.fort <= 0) { p.fort = 20; p.inv = 0.5; this.emit('fort', { x: p.x, y: p.y }); return false; }
      let a = this.st.armor; let d = dmg * (1 - a) * this.hurtMul(x); if (p.guard > 0) d *= 0.2; const fk = p.fk; if (fk && fk.f === 'guard' && fk.t > 0) { d *= 0.4; const f = this.foes.filter((e) => this.canAim(e) && e.type === src && Math.abs(e.x - x) < 60).sort((a, b) => Math.abs(a.x - x) - Math.abs(b.x - x))[0]; this.emit('forkHit', { f: 'guard', x: p.x + sign(x - p.x) * 18, y: p.y - 36, d: sign(x - p.x) }); if (f) { this.hitFoe(f, fk.W * fk.v, { src: 'echo', kx: sign(f.x - p.x) * 200, poise: 30, stun: 0.5 }); if (this.over) return true; } }
      const K = this.pk; if (K.hardhat && this.hatR !== this.room.id) { this.hatR = this.room.id; d *= 0.5; this.emit('perk', { k: 'hardhat', x: p.x, y: p.y - 66 }); } if (K.beanie && p.hp < this.st.hp * 0.4) d *= 0.84; if (K.hiking && this.t - (this.dodgeAt || -9) < 2.5) d *= 0.85; if (K.denim && p.use > 0) d *= 0.6; if (p.bul > 0) { p.bulStore += d; d *= 0.2; }
      const blk = p.block > 0 && this.mv.block && src !== 'cart' && (x - p.x) * p.dir > -6; if (blk) { d *= 1 - this.mv.block.cut; p.block = 0; p.rip = 1.4; this.emit('blocked', { x: p.x + p.dir * 18, y: p.y - 34 }); if (this.tw.id === 'ring') { this.blast(p.x, p.y - 30, this.tw.r, this.wdmg() * this.tw.m, { src: 'echo', poise: 24 }); this.emit('slam', { x: p.x, y: p.y, r: this.tw.r, style: 'steel' }); } }
      p.calm = 0; p.wardOn = false; if (p.ward > 0) { const w = Math.min(p.ward, d); p.ward = 0; d -= w; this.emit('wardHit', { x: p.x, y: p.y }); }
      d = Math.max(0, Math.round(d)); if (o && o.min) d = Math.max(0, Math.min(d, Math.ceil(p.hp - o.min))); if (d >= p.hp && this.uq.fragile && !this.saved) { this.saved = true; p.hp = d + 1; this.emit('saved', { x: p.x, y: p.y }); } p.hp -= d;
      if (d >= this.st.hp * C.wound.at && p.hp > 0 && !this.uq.padded && !(this.zi === 0 && !this.deep && this.p.stats.runs <= 2)) { const w0 = p.wound; p.wound = Math.min(this.st.hp * C.wound.max, p.wound + d * C.wound.part, this.st.hp - p.hp); if (p.wound > w0) { this.log.wounds = (this.log.wounds || 0) + 1; this.emit('wound', { x: p.x, y: p.y }); } } p.inv = this.saved === true ? 1.5 : K.knee ? 0.9 : 0.65; if (K.rubber) { const f = this.foes.find((e) => !e.dead && !e.boss && e.type === src && Math.abs(e.x - x) < 40); if (f) { f.stagger = Math.max(f.stagger, 0.7); f.atk = null; if (f.st === 'wind') f.st = 'chase'; this.emit('zap', { x: p.x, y: p.y - 34, x2: f.x, y2: f.y - f.h * 0.5 }); } } if (this.saved) this.saved = 2; p.search = null; p.use = 0; if (!blk && !this.uq.stance) { p.hurt = 0.28; p.dive = null; p.hold = 0; p.vx = sign(p.x - x) * 230; if (p.guard <= 0 && p.bul <= 0) { p.atkT = 0; p.pass = null; } }
      { const q = this.order; if (q && q.id === 'parcel' && !q.broken && ++q.hits >= 3) { q.broken = true; this.emit('broken'); } } this.log.dmgTaken += d; this.log.last = src; this.stop = Math.max(this.stop, 0.06); this.emit('hurt', { x: p.x, y: p.y, dmg: d, src, blk, from: x });
      if (p.hp <= 0 && this.T.s3 && !this.wind2) { this.wind2 = true; p.hp = this.st.hp * 0.25; p.wound = 0; p.inv = 2; this.emit('wind2', { x: p.x, y: p.y }); this.blast(p.x, p.y - 30, 120, 1, { src: 'echo', poise: 60 }); }
      if (p.hp <= 0 && this.palSave()) p.inv = 2; if (p.hp <= 0) { p.hp = 0; this.finish('dead'); } return true;
    }
    // ───── 움직임
    heavy(e) { return !!e.boss || e.b.poise > 25; }
    // 마무리에 떠오르는 빠르기. 무거운 적은 거의 안 뜨고, 같은 적을 거푸 띄우면 덜 뜬다
    liftV(e) { if (e.boss) return 0; if (this.heavy(e)) return -90; const n = e.jug || 0; return n >= D.ACT.jug ? -120 : -D.ACT.lift * (e.elite ? 0.85 : 1) * (1 - n * 0.14); }
    // 가까운 적에게 닿을 만큼만 파고든다. 방향을 안 눌렀으면 바로 뒤의 적에게 돌아선다
    lungeTo(rg, mx) {
      const p = this.pl, A = D.ACT.lunge, near = (d, r) => { let b = null, bd = r; for (const f of this.foes) if (this.canAim(f) && f.st !== 'lurk' && Math.abs(f.y - p.y) < 60) { const q = (f.x - p.x) * d - f.w / 2; if (q > -f.w && q < bd) { bd = q; b = f; } } return b; };
      let t = near(p.dir, rg + A.max); if (!t && Math.abs(mx) < 0.2 && near(-p.dir, rg + 20)) { p.dir = -p.dir; p.vx = -p.vx; t = near(p.dir, rg + A.max); } if (!t) return;
      let d = clamp((t.x - p.x) * p.dir - t.w / 2 - rg * 0.6, 0, A.max); if (p.plat) d = Math.min(d, Math.max(0, p.dir > 0 ? p.plat.x + p.plat.w - 6 - p.x : p.x - p.plat.x - 6)); if (d < 6) return; p.lng = Math.max(0.07, p.atkDur * 0.34); p.lngV = p.dir * Math.min(A.v, d / p.lng); this.log.lunge = (this.log.lunge || 0) + 1; if (d > 36) this.emit('lunge', { x: p.x, y: p.y, d: p.dir });
    }
    // 공중에서 맞히면 나와 적이 함께 잠깐 머물고, 마무리는 바닥으로 내리꽂는다
    airHit(e, fin) {
      const p = this.pl, A = D.ACT; if ((p.airN || 0) < A.airN) { p.airN = (p.airN || 0) + 1; p.vy = Math.min(p.vy, A.airV); p.airT = 0.26; } this.log.air = (this.log.air || 0) + 1; if (e.dead || this.heavy(e) || e.ground) return;
      e.launch = 1; e.stagger = Math.max(e.stagger, 0.6); if (fin) { e.vy = 780; e.vx = p.dir * 60; e.spike = 1; this.emit('spike', { x: e.x, y: e.y - e.h * 0.5 }); } else { e.vy = Math.min(e.vy, A.foeV); e.vx = p.vx * 0.6 + p.dir * 24; }
    }
    // 떨어진 적: 내리꽂혔으면 둘레까지 흔든다
    thump(e) {
      const s = e.spike; e.launch = 0; e.spike = 0; e.stagger = Math.max(e.stagger, 0.42); e.prone = this.t + 0.38; this.emit('thump', { x: e.x, y: e.y, big: s }); if (!s) return;
      const W = this.wdmg(); this.rawHit(e, W * 0.5); for (const f of this.foes) if (f !== e && !f.dead && !f.boss && !(f.charm > 0) && Math.abs(f.x - e.x) < 74 && Math.abs(f.y - e.y) < 40) { this.rawHit(f, W * 0.4); if (!f.dead && !this.heavy(f)) { f.stagger = Math.max(f.stagger, 0.5); f.vx = sign(f.x - e.x) * 150; f.vy = -200; f.ground = false; f.launch = 1; } }
    }
    // 날아가는 적이 다른 적을 친다. 맞은 적도 날아가 또 부딪힐 수 있다
    bowl(e) {
      const B = D.ACT.bowl; if (!(e.fly > this.t) || !e.bowled || Math.abs(e.vx) < B.v) return; const d = sign(e.vx);
      for (const f of this.foes) { if (f === e || f.dead || f.boss || f.charm > 0 || f.st === 'lurk' || e.bowled.includes(f.id) || (f.x - e.x) * d < -4 || Math.abs(f.x - e.x) > (e.w + f.w) / 2 + 5 || Math.abs(f.y - e.y) > 48) continue;
        e.bowled.push(f.id); const v = e.vx; e.vx *= 0.62; this.log.bowl = (this.log.bowl || 0) + 1; this.emit('bowl', { x: (e.x + f.x) / 2, y: f.y - f.h * 0.55, d }); this.rawHit(f, this.wdmg() * B.m); if (f.dead) continue; f.aware = true; f.stagger = Math.max(f.stagger, this.heavy(f) ? 0.3 : B.stun); if (f.st === 'wind' || f.st === 'idle') f.st = 'chase'; f.atk = null; if (!this.heavy(f)) { f.vx = v * 0.85; f.vy = -230; f.ground = false; f.launch = 1; f.fly = this.t + 0.6; f.bowled = [e.id]; } }
    }
    // 내려찍기
    diveLand() {
      const p = this.pl, A = D.ACT.dive; p.dive = null; p.diveCd = A.cd; p.atkLock = A.rest; p.vx *= 0.3; p.inv = Math.max(p.inv, 0.1); this.log.dive = (this.log.dive || 0) + 1; this.emit('diveLand', { x: p.x, y: p.y, r: A.r }); this.noise(p.x, 260); const W = this.wdmg() * A.m, w = D.MELEE[this.wep.base];
      for (const e of this.foes) if (this.canAim(e) && Math.abs(e.x - p.x) < A.r + e.w / 2 && Math.abs(e.y - p.y) < 62) this.hitFoe(e, W, { src: 'melee', fin: 1, kx: sign(e.x - p.x) * 190, ky: this.liftV(e) * 0.8, poise: w.poise * 2 }); p.hold = Math.min(p.hold || 0, 0.07);
      this.hitProps((q) => Math.abs(q.x - p.x) < A.r * 0.7 + q.w / 2 && Math.abs(p.y) < 20, p.dir);
    }
    // 처형: 비틀거리는 적에게 달려들어 끝낸다. 그동안은 맞지 않고, 적도 새로 치지 않는다
    isGrog(e) { return !e.dead && e.grog > this.t && e.stagger > 0 && !e.launch && !(e.down > 0); }
    tryExec(mx) {
      const p = this.pl, X = D.ACT.exe; let t = null, bd = X.r; for (const e of this.foes) if (this.canAim(e) && this.isGrog(e) && Math.abs(e.y - p.y) < 40) { const dx = e.x - p.x, q = Math.abs(dx); if (q < bd && (Math.abs(mx) < 0.2 ? q < 70 || dx * p.dir > 0 : dx * mx > 0)) { bd = q; t = e; } } if (!t) return false;
      p.atkBuf = 0; p.atkT = 0; p.pass = null; p.search = null; p.lng = 0; p.dir = sign(t.x - p.x); p.exe = { e: t, t: X.dur, x0: p.x, hit: 0 }; p.inv = Math.max(p.inv, X.dur + 0.3); t.hold = 0; this.emit('exeGo', { x: t.x, y: t.y - t.h * 0.5 }); return true;
    }
    stepExec(dt) {
      const p = this.pl, x = p.exe, e = x.e, X = D.ACT.exe; x.t -= dt; p.vx = 0; const q = X.dur - x.t; if (!x.hit && (e.dead || !this.foes.includes(e))) { p.exe = null; return; }
      if (!x.hit) { const k = Math.min(1, q / 0.16), to = e.x - p.dir * (e.w / 2 + 20); p.x = clamp(x.x0 + (to - x.x0) * k * (2 - k), 14, this.len - 14); e.stagger = 0.5; e.vx = 0; e.grog = this.t + 0.5; if (q >= X.at) { x.hit = 1; this.log.exe = (this.log.exe || 0) + 1; const hp = p.hp < this.cap() * 0.8 || !this.gun; this.emit('exe', { x: e.x, y: e.y - e.h * 0.6, d: p.dir, hp }); this.hitFoe(e, e.max * 4, { src: 'melee', fin: 1, crit: true, ignore: 1, kx: p.dir * 330, ky: -300, poise: 40 }); if (hp) this.heal(this.st.hp * X.heal); else this.p.mats.ammo += 2; this.stop = Math.max(this.stop, 0.05); this.slow = Math.max(this.slow, 0.3); } }
      if (x.t <= 0) { p.exe = null; p.atkT = 0; p.atkLock = 0; }
    }
    // 적의 순번: 한꺼번에 치는 수를 정하고, 너무 조용하면 하나가 달려든다
    diffN() { return this.p.diff === undefined ? 1 : this.p.diff; }
    turnOk(e) { if (this.pl.exe) return false; let n = 0; for (const f of this.foes) if (!f.dead && !f.boss && f.st === 'wind' && !!f.b.ranged === !!e.b.ranged) n++; return n < D.ACT.turn.n[this.diffN()]; }
    // 연습장: 다치지도 잃지도 않는 방에서 기술 하나씩 해 본다
    toDojo(i) { this.dojo = { i, n: 0, t: 0, done: 0, wait: 0 }; this.wx = 'clear'; this.time = 9999; this.boss = null; this.order = null; this.evt = null; this.goal = null; this.conts = []; this.props = []; this.wires = []; this.exits = []; this.plats = []; this.haz = []; this.foes = []; const p = this.pl; p.x = this.len / 2; p.y = 0; p.vx = p.vy = 0; this.dojoFoes(); }
    dojoFoes() {
      const L = D.TECH[this.dojo.i].dr, p = this.pl, s0 = p.x > this.len * 0.6 ? -1 : p.x < this.len * 0.4 ? 1 : p.dir;
      while (this.foes.filter((e) => !e.dead).length < L.foes) { const k = this.foes.filter((e) => !e.dead).length, s = L.line || L.foes === 1 ? s0 : k % 2 ? -s0 : s0, e = this.spawn('walker', clamp(p.x + s * (110 + k * 34), 30, this.len - 30), 0, { aware: true }); e.max = Math.round(this.wdmg(1) * 9); e.hp = L.weak ? Math.round(e.max * 0.5) : e.max; e.dmg = 0.5; e.atkCd = L.hit ? 1.1 : 99; e.dir = sign(p.x - e.x); }
    }
    stepDojo(dt) {
      const J = this.dojo, T = D.TECH[J.i], L = T.dr, p = this.pl, has = (t) => this.ev.some((e) => e.t === t); J.t += dt; this.time = 9999; this.drops = []; p.hp = Math.max(p.hp, this.st.hp * 0.7); p.wound = 0; if (p.ground) p.stam = Math.min(this.st.stam, p.stam + 30 * dt);
      for (const e of this.foes) if (!e.dead) { if (!L.hit) e.atkCd = 99; if (!L.weak && e.hp < e.max * 0.45) e.hp = e.max; }
      if (T.id === 'dodge') for (const e of this.foes) { if (e.st !== 'wind' && e.atkCd > 0.8) e.atkCd = 0.8; const w = e.st === 'wind'; if (e.dw && !w && e.stagger <= 0 && !(p.counter > 0) && this.t - (this.dodgeAt || -9) < 0.3 && Math.abs(e.x - p.x) < 150) { p.counter = 1.6; this.slow = 0.42; this.perfAt = this.t; this.emit('perfect', { x: p.x, y: p.y }); } e.dw = w; } // 연습에서는 아슬아슬한 때를 넉넉히 본다
      if (J.done > 0) return; let k = 0;
      if (T.id === 'combo') k = this.ev.some((e) => e.t === 'hit' && e.src === 'melee' && e.fin); else if (T.id === 'dodge') k = has('perfect'); else if (T.id === 'upper') k = has('lift') && p.up; else if (T.id === 'air') k = !p.ground && !p.dive && this.ev.some((e) => e.t === 'hit' && e.src === 'melee'); else if (T.id === 'dive') k = has('diveLand') && has('hit'); else if (T.id === 'bowl') k = has('bowl') || has('wallHit'); else k = has('exe');
      if (k) { J.n++; this.emit('drill', { n: J.n, need: L.n, x: p.x, y: p.y - 80 }); if (J.n >= L.n) J.done = this.t; }
      if (this.foes.filter((e) => !e.dead).length < L.foes) { J.wait += dt; if (J.wait > 0.9) { J.wait = 0; this.dojoFoes(); } } else J.wait = 0;
    }
    pressFoes(dt) {
      if (this.dojo) return;
      const p = this.pl, A = D.ACT.turn; if (p.exe || p.stealth > 0) { this.calmT = 0; return; } let t = null, bd = 320; for (const e of this.foes) { if (e.dead || e.charm > 0 || !e.aware) continue; if (e.st === 'wind' || (e.boss && this.gate)) { this.calmT = 0; return; } if (e.boss || e.b.ranged || e.b.scream || e.stagger > 0 || e.down > 0 || e.st !== 'chase') continue; const q = Math.abs(e.x - p.x); if (q < bd && Math.abs(e.y - p.y) < 60) { bd = q; t = e; } }
      if (!t) return; this.calmT = (this.calmT || 0) + dt; if (this.calmT < A.calm[this.diffN()] * (this.first && this.zi === 0 ? 1.7 : 1)) return; this.calmT = 0; t.rush = this.t + 1.3; t.atkCd = 0; this.emit('rush', { x: t.x, y: t.y - t.h });
    }
    // ───── 적
    stepFoe(e, dt) {
      const p = this.pl, R = this.R; if (e.flash > 0) e.flash -= dt; if (e.hold > 0) { e.hold -= dt; return; }
      const wasOpen = e.open; e.open = this.isOpen(e); if (e.open && !wasOpen) { this.log.opens++; this.emit('open', { x: e.x, y: e.y - e.h }); }
      if (e.dead) { e.deadT += dt; e.vx *= e.y < 0 ? 0.985 : 0.9; e.x += e.vx * dt; if (e.deadT < 0.8 && e.y < 0) this.bowl(e); if (e.y < 0 && !e.ground) { const py = e.y; e.vy += G * dt; e.y += e.vy * dt; this.land(e, e.w, py); } if (e.x < 14 || e.x > this.len - 14) { e.x = clamp(e.x, 14, this.len - 14); e.vx *= -0.3; } if (e.deadT > 6) e.gone = true; return; }
      if (e.burn > 0) { e.burn -= dt; e.bt = (e.bt || 0) + dt; if (e.bt > 0.5) { e.bt = 0; this.hitFoe(e, e.burnD, { src: 'dot' }); if (e.dead) return; } if (e.burn <= 0) e.burnD = 0; }
      if (e.toxT > 0) { e.toxT -= dt; e.tt = (e.tt || 0) + dt; if (e.tt > 0.5) { e.tt = 0; this.hitFoe(e, this.wdmg() * 0.05 * 0.5 * e.tox, { src: 'dot', tox: 1 }); if (e.dead) return; } if (e.toxT <= 0) e.tox = 0; }
      if (e.poise > 0) e.poise = Math.max(0, e.poise - (e.boss ? 9 : 14) * dt);
      if (e.atkCd > 0) e.atkCd -= dt; if (e.root > 0) e.root -= dt; if (e.drop > 0) e.drop -= dt;
      const py = e.y;
      if (e.boss && this.gate) { if (!e.sig) e.sig = e.b.sig.map((m, i) => ({ m, cd: i ? 1.5 + this.R() * 2 : 3.6 + this.R() * 1.8, n: 0 })); e.sig.forEach((s, i) => { if (!i || e.phase === 2) s.cd -= dt; }); }
      if (e.down > 0) { e.down -= dt; e.vx *= 0.8; if (e.down <= 0) { e.hp = Math.round(e.max * D.TRAITS.rise.hp); e.st = 'chase'; e.atkCd = 0.5; this.emit('rose', { x: e.x, y: e.y - e.h }); } }
      else if (e.launch || e.stagger > 0) { e.stagger = e.launch && !e.ground ? Math.max(e.stagger, 0.16) : e.stagger - dt; e.vx *= Math.pow(e.ground ? 0.002 : 0.45, dt); }
      else if (e.charm > 0) this.stepCharm(e, dt);
      else if (e.boss) this.stepBoss(e, dt);
      else {
        const dc = this.decoy && !(e.dead), T = dc ? this.decoy : p, dx = T.x - e.x, adx = Math.abs(dx), dy = T.y - e.y, sp = e.spd * (this.night ? 1.25 : 1) * (e.slow > 0 ? 0.5 : 1) * (1 + (e.rageN || 0) * D.TRAITS.rage.v) * (e.rush > this.t ? D.ACT.turn.rush : 1);
        if (e.lure > 0 && !e.aware) { e.lure -= dt; e.sus = 0; const lx = e.lureX - e.x; if (Math.abs(lx) > 26 + (e.id % 4) * 10) { e.dir = sign(lx); e.vx = e.dir * Math.max(90, sp * 1.5); } else e.vx = 0; if (e.plat && Math.abs(lx) < 140 && e.y < -20) { e.drop = 0.25; e.y += 2; } if (e.lure <= 0) e.home = e.x; }
        else if (e.st === 'idle' || e.st === 'lurk') {
          e.t -= dt; if (e.st === 'idle') { if (e.t <= 0) { e.t = 1.5 + R() * 2.5; e.wander = R() < 0.5 ? 0 : R() < 0.5 ? -1 : 1; if (Math.abs(e.x - e.home) > 90) e.wander = sign(e.home - e.x); if (e.wander) e.dir = e.wander; } e.vx = (e.wander || 0) * sp * 0.35; } else e.vx = 0;
          const front = dx * e.dir > 0; let see = e.st === 'lurk' ? 74 : front ? 235 : 70; if (p.stealth > 0) see = 0; see *= (1 - this.st.hush * 0.5) * this.seeK();
          if (adx < see && Math.abs(dy) < 130) { e.sus += dt * (adx < 90 ? 5 : 2.2); if (e.sus > 0.5) { e.aware = true; e.st = 'chase'; e.atkCd = e.b.lurk ? 0.05 : 0.35; this.emit('alert', { x: e.x, y: e.y - e.h }); } } else e.sus = Math.max(0, e.sus - dt);
        } else if (e.st === 'chase') {
          if (p.stealth > 0) { e.vx = 0; e.lost = (e.lost || 0) + dt; }
          else {
            e.dir = sign(dx); const far = !!(e.b.ranged || e.b.scream), seen = !far || this.onView(e.x), near = adx < e.b.range && seen && Math.abs(dy) < (e.b.ranged ? 190 : 50); // 화면 밖에서는 멀리서 공격하지 않는다
            if (near && e.atkCd <= 0 && this.turnOk(e)) { e.st = 'wind'; e.t = e.tot = e.rageN ? Math.max(Math.min(e.b.wind, D.TRAITS.rage.wind), e.b.wind / (1 + e.rageN * D.TRAITS.rage.v)) : e.b.wind; e.vx = 0; this.emit('wind', { id: e.id }); }
            else if (e.b.ranged && adx < 120 && seen) e.vx = -e.dir * sp * 0.8;
            else if (!seen || adx > (e.b.ranged ? 230 : e.b.range * 0.75)) e.vx += clamp(e.dir * sp - e.vx, -900 * dt, 900 * dt);
            else e.vx *= 0.8;
            if (e.root > 0) e.vx = 0;
            if (!e.b.ranged && e.ground && adx < 130 && dy < -50 && e.type !== 'bloater' && e.type !== 'crawler') { e.climb += dt; if (e.climb > (e.type === 'runner' ? 0.5 : 1.1)) { e.climb = 0; e.vy = -Math.sqrt(2 * G * Math.min(150, -dy + 34)); e.vx = clamp(dx * 1.5, -160, 160); e.ground = false; } } else if (e.ground) e.climb = 0;
            if (dy > 50 && e.plat && adx < 120) { e.drop = 0.25; e.y += 2; }
          }
        } else if (e.st === 'wind') {
          e.t -= dt; e.vx *= 0.8;
          if (e.t <= 0) {
            e.st = 'rec'; e.t = e.b.rec; e.atkCd = e.b.rec + 0.25; if (e.mean) { e.t *= C.elite.rest; e.atkCd *= C.elite.rest; }
            if (e.b.ranged) { const Q = clamp(adx / 330, 0.35, 0.95); this.shots.push({ x: e.x + e.dir * 14, y: e.y - 50, vx: (T.x + (T.vx || 0) * Q * 0.35 - e.x) / Q, vy: (T.y - 30 - (e.y - 50) - 0.5 * 760 * Q * Q) / Q, g: 760, life: 2.5, dmg: this.bite(e), own: 0, kind: 'acid', r: 9, src: e.type }); this.emit('spit', { x: e.x, y: e.y - 50 }); }
            else if (e.b.scream) { this.emit('scream', { x: e.x, y: e.y - 50 }); this.noise(e.x, 900); if (adx < 230) p.stam = Math.max(0, p.stam - 25); if (this.foes.length < 13) this.spawn('runner', clamp(e.x + e.dir * -420, 20, this.len - 20), 0, { aware: true }); }
            else { if (e.type === 'runner') e.vx = e.dir * 260; else if (e.type === 'crawler') { e.vx = e.dir * 230; e.vy = -200; e.ground = false; } else e.vx = e.dir * 90; e.hitT = 0.14; e.did = false; this.emit('foeSwing', { x: e.x, y: e.y, d: e.dir, type: e.type }); }
          }
        } else if (e.st === 'rec') {
          e.t -= dt; if (e.hitT > 0) { e.hitT -= dt; if (!e.did && !dc && dx * e.dir > -14 && adx < e.b.range + 16 && Math.abs(p.y - e.y) < 56) { e.did = true; this.hurt(this.bite(e), e.x, e.type); } } else e.vx *= 0.86;
          if (e.t <= 0) e.st = 'chase';
        }
      }
      e.walkT += Math.abs(e.vx) * dt; e.vy = Math.min(900, e.vy + G * dt * (e.launch && !e.spike ? 0.62 : 1)); e.x += e.vx * dt; e.y += e.vy * dt; this.land(e, e.w, py); if (e.launch && e.ground) this.thump(e); if (e.dead) return; if (e.jug && e.ground && e.stagger <= 0) e.jug = 0; this.bowl(e); if (this.rule.fall) this.fell(e); this.apart(e, dt); e.now = this.isNow(e); if (e.fly > this.t && Math.abs(e.vx) > D.WALL.v && (e.x < (this.gate ? this.arena + 22 : 18) || e.x > this.len - 26)) { const d = sign(e.vx); e.fly = 0; e.vx = -d * 170; if (!this.heavy(e) && !e.boss) { e.vy = -270; e.ground = false; e.launch = 1; } this.log.wall = (this.log.wall || 0) + 1; this.emit('wallHit', { x: clamp(e.x, 16, this.len - 24), y: e.y - e.h * 0.6, d }); this.rawHit(e, this.wdmg() * D.WALL.m * (this.T.mi4 ? 3 : 1) * (this.tw.wall || 1)); if (!e.dead) e.stagger = Math.max(e.stagger, D.WALL.stun); }
      if (this.room.gate && (e.boss || (this.gate && e.x > this.arena))) e.x = clamp(e.x, this.gate || !e.aware ? this.arena + 20 : 20, this.len - 24); else e.x = clamp(e.x, 16, this.len - 24);
    }
    // 송신탑: 밀려 떨어진 적은 크게 다친다
    fell(e) { if (!e.ground) return; const d = e.y - (e.gy || 0); if (e.shoved && d >= this.rule.fall && !e.boss) { this.log.ruleFall = (this.log.ruleFall || 0) + 1; this.rawHit(e, e.max * this.rule.fallPct); if (!e.dead) e.stagger = Math.max(e.stagger, 1); this.emit('fell', { x: e.x, y: e.y - e.h }); } if (d || Math.abs(e.vx) < 40) e.shoved = false; e.gy = e.y; }
    // 적과 주인공이 겹쳐 서지 않게 벌린다. 회피·돌진으로 지나갈 때는 막지 않는다
    apart(e, dt) {
      const p = this.pl; if (e.charm > 0 || !e.aware || p.dodgeT > 0 || p.dash || p.blink || p.pass || Math.abs(p.y - e.y) > 44 || (e.boss && e.st === 'act' && ['charge', 'leap', 'transfer', 'needle'].includes(e.atk)) || p.drag || (e.boss && e.atk === 'transfer')) return;
      const d = e.x - p.x, s = d === 0 ? p.dir : sign(d), gap = (e.boss ? e.w * 0.35 + 24 : 32) - Math.abs(d); if (gap <= 0) return;
      if (e.boss) { const m = Math.min(gap / 2, 130 * dt); e.x += s * m; p.x = clamp(p.x - s * m, this.gate ? this.arena + 10 : 14, this.len - 14); } else e.x += s * Math.min(gap, 280 * dt);
    }
    // 적끼리 한 점에 겹쳐 서지 않게 벌린다. 치려는 쪽이 자리를 지키고 나머지가 비킨다
    spread2(dt) {
      const l = this.foes.filter((e) => !e.dead && e.aware && !e.boss && !(e.charm > 0) && e.ground && !(e.fly > this.t) && !(e.hitT > 0) && !(e.down > 0)); const p = this.pl;
      for (let i = 0; i < l.length; i++) for (let j = i + 1; j < l.length; j++) {
        const a = l[i], b = l[j]; if (Math.abs(a.y - b.y) > 30) continue; const dx = b.x - a.x, g = C.gap - Math.abs(dx); if (g <= 0) continue;
        const aw = a.st === 'wind', bw = b.st === 'wind', s = Math.abs(dx) > 1 ? sign(dx) : a.id < b.id ? 1 : -1, m = Math.min(g, C.gapV * dt);
        // 둘 다 같은 처지면 주인공에게서 먼 쪽이 물러난다
        const back = aw !== bw ? !aw : Math.abs(a.x - p.x) > Math.abs(b.x - p.x), e = back ? a : b, d = back ? -s : s; let x = e.x + d * m; if (e.plat) x = clamp(x, e.plat.x + 2, e.plat.x + e.plat.w - 2); e.x = clamp(x, 16, this.len - 24);
      }
    }
    // 지금 회피하면 맞지 않는 때인가 → 화면에서 하얗게 빛난다
    isNow(e) {
      const U = C.cue; if (!e.boss) return e.st === 'wind' && e.t < U && !e.b.ranged && !e.b.scream && e.stagger <= 0; const m = e.atk; if (!m || e.stagger > 0) return false;
      if (e.st === 'wind' && (m === 'hook' || m === 'chop' || m === 'needle' || m === 'shove')) return e.t < U - 0.02; if (e.st === 'act' && m === 'transfer') { const d = (this.pl.x - e.x) * e.dir; return !e.tried && d > 0 && d < 190; }
      if (e.st === 'wind') return D.BOSS_MOVES[m].white ? e.t < U - 0.02 : m === 'swipe' ? e.t < U : m === 'slam' ? e.t < U - 0.12 : false;
      if (e.st !== 'act') return false; const d = (this.pl.x - e.x) * e.dir;
      return m === 'slam' || (m === 'leap' && e.t < U) || (m === 'charge' && !e.tried && d > 0 && d < 150);
    }
    stepCharm(e, dt) {
      e.charm -= dt; let b = null, bd = 600; for (const f of this.foes) if (this.canAim(f) && Math.abs(f.x - e.x) - ((f.tox || 0) >= 3 ? 250 : 0) < bd) { bd = Math.abs(f.x - e.x) - ((f.tox || 0) >= 3 ? 250 : 0); b = f; }
      const tx = b ? b.x : this.pl.x - this.pl.dir * 50; e.dir = sign(tx - e.x); if (Math.abs(tx - e.x) > 34) e.vx = e.dir * Math.max(120, e.spd * 1.5); else { e.vx = 0; if (b && e.atkCd <= 0) { e.atkCd = 0.7; this.hitFoe(b, (this.wdmg() * 1.1 + e.dmg) * (b.boss ? C.petBoss : 1), { kx: e.dir * 120, poise: 16, src: 'pet' }); this.emit('foeSwing', { x: e.x, y: e.y, d: e.dir }); } }
      if (e.charm <= 0) { e.charm = 0; if (e.elite || e.tag) { e.stagger = 1; e.aware = true; e.st = 'chase'; e.atkCd = 0.6; } else this.kill(e, {}); } // 강한 감염자는 죽지 않고 제정신으로 돌아온다
    }
    // 고유 스킬을 고른다. 처음 것은 싸움이 시작되고 4~7초 안에 반드시 나온다
    pickSig(e, adx) {
      if (e.atkCd > 0 && !(e.sig[0].n === 0 && e.sig[0].cd < -0.8)) return null;
      for (const s of e.sig.slice().sort((a, b) => a.cd - b.cd)) { const k = D.BOSS_MOVES[s.m]; if (s.cd > 0 || (k.max && adx > k.max) || (k.uses && s.n >= k.uses)) continue; return s; } return null;
    }
    startSig(e, s, lent) {
      let m = s.m, from = null; const k0 = D.BOSS_MOVES[m]; s.n++; s.cd = k0.cd * (e.phase === 2 ? 0.9 : 1);
      if (m === 'borrow') { const l = Object.keys(D.BOSS_MOVES).filter((q) => D.BOSS_MOVES[q].lend && q !== e.lastLent && !(q === 'hook' && Math.abs(this.pl.x - e.x) > 330)); m = e.lastLent = l[(this.R() * l.length) | 0]; from = Object.values(D.BOSSES).find((b) => b.sig[0] === m).name; }
      const k = D.BOSS_MOVES[m]; e.atk = e.lastM = m; e.st = 'wind'; e.t = e.tot = k.wind * (from ? k0.slow : 1); e.vx = 0; e.n = 0; e.ch = true; e.dir = sign(this.pl.x - e.x); e.say = { text: k.say, t: 2.1, name: k.name, from, show: s.n <= 2 || !!from }; this.log.sig = (this.log.sig || 0) + 1; this.emit('tele', { m, id: e.id, sig: 1 }); this.emit('sig', { m, x: e.x, y: e.y });
      if (m === 'markdown') { const o = [0, -1, 1]; if (this.R() < 0.5) o.reverse(); o.forEach((d, i) => this.haz.push({ k: 'tag', x: clamp(this.pl.x + d * k.gap, this.arena + 30, this.len - 30), n: i + 1, t: k.wind * 0.5 + k.fall + i * k.step, t0: k.wind * 0.5 + k.fall + i * k.step, r: k.r, dmg: this.bite(e) * k.dmg, by: e })); }
      if (m === 'train') { this.haz.push({ k: 'train', d: this.R() < 0.5 ? 1 : -1, t: k.wind, w: k.w, h: k.h, v: k.v, dmg: this.bite(e) * k.dmg, by: e, self: k.self }); if (this.rule.id === 'cart' && !this.rs.cart) { this.rs.cd = Math.max(this.rs.cd, 12); this.rs.d = 0; } }
      if (m === 'transfer') { const far = this.pl.x - this.arena > (this.len - this.arena) / 2; e.x = far ? this.arena + 30 : this.len - 34; e.dir = far ? 1 : -1; this.emit('vanish', { x: e.x, y: e.y }); }
      if (m === 'voices') { e.seq = Array.from({ length: k.n }, () => (this.R() < 0.5 ? 'lo' : 'hi')); if (e.seq.every((q) => q === e.seq[0])) e.seq[2] = e.seq[0] === 'lo' ? 'hi' : 'lo'; }
    }
    sigDone(e, rec) { const q = e.phase === 2 ? 1.08 : 1; e.st = 'rec'; e.t = rec / q; e.atkCd = e.t + (0.7 + this.R() * 0.5) * this.rest(e); e.atk = null; e.ch = false; }
    // 예고가 끝난 고유 스킬을 시작한다
    actSig(e) {
      const p = this.pl, m = e.atk, k = D.BOSS_MOVES[m] || {}, dx = p.x - e.x, adx = Math.abs(dx), dmg = this.bite(e) * (k.dmg || 0); e.st = 'act'; e.did = false; e.tried = false; this.emit('bossAct', { m, x: e.x, y: e.y, d: e.dir });
      if (m === 'till') { this.haz.push({ k: 'till', x: e.x + e.dir * 46, d: e.dir, v: k.v, w: k.w, h: k.h, dmg, by: e, foe: k.foe, hit: new Set() }); this.sigDone(e, k.rec); }
      else if (m === 'markdown') this.sigDone(e, k.rec + 0.5);
      else if (m === 'hook') { const hit = dx * e.dir > 0 && adx < k.len && p.y > -k.h && this.hurt(dmg, e.x, e.type); this.emit('hook', { x: e.x, y: e.y - 22, d: e.dir, len: hit ? adx : k.len }); if (hit && !this.over) { e.did = true; p.drag = { t: 0.2, x: clamp(e.x + e.dir * k.pull, this.arena + 14, this.len - 16) }; p.atkT = 0; p.pass = null; e.atk = 'slam'; e.st = 'wind'; e.t = e.tot = k.then; this.emit('tele', { m: 'slam', id: e.id, chain: 1 }); } else this.sigDone(e, k.rec); }
      else if (m === 'chop') { e.n++; this.emit('slam', { x: e.x + e.dir * 50, y: 0, r: 60, foe: 1 }); if (dx * e.dir > -24 && dx * e.dir < k.w && p.y > -70) e.hitN = this.hurt(dmg, e.x, e.type) || e.hitN; if (e.n < k.n) { e.st = 'wind'; e.t = e.tot = k.next; e.dir = sign(p.x - e.x); e.adv = k.step; this.emit('tele', { m, id: e.id, chain: 1 }); } else this.sigDone(e, k.rec); }
      else if (m === 'train') e.t = 1.1;
      else if (m === 'transfer') e.t = 3;
      else if (m === 'lights') { this.blind = k.dark; e.t = k.wait; this.emit('lightsOff'); }
      else if (m === 'needle') { e.t = 0.26; }
      else if (m === 'drip') { for (const s of [-1, 1]) this.props.push({ id: 100 + this.props.length, k: 'iv', x: clamp(e.x + s * k.gap, this.arena + 40, this.len - 40), y: 0, w: 30, h: 84, hp: 2, used: 0, t: k.dur, by: e }); this.sigDone(e, k.rec); }
      else if (m === 'wall') { e.t = k.dur; }
      else if (m === 'shove') { e.vx = e.dir * 260; if (dx * e.dir > -20 && adx < D.BOSS_MOVES.wall.len && Math.abs(p.y - e.y) < 90) e.did = this.hurt(this.bite(e) * D.BOSS_MOVES.wall.dmg, e.x, e.type); this.sigDone(e, D.BOSS_MOVES.wall.rec); }
      else if (m === 'gas') { const s = p.x - this.arena > (this.len - this.arena) / 2 ? -1 : 1; for (const x of [p.x, p.x + s * k.gap]) this.haz.push({ k: 'can', x: clamp(x, this.arena + 30, this.len - 30), x0: e.x, t: 0.45, t0: 0.45, r: k.r, dur: k.dur, dmg, by: e }); this.sigDone(e, k.rec); }
      else if (m === 'voices') { e.t = 0; e.n = 0; }
    }
    // 고유 스킬이 이어지는 동안
    doSig(e, dt) {
      const p = this.pl, m = e.atk, k = D.BOSS_MOVES[m], dx = p.x - e.x, adx = Math.abs(dx); e.t -= dt; e.vx *= 0.85;
      if (m === 'train') { if (e.t <= 0) this.sigDone(e, k.rec); }
      else if (m === 'transfer') { e.vx = e.dir * k.v; if (!e.tried && adx < 46 && Math.abs(p.y - e.y) < 78) { e.tried = true; e.hitN = this.hurt(this.bite(e) * k.dmg, e.x, e.type) || e.hitN; } if ((e.dir > 0 && e.x >= this.len - 30) || (e.dir < 0 && e.x <= this.arena + 26) || e.t <= 0) { e.vx = 0; e.n++; if (e.n < k.n) { e.dir = -e.dir; e.st = 'wind'; e.t = e.tot = k.next; this.emit('tele', { m, id: e.id, chain: 1 }); } else { this.sigDone(e, k.rec); e.stagger = k.stuck; this.emit('crash', { x: e.x, y: e.y }); } } }
      else if (m === 'lights') { if (e.t <= 0) { e.atk = 'needle'; e.st = 'wind'; e.t = e.tot = k.sting; e.dir = sign(dx); this.emit('tele', { m: 'needle', id: e.id, chain: 1 }); } else { e.dir = sign(dx); if (adx > 130) e.vx = e.dir * 150; } }
      else if (m === 'needle') { const L = D.BOSS_MOVES.lights; e.vx = e.dir * 560; if (!e.tried && dx * e.dir > -20 && adx < 58 && Math.abs(p.y - e.y) < 78) { e.tried = true; if (this.hurt(this.bite(e) * L.dmg, e.x, e.type)) { e.did = true; p.sick = L.sick; this.emit('sick', { x: p.x, y: p.y }); } } if (e.t <= 0) this.sigDone(e, L.rec); }
      else if (m === 'wall') { e.vx = e.dir * k.v; if (e.t <= 0) { e.atk = 'shove'; e.st = 'wind'; e.t = e.tot = k.shove; this.emit('tele', { m: 'shove', id: e.id, chain: 1 }); } }
      else if (m === 'voices') { if (e.t <= 0) { if (e.n < k.n) { const lo = e.seq[e.n] === 'lo'; this.haz.push({ k: 'ring', x: e.x, r: 24, wait: k.swell, v: k.v, lo, dmg: this.bite(e) * k.dmg, by: e }); this.emit('voice', { x: e.x, y: e.y - e.h, lo }); e.n++; e.t = e.n < k.n ? k.step : 1; } else this.sigDone(e, k.rec); } }
      else this.sigDone(e, 0.6);
    }
    // 바닥 위의 위험물: 계산대, 가격표, 열차, 최루탄 통, 소리 고리
    stepHaz(dt, sdt) {
      const p = this.pl, A = this.arena; if (this.blind > 0 && (this.blind -= dt) <= 0) { this.blind = 0; this.emit('lightsOn'); }
      if (p.drag) { const g = p.drag; g.t -= dt; p.x += (g.x - p.x) * Math.min(1, dt * 14); p.vx = 0; if (g.t <= 0) p.drag = null; }
      this.hazNow = true; for (const h of this.haz) {
        h.age = (h.age || 0) + dt; if (this.haz2(h, dt, sdt)) continue;
        if (h.k === 'till') { h.x += h.d * h.v * sdt; if (!h.pl && Math.abs(p.x - h.x) < h.w / 2 + 9 && p.y > -h.h) { if (this.hurt(h.dmg, h.x - h.d * 30, h.by.type)) { h.pl = 1; h.by.did = true; } else if (p.dodgeT > 0.04) h.pl = 1; } for (const e of this.foes) if (!e.dead && !e.boss && !h.hit.has(e.id) && e.y > -h.h && Math.abs(e.x - h.x) < h.w / 2 + 12) { h.hit.add(e.id); this.rawHit(e, e.max * h.foe); if (!e.dead) { e.stagger = 0.9; e.vx = h.d * 260; e.vy = -200; e.ground = false; } } if (h.x < A + 40 || h.x > this.len - 44) { h.end = 1; this.dropMat(h.x - h.d * 40, -40, 'food', 1); this.emit('tillBreak', { x: h.x, y: -20 }); } }
        else if (h.k === 'tag') { h.t -= sdt; if (h.t <= 0) { h.end = 1; this.emit(h.tk === 'geyser' ? 'geyser' : 'boxFall', { x: h.x, y: 0, r: h.r, k: h.tk }); if (Math.abs(p.x - h.x) < h.r + 6) this.hurt(h.dmg, h.x, h.by.type); } }
        else if (h.k === 'can') { h.t -= sdt; if (h.t <= 0) { h.end = 1; this.clouds.push({ x: h.x, y: 0, r: h.r, t: h.dur, t0: h.dur, dmg: h.dmg, own: 0, gas: 1, color: '#e8e2d0', tick: 0.25, src: h.by.type }); this.emit('gasPop', { x: h.x, y: -10 }); } }
        else if (h.k === 'train') { if (h.x === undefined) { h.t -= sdt; if (h.t <= 0) { h.x = h.d > 0 ? A - h.w - 420 : this.len + 420; this.emit('cartGo', { d: h.d }); } continue; } h.x += h.d * h.v * sdt; const a = h.x, b = h.x + h.w; if (!h.pl && p.y > -h.h && p.x + 8 > a && p.x - 8 < b) { const roll = p.dodgeT > 0.04; if (this.hurt(h.dmg, h.d > 0 ? a : b, h.by.type)) { h.pl = 1; p.vy = -280; p.ground = false; } else if (roll) h.pl = 1; } const e = h.by; if (!h.me && !e.dead && e.y > -h.h && e.x > a && e.x < b) { h.me = 1; this.rawHit(e, e.max * 0.015); if (!e.dead) { e.stagger = Math.max(e.stagger, h.self); e.atk = null; e.ch = false; e.st = 'chase'; e.atkCd = h.self + 0.6; this.emit('break', { x: e.x, y: e.y - e.h }); } } for (const f of this.foes) if (!f.dead && !f.boss && f.x > a && f.x < b && f.y > -h.h && !(f.trainN === h)) { f.trainN = h; this.rawHit(f, f.max * 0.5); f.stagger = 1; } if (a > this.len + 500 || b < A - 500) h.end = 1; }
        else if (h.k === 'ring') { h.x = h.wait > 0 ? h.by.x : h.x; if (h.wait > 0) { h.wait -= sdt; continue; } h.r += h.v * sdt; const d = Math.abs(Math.abs(p.x - h.x) - h.r); if (!h.pl && d < 13 && (h.lo ? p.y > -26 : p.y < -14 && p.y > -140)) { if (this.hurt(h.dmg, h.x, h.by.type)) h.pl = 1; else if (p.dodgeT > 0.04) h.pl = 1; } if (h.r > 900) h.end = 1; }
      }
      this.hazNow = false; this.haz = this.haz.filter((h) => !h.end);
      for (const q of this.props) if (q.k === 'iv' && !q.used) { const b = q.by, k = D.BOSS_MOVES.drip; q.t -= dt; if (q.wob > 0) q.wob -= dt; if (b.dead || q.t <= 0) { q.used = 1; q.gone = 1; continue; } if ((b.healed || 0) < b.max * k.cap && b.hp < b.max) { const n = Math.min(b.max * k.heal * dt, b.max - b.hp); b.hp += n; b.healed = (b.healed || 0) + n; } }
      if (this.props.some((q) => q.gone)) this.props = this.props.filter((q) => !q.gone);
    }
    // 공격과 공격 사이의 짬. 예고와 빈틈의 길이는 건드리지 않는다. 깊은 밤에는 모두 같다
    rest(e) { return (!this.deep && e.b.rest) || 1; }
    stepBoss(e, dt) {
      const p = this.pl, R = this.R; if (!e.aware) { e.vx = 0; return; } if (e.fresh === undefined) this.bossInit(e);
      const dx = p.x - e.x, adx = Math.abs(dx); if (e.say && (e.say.t -= dt) <= 0) e.say = null; if (e.phase === 1 && e.hp < e.max * 0.5 && !(e.sig && e.b.sig.includes(e.atk)) && e.atk !== 'needle' && e.atk !== 'shove') { e.phase = 2; e.atk = null; e.ch = false; e.st = 'rage'; e.t = 1.1; this.emit('rage', { x: e.x, y: e.y - e.h }); }
      const q = e.phase === 2 ? 1.22 : 1, BM = D.BOSS_MOVES;
      if (e.st === 'rage') { e.t -= dt; e.vx = 0; if (e.t <= 0) e.st = 'chase'; return; }
      if (e.st === 'chase') {
        const mv = this.roam(e, dx, dt); if (mv === 2) return; if (!mv) e.dir = sign(dx); if (mv) ; else if (adx > 52) e.vx += clamp(e.dir * e.spd * q * (e.slow > 0 && e.poise > 0 && this.cp.jobs[1] === 'jailer' ? 0.4 : 1) - e.vx, -700 * dt, 700 * dt); else e.vx *= 0.8;
        const sg = this.gate && this.pickSig(e, adx); if (sg) { this.startSig(e, sg); return; }
        if (e.atkCd <= 0 && !e.busy) {
          const ok = e.b.moves.filter((m) => m !== e.lastM && adx > (BM[m].min || 0) && adx < (BM[m].max || 1e9) && (m !== 'summon' || this.foes.filter((f) => !f.dead && f.x > this.arena).length < 3));
          const m = ok[(R() * ok.length) | 0]; if (m) { e.ch = false; e.atk = e.lastM = m; e.st = 'wind'; e.t = e.tot = (BM[m].wind * ((e.b.tune && e.b.tune[m]) || 1)) / (e.phase === 2 ? 1.12 : 1); e.vx = 0; this.log.plain = (this.log.plain || 0) + 1; this.emit('tele', { m, id: e.id }); if (BM[m].own) this.ownWind(e, m); }
        }
      } else if (e.st === 'wind') {
        e.t -= dt; e.vx *= 0.8; if (e.adv) { const m = Math.min(e.adv, 260 * dt); e.adv -= m; if (adx > 40) e.x += e.dir * m; } if (e.t <= 0) {
          if (e.atk === 'needle' || e.atk === 'shove' || BM[e.atk].cd) { this.actSig(e); return; }
          e.st = 'act'; e.did = false; e.tried = false; const m = e.atk; this.emit('bossAct', { m, x: e.x, y: e.y, d: e.dir });
          if (BM[m].own) { this.ownAct(e, m, dx); return; }
          if (m === 'swipe') { e.t = 0.18; e.vx = e.dir * 150; }
          else if (m === 'charge') { e.t = 0.75; }
          else if (m === 'leap') { e.t = 0.72; e.vy = -620; e.vx = clamp(dx / 0.7, -460, 460); e.ground = false; if (p.y > -60) e.drop = 0.75; } // 바닥의 나를 노리면 발판에 일찍 걸리지 않는다: 떨어지는 때가 늘 같다
          else if (m === 'slam') { e.t = 0.12; }
          else if (m === 'volley') { e.t = 0.1; const n = e.phase === 2 ? 5 : 3; for (let i = 0; i < n; i++) { const T = 0.55 + i * 0.14; this.shots.push({ x: e.x + e.dir * 20, y: e.y - e.h * 0.7, vx: (dx * (0.75 + i * 0.16)) / T, vy: (p.y - 20 - (e.y - e.h * 0.7) - 0.5 * 800 * T * T) / T, g: 800, life: 2.5, dmg: this.bite(e) * 0.6, own: 0, kind: e.b.look === 'nurse' ? 'acid' : 'junk', r: 10, src: e.type }); } }
          else if (m === 'summon') { e.t = 0.1; const n = e.phase === 2 ? 2 : 1; for (let i = 0; i < n; i++) this.spawn(wpick(R, this.z.foes), clamp(e.x + (i ? 1 : -1) * 170, this.arena + 40, this.len - 40), 0, { aware: true }); }
        }
      } else if (e.st === 'act') {
        if (e.atk === 'needle' || e.atk === 'shove' || BM[e.atk].cd) { this.doSig(e, dt); return; }
        e.t -= dt; const m = e.atk; if (BM[m].own) { this.ownStep(e, m, dt); return; }
        if (m === 'swipe' && !e.did && dx * e.dir > -20 && adx < 96 && Math.abs(p.y - e.y) < 90) { e.did = this.hurt(this.bite(e), e.x, e.type) || e.did; }
        if (m === 'charge') { e.vx = e.dir * 440 * q; if (!e.tried && adx < 44 && Math.abs(p.y - e.y) < 78) { e.tried = true; e.did = this.hurt(this.bite(e) * 1.15, e.x, e.type); } if ((e.x <= this.arena + 24 || e.x >= this.len - 28) && e.t < 0.6) { e.stagger = 1.0; e.t = 0; this.emit('crash', { x: e.x, y: e.y }); } }
        if (e.t <= 0 || (m === 'leap' && e.t < 0.5 && e.ground)) {
          if (m === 'slam' || m === 'leap') { this.emit('slam', { x: e.x, y: e.y, r: 110, foe: 1 }); const near = Math.abs(p.x - e.x) < 105 && p.y > e.y - 50, past = p.dodgeCd > 0; if (near) e.did = this.hurt(this.bite(e) * 1.2, e.x, e.type); if (m === 'slam' || e.phase === 2) for (const d of [-1, 1]) this.shots.push({ x: e.x + d * 40, y: -10, vx: d * 300, vy: 0, life: 1.1, dmg: this.bite(e) * 0.7, own: 0, kind: 'wave', r: 20, src: e.type, by: e, past }); } // 내려찍기를 제때 피했으면 뒤따르는 물결에도 맞지 않는다
          // 체력 절반 뒤에는 한 번 더 잇는다. 예고는 꼭 주고, 이어진 공격 뒤에는 반드시 쉰다
          if (e.phase === 2 && !e.ch && m !== 'summon' && !e.b.noChain && e.t > -1 && R() < C.chain) { const n = adx < 100 ? 'swipe' : adx < 220 ? 'slam' : 'leap'; e.ch = true; e.dir = sign(dx); e.vx = 0; e.atk = e.lastM = n; e.st = 'wind'; e.t = e.tot = C.chainWind[n]; this.emit('tele', { m: n, id: e.id, chain: 1 }); return; }
          e.ch = false;
          e.st = 'rec'; e.t = (m === 'charge' ? 0.8 : m === 'slam' ? 0.85 : 0.5) / q; e.atkCd = ((0.95 + R() * 0.7) * this.rest(e)) / q + e.t; e.atk = null;
        }
      } else if (e.st === 'rec') { e.t -= dt; e.vx *= 0.88; if (e.t <= 0) e.st = 'chase'; }
    }
    // ───── 투사체·장판·드롭
    stepStuff(dt, sdt) {
      const p = this.pl, R = this.R;
      for (const s of this.shots) {
        const d = s.own ? dt : sdt; s.life -= d; if (s.g) s.vy += s.g * d; s.x += s.vx * d; s.y += s.vy * d;
        if (s.own) {
          if (s.kind === 'molotov') { let hit = s.y >= 0, gy = null; for (const e of this.foes) if (!e.dead && !e.charm && Math.abs(e.x - s.x) < e.w / 2 + 8 && s.y > e.y - e.h && s.y < e.y) { hit = true; gy = this.floorAt(e.x, e.y); } for (const q of this.plats) if (s.vy > 0 && !(q.y < s.ty - 10) && s.x > q.x && s.x < q.x + q.w && Math.abs(s.y - q.y) < 10) hit = true; if (hit) { s.life = 0; this.blast(s.x, s.y, 80, s.dmg * 1.1 + 14, { src: 'echo' }); this.clouds.push({ x: s.x, y: gy === null ? this.floorAt(s.x, s.y) : gy, r: 80, t: 4.5, dmg: s.dmg * 0.5 + 6, own: 1, fire: true, color: '#ff8a3a', tick: 0 }); this.emit('boom', { x: s.x, y: s.y, r: 80, fire: 1 }); this.noise(s.x, 260); } continue; }
          if (s.kind === 'nade') { const hit = s.y >= -4 || this.plats.some((q) => s.vy > 0 && !(q.y < s.ty - 10) && s.x > q.x && s.x < q.x + q.w && Math.abs(s.y - q.y) < 12) || this.foes.some((f) => !f.dead && !f.charm && Math.abs(f.x - s.x) < f.w / 2 + 8 && s.y > f.y - f.h && s.y < f.y + 6); if (hit) { s.life = 0; this.blast(s.x, s.y, s.boom, s.dmg, { src: 'shot' }); this.emit('boom', { x: s.x, y: s.y, r: s.boom }); this.noise(s.x, 500); } continue; }
          if (s.kind === 'flask') { if (s.y >= 0 || this.plats.some((q) => s.vy > 0 && !(q.y < s.ty - 10) && s.x > q.x && s.x < q.x + q.w && Math.abs(s.y - q.y) < 10) || this.foes.some((e) => !e.dead && Math.abs(e.x - s.x) < e.w / 2 + 8 && s.y > e.y - e.h && s.y < e.y)) { s.life = 0; this.clouds.push({ x: s.x, y: this.floorAt(s.x, s.y), r: s.cr, t: s.dur, dmg: s.dmg, own: 1, color: s.color, tick: 0 }); this.emit('splash', { x: s.x, y: s.y, color: s.color }); } continue; }
          if (s.kind !== 'wave') this.hitProps((q) => Math.abs(q.x - s.x) < q.w / 2 && s.y > -q.h && s.y < 0 && !s.pr && (s.pr = 1), sign(s.vx));
          for (const e of this.foes) if (!e.dead && !e.charm && !(s.hit && s.hit.has(e.id)) && Math.abs(e.x - s.x) < e.w / 2 + s.r + 4 && s.y > e.y - e.h - 6 && s.y < e.y + 8) { if (s.hit) s.hit.add(e.id); if (this.uq.onemore && s.cost && s.cost.on && this.isOpen(e)) { s.cost.on = false; this.p.mats.ammo++; } this.hitFoe(e, s.dmg, { kx: sign(s.vx) * 90 * (s.kb || 1), poise: s.poise || 9, src: s.src || (s.kind === 'wave' ? 'echo' : 'shot'), crit: s.crit, gx: s.gx }); if (!s.src && s.kind !== 'wave') this.ricochet(e, s); if (!(s.pierce-- > 0)) { s.life = 0; break; } }
        } else {
          if (!s.past && Math.abs(p.x - s.x) < 14 + s.r && s.y > p.y - PH && s.y < p.y + (s.kind === 'wave' ? 6 : 10)) { if (this.hurt(s.dmg, s.x - s.vx, s.src)) { s.life = 0; if (s.by) s.by.did = true; } }
          if (s.kind !== 'wave' && s.y >= 0) { s.life = 0; if (s.kind === 'acid') { this.clouds.push({ x: s.x, y: 0, r: 34, t: 2.4, dmg: s.dmg * 0.45, own: 0, color: '#b9e04a', tick: 0.4, src: s.src }); this.emit('splash', { x: s.x, y: 0, color: '#b9e04a' }); } }
        }
      }
      this.shots = this.shots.filter((s) => s.life > 0);
      for (const c of this.clouds) {
        c.t -= dt; c.tick -= dt; if (c.tick > 0) continue; c.tick = 0.5;
        if (c.own) { for (const e of this.foes) if (!e.dead && !e.charm && Math.abs(e.x - c.x) < c.r + e.w / 2 && e.y > c.y - 70 && e.y - e.h < c.y + 10) { this.hitFoe(e, c.dmg * (e.boss && c.bossK ? c.bossK : 1), { src: 'dot' }); e.slow = 0.6; if (c.fire && !c.soft) this.ignite(e, c.dmg); } }
        else if (!this.pk.gasmask && Math.abs(p.x - c.x) < c.r + 8 && p.y > c.y - 16) this.hurt(c.dmg, c.x, c.src);
      }
      this.clouds = this.clouds.filter((c) => c.t > 0); for (const e of this.foes) if (e.slow > 0) e.slow -= dt;
      if (this.pulls) { const q = this.pulls; q.t -= dt; for (const e of q.l) if (!e.dead && !e.boss) { const tx = q.x + sign(e.x - q.x) * 45; e.x += (tx - e.x) * Math.min(1, dt * 16); if (q.t <= 0) e.x = tx; } if (q.t <= 0) this.pulls = null; }
      for (const b of this.bombs) { if (b.stick && !b.stick.dead) { b.x = b.stick.x; b.y = b.stick.y - 30; } b.t -= dt; if (b.t <= 0) { b.done = true; this.blast(b.x, b.y, b.r, b.dmg, Object.assign({ src: b.own ? 'skill' : 'echo' }, b.o)); if (b.hurt && !(b.gas && this.pk.gasmask) && Math.hypot(p.x - b.x, p.y - 30 - b.y) < b.r) this.hurt(b.hurt, b.x, 'burst'); if (b.fire) this.clouds.push({ x: b.x, y: this.floorAt(b.x, b.y), r: 70, t: 2.5, dmg: b.dmg * 0.15, own: 1, fire: true, color: '#ff8a3a', tick: 0 }); this.emit('boom', { x: b.x, y: b.y, r: b.r, gas: b.gas, fire: b.fire, style: b.style }); } }
      this.bombs = this.bombs.filter((b) => !b.done);
      for (const t of this.traps) { t.t -= dt; if (t.arm > 0) { t.arm -= dt; continue; } for (const e of this.foes) if (this.canAim(e) && Math.abs(e.x - t.x) < 24 && Math.abs(e.y - t.y) < 20) { t.t = 0; e.root = 2.2; this.hitFoe(e, t.dmg, { poise: 60, src: 'skill', stun: 1.6 }); this.emit('snap', { x: t.x, y: t.y }); break; } }
      this.traps = this.traps.filter((t) => t.t > 0);
      for (const t of this.turrets) { t.t -= dt; t.cd -= dt; if (t.cd <= 0) { let b = null, bd = 380; for (const e of this.foes) if (this.canAim(e) && e.st !== 'lurk' && Math.abs(e.x - t.x) < bd && Math.abs(e.y - t.y) < 200) { bd = Math.abs(e.x - t.x); b = e; } if (b) { t.cd = 0.3; t.dir = sign(b.x - t.x); const a = Math.atan2(b.y - b.h * 0.6 - (t.y - 30), b.x - t.x); this.shots.push({ x: t.x + t.dir * 16, y: t.y - 30, vx: Math.cos(a) * 900, vy: Math.sin(a) * 900, life: 0.5, dmg: t.dmg, own: 1, src: 'skill', kind: 'bullet', hit: new Set(), pierce: 0, r: 5 }); this.emit('tshot', { x: t.x + t.dir * 16, y: t.y - 30, d: t.dir }); } else t.cd = 0.15; } }
      this.turrets = this.turrets.filter((t) => t.t > 0);
      for (const d of this.drops) {
        d.t += dt; const py = d.y; d.vy = (d.vy || 0) + 1200 * dt; const dist = Math.hypot(p.x - d.x, p.y - 30 - d.y);
        if (d.t > (d.free ? 0.9 : 0.5) && dist < (d.free ? 700 : 120)) { d.x += (p.x - d.x) * Math.min(1, 9 * dt); d.y += (p.y - 30 - d.y) * Math.min(1, 9 * dt); d.vy = 0; if (dist < 30) this.take(d); }
        else { d.x += d.vx * dt; d.y += d.vy * dt; this.land(d, 10, py); if (d.ground) d.vx *= 0.8; }
      }
      this.drops = this.drops.filter((d) => !d.got);
    }
    // 주운 장비를 그 자리에서 낀다. 체력은 비율을 지킨다(갈아입어 회복하지 못하게). 낀 것은 바로 내 물건이라 쓰러져도 잃지 않는다
    wear(g) {
      if (!g || !this.canWear(g)) return false; const p = this.p, pl = this.pl, q = pl.hp / this.st.hp; if (!this.worn.includes(g.id) && !this.kit.includes(g.id)) this.worn.push(g.id); if (!p.gear.includes(g)) p.gear.push(g); p.eq[g.slot] = g.id; if (this.offer && this.offer.g.slot === g.slot) this.offer = null;
      this.st = this.calc(); this.wep = E.gearOf(this.cp, 'melee'); this.gun = E.gearOf(this.cp, 'gun'); pl.hp = clamp(q * this.st.hp, 1, this.st.hp); pl.stam = Math.min(pl.stam, this.st.stam); if (g.slot === 'melee') { pl.atkT = 0; pl.combo = 0; pl.comboT = 0; } this.emit('worn', { g }); return true;
    }
    // 이번 판에 주운 것과 차고 나온 것 사이에서만 갈아입는다
    canWear(g) { return this.p.eq[g.slot] !== g.id && (this.gearGot.includes(g) || (this.p.gear.includes(g) && (this.kit.includes(g.id) || this.worn.includes(g.id)))); }
    carried() { const a = this.p.gear.filter((g) => this.kit.includes(g.id)); for (const g of this.gearGot) if (!a.includes(g)) a.push(g); return a; }
    toss(id, n) { n = Math.min(n, this.bag[id] || 0); if (n <= 0) return 0; this.bag[id] -= n; this.bagN -= n; this.orderStock(); return n; }
    propose(g) { const c = E.gearOf(this.p, g.slot); if (!c) { this.wear(g); return; } if (E.better(this.p, g) && !(this.offer && this.offer.g.slot === g.slot && E.gain(this.p, this.offer.g) >= E.gain(this.p, g))) this.offer = { g, t: 5 }; }
    take(d) { if (d.kind === 'gear') { d.got = true; if (E.dexGear(this.p, d.g)) this.emit('dex', { c: d.g.u ? 'uniq' : d.g.slot === 'melee' || d.g.slot === 'gun' ? 'arm' : 'wear', k: d.g.u || d.g.base }); this.gearGot.push(d.g); if (d.g.rar >= 3) this.stop = Math.max(this.stop, 0.25); this.emit('gear', { g: d.g, x: d.x, y: d.y }); this.propose(d.g); } else { const n = this.addMat(d.id, d.n, d.free); if (n) { this.tellSwap([d.id]); d.got = true; this.emit('mat', { id: d.id, n, x: d.x, y: d.y }); } else if (d.t > 1.2) { d.t = -2; this.emit('full'); } } }
    // ───── 스킬
    cdMax(i) { const k = E.skill(this.cp, i); return k ? k.cd * (1 - this.st.cdr) : 1; }
    fork(f, i, W, id) {
      const p = this.pl; const V = E.forkVal(id, f); p.fk = { f, t: V.t || 0, t0: V.t || 1, v: V.v / 100, W, i, n: V.n || (f === 'refund' ? 2 : 0), m: V.m, cd: 0 }; this.emit('fork', { f, x: p.x, y: p.y });
      if (f === 'echo') { const b = this.foes.filter((e) => this.canAim(e) && Math.abs(e.x - p.x) < 340 && Math.abs(e.y - p.y) < 160).sort((a, c) => (c.boss - a.boss) || Math.abs(a.x - p.x) - Math.abs(c.x - p.x))[0]; this.bombs.push({ x: b ? b.x : p.x + p.dir * 70, y: b ? b.y - 20 : p.y - 20, stick: b || null, t: 0.75, t0: 0.75, r: 115, dmg: W * p.fk.v, own: 1, style: 'echo' }); p.fk = null; }
      else if (f === 'haste') p.buffs.push({ t: V.t, st: { spd: 0.2, aspd: V.v / 100 }, id: 'fork' }); else if (f === 'chain') p.fk.t = p.fk.t0 = 12;
    }
    // 재사용 줄이기 갈림길: 처치하거나 우두머리를 때렸을 때, 0.6초에 한 번
    refund(e) { const k = this.pl.fk; if (!k || k.f !== 'refund' || !(k.t > 0) || !(k.n > 0) || k.cd > 0) return; k.n--; k.cd = 0.6; this.pl.cds[k.i] = Math.max(0, this.pl.cds[k.i] - this.cdMax(k.i) * k.v); this.emit('forkHit', { f: 'refund', x: this.pl.x, y: this.pl.y - 62 }); }
    // 갈림길 효과가 켜진 동안 내가 때렸을 때
    forkHit(e, o) {
      const k = this.pl.fk; if (!k || !(k.t > 0) || (o.src !== 'melee' && o.src !== 'shot')) return; const p = this.pl;
      if (k.f === 'drain' && !(k.cd > 0)) { k.cd = 0.12; const n = this.st.hp * 0.022, room = Math.max(0, this.cap() - p.hp), h = Math.min(n, room); if (h > 0) p.hp += h; const cap = this.st.hp * k.m; if (n > h && p.ward < cap) p.ward = Math.min(cap, p.ward + (n - h)); this.emit('forkHit', { f: 'drain', x: e.x, y: e.y - e.h * 0.5, x2: p.x, y2: p.y - 34 }); }
      else if (k.f === 'chain' && o.src === 'melee' && k.n > 0 && !e.dead) { if (--k.n <= 0) k.t = 0; this.emit('forkHit', { f: 'chain', x: e.x, y: e.y - e.h * 0.5 }); this.hitFoe(e, k.W * k.v, { src: 'dot' }); this.zap(e, k.W * k.v * 0.7, 2, 1); }
      else if (k.f === 'burn' && !e.dead) { this.ignite(e, k.W * 1.4); this.emit('forkHit', { f: 'burn', x: e.x, y: e.y - e.h * 0.4 }); }
      else if (k.f === 'refund' && e.boss) this.refund(e);
    }
    castSkill(i) {
      const id = E.skillsOf(this.cp)[i], p = this.pl; if (!id || p.cds[i] > 0 || p.use > 0 || p.dash || p.flurry || p.blink) return false; const k = E.skill(this.cp, i), tw = k.tw, W = (this.wdmg(1) / Math.pow(D.MELEE[this.wep.base].dmg / 15, 0.6)) * 1;
      if (this.uq.receipt) p.echo = 3; p.cds[i] = k.cd * (1 - this.st.cdr); this.castN = (this.castN || 0) + 1; if (D.JOBS[this.cp.jobs[1]] && i === 2) { this.stop = Math.max(this.stop, 0.08); this.emit('ult', { id, name: k.name }); } if (k.safe) p.inv = Math.max(p.inv, k.safe); p.cast = 0.28; p.castKind = k.kind; p.search = null; p.atkT = 0; p.pass = null; this.log.skills++; this.emit('skill', { id, kind: k.kind, x: p.x, y: p.y, d: p.dir, r: k.r, i });
      this.useSk(id, 1.2); this.lastSk = { id, keen: tw.includes('keen'), mark: tw.includes('mark') }; this.twist(tw, W, k); if (k.fork) this.fork(k.fork, i, W, id); this.doSkill(k, id, W);
      if (tw[0] === 'twin') this.later.push({ t: 0.42, f: () => { this.emit('skill', { id, kind: k.kind, x: p.x, y: p.y, d: p.dir, r: k.r, i, twin: 1 }); this.doSkill(k, id, W * 0.5); } });
      return true;
    }
    doSkill(k, id, W) {
      const p = this.pl, dmg = W * (k.mul || 1), n = k.n || 1;
      switch (k.kind) {
        default: this.skill2(k, id, dmg, n); break;
        case 'dash': p.dash = { left: k.dist, dmg, hit: new Set(), stun: k.stun }; if (k.guard) p.guard = k.guard; break;
        case 'heal': if (k.style) this.emit('halo', { x: p.x, y: p.y }); p.halo = k.style ? k.guard : 0; { const n0 = k.per ? this.foes.filter((e) => this.canAim(e) && Math.hypot(e.x - p.x, e.y - e.h / 2 - p.y + 30) < k.push * 0.5 + e.w / 2).length : 0; this.heal(this.st.hp * (k.pct + (k.per || 0) * Math.min(3, n0))); } this.blast(p.x, p.y - 30, k.push * 0.5, dmg, { src: 'skill', stun: 0.8 }); if (k.guard) p.guard = k.guard; this.emit('slam', { x: p.x, y: p.y, r: k.push * 0.5, soft: 1 }); break;
        case 'slam': this.blast(p.x + p.dir * 30, p.y - 20, k.r, dmg, { src: 'skill', stun: 0.7 }); this.emit('slam', { x: p.x + p.dir * 30, y: p.y, r: k.r }); this.noise(p.x, 240); break;
        case 'stealth': p.stealth = k.dur; for (const e of this.foes) if (!e.boss) { e.aware = e.aware && Math.abs(e.x - p.x) > 900; if (e.st === 'wind') e.st = 'chase'; } break;
        case 'trap': for (let j = 0; j < n; j++) this.traps.push({ x: p.x + p.dir * (40 + j * 65), y: p.y, t: 14, arm: 0.25, dmg }); break;
        case 'buff': p.buffs.push({ t: k.dur, st: k.st, regen: k.regen, id, k }); break;
        case 'cloud': if (id === 'flask') { const [vx, vy, ty] = this.lob(); this.shots.push({ x: p.x, y: p.y - 45, vx, vy, ty, g: 1100, life: 3, own: 1, kind: 'flask', dmg, cr: k.r, dur: k.dur, color: k.color, r: 8 }); } else this.clouds.push({ x: p.x + p.dir * 70, y: this.floorAt(p.x + p.dir * 70, p.y), r: k.r, t: k.dur, dmg, bossK: k.boss, own: 1, color: k.color, fire: k.fire, spread: k.spread, tick: 0 }); break;
        case 'bomb': { let b = null, bd = 260; for (const e of this.foes) if (this.canAim(e)) { const dx = (e.x - p.x) * p.dir; if (dx > -30 && dx < bd && Math.abs(e.y - p.y) < 120) { bd = dx; b = e; } } this.bombs.push({ x: b ? b.x : p.x + p.dir * 70, y: b ? b.y - 30 : p.y - 10, stick: b, t: k.delay, r: k.r, dmg, own: 1, fuse: 1 }); break; }
        case 'blink': p.blink = { n, t: 0, dmg }; break;
        case 'turret': this.turrets.push({ x: p.x + p.dir * 30, y: p.y, t: k.dur, cd: 0.3, dmg, dir: p.dir }); break;
        case 'barrage': { const near = this.foes.filter((e) => this.canAim(e) && e.st !== 'lurk' && Math.abs(e.x - p.x) < 420).sort((a, b) => Math.abs(a.x - p.x) - Math.abs(b.x - p.x))[0]; for (let j = 0; j < n; j++) { const aim = near && j % 2 === 0 && j / 2 < k.aim, y = aim ? near.y - 20 : this.floorAt(p.x + p.dir * (50 + j * 38), p.y) - 20; this.bombs.push({ x: aim ? near.x + (this.R() - 0.5) * 80 : p.x + p.dir * (50 + j * 38) + (this.R() - 0.5) * 30, y, t: 0.3 + j * 0.13, r: 75, dmg, own: 1, style: k.style }); } break; }
        case 'flurry': p.flurry = { n, t: 0, dmg, leech: k.leech }; p.inv = 0.7; break;
        case 'charm': { const c = this.foes.filter((e) => !e.dead && !e.boss && !e.charm && Math.abs(e.x - p.x) < 380).sort((a, b) => Math.abs(a.x - p.x) - Math.abs(b.x - p.x)).slice(0, n); for (const e of c) { e.charm = e.elite || e.tag ? k.durElite : k.dur; e.st = 'chase'; } if (!c.length) for (let j = 0; j < n; j++) { const e = this.spawn('walker', clamp(p.x - p.dir * (60 + j * 40), 20, this.len - 24), 0, { aware: true }); e.charm = k.dur; e.xp = 0; } else for (let j = c.length; j < n; j++) { const e = this.spawn('walker', p.x - p.dir * 60, 0, { aware: true }); e.charm = k.dur; e.xp = 0; } break; }
        case 'bulwark': p.bul = k.dur; p.bulStore = 0; p.bulK = 1 + (k.lv - 1) * D.SKLV.mul; break;
        case 'pull': { const l = []; for (const e of this.foes) if (this.canAim(e) && Math.abs(e.x - p.x) < k.r) { if (e.boss) { e.slow = 1.2; e.poise += 60; } else { e.stagger = 0.8; e.aware = true; if (e.st === 'idle' || e.st === 'lurk') e.st = 'chase'; } l.push(e); } this.pulls = { t: 0.18, l, x: p.x }; this.emit('chain', { x: p.x, y: p.y - 30, l: l.map((e) => e.id) }); this.bombs.push({ x: p.x, y: p.y - 20, t: 0.28, r: 120, dmg, own: 1, style: k.style }); break; }
        case 'line': { const big = this.foes.filter((e) => this.canAim(e) && (e.boss || e.elite) && (e.x - p.x) * p.dir > -30 && (e.x - p.x) * p.dir < 420)[0]; for (let j = 0; j < n; j++) this.bombs.push({ x: p.x + p.dir * (70 + j * 72), y: p.y - 15, t: 0.15 + j * 0.12, r: 88, dmg, own: 1, style: k.style, stick: big && j >= n / 2 ? big : null }); break; }
      }
      return true;
    }
    finish(how) {
      if (this.over) return; const p = this.p; if (how === 'dead' && this.first) how = 'escape'; // 생애 첫 탐사에서는 쓰러져도 잃지 않는다
      const res = Object.assign(E.settle(p, this.sack(), how), { log: this.log, t: this.t, lv: p.lv, streak: this.bestStreak, boss: !!(this.boss && this.boss.dead), firstBoss: !!this.firstBoss });
      const o = this.order; if (o) { const ok = how === 'extract' && o.done; res.order = { id: o.id, star: this.orderStar(), up: o.up, ok, n: Math.floor(o.n), need: o.need, broken: o.broken, got: ok ? this.payOrder() : null }; res.lv = p.lv; }
      if (this.deep) { const n = this.deep, win = how === 'extract' && !!(this.boss && this.boss.dead), P = p.deep, first = win && n > P.best; res.deep = { n, win, first, say: first ? D.DEEP_SAY[n] || '' : '', got: null }; if (win) { const T = D.DEEP, leg = first && T.legend.includes(n), slot = E.rollSlot(this.R), rar = leg ? 4 : Math.max(1, E.rollRarity(this.R, this.st.luck, T.tier + T.tierUp * n)), g = E.makeGear(p, this.R, slot, null, rar, this.elv + this.R() * 1.5); p.gear.push(g); E.dexGear(p, g); res.deep.got = g; P.best = Math.max(P.best, n); P.cur = Math.min(P.best + 1, n + 1); } }
      this.over = res; this.emit('over', res);
    }
    // 지금 들고 있는 것(저장용으로도 쓴다)
    // 안전한 때: 문이 잠기지 않았고, 우두머리와 맞서지 않으며, 깨어 있는 적이 없다.
    isSafe() { return !this.over && !this.room.hot && !this.gate && !(this.room.amb && this.room.amb.on) && this.pl.hp > 0 && !this.foes.some((e) => e.aware && !e.dead && !(e.charm > 0)); }
    sack() { return { safe: this.isSafe(), zone: this.zi, t: this.t, first: this.first, bag: Object.assign({}, this.bag), free: Object.assign({}, this.free), gear: this.gearGot.slice(), worn: this.worn.slice(), order: this.order ? { id: this.order.id, up: this.order.up, fee: this.order.up ? D.ORDER_FEE[this.zi] : 0 } : null }; }
  }
  E.Run = Run;
  if (typeof module !== 'undefined' && module.exports) { module.exports = E; require('./plus.js'); require('./camp.js'); require('./north.js'); } else root.GE = E;
})(typeof window !== 'undefined' ? window : globalThis);
