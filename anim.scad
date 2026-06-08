eps = 0.01;
$fn = 160;

// =====================================================
// PARAMETRES PRINCIPAUX
// =====================================================
// Ce sont les 3 parametres a modifier en usage normal

d_passage  = 120;   // diametre utile de passage
ep_bride   = 8;     // epaisseur de la bride
ep_passage = 20;    // longueur du corps de passage (hors bride)


// =====================================================
// PARAMETRES AVANCES (LAISSER TELS QUELS EN GENERAL)
// =====================================================

// -------------------------
// Affichage
// -------------------------
mode_coupe         = false;    // true = demi-piece ouverte
show_bouchon       = true;   // false au debut pour verifier la femelle
bouchon_verrouille = false;   // false = vue eclatee, true = position verrouillee (si animation inactive)

// -------------------------
// Animation
// -------------------------
animation_active = true;

// Position de depart du bouchon
hauteur_depart_animation = 50;

// Phases temporelles de l'animation (entre 0 et 1)
phase_descente_fin = 0.45;
phase_rotation_fin = 0.80;

// Rotation finale
rotation_finale_animation = 28;   // sera recalculee plus bas avec angle_verrouillage

// Couper pendant l'animation ?
// false = souvent plus lisible et plus fluide
mode_coupe_animation = true;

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
ep_joint                = 2.0;
compression_joint       = 0.20;
marge_joint_interne     = 2.0;     // sur diametre par rapport au passage
largeur_joint_radiale   = 10.0;    // largeur annulaire du joint (en diametre)
jeu_joint               = 0.20;

// -------------------------
// Matiere autour de l'alesage
// -------------------------
marge_alesage_sur_joint = 4.0;
epaisseur_matiere_corps = 16.0;
largeur_radiale_bride   = 26.0;

// -------------------------
// Fixation bride
// -------------------------
nb_vis          = 8;
marge_pcd_bride = 30.0;   // marge entre bord bride et cercle de percage
d_trou_vis      = 6.6;    // passage libre M6
d_tete_vis      = 11.5;
h_tete_vis      = 5.5;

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

// -------------------------
// Tete du bouchon en retrait
// -------------------------
marge_tete_sur_passage  = 30.0;
h_tete_bouchon          = 4.0;

// Logement de tete
jeu_logement_tete       = 0.5;
retrait_tete            = 0.4;   // tete 0.4 mm sous la surface

// -------------------------
// Poignee fente ergonomique
// -------------------------
ratio_longueur_fente       = 0.62;
ratio_largeur_fente        = 0.16;
ratio_elargissement_bouts  = 1.20;
profondeur_fente           = 2.4;
profondeur_evasement_fente = 0.8;
facteur_evasement_fente    = 1.10;

// -------------------------
// Marges verticales
// -------------------------
marge_ergot_sous_tete   = 2.4;
marge_assise_joint      = 0.10;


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
z_assise_bouchon = z_butee - prof_gorge + marge_assise_joint;

// Bouchon
d_corps_bouchon = d_alesage - 2 * jeu_radial_bouchon;
r_corps_bouchon = d_corps_bouchon / 2;

// Ergots
r_ext_ergot = r_corps_bouchon + profondeur_ergot;
r_logement_int = d_alesage / 2;
r_logement_ext = r_ext_ergot + jeu_baionnette_radial;

// Tete du bouchon
d_tete_bouchon           = d_passage + marge_tete_sur_passage;
d_logement_tete          = d_tete_bouchon + jeu_logement_tete;
profondeur_logement_tete = h_tete_bouchon + retrait_tete;

// Fente ergonomique
longueur_fente   = d_tete_bouchon * ratio_longueur_fente;
largeur_fente    = max(14, d_tete_bouchon * ratio_largeur_fente);
diam_bouts_fente = largeur_fente * ratio_elargissement_bouts;

// Corps du bouchon
h_corps_bouchon = h_piece - profondeur_logement_tete - z_assise_bouchon;

