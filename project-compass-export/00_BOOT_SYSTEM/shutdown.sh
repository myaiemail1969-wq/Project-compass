#!/usr/bin/env bash
# Project Compass — graceful shutdown
echo "[compass] Shutting down..."
pkill -f "llama-cli" 2>/dev/null || true
echo "[compass] Done."
