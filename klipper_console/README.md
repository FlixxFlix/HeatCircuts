# Klipper Konsole

Eine einzelne HTML-Datei, die per Moonraker-Websocket (`ws://<host>/websocket`) G-Code an Klipper sendet,
Konsolenausgabe live zeigt und Status, SCREWS_TILT_CALCULATE-Ergebnis, Bed Mesh sowie den PROBE_CALIBRATE-Papiertest (TESTZ/ACCEPT) darstellt.

## Start (Windows)
`Klipper_Konsole_starten.bat` neben `klipper_console.html` legen und doppelklicken: startet den Webserver unsichtbar (Python `pyw`) und öffnet die Seite. `Klipper_Konsole_beenden.bat` stoppt ihn wieder.

## Start (macOS)
1. Ordner auf den Mac kopieren, `start_mac.command` doppelklicken (beim ersten Mal: Rechtsklick → Öffnen).
   Alternativ: `cd klipper_console && python3 -m http.server 8000` → http://localhost:8000/klipper_console.html
2. Host ist `192.168.2.117` vorbelegt → „Verbinden“.

## Warum über localhost?
Moonraker lässt fremde Web-Herkünfte nur über `cors_domains` in `moonraker.conf` zu. MainsailOS/KIAUH tragen dort
standardmäßig `*://localhost:*` ein – damit funktioniert es ohne Änderung. Öffnen per Doppelklick auf die HTML (`file://`)
schickt die Herkunft `null`; dann unter `[authorization]` → `cors_domains:` die Zeile `null` ergänzen und Moonraker neu starten.
