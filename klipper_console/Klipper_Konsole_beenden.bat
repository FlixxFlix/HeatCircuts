@echo off
REM Beendet den unsichtbaren Webserver der Klipper Konsole (Port 8000).
set FOUND=
for /f "tokens=5" %%p in ('netstat -ano ^| findstr /r /c:"127.0.0.1:8000 .*LISTENING"') do (
  taskkill /PID %%p /F >nul 2>nul && echo Webserver beendet ^(PID %%p^).
  set FOUND=1
)
if not defined FOUND echo Es lief kein Webserver auf Port 8000.
timeout /t 3 >nul
