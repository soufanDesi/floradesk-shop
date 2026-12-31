CREATE DATABASE IF NOT EXISTS floradesk_shop;
USE floradesk_shop;

CREATE TABLE categorie (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE client (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL
);

CREATE TABLE gestionnaire (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL
);

CREATE TABLE plante (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prix_vente DECIMAL(8,2) NOT NULL CHECK (prix_vente > 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    seuil_alerte INT NOT NULL DEFAULT 0 CHECK (seuil_alerte >= 0),
    categorie_id INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
);

CREATE TABLE commande (
    id INT PRIMARY KEY AUTO_INCREMENT,
    date_commande DATE NOT NULL,
    statut VARCHAR(20) NOT NULL DEFAULT 'en attente',
    client_id INT NOT NULL,
    CHECK (statut IN ('en attente', 'livrée', 'annulée')),
    FOREIGN KEY (client_id) REFERENCES client(id)
);

CREATE TABLE ligne_commande (
    commande_id INT NOT NULL,
    plante_id INT NOT NULL,
    quantite INT NOT NULL CHECK (quantite > 0),
    prix_unitaire DECIMAL(8,2) NOT NULL CHECK (prix_unitaire > 0),
    PRIMARY KEY (commande_id, plante_id),
    FOREIGN KEY (commande_id) REFERENCES commande(id),
    FOREIGN KEY (plante_id) REFERENCES plante(id)
);