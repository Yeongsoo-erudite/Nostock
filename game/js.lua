-- 자바스크립트와 같은 뜻으로 셈하도록 돕는 도구
if ROOT then return end
ROOT = {}
local bit, floor, fmod = require('bits'), math.floor, math.fmod
local rawset, rawget, type, getmetatable, setmetatable = rawset, rawget, type, getmetatable, setmetatable
NaN = 0/0; RET = {}
local AK, XK = {}, {} -- 만들 때 정해진 열쇠 순서, 나중에 붙은 열쇠
local ARRM, OBJM, MAPM, SETM = {}, {}, {}, {}
ARRM.__newindex = function(t, k, v) if type(k) == 'number' and k >= rawget(t, 'n') then rawset(t, 'n', k + 1) end rawset(t, k, v) end
function ARR(t, n) t.n = n return setmetatable(t, ARRM) end
OBJM.__newindex = function(t, k, v) if v == nil then return end local x = rawget(t, XK) if not x then x = {} rawset(t, XK, x) end x[#x + 1] = k rawset(t, k, v) end
function KEYS(t) return t end
function OBJ(t, keys) t[AK] = keys return setmetatable(t, OBJM) end
function isArr(a) return getmetatable(a) == ARRM end
local isArr = isArr
function T(x) return x ~= nil and x ~= false and x ~= 0 and x ~= '' and x == x end
function TN(x) return x ~= 0 and x == x and x ~= nil and x ~= false and x ~= '' end
local T = T
function OR(a, b) if T(a) then return a end return b end
local function numstr(x) if x ~= x then return 'NaN' end if x == math.huge then return 'Infinity' elseif x == -math.huge then return '-Infinity' end if x == floor(x) and x < 1e21 and x > -1e21 then return string.format('%.0f', x == 0 and 0 or x) end for p = 14, 17 do local s = string.format('%.' .. p .. 'g', x) if tonumber(s) == x then return s end end end
function S(x) local t = type(x) if t == 'string' then return x elseif t == 'number' then return numstr(x) elseif x == nil then return 'undefined' elseif t == 'boolean' then return tostring(x) elseif isArr(x) then return join(x, ',') end return '[object]' end
local S = S
local function num(x) local t = type(x) if t == 'number' then return x elseif x == nil then return NaN elseif x == true then return 1 elseif x == false then return 0 elseif t == 'string' then if x == '' then return 0 end return tonumber(x) or NaN end return NaN end
TONUM = num
function ISNAN(x) x = num(x) return x ~= x end
-- 수가 아닌 것이 섞인 셈
do
  local add = function(a, b) if type(a) == 'string' or type(b) == 'string' then return S(a) .. S(b) end return num(a) + num(b) end
  local lt, le = function(a, b) if type(a) == 'string' and type(b) == 'string' then return a < b end return num(a) < num(b) end, function(a, b) return num(a) <= num(b) end
  local mt = { __add = add, __sub = function(a, b) return num(a) - num(b) end, __mul = function(a, b) return num(a) * num(b) end, __div = function(a, b) return num(a) / num(b) end, __unm = function(a) return -num(a) end, __lt = lt, __le = le }
  debug.setmetatable(nil, mt) debug.setmetatable(true, mt) debug.setmetatable(0, mt)
  local sm = getmetatable('') for k, v in pairs(mt) do sm[k] = v end sm.__index = function(s, k) if type(k) == 'number' then local q = string.sub(s, k + 1, k + 1) if q ~= '' then return q end return nil end return string[k] end
end
function LT(a, b) if type(a) == 'number' and type(b) == 'number' then return a < b end if type(a) == 'string' and type(b) == 'string' then return a < b end return num(a) < num(b) end
function LE(a, b) if type(a) == 'number' and type(b) == 'number' then return a <= b end if type(a) == 'string' and type(b) == 'string' then return a <= b end return num(a) <= num(b) end
function MOD(a, b) return fmod(num(a), num(b)) end
local function i32(x) if type(x) ~= 'number' then x = num(x) end if x ~= x or x == math.huge or x == -math.huge then return 0 end if x >= 0 then x = floor(x) else x = -floor(-x) end return bit.tobit(x % 4294967296) end
I0 = i32
function BOR(a, b) return bit.bor(i32(a), i32(b)) end function BAND(a, b) return bit.band(i32(a), i32(b)) end function BXOR(a, b) return bit.bxor(i32(a), i32(b)) end function BNOT(a) return bit.bnot(i32(a)) end
function SHL(a, b) return bit.lshift(i32(a), i32(b)) end function SAR(a, b) return bit.arshift(i32(a), i32(b)) end function SHR(a, b) return bit.rshift(i32(a), i32(b)) % 4294967296 end
function Mimul(a, b) a, b = i32(a) % 4294967296, i32(b) % 4294967296 local ah, al = floor(a / 65536), a % 65536 return bit.tobit((((ah * b) % 65536) * 65536 + al * b) % 4294967296) end
Mfloor, Mabs, Msin, Mcos, Msqrt, Mexp, Mpow, Matan2, Mlog, Mtan, Macos, Masin, Matan = floor, math.abs, math.sin, math.cos, math.sqrt, math.exp, function(a, b) return num(a) ^ num(b) end, math.atan2, math.log, math.tan, math.acos, math.asin, math.atan
function Mceil(x) return -floor(-x) end function Mround(x) return floor(x + 0.5) end function Mhypot(a, b) return math.sqrt(a * a + b * b) end function Msign(x) if x > 0 then return 1 elseif x < 0 then return -1 end return x end function Mtrunc(x) if x < 0 then return -floor(-x) end return floor(x) end
Mrandom = function() return love.math.random() end
function Mmin(a, b) a, b = num(a), num(b) if a ~= a or b ~= b then return NaN end if a < b then return a end return b end
function Mmax(a, b) a, b = num(a), num(b) if a ~= a or b ~= b then return NaN end if a > b then return a end return b end
function MminV(...) local r = math.huge for i = 1, select('#', ...) do r = Mmin(r, (select(i, ...))) end return r end
function MmaxV(...) local r = -math.huge for i = 1, select('#', ...) do r = Mmax(r, (select(i, ...))) end return r end
function LEN(x) local t = type(x) if t == 'table' then return rawget(x, 'n') or x.length elseif t == 'string' then return utf8len(x) end error('길이가 없다: ' .. t, 2) end
local utf8 = require('utf8') function utf8len(s) return utf8.len(s) or #s end
function SETLEN(a, n) for i = n, a.n - 1 do rawset(a, i, nil) end rawset(a, 'n', n) end
function PUSH(a, v) local n = rawget(a, 'n') rawset(a, n, v) rawset(a, 'n', n + 1) end
local PUSH = PUSH
function EXT(a, b) b = ITER(b) for i = 0, b.n - 1 do PUSH(a, b[i]) end end
function PACK(...) local r = ARR({}, 0) for i = 1, select('#', ...) do PUSH(r, (select(i, ...))) end return r end
function UNPACK(a) a = ITER(a) return unpack(a, 0, a.n - 1) end
function CLASS() local c = {} c.__index = c c.prototype = c return c end
function NEW(c, ...) local o = setmetatable({}, c) if c.constructor then c.constructor(o, ...) end return o end
function TYPEOF(x) local t = type(x) if t == 'nil' then return 'undefined' elseif t == 'table' then return 'object' end return t end
-- 열쇠 순서
local function keysOf(o)
  local r, c = {}, 0 if isArr(o) then for i = 0, o.n - 1 do if o[i] ~= nil then c = c + 1 r[c] = i end end return r, c end
  if type(o) ~= 'table' then return r, 0 end
  local a, x = rawget(o, AK), rawget(o, XK) if a then for i = 1, #a do if rawget(o, a[i]) ~= nil then c = c + 1 r[c] = a[i] end end end
  if x then local seen = {} for i = 1, c do seen[r[i]] = true end local clean, m = {}, 0 for i = 1, #x do local k = x[i] if not seen[k] and rawget(o, k) ~= nil then seen[k] = true c = c + 1 r[c] = k m = m + 1 clean[m] = k end end rawset(o, XK, clean) end
  if not a and not x and getmetatable(o) ~= OBJM then for k in pairs(o) do if k ~= AK and k ~= XK and k ~= 'n' then c = c + 1 r[c] = k end end table.sort(r, function(p, q) return tostring(p) < tostring(q) end) end
  local nn = false for i = 1, c do if type(r[i]) == 'number' then nn = true break end end if nn then local A, B = {}, {} for i = 1, c do if type(r[i]) == 'number' then A[#A + 1] = r[i] else B[#B + 1] = r[i] end end table.sort(A) for i = 1, #B do A[#A + 1] = B[i] end r = A end
  return r, c
end
function Object_keys(o) local k, c = keysOf(o) local r = {} for i = 1, c do r[i - 1] = k[i] end return ARR(r, c) end
function Object_values(o) local k, c = keysOf(o) local r = {} for i = 1, c do r[i - 1] = o[k[i]] end return ARR(r, c) end
function Object_entries(o) local k, c = keysOf(o) local r = {} for i = 1, c do r[i - 1] = ARR({ [0] = k[i], o[k[i]] }, 2) end return ARR(r, c) end
function Object_fromEntries(a) local o = OBJ({}, nil) a = ITER(a) for i = 0, a.n - 1 do o[a[i][0]] = a[i][1] end return o end
function Object_assign(t, ...) for i = 1, select('#', ...) do local s = select(i, ...) if s ~= nil then local k, c = keysOf(s) for j = 1, c do t[k[j]] = s[k[j]] end end end return t end
function Array_isArray(a) return isArr(a) end
function Array_from(a, f) local n = type(a) == 'table' and (rawget(a, 'n') or a.length) or 0 local it = getmetatable(a) and getmetatable(a) ~= OBJM if it then a = ITER(a) n = a.n end local r = ARR({}, 0) for i = 0, n - 1 do local v = it and a[i] or nil if f then v = f(v, i) end PUSH(r, v) end return r end
function Number_isFinite(x) return type(x) == 'number' and x == x and x ~= math.huge and x ~= -math.huge end
function parseInt(s, b) if type(s) == 'number' then return Mtrunc(s) end if b == 16 then return tonumber(s:match('^%s*(%x+)') or 'z', 16) or NaN end return tonumber(s:match('^%s*(-?%d+)') or 'z') or NaN end
-- 모음
function NewMap() return setmetatable({ k = {}, v = {}, i = {}, c = 0, top = 0 }, MAPM) end
function NewSet(a) local s = setmetatable({ k = {}, i = {}, c = 0, top = 0 }, SETM) if a then a = ITER(a) for q = 0, a.n - 1 do add(s, a[q]) end end return s end
MAPM.__index = function(t, k) if k == 'size' then return rawget(t, 'c') end end SETM.__index = MAPM.__index
function has(s, k) return s.i[k] ~= nil end function get(m, k) local i = m.i[k] return i and m.v[i] end
function set(m, k, v) local i = m.i[k] if not i then i = m.top + 1 m.top = i m.i[k] = i m.k[i] = k m.c = m.c + 1 end m.v[i] = v return m end
function add(s, k) if not s.i[k] then local i = s.top + 1 s.top = i s.i[k] = i s.k[i] = k s.c = s.c + 1 end return s end
function delete_(s, k) local i = s.i[k] if not i then return false end s.i[k] = nil s.k[i] = nil if s.v then s.v[i] = nil end s.c = s.c - 1 return true end
function clear(s) s.k, s.i, s.c, s.top = {}, {}, 0, 0 if s.v then s.v = {} end end
function ITER(a) local m = getmetatable(a) if m == ARRM then return a end if m == MAPM then local r = ARR({}, 0) for i = 1, a.top do if a.k[i] ~= nil then PUSH(r, ARR({ [0] = a.k[i], a.v[i] }, 2)) end end return r elseif m == SETM then local r = ARR({}, 0) for i = 1, a.top do if a.k[i] ~= nil then PUSH(r, a.k[i]) end end return r end if type(a) == 'string' then return split(a, '') end error('돌 수 없는 값 ' .. tostring(a), 2) end
-- 배열
function map(a, f) local r, n = {}, a.n for i = 0, n - 1 do r[i] = f(a[i], i, a) end return ARR(r, n) end
function filter(a, f) local r, c = {}, 0 for i = 0, a.n - 1 do local v = a[i] if T(f(v, i, a)) then r[c] = v c = c + 1 end end return ARR(r, c) end
function forEach(a, f) if a.n then local i = 0 while i < a.n do f(a[i], i, a) i = i + 1 end else a = ITER(a) for i = 0, a.n - 1 do f(a[i], i) end end end
function some(a, f) for i = 0, a.n - 1 do if T(f(a[i], i, a)) then return true end end return false end
function every(a, f) for i = 0, a.n - 1 do if not T(f(a[i], i, a)) then return false end end return true end
function find(a, f) for i = 0, a.n - 1 do local v = a[i] if T(f(v, i, a)) then return v end end return nil end
function findIndex(a, f) for i = 0, a.n - 1 do if T(f(a[i], i, a)) then return i end end return -1 end
function reduce(a, f, s) for i = 0, a.n - 1 do s = f(s, a[i], i, a) end return s end
function push(a, ...) for i = 1, select('#', ...) do PUSH(a, (select(i, ...))) end return a.n end
function pop(a) local n = a.n if n == 0 then return nil end local v = a[n - 1] rawset(a, n - 1, nil) rawset(a, 'n', n - 1) return v end
function shift(a) local n = a.n if n == 0 then return nil end local v = a[0] for i = 1, n - 1 do rawset(a, i - 1, a[i]) end rawset(a, n - 1, nil) rawset(a, 'n', n - 1) return v end
function unshift(a, v) for i = a.n, 1, -1 do rawset(a, i, a[i - 1]) end rawset(a, 0, v) rawset(a, 'n', a.n + 1) return a.n end
function slice(a, s, e) if type(a) == 'string' then local L = utf8len(a) s = s or 0 e = e or L if s < 0 then s = math.max(0, L + s) end if e < 0 then e = L + e end if e > L then e = L end if e <= s then return '' end return a:sub(utf8.offset(a, s + 1), utf8.offset(a, e + 1) - 1) end local n = a.n s = s or 0 e = e or n if s < 0 then s = math.max(0, n + s) end if e < 0 then e = n + e end if e > n then e = n end local r, c = {}, 0 for i = s, e - 1 do r[c] = a[i] c = c + 1 end return ARR(r, c) end
function splice(a, s, d, ...) local n = a.n if s < 0 then s = math.max(0, n + s) end if s > n then s = n end d = d or (n - s) if d > n - s then d = n - s end local r, k = ARR({}, 0), {} for i = s, s + d - 1 do PUSH(r, a[i]) end local m = 0 for i = s + d, n - 1 do k[m] = a[i] m = m + 1 end local p = s for i = 1, select('#', ...) do rawset(a, p, (select(i, ...))) p = p + 1 end for i = 0, m - 1 do rawset(a, p, k[i]) p = p + 1 end for i = p, n - 1 do rawset(a, i, nil) end rawset(a, 'n', p) return r end
function concat(a, ...) local r = slice(a) for i = 1, select('#', ...) do local b = select(i, ...) if isArr(b) then EXT(r, b) else PUSH(r, b) end end return r end
function join(a, s) s = s or ',' local t = {} for i = 0, a.n - 1 do local v = a[i] t[#t + 1] = v == nil and '' or S(v) end return table.concat(t, s) end
function indexOf(a, v) if type(a) == 'string' then local i = a:find(v, 1, true) return i and utf8len(a:sub(1, i - 1)) or -1 end for i = 0, a.n - 1 do if a[i] == v then return i end end return -1 end
function includes(a, v) if type(a) == 'string' then return a:find(v, 1, true) ~= nil end for i = 0, a.n - 1 do if a[i] == v then return true end end return false end
function sort(a, f) local n = a.n f = f or function(p, q) p, q = S(p), S(q) if p < q then return -1 elseif p > q then return 1 end return 0 end if n < 2 then return a end local s, d = {}, {} for i = 0, n - 1 do s[i] = a[i] end local w = 1 while w < n do local i = 0 while i < n do local l, m, h = i, math.min(i + w, n), math.min(i + 2 * w, n) local p, q = l, m for k = l, h - 1 do local tk if p < m then if q >= h then tk = true else local c = num(f(s[p], s[q])) tk = not (c > 0) end end if tk then d[k] = s[p] p = p + 1 else d[k] = s[q] q = q + 1 end end i = i + 2 * w end s, d = d, s w = w * 2 end for i = 0, n - 1 do rawset(a, i, s[i]) end return a end
function reverse(a) local n = a.n for i = 0, floor(n / 2) - 1 do local x, y = a[i], a[n - 1 - i] rawset(a, i, y) rawset(a, n - 1 - i, x) end return a end
function flatMap(a, f) local r = ARR({}, 0) for i = 0, a.n - 1 do local v = f(a[i], i) if isArr(v) then EXT(r, v) else PUSH(r, v) end end return r end
function flat(a) return flatMap(a, function(x) return x end) end
function fill(a, ...) if a.isCtx then return a:fill(...) end for i = 0, a.n - 1 do a[i] = ... end return a end
function keys(a) if type(a.keys) == 'function' then return a.keys() end return Object_keys(a) end function values(a) return ITER(a) end function entries(a) return ITER(a) end
-- 글
function split(s, d) local r = ARR({}, 0) if d == '' then for _, c in utf8.codes(s) do PUSH(r, utf8.char(c)) end return r end local p = 1 while true do local i, j = s:find(d, p, true) if not i then PUSH(r, s:sub(p)) return r end PUSH(r, s:sub(p, i - 1)) p = j + 1 end end
function REGEX(p, f) local L = { ['\\{(\\w)\\}'] = '{(%w)}', ['(\\d+)%'] = '(%d+)%%', ['[\\d.]+\\)$'] = '[%d%.]+%)$' } return { re = L[p] or error('모르는 정규식 ' .. p), g = f:find('g') ~= nil } end
function replace(s, p, r) if type(p) == 'table' then return (s:gsub(p.re, type(r) == 'function' and function(a) return S(r(a, a)) end or r:gsub('%%', '%%%%'), not p.g and 1 or nil)) end local i, j = s:find(p, 1, true) if not i then return s end return s:sub(1, i - 1) .. S(r) .. s:sub(j + 1) end
function padStart(s, n, c) while #s < n do s = (c or ' ') .. s end return s end function padEnd(s, n, c) while #s < n do s = s .. (c or ' ') end return s end
function startsWith(s, p) return s:sub(1, #p) == p end function endsWith(s, p) return p == '' or s:sub(-#p) == p end function trim(s) return (s:gsub('^%s+', ''):gsub('%s+$', '')) end
function charCodeAt(s, i) return utf8.codepoint(s, utf8.offset(s, (i or 0) + 1)) end function toUpperCase(s) return s:upper() end function toLowerCase(s) return s:lower() end
function toFixed(x, d) return string.format('%.' .. (d or 0) .. 'f', x) end
function toString(x, b) if b == 16 then return string.format('%x', x) elseif b == 36 then return string.format('%x', x) end return S(x) end
-- 저장
local esc = { ['"'] = '\\"', ['\\'] = '\\\\', ['\n'] = '\\n', ['\r'] = '\\r', ['\t'] = '\\t' }
function JSON_stringify(v) local out, c = {}, 0 local function w(s) c = c + 1 out[c] = s end local function go(v) local t = type(v) if v == nil then w('null') elseif t == 'number' then w((v ~= v or v == math.huge or v == -math.huge) and 'null' or numstr(v)) elseif t == 'boolean' then w(tostring(v)) elseif t == 'string' then w('"' .. v:gsub('[%c"\\]', function(ch) return esc[ch] or string.format('\\u%04x', ch:byte()) end) .. '"') elseif isArr(v) then w('[') for i = 0, v.n - 1 do if i > 0 then w(',') end go(v[i]) end w(']') else w('{') local k, n = keysOf(v) local f = true for i = 1, n do local q = v[k[i]] if type(q) ~= 'function' then if not f then w(',') end f = false w('"' .. S(k[i]):gsub('[%c"\\]', esc) .. '":') go(q) end end w('}') end end go(v) return table.concat(out) end
function JSON_parse(s) local p = 1 local val local function ws() p = s:find('[^ \n\r\t]', p) or #s + 1 end
  local function sr() local o, q = {}, p + 1 while true do local i = s:find('["\\]', q) if not i then error('JSON') end o[#o + 1] = s:sub(q, i - 1) if s:sub(i, i) == '"' then p = i + 1 return table.concat(o) end local e = s:sub(i + 1, i + 1) if e == 'u' then o[#o + 1] = utf8.char(tonumber(s:sub(i + 2, i + 5), 16)) q = i + 6 else o[#o + 1] = ({ n = '\n', r = '\r', t = '\t', b = '\b', f = '\f' })[e] or e q = i + 2 end end end
  val = function() ws() local ch = s:sub(p, p) if ch == '{' then local o = OBJ({}, nil) p = p + 1 ws() if s:sub(p, p) == '}' then p = p + 1 return o end while true do ws() if s:sub(p, p) ~= '"' then error('JSON') end local k = sr() ws() if s:sub(p, p) ~= ':' then error('JSON') end p = p + 1 local v = val() if k:match('^%d+$') then k = tonumber(k) end if v ~= nil then o[k] = v end ws() local d = s:sub(p, p) p = p + 1 if d == '}' then return o elseif d ~= ',' then error('JSON') end end
    elseif ch == '[' then local a = ARR({}, 0) p = p + 1 ws() if s:sub(p, p) == ']' then p = p + 1 return a end while true do PUSH(a, val()) ws() local d = s:sub(p, p) p = p + 1 if d == ']' then return a elseif d ~= ',' then error('JSON') end end
    elseif ch == '"' then return sr() end local w = s:match('^[%w%.%+%-]+', p) if not w then error('JSON') end p = p + #w if w == 'true' then return true elseif w == 'false' then return false elseif w == 'null' then return nil end return tonumber(w) or error('JSON') end
  return val() end
G_Boolean = function(x) return T(x) end
