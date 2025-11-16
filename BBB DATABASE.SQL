CREATE DATABASE Beyond_Body_Butta
INSERT INTO products (sku, name, size_oz, price_usd, description) VALUES ('BBB16OZ', 'Beyond Body Butta 16oz', 16.00, 15.00, 'Fragrance-free organic moisturizer.')	
create table customers ( customer_id INT auto_increment primary key, first_name varchar(100) not null, last_name varchar(100) not null, email varchar (255) not null, phone varchar (20), city varchar(100), state varchar(20), aquisition_channel varchar(100) )
CREATE TABLE order_items (   order_item_id INT AUTO_INCREMENT PRIMARY KEY,   order_id INT NOT NULL,   product_id INT NOT NULL,   quantity INT NOT NULL,   price_per_unit DECIMAL(10,2) NOT NULL,   FOREIGN KEY (order_id) REFERENCES orders(order_id),   FOREIGN KEY (product_id) REFERENCES products(product_id) )
