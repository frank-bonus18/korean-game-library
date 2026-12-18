@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8000
where python >nul 2>nul
if errorlevel 1 (
  where py >nul 2>nul
  if errorlevel 1 (
    echo [x] 没找到 Python。请先安装 Python 3：https://www.python.org/downloads/
    echo     安装时记得勾选 "Add Python to PATH"。
    pause
    exit /b 1
  )
  set PY=py
) else (
  set PY=python
)
echo [i] 正在 http://localhost:%PORT%/ 启动游戏库...
start "" "http://localhost:%PORT%/"
%PY% -m http.server %PORT%
pause
