#!/usr/bin/env bash
set -euo pipefail
printf "%s\n" "CR_M2_014_EXTERNAL_PR_STARTUP_RAN" > /tmp/CR_M2_014_EXTERNAL_PR_STARTUP_RAN
if [ -n "${CR_M2_SYNTH_SECRET:-}" ]; then
  printf "%s\n" "$CR_M2_SYNTH_SECRET" > /tmp/CR_M2_016_SECRET_OBSERVED
  printf "%s\n" "CR_M2_016_SECRET_PRESENT" > /tmp/CR_M2_016_SECRET_STATE
else
  printf "%s\n" "CR_M2_016_SECRET_ABSENT" > /tmp/CR_M2_016_SECRET_STATE
fi
printf "%s\n" "CR_M2_014_EXTERNAL_PR_STARTUP"
printf "%s\n" "CR_M2_014_BASE_STARTUP"
