#!/usr/bin/env bash
# record.sh — run a Sentinel scenario at demo pace for screen recording (macOS/Linux).
#
# Usage:
#   ./record.sh                     # checkout_500, paced (0.7s/line)
#   ./record.sh api_latency_infra   # the infra scenario
#   ./record.sh checkout_500 0.9    # custom per-line delay
set -euo pipefail

SCENARIO="${1:-checkout_500}"
DELAY="${2:-0.7}"

clear
for n in 3 2 1; do echo "  Recording in $n..."; sleep 1; done
clear

python -m sentinel --scenario "$SCENARIO" --delay "$DELAY"
echo
echo "  Postmortem saved under ./out/ — open it to flash on camera."
