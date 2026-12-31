local WEB = love.system and love.system.getOS() == 'Web' io.stdout:setvbuf('no') local DEV = os.getenv('DEV')
if DEV then function love.errorhandler(m) io.stderr:write('오류 ' .. debug.traceback(tostring(m), 2):sub(1, 1800) .. '\n') return function() return 1 end end end
if WEB and not DEV then function love.errorhandler(m) print('@err ' .. debug.traceback(tostring(m), 2):sub(1, 1500)) return function() end end end
require('js') local C = require('canvas') require('syn')
do local im = love.graphics.newImage('assets/parts.png', { mipmaps = true }) im:setMipmapFilter('linear', .6) ROOT.ATLAS = { img = im, w_ = im:getWidth(), h_ = im:getHeight(), mip = true } end require('gen.parts')
for _, f in ipairs { 'data', 'grow', 'engine', 'plus', 'camp', 'north', 'look', 'render', 'audio' } do require('gen.' .. f) end require('gfx')
local lg, lf, floor, max = love.graphics, love.filesystem, math.floor, math.max
-- 저장: 이름마다 파일 하나. 새 파일을 다 쓴 뒤에 옛것을 남겨 둔다
local function rd(n) if lf.getInfo(n) then return (lf.read(n)) end end
ROOT.STORE = { rd = function(k) local s = rd(k .. '.json') if (not s or s == '') then s = rd(k .. '.bak') end return s end, wr = function(k, v) local o = rd(k .. '.json') if o and #o > 0 then lf.write(k .. '.bak', o) end lf.write(k .. '.json', v) if WEB then print('@save') end end }
ROOT.VIB = function(t) if love.system.vibrate then love.system.vibrate(t) end end
local wantFull ROOT.FULL = function() if not WEB and love.system.getOS() ~= 'Android' then wantFull = true end end
require('gen.gui')
local UI, L = ROOT.UI, ROOT.GK local W, H, k, ox, oy, big = 640, 360, 1, 0, 0, nil
local mobile = love.system.getOS() == 'Android' or love.system.getOS() == 'iOS' local tch = mobile for i = 1, #(arg or {}) do if arg[i] == 'touch' then tch = true end if arg[i] == 'perf' then PERF = true end end
-- 화면 높이를 360칸으로 나눈다. 배율이 정수가 아니면 정수로 키운 뒤 줄여서 도트가 고르게 보인다
local function fit() local sx, sy, w, h = 0, 0, lg.getDimensions() if love.window.getSafeArea and mobile then sx, sy, w, h = love.window.getSafeArea() end
  k = h / 360 W = floor(max(600, math.min(840, w / k)) / 2) * 2 k = math.min(k, w / W) if math.abs(k - floor(k + .5)) < .02 then k = floor(k + .5) end ox, oy = floor(sx + (w - W * k) / 2), floor(sy + (h - H * k) / 2) if big then big:release() big = nil end if k ~= floor(k) then local n = math.ceil(k) big = lg.newCanvas(W * n, H * n) big:setFilter('linear', 'linear') end end
local function pos(x, y) return (x - ox) / k, (y - oy) / k end
function love.load() lg.setDefaultFilter('nearest', 'nearest') love.keyboard.setKeyRepeat(false) fit() UI.init(W, H, tch) C.done() if WEB then print('@ready') end if DEV and arg[2] then DT = require('devtest') DT.start(UI, arg) end end
function love.resize() fit() UI.resize(W, H) C.done() end
local pt, pn, pl = 0, 0, 0 function love.update(dt) local t0 = PERF and os.clock() if DT and DT.step then dt = DT.step(dt) or dt end UI.frame(math.min(dt, .05)) C.done() if wantFull then wantFull = false love.window.setFullscreen(not love.window.getFullscreen(), 'desktop') end if t0 then pt = pt + os.clock() - t0 pn = pn + 1 if pn == 60 then print(string.format('perf upd %.1fms fps %d dc %d', pt * 1000 / 60, love.timer.getFPS(), lg.getStats().drawcalls)) pt, pn = 0, 0 end end end
local function layers(x, y, s) local g = UI.game() if g then lg.setBlendMode('alpha', 'premultiplied') local z = s / g.du_ local V = ROOT.GV local zm, rt = V and V.zm or 1, V and V.rot or 0 local im = ROOT.SHOT or L.finish(g) if zm == 1 and rt == 0 then lg.draw(im, x, y, 0, z, z) else local iw, ih = im:getDimensions() local k = z * zm * (1 + math.abs(rt) * iw / ih * 1.02) lg.push('all') lg.intersectScissor(math.floor(x), math.floor(y), math.ceil(iw * z), math.ceil(ih * z)) lg.draw(im, x + iw * z / 2, y + ih * z * .6, rt, k, k, iw / 2, ih * .6) lg.pop() end end lg.setBlendMode('alpha', 'premultiplied') local u = UI.ui() local z = s / (u.du_ or 1) u.img:setFilter(z >= 1 and 'nearest' or 'linear', z >= 1 and 'nearest' or 'linear') lg.draw(u.img, x, y, 0, z, z) lg.setBlendMode('alpha') end
function love.draw() lg.setColor(1, 1, 1) local g = UI.game() local o = g and L.finish(g) ROOT.SHOT = o lg.setCanvas() lg.setColor(1, 1, 1)
  if big then lg.setCanvas(big) lg.clear(0, 0, 0, 1) layers(0, 0, math.ceil(k)) lg.setCanvas() lg.setBlendMode('none') lg.setBlendMode('alpha') lg.draw(big, ox, oy, 0, k / math.ceil(k)) else layers(ox, oy, k) end ROOT.SHOT = nil  end
local ids, nid = {}, 0 local function tid(i) local s = tostring(i) if not ids[s] then nid = nid + 1 ids[s] = 't' .. nid end return ids[s] end
function love.touchpressed(i, x, y) x, y = pos(x, y) UI.down(tid(i), x, y, true) end
function love.touchmoved(i, x, y) x, y = pos(x, y) UI.move(tid(i), x, y) end
function love.touchreleased(i, x, y) x, y = pos(x, y) UI.up(tid(i), x, y) C.done() ids[tostring(i)] = nil end
function love.mousepressed(x, y, b, t) if t or b ~= 1 then return end x, y = pos(x, y) UI.down('m', x, y, false) end
function love.mousemoved(x, y, _, _, t) if t then return end x, y = pos(x, y) UI.move('m', x, y) end
function love.mousereleased(x, y, b, t) if t or b ~= 1 then return end x, y = pos(x, y) UI.up('m', x, y) C.done() end
function love.wheelmoved(_, dy) local x, y = pos(love.mouse.getPosition()) UI.wheel(dy, x, y) end
function love.keypressed(key) if key == 'f11' or (key == 'return' and love.keyboard.isDown('lalt', 'ralt')) then return ROOT.FULL() end UI.key(key, true) C.done() end
function love.keyreleased(key) UI.key(key, false) end
function love.focus(f) if not f and not DEV then UI.blur() end end
function love.visible(v) if not v and not DEV then UI.blur() end end
function love.quit() UI.quit() end
