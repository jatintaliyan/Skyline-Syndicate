@echo off
cd /d "%~dp0"
where python >nul 2>nul
if %errorlevel%==0 (
    python serve.py 8080
    goto :eof
)
where py >nul 2>nul
if %errorlevel%==0 (
    py serve.py 8080
    goto :eof
)
echo Python was not found. Please install Python 3 or run any static HTTP server in this folder.
pause
