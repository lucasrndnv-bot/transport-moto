

PRAGMA foreign_keys = ON;

CREATE TABLE conducteur (
    id_c INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(20) NOT NULL
);

CREATE TABLE moto (
    id_m INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(20) NOT NULL
);

CREATE TABLE tournee (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_conducteur INTEGER NOT NULL,
    id_moto INTEGER NOT NULL,
    lieu_depart VARCHAR(30) NOT NULL,
    lieu_livraison VARCHAR(30) NOT NULL,
    depart DATETIME NOT NULL,
    arrivee DATETIME NOT NULL,
    montant INTEGER NOT NULL,
    carburant INTEGER NOT NULL,
    CONSTRAINT fk_tournee_conducteur FOREIGN KEY (id_conducteur) REFERENCES conducteur(id_c),
    CONSTRAINT fk_tournee_moto FOREIGN KEY (id_moto) REFERENCES moto(id_m),
    CONSTRAINT ck_tournee_montant CHECK (montant > 0),
    CONSTRAINT ck_tournee_carburant CHECK (carburant > 0),
    CONSTRAINT ck_tournee_dates CHECK (arrivee > depart),
    CONSTRAINT ck_tournee_montant_carburant CHECK (montant > carburant)
);