BEGIN;
CREATE SCHEMA cat201;
SET LOCAL search_path = cat201;
CREATE ROLE cat201_app LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT NOBYPASSRLS;
GRANT USAGE ON SCHEMA cat201 TO cat201_app;
CREATE TABLE users (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  username varchar(60) NOT NULL UNIQUE,
  email varchar(254) NOT NULL UNIQUE,
  password_hash varchar(200) NOT NULL,
  account_role varchar(10) DEFAULT 'user' NOT NULL CHECK (account_role IN ('user','admin')),
  cart_version bigint DEFAULT 0 NOT NULL
);
CREATE TABLE food_items (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name varchar(100) NOT NULL,
  description varchar(500),
  price numeric(10,2) NOT NULL CHECK (price > 0),
  image_url varchar(150) NOT NULL
);
CREATE TABLE cart (
  user_id integer REFERENCES users(id),
  food_id integer REFERENCES food_items(id),
  quantity integer NOT NULL CHECK (quantity BETWEEN 1 AND 99),
  PRIMARY KEY(user_id, food_id)
);
CREATE INDEX cart_by_food ON cart(food_id);
CREATE TABLE orders (
  id varchar(36) PRIMARY KEY,
  user_id integer NOT NULL REFERENCES users(id),
  status varchar(12) DEFAULT 'Pending' NOT NULL CHECK (status IN ('Pending','Completed','Cancelled')),
  created_at timestamptz DEFAULT CURRENT_TIMESTAMP NOT NULL
);
CREATE INDEX orders_by_user ON orders(user_id);
CREATE TABLE order_items (
  order_id varchar(36) REFERENCES orders(id),
  food_id integer,
  food_name varchar(100) NOT NULL,
  unit_price numeric(10,2) NOT NULL CHECK (unit_price > 0),
  quantity integer NOT NULL CHECK (quantity BETWEEN 1 AND 99),
  PRIMARY KEY(order_id, food_id)
);
INSERT INTO food_items(name,description,price,image_url)
VALUES ('Classic burger','Grilled patty with cheese and house sauce',11.90,'burger.jpg');
INSERT INTO food_items(name,description,price,image_url)
VALUES ('Smash burger','Crispy edges, melted cheese and pickles',15.50,'MSG-Smash-Burger-FT-RECIPE0124-d9682401f3554ef683e24311abdf342b.jpg');
GRANT SELECT ON ALL TABLES IN SCHEMA cat201 TO cat201_app;
GRANT INSERT(username,email,password_hash), UPDATE(cart_version) ON users TO cat201_app;
GRANT INSERT,UPDATE,DELETE ON food_items,cart TO cat201_app;
GRANT INSERT(id,user_id), UPDATE(status) ON orders TO cat201_app;
GRANT INSERT ON order_items TO cat201_app;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA cat201 TO cat201_app;
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
CREATE POLICY server_access ON users FOR ALL TO cat201_app USING (true) WITH CHECK (true);
ALTER TABLE food_items ENABLE ROW LEVEL SECURITY;
CREATE POLICY server_access ON food_items FOR ALL TO cat201_app USING (true) WITH CHECK (true);
ALTER TABLE cart ENABLE ROW LEVEL SECURITY;
CREATE POLICY server_access ON cart FOR ALL TO cat201_app USING (true) WITH CHECK (true);
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
CREATE POLICY server_access ON orders FOR ALL TO cat201_app USING (true) WITH CHECK (true);
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;
CREATE POLICY server_access ON order_items FOR ALL TO cat201_app USING (true) WITH CHECK (true);
COMMIT;
