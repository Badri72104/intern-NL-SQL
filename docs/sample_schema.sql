CREATE TABLE hubs (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  city TEXT
);

CREATE TABLE customers (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  contact TEXT
);

CREATE TABLE shipments (
  id SERIAL PRIMARY KEY,
  origin TEXT,
  destination TEXT,
  ship_date DATE,
  delivery_date DATE,
  status TEXT,
  hub_id INTEGER REFERENCES hubs(id)
);

CREATE TABLE orders (
  id SERIAL PRIMARY KEY,
  customer_id INTEGER REFERENCES customers(id),
  amount NUMERIC,
  created_at DATE
);

INSERT INTO hubs (name, city) VALUES ('Hub-A','Mumbai'),('Hub-B','Bengaluru');
INSERT INTO customers (name, contact) VALUES ('Acme Corp','acme@example.com'),('Beta Ltd','beta@example.com');
INSERT INTO shipments (origin,destination,ship_date,delivery_date,status,hub_id)
VALUES
('Chennai','Mumbai','2025-11-01','2025-11-05','Delivered',1),
('Delhi','Bengaluru','2025-11-20',NULL,'In Transit',2),
('Mumbai','Chennai','2025-11-02','2025-11-03','Delivered',1);

INSERT INTO orders (customer_id, amount, created_at) VALUES (1, 1000.50, '2025-10-15'), (2, 250.00, '2025-11-10');
