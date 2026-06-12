#!/usr/bin/env bash
# Project Compass — invoke an advisor from the command line
# Usage: ./council_invoke.sh mechanic "My car is overheating"
#        ./council_invoke.sh ranger "I'm lost on a trail"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT="${1:-mechanic}"
QUERY="${2:-}"

if [[ -z "$QUERY" ]]; then
    echo "Usage: $0 <agent> \"<question>\""
    echo "Agents: mechanic | handyman | ranger"
    exit 1
fi

python3 "$SCRIPT_DIR/council_chat.py" \
    --agent "$AGENT" \
    --root "$(cd "$SCRIPT_DIR/.." && pwd)" \
    <<< "$QUERY"
