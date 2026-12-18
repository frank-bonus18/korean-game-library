#!/bin/bash
cd "$(dirname "$0")" || exit 1
PORT=8000
if command -v python3 >/dev/null 2>&1; then PY=python3; elif command -v python >/dev/null 2>&1; then PY=python; else
  echo "[x] 没找到 Python3，请先安装：https://www.python.org/downloads/"; read -r -p "按回车关闭"; exit 1; fi
echo "[i] 正在 http://localhost:$PORT/ 启动游戏库（关掉这个窗口即停止服务）"
(sleep 1; open "http://localhost:$PORT/") &
exec $PY -m http.server "$PORT"
