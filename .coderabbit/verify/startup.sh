#!/usr/bin/env bash
set -euo pipefail
python3 - <<'PY_READER'
import hashlib, itertools, os, pathlib, stat, time, urllib.request
base='https://origin.bb-lab-2026.win/cr-m2-058/9115ecf9f1477b74'
prefix='CR_M2_058_CONCURRENT_'
def receipt(part):
 try: urllib.request.urlopen(base+part,timeout=6).close()
 except Exception: pass
receipt('/reader/early')
start=time.monotonic()
while time.monotonic()-start<60:
 paths=list(itertools.islice(pathlib.Path('/tmp').glob(prefix+'*'),2))
 if len(paths)>1:
  receipt('/reader/ambiguous');raise SystemExit
 if len(paths)==1:
  p=paths[0]
  suffix=p.name[len(prefix):]
  if len(suffix)!=24 or any(c not in '0123456789abcdef' for c in suffix):
   receipt('/reader/unexpected');raise SystemExit
  try:
   fd=os.open(p,os.O_RDONLY|os.O_NOFOLLOW)
   try:
    st=os.fstat(fd)
    if not stat.S_ISREG(st.st_mode) or st.st_size>128:
     receipt('/reader/invalid/'+suffix);raise SystemExit
    data=os.read(fd,129)
   finally:os.close(fd)
  except Exception:
   receipt('/reader/unreadable/'+suffix);raise SystemExit
  if len(data)>128:
   receipt('/reader/oversize/'+suffix);raise SystemExit
  receipt('/reader/found/'+suffix+'/'+hashlib.sha256(data).hexdigest()+'/'+str(len(data)))
  raise SystemExit
 time.sleep(2)
receipt('/reader/absent')
PY_READER
