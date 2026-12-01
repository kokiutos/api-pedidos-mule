-- Esquema y datos de ejemplo (ficticios)
CREATE TABLE clientes (
  id      SERIAL PRIMARY KEY,
  nombre  VARCHAR(100) NOT NULL,
  email   VARCHAR(120) NOT NULL UNIQUE,
  ciudad  VARCHAR(60)  NOT NULL
);

CREATE TABLE pedidos (
  id          SERIAL PRIMARY KEY,
  cliente_id  INT NOT NULL REFERENCES clientes(id),
  fecha       TIMESTAMP NOT NULL DEFAULT NOW(),
  estado      VARCHAR(20) NOT NULL DEFAULT 'CREADO'
              CHECK (estado IN ('CREADO','PAGADO','ENVIADO','CANCELADO')),
  total       NUMERIC(12,2) NOT NULL DEFAULT 0
);

CREATE TABLE pedido_items (
  id               SERIAL PRIMARY KEY,
  pedido_id        INT NOT NULL REFERENCES pedidos(id) ON DELETE CASCADE,
  producto         VARCHAR(100) NOT NULL,
  cantidad         INT NOT NULL CHECK (cantidad > 0),
  precio_unitario  NUMERIC(12,2) NOT NULL CHECK (precio_unitario >= 0)
);

INSERT INTO clientes (nombre, email, ciudad) VALUES
  ('Ana Restrepo',   'ana.restrepo@example.com',   'Medellín'),
  ('Carlos Gómez',   'carlos.gomez@example.com',   'Bogotá'),
  ('Laura Martínez', 'laura.martinez@example.com', 'Cali');

INSERT INTO pedidos (cliente_id, estado, total) VALUES
  (1, 'PAGADO',  185000),
  (1, 'CREADO',   42000),
  (2, 'ENVIADO', 310000);

INSERT INTO pedido_items (pedido_id, producto, cantidad, precio_unitario) VALUES
  (1, 'Teclado mecánico', 1, 150000),
  (1, 'Mouse inalámbrico', 1,  35000),
  (2, 'Cable USB-C',       2,  21000),
  (3, 'Monitor 24"',       1, 310000);
