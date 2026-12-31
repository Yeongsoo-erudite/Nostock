// 재고 없음 — 탐사 중 규칙 덧붙임: 숙련 효과, 스킬 변형, 새 스킬, 부전공, 우두머리마다 다른 움직임
(function (root) {
  const node = typeof module !== 'undefined' && module.exports, D = node ? require('./data.js') : root.GD, E = node ? require('./engine.js') : root.GE, P0 = E.Run.prototype;
  const clamp = (v, a, b) => (v < a ? a : v > b ? b : v), sign = (v) => (v < 0 ? -1 : 1);
  Object.assign(P0, {
    clear2() { this.later = []; this.beams = []; this.wisps = []; this.sancts = []; this.orbit = null; this.guard = null; this.decoy = null; this.grab = null; const p = this.pl; if (p) { p.salvo = p.hell = p.snipe = null; p.daze = 0; } },
    dex(c, k, n) { if (E.dexAdd(this.p, c, k, n)) { this.stars = {}; this.emit('dex', { c, k }); } },
    star(c, k) { const q = c + k; return this.stars[q] === undefined ? (this.stars[q] = E.dexStar(this.p, c, k)) : this.stars[q]; },
    shield(v) { const p = this.pl, n = this.st.hp * v; if (p.ward < n) { p.ward = n; this.emit('ward', { x: p.x, y: p.y }); } },
    train(c, n) { const l = E.addMs(this.cp, c, n); if (l) { this.st = this.calc(); this.emit('mastery', { c, l, perk: D.CLASS[c].perks.find((q) => q.lv === l) || null }); } },
    useSk(id, n) { const l = E.addSk(this.cp, id, n); if (l) { this.stars = {}; this.emit('sklv', { id, l, tier: D.SKLV.tiers.indexOf(l) }); } },
    aims(r, all) { const p = this.pl; return this.foes.filter((e) => this.canAim(e) && (all || e.st !== 'lurk') && Math.abs(e.x - p.x) < r && Math.abs(e.y - p.y) < 190).sort((a, b) => Math.abs(a.x - p.x) - Math.abs(b.x - p.x)); },

    // ───── 때릴 때
    hitMul(e, o) {
      const p = this.pl, T = this.T; let m = 1 + 0.03 * this.star(e.boss ? 'boss' : 'foe', e.type); const dot = o.src === 'dot';
      if (dot && T.elk) m *= 2; if (e.mark > this.t) m *= 1.22; if (e.hex > this.t) m *= 1 + (this.tw.give || 0); if (T.sw3 && e.bleed > 0) m *= 1.14;
      if (o.src === 'skill' && this.lastSk) { if (this.lastSk.keen) o.crit2 = 1; if (this.lastSk.mark) e.mark = this.t + 5; }
      if (!dot) { if (this.minor === 'shadow' && !e.shaded) { e.shaded = 1; o.crit2 = 1; } if (p.sure > 0 && (o.src === 'melee' || o.src === 'shot') && !this.sureHold) { o.crit2 = 1; this.sureHold = 1; p.sure--; } if (e.stagger > 0 && o.src === 'melee' && this.cls === 'blunt' && this.ml.blunt >= 10) m *= 1.25; }
      const cap = e.boss && e.b.roam === 'shield'; if (cap && !dot && e.stagger <= 0 && (e.st === 'chase' || e.st === 'wind') && (p.x - e.x) * e.dir > 0 && e.atk !== 'wall') { m *= 0.4; this.emit('block', { x: e.x + e.dir * 26, y: e.y - 52 }); }
      return m;
    },
    onHit(e, o, crit, dmg) {
      const p = this.pl, W = o.src === 'melee', G = o.src === 'shot'; if (o.src === 'skill' && this.lastSk) this.useSk(this.lastSk.id, 0.4);
      if (W) { this.train(this.cls, D.MASTER.hit); if (this.cls === 'blade' && this.ml.blade >= 3 && this.R() < (this.T.sw3 ? 0.7 : 0.35)) { e.bleed = Math.min(5, (e.bleed || 0) + 1); e.bleedT = 4; } if (crit && this.T.sw4 && !(this.windAt > this.t) && this.R() < 0.25) { this.windAt = this.t + 0.4; this.shots.push({ x: p.x + p.dir * 24, y: p.y - 26, vx: p.dir * 620, vy: 0, life: 0.5, dmg: this.wdmg() * 0.7, own: 1, kind: 'wave', style: 'wind', pierce: 6, hit: new Set([e.id]), r: 22 }); } }
      if (G) this.train('gun', 1.5 * (o.gx === undefined ? 1 : o.gx));
      if (W || G) {
        this.mn = (this.mn || 0) + 1; if (this.minor === 'holy' && this.mn % 10 === 0) { this.beams.push({ x: e.x, y: this.floorAt(e.x, e.y - 2), t: 0.12, r: 46, dmg: this.wdmg(1) * 1.5, src: 'echo' }); this.heal(this.st.hp * 0.02, true); }
        if (this.minor === 'powder' && this.mn % 8 === 0) this.bombs.push({ x: e.x, y: e.y - e.h / 2, t: 0.08, r: 84, dmg: this.wdmg(1) * 1.35, echo: 1, style: 'pop', o: { src: 'echo', kx: 0 } });
      }
    },
    spark(e, d) { if (this.T.el4 && e.burn > 0 && !(e.shortAt > this.t) && !e.dead) { e.shortAt = this.t + 1.5; this.bombs.push({ x: e.x, y: e.y - e.h / 2, t: 0.05, r: 95, dmg: this.wdmg(1) * 1.7, echo: 1, o: { src: 'echo', kx: 0 } }); } },
    ricochet(e, s) { if (!this.T.gn3 || s.ric) return; s.ric = 1; const f = this.foes.filter((q) => q !== e && this.canAim(q) && Math.hypot(q.x - e.x, q.y - e.y) < 260).sort((a, b) => Math.abs(a.x - e.x) - Math.abs(b.x - e.x))[0]; if (!f) return; this.emit('cog', { x: e.x, y: e.y - e.h * 0.5, x2: f.x, y2: f.y - f.h * 0.5, ric: 1 }); this.hitFoe(f, s.dmg * 0.6, { src: 'echo', poise: 4 }); },
    onKill(e, o) {
      if (e.boss) this.dex('boss', e.type); else if (D.ENEMIES[e.type] && !(e.xp === 0)) this.dex('foe', e.type);
      const M = D.MASTER, n = e.boss ? M.boss : e.elite ? M.elite : M.kill; this.train(o.src === 'shot' ? 'gun' : o.src === 'melee' ? this.cls : D.CHARS[this.cp.char].spec === 'gun' && this.gun ? 'gun' : this.cls, n);
      if (this.minor === 'spook' && this.R() < 0.4) for (let j = 0; j < 2; j++) this.wisp(e.x, e.y - 40, this.wdmg(1) * 0.7);
      if (this.T.el3 && e.burn > 0) for (const f of this.foes.filter((q) => this.canAim(q) && !(q.burn > 0) && Math.hypot(q.x - e.x, q.y - e.y) < 230).slice(0, 2)) { this.ignite(f, e.burnD / 0.28); this.emit('zap', { x: e.x, y: e.y - 30, x2: f.x, y2: f.y - 30, fire: 1 }); }
    },
    onPerfect() { const p = this.pl, T = this.T; if (T.gn4) { this.p.mats.ammo += 2; p.load = Math.max(p.load || 0, 2); p.loadK = 1.6; } if (T.sh4) p.sure = 3; if (T.shk) { this.heal(this.st.hp * 0.07); for (let i = 0; i < 3; i++) p.cds[i] = Math.max(0, p.cds[i] - 1.5); } },
    hurtMul(x) { const p = this.pl; let k = 1; if (this.T.lvk && p.hp < this.st.hp * 0.35) k *= 0.65; for (const s of this.sancts) if (Math.abs(p.x - s.x) < s.r) k *= 1 - s.cut; return k; },

    // ───── 마무리 타격: 맞은 적마다 / 한 번
    finHit(e, one) {
      const p = this.pl, tw = this.tw, W = this.wdmg();
      if (tw.id === 'bless') { const cap = this.st.hp * tw.max; if (p.ward < cap) p.ward = Math.min(cap, p.ward + this.st.hp * tw.w); }
      if (tw.id === 'smite') this.beams.push({ x: e.x, y: this.floorAt(e.x, e.y - 2), t: 0.18, r: 40, dmg: this.wdmg(1) * tw.m, src: 'echo' });
      if (tw.id === 'hex' && !e.dead) { e.hex = this.t + tw.t; this.emit('hexed', { x: e.x, y: e.y - e.h }); }
      if (tw.id === 'heave' && !e.dead && !e.boss) { e.vy = -560; e.ground = false; e.launch = 1; e.stagger = Math.max(e.stagger, 0.6); e.fly = this.t + 0.9; e.bowled = []; }
      if (!one) return; if (D.CHARS[this.cp.char].spec === 'gun' && this.gun) this.p.mats.ammo++;
      if (this.cls === 'blunt' && this.ml.blunt >= 6) { this.emit('ring', { x: e.x, y: e.y - e.h * 0.4, r: 100 }); for (const f of this.foes) if (f !== e && this.canAim(f) && Math.hypot(f.x - e.x, f.y - e.y) < 105 + f.w / 2) this.hitFoe(f, W * 0.55, { src: 'echo', kx: sign(f.x - e.x) * 120, poise: 14 }); }
      const M = this.mv; if (M.trick) { const r = this.R(); if (r < 0.3) { this.ignite(e, W * 2); this.emit('trick', { x: e.x, y: e.y - e.h, k: '불' }); } else if (r < 0.6) { this.zap(e, W * 0.9, 3); this.emit('trick', { x: e.x, y: e.y - e.h, k: '번개' }); } else if (r < 0.9) { if (!e.boss) e.stagger = Math.max(e.stagger, 1.1); else e.poise += 35; this.emit('trick', { x: e.x, y: e.y - e.h, k: '기절' }); } else { this.addMat('scrap', 2); this.emit('trick', { x: e.x, y: e.y - e.h, k: '고철 뚝딱' }); } }
    },
    onFin() {
      const p = this.pl, M = this.mv; if (M.light) this.shots.push({ x: p.x + p.dir * 26, y: p.y - 30, vx: p.dir * 520, vy: 0, life: 0.55, dmg: this.wdmg() * 0.55, own: 1, kind: 'wave', style: 'light', pierce: 8, hit: new Set(), r: 28 });
      if (M.shoot) { const d = this.shotDmg() * 0.45, t = this.aims(480).find((e) => (e.x - p.x) * p.dir > 0), a = t ? clamp(Math.atan2(t.y - t.h * 0.6 - (p.y - 40), Math.abs(t.x - p.x)), -0.7, 0.7) : 0; for (let j = 0; j < M.shoot; j++) { const q = a + (j - 1) * 0.07; this.shots.push({ x: p.x + p.dir * 20, y: p.y - 40, vx: Math.cos(q) * 980 * p.dir, vy: Math.sin(q) * 980, life: 0.5, dmg: d, own: 1, src: 'shot', kind: 'bullet', pierce: 1, hit: new Set(), r: 5, gx: 0.5 }); } this.emit('shot', { x: p.x + p.dir * 26, y: p.y - 42, d: p.dir, look: 'pistol' }); }
    },
    // 총이 없으면 손에 든 무기로 어림한다
    shotDmg() { if (!this.gun) return this.wdmg(1); const g = D.GUN[this.gun.base]; return Math.max(this.wdmg(1), Math.min(34, g.dmg * Math.min(3, g.pellets * (g.burst || 1) * (g.auto ? 2.4 : 1))) * E.gearPower(this.gun) * (this.st.atk + this.buff('atk')) * this.st.gun * this.kg * 0.8); },

    // ───── 스킬 변형이 쓰는 순간에 하는 일
    twist(tw, W, k) {
      const p = this.pl, on = (q) => tw[0] === q || tw[1] === q;
      if (on('pull')) { const l = this.aims(250).filter((e) => !e.boss); for (const e of l) { e.stagger = Math.max(e.stagger, 0.35); e.aware = true; } if (l.length) { this.pulls = { t: 0.18, l, x: p.x + p.dir * 30 }; this.emit('chain', { x: p.x, y: p.y - 30, l: l.map((e) => e.id) }); } }
      if (on('root')) for (const e of this.aims(230)) { if (e.boss) e.slow = 1.6; else e.root = 1.6; this.emit('rooted', { x: e.x, y: e.y }); }
      if (on('load')) { this.p.mats.ammo += 3; p.load = 3; p.loadK = 1.8; } if (on('shield')) this.shield(0.12); if (on('blood')) { p.hp = Math.max(1, p.hp - this.st.hp * 0.06); this.emit('blood', { x: p.x, y: p.y - 34 }); }
      if (on('shade')) { this.decoy = { x: p.x, y: p.y, vx: 0, dir: p.dir, t: 4 }; this.emit('shade', { x: p.x, y: p.y }); }
      if (on('spark')) for (const e of this.aims(260).slice(0, 3)) { this.emit('zap', { x: p.x, y: p.y - 34, x2: e.x, y2: e.y - e.h * 0.5 }); this.hitFoe(e, W * 0.7, { src: 'dot' }); this.spark(e, W); }
    },

    // ───── 새 스킬
    skill2(k, id, dmg, n) {
      const p = this.pl;
      switch (k.kind) {
        case 'salvo': p.salvo = { n, t: 0, dmg: dmg * Math.max(1, (this.shotDmg() / Math.max(1, this.wdmg(1))) * 0.8) }; break;
        case 'pillars': { const l = this.aims(400); for (let j = 0; j < n; j++) { const e = l[j % Math.max(1, l.length)], again = j >= l.length, x = e ? e.x + (again ? (j % 2 ? 40 : -40) : 0) : p.x + p.dir * (80 + j * 80); this.beams.push({ x, y: this.floorAt(x, e ? e.y - 2 : p.y), t: 0.3 + j * 0.13, r: k.r, dmg, heal: k.heal, src: 'skill', stick: again ? null : e, sk: 1 }); } break; }
        case 'wisps': for (let j = 0; j < n; j++) this.wisp(p.x + (j - (n - 1) / 2) * 16, p.y - 60 - Math.abs(j - (n - 1) / 2) * -8, dmg, 'skill', j * 0.07); break;
        case 'snipe': p.snipe = { t: 0.5, dmg: dmg * Math.max(1, (this.shotDmg() / Math.max(1, this.wdmg(1))) * 0.75), r: k.r }; p.cast = 0.5; p.inv = Math.max(p.inv, 0.6); this.emit('aim', { x: p.x, y: p.y - 40, d: p.dir }); break;
        case 'hell': p.hell = { t: k.dur, cd: 0, dmg: dmg * Math.max(1, (this.shotDmg() / Math.max(1, this.wdmg(1))) * 0.7), a: 0 }; break;
        case 'sanct': this.sancts.push({ x: p.x, y: p.y, r: k.r, t: k.dur, t0: k.dur, dmg, cut: k.cut, regen: k.regen, tick: 0 }); break;
        case 'orbit': this.orbit = { n, n0: n, t: k.dur, a: 0, r: k.r, dmg, hit: new Map() }; break;
        case 'toss': { const e = this.aims(k.r + 30).filter((q) => (q.x - p.x) * p.dir > -30 && Math.abs(q.y - p.y) < 70)[0]; if (!e) { this.blast(p.x + p.dir * 40, p.y - 20, 70, dmg * 0.6, { src: 'skill', stun: 0.6 }); this.emit('slam', { x: p.x + p.dir * 40, y: p.y, r: 80 }); break; } p.inv = Math.max(p.inv, 0.75); if (e.boss) { this.hitFoe(e, dmg * 1.1, { src: 'skill', poise: 95 }); this.emit('slam', { x: e.x, y: e.y, r: 110 }); } else { e.aware = true; this.grab = { e, t: 0.32, dmg, d: p.dir }; this.emit('grab', { x: e.x, y: e.y }); } break; }
        case 'guardian': this.guard = { x: p.x - p.dir * 60, y: p.y, t: k.dur, t0: k.dur, cd: 0.5, dmg, r: k.r, dir: p.dir, hit: 0 }; this.emit('summoned', { x: p.x, y: p.y }); break;
      }
    },
    wisp(x, y, dmg, src, wait) { if (this.wisps.length < 24) this.wisps.push({ x, y, vx: (this.R() - 0.5) * 240, vy: -120 - this.R() * 80, t: 4, dmg, src: src || 'echo', wait: wait || 0 }); },
    ray(x, y, a, dmg, d) { this.shots.push({ x, y, vx: Math.cos(a) * 960 * d, vy: Math.sin(a) * 960, life: 0.5, dmg, own: 1, src: 'skill', kind: 'bullet', pierce: 0, hit: new Set(), r: 6 }); },
    strike(x, y, r, dmg, o) { let n = 0; for (const e of this.foes) if (!e.dead && !(e.charm > 0) && Math.abs(e.x - x) < r + e.w / 2 && e.y > y - 260 && e.y < y + 30) { this.hitFoe(e, dmg, Object.assign({ kx: 0, ky: -90, poise: 22 }, o)); n++; } return n; },

    // ───── 매 순간
    stepPlus(dt, sdt) {
      const p = this.pl, R = this.R; this.sureHold = 0; if (p.daze > 0) p.daze -= dt; if (this.lastSk && !(p.cast > 0) && this.t - (this.castAt || 0) > 9) this.lastSk = null;
      if (this.tw.id === 'aim') { p.still = Math.abs(p.vx) < 12 && p.ground && p.dodgeT <= 0 ? (p.still || 0) + dt : 0; if (p.still > this.tw.wait && !p.aimed) { p.aimed = true; this.emit('aimed', { x: p.x, y: p.y }); } }
      if (this.later.length) { for (const q of this.later) if ((q.t -= dt) <= 0) { q.f(); q.end = 1; } this.later = this.later.filter((q) => !q.end); }
      for (const e of this.foes) if (e.bleedT > 0 && !e.dead) { e.bleedT -= dt; e.blt = (e.blt || 0) + dt; if (e.blt > 0.5) { e.blt = 0; this.hitFoe(e, this.wdmg() * 0.045 * e.bleed, { src: 'dot', blood: 1 }); } if (e.bleedT <= 0) e.bleed = 0; }
      if (this.decoy && (this.decoy.t -= dt) <= 0) this.decoy = null;
      if (p.salvo) { const s = p.salvo; s.t -= dt; if (s.t <= 0) { s.t = 0.06; s.n--; const l = this.aims(460); const e = l[s.n % Math.max(1, Math.min(3, l.length))]; if (e) p.dir = sign(e.x - p.x); const a = e ? clamp(Math.atan2(e.y - e.h * 0.6 - (p.y - 42), Math.abs(e.x - p.x)), -1.1, 1.1) : (R() - 0.5) * 0.2; this.ray(p.x + p.dir * 20, p.y - 42, a, s.dmg, p.dir); p.shootT = 0.18; p.gunCd = Math.max(p.gunCd, 0.15); this.emit('shot', { x: p.x + p.dir * 26, y: p.y - 42, d: p.dir, look: 'pistol', soft: 1 }); if (s.n <= 0) p.salvo = null; } }
      if (p.snipe) { const s = p.snipe; s.t -= dt; p.vx = 0; if (s.t <= 0) { p.snipe = null; let n = 0; for (const e of this.foes) if (!e.dead && !(e.charm > 0) && (e.x - p.x) * p.dir > -10 && Math.abs(e.y - p.y) < 90) { this.hitFoe(e, s.dmg * Math.pow(0.92, n++), { src: 'skill', kx: p.dir * 340, ky: -120, poise: 90 }); } this.stop = Math.max(this.stop, 0.1); p.shootT = 0.25; p.vx = -p.dir * 220; this.emit('snipe', { x: p.x + p.dir * 28, y: p.y - 42, d: p.dir, len: this.len }); this.noise(p.x, 500); } }
      if (p.hell) { const s = p.hell; s.t -= dt; s.cd -= dt; if (s.cd <= 0) { s.cd = 0.085; s.a++; const l = this.aims(420), e = l.length ? l[s.a % Math.min(4, l.length)] : null, d = e ? sign(e.x - p.x) : s.a % 2 ? 1 : -1, a = e ? clamp(Math.atan2(e.y - e.h * 0.6 - (p.y - 42), Math.abs(e.x - p.x)), -1.2, 1.2) + (R() - 0.5) * 0.12 : (R() - 0.7) * 0.9; this.ray(p.x + d * 20, p.y - 42, a, s.dmg, d); p.shootT = 0.18; p.gunCd = Math.max(p.gunCd, 0.15); p.gunDir = d; this.emit('shot', { x: p.x + d * 26, y: p.y - 42, d, look: 'pistol', soft: 1 }); } if (s.t <= 0) p.hell = null; }
      if (this.beams.length) { for (const b of this.beams) { if (b.stick && !b.stick.dead) { b.x = b.stick.x; } if ((b.t -= dt) <= 0) { b.end = 1; const n = this.strike(b.x, b.y, b.r, b.dmg, { src: b.src }); if (b.heal && n) this.heal(this.st.hp * b.heal * n); this.emit('pillar', { x: b.x, y: b.y, r: b.r }); } } this.beams = this.beams.filter((b) => !b.end); }
      if (this.wisps.length) { for (const w of this.wisps) { if (w.wait > 0) { w.wait -= dt; w.y -= 20 * dt; continue; } w.t -= dt; let b = null, bd = 520; for (const e of this.foes) if (this.canAim(e) && !(e.down > 0)) { const q = Math.hypot(e.x - w.x, e.y - e.h / 2 - w.y); if (q < bd) { bd = q; b = e; } } if (b) { const a = Math.atan2(b.y - b.h / 2 - w.y, b.x - w.x); w.vx += Math.cos(a) * 1900 * dt; w.vy += Math.sin(a) * 1900 * dt; const v = Math.hypot(w.vx, w.vy), m = Math.min(1, 430 / Math.max(1, v)); w.vx *= m * 0.985; w.vy *= m * 0.985; if (bd < b.w / 2 + 14) { w.t = 0; this.hitFoe(b, w.dmg, { src: w.src, poise: 10 }); if (!b.dead && w.src === 'skill') this.ignite(b, w.dmg * 0.5); this.emit('wispPop', { x: w.x, y: w.y }); } } else { w.vx += (p.x + Math.sin(this.t * 3 + w.x) * 50 - w.x) * 3 * dt; w.vy += (p.y - 80 - w.y) * 4 * dt; w.vx *= 0.97; w.vy *= 0.97; } w.x += w.vx * dt; w.y += w.vy * dt; } this.wisps = this.wisps.filter((w) => w.t > 0); }
      if (this.sancts.length) { for (const s of this.sancts) { s.t -= dt; s.tick -= dt; if (Math.abs(p.x - s.x) < s.r && p.hp < this.cap()) p.hp = Math.min(this.cap(), p.hp + this.st.hp * s.regen * dt * (this.T.lvk ? 0.7 : 1)); if (s.tick <= 0) { s.tick = 0.5; this.strike(s.x, s.y, s.r, s.dmg, { src: 'skill', ky: 0, poise: 4 }); } } this.sancts = this.sancts.filter((s) => s.t > 0); }
      if (this.orbit) { const o = this.orbit; o.t -= dt; o.a += dt * 4.4; for (let j = 0; j < o.n; j++) { const a = o.a + (j / o.n) * 6.283, x = p.x + Math.cos(a) * o.r, y = p.y - 36 + Math.sin(a) * o.r * 0.55; for (const e of this.foes) if (this.canAim(e) && Math.abs(e.x - x) < e.w / 2 + 13 && y > e.y - e.h - 10 && y < e.y + 14 && !(o.hit.get(e.id) > this.t)) { o.hit.set(e.id, this.t + 0.3); this.hitFoe(e, o.dmg, { src: 'skill', poise: 8, kx: sign(e.x - p.x) * 40 }); } } if (o.t <= 0) { for (let j = 0; j < o.n; j++) this.wisp(p.x + Math.cos(o.a + (j / o.n) * 6.283) * o.r, p.y - 40, o.dmg * 1.6, 'skill'); this.orbit = null; } }
      if (this.grab) { const g = this.grab, e = g.e; g.t -= dt; if (e.dead) this.grab = null; else { e.x = p.x + g.d * 6; e.y = p.y - 66 - 14 * (1 - g.t / 0.32); e.vy = 0; e.vx = 0; e.stagger = Math.max(e.stagger, 0.3); p.vx *= 0.7; if (g.t <= 0) { this.grab = null; e.vx = g.d * 520; e.vy = -190; e.ground = false; e.fly = this.t + 1; e.tossed = { dmg: g.dmg, t: 1.2 }; this.emit('throw', { x: p.x, y: p.y }); } } }
      for (const e of this.foes) if (e.tossed) { const q = e.tossed; q.t -= dt; if (e.ground || q.t <= 0 || e.x < 20 || e.x > this.len - 28) { e.tossed = null; this.emit('slam', { x: e.x, y: e.y, r: 115 }); this.stop = Math.max(this.stop, 0.09); this.blast(e.x, e.y - 20, 115, q.dmg, { src: 'skill', stun: 1 }); } }
      if (this.guard) { const g = this.guard; g.t -= dt; g.cd -= dt; if (g.hit > 0) g.hit -= dt; const e = this.aims(420)[0], tx = e ? e.x - sign(e.x - g.x) * 52 : p.x - p.dir * 64; g.x += clamp(tx - g.x, -260 * dt, 260 * dt); g.y += (0 - g.y + (e ? e.y : p.y)) * Math.min(1, 6 * dt); if (e) g.dir = sign(e.x - g.x); if (e && g.cd <= 0 && Math.abs(e.x - g.x) < 92) { g.cd = 1.05; g.hit = 0.35; const x = g.x + g.dir * 46; this.later.push({ t: 0.16, f: () => { this.blast(x, e.y - 22, g.r, g.dmg, { src: 'skill', stun: 0.4 }); this.emit('slam', { x, y: e.y, r: g.r, style: 'spirit' }); } }); } if (g.t <= 0) this.guard = null; }
      if (this.minor === 'drone') { const d = this.drone || (this.drone = { x: p.x, y: p.y - 90, cd: 1 }); d.x += (p.x - p.dir * 34 - d.x) * Math.min(1, 5 * dt); d.y += (p.y - 96 + Math.sin(this.t * 3) * 5 - d.y) * Math.min(1, 5 * dt); d.cd -= dt; if (d.cd <= 0) { const e = this.aims(400)[0]; if (!e) d.cd = 0.2; else { d.cd = 0.85; d.dir = sign(e.x - d.x); const a = Math.atan2(e.y - e.h * 0.5 - d.y, e.x - d.x); this.shots.push({ x: d.x, y: d.y, vx: Math.cos(a) * 900, vy: Math.sin(a) * 900, life: 0.6, dmg: this.wdmg(1) * 0.5, own: 1, src: 'echo', kind: 'bullet', pierce: 0, hit: new Set(), r: 5 }); this.emit('tshot', { x: d.x, y: d.y, d: d.dir }); } } }
    },

    // ───── 우두머리마다 다른 움직임. 0 보통 걸음, 1 움직임을 마침, 2 이번 순간은 여기서 끝
    bossInit(e) { e.fresh = this.t; e.flee = 0; e.near = 0; e.tpCd = 2; e.acts = 0; e.turnT = 0; e.laps = 0; },
    roam(e, dx, dt) {
      const p = this.pl, k = e.b.roam, adx = Math.abs(dx), q = e.phase === 2 ? 1.22 : 1, A = this.arena, go = (v) => (e.vx += clamp(v - e.vx, -800 * dt, 800 * dt)), wall = (d) => (d < 0 ? e.x - A : this.len - e.x); if (!this.gate) return 0;
      if (k === 'keeper' || k === 'ghost') {
        if (e.tp) { e.vx = 0; e.tp.t -= dt; if (e.tp.t <= 0) { this.emit('vanish', { x: e.x, y: e.y }); const s = wall(1) && p.x - p.dir * 92 > A + 24 && p.x - p.dir * 92 < this.len - 28 ? -p.dir : p.dir; e.x = clamp(p.x + s * 92, A + 24, this.len - 28); e.dir = sign(p.x - e.x); e.tp = null; e.busy = 0; e.tpCd = 5.5 / q; this.emit('vanish', { x: e.x, y: e.y, on: 1 }); e.atk = e.lastM = 'swipe'; e.st = 'wind'; e.t = e.tot = 0.62; e.ch = false; this.emit('tele', { m: 'swipe', id: e.id }); } return 2; }
        e.dir = sign(dx); if (k === 'ghost') { e.tpCd -= dt; e.near = adx < 105 ? e.near + dt : Math.max(0, e.near - dt); if (e.near > 0.45 && e.tpCd <= 0) { e.near = 0; e.tp = { t: 0.42 }; e.busy = 1; this.emit('fade', { x: e.x, y: e.y, id: e.id }); return 2; } }
        if (adx < (k === 'ghost' ? 150 : 175) && e.flee >= 0 && wall(-e.dir) > 60) { e.flee += dt; if (e.flee > 1.1) e.flee = -1.9; go(-e.dir * e.spd * 1.35 * q); return 1; }
        if (e.flee < 0) { e.flee = Math.min(0, e.flee + dt); e.vx *= 0.8; return 1; } if (adx > 270) go(e.dir * e.spd * q); else e.vx *= 0.85; return 1;
      }
      if (k === 'brute') { e.dir = sign(dx); if (adx > 52) go(e.dir * e.spd * (0.95 + 0.95 * (1 - e.hp / e.max))); else e.vx *= 0.8; return 1; }
      if (k === 'shuttle') {
        if (!e.run && e.acts >= 2 && e.atkCd <= 0.2) { e.acts = 0; e.run = { d: wall(1) > wall(-1) ? 1 : -1, n: 0, drop: 0.3 }; e.busy = 1; this.emit('horn', { x: e.x, y: e.y - e.h }); }
        if (e.run) { const r = e.run; e.dir = r.d; go(r.d * 330 * q); r.drop -= dt; if (r.drop <= 0) { r.drop = 0.42; this.haz.push({ k: 'tag', tk: 'ticket', x: clamp(e.x - r.d * 20, A + 24, this.len - 24), t: 1.05, t0: 1.05, r: 30, dmg: this.bite(e) * 0.45, by: e, n: 0 }); } if ((r.d > 0 && e.x > this.len - 42) || (r.d < 0 && e.x < A + 40)) { r.n++; e.vx = 0; if (r.n >= (e.phase === 2 ? 3 : 2)) { e.run = null; e.busy = 0; e.st = 'rec'; e.t = 1.5; e.atkCd = 1.9; e.say = { text: '이번 역에서 잠시 정차합니다.', t: 1.5, name: '정차', show: 1 }; this.emit('crash', { x: e.x, y: e.y, soft: 1 }); } else r.d = -r.d; } return 2; }
        return 0;
      }
      if (k === 'shield') { if (sign(dx) !== e.dir && adx > 8) { e.turnT += dt; e.vx *= 0.8; if (e.turnT > 0.65 / q) { e.dir = sign(dx); e.turnT = 0; } else { if (e.atkCd < 0.1) e.atkCd = 0.1; } return e.turnT > 0 ? 2 : 1; } e.turnT = 0; if (adx > 60) go(e.dir * e.spd * q); else e.vx *= 0.8; return 1; }
      if (k === 'float') { e.dir = sign(dx); const c = (A + this.len) / 2, tx = Math.abs(e.x - c) > 190 ? c : e.x + dx; if (Math.abs(tx - e.x) > 90) go(sign(tx - e.x) * e.spd * 0.62 * q); else e.vx *= 0.9; return 1; }
      return 0;
    },
    ownWind(e, m) {
      const p = this.pl, k = D.BOSS_MOVES[m], A = this.arena; e.vx = 0; e.dir = sign(p.x - e.x); const c = (e.told = e.told || {}); c[m] = (c[m] || 0) + 1; e.say = { text: k.say, t: 1.6, name: k.name, show: c[m] <= 2 };
      if (m === 'scan') { e.lo = this.R() < 0.55; } if (m === 'fan') { for (let i = 0; i < k.n; i++) { const x = p.x + (i - (k.n - 1) / 2) * k.gap; if (x > A + 10 && x < this.len - 10) this.haz.push({ k: 'tag', tk: 'needle', x, t: k.wind + k.fall * 0.6, t0: k.wind + k.fall * 0.6, r: k.r, dmg: this.bite(e) * k.dmg, by: e, n: 0 }); } }
      if (m === 'flash') this.haz.push({ k: 'flash', x0: e.x, x: clamp(e.x + (p.x - e.x) * 0.55, A + 20, this.len - 20), t: k.fuse, t0: k.fuse, dmg: this.bite(e) * k.dmg, by: e });
      if (m === 'beat') { const w = (this.len - A) / k.lanes, n = k.n + (e.phase === 2 ? 1 : 0), s = clamp(((p.x - A) / w) | 0, 0, k.lanes - 1) % 2; for (let b = 0; b < n; b++) for (let i = 0; i < k.lanes; i++) if (i % 2 === (s + b) % 2) this.haz.push({ k: 'beam', x: A + w * (i + 0.5), w, wait: b * k.step, t: k.warn, t0: k.warn, dmg: this.bite(e) * k.dmg, by: e, n: b }); }
    },
    ownAct(e, m, dx) {
      const k = D.BOSS_MOVES[m]; if (m === 'scan') { const n = e.phase === 2 ? 2 : 1; for (let j = 0; j < n; j++) this.haz.push({ k: 'scan', x: e.x + e.dir * 24, d: e.dir, v: k.v, lo: j ? !e.lo : e.lo, wait: j * 0.75, dmg: this.bite(e) * k.dmg, by: e }); e.t = 0.1; }
      else if (m === 'cleave') { this.haz.push({ k: 'cleave', x0: e.x + e.dir * 30, x: e.x + e.dir * 30, d: e.dir, far: Math.min(k.far, Math.max(200, Math.abs(dx) + 90)), t: 0, dur: k.out * 2 + 0.15, dmg: this.bite(e) * k.dmg, by: e }); e.t = k.out * 2 + 0.2; }
      else if (m === 'beat') e.t = k.step * (k.n - 1) + k.warn - k.wind; else if (m === 'fan') e.t = k.fall * 0.6; else e.t = 0.35;
    },
    ownStep(e, m, dt) { e.vx *= 0.8; if (e.t <= 0) { const k = D.BOSS_MOVES[m], q = e.phase === 2 ? 1.12 : 1; e.st = 'rec'; e.t = k.rec / q; e.atkCd = e.t + ((0.6 + this.R() * 0.6) * this.rest(e)) / q; e.atk = null; e.ch = false; if (m === 'flash' && this.pl.daze > 0) e.atkCd = e.t = 0.25; } },
    haz2(h, dt, sdt) {
      const p = this.pl, A = this.arena;
      if (h.k === 'scan') { if (h.wait > 0) { h.wait -= sdt; if (h.wait <= 0) h.x = h.by.x + h.d * 24; return 1; } h.x += h.d * h.v * sdt; if (!h.pl && Math.abs(p.x - h.x) < 13) { const hit = h.lo ? p.y > -30 : p.y < -34; if (hit) { if (this.hurt(h.dmg, h.x - h.d * 30, h.by.type)) { h.pl = 1; h.by.did = true; } else if (p.dodgeT > 0.04) h.pl = 1; } } if (h.x < A + 4 || h.x > this.len - 4) h.end = 1; return 1; }
      if (h.k === 'cleave') { h.t += sdt; const q = h.t / h.dur, s = Math.sin(Math.min(1, q) * Math.PI); h.x = h.x0 + h.d * h.far * s; const back = q > 0.5; if (back && !h.back) { h.back = 1; h.pl = 0; h.x0 = h.by.x + h.d * 30; } if (!h.pl && Math.abs(p.x - h.x) < 27 && p.y > -44) { if (this.hurt(h.dmg, h.x, h.by.type)) { h.pl = 1; h.by.did = true; } else if (p.dodgeT > 0.04) h.pl = 1; } if (q >= 1 || h.by.dead) h.end = 1; return 1; }
      if (h.k === 'flash') { h.t -= sdt; if (h.t <= 0) { h.end = 1; const see = (h.x - p.x) * p.dir > 0 && p.dodgeT <= 0.04, k = D.BOSS_MOVES.flash; this.emit('flashPop', { x: h.x, y: -60, hit: see }); if (see && this.hurt(h.dmg, h.x, h.by.type)) { p.daze = k.daze; h.by.did = true; } } return 1; }
      if (h.k === 'beam') { if (h.wait > 0) { h.wait -= sdt; return 1; } h.t -= sdt; if (h.t <= 0 && !h.hot) { h.hot = 0.16; this.emit('beamHit', { x: h.x, w: h.w, n: h.n }); } if (h.hot) { if (!h.pl && Math.abs(p.x - h.x) < h.w / 2 - 6) { if (this.hurt(h.dmg, h.x, h.by.type)) h.by.did = true; h.pl = 1; } if ((h.hot -= sdt) <= 0) h.end = 1; } return 1; }
      return 0;
    },
  });
  // 뜀걸음 두 번에 한 번씩 달리는 기관사: 공격을 마칠 때마다 센다
  const act0 = P0.stepBoss; P0.stepBoss = function (e, dt) { const was = e.st; act0.call(this, e, dt); if (e.b.roam === 'shuttle' && was !== 'rec' && e.st === 'rec' && !e.run) e.acts++; };
  // 우두머리가 비틀거리거나 화를 내면 하던 것을 멈춘다
  const step0 = P0.stepFoe; P0.stepFoe = function (e, dt) { if (e.boss && (e.stagger > 0 || e.st === 'rage' || e.dead) && (e.run || e.tp)) { e.run = null; e.tp = null; e.busy = 0; } step0.call(this, e, dt); };
  const cast0 = P0.castSkill; P0.castSkill = function (i) { const r = cast0.call(this, i); if (r) this.castAt = this.t; return r; };
})(typeof window !== 'undefined' ? window : globalThis);
