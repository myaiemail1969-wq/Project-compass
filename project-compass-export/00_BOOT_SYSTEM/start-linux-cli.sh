#!/usr/bin/env bash
# =============================================================================
# Project Compass — Linux CLI Boot Script
# Usage: bash start-linux-cli.sh
# =============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMPASS_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
BRAINS="$COMPASS_ROOT/01_THE_BRAINS"
PROMPT="$COMPASS_ROOT/02_THE_COUNCIL/technical_sys.txt"

BIN=""
for candidate in \
    "$SCRIPT_DIR/bin/linux/llama-cli" \
    "$(command -v llama-cli 2>/dev/null || true)"; do
    if [[ -x "$candidate" ]]; then BIN="$candidate"; break; fi
done

echo ""
echo "===================================================="
echo " Project Compass -- Offline Life Skills Advisor"
echo "===================================================="
echo ""

if [[ -z "$BIN" ]]; then
    echo "[ERROR] llama-cli not found."
    echo "        Place binary at: 00_BOOT_SYSTEM/bin/linux/llama-cli"
    echo "        Download from: https://github.com/ggerganov/llama.cpp/releases"
    exit 1
fi

MODEL_PATH=""
echo " Available model sizes:"
echo "  [1] Small  -- 2B-3B  (fast on any hardware)"
echo "  [2] Large  -- 7B-8B  (better reasoning)"
echo ""
read -r -t 15 -p "  Select [1-2] (default: 1): " CHOICE || CHOICE="1"
echo ""

if [[ "$CHOICE" == "2" ]]; then
    MODEL_PATH=$(find "$BRAINS" -iname "*dolphin*.gguf" | head -1)
    [[ -z "$MODEL_PATH" ]] && MODEL_PATH=$(find "$BRAINS" \( -iname "*7b*.gguf" -o -iname "*8b*.gguf" \) | head -1)
fi
[[ -z "$MODEL_PATH" ]] && MODEL_PATH=$(find "$BRAINS" \( -iname "*2b*.gguf" -o -iname "*3b*.gguf" \) | head -1)
[[ -z "$MODEL_PATH" ]] && MODEL_PATH=$(find "$BRAINS" -name "*.gguf" | head -1)

if [[ -z "$MODEL_PATH" ]]; then
    echo "[ERROR] No .gguf model found in $BRAINS"
    echo "        Download a model and place it in 01_THE_BRAINS/"
    exit 1
fi

PROMPT_FLAG=""
[[ -f "$PROMPT" ]] && PROMPT_FLAG="-f $PROMPT"

echo " Model  : $MODEL_PATH"
[[ -n "$PROMPT_FLAG" ]] && echo " Primer : $PROMPT"
echo ""
echo "===================================================="
echo " Advisors: @Mechanic  @Handyman  @Ranger"
echo " Type a question. Ctrl+C or /bye to exit."
echo "===================================================="
echo ""

# shellcheck disable=SC2086
"$BIN" -m "$MODEL_PATH" -c 4096 $PROMPT_FLAG -ngl 99 --conversation
