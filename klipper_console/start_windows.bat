@echo off
REM Doppelklick: startet lokalen Webserver und oeffnet die Klipper-Konsole im Browser.
cd /d "%~dp0"
set PORT=8000
set URL=http://localhost:%PORT%/klipper_console.html
where py >nul 2>nul && (set PY=py) || (set PY=python)
%PY% --version >nul 2>nul || (echo Python nicht gefunden. Installieren: winget install Python.Python.3.12 & pause & exit /b 1)
start "" "%URL%"
echo Klipper-Konsole: %URL%   (Fenster offen lassen, Strg+C beendet)
%PY% -m http.server %PORT% --bind 127.0.0.1
