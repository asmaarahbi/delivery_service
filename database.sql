CREATE DATABASE delivery_service;
USE delivery_service;

CREATE TABLE couriers(
    couriers_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(10)NOT NULL,
    vehicule_type ENUM("motorcycle", "car") NOT NULL,
    description TEXT
);
