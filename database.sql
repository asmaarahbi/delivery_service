CREATE DATABASE delivery_service;
USE delivery_service;

CREATE TABLE couriers(
    couriers_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(10)NOT NULL,
    vehicule_type ENUM("motorcycle", "car") NOT NULL,
    description TEXT
);

CREATE TABLE deliveries(
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    order_reference VARCHAR(100) NOT NULL,
    deliveries_description TEXT NOT NULL,
    amount DECIMAL(10,4) check(amount > 0) NOT NULL ,
    status ENUM("pending","delivered")NOT NULL,
    delivery_date DATE NOT NULL,
    couriers_id  INT NOT NULL,
    Foreign Key (couriers_id) REFERENCES couriers(id)
    );

ALTER TABLE couriers RENAME COLUMN couriers_id TO id ;
ALTER TABLE couriers RENAME COLUMN vehicule_type TO vehicle_type;

--insérer au minimum 6 livreurs dans la table couriers
INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
('Ahmed Benali', '0612345678', 'motorcycle', 'Livreur expérimenté'),
('Youssef Amrani', '0623456789', 'car', 'Livraison longue distance'),
('Sara Alaoui', '0634567890', 'motorcycle', 'Livreuse rapide'),
('Omar Idrissi', '0645678901', 'car', 'Livreur professionnel'),
('Salma Tazi', '0656789012', 'motorcycle', 'Spécialisée en livraison urbaine'),
('Hamza Karim', '0667890123', 'car', 'Disponible pour les grandes commandes');

--insérer au minimum 30 livraisons dans la table deliveries
INSERT INTO deliveries
(order_reference, deliveries_description, amount, status, delivery_date, couriers_id)
VALUES
('CMD001', 'Commande alimentaire', 150.00, 'delivered', '2026-09-05', 1),
('CMD002', 'Livraison vêtements', 250.00, 'pending', '2026-09-08', 2),
('CMD003', 'Commande électronique', 850.00, 'delivered', '2026-09-12', 3),
('CMD004', 'Livraison chaussures', 320.00, 'delivered', '2026-09-15', 4),
('CMD005', 'Commande accessoires', 120.00, 'pending', '2026-09-18', 5),
('CMD006', 'Livraison meubles', 1200.00, 'delivered', '2026-09-20', 6),
('CMD007', 'Commande livres', 180.00, 'pending', '2026-09-23', 1),
('CMD008', 'Livraison informatique', 950.00, 'delivered', '2026-09-25', 2),
('CMD009', 'Commande cosmétique', 90.00, 'delivered', '2026-09-28', 3),
('CMD010', 'Livraison téléphone', 2100.00, 'pending', '2026-09-30', 4),

('CMD011', 'Commande alimentaire', 200.00, 'delivered', '2026-10-03', 5),
('CMD012', 'Livraison vêtements', 450.00, 'pending', '2026-10-06', 6),
('CMD013', 'Commande électronique', 1500.00, 'delivered', '2026-10-09', 1),
('CMD014', 'Livraison chaussures', 380.00, 'delivered', '2026-10-12', 2),
('CMD015', 'Commande accessoires', 170.00, 'pending', '2026-10-15', 3),
('CMD016', 'Livraison meubles', 1800.00, 'delivered', '2026-10-18', 4),
('CMD017', 'Commande livres', 220.00, 'pending', '2026-10-21', 5),
('CMD018', 'Livraison ordinateur', 3200.00, 'delivered', '2026-10-24', 6),
('CMD019', 'Commande cosmétique', 110.00, 'delivered', '2026-10-27', 1),
('CMD020', 'Livraison tablette', 1300.00, 'pending', '2026-10-30', 2),

('CMD021', 'Commande alimentaire', 160.00, 'delivered', '2026-11-03', 3),
('CMD022', 'Livraison vêtements', 290.00, 'pending', '2026-11-06', 4),
('CMD023', 'Commande électronique', 2200.00, 'delivered', '2026-11-09', 5),
('CMD024', 'Livraison chaussures', 410.00, 'delivered', '2026-11-12', 6),
('CMD025', 'Commande accessoires', 140.00, 'pending', '2026-11-15', 1),
('CMD026', 'Livraison meubles', 2500.00, 'delivered', '2026-11-18', 2),
('CMD027', 'Commande livres', 190.00, 'pending', '2026-11-21', 3),
('CMD028', 'Livraison ordinateur', 2800.00, 'delivered', '2026-11-24', 4),
('CMD029', 'Commande cosmétique', 130.00, 'delivered', '2026-11-27', 5),
('CMD030', 'Livraison téléphone', 1900.00, 'pending', '2026-11-30', 6);
