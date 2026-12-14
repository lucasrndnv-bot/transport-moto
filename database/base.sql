DROP DATABASE IF EXISTS transport_moto;
CREATE DATABASE transport_moto CHARACTER SET utf8mb4;
USE transport_moto;
 
CREATE TABLE conducteur (
    id_c INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL
);
 
CREATE TABLE moto (
    id_m INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(20) NOT NULL UNIQUE
);
 
CREATE TABLE depot (
    id_d INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(30) NOT NULL UNIQUE
);
 
CREATE TABLE zone (
    id_z INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(30) NOT NULL UNIQUE
);
 
-- distance connue a l'avance pour chaque couple (depot, zone)
CREATE TABLE trajet (
    id_t INT AUTO_INCREMENT PRIMARY KEY,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    distance_km DECIMAL(6,2) NOT NULL,
    UNIQUE (id_depot, id_zone),
    FOREIGN KEY (id_depot) REFERENCES depot(id_d),
    FOREIGN KEY (id_zone) REFERENCES zone(id_z),
    CHECK (distance_km > 0)
);
 
CREATE TABLE tournee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_conducteur INT NOT NULL,
    id_moto INT NOT NULL,
    id_trajet INT NOT NULL,
    depart DATETIME NOT NULL,
    arrivee DATETIME NOT NULL,
    montant INT NOT NULL,
    carburant INT NOT NULL,
    FOREIGN KEY (id_conducteur) REFERENCES conducteur(id_c),
    FOREIGN KEY (id_moto) REFERENCES moto(id_m),
    FOREIGN KEY (id_trajet) REFERENCES trajet(id_t),
    CHECK (arrivee > depart),
    CHECK (montant >= 0),
    CHECK (carburant >= 0)
);
 
-- date_fin NULL : la moto est encore en panne
CREATE TABLE panne (
    id_p INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NULL,
    FOREIGN KEY (id_moto) REFERENCES moto(id_m),
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
);
 
-- historique : on ajoute une ligne, on ne modifie pas les anciennes
CREATE TABLE versement_min (
    id_moto INT NOT NULL,
    date_effet DATE NOT NULL,
    montant INT NOT NULL,
    PRIMARY KEY (id_moto, date_effet),
    FOREIGN KEY (id_moto) REFERENCES moto(id_m),
    CHECK (montant >= 0)
);
 
CREATE TABLE taux_salaire (
    date_effet DATE PRIMARY KEY,
    taux_atteint DECIMAL(5,2) NOT NULL,
    taux_non_atteint DECIMAL(5,2) NOT NULL,
    CHECK (taux_atteint BETWEEN 0 AND 100),
    CHECK (taux_non_atteint BETWEEN 0 AND 100)
);
 