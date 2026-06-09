eps = 0.01;
$fn = 160;

// =====================================================
// PARAMETRES PRINCIPAUX
// =====================================================
// Ce sont les 3 parametres a modifier en usage normal

d_passage  = 100;   // diametre utile de passage
ep_bride   = 4;     // epaisseur de la bride
ep_passage = 16;    // longueur du corps de passage (hors bride)


// =====================================================
// PARAMETRES AVANCES (LAISSER TELS QUELS EN GENERAL)
// =====================================================

// -------------------------
// Affichage
// -------------------------
mode_coupe         = false;    // true = demi-piece ouverte (coupe verticale)
mode_coupe_ergot   = false;    // true = tranche horizontale au niveau des ergots
show_bouchon       = true;   // false au debut pour verifier la femelle
bouchon_verrouille = false;   // false = vue eclatee, true = position verrouillee

// -------------------------
// Couleurs
// -------------------------
couleur_femelle       = [0.60, 0.75, 0.35];
couleur_bouchon       = [0.65, 0.65, 0.65];
couleur_coupe_bouchon = [1.0, 0.25, 0.0];
epaisseur_tranche_coupe_bouchon = 0.25;

// -------------------------
// Joint plat
// -------------------------
ep_joint                = 1.5;
compression_joint       = 0.20;
marge_joint_interne     = 2.0;     // sur diametre par rapport au passage
largeur_joint_radiale   = 14.0;    // largeur annulaire du joint (en diametre)
jeu_joint               = 0.20;

// -------------------------
// Matiere autour de l'alesage
// -------------------------
marge_alesage_sur_joint = 4.0;
epaisseur_matiere_corps = 10.0;
largeur_radiale_bride   = 20.0;

// -------------------------
// Fixation bride
// -------------------------
nb_vis          = 8;
marge_pcd_bride = 20.0;   // marge entre bord bride et cercle de percage
d_trou_vis      = 6.6;    // passage libre M6
d_tete_vis      = 11.5;
h_tete_vis      = 2;

// -------------------------
// Baionnette
// -------------------------
nb_ergots               = 4;
angle_verrouillage      = 28;
hauteur_ergot           = 3.8;
profondeur_ergot        = 2.8;
largeur_angulaire_ergot = 16;

jeu_radial_bouchon      = 0.30;
jeu_baionnette_radial   = 0.45;
jeu_baionnette_ang      = 4;

marge_ergot_sous_tete   = 5.0;    // distance entre centre ergot et face superieure du corps

// -------------------------
// Tete du bouchon en retrait
// -------------------------
marge_tete_sur_passage  = 30.0;
h_tete_bouchon          = 8.0;    // hauteur de la tete (augmentee pour poignee profonde)

// Logement de tete
jeu_logement_tete       = 0.5;
retrait_tete            = 0;      // tete affleurante (0 = ras, negatif = en saillie)

// -------------------------
// Poignee / prise en main
// -------------------------
largeur_barre_poignee = 30.0;  // largeur de la barre centrale de prehension
profondeur_poignee    = 7;     // profondeur de la cuvette depuis le dessus
ep_bord_tete          = 7.0;  // epaisseur du bord annulaire autour de la cuvette
c_biseau              = 3.0;   // taille du biseau sur les aretes de la tete (45 deg)

// -------------------------
// Allegement bouchon
// -------------------------
// Cavite cylindrique ouverte par le bas (cote interieur) = imprimable sans support
d_allegement_bouchon = 100.0;  // diametre du cylindre de soustraction (< d_corps_bouchon - 2*ep_paroi_min)
ep_paroi_min         = 3.5;    // epaisseur minimale de paroi conservee autour de la cavite

// -------------------------
// Marges verticales
// -------------------------
marge_assise_joint      = 0.5;    // jeu entre fond bouchon et fond alesage


// =====================================================
// PARAMETRES DERIVES (NE PAS MODIFIER DIRECTEMENT)
// =====================================================

// Hauteur totale
h_piece = ep_bride + ep_passage;

// Butee / fond d'alesage
z_butee = ep_bride;

// Joint
prof_gorge  = ep_joint * (1 - compression_joint);
d_joint_int = d_passage + marge_joint_interne;
d_joint_ext = d_joint_int + largeur_joint_radiale;

