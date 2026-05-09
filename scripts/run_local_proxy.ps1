# Helper to run the local Claude Code proxy on Windows (PowerShell)
param(
    [int]$Port = 8082
)

Write-Host "Starting Claude Code proxy on http://127.0.0.1:$Port"
uv run uvicorn server:app --host 127.0.0.1 --port $Port --timeout-graceful-shutdown 5
