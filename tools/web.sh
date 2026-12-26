cd /home/claude/love || exit 1; bash build.sh | grep -v "^game\|^dev"; O=$(mktemp -d); (cd ${G:-game} && zip -9qr "$O/game.love" .); L=/home/claude/web/node_modules/love.js/src/compat; cp $L/love.js $L/love.wasm "$O/"
python3 - "$O" <<'PY'
import sys,time,re
o=sys.argv[1]; p=o+'/love.js'; s=open(p).read()
def rep(a,b,n=1):
    global s
    assert s.count(a)>=1,a; s=s.replace(a,b) if n==0 else s.replace(a,b,n)
i=s.index('Module.addRunDependency("IDBFS_sync");'); j=s.index('window.addEventListener("beforeunload"',i); k=s.index('})})',j)+4
s=s[:i]+'Module.addRunDependency("save");window.RESTORE(FS,IDBFS,function(){Module.removeRunDependency("save")})'+s[k:]
rep('ret=stringToNewUTF8(exts.join(" "))','exts.push("GL_OES_rgb8_rgba8");ret=stringToNewUTF8(exts.join(" "))')
rep('HEAP32[idx+9]=t.clientX-targetRect.left;HEAP32[idx+10]=t.clientY-targetRect.top','HEAP32[idx+9]=window.MX(t,targetRect);HEAP32[idx+10]=window.MY(t,targetRect)')
rep('HEAP32[idx+11]=e.clientX-rect.left;HEAP32[idx+12]=e.clientY-rect.top','HEAP32[idx+11]=window.MX(e,rect);HEAP32[idx+12]=window.MY(e,rect)')
rep('HEAPF64[width>>3]=rect.width;HEAPF64[height>>3]=rect.height','HEAPF64[width>>3]=window.CSSW(rect);HEAPF64[height>>3]=window.CSSH(rect)')
open(p,'w').write(s)
h=open('/home/claude/web/site/index.html').read().replace('__MEM__',"134217728").replace('__VER__',str(int(time.time()))); open(o+'/index.html','w').write(h)
PY
mkdir -p /tmp/site; cp "$O"/* /tmp/site/; ls -la /tmp/site
