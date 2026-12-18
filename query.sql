-- 1. Lister tous les clients.
select nom,prenom,email from clients;
-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
select * from commandes WHERE montant_total <= 100;
-- 3. Lister les clients qui ont une carte de fidélité.
select c.nom,c.prenom,cd.nomber as "carte nomber" from clients as c
inner join cartes_fidelite as cd ON c.id = cd.client_id;
-- 4. Compter les commandes de chaque client, y compris les clients sans commande.
select c.nom ,c.prenom, count(cd.client_id) as "commandes nombre"  from clients as c
right join commandes as cd on c.id = cd.client_id 
group by c.id,c.nom,c.prenom;
-- 5. Calculer le montant total des commandes.
select sum(montant_total) as total from  commandes;
-- 6. Trouver le montant de la commande la plus chère.
select max(montant_total) as max from commandes;
-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.
select c.nom,c.prenom,count(cd.client_id) as nombre_de_commandes from clients as c
inner join commandes as cd ON cd.client_id = c.id
group by c.id,c.nom,c.prenom
having count(cd.client_id) >= 2
ORDER BY count(cd.client_id) DESC;
-- 8a. Insérer une commande de 120 MAD pour un client existant.
INSERT INTO commandes(commande_date,montant_total,client_id) VALUES("2020-07-02",120,4);
-- 8b. Modifier le montant de cette commande à 150 MAD.
UPDATE commandes set montant_total =  150 where montant_total = 120;
-- 8c. Supprimer cette même commande.
DELETE from commandes where montant_total = 150;