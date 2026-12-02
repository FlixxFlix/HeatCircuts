# Tacker-Clip für Fußbodenheizungsrohre (Ø 12–18 mm)

Parametrisches OpenSCAD-Modell (`tacker_clip.scad`), druckbar flach liegend ohne Stützen.

| Datei | Inhalt |
|---|---|
| `tacker_clip_16mm.stl` | 1 Clip für 16-mm-Rohr: 41 mm hoch, Innenweite 17 mm, 4 mm dick |
| `tacker_clip_16mm_20stk.stl` | 20 Clips als Druckplatte (≈ 200 × 180 mm) |

Andere Rohrdurchmesser: `-D pipe_d=…` (Standard im Modell: 16 mm, 4 mm dick).

## Druckempfehlung
- Material: **PLA** reicht – der Clip muss das Rohr nur bis zum Einbringen des Estrichs halten; aufgeheizt wird erst, wenn der Estrich ausgehärtet ist und das Rohr selbst fixiert. PETG nur, wenn die Clips Tage/Wochen in praller Sonne liegen.
- 0,2 mm Schicht, 0,4 mm Düse, 3–4 Perimeter, 30–40 % Infill, keine Stützen.

## Anpassen
```
openscad -o clip.stl -D pipe_d=16 -D thick=6 tacker_clip.scad
openscad -o batch.stl -D count=30 tacker_clip.scad
```

## Ender 3 + Klipper
- `tacker_clip_16mm_20stk_ender3_klipper_PLA.gcode`: fertig geslict (PrusaSlicer 2.7), Platte zentriert bei 117,5/117,5, belegt X 17–218 / Y 24–211 inkl. Skirt.
  ≈ 2 h 26 min, ≈ 32 g PLA (≈ 1,6 g/Clip).
- Start/Ende über Makros `START_PRINT BED_TEMP=60 EXTRUDER_TEMP=210` / `END_PRINT` – Namen ggf. an eigene `printer.cfg` anpassen.
- Rückzug 1 mm (Direct Drive). Bei Bowden in `ender3_klipper_pla.ini` `retract_length = 4` setzen und neu slicen:
  `prusa-slicer --export-gcode --load ender3_klipper_pla.ini --center 117.5,117.5 -o plate.gcode tacker_clip_16mm_20stk.stl`