d_gorge_int = d_joint_int - jeu_joint;
d_gorge_ext = d_joint_ext + jeu_joint;

// Alesage principal
d_alesage = d_joint_ext + marge_alesage_sur_joint;

// Corps et bride
d_corps = d_alesage + 2 * epaisseur_matiere_corps;
d_bride = d_corps + 2 * largeur_radiale_bride;

// Cercle de percage bride
entraxe_vis = d_bride - marge_pcd_bride;

// Portee du bouchon sur le joint
d_portee_joint = d_joint_ext - 0.5;
h_portee_joint = 1.5;

// Position axiale de la face basse du bouchon verrouille
// Le corps (d_corps_bouchon) ne peut pas descendre sous z_butee (epaulement Ø alesage)
z_assise_bouchon = z_butee + marge_assise_joint;

// Bouchon
d_corps_bouchon = d_alesage - 2 * jeu_radial_bouchon;
r_corps_bouchon = d_corps_bouchon / 2;

// Ergots
r_ext_ergot = r_corps_bouchon + profondeur_ergot;
r_logement_int = d_alesage / 2;
r_logement_ext = r_ext_ergot + jeu_baionnette_radial;

// Tete du bouchon
d_tete_bouchon       = d_passage + marge_tete_sur_passage;
d_logement_tete      = d_tete_bouchon + jeu_logement_tete;
profondeur_logement_tete = h_tete_bouchon + retrait_tete;

// Poignee
// (largeur_barre_poignee est directement le parametre, pas un derive)

// Corps du bouchon
h_corps_bouchon = h_piece - profondeur_logement_tete - z_assise_bouchon;

// Position des ergots
z_ergot_centre = h_corps_bouchon - marge_ergot_sous_tete;

// Position axiale absolue des logements dans la femelle
z_verrou = z_assise_bouchon + z_ergot_centre;


// =====================================================
// OUTILS 2D
// =====================================================

function arc_pts(r, a1, a2, n=24) =
    [ for (i = [0:n]) [ r*cos(a1 + (a2-a1)*i/n), r*sin(a1 + (a2-a1)*i/n) ] ];

module secteur_annulaire_2d(r_int, r_ext, angle_deg) {
    intersection() {
        difference() {
            circle(r = r_ext);
            circle(r = r_int);
        }
        polygon(points =
            concat(
                [[0,0]],
                arc_pts(r_ext, -angle_deg/2, angle_deg/2, max(12, ceil(angle_deg/4))),
                [[0,0]]
            )
        );
    }
}

// Demi-disque 2D : plat a y=0, courbe vers y>0
module demi_disque_2d(d) {
    intersection() {
        circle(d = d);
        translate([-d/2, 0]) square([d, d/2]);
    }
}

// Deux demi-disques de chaque cote de la barre centrale
// plat contre la barre, arrondi vers le bord exterieur de la tete
module poches_poignee_encastree_2d() {
    // poche superieure
    translate([0,  largeur_barre_poignee/2])
        demi_disque_2d(longueur_poignee);

    // poche inferieure (mirroir)
    translate([0, -largeur_barre_poignee/2])
        mirror([0, 1, 0])
            demi_disque_2d(longueur_poignee);
}


// =====================================================
// GORGE DE JOINT
// =====================================================

module gorge_joint_plat() {
    difference() {
        cylinder(d = d_gorge_ext, h = prof_gorge + eps);
        translate([0,0,-eps])
            cylinder(d = d_gorge_int, h = prof_gorge + 3*eps);
    }
}


// =====================================================
// TROU + LAMAGE DE TETE
// =====================================================

module trou_avec_lamage_tete() {
    union() {
        translate([0,0,-eps])
            cylinder(d = d_trou_vis, h = ep_bride + 2*eps);

        translate([0,0,-eps])
            cylinder(d = d_tete_vis, h = h_tete_vis + eps);
    }
}


// =====================================================
// TROUS DE BRIDE
// =====================================================

module fixations_bride() {
    for (i = [0 : 360/nb_vis : 360 - 360/nb_vis]) {
        rotate([0,0,i])
            translate([entraxe_vis/2, 0, 0])
                trou_avec_lamage_tete();
    }
}


// =====================================================
// VOLUME EXTERIEUR FEMELLE
// =====================================================

