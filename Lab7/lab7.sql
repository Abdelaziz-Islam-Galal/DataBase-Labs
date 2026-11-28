CREATE DATABASE IF NOT EXISTS `Order processing System`;
USE `Order processing System`;

CREATE TABLE customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL
);

CREATE TABLE `order` (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATETIME NOT NULL,
    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE item (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    unit_price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE order_item (
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES `order`(order_id),
    FOREIGN KEY (item_id) REFERENCES item(item_id)
);

CREATE TABLE warehouse (
    warehouse_id INT AUTO_INCREMENT PRIMARY KEY,
    warehouse_city VARCHAR(100) NOT NULL
);

CREATE TABLE shipment (
    order_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    ship_date DATETIME NOT NULL,
    PRIMARY KEY (order_id, warehouse_id),
    FOREIGN KEY (order_id) REFERENCES `order`(order_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id)
);

-- ---------------------------------------------------------------------------

-- Q.1
SELECT warehouse.warehouse_id, warehouse_city, COUNT(order_id) AS total_orders
FROM warehouse LEFT JOIN shipment ON warehouse.warehouse_id = shipment.warehouse_id
GROUP BY warehouse.warehouse_id, warehouse_city;

-- Q.2
SELECT customer_name, COUNT(order_id) AS total_orders
FROM customer LEFT JOIN `order` ON customer.customer_id = `order`.customer_id
GROUP BY customer.customer_id, customer_name; -- I did not specify customer_name as a key, so it is possible a name is repeated for different customers and the lab asked for "each customer"

-- Q.3
-- SELECT item_id
-- FROM (SELECT item_id FROM item) EXCEPT (SELECT item_id FROM order_item);
-- ERROR, it seems that MariaDB does not support EXCEPT
SELECT item.item_id
FROM item
WHERE NOT EXISTS (
    SELECT 1
    FROM order_item
    WHERE order_item.item_id = item.item_id
);