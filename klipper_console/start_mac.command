#!/bin/bash
# Doppelklick im Finder: startet lokalen Webserver und öffnet die Konsole in Chrome.
cd "$(dirname "$0")"
PORT=8000
open -a "Google Chrome" "http://localhost:$PORT/klipper_console.html" 2>/dev/null || open "http://localhost:$PORT/klipper_console.html"
echo "Klipper-Konsole läuft auf http://localhost:$PORT/klipper_console.html  (Fenster offen lassen, Ctrl+C beendet)"
python3 -m http.server "$PORT" --bind 127.0.0.1