module volume_exterieur() {
    union() {
        // bride arriere
        cylinder(d = d_bride, h = ep_bride);

        // corps cylindrique qui traverse la porte
        translate([0,0,ep_bride])
            cylinder(d = d_corps, h = ep_passage);
    }
}


// =====================================================
// LOGEMENTS DE BAIONNETTE FEMELLE
// =====================================================

module entree_verticale_baionnette(angle0) {
    rotate([0,0,angle0])
        translate([0,0,z_verrou - hauteur_ergot/2])
            linear_extrude(height = h_piece - (z_verrou - hauteur_ergot/2) + eps, convexity = 10)
                secteur_annulaire_2d(
                    r_logement_int,
                    r_logement_ext,
                    largeur_angulaire_ergot + jeu_baionnette_ang
                );
}

module canal_verrouillage_baionnette(angle0) {
    rotate([0,0,angle0 + angle_verrouillage/2])
        translate([0,0,z_verrou - hauteur_ergot/2])
            linear_extrude(height = hauteur_ergot + eps, convexity = 10)
                secteur_annulaire_2d(
                    r_logement_int,
                    r_logement_ext,
                    angle_verrouillage + largeur_angulaire_ergot + jeu_baionnette_ang
                );
}

module detente_baionnette(angle0) {
    rotate([0,0,angle0 + angle_verrouillage])
        translate([0,0,z_verrou - hauteur_ergot/2 - 0.15])
            linear_extrude(height = hauteur_ergot + 0.30, convexity = 10)
                secteur_annulaire_2d(
                    r_logement_int,
                    r_logement_ext,
                    largeur_angulaire_ergot + jeu_baionnette_ang + 2
                );
}

module logements_baionnette_femelle() {
    for (i = [0 : 360/nb_ergots : 360 - 360/nb_ergots]) {
        entree_verticale_baionnette(i);
        canal_verrouillage_baionnette(i);
        detente_baionnette(i);
    }
}


// =====================================================
// PIECE FEMELLE COMPLETE
// =====================================================

module piece_complete() {
    difference() {
        volume_exterieur();

        // 1) passage central traversant
        translate([0,0,-eps])
            cylinder(d = d_passage, h = h_piece + 2*eps);

        // 2) alesage principal
        translate([0,0,z_butee - eps])
            cylinder(d = d_alesage, h = h_piece - z_butee + 2*eps);

        // 3) gorge de joint au fond
        translate([0,0,z_butee - prof_gorge])
            gorge_joint_plat();

        // 4) logements de baionnette
        logements_baionnette_femelle();

        // 5) trous de bride
        fixations_bride();

        // 6) logement de tete pour bouchon en retrait
        translate([0,0,h_piece - profondeur_logement_tete + eps])
            cylinder(d = d_logement_tete, h = profondeur_logement_tete + 2*eps);
    }
}


// =====================================================
// ERGOT DE BAIONNETTE MALE
// =====================================================

module ergot_baionnette(angle0) {
    rotate([0,0,angle0])
        translate([0,0,z_ergot_centre - hauteur_ergot/2])
            linear_extrude(height = hauteur_ergot, convexity = 10)
                secteur_annulaire_2d(
                    r_corps_bouchon,
                    r_corps_bouchon + profondeur_ergot,
                    largeur_angulaire_ergot
                );
}

module ergots_baionnette() {
    for (i = [0 : 360/nb_ergots : 360 - 360/nb_ergots]) {
        ergot_baionnette(i);
    }
}


// =====================================================
// TETE DU BOUCHON : CUVETTE + BARRE DE PREHENSION
// =====================================================

