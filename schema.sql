-- Créer la base de données.
CREATE DATABASE BOUTIQUE;
-- Créer la table des clients.
CREATE TABLE clients(
    id INT AUTO_INCREMENT,
    nom VARCHAR(20) NOT NULL,
    prenom VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    PRIMARY KEY(id)
)
-- Créer la table des cartes de fidélité.
    CREATE TABLE cartes_fidelite(
    id INT AUTO_INCREMENT,
    nomber INT NOT NULL UNIQUE,
    date_creation DATE NOT NULL,
    client_id INT NOT NULL,
    PRIMARY KEY(id),
    FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE CASCADE
    );
-- Créer la table des commandes.
CREATE TABLE commandes(
    id INT NOT NULL AUTO_INCREMENT,
    commande_date DATE NOT NULL,
    montant_total DECIMAL(8,2) NOT NULL,
    client_id INT NOT NULL,
    PRIMARY KEY(id),
    FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE CASCADE
);  