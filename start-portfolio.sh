#!/bin/bash
set -euo pipefail
unset ANTHROPIC_API_KEY OPENROUTER_API_KEY
python backend/portfolio_setup.py
gunicorn --no-control-socket --chdir backend --bind 127.0.0.1:5050 --workers 1 --threads 4 --timeout 60 server:app &
api=$!
unset DATABASE_URL
export HOSTNAME=0.0.0.0 PORT="${PORT:-10000}"
node web/server.js &
web=$!
trap 'kill "$web" "$api" 2>/dev/null || true' EXIT
trap 'exit 0' TERM INT
wait -n "$api" "$web"
exit 1
