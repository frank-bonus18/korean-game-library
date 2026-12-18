#!/bin/bash
cd "$(dirname "$0")" || exit 1
PORT=8000
PY=$(command -v python3 || command -v python) || { echo "[x] 没找到 Python3"; exit 1; }
echo "[i] 正在 http://localhost:$PORT/ 启动游戏库（Ctrl+C 停止）"
(sleep 1; xdg-open "http://localhost:$PORT/" >/dev/null 2>&1 &) 
exec $PY -m http.server "$PORT"
