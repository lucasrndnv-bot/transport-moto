-- donnees.sql : toutes les données (conducteurs, motos, dépôts, zones, distances, salaires, pannes, tournées)
-- À exécuter APRÈS la création des tables (base.sql).
-- INSERT IGNORE : pas d'erreur si les lignes de départ existent déjà.
USE transport_moto;

INSERT IGNORE INTO conducteur (id_c, nom) VALUES
(1, 'Rakoto'),
(2, 'Rabe'),
(3, 'Randria'),
(4, 'Rasoa');

INSERT IGNORE INTO moto (id_m, nom, versement_min) VALUES
(1, 'Moto 1', 40000),
(2, 'Moto 2', 40000),
(3, 'Moto 3', 35000),
(4, 'Moto 4', 45000);

INSERT IGNORE INTO depot (id_d, nom) VALUES
(1, 'Andraharo'),
(2, 'Anosizato');

INSERT IGNORE INTO zone (id_z, nom) VALUES
(1, 'Analakely'),
(2, 'Ivandry'),
(3, 'Ankorondrano'),
(4, 'Itaosy');

INSERT IGNORE INTO distance (id_depot, id_zone, km) VALUES
(1, 1, 6.5),
(1, 2, 5.0),
(1, 3, 3.0),
(1, 4, 9.0),
(2, 1, 5.5),
(2, 2, 10.0),
(2, 3, 7.5),
(2, 4, 4.0);

INSERT IGNORE INTO parametre_salaire (id, date_application, pct_atteint, pct_non_atteint) VALUES
(1, '2000-01-01', 25, 8);

-- Pannes (insérées avant les tournées pour que le trigger puisse les vérifier)
INSERT INTO panne (id_moto, date_debut, date_fin) VALUES
(3, '2026-12-10', '2026-12-11'),   -- Moto 3 en panne 2 jours
(1, '2026-12-12', '2026-12-12');   -- Moto 1 en panne 1 jour

-- Tournées : (conducteur, moto, dépôt, zone, départ, arrivée, montant, carburant)

-- Lundi 8 décembre 2026
INSERT INTO tournee (id_conducteur, id_moto, id_depot, id_zone, depart, arrivee, montant, carburant) VALUES
(1, 1, 1, 1, '2026-12-08 07:00:00', '2026-12-08 08:30:00', 20000, 4000),
(1, 1, 1, 3, '2026-12-08 09:00:00', '2026-12-08 10:00:00', 15000, 2500),
(1, 1, 2, 4, '2026-12-08 10:30:00', '2026-12-08 11:30:00', 18000, 3000),
(2, 2, 1, 2, '2026-12-08 07:30:00', '2026-12-08 08:30:00', 17000, 3000),
(2, 2, 2, 3, '2026-12-08 09:00:00', '2026-12-08 10:15:00', 19000, 3500);

-- Mardi 9 décembre 2026 (Rakoto passe sur la Moto 2, Rabe sur la Moto 1)
INSERT INTO tournee (id_conducteur, id_moto, id_depot, id_zone, depart, arrivee, montant, carburant) VALUES
(1, 2, 2, 1, '2026-12-09 07:00:00', '2026-12-09 08:15:00', 20000, 3500),
(1, 2, 1, 4, '2026-12-09 09:00:00', '2026-12-09 10:30:00', 24000, 4500),
(1, 2, 2, 2, '2026-12-09 11:00:00', '2026-12-09 12:30:00', 25000, 5000),
(2, 1, 1, 3, '2026-12-09 07:30:00', '2026-12-09 08:30:00', 15000, 2500),
(2, 1, 2, 4, '2026-12-09 09:00:00', '2026-12-09 10:00:00', 18000, 3000),
(3, 3, 2, 3, '2026-12-09 08:00:00', '2026-12-09 09:15:00', 19000, 3500),
(3, 3, 1, 1, '2026-12-09 10:00:00', '2026-12-09 11:30:00', 20000, 4000),
(4, 4, 1, 4, '2026-12-09 08:00:00', '2026-12-09 09:30:00', 24000, 4500),
(4, 4, 2, 2, '2026-12-09 10:00:00', '2026-12-09 11:45:00', 26000, 5500);

-- Mercredi 10 décembre 2026 (Moto 3 en panne)
INSERT INTO tournee (id_conducteur, id_moto, id_depot, id_zone, depart, arrivee, montant, carburant) VALUES
(3, 2, 1, 2, '2026-12-10 07:00:00', '2026-12-10 08:00:00', 17000, 3000),
(3, 2, 1, 1, '2026-12-10 08:30:00', '2026-12-10 10:00:00', 20000, 4000),
(1, 1, 2, 1, '2026-12-10 07:30:00', '2026-12-10 08:45:00', 20000, 3500),
(1, 1, 1, 4, '2026-12-10 09:30:00', '2026-12-10 11:00:00', 24000, 4500),
(4, 4, 2, 4, '2026-12-10 08:00:00', '2026-12-10 09:00:00', 16000, 2500),
(4, 4, 1, 3, '2026-12-10 09:30:00', '2026-12-10 10:30:00', 15000, 2500);

-- Jeudi 11 décembre 2026 (Moto 3 toujours en panne)
INSERT INTO tournee (id_conducteur, id_moto, id_depot, id_zone, depart, arrivee, montant, carburant) VALUES
(2, 2, 2, 2, '2026-12-11 08:00:00', '2026-12-11 09:45:00', 25000, 5000),
(4, 4, 1, 1, '2026-12-11 08:00:00', '2026-12-11 09:30:00', 20000, 4000);

-- Vendredi 12 décembre 2026 (Moto 1 en panne)
INSERT INTO tournee (id_conducteur, id_moto, id_depot, id_zone, depart, arrivee, montant, carburant) VALUES
(3, 3, 2, 3, '2026-12-12 08:00:00', '2026-12-12 09:15:00', 19000, 3500),
(2, 2, 1, 3, '2026-12-12 08:00:00', '2026-12-12 09:00:00', 15000, 2500);