@echo off
setlocal
set "PYTHONDONTWRITEBYTECODE=1"
cd /d "%~dp0"
set "PATH=%APPDATA%\npm;%PATH%"
set "PY=python"
if exist ".venv\Scripts\python.exe" set "PY=.venv\Scripts\python.exe"
if exist "%LOCALAPPDATA%\JobsFree.dpapi" (
  set "HOST=127.0.0.1"
  set "HOSTNAME=127.0.0.1"
  call omniroute.cmd --base-url http://127.0.0.1:20128 health >nul 2>&1
  if errorlevel 1 call omniroute.cmd serve --daemon --no-open --no-tray
)
set "PSModulePath=%SystemRoot%\System32\WindowsPowerShell\v1.0\Modules"
powershell.exe -NoProfile -Command "& { $ErrorActionPreference='Stop'; $keyPath=Join-Path $env:LOCALAPPDATA 'JobsFree.dpapi'; if(Test-Path $keyPath){$env:NEXUS_GATEWAY_TOKEN=[System.Net.NetworkCredential]::new('',(Get-Content -LiteralPath $keyPath | ConvertTo-SecureString)).Password}; & $env:PY -m uvicorn main:app --host 127.0.0.1 --port 8000 --no-access-log; exit $LASTEXITCODE }"
if errorlevel 1 pause


