-- base.sql : schéma corrigé (MySQL)
CREATE DATABASE IF NOT EXISTS transport_moto CHARACTER SET utf8mb4;
USE transport_moto;

CREATE TABLE IF NOT EXISTS conducteur (
    id_c INT AUTO_INCREMENT PRIMARY KEY,
    nom  VARCHAR(50) NOT NULL
);

-- versement_min : versement minimum journalier de la moto (partie 6 du sujet)
CREATE TABLE IF NOT EXISTS moto (
    id_m         INT AUTO_INCREMENT PRIMARY KEY,
    nom          VARCHAR(50) NOT NULL,
    versement_min INT NOT NULL DEFAULT 0 CHECK (versement_min >= 0)
);

CREATE TABLE IF NOT EXISTS depot (
    id_d INT AUTO_INCREMENT PRIMARY KEY,
    nom  VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS zone (
    id_z INT AUTO_INCREMENT PRIMARY KEY,
    nom  VARCHAR(50) NOT NULL
);

-- Distance en km pour chaque couple (dépôt, zone)
CREATE TABLE IF NOT EXISTS distance (
    id_depot INT NOT NULL,
    id_zone  INT NOT NULL,
    km       DECIMAL(6,2) NOT NULL CHECK (km > 0),
    PRIMARY KEY (id_depot, id_zone),
    CONSTRAINT fk_distance_depot FOREIGN KEY (id_depot) REFERENCES depot(id_d),
    CONSTRAINT fk_distance_zone  FOREIGN KEY (id_zone)  REFERENCES zone(id_z)
);

-- lieu_depart / lieu_livraison (texte libre) remplacés par id_depot / id_zone
CREATE TABLE IF NOT EXISTS tournee (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    id_conducteur INT NOT NULL,
    id_moto       INT NOT NULL,
    id_depot      INT NOT NULL,
    id_zone       INT NOT NULL,
    depart        DATETIME NOT NULL,
    arrivee       DATETIME NOT NULL,
    montant       INT NOT NULL,   -- recette (frais de livraison encaissés)
    carburant     INT NOT NULL,
    CONSTRAINT fk_tournee_conducteur FOREIGN KEY (id_conducteur) REFERENCES conducteur(id_c),
    CONSTRAINT fk_tournee_moto       FOREIGN KEY (id_moto)       REFERENCES moto(id_m),
    CONSTRAINT fk_tournee_distance   FOREIGN KEY (id_depot, id_zone) REFERENCES distance(id_depot, id_zone),
    CONSTRAINT ck_tournee_montant    CHECK (montant >= 0),
    CONSTRAINT ck_tournee_carburant  CHECK (carburant >= 0),
    CONSTRAINT ck_tournee_dates      CHECK (arrivee > depart)
    -- "montant > carburant" supprimé : une tournée déficitaire doit pouvoir être saisie
);

CREATE TABLE IF NOT EXISTS panne (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    id_moto    INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin   DATE NOT NULL,
    CONSTRAINT fk_panne_moto FOREIGN KEY (id_moto) REFERENCES moto(id_m),
    CONSTRAINT ck_panne_dates CHECK (date_fin >= date_debut)
);

-- Pourcentages de salaire historisés : on prend la ligne la plus récente
-- dont date_application <= jour du calcul, donc les anciens salaires ne changent pas.
CREATE TABLE IF NOT EXISTS parametre_salaire (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    date_application DATE NOT NULL,
    pct_atteint      DECIMAL(5,2) NOT NULL,  -- versement >= minimum (25 %)
    pct_non_atteint  DECIMAL(5,2) NOT NULL   -- versement <  minimum (8 %)
);



DELIMITER //
CREATE TRIGGER tournee_verif BEFORE INSERT ON tournee
FOR EACH ROW
BEGIN
    -- le conducteur est déjà en tournée
    IF EXISTS (SELECT 1 FROM tournee
               WHERE id_conducteur = NEW.id_conducteur
                 AND depart < NEW.arrivee AND arrivee > NEW.depart) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Conducteur déjà en tournée';
    END IF;

    -- la moto est déjà utilisée
    IF EXISTS (SELECT 1 FROM tournee
               WHERE id_moto = NEW.id_moto
                 AND depart < NEW.arrivee AND arrivee > NEW.depart) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Moto déjà utilisée';
    END IF;

    -- la moto est en panne
    IF EXISTS (SELECT 1 FROM panne
               WHERE id_moto = NEW.id_moto
                 AND date_debut <= DATE(NEW.arrivee)
                 AND date_fin   >= DATE(NEW.depart)) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Moto en panne';
    END IF;
END//
DELIMITER ;



