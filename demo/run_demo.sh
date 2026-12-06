#!/usr/bin/env bash
# Cutline demo: probe -> silence removal -> check -> verify, plus the MCP server over stdio.
# Run from the repo root:  bash demo/run_demo.sh
set -u
cd "$(dirname "$0")/.."
ROOT="$PWD"; OUT="$ROOT/demo/out"; mkdir -p "$OUT"
# expose the renamed command `cutline` (package.json "bin") without publishing anything
mkdir -p "$OUT/.bin"; ln -sf "$ROOT/bin/install.js" "$OUT/.bin/cutline"; export PATH="$OUT/.bin:$PATH"
S="$ROOT/demo/sample.mp4"
step() { echo; echo "\$ $*"; "$@"; echo "[exit $?]"; }
echo "# Cutline demo run $(date '+%Y-%m-%d %H:%M %Z') on $(uname -sm), $(ffmpeg -version | head -1 | cut -d' ' -f1-3), Python $(python3 -V | cut -d' ' -f2)"
step cutline doctor
step python3 scripts/probe.py "$S"
step python3 scripts/silence.py "$S" --list
step python3 scripts/silence.py "$S" -o "$OUT/sample_tight.mp4" --overwrite
step python3 scripts/probe.py "$OUT/sample_tight.mp4"
step python3 scripts/check.py "$OUT/sample_tight.mp4" --platform youtube
step python3 scripts/verify.py "$OUT/sample_tight.mp4" --quick --out "$OUT/verify" --report "$ROOT/demo/verify-report.md" --overwrite
echo
echo "\$ cutline mcp   # JSON-RPC over stdio: initialize, tools/list, tools/call probe"
REQS=$(printf '%s\n' \
 '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"demo","version":"0"}}}' \
 '{"jsonrpc":"2.0","method":"notifications/initialized"}' \
 '{"jsonrpc":"2.0","id":2,"method":"tools/list"}' \
 "{\"jsonrpc\":\"2.0\",\"id\":3,\"method\":\"tools/call\",\"params\":{\"name\":\"probe\",\"arguments\":{\"inputs\":[\"$S\"],\"compact\":true}}}")
echo "--> requests:"; echo "$REQS"
echo "<-- responses (tools/list shortened to tool names):"
echo "$REQS" | cutline mcp | python3 -c '
import json,sys
for line in sys.stdin:
    r=json.loads(line)
    if r.get("id")==2: print(json.dumps({"id":2,"tools":[t["name"] for t in r["result"]["tools"]]}))
    else: print(json.dumps(r)[:3000])
'
echo "[exit ${PIPESTATUS[1]}]"
