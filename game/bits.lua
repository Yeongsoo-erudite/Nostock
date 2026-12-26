-- 비트 연산. 웹에는 bit 모듈이 없어 8비트 표로 계산한다
local ok, b = pcall(require, 'bit') if ok and not BITTEST then return b end
local floor = math.floor local T32 = 4294967296
local function tob(x) x = x % T32 if x >= 2147483648 then return x - T32 end return x end
local A, X = {}, {} for i = 0, 255 do for j = 0, 255 do local a, x, p, q, r = 0, 0, i, j, 1 for _ = 1, 8 do local m, n = p % 2, q % 2 if m == 1 and n == 1 then a = a + r elseif m ~= n then x = x + r end p, q, r = (p - m) / 2, (q - n) / 2, r * 2 end A[i * 256 + j], X[i * 256 + j] = a, x end end
local function op(t) return function(a, b) a, b = a % T32, b % T32 local a0, b0 = a % 256, b % 256 local r = t[a0 * 256 + b0] a, b = (a - a0) / 256, (b - b0) / 256 a0, b0 = a % 256, b % 256 r = r + t[a0 * 256 + b0] * 256 a, b = (a - a0) / 256, (b - b0) / 256 a0, b0 = a % 256, b % 256 r = r + t[a0 * 256 + b0] * 65536 a, b = (a - a0) / 256, (b - b0) / 256 return tob(r + t[a * 256 + b] * 16777216) end end
local M = { tobit = tob, band = op(A), bxor = op(X) }
function M.bor(a, b) return tob(M.band(a, b) % T32 + M.bxor(a, b) % T32) end function M.bnot(a) return tob(-1 - a) end
function M.lshift(a, n) n = n % 32 return tob((a % T32) % 2 ^ (32 - n) * 2 ^ n) end function M.rshift(a, n) n = n % 32 return tob(floor((a % T32) / 2 ^ n)) end function M.arshift(a, n) n = n % 32 return tob(floor(tob(a) / 2 ^ n)) end
return M
