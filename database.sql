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

   