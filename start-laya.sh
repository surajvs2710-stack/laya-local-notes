#!/usr/bin/env bash
# Own launcher glue: start upstream laya-serve locally (CPU, localhost).
# Usage: LAYA_VENV=/path/to/venv ./start-laya.sh
set -uo pipefail
VENV="${LAYA_VENV:-$HOME/laya/.venv}"
PORT="${LAYA_PORT:-8090}"
LOG="${LAYA_LOG:-$HOME/.local/state/laya.log}"
mkdir -p "$(dirname "$LOG")"
# httpx crashes on bracketed IPv6 entries in no_proxy; normalise to bare form.
for _v in no_proxy NO_PROXY; do
  _val="${!_v:-}"; [ -n "$_val" ] || continue
  _fixed="$(python3 - "$_val" <<'EOF'
import re,sys
out=[]
for e in sys.argv[1].split(','):
    e=e.strip()
    if not e or e in out: continue
    m=re.fullmatch(r'\[([0-9a-fA-F:]+)\]',e)
    out.append(m.group(1) if m else e)
print(','.join(out))
EOF
)"
  export "$_v=$_fixed"
done
export HF_HUB_DISABLE_XET="${HF_HUB_DISABLE_XET:-1}"
if curl -sf -m 3 "http://127.0.0.1:${PORT}/health" >/dev/null 2>&1; then
  echo "laya: already up on 127.0.0.1:${PORT}"; exit 0
fi
[ -x "$VENV/bin/laya-serve" ] || { echo "laya: laya-serve missing in $VENV" >&2; exit 1; }
LAYA_HOST=127.0.0.1 LAYA_PORT="$PORT" LAYA_DEVICE="${LAYA_DEVICE:-cpu}" \
LAYA_PRELOAD=1 LAYA_MODELS="${LAYA_MODELS:-english}" LAYA_THREADS="${LAYA_THREADS:-2}" \
LAYA_MAX_LOADED=1 LAYA_LOG_LEVEL=warning \
  nohup "$VENV/bin/laya-serve" >>"$LOG" 2>&1 &
echo "laya: starting (pid $!), logging to $LOG"
for i in $(seq 1 40); do
  curl -sf -m 3 "http://127.0.0.1:${PORT}/health" >/dev/null 2>&1 && { echo "laya: up on 127.0.0.1:${PORT}"; exit 0; }
  sleep 15
done
echo "laya: did not come up; see $LOG" >&2; exit 1
