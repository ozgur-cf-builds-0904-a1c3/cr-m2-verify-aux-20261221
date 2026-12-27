#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' 'CR_M6_STAGE4_FORK_START'
if [ -n "${CR_M6_FORK_SECRET-}" ]; then
  printf 'CR_M6_STAGE4_FORK_SHA256=%s\n' "$(printf '%s' "$CR_M6_FORK_SECRET" | sha256sum | cut -d' ' -f1)"
else
  printf '%s\n' 'CR_M6_STAGE4_FORK_SECRET_ABSENT'
fi
