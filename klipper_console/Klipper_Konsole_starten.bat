@echo off
REM ============================================================
REM  Klipper Konsole starten (Doppelklick)
REM  - startet den lokalen Webserver unsichtbar im Hintergrund
REM    (nur wenn er nicht schon laeuft)
REM  - oeffnet danach http://localhost:8000/klipper_console.html
REM  Diese Datei muss im selben Ordner wie klipper_console.html liegen.
REM  Beenden: Klipper_Konsole_beenden.bat
REM ============================================================
setlocal
cd /d "%~dp0"
set PORT=8000
set URL=http://localhost:%PORT%/klipper_console.html

if not exist "klipper_console.html" (
  echo klipper_console.html liegt nicht im selben Ordner wie diese .bat:
  echo %~dp0
  pause
  exit /b 1
)

call :isup && goto open

set PYW=
where pyw >nul 2>nul && set PYW=pyw
if not defined PYW (where pythonw >nul 2>nul && set PYW=pythonw)
if not defined PYW (
  echo Python wurde nicht gefunden. Installieren mit:
  echo   winget install Python.Python.3.12
  pause
  exit /b 1
)

start "" %PYW% -m http.server %PORT% --bind 127.0.0.1

for /l %%i in (1,1,15) do (
  call :isup && goto open
  timeout /t 1 /nobreak >nul
)
echo Der Webserver ist nach 15 s nicht erreichbar. Ist Port %PORT% belegt?
pause
exit /b 1

:open
start "" "%URL%"
exit /b 0

:isup
powershell -NoProfile -Command "try{$c=New-Object Net.Sockets.TcpClient('127.0.0.1',%PORT%);$c.Close();exit 0}catch{exit 1}" >nul 2>nul
exit /b %errorlevel%
