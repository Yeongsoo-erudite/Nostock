(function (root) {
  const D = root.GD, E = root.GE;
// react 보고 판단하기까지(초) · dodge 피하려고 마음먹는 비율 · jit 회피 박자 오차(표준편차, 초) · thumb 오른손 엄지가 다른 버튼으로 옮겨 가는 시간 · left 왼손 방향 전환 지연
// white 하얀 신호를 보고 누르는 비율(나머지는 예고 시작부터 박자를 잰다) · wrt 하얘진 뒤 누르기까지(초)
// slip 버튼을 잘못 누르는 비율 · lapse 1초에 한눈파는 확률 · menu 카드 1장 고르는 실제 시간, base 은신처에 머무는 실제 시간(초)
const PERSONAS = {
  novice: { white: 0.6, wrt: 0.36, bossAt: 0, react: 0.38, dodge: 0.45, jit: 0.13, thumb: 0.26, left: 0.14, slip: 0.08, lapse: 0.1, greed: 0.5, risk: 0, retreat: 0.35, aim: 0.6, menu: 9, base: 60 },
  steady: { white: 0.5, wrt: 0.3, bossAt: 1, react: 0.28, dodge: 0.68, jit: 0.085, thumb: 0.19, left: 0.1, slip: 0.04, lapse: 0.05, greed: 0.8, risk: 1, retreat: 0.28, aim: 0.8, menu: 6, base: 40 },
  expert: { white: 0.3, wrt: 0.25, bossAt: 0, react: 0.21, dodge: 0.88, jit: 0.05, thumb: 0.14, left: 0.07, slip: 0.015, lapse: 0.015, greed: 0.9, risk: 2, retreat: 0.2, aim: 0.95, menu: 4, base: 25 },
  rusher: { white: 0.6, wrt: 0.29, bossAt: -1, react: 0.26, dodge: 0.55, jit: 0.09, thumb: 0.17, left: 0.09, slip: 0.05, lapse: 0.04, greed: 0.2, risk: 3, retreat: 0.1, aim: 0.85, menu: 3, base: 15 },
};
// 엄지가 한 번에 누르는 버튼은 하나. 앞에 있을수록 먼저 누른다(atk 는 화면에서도 누르고 있으면 이어진다).
const BTN = ['dodge', 'heal', 'q', 'e', 'r', 'bomb', 'use', 'jump', 'gun', 'atk'], NEAR = { dodge: 'atk', q: 'atk', e: 'gun', r: 'q', jump: 'atk', heal: 'r', bomb: 'q', use: 'jump', gun: 'e' };
class Hands {
  constructor(k, R) { this.k = k; this.R = R; this.on = null; this.want = null; this.t = 0; this.life = 0; this.mx = 0; this.mt = 0; this.lapse = 0; }
  // 봇의 의도 i 를 손가락이 실제로 낼 수 있는 입력으로 바꾼다
  apply(i) {
    const k = this.k, R = this.R, dt = E.STEP, o = { mx: 0 };
    if (this.lapse > 0) { this.lapse -= dt; return { mx: this.mx }; } if (R() < k.lapse * dt) this.lapse = 0.25 + R() * 0.35;
    const m = Math.sign(i.mx || 0); if (m !== this.mx) { this.mt += dt; if (this.mt >= k.left * (m ? 1 : 0.6)) { this.mx = m; this.mt = 0; } } else this.mt = 0; o.mx = this.mx; o.down = !!i.down;
    const b = BTN.find((x) => i[x]); this.life -= dt; if (b && (!this.want || this.life <= 0 || BTN.indexOf(b) < BTN.indexOf(this.want))) { if (b !== this.want) { this.want = b; this.t = b === this.on ? 0 : k.thumb * (0.7 + R() * 0.6); if (b !== 'atk' && b !== 'gun' && R() < k.slip) this.miss = NEAR[b]; } this.life = 0.3; }
    if (this.life <= 0) this.want = null; if (!this.want) return o;
    if (this.t > 0) { this.t -= dt; this.life = Math.max(this.life, dt * 2); return o; }
    const w = this.miss || this.want; this.on = w; if (this.miss) { this.miss = null; o[w] = true; this.t = k.thumb * 1.5; return o; }
    o[w] = true; if (w === 'jump') { this.held = 0.3; o.down = !!i.down; } if (w === 'atk' || w === 'gun') { if (!i[w]) this.want = null; } else this.want = null;
    return o;
  }
}
const FAR = { salvo: 300, pillars: 300, wisps: 320, snipe: 420, hell: 300, sanct: 110, orbit: 130, toss: 105, guardian: 260 };
const gauss = (R) => (R() + R() + R() + R() - 2) * 1.73;
class Bot {
  constructor(name, seed) { this.n = name; this.k = PERSONAS[name]; this.R = E.rng(seed); this.seen = new Map(); this.shotSeen = new Map(); this.skip = new Set(); this.navT = 0; this.tgt = null; this.leave = false; this.cool = 0; this.past = []; this.hands = new Hands(this.k, this.R); this.jh = 0; this.know = Bot.know !== false; this.plan = new Map(); this.blk = null; }
  // 우두머리 고유 기술의 답: 계산대·열차·낮은 소리는 뛰고, 가격표는 순서대로 비키고, 방패는 뒤로 돌고, 수액대는 부순다. know 가 false 면 모르는 사람
  sigMove(r, i, foes) {
    if (!r.gate || !r.boss || r.boss.dead) return false; const p = r.pl, k = this.k, R = this.R; const A0 = r.arena, plan = (h) => { let q = this.plan.get(h); if (!q) { q = { will: R() < 0.45 + k.dodge * 0.55, j: gauss(R) * k.jit }; this.plan.set(h, q); } return q; };
    { const bs = r.haz.filter((h) => h.k === 'beam' && !(h.wait > 0)); if (bs.length && (bs[0].t0 - bs[0].t > k.react || bs[0].hot) && plan('beat' + bs[0].by.id + Math.round(bs[0].n) + (r.boss.told ? r.boss.told.beat : 0)).will) { const nx = r.haz.filter((h) => h.k === 'beam' && h.n === bs[0].n + 1 && h.wait > 0), inn = bs.find((h) => Math.abs(p.x - h.x) < h.w / 2 + 6); if (inn) { let to = p.x < inn.x ? inn.x - inn.w / 2 - 22 : inn.x + inn.w / 2 + 22; if (to < A0 + 14) to = inn.x + inn.w / 2 + 22; if (to > r.len - 18) to = inn.x - inn.w / 2 - 22; i.mx = Math.sign(to - p.x); return true; } if (bs[0].t < 0.5 || bs[0].hot) { i.mx = 0; const b = r.boss; if (Math.abs(b.x - p.x) < 80) { if (p.dir !== Math.sign(b.x - p.x)) i.mx = 0; i.atk = true; } else if (r.gun) i.gun = true; return true; } } }
    for (const h of r.haz) {
      if (h.k === 'scan' && !(h.wait > 0) && (h.age || 0) > k.react) { const q = plan(h), eta = ((p.x - h.x) * h.d) / h.v; if (q.will && !q.done && eta > -0.03 && eta < 0.16 + k.thumb * 0.7 + q.j) { if (h.lo) { if (p.ground) { q.done = 1; i.jump = true; } return true; } if (p.plat) { i.down = true; i.jump = true; return true; } } if (q.will && !h.lo && eta > 0 && eta < 0.5) { i.jump = undefined; } }
      if (h.k === 'cleave' && (h.age || 0) > k.react * 0.6) { const q = plan(h.back ? h.d + 'b' + h.by.id + Math.round(h.x0) : h), dir = h.back ? -h.d : h.d, gap = (p.x - h.x) * dir; if (q.will && !q.done && gap > -10 && gap < 95 + k.thumb * 200 && p.ground) { q.done = 1; i.jump = true; return true; } }
      if (h.k === 'flash' && (h.age || 0) > k.react) { const q = plan(h); if (q.will && h.t < 0.45) { const w = -Math.sign(h.x - p.x) || 1; if (p.dir !== w) i.mx = w; return true; } }
      if ((h.age || 0) < k.react * (h.k === 'ring' ? 0.5 : 1)) continue; const q = plan(h); if (!q.will) continue; const lead = 0.14 + k.thumb * 0.8 + q.j;
      if (h.k === 'till' || (h.k === 'train' && h.x !== undefined)) { const c = h.k === 'till' ? h.x : h.x + h.w / 2, eta = ((p.x - c) * h.d - h.w / 2 - 9) / h.v; if (!q.done && eta < lead + (h.k === 'train' ? 0.11 : 0.02) && eta > -0.05 && p.y > -48) { if (p.ground) q.done = 1; i.jump = true; return true; } }
      if (h.k === 'train' && p.y < -48) return true;
      if (h.k === 'ring' && h.lo) { const eta = (Math.abs(p.x - h.x) - h.r - 13) / h.v + Math.max(0, h.wait || 0); if (!q.done && eta > -0.06 && eta < lead && p.ground && p.y > -26) { q.done = 1; i.jump = true; return true; } }
      if (h.k === 'ring' && !h.lo) { const eta = (Math.abs(p.x - h.x) - h.r) / h.v + Math.max(0, h.wait || 0); if (eta > 0 && eta < 0.3 && p.plat) { i.down = true; i.jump = true; return true; } }
      if (h.k === 'can' && Math.abs(p.x - h.x) < h.r + 16) { i.mx = Math.sign(p.x - h.x) || 1; return true; }
    }
    const tags = r.haz.filter((h) => h.k === 'tag' && (h.age || 0) >= k.react && plan(h).will); const t0 = tags[0]; if (t0 && tags.some((h) => h.t < 1.05 && Math.abs(p.x - h.x) < h.r + 16)) { let bx = p.x, bs = 1e9; for (let d = -160; d <= 160; d += 16) { const x = p.x + d; if (x < r.arena + 16 || x > r.len - 20) continue; const s = Math.abs(d) + r.haz.reduce((a, h) => a + (h.k === 'tag' && Math.abs(x - h.x) < h.r + 16 ? (h.t < 0.8 ? 500 : 120) : 0), 0); if (s < bs) { bs = s; bx = x; } } if (Math.abs(bx - p.x) > 5) { i.mx = Math.sign(bx - p.x); if (t0.t < 0.16 && Math.abs(p.x - t0.x) < t0.r && p.stam > 28) i.dodge = true; return true; } }
    const e = foes.find((q) => q.boss); if (e && e.atk === 'till' && e.st === 'wind' && e.t < 0.62 && (p.x - e.x) * e.dir > 0 && Math.abs(e.x - p.x) < 150 && plan('till' + (r.log.sig || 0)).will) { i.mx = Math.sign(e.x - p.x) || 1; if (p.stam > 28 && p.dodgeCd <= 0) i.dodge = true; return true; }
    if (e && e.atk === 'transfer' && e.st === 'wind' && Math.abs(e.x - p.x) < 60) { i.mx = Math.sign(p.x - e.x) || 1; return true; }
    if (e && e.atk === 'transfer' && (e.st === 'act' || e.st === 'wind')) { const q = plan('tr' + (r.log.sig || 0) + ':' + r.boss.n), eta = ((p.x - e.x) * e.dir - 46) / D.BOSS_MOVES.transfer.v - k.react + (e.st === 'wind' ? e.t : 0); if (q.will && !q.done && eta > -0.05 && eta < 0.2 + k.thumb * 0.8 + q.j) { q.done = 1; i.dodge = true; i.mx = -e.dir; return true; } if (eta > 0 && eta < 0.45) { i.mx = 0; return true; } }
    if (e && e.atk === 'wall' && e.st === 'act' && (p.x - e.x) * e.dir > 0) { const q = plan('wall' + (r.log.sig || 0)); if (q.will) { const d = Math.sign(e.x - p.x) || 1; i.mx = d; if (Math.abs(e.x - p.x) < 105 && p.stam > 28 && p.dodgeCd <= 0) i.dodge = true; return true; } }
    const s = r.props.filter((q) => q.k === 'iv' && !q.used).sort((a, b) => Math.abs(a.x - p.x) - Math.abs(b.x - p.x))[0]; if (s && plan(s).will && e && !(e.st === 'wind' && Math.abs(e.x - p.x) < 130)) { const dx = s.x - p.x, d = Math.sign(dx) || 1; if (Math.abs(dx) > 46) i.mx = d; else { if (p.dir !== d && p.atkT <= 0) i.mx = d; i.atk = true; } return true; }
    return false;
  }
  // 사람은 react 초 전의 적을 보고 판단한다(내 위치와 체력은 바로 안다)
  see(r) {
    const p = r.pl, now = []; for (const e of r.foes) if (!e.dead && !e.charm && Math.abs(e.x - p.x) < 720 && e.st !== 'lurk') now.push({ id: e.id, x: e.x, y: e.y, dir: e.dir, st: e.st, atk: e.atk, tot: e.tot, t: e.t, aware: e.aware, hp: e.hp, stagger: e.stagger, b: e.b, boss: e.boss, elite: e.elite, type: e.type, w: e.w, vx: e.vx, hard: !!(e.tr && e.tr.hard), down: e.down || 0 });
    this.past.push(now); if (this.past.length > Math.round(this.k.react * 60)) this.past.shift(); return this.past[0];
  }
  act(r) { const w = this.think(r), o = this.hands.apply(w); if (r.mate && r.canTag()) { const h = r.pl.hp / r.st.hp, b = r.bench.r; if ((h < 0.42 && b > h + 0.15) || (b > 0.55 && r.boss && r.gate && this.R() < 0.0025)) o.tag = true; } if (r.offer && r.offer.t < 4.2 && !r.near && !r.nearExit && this.R() < 0.02 * this.k.aim) o.swap = true; if (o.jump) this.jh = 0.34; this.jh -= E.STEP; o.jumpHeld = this.jh > 0; return o; }
  think(r) { if (r.dojo) return { mx: 0, atk: this.R() < 0.2, dodge: this.R() < 0.02, jump: this.R() < 0.02 };
    const p = r.pl, k = this.k, R = this.R, i = { mx: 0 }, dt = E.STEP; this.cool -= dt;
    const foes = this.see(r); const hp = p.hp / r.st.hp; const od = r.order, S = r.rs, todo = od && !od.done && od.id !== 'stock', nightJob = todo && od.id === 'night';
    // 1) 위험 회피: 예고를 알아챈 뒤 박자를 재서 누른다. 박자는 틀릴 수 있다.
    let danger = null;
    for (const e of foes) {
      if (e.st !== 'wind') { const s = this.seen.get(e.id); if (s && r.t > s.hit + 0.3) this.seen.delete(e.id); continue; }
      const s = this.seen.get(e.id); if (s && s.hit > r.t - 0.1) continue;
      const hit = r.t - k.react + e.t + ({ swipe: 0.03, slam: 0.12, leap: 0.6, charge: Math.max(0.05, Math.abs(e.x - p.x) / 460), hook: 0.02, chop: 0.02, needle: 0.1, shove: 0.02 }[e.atk] || 0.04);
      const lead = { charge: 0, leap: 0.3 }[e.atk] === undefined ? Bot.cue : 0, wh = lead && !e.b.ranged && !e.b.scream && R() < k.white; // 신호를 보는 사람은 신호가 늦으면 늦는다
      this.seen.set(e.id, { hit, press: wh ? Math.max(hit - lead, r.t - k.react + 0.02) + k.wrt - k.thumb * 0.7 + gauss(R) * k.jit * 0.5 : hit - 0.13 - k.thumb * 0.7 + gauss(R) * k.jit, will: R() < (this.know && ['hook', 'chop', 'needle', 'shove'].includes(e.atk) ? 0.45 + k.dodge * 0.55 : k.dodge), atk: e.atk });
    }
    for (const e of foes) { const s = this.seen.get(e.id); if (!s || !s.will || s.done || r.t < s.press) continue; if (r.t > s.hit + 0.2) { s.done = 1; continue; } const reach = e.boss ? { swipe: 125, slam: 140, charge: 230, leap: 150, ...(this.know ? { hook: 345, chop: 120, needle: 200, shove: 125 } : {}) }[s.atk] || 0 : e.b.ranged || e.b.scream ? 0 : e.b.range + 45; if (Math.abs(e.x - p.x) < reach) { danger = e; s.done = 1; } }
    for (const s of r.shots) if (!s.own) {
      let q = this.shotSeen.get(s); if (!q) { q = { t: r.t, will: R() < k.dodge * 0.85, j: gauss(R) * k.jit }; this.shotSeen.set(s, q); } if (!q.will || q.done || r.t - q.t < k.react) continue;
      const eta = ((p.x - s.x) * Math.sign(s.vx)) / Math.max(60, Math.abs(s.vx)); if (eta > -0.05 && eta < 0.14 + k.thumb * 0.7 + q.j && s.y > p.y - 200) { q.done = 1; if (s.kind === 'wave') i.jump = true; else danger = s; }
    }
    if (this.shotSeen.size > 60) this.shotSeen.clear();
    // 방패꾼은 절반쯤은 피하지 않고 때를 맞춰 1타로 막는다
    if (this.blk) { if (r.t > this.blk + 0.25) this.blk = null; else { if (r.t >= this.blk && p.atkT <= 0) { i.atk = true; } return i; } }
    if (danger && r.mv.block && danger.st && p.atkT <= 0 && (p.comboT <= 0 || p.combo % r.mv.steps.length === 0) && (danger.x - p.x) * p.dir > 0 && R() < 0.5) { this.blk = this.seen.get(danger.id).hit - 0.1 + gauss(R) * k.jit * 0.6; return i; }
    if (this.know && danger && danger.atk === 'hook' && p.ground && (p.stam <= 28 || p.dodgeCd > 0.1)) { i.jump = true; return i; }
    if (danger && p.dodgeCd <= 0.1 && p.stam > 28) { const d = Math.sign(danger.x - p.x) || 1; i.dodge = true; i.mx = danger.boss ? d : danger.kind ? -Math.sign(danger.vx) || 1 : -d; return i; }
    if (this.know && this.sigMove(r, i, foes)) return i;
    // 바닥 독이나 곧 터질 시체에서는 비켜난다
    for (const c of r.clouds) if (!c.own && c.t < (c.t0 || 2.4) - k.react && Math.abs(c.x - p.x) < c.r + 14 && p.y > -20) { i.mx = Math.sign(p.x - c.x) || 1; if (i.jump === undefined) return i; }
    for (const b of r.bombs) if (b.hurt && b.t < 0.55 - k.react && Math.abs(b.x - p.x) < b.r) { i.mx = Math.sign(p.x - b.x) || 1; if (p.stam > 28 && R() < k.dodge * 0.2) i.dodge = true; return i; }
    // 구역 규칙: 정비차는 발판으로 피하고, 낮은 경보선은 뛰어넘는다. 알아채는 비율은 성향마다 다르다
    if (r.rule.id === 'cart' && (S.cart || (S.d && S.cd < r.rule.warn - k.react))) {
      if (this.cartN !== r.log.rule + (S.cart ? 0 : 1)) { this.cartN = r.log.rule + (S.cart ? 0 : 1); this.cartW = R() < 0.6 + k.dodge * 0.4; }
      if (this.cartW) {
        if (p.y > -48) {
          const front = S.cart ? (p.x - (S.cart.d > 0 ? S.cart.x + r.rule.w : S.cart.x)) * S.cart.d / r.rule.v : 9; if (front > -0.05 && front < 0.16 && p.stam > 28 && p.dodgeCd <= 0) { i.dodge = true; i.mx = -S.cart.d; return i; }
          if (front > 0) { let q = null, bd = 330; for (const a of r.plats) if (a.y <= -50 && a.y >= -110) { const d = Math.max(a.x - p.x, p.x - a.x - a.w, 0); if (d < bd) { bd = d; q = a; } } if (q) { this.goto(r, i, Math.max(q.x + 16, Math.min(q.x + q.w - 16, p.x)), q.y); return i; } }
        } else if (S.cart || S.cd < 1) { const n = foes.find((e) => e.aware && Math.abs(e.x - p.x) < 60 && Math.abs(e.y - p.y) < 70); if (n) i.atk = true; return i; }
      }
    }
    if (r.wires.length && p.ground && Math.abs(p.vx) > 40) for (const w of r.wires) if (!w.done && w.low && (w.x - p.x) * p.vx > 0 && Math.abs(w.x - p.x) < 34 + Math.abs(p.vx) * k.thumb * 1.2) { if (!this.wire) this.wire = new Map(); if (!this.wire.has(w)) this.wire.set(w, R() < 0.55 + k.dodge * 0.45); if (this.wire.get(w)) { i.jump = true; i.mx = Math.sign(p.vx); return i; } }
    for (const q of r.props) if ((q.k === 'car' || q.k === 'radio') && !q.used && Math.abs(q.x - p.x) < 60 && p.y > -30) { if (q.ask === undefined) q.ask = R() < k.aim * 0.8; if (q.ask && r.foes.some((e) => !e.dead && !e.boss && Math.abs(e.x - q.x) < 520)) { if (p.dir !== Math.sign(q.x - p.x)) i.mx = Math.sign(q.x - p.x); i.atk = true; return i; } }
    // 2) 치료
    const near = foes.filter((e) => e.aware && Math.abs(e.x - p.x) < 190 && Math.abs(e.y - p.y) < 120).sort((a, b) => Math.abs(a.x - p.x) - Math.abs(b.x - p.x));
    if (hp < 0.5 && r.p.items.bandage > 0 && (!near.length || (Math.abs(near[0].x - p.x) > 120 && hp < 0.4))) { i.heal = true; if (p.use > 0) return i; }
    if (p.use > 0) return i;
    // 3) 전투
    const boss = r.boss && r.boss.aware && !r.boss.dead ? r.boss : null; const e = near[0] || boss;
    if (e && !(e.boss && !r.gate) && (!p.search || Math.abs(e.x - p.x) < 80)) {
      const dx = e.x - p.x, adx = Math.abs(dx), d = Math.sign(dx) || 1, dy = e.y - p.y; const rng = D.MELEE[r.wep.base].range * r.st.reach + e.w / 2 - 6;
      const many = near.length >= 2 || e.boss || e.elite || e.hp > r.wdmg() * 4; const sk = E.skillsOf(r.p);
      if (this.cool <= 0) sk.forEach((id, j) => { if (p.cds[j] > 0 || this.cool > 0) return; const K = D.SKILLS[id]; const far = K.kind in FAR ? FAR[K.kind] : ['cloud', 'bomb', 'trap', 'line', 'barrage', 'dash'].includes(K.kind) ? 210 : ['turret', 'buff', 'charm', 'blink', 'pull', 'bulwark', 'stealth'].includes(K.kind) ? 260 : 95;
        if (K.kind === 'heal' ? ((K.per || K.mul > 3) && adx < 105 && Math.abs(dy) < 70) || hp < 0.62 : (many || j === 0) && adx < far) { { const kj = 'qer'.slice(j, j + 1); i[kj] = true; }; i.mx = d; this.cool = 0.5; } });
      if (r.p.items.molotov > 0 && this.cool <= 0 && (e.boss || near.length >= 3) && adx > 90 && adx < 230) { i.bomb = true; i.mx = d; this.cool = 2; }
      if (r.gun && r.p.mats.ammo > 0 && (e.boss || e.elite || e.b.ranged || e.b.burst || r.p.mats.ammo > (D.CHARS[r.p.char].spec === 'gun' ? 5 : 14)) && adx > 60 && adx < 420 && Math.abs(dy) < 100) { i.gun = true; if (p.dir !== d) i.mx = d; }
      if (e.b.burst && e.hp < r.wdmg() * 1.6 && adx < 100 && !i.gun) { i.mx = -d; if (r.p.lv < 4) return i; }
      if ((e.b.front || e.hard) && e.stagger <= 0 && adx < 60 && dx * e.dir < 0 && p.stam > 60 && R() < 0.02 * k.aim) { i.dodge = true; i.mx = d; return i; }
      if (adx < rng && Math.abs(dy) < 70) { if (p.dir !== d && p.atkT <= 0) i.mx = d; i.atk = R() < k.aim || this.hands.on === 'atk'; }
      else if (Math.abs(dy) >= 70 && !e.boss) { if (dy < 0) this.goto(r, i, e.x, e.y); else { i.down = true; i.jump = p.ground && !!p.plat; i.mx = d; } }
      else if (!i.mx) i.mx = d; return i;
    }
    // 4) 목표 고르기
    if (!r.room.hot && r.t - (this.fT || -9) > 1 && R() < 0.05) { this.fT = r.t; const L = r.fieldList(), can = (q) => L.some((a) => a.k === q && a.ok), full = r.bagN >= r.st.bag * 0.85, keep = r.order && !r.order.done ? r.order.mat : ''; if (hp < 0.8 && can('eat') && !['food', 'water'].includes(keep)) r.field('eat'); else if (r.p.items.bandage < 2 && can('wrap') && keep !== 'cloth') r.field('wrap'); else if (p.wound > 0 && can('dose') && keep !== 'meds') r.field('dose'); else if (full) for (const q of ['wrap', 'fuse', 'load']) if (can(q) && (q !== 'load' || r.p.mats.ammo < 12) && !D.FIELD[q].cost[keep]) { r.field(q); break; } }
    if (p.search) return i;
    const bossOk = (r.deep || r.p.lv >= r.z.lv + k.bossAt) || (r.boss && r.boss.dead); if (hp < k.retreat && r.p.items.bandage === 0) this.leave = true; if (!r.deep && r.time < 8 && k.risk < 2 && !(todo && hp > k.retreat + 0.15 && r.time > (nightJob ? -99 : -25))) this.leave = true; if (nightJob && hp > k.retreat) this.leave = false; if (r.night && od && od.id === 'night' && od.done && !(r.boss && r.boss.aware)) this.leave = true;
    const bossUp = r.boss && !r.boss.dead, inBoss = r.room.kind === 'boss';
    if (this.rid !== r.room.id || this.wasHot !== r.room.hot) { this.rid = r.room.id; this.wasHot = r.room.hot; this.tgt = null; this.navT = 0; }
    if (r.room.hot) { const l = r.foes.filter((e) => e.rm && !e.dead && !(e.charm > 0)).sort((a, b) => Math.abs(a.x - p.x) - Math.abs(b.x - p.x))[0]; if (hp < k.retreat && !r.p.items.bandage && r.room.from !== null && R() < 0.3) { const d = r.exits.find((e) => e.to === r.room.from); if (d && r.canPass(d)) { this.tgt = { x: d.x, y: 0, door: 1 }; } } if (!(this.tgt && this.tgt.door)) { if (l) { if (Math.abs(l.x - p.x) < 60 && Math.abs(l.y - p.y) < 60) { i.atk = true; if (p.dir !== Math.sign(l.x - p.x)) i.mx = Math.sign(l.x - p.x); return i; } this.goto(r, i, l.x, l.y); } return i; } }
    if (!this.tgt || this.tgt.done || this.tgt.used || this.navT > 9) {
      if (this.tgt && this.navT > 9 && this.tgt.k) this.skip.add(this.tgt.id); this.navT = 0; this.tgt = null; const full = r.bagN >= r.st.bag && !(r.t < r.z.time + 20 * k.greed && r.bagLow());
      if (!this.leave) { let bd = 1e9; for (const c of r.conts) { if (c.done || c.lock || this.skip.has(c.id)) continue; if (inBoss && bossUp) continue; if (c.hid && !c.eye) { c.eye = R() < k.aim * 0.6 ? 1 : 2; } if (c.hid && c.eye === 2) continue; if (full && !D.CONTAINERS[c.k].sp) continue; const sp = !!D.CONTAINERS[c.k].sp; const w = (Math.abs(c.x - p.x) + Math.abs(c.y - p.y) * 1.5) * (sp ? 0.7 : 1); if (w < bd) { bd = w; this.tgt = c; } } if (this.tgt && !this.tgt.asked) { this.tgt.asked = 1; if (R() > k.greed && this.tgt.k !== 'safe' && !D.CONTAINERS[this.tgt.k].sp) { this.skip.add(this.tgt.id); this.tgt = null; return i; } } }
      if (!this.tgt && !this.leave) { const c = r.props.find((q) => q.k === 'crack' && !q.used); if (c) { if (c.ask === undefined) c.ask = R() < k.aim * 0.75; if (c.ask) this.tgt = c; } }
      if (!this.tgt) { const g = this.room(r, { hp, bossOk, bossUp, todo, od, nightJob }); if (g === r.room.id) { if (inBoss && bossUp) this.tgt = { x: r.gateX() + 60, y: 0, go: 1 }; else { const x = r.exits.filter((q) => q.kind !== 'door' && !(q.kind === 'end' && bossUp)).sort((a, b) => (b.kind === 'end') - (a.kind === 'end'))[0]; this.tgt = nightJob && !this.leave ? { x: x.x + (R() - 0.5) * 200, y: 0, go: 1 } : { x: x.x, y: 0, exit: 1 }; } } else { const w = r.path(g) || r.path(g, true), d = r.exits.find((e) => e.to === w[0]); this.tgt = { x: d.x, y: 0, door: 1 }; } }
    }
    if (this.tgt.k === 'crack') { const c = this.tgt, dx = c.x - p.x; this.navT += dt; if (Math.abs(dx) > 40 || p.y < -20) this.goto(r, i, c.x, 0); else { if (p.dir !== Math.sign(dx) && p.atkT <= 0 && Math.abs(dx) > 4) i.mx = Math.sign(dx); i.atk = true; } return i; }
    this.navT += dt; const T = this.tgt; const at = Math.abs(T.x - p.x) < 24 && Math.abs(T.y - p.y) < 8 && p.ground;
    if (at) { i.use = !T.go; if (T.go) this.tgt = null; return i; } this.goto(r, i, T.x, T.y); return i;
  }
  // 다음에 갈 방: 나갈 때는 가까운 출구, 의뢰가 있으면 그 방, 아니면 안 가 본 가까운 방, 다 봤으면 우두머리
  room(r, o) {
    const k = this.k, R = this.R, d = (id) => { const w = r.path(id) || r.path(id, true); return w ? w.length : 99; }, near = (l) => l.sort((a, b) => d(a.id) - d(b.id))[0], outs = r.rooms.filter((q) => q.kind === 'start' || (q.kind === 'exit' && (q.visited || r.known(q.id))) || (q.kind === 'boss' && !o.bossUp));
    if (this.leave) return near(outs).id;
    if (r.mini && r.cap0 && !r.cap0.dead && o.hp > 0.35 && r.rooms) { const q = r.rooms.find((c) => c.kind === 'elite'); if (q && q.id !== r.room.id) return q.id; }
    if (o.todo && o.od.pts.length) { const t = near(o.od.pts.filter((c) => !c.done && !this.skip.has(c.id)).map((c) => r.rooms[c.room])); if (t && t.id !== r.room.id) return t.id; } if (o.todo && o.od.foe && !o.od.foe.dead && o.od.foe.room !== r.room.id) return o.od.foe.room;
    const want = (q) => { if (q.want === undefined) q.want = R() < 0.25 + 0.65 * k.greed; return q.want; }, late = !r.deep && r.time < 26 - 9 * k.risk;
    if (!late && o.hp > 0.45) { const l = r.rooms.filter((q) => !q.visited && q.kind !== 'boss' && r.known(q.id) && want(q)); if (l.length) return near(l).id; }
    if (o.bossUp && o.bossOk && o.hp > 0.55) return r.boss.home !== undefined ? r.rooms.find((q) => q.kind === 'boss').id : 0;
    if (!o.bossUp && r.room.kind === 'boss') return r.room.id; if (o.nightJob && ['start', 'exit'].includes(r.room.kind)) return r.room.id; return near(outs).id;
  }
  goto(r, i, x, y) {
    const p = r.pl;
    if (y > p.y + 20) { const q = p.plat; if (q && x > q.x && x < q.x + q.w) { i.down = true; i.jump = p.ground; } i.mx = Math.sign(x - p.x) || 1; return; }
    if (y < p.y - 20) {
      let b = null, bs = 1e9; for (const q of r.plats) if (q.y < p.y - 20 && q.y > p.y - 112 && q.y >= y - 4) { const cx = Math.max(q.x + 12, Math.min(q.x + q.w - 12, x)); const s = Math.abs(cx - x) + Math.abs(cx - p.x) * 0.4 + (q.y - y) * 0.3 + (p.plat ? Math.max(0, Math.abs(cx - p.x) - Math.max(p.plat.x + p.plat.w - p.x, p.x - p.plat.x) - 95) * 4 : 0); if (Math.abs(cx - x) < 560 && s < bs) { bs = s; b = q; } }
      if (p.ground) this.hop = b; else if (this.hop && this.hop.y >= y - 4) b = this.hop; // 뛰는 동안에는 처음 고른 발판을 그대로 노린다
      if (!b) { i.mx = Math.sign(x - p.x) || 1; if (p.plat && Math.abs(x - p.x) < 30) i.mx = -i.mx; return; }
      const lo = b.x + 10, hi = b.x + b.w - 10, tx = Math.max(lo, Math.min(hi, p.x)), dd = tx - p.x; if (Math.abs(dd) > 6) i.mx = Math.sign(dd); if (p.ground && Math.abs(dd) < 85) i.jump = true; return;
    }
    i.mx = Math.sign(x - p.x) || 1; const q = p.plat; if (q && y < -20 && p.ground && (x < q.x || x > q.x + q.w)) { const edge = i.mx > 0 ? q.x + q.w - p.x : p.x - q.x; if (edge < 14 + Math.abs(p.vx) * this.k.thumb) i.jump = true; } // 같은 높이의 발판 틈은 뛰어 건넌다
  }
}
  Bot.cue = D.RULES.cue || D.RULES.last; root.BOT = (n, s) => new Bot(n, s);
})(window);
