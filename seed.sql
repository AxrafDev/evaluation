-- Insérer au moins 4 clients.
INSERT INTO clients(nom,prenom,email)
VALUES("cherdal","Achraf","example@gmail.com"),
("cccc","soufiane","example@yahoo.com"),
("aaaa","ousamma","example@mm.com"),
("bbbbbb","mohamed","example@inttt.com");
-- Insérer au moins 3 cartes de fidélité.
INSERT INTO cartes_fidelite(nomber,date_creation,client_id)
VALUES(245,"2023-02-06",1),
(365,"2023-03-06",3),
(425,"2023-07-12",2),
(758,"2023-03-09",4);
-- Insérer au moins 6 commandes.
INSERT INTO commandes(commande_date,montant_total,client_id)
VALUES("2022-04-03",90,1),
("2022-03-03",100,2),
("2022-02-03",200,2),
("2022-06-03",600,4),
("2022-04-06",40,3),
("2022-04-05",630,3);