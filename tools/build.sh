cd /home/claude/love; : > m.txt
for f in engine plus camp north data grow engine plus camp north; do node js2lua.js src/$f.js game/gen/$f.lua "$(cat m.txt)" m.txt || exit 1; done
for f in parts look render audio gui; do node js2lua.js src/$f.js game/gen/$f.lua "$(cat m.txt)" || exit 1; done
mkdir -p dev; cp m.txt m2.txt; node js2lua.js src/bot.js dev/bot.lua "$(cat m.txt)" m2.txt && node js2lua.js src/bot.js dev/bot.lua "$(cat m2.txt)"
