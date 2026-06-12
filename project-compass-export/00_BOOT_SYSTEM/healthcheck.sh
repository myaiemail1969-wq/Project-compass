#!/usr/bin/env bash
# Project Compass — basic health check
COMPASS_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PASS=0; FAIL=0

check() {
    if [[ -e "$1" ]]; then echo "[OK]   $1"; ((PASS++)); else echo "[MISS] $1"; ((FAIL++)); fi
}

check "$COMPASS_ROOT/02_THE_COUNCIL/technical_sys.txt"
check "$COMPASS_ROOT/02_THE_COUNCIL/mechanic.prompt.txt"
check "$COMPASS_ROOT/02_THE_COUNCIL/handyman.prompt.txt"
check "$COMPASS_ROOT/02_THE_COUNCIL/ranger.prompt.txt"
check "$COMPASS_ROOT/02_THE_COUNCIL/council_chat.py"

MODELS=$(find "$COMPASS_ROOT/01_THE_BRAINS" -name "*.gguf" 2>/dev/null | wc -l)
if [[ "$MODELS" -gt 0 ]]; then
    echo "[OK]   $MODELS model(s) in 01_THE_BRAINS"; ((PASS++))
else
    echo "[MISS] No .gguf models in 01_THE_BRAINS"; ((FAIL++))
fi

echo ""
echo "Health: $PASS OK / $FAIL missing"
[[ "$FAIL" -eq 0 ]] && exit 0 || exit 1