// Position des ergots
z_ergot_centre = h_corps_bouchon - marge_ergot_sous_tete;

// Position axiale absolue des logements dans la femelle
z_verrou = z_assise_bouchon + z_ergot_centre;

// Animation derivee
hauteur_depart_effective = h_piece + hauteur_depart_animation;
rotation_finale_effective = angle_verrouillage;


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

// Capsule 2D (rectangle a bouts ronds)
module capsule_2d(L, W) {
    hull() {
        translate([-(L/2 - W/2), 0])
            circle(d = W);
        translate([ (L/2 - W/2), 0])
            circle(d = W);
    }
}

// Fente ergonomique 2D
module fente_ergonomique_2d() {
    union() {
        capsule_2d(longueur_fente, largeur_fente);

        translate([-longueur_fente*0.28, 0])
            circle(d = diam_bouts_fente);

        translate([ longueur_fente*0.28, 0])
            circle(d = diam_bouts_fente);
    }
}


// =====================================================
// OUTILS ANIMATION
// =====================================================

function lerp(a, b, t) = a + (b - a) * t;
function clamp01(x) = x < 0 ? 0 : (x > 1 ? 1 : x);
function ease_in_out(x) = let(u = clamp01(x)) (u*u*(3 - 2*u));

function z_bouchon_anime(t) =
    (t < phase_descente_fin)
        ? lerp(
            hauteur_depart_effective,
            z_assise_bouchon,
            ease_in_out(t / phase_descente_fin)
          )
        : z_assise_bouchon;

function rotation_bouchon_anime(t) =
    (t < phase_descente_fin)
        ? 0
        : (t < phase_rotation_fin)
            ? lerp(
                0,
                rotation_finale_effective,
                ease_in_out((t - phase_descente_fin) / (phase_rotation_fin - phase_descente_fin))
              )
            : rotation_finale_effective;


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
        translate([0,0,z_verrou - hauteur_ergot/2 - 0.5])
            linear_extrude(height = hauteur_ergot + 1.0, convexity = 10)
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
// TETE DU BOUCHON AVEC FENTE ERGONOMIQUE
// =====================================================

module tete_bouchon() {
    difference() {
        // tete pleine
        cylinder(d = d_tete_bouchon, h = h_tete_bouchon);

        // 1) fente principale
        translate([0,0,h_tete_bouchon - profondeur_fente])
            linear_extrude(height = profondeur_fente + eps, convexity = 10)
                fente_ergonomique_2d();

        // 2) evasement de surface
        translate([0,0,h_tete_bouchon - profondeur_evasement_fente])
            linear_extrude(
                height = profondeur_evasement_fente + eps,
                scale = facteur_evasement_fente,
                convexity = 10
            )
                fente_ergonomique_2d();
    }
}


// =====================================================
// BOUCHON A BAIONNETTE
// =====================================================

module bouchon_baionnette() {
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

module affichage_bouchon_anime() {
    z_anim   = z_bouchon_anime($t);
    rot_anim = rotation_bouchon_anime($t);

    affichage_bouchon(z_anim, rot_anim);
}


// =====================================================
// ASSEMBLAGE
// =====================================================

module assemblage() {
    color(couleur_femelle)
        piece_complete();

    if (show_bouchon) {
        if (animation_active) {
            affichage_bouchon_anime();
        } else {
            if (bouchon_verrouille) {
                affichage_bouchon(z_assise_bouchon, angle_verrouillage);
            } else {
                affichage_bouchon(h_piece + 12, 0);
            }
        }
    }
}


// =====================================================
// AFFICHAGE FINAL
// =====================================================

mode_coupe_effectif = animation_active ? mode_coupe_animation : mode_coupe;

if (mode_coupe_effectif) {
    difference() {
        assemblage();

        translate([-d_bride, 0, -10])
            cube([2*d_bride, d_bride, h_corps_bouchon + h_tete_bouchon + h_piece + 80]);
    }
} else {
    assemblage();
}