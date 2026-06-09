eps = 0.01;
$fn = 80;

// =====================================================
// PORTE-CRAYON DOUBLE-ANNEAU POUR COULISSE DE TROMPETTE
// =====================================================
// Deux anneaux en C ouverts vers +Y, corps massif hull.
// Coulisse dans l anneau gauche, crayon dans l anneau droit.
// IMPRESSION : coucher la piece sur la face plate (plan XZ).
//   Axe Y vertical = alesages en cercles = 0 support.
// =====================================================

// ---- PARAMETRES ----
d_coulisse     = 12.0;  // diametre exterieur coulisse
jeu_coulisse   =  0.4;  // jeu diametral
d_crayon       =  8.5;  // diametre logement crayon
ep_paroi       =  5.0;  // epaisseur paroi autour de chaque alesage
ep_pont        =  4.0;  // matiere entre les deux anneaux
profondeur     = 18.0;  // epaisseur de la piece (axe Z)
fente_coulisse =  9.0;  // largeur fente snap coulisse (doit etre < d_coulisse)
fente_crayon   =  7.0;  // largeur fente snap crayon   (doit etre < d_crayon)
c_ch           =  1.5;  // chanfrein levres de fentes

// ---- DERIVES ----
r_ci = d_coulisse / 2 + jeu_coulisse / 2;
r_ce = r_ci + ep_paroi;
r_pi = d_crayon / 2;
r_pe = r_pi + ep_paroi;
x_c  = 0;
x_p  = r_ce + ep_pont + r_pe;

// ---- PROFIL 2D ----
module profil_2d() {
    difference() {
        // enveloppe exterieure continue
        hull() {
            translate([x_c, 0]) circle(r = r_ce);
            translate([x_p, 0]) circle(r = r_pe);
        }
        // alesage coulisse
        translate([x_c, 0]) circle(r = r_ci);
        // alesage crayon
        translate([x_p, 0]) circle(r = r_pi);
        // fente snap coulisse (ouverte vers +Y)
        translate([x_c - fente_coulisse/2, 0])
            square([fente_coulisse, r_ce + eps]);
        // fente snap crayon (ouverte vers +Y)
        translate([x_p - fente_crayon/2, 0])
            square([fente_crayon, r_pe + eps]);
    }
}

// ---- PIECE 3D ----
difference() {
    linear_extrude(profondeur, convexity = 10)
        profil_2d();

    // chanfreins sur les 4 levres de fentes (face Z+ = haut quand couche)
    // levre gauche coulisse
    translate([x_c - fente_coulisse/2, 0, profondeur - c_ch])
        rotate([0, 45, 0])
            cube([c_ch*1.42, r_ce*2 + r_pe*2, c_ch*1.42]);
    // levre droite coulisse
    translate([x_c + fente_coulisse/2 - c_ch*1.42, 0, profondeur - c_ch])
        rotate([0, -45, 0])
            cube([c_ch*1.42, r_ce*2 + r_pe*2, c_ch*1.42]);
    // levre gauche crayon
    translate([x_p - fente_crayon/2, 0, profondeur - c_ch])
        rotate([0, 45, 0])
            cube([c_ch*1.42, r_ce*2 + r_pe*2, c_ch*1.42]);
    // levre droite crayon
    translate([x_p + fente_crayon/2 - c_ch*1.42, 0, profondeur - c_ch])
        rotate([0, -45, 0])
            cube([c_ch*1.42, r_ce*2 + r_pe*2, c_ch*1.42]);
}
