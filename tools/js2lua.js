// 규칙·그림 코드를 Lua 로 옮긴다: node js2lua.js 입력.js 출력.lua
const acorn = require('acorn'), fs = require('fs');
const KW = new Set('and break do else elseif end false for function goto if in local nil not or repeat return then true until while'.split(' '));
const GLOBALS = new Set(['Math','Object','Array','JSON','Number','String','console','document','performance','parseInt','parseFloat','isNaN','Path2D','Infinity','NaN','window','Map','Set','globalThis','module','require','Boolean','Date','undefined','localStorage']);
const CTX = new Set('beginPath moveTo lineTo closePath quadraticCurveTo bezierCurveTo arc ellipse rect roundRect fillRect strokeRect clearRect fillText strokeText measureText save restore translate rotate scale transform setTransform createLinearGradient createRadialGradient drawImage setLineDash clip stroke getContext addColorStop'.split(' ')); // fill 은 배열과 겹쳐 실행 때 가린다
const ARR = new Set('map filter forEach some every find findIndex reduce push pop shift unshift slice splice concat join indexOf includes sort reverse flatMap flat fill has get set add delete clear keys values entries split replace padStart padEnd startsWith endsWith charCodeAt toFixed toString trim test exec toUpperCase toLowerCase match'.split(' '));
let METHODS = new Set();
const src0 = fs.readFileSync(process.argv[2], 'utf8'); const ast = acorn.parse(src0, { ecmaVersion: 2022, locations: true });
const ext = process.argv[4] ? process.argv[4].split(',') : []; for (const m of ext) METHODS.add(m);
let tmp = 0; const T = () => '_t' + ++tmp;
function walk(n, f) { if (!n || typeof n.type !== 'string') return; if (f(n) === false) return; for (const k in n) { const v = n[k]; if (Array.isArray(v)) v.forEach((x) => x && walk(x, f)); else if (v && typeof v.type === 'string') walk(v, f); } }
const usesThis = (fn) => { let u = false; walk(fn.body, (n) => { if (n.type === 'ThisExpression') u = true; if (n !== fn.body && (n.type === 'FunctionExpression' || n.type === 'FunctionDeclaration')) return false; }); return u; };
walk(ast, (n) => { if (n.type === 'MethodDefinition' && n.key.name !== 'constructor') METHODS.add(n.key.name); if (n.type === 'ObjectExpression' && n.properties.some((p) => p.method && usesThis(p.value))) for (const p of n.properties) if (p.method) { METHODS.add(p.key.name); p.value.selfy = true; } });
const RT = new Set([...fs.readFileSync(__dirname + '/game/js.lua', 'utf8').matchAll(/(?:^|[\s;)])function ([A-Za-z_]\w*)\(/g)].map((m) => m[1]).concat('T S OR I0 NaN RET ROOT math bit unpack string table pairs type self Mfloor Mabs Msin Mcos Msqrt Mexp Mpow Matan2 Mlog Mtan Macos Masin Matan TONUM Mrandom error select pcall require getmetatable'.split(' ')));
const nm = (s) => (KW.has(s) || RT.has(s) ? s + '_' : s.replace(/\$/g, '_S_')); const prop = (s) => (/^[A-Za-z_]\w*$/.test(s) && !KW.has(s) ? '.' + s : `[${str(s)}]`);
const str = (s) => '"' + String(s).replace(/\\/g, '\\\\').replace(/"/g, '\\"').replace(/\n/g, '\\n').replace(/\r/g, '\\r') + '"';
// ── 범위
class Scope { constructor(p, mod) { this.p = p; this.v = new Map(); this.mod = mod; } add(n, ty) { this.v.set(n, { mod: this.mod, ty }); } find(n) { for (let s = this; s; s = s.p) if (s.v.has(n)) return s.v.get(n); return null; } }
let sc = null; let depth = 0;
const id = (n) => { const q = sc.find(n); if (q) return q.mod ? '_M.' + nm(n) : nm(n); if (n === 'undefined') return 'nil'; if (n === 'NaN') return 'NaN'; if (n === 'Infinity') return 'math.huge'; if (!GLOBALS.has(n)) console.error('모르는 이름', n); return 'G_' + n; };
// 식 → { pre: [문장], x: 식, ty, pure }
const R = (x, ty, pre, pure) => ({ x, ty: ty || 'any', pre: pre || [], pure });
function patNames(p, o = []) { if (!p) return o; if (p.type === 'Identifier') o.push(p.name); else if (p.type === 'ArrayPattern') p.elements.forEach((e) => patNames(e, o)); else if (p.type === 'ObjectPattern') p.properties.forEach((q) => patNames(q.value || q.argument, o)); else if (p.type === 'AssignmentPattern') patNames(p.left, o); else if (p.type === 'RestElement') patNames(p.argument, o); return o; }
function assignPat(p, val, out) { // 대입문 만들기(이름은 이미 선언됨)
  if (p.type === 'Identifier' || p.type === 'MemberExpression') { const l = lval(p); out.push(...l.pre, `${l.x} = ${val}`); return; }
  if (p.type === 'AssignmentPattern') { const t = T(); out.push(`local ${t} = ${val}`); const d = E(p.right); out.push(`if ${t} == nil then`, ...d.pre, `${t} = ${d.x}`, 'end'); return assignPat(p.left, t, out); }
  const t = /^[\w.]+$/.test(val) ? val : T(); if (t !== val) out.push(`local ${t} = ${val}`);
  if (p.type === 'ArrayPattern') p.elements.forEach((e, i) => { if (!e) return; if (e.type === 'RestElement') assignPat(e.argument, `slice(${t}, ${i})`, out); else assignPat(e, `${t}[${i}]`, out); });
  else p.properties.forEach((q) => assignPat(q.value, t + (q.computed ? `[${E(q.key).x}]` : prop(q.key.name || q.key.value)), out));
}
const lits = (n) => n.type === 'Literal' || n.type === 'Identifier' || n.type === 'ThisExpression';
function list(ns) { const rs = ns.map((n) => E(n)); let last = -1; rs.forEach((r, i) => { if (r.pre.length) last = i; }); const pre = []; rs.forEach((r, i) => { pre.push(...r.pre); if (i < last && !(ns[i].type === 'Literal') && !r.pure) { const t = T(); pre.push(`local ${t} = ${r.x}`); r.x = t; } }); return { pre, xs: rs.map((r) => r.x), rs }; }
function lval(n) { if (n.type === 'Identifier') return R(id(n.name)); if (n.type === 'MemberExpression') { const o = E(n.object); const ox = lits(n.object) || n.object.type === 'MemberExpression' || n.object.type === 'CallExpression' || /^[\w.]+$/.test(o.x) ? o.x : `(${o.x})`; if (!n.computed) { if (n.property.name === 'length') return { len: ox, pre: o.pre, x: `${ox}.n` }; return R(ox + prop(n.property.name), 'any', o.pre); } const k = E(n.property); let pre = [...o.pre], b = ox; if (k.pre.length && !lits(n.object)) { const t = T(); pre.push(`local ${t} = ${ox}`); b = t; } pre.push(...k.pre); return R(`${b}[${k.x}]`, 'any', pre); } throw Error('lval ' + n.type); }
const cond = (n) => { // 조건으로 쓸 때
  if (n.type === 'LogicalExpression' && n.operator !== '??') { const a = cond(n.left), b = cond(n.right), op = n.operator === '&&' ? 'and' : 'or'; if (!b.pre.length) return R(`(${a.x} ${op} ${b.x})`, 'bool', a.pre); const t = T(); return R(t, 'bool', [...a.pre, `local ${t} = ${a.x}`, `if ${op === 'and' ? t : 'not ' + t} then`, ...b.pre, `${t} = ${b.x}`, 'end']); }
  if (n.type === 'UnaryExpression' && n.operator === '!') { const a = cond(n.argument); return R(`(not ${a.x})`, 'bool', a.pre); }
  const a = E(n); if (a.ty === 'bool') return a; if (a.ty === 'obj') return R('true', 'bool', a.pre); return R(a.ty === 'num' ? `TN(${a.x})` : `T(${a.x})`, 'bool', a.pre);
};
const NUMOP = new Set(['-', '*', '/', '%', '|', '&', '^', '<<', '>>', '>>>']);
function bin(op, a, b) { // a, b: R
  const x = a.x, y = b.x;
  switch (op) {
    case '===': case '==': return R(`(${x} == ${y})`, 'bool'); case '!==': case '!=': return R(`(${x} ~= ${y})`, 'bool');
    case '<': case '>': case '<=': case '>=': return a.ty === 'num' && b.ty === 'num' ? R(`(${x} ${op} ${y})`, 'bool') : op[0] === '<' ? R(`${op === '<' ? 'LT' : 'LE'}(${x}, ${y})`, 'bool') : R(`${op === '>' ? 'LT' : 'LE'}(${y}, ${x})`, 'bool');
    case '+': if (a.ty === 'str' || b.ty === 'str') return R(`(${a.ty === 'str' ? x : `S(${x})`} .. ${b.ty === 'str' ? y : `S(${y})`})`, 'str'); return R(`(${x} + ${y})`, a.ty === 'num' && b.ty === 'num' ? 'num' : 'any');
    case '**': return R(`Mpow(${x}, ${y})`, 'num'); case '-': case '*': case '/': return R(`(${x} ${op} ${y})`, 'num'); case '%': return R(`MOD(${x}, ${y})`, 'num');
    case '|': return y === '0' ? R(`I0(${x})`, 'num') : R(`BOR(${x}, ${y})`, 'num'); case '&': return R(`BAND(${x}, ${y})`, 'num'); case '^': return R(`BXOR(${x}, ${y})`, 'num'); case '<<': return R(`SHL(${x}, ${y})`, 'num'); case '>>': return R(`SAR(${x}, ${y})`, 'num'); case '>>>': return R(`SHR(${x}, ${y})`, 'num');
    case 'in': return R(`(${y}[${x}] ~= nil)`, 'bool'); case 'instanceof': return R(`(getmetatable(${x}) == ${y})`, 'bool');
  } throw Error('op ' + op);
}
const MATH1 = { floor: 'floor', ceil: 'ceil', abs: 'abs', sin: 'sin', cos: 'cos', sqrt: 'sqrt', exp: 'exp', pow: 'pow', atan2: 'atan2', log: 'log', tan: 'tan', acos: 'acos', asin: 'asin', atan: 'atan' };
function call(n) {
  const c = n.callee, spread = n.arguments.some((a) => a.type === 'SpreadElement'); let args;
  if (spread) { if (n.arguments.length === 1) { const a = E(n.arguments[0].argument); args = { pre: a.pre, xs: [`UNPACK(${a.x})`] }; } else { const a = arrLit(n.arguments); args = { pre: a.pre, xs: [`UNPACK(${a.x})`] }; } } else args = list(n.arguments);
  const A = args.xs.join(', ');
  if (c.type === 'MemberExpression' && !c.computed) {
    const m = c.property.name, ob = c.object;
    if (ob.type === 'Identifier' && !sc.find(ob.name)) {
      if (ob.name === 'Math') { const k = m === 'min' || m === 'max' ? (spread ? `M${m}V(${A})` : n.arguments.length === 2 ? `M${m}(${A})` : `M${m}V(${A})`) : MATH1[m] ? `M${m}(${A})` : `M${m}(${A})`; return R(k, 'num', args.pre); }
      if (ob.name === 'Object' || ob.name === 'Array' || ob.name === 'JSON' || ob.name === 'Number' || ob.name === 'String') return R(`${ob.name}_${m}(${A})`, m === 'isArray' || m === 'isFinite' ? 'bool' : m === 'keys' || m === 'entries' || m === 'values' || m === 'assign' || m === 'from' ? 'obj' : 'any', args.pre);
    }
    if (m === 'call') { const o = E(ob); return R(`${o.x}(${A})`, 'any', [...o.pre, ...args.pre]); }
    const o = E(ob); let ox = o.x; const pre = [...o.pre]; if (args.pre.length && !lits(ob)) { const t = T(); pre.push(`local ${t} = ${ox}`); ox = t; } pre.push(...args.pre);
    const own = ob.type === 'ThisExpression' || (ob.type === 'Identifier' && ['r', 'run', 'R0'].includes(ob.name));
    if (METHODS.has(m) && (own || !(ARR.has(m) || CTX.has(m) || (ob.type === 'Identifier' && ['K2', 'V', 'E', 'D', 'L', 'A', 'BA', 'S'].includes(ob.name))))) return R(`${/^[\w.\[\]]+$/.test(ox) ? ox : `(${ox})`}:${m}(${A})`, 'any', pre);
    if (CTX.has(m)) return R(`${/^[\w.\[\]"]+$/.test(ox) ? ox : `(${ox})`}:${m}(${A})`, 'any', pre);
    if (ARR.has(m)) { const ty = { some: 'bool', every: 'bool', includes: 'bool', has: 'bool', startsWith: 'bool', endsWith: 'bool', join: 'str', toFixed: 'str', padStart: 'str', toString: 'str', map: 'obj', filter: 'obj', slice: 'any', indexOf: 'num', push: 'num' }[m]; return R(`${m === 'delete' ? 'delete_' : m}(${ox}${A ? ', ' + A : ''})`, ty, pre); }
    return R(`${/^[\w.\[\]"]+$/.test(ox) ? ox : `(${ox})`}${prop(m)}(${A})`, 'any', pre);
  }
  if (c.type === 'Identifier' && !sc.find(c.name)) { if (c.name === 'parseInt') return R(`parseInt(${A})`, 'num', args.pre); if (c.name === 'String') return R(`S(${A})`, 'str', args.pre); if (c.name === 'Number') return R(`TONUM(${A})`, 'num', args.pre); if (c.name === 'isNaN') return R(`ISNAN(${A})`, 'bool', args.pre); }
  const f = E(c), fx = /^[\w.\[\]"]+$/.test(f.x) ? f.x : `(${f.x})`; return R(`${fx}(${A})`, 'any', [...f.pre, ...args.pre]);
}
function arrLit(els) {
  if (els.some((e) => e && e.type === 'SpreadElement')) { const pre = [], t = T(); pre.push(`local ${t} = ARR({}, 0)`); for (const e of els) { const r = E(e.type === 'SpreadElement' ? e.argument : e); pre.push(...r.pre, e.type === 'SpreadElement' ? `EXT(${t}, ${r.x})` : `PUSH(${t}, ${r.x})`); } return R(t, 'obj', pre); }
  const l = list(els.map((e) => e || { type: 'Identifier', name: 'undefined' })); const n = els.length; if (!n) return R('ARR({}, 0)', 'obj', l.pre); return R(`ARR({[0] = ${l.xs[0]}${n > 1 ? ', ' + l.xs.slice(1).map((x, i) => (i === n - 2 ? `(${x})` : x)).join(', ') : ''}}, ${n})`, 'obj', l.pre);
}
let kn = 0; const KEYS = [];
function E(n) {
  switch (n.type) {
    case 'Literal': if (n.regex) return R(`REGEX(${str(n.regex.pattern)}, ${str(n.regex.flags)})`, 'obj'); if (n.value === null) return R('nil', 'any', [], true); if (typeof n.value === 'string') return R(str(n.value), 'str', [], true); if (typeof n.value === 'number') return R(String(n.value), 'num', [], true); return R(String(n.value), 'bool', [], true);
    case 'Identifier': return R(id(n.name), (sc.find(n.name) || {}).ty);
    case 'ThisExpression': return R('self');
    case 'ParenthesizedExpression': return E(n.expression);
    case 'TemplateLiteral': { const l = list(n.expressions), o = []; n.quasis.forEach((q, i) => { if (q.value.cooked) o.push(str(q.value.cooked)); if (i < l.xs.length) o.push(l.rs[i].ty === 'str' ? l.xs[i] : `S(${l.xs[i]})`); }); return R(o.length > 1 ? `(${o.join(' .. ')})` : o[0] || '""', 'str', l.pre); }
    case 'ArrayExpression': return arrLit(n.elements);
    case 'ObjectExpression': {
      const pre = [], ps = [], keys = []; let dyn = n.properties.some((p) => p.type === 'SpreadElement' || p.computed); if (dyn) { const t = T(); pre.push(`local ${t} = OBJ({}, nil)`); for (const p of n.properties) { if (p.type === 'SpreadElement') { const r = E(p.argument); pre.push(...r.pre, `Object_assign(${t}, ${r.x})`); continue; } const k = p.computed ? E(p.key) : R(str(p.key.name !== undefined ? p.key.name : p.key.value)); const v = E(p.value); pre.push(...k.pre, ...v.pre, `${t}[${k.x}] = ${v.x}`); } return R(t, 'obj', pre); }
      const l = list(n.properties.map((p) => p.value)); n.properties.forEach((p, i) => { let k = p.key.name !== undefined ? p.key.name : p.key.value; const num = typeof k === 'number'; keys.push(num ? k : str(k)); ps.push(`${num ? `[${k}]` : /^[A-Za-z_]\w*$/.test(k) && !KW.has(k) ? k : `[${str(k)}]`} = ${l.xs[i]}`); });
      if (!ps.length) return R('OBJ({}, nil)', 'obj', l.pre); const s = keys.join(', '); let ki = KEYS.indexOf(s); if (ki < 0) { KEYS.push(s); ki = KEYS.length - 1; } return R(`OBJ({${ps.join(', ')}}, _K[${ki + 1}])`, 'obj', l.pre); }
    case 'FunctionExpression': case 'ArrowFunctionExpression': return R(fn(n), 'obj', [], true);
    case 'UnaryExpression': { if (n.operator === '!') return cond(n); if (n.operator === 'delete') { const l = lval(n.argument); return R('true', 'bool', [...l.pre, `${l.x} = nil`]); } const a = E(n.argument); if (n.operator === '-') return R(`(-${a.x})`, 'num', a.pre, a.pure); if (n.operator === '+') return R(`TONUM(${a.x})`, 'num', a.pre); if (n.operator === 'typeof') return R(`TYPEOF(${a.x})`, 'str', a.pre); if (n.operator === '~') return R(`BNOT(${a.x})`, 'num', a.pre); if (n.operator === 'void') return R('nil', 'any', a.pre); throw Error(n.operator); }
    case 'BinaryExpression': { const l = list([n.left, n.right]); const r = bin(n.operator, { x: l.xs[0], ty: l.rs[0].ty }, { x: l.xs[1], ty: l.rs[1].ty }); r.pre = l.pre; return r; }
    case 'LogicalExpression': {
      const a = E(n.left), b = E(n.right), op = n.operator; if (a.ty === 'bool' && !b.pre.length && op !== '??') return R(`(${a.x} ${op === '&&' ? 'and' : 'or'} ${b.x})`, b.ty === 'bool' ? 'bool' : 'any', a.pre);
      if (op === '||' && (n.right.type === 'Literal')) return R(`OR(${a.x}, ${b.x})`, a.ty === b.ty ? a.ty : 'any', a.pre);
      const t = T(), c = op === '??' ? `${t} == nil` : op === '&&' ? (a.ty === 'bool' ? t : `T(${t})`) : a.ty === 'bool' ? `not ${t}` : `not T(${t})`; return R(t, a.ty === b.ty ? a.ty : 'any', [...a.pre, `local ${t} = ${a.x}`, `if ${c} then`, ...b.pre, `${t} = ${b.x}`, 'end']); }
    case 'ConditionalExpression': { const c = cond(n.test), a = E(n.consequent), b = E(n.alternate), ty = a.ty === b.ty ? a.ty : 'any'; if (!a.pre.length && !b.pre.length && (a.ty === 'num' || a.ty === 'str' || a.ty === 'obj')) return R(`(${c.x} and ${a.x} or ${b.x})`, ty, c.pre); const t = T(); return R(t, ty, [...c.pre, `local ${t}`, `if ${c.x} then`, ...a.pre, `${t} = ${a.x}`, 'else', ...b.pre, `${t} = ${b.x}`, 'end']); }
    case 'SequenceExpression': { const pre = []; n.expressions.slice(0, -1).forEach((e) => stmtE(e, pre)); const l = E(n.expressions[n.expressions.length - 1]); return R(l.x, l.ty, [...pre, ...l.pre]); }
    case 'AssignmentExpression': { const pre = []; if (n.left.type === 'ArrayPattern' || n.left.type === 'ObjectPattern') { const r = E(n.right), t = T(); pre.push(...r.pre, `local ${t} = ${r.x}`); assignPat(n.left, t, pre); return R(t, 'any', pre); } const l = asg(n, pre); const t = T(); pre.push(`local ${t} = ${l}`); return R(t, 'any', pre); }
    case 'UpdateExpression': { const l = lval(n.argument), t = T(), pre = [...l.pre], o = n.operator[0]; if (n.prefix) { pre.push(`${l.x} = ${l.x} ${o} 1`, `local ${t} = ${l.x}`); } else pre.push(`local ${t} = ${l.x}`, `${l.x} = ${t} ${o} 1`); return R(t, 'num', pre); }
    case 'MemberExpression': { if (!n.computed && n.object.type === 'Identifier' && n.object.name === 'Math' && !sc.find('Math')) return n.property.name === 'PI' ? R('math.pi', 'num', [], true) : R('M' + n.property.name, 'obj', [], true); if (!n.computed && n.property.name === 'length') { const o = E(n.object); return R(`LEN(${o.x})`, 'num', o.pre); } if (n.optional) { const o = E(n.object), t = T(); return R(`${t}`, 'any', [...o.pre, `local ${t} = ${o.x}`, `if ${t} ~= nil then ${t} = ${t}${n.computed ? `[${E(n.property).x}]` : prop(n.property.name)} end`]); } const l = lval(n); const x = l.x; return R(/^[\w.(]/.test(x) ? x : `(${x})`, 'any', l.pre); }
    case 'ChainExpression': return E(n.expression);
    case 'CallExpression': return call(n);
    case 'NewExpression': { const l = list(n.arguments); if (n.callee.type === 'Identifier' && !sc.find(n.callee.name)) return R(`New${n.callee.name}(${l.xs.join(', ')})`, 'obj', l.pre); return R(`NEW(${E(n.callee).x}${l.xs.length ? ', ' + l.xs.join(', ') : ''})`, 'obj', l.pre); }
  } throw Error('식 ' + n.type + ' ' + n.loc.start.line);
}
function asg(n, pre) { // 단순 대입. 왼쪽 식을 돌려준다
  const l = lval(n.left); let lx = l.x; pre.push(...l.pre);
  if (n.operator === '=') { const r = E(n.right); pre.push(...r.pre, l.len ? `SETLEN(${l.len}, ${r.x})` : `${lx} = ${r.x}`); return lx; }
  if (n.left.type === 'MemberExpression' && n.left.object.type !== 'Identifier' && n.left.object.type !== 'ThisExpression' && /[(:]/.test(lx)) { const o = E(n.left.object), t = T(); pre.push(...o.pre, `local ${t} = ${o.x}`); lx = n.left.computed ? `${t}[${E(n.left.property).x}]` : t + prop(n.left.property.name); }
  const r = E(n.right), op = n.operator.slice(0, -1); if (op === '||' || op === '&&' || op === '??') { pre.push(`if ${op === '||' ? 'not ' : ''}T(${lx}) then`, ...r.pre, `${lx} = ${r.x}`, 'end'); return lx; }
  pre.push(...r.pre, `${lx} = ${bin(op, { x: lx, ty: (n.left.type === 'Identifier' && (sc.find(n.left.name) || {}).ty) || 'any' }, r).x}`); return lx;
}
function stmtE(e, out) { // 값을 쓰지 않는 식
  if (e.type === 'ParenthesizedExpression') return stmtE(e.expression, out);
  if (e.type === 'AssignmentExpression') { if (e.left.type === 'ArrayPattern' || e.left.type === 'ObjectPattern') { E(e).pre.forEach((x) => out.push(x)); return; } if (e.operator === '=' && e.right.type === 'AssignmentExpression' && e.right.operator === '=') { const pre = []; const r = E(e.right); pre.push(...r.pre); const l = lval(e.left); pre.push(...l.pre, `${l.x} = ${r.x}`); out.push(...pre); return; } asg(e, out); return; }
  if (e.type === 'UpdateExpression') { const l = lval(e.argument); out.push(...l.pre, `${l.x} = ${l.x} ${e.operator[0]} 1`); return; }
  if (e.type === 'SequenceExpression') { e.expressions.forEach((q) => stmtE(q, out)); return; }
  if (e.type === 'LogicalExpression') { const c = cond(e.left); out.push(...c.pre, `if ${e.operator === '&&' ? c.x : 'not ' + c.x} then`); stmtE(e.right, out); out.push('end'); return; }
  if (e.type === 'ConditionalExpression') { const c = cond(e.test); out.push(...c.pre, `if ${c.x} then`); stmtE(e.consequent, out); out.push('else'); stmtE(e.alternate, out); out.push('end'); return; }
  const r = E(e); out.push(...r.pre); if (e.type === 'CallExpression' || e.type === 'NewExpression') out.push(/^[A-Za-z_]/.test(r.x) ? r.x : `local _ = ${r.x}`); else if (!/^\w+$/.test(r.x)) out.push(`local _ = ${r.x}`);
}
let labels = []; let ln = 0;
function declNames(body) { const o = []; for (const s of body) { if (s.type === 'VariableDeclaration') s.declarations.forEach((d) => patNames(d.id).forEach((x) => o.push([x, s.kind === 'const' && d.id.type === 'Identifier' && d.init ? ty0(d.init) : 'any']))); else if (s.type === 'FunctionDeclaration' || s.type === 'ClassDeclaration') o.push([s.id.name, 'any']); } return o; }
function ty0(n) { if (n.type === 'TemplateLiteral') return 'str'; if (n.type === 'Literal') return typeof n.value === 'string' ? 'str' : typeof n.value === 'number' ? 'num' : 'any'; if (n.type === 'BinaryExpression' && NUMOP.has(n.operator)) return 'num'; if (n.type === 'BinaryExpression' && /[<>=!]/.test(n.operator)) return 'bool'; if (n.type === 'UnaryExpression' && n.operator === '-') return 'num'; if (n.type === 'UnaryExpression' && n.operator === '!') return 'bool'; if (n.type === 'CallExpression' && n.callee.type === 'MemberExpression' && n.callee.object.name === 'Math') return 'num'; return 'any'; }
function block(body, out, mod, sameScope) { // 이름을 먼저 선언
  if (!sameScope) sc = new Scope(sc, mod); const ds = declNames(body); const names = [...new Set(ds.map((d) => d[0]))]; ds.forEach(([x, t]) => sc.add(x, t)); if (names.length && !mod) for (let i = 0; i < names.length; i += 30) out.push('local ' + names.slice(i, i + 30).map(nm).join(', '));
  for (const s of body) if (s.type === 'FunctionDeclaration') out.push(`${id(s.id.name)} = ${fn(s)}`); let dead = false; for (const s of body) if (s.type !== 'FunctionDeclaration' && !dead) { stmt(s, out); if (/^(Return|Break|Continue|Throw)/.test(s.type)) dead = true; } if (!sameScope) sc = sc.p; }
const wrap = (o) => { if (o.length > 1 && o.some((x) => /^local _t/.test(x))) return ['do', ...o, 'end']; return o; };
// Lua 5.1 에는 goto 가 없다. 뛰는 자리는 표시만 해 두고, 묶음이 끝날 때 repeat … until true 와 깃발로 푼다
const J = (k) => `\x01${k}\x01`; let jn = 0;
function wrapJ(out, at, own) { // out[at] 'do' 부터 끝까지가 한 묶음
  const body = out.slice(at).join('\n'); if (!body.includes(J(own))) return; out.length = at; const fl = new Map(); const b = body.replace(/\x01(\w+)\x01/g, (_, k) => { if (k === own) return 'do break end'; if (!fl.has(k)) fl.set(k, '_j' + ++jn); return `do ${fl.get(k)} = true break end`; });
  for (const f of fl.values()) out.push(`local ${f}`); out.push('repeat', b, 'until true'); for (const [k, f] of fl) out.push(`if ${f} then`, J(k), 'end');
}
function loopBody(s, out, l) { const at = out.length, q = { loop: 1, cont: 'c' + l, brk: 'b' + l }; labels.push(q); out.push('do'); if (s.type === 'BlockStatement') block(s.body, out); else stmt(s, out); out.push('end'); labels.pop(); wrapJ(out, at, q.cont); for (let i = at; i < out.length; i++) out[i] = out[i].split(J(q.brk)).join('do break end'); return q; }
function stmt(s, out) {
  switch (s.type) {
    case 'EmptyStatement': return;
    case 'ExpressionStatement': { if (s.directive) return; const o = []; stmtE(s.expression, o); out.push(...wrap(o)); return; }
    case 'VariableDeclaration': for (const d of s.declarations) { if (!d.init) { if (d.id.type === 'Identifier' && !sc.find(d.id.name).mod) out.push(`${id(d.id.name)} = nil`); continue; } const o = []; if (d.id.type === 'Identifier') { const r = E(d.init); o.push(...r.pre, `${id(d.id.name)} = ${r.x}`); } else { const r = E(d.init); o.push(...r.pre); assignPat(d.id, r.x, o); } out.push(...wrap(o)); } return;
    case 'BlockStatement': out.push('do'); block(s.body, out); out.push('end'); return;
    case 'IfStatement': { const c = cond(s.test), w = c.pre.length; if (w) out.push('do'); out.push(...c.pre, `if ${c.x} then`); s.consequent.type === 'BlockStatement' ? block(s.consequent.body, out) : stmt(s.consequent, out); if (s.alternate) { out.push('else'); s.alternate.type === 'BlockStatement' ? block(s.alternate.body, out) : stmt(s.alternate, out); } out.push('end'); if (w) out.push('end'); return; }
    case 'ReturnStatement': { if (tryD) { const r = s.argument ? E(s.argument) : R('nil'); out.push('do', ...r.pre, `return RET, ${r.x}`, 'end'); return; } if (!s.argument) { out.push('do return end'); return; } const r = E(s.argument); out.push('do', ...r.pre, `return ${r.x}`, 'end'); return; }
    case 'ForStatement': {
      sc = new Scope(sc); const l = 'c' + ++ln; out.push('do'); if (s.init) { if (s.init.type === 'VariableDeclaration') { const ds = declNames([s.init]); ds.forEach(([x]) => sc.add(x)); out.push('local ' + ds.map((d) => nm(d[0])).join(', ')); stmt(s.init, out); } else stmt({ type: 'ExpressionStatement', expression: s.init }, out); }
      out.push('while true do'); if (s.test) { const c = cond(s.test); if (c.pre.length) out.push('do', ...c.pre, `if not ${c.x} then break end`, 'end'); else out.push(`if not ${c.x} then break end`); }
      const vars = s.init && s.init.type === 'VariableDeclaration' ? declNames([s.init]).map((d) => d[0]) : []; let cap = []; walk(s.body, (n) => { if (/Function/.test(n.type)) { walk(n, (m) => { if (m.type === 'Identifier' && vars.includes(m.name)) cap.push(m.name); }); return false; } }); cap = [...new Set(cap)]; let mut = false; walk(s.body, (n) => { if (n.type === 'AssignmentExpression' && cap.includes(n.left.name)) mut = true; });
      if (cap.length && !mut) { out.push('do', ...cap.map((c) => `local ${nm(c)} = ${nm(c)}`)); loopBody(s.body, out, l); out.push('end'); } else loopBody(s.body, out, l); if (s.update) { const o = []; stmtE(s.update, o); out.push(...wrap(o)); } out.push('end', 'end'); sc = sc.p; return; }
    case 'WhileStatement': { const l = 'c' + ++ln; out.push('while true do'); const c = cond(s.test); if (c.pre.length) out.push('do', ...c.pre, `if not ${c.x} then break end`, 'end'); else out.push(`if not ${c.x} then break end`); loopBody(s.body, out, l); out.push('end'); return; }
    case 'DoWhileStatement': { const l = 'c' + ++ln; out.push('while true do'); loopBody(s.body, out, l); const c = cond(s.test); out.push('do', ...c.pre, `if not ${c.x} then break end`, 'end', 'end'); return; }
    case 'ForInStatement': { const l = 'c' + ++ln, a = T(), i = T(), r = E(s.right); out.push('do', ...r.pre, `local ${a} = Object_keys(${r.x})`, `for ${i} = 0, ${a}.n - 1 do`); sc = new Scope(sc); const v = s.left.declarations[0].id.name; sc.add(v); out.push(`local ${nm(v)} = ${a}[${i}]`); loopBody(s.body, out, l); sc = sc.p; out.push('end', 'end'); return; }
    case 'ForOfStatement': { const l = 'c' + ++ln, a = T(), i = T(), r = E(s.right); out.push('do', ...r.pre, `local ${a}, ${i} = ITER(${r.x}), 0`, `while ${i} < ${a}.n do`); sc = new Scope(sc); const p = s.left.type === 'VariableDeclaration' ? s.left.declarations[0].id : s.left; if (s.left.type === 'VariableDeclaration') { const ns = patNames(p); ns.forEach((x) => sc.add(x)); out.push('local ' + ns.map(nm).join(', ')); } assignPat(p, `${a}[${i}]`, out); out.push(`${i} = ${i} + 1`); loopBody(s.body, out, l); sc = sc.p; out.push('end', 'end'); return; }
    case 'BreakStatement': { const q = labels[labels.length - 1]; out.push(J(q.sw || q.brk)); return; }
    case 'ContinueStatement': { for (let i = labels.length - 1; i >= 0; i--) if (labels[i].loop) { out.push(J(labels[i].cont)); return; } throw Error('continue'); }
    case 'SwitchStatement': { const l = 's' + ++ln, r = E(s.discriminant), t = T(), hit = T(); const at0 = out.length; labels.push({ sw: l }); out.push('do', ...r.pre, `local ${t} = ${r.x}`); // 떨어지는 갈래는 뒤 갈래의 문장을 이어 붙인다
      sc = new Scope(sc); const all = s.cases.flatMap((c) => c.consequent), ds = declNames(all); if (ds.length) { ds.forEach(([x, y]) => sc.add(x, y)); out.push('local ' + ds.map((d) => nm(d[0])).join(', ')); }
      const ends = (b) => { const z = b[b.length - 1]; if (!z) return false; if (z.type === 'BlockStatement') return ends(z.body); return /^(Break|Return|Continue)/.test(z.type); }; let tests = [], def = null; const ord = []; s.cases.forEach((c, i) => { let isD = false; if (c.test) tests.push(c.test); else def = i; if (!c.consequent.length) return; let body = []; for (let j = i; j < s.cases.length; j++) { body = body.concat(s.cases[j].consequent); if (ends(s.cases[j].consequent)) break; } ord.push({ tests, body, d: tests.length === 0 || (def === i) }); tests = []; });
      let first = true; const dd = ord.find((o) => o.d); for (const o of ord.filter((q) => !q.d)) { out.push(`${first ? 'if' : 'elseif'} ${o.tests.map((x) => `${t} == ${E(x).x}`).join(' or ')} then`); first = false; swBody(o.body, out); } if (dd) { if (!first) out.push('else'); else out.push('do'); swBody(dd.body, out); } if (!first || dd) out.push('end'); out.push('end'); sc = sc.p; labels.pop(); wrapJ(out, at0, l); return; }
    case 'TryStatement': { const a = T(), b = T(), c = T(); const o = []; tryD++; const L = labels; labels = []; block(s.block.body, o); tryD--; labels = L; out.push('do', `local ${a}, ${b}, ${c} = pcall(function()`, ...o, 'end)', `if ${a} and ${b} == RET then ${tryD ? `return RET, ${c}` : `return ${c}`} end`, `if not ${a} then`); if (s.handler) { sc = new Scope(sc); if (s.handler.param) { sc.add(s.handler.param.name); out.push(`local ${nm(s.handler.param.name)} = ${b}`); } block(s.handler.body.body, out); sc = sc.p; } out.push('end', 'end'); return; }
    case 'ThrowStatement': out.push(`error(${E(s.argument).x})`); return;
    case 'ClassDeclaration': { const c = id(s.id.name); out.push(`${c} = CLASS()`); for (const m of s.body.body) out.push(`${c}${prop(m.key.name)} = ${fn(m.value, true)}`); return; }
    case 'FunctionDeclaration': out.push(`${id(s.id.name)} = ${fn(s)}`); return;
  } throw Error('문장 ' + s.type + ' ' + s.loc.start.line);
}
function swBody(b, out) { let dead = false; for (const s of b) { if (dead) break; stmt(s, out); if (/^(Return|Break|Continue)/.test(s.type)) dead = true; } }
let tryD = 0;
function fn(n, self) {
  const o = [], L = labels, td = tryD; labels = []; tryD = 0; sc = new Scope(sc); const S0 = self || n.selfy || (n.type === 'FunctionExpression' && usesThis(n)), ps = S0 ? ['self'] : []; const pre = [];
  for (const p of n.params) { if (p.type === 'Identifier') { sc.add(p.name); ps.push(nm(p.name)); } else if (p.type === 'RestElement') { sc.add(p.argument.name); ps.push('...'); pre.push(`local ${nm(p.argument.name)} = PACK(...)`); } else { patNames(p).forEach((x) => sc.add(x)); if (p.type === 'AssignmentPattern' && p.left.type === 'Identifier') { ps.push(nm(p.left.name)); const d = E(p.right); pre.push(`if ${nm(p.left.name)} == nil then`, ...d.pre, `${nm(p.left.name)} = ${d.x}`, 'end'); } else { const t = T(); ps.push(t); pre.push('local ' + patNames(p).map(nm).join(', ')); assignPat(p, t, pre); } } }
  if (n.body.type === 'BlockStatement') block(n.body.body, o); else if (n.expression && ['AssignmentExpression', 'UpdateExpression', 'SequenceExpression'].includes(n.body.type) && false) stmtE(n.body, o); else { const r = E(n.body); o.push(...r.pre, `return ${r.x}`); }
  sc = sc.p; labels = L; tryD = td; return `function(${ps.join(', ')})\n${[...pre, ...o].join('\n')}\nend`;
}
// 파일 전체는 (function (root) { … })(…) 꼴이다
const iife = ast.body.find((s) => s.type === 'ExpressionStatement' && s.expression.type === 'CallExpression').expression.callee; sc = new Scope(null); sc.add('root'); const out = []; block(iife.body.body, out, true);
fs.writeFileSync(process.argv[3], `-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다\nrequire('js')\nlocal root = ROOT\nlocal _M = {}\nlocal _K = {\n${KEYS.map((k) => `KEYS({${k}})`).join(',\n')}\n}\n${out.join('\n')}\nreturn _M\n`); console.log(process.argv[3], out.length, [...METHODS].length); if (process.argv[5]) fs.writeFileSync(process.argv[5], [...METHODS].join(','));