// Tete = anneau (bord ep_bord_tete) + barre traversante + biseaux sur les aretes superieures
// Cuvette traversante : aucun pont, aucun support en impression tete-en-bas
module tete_bouchon() {
    d_cavite = d_tete_bouchon - 2 * ep_bord_tete;
    difference() {
        union() {
            // anneau exterieur
            difference() {
                cylinder(d = d_tete_bouchon, h = h_tete_bouchon);
                translate([0, 0, -eps])
                    cylinder(d = d_cavite, h = h_tete_bouchon + 2*eps);
            }
            // barre centrale
            intersection() {
                cylinder(d = d_cavite, h = h_tete_bouchon);
                translate([0, 0, h_tete_bouchon / 2])
                    cube([d_cavite, largeur_barre_poignee, h_tete_bouchon], center = true);
            }
        }

        // biseau sur l'arete interieure haute de la cuvette (anneau)
        translate([0, 0, h_tete_bouchon - c_biseau])
            cylinder(d1 = d_cavite, d2 = d_cavite + 2*c_biseau, h = c_biseau + eps);

        // biseau sur l'arete superieure de la barre cote y = +W/2
        // prisme triangulaire extrude le long de X (rotate [0,90,0] : Z->+X)
        translate([0, largeur_barre_poignee/2, h_tete_bouchon])
            rotate([0, 90, 0])
                linear_extrude(d_cavite + 2, center = true, convexity = 2)
                    polygon([[0, 0], [0, -c_biseau], [c_biseau, 0]]);

        // biseau sur l'arete superieure de la barre cote y = -W/2
        translate([0, -largeur_barre_poignee/2, h_tete_bouchon])
            rotate([0, 90, 0])
                linear_extrude(d_cavite + 2, center = true, convexity = 2)
                    polygon([[0, 0], [0, c_biseau], [c_biseau, 0]]);
    }
}


// =====================================================
// BOUCHON A BAIONNETTE
// =====================================================

module bouchon_baionnette() {
    difference() {
        union() {
            // 1) portee d'appui sur le joint
            cylinder(d = d_portee_joint, h = h_portee_joint);

            // 2) corps du bouchon
            cylinder(d = d_corps_bouchon, h = h_corps_bouchon);

            // 3) ergots
            ergots_baionnette();

            // 4) tete du bouchon
            translate([0,0,h_corps_bouchon])
                tete_bouchon();
        }

        // 5) allegement: cavite cylindrique ouverte par le bas
        //    s'arrete a ep_paroi_min sous la tete, ouverte cote interieur = pas de support
        translate([0, 0, -eps])
            cylinder(
                d = d_allegement_bouchon,
                h = h_corps_bouchon - ep_paroi_min + eps
            );
    }
}


// =====================================================
// SIMULATION COULEUR DE COUPE DU BOUCHON
// =====================================================

module tranche_coupe_bouchon(epaisseur = 0.25) {
    intersection() {
        bouchon_baionnette();

        translate([-d_tete_bouchon, -epaisseur/2, -10])
            cube([2*d_tete_bouchon, epaisseur, h_corps_bouchon + h_tete_bouchon + 30]);
    }
}

module affichage_bouchon(position_z = 0, rotation_z = 0) {
    translate([0,0,position_z])
        rotate([0,0,rotation_z]) {
            color(couleur_bouchon)
                bouchon_baionnette();

            color(couleur_coupe_bouchon)
                tranche_coupe_bouchon(epaisseur_tranche_coupe_bouchon);
        }
}


// =====================================================
// ASSEMBLAGE
// =====================================================

module assemblage() {
    color(couleur_femelle)
        piece_complete();

    if (show_bouchon) {
        if (bouchon_verrouille) {
            affichage_bouchon(z_assise_bouchon, angle_verrouillage);
        } else {
            affichage_bouchon(h_piece + 12, 0);
        }
    }
}


// =====================================================
// AFFICHAGE FINAL
// =====================================================

// Coupe verticale (demi-piece) — activee par mode_coupe
module vue_coupe_verticale() {
    if (mode_coupe) {
        difference() {
            assemblage();
            translate([-d_bride, 0, -10])
                cube([2*d_bride, d_bride, h_corps_bouchon + h_tete_bouchon + h_piece + 60]);
        }
    } else {
        assemblage();
    }
}

// Coupe verticale au travers d'un ergot — activee par mode_coupe_ergot
// Plan de coupe oriente a angle_verrouillage (centre de l'ergot en position fermee)
// Combinable avec mode_coupe pour obtenir une coupe quart-de-piece
if (mode_coupe_ergot) {
    difference() {
        vue_coupe_verticale();
        rotate([0, 0, angle_verrouillage])
            translate([-d_bride, 0, -10])
                cube([2*d_bride, d_bride, h_corps_bouchon + h_tete_bouchon + h_piece + 60]);
    }
} else {
    vue_coupe_verticale();
}
