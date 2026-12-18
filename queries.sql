--modifier une livraison existante
UPDATE deliveries SET status = "delivered" WHERE id = 2 ;

-- supprimer une livraison existante
DELETE FROM deliveries WHERE id = 2 ;

--=======SQL — Recherche et filtrage des livraisons==========


--afficher toutes les livraisons enregistrées
SELECT*FROM deliveries;

--afficher uniquement les livraisons en attente
SELECT*FROM deliveries where status = "pending";

--afficher uniquement les livraisons effectuées.
SELECT*FROM deliveries WHERE status = "delivered";

--rechercher les livraisons dont le montant dépasse 500 DH
SELECT*FROM deliveries WHERE amount > 500 ;

--je vais afficher les livraisons effectuées entre deux dates
SELECT*FROM deliveries WHERE (delivery_date BETWEEN "2026-09-01" AND "2026-10-01");

--rechercher les livraisons associées à un livreur précis.
SELECT*FROM deliveries WHERE couriers_id = 2 ;

--rechercher les livraisons dont la description contient un mot précis
SELECT*FROM deliveries WHERE deliveries_description LIKE ("%livraison%");

--afficher les livraisons triées par date ou par montant.
SELECT*FROM deliveries ORDER BY(delivery_date OR amount);

--afficher les 5 livraisons ayant les montants les plus élevés.
SELECT*FROM deliveries ORDER BY amount LIMIT 5 ;

--afficher les 10 dernières livraisons enregistrées.
SELECT*FROM deliveries ORDER BY id DESC LIMIT 10;

--==============SQL — Calculs et statistiques sur les livraisons================

--calculer le montant total des livraisons.
SELECT SUM(amount) FROM deliveries;

--calculer le montant total des livraisons effectuées.
SELECT SUM(amount) FROM deliveries WHERE status = 'delivered';

--calculer le montant total des livraisons en attente.
SELECT SUM(amount) FROM deliveries WHERE status = 'pending';

--calculer le nombre total de livraisons.
SELECT COUNT(*) FROM deliveries ;

--calculer le montant moyen des livraisons.
SELECT AVG(amount) FROM deliveries;

--identifier la livraison ayant le montant le plus élevé.
SELECT*FROM deliveries where amount = ( SELECT MAX(amount) FROM deliveries);

--identifier la livraison ayant le montant le moins élevé.
SELECT*FROM deliveries where amount = ( SELECT MIN(amount) FROM deliveries);

--je vais calculer le montant total des livraisons effectuées pendant un mois précis.
SELECT SUM(amount) FROM deliveries WHERE MONTH(delivery_date) = 11;

--je vais calculer le nombre total de livraisons effectuées pendant un mois précis.
SELECT COUNT(*) FROM deliveries WHERE MONTH(delivery_date) = 11;

--afficher chaque livraison avec le nom du livreur responsable en utilisant une jointure.
SELECT d.*, c.name FROM deliveries as d
INNER JOIN couriers as c
ON d.couriers_id = c.id;

--afficher tous les livreurs avec le nombre de livraisons associées, y compris ceux qui n'ont effectué aucune livraison.
SELECT c.name , COUNT(d.couriers_id) as number FROM couriers as c
LEFT JOIN deliveries as d
on d.couriers_id=c.id
GROUP BY c.id ;