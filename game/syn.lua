-- 소리 합성: 파일 없이 파형을 만들어 쓴다
local S = { v = 1 } ROOT.SYN = S local RT = 22050 local q, cache, n = nil, {}, 0 local sin, pi, exp, log, floor = math.sin, math.pi, math.exp, math.log, math.floor
function S.begin() q = {} end
function S.tone(f0, f1, d, v, ty, at) if q then q[#q + 1] = { 1, f0, math.max(20, f1), d, v, ty, at } end end
function S.nz(f, r, d, v, ty, f1) if q then q[#q + 1] = { 2, f, f1, d, v, ty, 0, r } end end
local function render(q) local len = 0 for _, e in ipairs(q) do len = math.max(len, e[4] + e[7]) end len = floor(math.min(3, len + .02) * RT) local b = {} for i = 0, len do b[i] = 0 end
  for _, e in ipairs(q) do local s, m = floor(e[7] * RT), floor(e[4] * RT) local kf, kv = log(e[3] / e[2]) / m, log(.001 / e[5]) / m local ph, lo, bp = 0, 0, 0 for i = 0, m do local j = s + i if j > len then break end local f, a = e[2] * exp(kf * i), e[5] * exp(kv * i) local w if e[1] == 1 then ph = (ph + f / RT) % 1 if e[6] == 'sine' then w = sin(ph * 2 * pi) if f < 260 then local g = 1 - f / 260 w = w * .8 + (sin(ph * 4 * pi) * .5 + sin(ph * 6 * pi) * .4 + sin(ph * 8 * pi) * .25) * g end elseif e[6] == 'square' then w = ph < .5 and .8 or -.8 elseif e[6] == 'sawtooth' then w = ph * 2 - 1 else w = math.abs(ph * 4 - 2) - 1 end else local c = 2 * sin(pi * math.min(f, 5200) / RT) local x = love.math.random() * 2 - 1 lo = lo + c * bp local hi = x - lo - bp / math.max(.5, e[8]) bp = bp + c * hi w = (e[6] == 'lowpass' and lo or e[6] == 'highpass' and hi or bp) * 1.1 end b[j] = b[j] + w * a end end
  local d = love.sound.newSoundData(len + 1, RT, 16, 1) for i = 0, len do local x = b[i] * 1.55 d:setSample(i, x / (1 + math.abs(x)) * 1.25) end return love.audio.newSource(d) end
-- 같은 타격음도 매번 높이를 조금 바꾼다
local WOB = { hit = 1, swing = 1, kill = 1, shot = .6, foeSwing = 1, wallHit = 1, bowl = 1, thump = 1, lift = 1, land = 1, jump = .6, dodge = .8, hurt = .6, diveLand = .5 }
function S.play(nm) local w = WOB[nm] local ph = w and 1 + (math.random() - .5) * .16 * w or 1 local e = q q = nil if not e or #e == 0 or not love.audio then return end local k = {} for _, x in ipairs(e) do for i = 1, 8 do local z = x[i] k[#k + 1] = type(z) == 'number' and floor(z * 40) or z or '' end end k = table.concat(k, ',') local c = cache[k] if not c then n = n + 1 if n > 260 then cache, n = {}, 0 end c = { render(e) } cache[k] = c end for _, s in ipairs(c) do if not s:isPlaying() then s:setVolume(S.sv) s:setPitch(ph) s:play() return end end if #c < 4 then local s = c[1]:clone() c[#c + 1] = s s:setVolume(S.sv) s:setPitch(ph) s:play() end end
-- 배경음악: 곡이 바뀌면 서서히 넘어간다
local mus, cur, want, fail = {}, nil, nil, {} S.mv, S.sv = 1, 1
function S.ambient() end
function S.music(n) want = n end
local function get(n) if mus[n] or fail[n] then return mus[n] end local ok, q = pcall(love.audio.newSource, 'assets/m_' .. n .. '.ogg', 'static') if not ok then fail[n] = true print('음악을 못 열었다', q) return end q:setLooping(true) mus[n] = { s = q, v = 0 } return mus[n] end
function S.update(dt, duck) if not love.audio then return end if want and want ~= cur then local m = get(want) if m then if not m.s:isPlaying() then m.s:seek(0) m.s:setVolume(0) m.s:play() end cur = want end end
  for n, m in pairs(mus) do local t = n == cur and .5 * S.mv * (duck and .45 or 1) or 0 if m.v ~= t then local k = dt * (n == cur and .7 or .9) if m.v < t then m.v = math.min(t, m.v + k) else m.v = math.max(t, m.v - k) end m.s:setVolume(m.v) end if n ~= cur and m.v <= 0 and m.s:isPlaying() then m.s:stop() elseif n == cur and not m.s:isPlaying() then m.s:play() end end end
ROOT.onMute = function(m) if love.audio then love.audio.setVolume(m and 0 or 1) end end
