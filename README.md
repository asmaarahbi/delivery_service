# delivery_service
# Delivery Service

Base de données MySQL pour gérer des **livreurs** et leurs **livraisons**.

## ERD

![ERD](Untitled.png)

Un livreur peut avoir plusieurs livraisons (relation 1-N). Chaque livraison a un seul livreur.

## Tables

**couriers** : id, name, phone, vehicle_type (motorcycle / car), description

**deliveries** : id, order_reference, deliveries_description, amount, status (pending / delivered), delivery_date, couriers_id (clé étrangère vers couriers)

## Fichiers

- `database.sql` : crée la base et les tables
- `data.sql` : insère les données (6+ livreurs, 30+ livraisons), 1 modification, 1 suppression
- `queries.sql` : requêtes de recherche, de filtrage et de statistiques

## Ordre d'exécution

1. `database.sql`
2. `data.sql`
3. `queries.sql`

## Technologies

MySQL, Git