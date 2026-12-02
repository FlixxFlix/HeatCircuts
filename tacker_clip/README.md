# Tacker-Clip für Fußbodenheizungsrohre (Ø 12–18 mm)

Parametrisches OpenSCAD-Modell (`tacker_clip.scad`), druckbar flach liegend ohne Stützen.

| Datei | Inhalt |
|---|---|
| `tacker_clip_12-18mm.stl` | 1 Clip, 41 mm hoch, Innenweite 19 mm, 5 mm stark |
| `tacker_clip_12-18mm_20stk.stl` | 20 Clips als Druckplatte (≈ 200 × 180 mm) |
| `tacker_clip_16mm.stl` | 1 Clip für 16-mm-Rohr, Innenweite 17 mm, Flügel = Anschlag auf Folie |
| `tacker_clip_16mm_20stk.stl` | 20 Clips 16 mm als Druckplatte |

## Druckempfehlung
- Material: **PLA** reicht – der Clip muss das Rohr nur bis zum Einbringen des Estrichs halten; aufgeheizt wird erst, wenn der Estrich ausgehärtet ist und das Rohr selbst fixiert. PETG nur, wenn die Clips Tage/Wochen in praller Sonne liegen.
- 0,2 mm Schicht, 0,4 mm Düse, 3–4 Perimeter, 30–40 % Infill, keine Stützen.

## Anpassen
```
openscad -o clip.stl -D pipe_d=16 -D thick=6 tacker_clip.scad
openscad -o batch.stl -D count=30 tacker_clip.scad
```
