USE floradesk_shop;

INSERT INTO categorie (nom) VALUES
('Intérieur'),
('Extérieur'),
('Aromatique');

INSERT INTO plante (nom, prix_vente, stock, seuil_alerte, categorie_id) VALUES
('Aloe Vera', 50, 10, 3, 1),
('Rose', 35, 15, 5, 2),
('Basilic', 25, 20, 4, 3),
('Menthe', 15, 12, 3, 3),
('Lavande', 40, 8, 2, 2);

INSERT INTO client (nom, ville, telephone, email, mot_de_passe) VALUES
('Ahmed', 'Agadir', '0600000001', 'ahmed@example.com', '$2y$12$/0GUtajrSF.7mi8uAKQ2r.MM7B/Y2Z4t3sHENMiK6idSPLRhf36yq'),
('Sara', 'Safi', '0600000002', 'sara@example.com', '$2y$12$W5mrHD2vlqpryyE6VEydxuQoaFuBaNc3ptLWVJw8xWIyst4X1vVja');

INSERT INTO gestionnaire (nom, telephone, email, mot_de_passe) VALUES
('Admin 1', '0600000003', 'admin1@example.com', '$2y$12$zotVhH2K2Sg1Eh3yKR/JnuGCYlaVT6gmIdX9uBFMt0P/f9f0gcw1u'),
('Admin 2', '0600000004', 'admin2@example.com', '$2y$12$wN2nDHHfWk5sPLRR9hGl3.fcpv6yLrcaFaX889iFMtzVfcL5MgGSu');