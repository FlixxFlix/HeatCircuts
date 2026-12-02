// =====================================================================
//  Tackernadel / Tacker-Clip für Fußbodenheizungsrohre (Ø 12–18 mm)
//  Parametrisch, druckbar ohne Stützstruktur (flach liegend).
//
//  Geometrie orientiert sich an handelsüblichen Clips mit
//  Standardbauhöhe: Gesamthöhe 41 mm, Schenkellänge ~38 mm,
//  Innenweite ~18,5 mm, Anschlag-Flügel + 2-stufige Widerhaken.
//
//  Export:  openscad -o clip.stl -D 'count=1' tacker_clip.scad
//  Batch:   openscad -o batch.stl -D 'count=20' tacker_clip.scad
// =====================================================================

/* [Rohr] */
pipe_d      = 16;     // größter Rohr-Ø, den der Clip aufnehmen soll [mm]
side_gap    = 0.5;    // seitliches Spiel je Seite [mm]

/* [Grundform] */
total_h     = 41;     // Gesamthöhe Bogenscheitel -> Spitze [mm]
wall        = 3.0;    // Wandstärke Bogen [mm]
leg_w       = 3.0;    // Breite Schenkel [mm]
thick       = 4.0;    // Materialstärke = Druckhöhe (Z) [mm]

/* [Anschlagflügel] */
wing_y      = 22;     // Unterkante Flügel über Spitze [mm]
wing_reach  = 5.0;    // Auskragung nach außen [mm]
wing_h      = 5.5;    // Höhe Flügelansatz am Schenkel [mm]

/* [Widerhaken] */
barb_levels = [3.5, 8.5];  // Ansatzhöhen der Widerhaken über Spitze [mm]
barb_reach  = 2.6;         // Auskragung [mm]
barb_len    = 5.0;         // Länge entlang Schenkel bis Hakenspitze [mm]
barb_root   = 2.6;         // Ansatzlänge am Schenkel [mm]
tip_len     = 3.5;         // Länge der Einstichspitze [mm]

/* [Innenrippen (Rohrführung)] */
rib_levels  = [13.5, 16, 18.5];
rib_depth   = 0.8;

/* [Ausgabe] */
count       = 1;      // Anzahl Clips auf der Druckplatte
cols        = 5;      // Spalten bei count > 1
spacing_x   = 40;
spacing_y   = 46;

$fn = 96;

// ---------------------------------------------------------------------
ri      = pipe_d/2 + side_gap;     // Innenradius Bogen
ro      = ri + wall;               // Außenradius Bogen
y_c     = total_h - ro;            // Bogenmittelpunkt
xi      = ri;                      // Schenkel-Innenkante (rechts)
xo      = ri + leg_w;              // Schenkel-Außenkante (rechts)
xc      = (xi + xo)/2;             // Schenkelmitte

assert(wing_y + wing_h < y_c, "Flügel kollidiert mit Bogen – total_h erhöhen oder wing_y senken");
echo(str("Lichte Höhe Folie->Bogenscheitel (bei Flügelanschlag): ",
         total_h - wall - wing_y, " mm  |  Innenweite: ", 2*ri, " mm"));

// Halbring (Bogen)
module arch2d() {
    difference() {
        circle(r = ro);
        circle(r = ri);
        translate([-ro-1, -2*ro-1]) square([2*ro+2, 2*ro+1]);
    }
}

// Ein Schenkel (rechte Seite, wird gespiegelt)
module leg2d() {
    // Schaft
    translate([xi, tip_len]) square([leg_w, y_c - tip_len + 0.01]);
    // Spitze
    polygon([[xi, tip_len], [xo, tip_len], [xc, 0]]);

    // Widerhaken beidseitig, Spitzen zeigen nach oben/außen
    for (y0 = barb_levels) {
        // außen
        polygon([[xo, y0], [xo + barb_reach, y0 + barb_len], [xo, y0 + barb_root]]);
        // innen
        polygon([[xi, y0], [xi - barb_reach, y0 + barb_len], [xi, y0 + barb_root]]);
    }

    // Anschlagflügel (außen): flache Oberseite, schräge Unterseite
    polygon([[xo, wing_y],
             [xo + wing_reach, wing_y + wing_h - 1.2],
             [xo + wing_reach, wing_y + wing_h],
             [xo - 0.01, wing_y + wing_h + 1.0]]);

    // Innenrippen (Sägezahn)
    for (y0 = rib_levels)
        polygon([[xi, y0], [xi - rib_depth, y0 + 1.2], [xi, y0 + 1.6]]);
}

module clip2d() {
    translate([0, y_c]) arch2d();
    leg2d();
    mirror([1, 0]) leg2d();
}

module clip() {
    // Kleine Fase an Unterseite gegen Elefantenfuß ist bei 5 mm nicht nötig
    linear_extrude(height = thick) clip2d();
}

// Platte zentriert um den Ursprung (Ender 3: 220 x 220 mm Bett)
n_cols = min(cols, count);
n_rows = ceil(count / cols);
for (i = [0 : count - 1])
    translate([(i % cols - (n_cols - 1)/2) * spacing_x,
               (floor(i / cols) - (n_rows - 1)/2) * spacing_y - total_h/2, 0])
        clip();
