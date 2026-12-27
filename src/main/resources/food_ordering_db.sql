-- Run once with SQL*Plus in an empty, dedicated Oracle schema.
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK
CREATE TABLE users (
  id NUMBER(9) PRIMARY KEY,
  username VARCHAR2(60 CHAR) NOT NULL UNIQUE,
  email VARCHAR2(254 CHAR) NOT NULL UNIQUE,
  password_hash VARCHAR2(200) NOT NULL,
  account_role VARCHAR2(10) DEFAULT 'user' NOT NULL CHECK (account_role IN ('user','admin')),
  cart_version NUMBER(18) DEFAULT 0 NOT NULL
);
CREATE SEQUENCE user_ids MAXVALUE 999999999;
CREATE OR REPLACE TRIGGER users_insert BEFORE INSERT ON users FOR EACH ROW
BEGIN
  :new.id := user_ids.NEXTVAL;
END;
/
CREATE TABLE food_items (
  id NUMBER(9) PRIMARY KEY,
  name VARCHAR2(100 CHAR) NOT NULL,
  description VARCHAR2(500 CHAR),
  price NUMBER(10,2) NOT NULL CHECK (price > 0),
  image_url VARCHAR2(150) NOT NULL
);
CREATE SEQUENCE food_ids MAXVALUE 999999999;
CREATE OR REPLACE TRIGGER food_insert BEFORE INSERT ON food_items FOR EACH ROW
BEGIN
  :new.id := food_ids.NEXTVAL;
END;
/
CREATE TABLE cart (
  user_id NUMBER(9) REFERENCES users(id),
  food_id NUMBER(9) REFERENCES food_items(id),
  quantity NUMBER(2) NOT NULL CHECK (quantity BETWEEN 1 AND 99),
  PRIMARY KEY(user_id, food_id)
);
CREATE INDEX cart_by_food ON cart(food_id);
CREATE TABLE orders (
  id VARCHAR2(36) PRIMARY KEY,
  user_id NUMBER(9) NOT NULL REFERENCES users(id),
  status VARCHAR2(12) DEFAULT 'Pending' NOT NULL CHECK (status IN ('Pending','Completed','Cancelled')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);
CREATE INDEX orders_by_user ON orders(user_id);
CREATE TABLE order_items (
  order_id VARCHAR2(36) REFERENCES orders(id),
  food_id NUMBER(9),
  food_name VARCHAR2(100 CHAR) NOT NULL,
  unit_price NUMBER(10,2) NOT NULL CHECK (unit_price > 0),
  quantity NUMBER(2) NOT NULL CHECK (quantity BETWEEN 1 AND 99),
  PRIMARY KEY(order_id, food_id)
);
INSERT INTO food_items(name,description,price,image_url)
VALUES ('Classic burger','Grilled patty with cheese and house sauce',11.90,'burger.jpg');
INSERT INTO food_items(name,description,price,image_url)
VALUES ('Smash burger','Crispy edges, melted cheese and pickles',15.50,'MSG-Smash-Burger-FT-RECIPE0124-d9682401f3554ef683e24311abdf342b.jpg');
COMMIT;
