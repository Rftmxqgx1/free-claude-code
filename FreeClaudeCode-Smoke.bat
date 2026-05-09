@echo off
setlocal
title Free Claude Code + Smoke

set "PROJECT_DIR=C:\Users\Private\Downloads\Projects\free-claude-code"
set "PROXY_URL=http://127.0.0.1:8082/health"

cd /d "%PROJECT_DIR%"

echo ==========================================
echo Free Claude Code + Route Smoke Launcher
echo [Self-Healing Engine Enabled]
echo ==========================================

rem Start the main launcher (non-blocking) and then ensure local OpenAI-compatible proxy is available
start "FreeClaudeCode" cmd /c "%PROJECT_DIR%\FreeClaudeCode.bat"

rem Try to start the helper local proxy runner if present (powershell script)
if exist "%PROJECT_DIR%\scripts\run_local_proxy.ps1" (
    echo [SMOKE] Starting local proxy helper (scripts\run_local_proxy.ps1) in a new window...
    start "ClaudeProxy" powershell -NoProfile -ExecutionPolicy Bypass -File "%PROJECT_DIR%\scripts\run_local_proxy.ps1"
) else (
    echo [SMOKE] No helper script found; assume proxy started by launcher or is already running.
)

echo.
echo [SMOKE] Waiting for proxy health...
set "PROXY_READY="
for /l %%I in (1,1,20) do (
    powershell -NoProfile -Command "try { $r = Invoke-WebRequest -UseBasicParsing -Uri '%PROXY_URL%' -TimeoutSec 3; if ($r.StatusCode -eq 200) { exit 0 } else { exit 1 } } catch { exit 1 }"
    if not errorlevel 1 (
        set "PROXY_READY=1"
        goto :proxy_ready
    )
    timeout /t 1 /nobreak >nul
)

:proxy_ready
if not defined PROXY_READY (
    echo [SMOKE][ERROR] Proxy health check failed.
    pause
    exit /b 1
)

echo [SMOKE] Running route smoke check...
set "ANTHROPIC_API_KEY=freecc"
set "ANTHROPIC_AUTH_TOKEN="
python "%PROJECT_DIR%\smoke\quick_route_smoke.py"
set "SMOKE_EXIT=%ERRORLEVEL%"

if not "%SMOKE_EXIT%"=="0" (
    echo [SMOKE][FAIL] Route smoke failed with exit code %SMOKE_EXIT%.
    pause
    exit /b %SMOKE_EXIT%
)

echo [SMOKE][PASS] Route smoke passed.
pause
endlocal
