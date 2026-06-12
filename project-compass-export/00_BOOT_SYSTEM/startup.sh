#!/usr/bin/env bash
# Project Compass — startup checks (sourced by boot scripts)
COMPASS_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
echo "[startup] Compass root: $COMPASS_ROOT"
[[ -d "$COMPASS_ROOT/01_THE_BRAINS" ]]   || echo "[WARN] 01_THE_BRAINS missing"
[[ -d "$COMPASS_ROOT/02_THE_COUNCIL" ]]  || echo "[WARN] 02_THE_COUNCIL missing"
[[ -d "$COMPASS_ROOT/03_THE_ARCHIVES" ]] || echo "[WARN] 03_THE_ARCHIVES missing"
echo "[startup] OK"
