-- Store schema for the Crow's Foot ERD video (MySQL / MariaDB)
-- draw.io note: its SQL import (Arrange > Insert > Advanced > SQL) marks a
-- column PK if ANY table uses that name as a primary key. In orders,
-- customer_id is separated from its type by a TAB (not spaces) so draw.io
-- does not mislabel it as PK. MySQL doesn't care. Please keep the tab.
CREATE DATABASE IF NOT EXISTS store;
USE store;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name        VARCHAR(100) NOT NULL,
  email       VARCHAR(255) NOT NULL UNIQUE,
  city        VARCHAR(100)
);

CREATE TABLE orders (
  order_id    INT PRIMARY KEY,
  order_date  DATE NOT NULL,
  customer_id	INT NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  name       VARCHAR(100) NOT NULL,
  price      DECIMAL(10,2) NOT NULL
);

CREATE TABLE order_items (
  order_id   INT NOT NULL,
  product_id INT NOT NULL,
  quantity   INT NOT NULL,
  PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES orders (order_id),
  FOREIGN KEY (product_id) REFERENCES products (product_id)
);
