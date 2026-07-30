-- ══════════════════════════════════════════
-- TechStore — Consultas Básicas SELECT
-- Autor: Deborah Torre
-- Fecha: 2026-03-30
-- ══════════════════════════════════════════

-- Configuración inicial: Creación y carga de la tabla de referencia
DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    order_id       INT,
    order_date     DATE,
    customer_id    INT,
    product_id     INT,
    product_name   VARCHAR(100),
    category       VARCHAR(50),
    quantity       INT,
    unit_price     DECIMAL(10,2),
    total_amount   DECIMAL(10,2)
);

INSERT INTO sales VALUES (1001, '2024-01-05', 201, 301, 'Laptop Pro 15',      'Computación', 2, 1200.00, 2400.00);
INSERT INTO sales VALUES (1002, '2024-01-08', 202, 302, 'Mouse Inalámbrico',  'Accesorios',  5,   28.00,  140.00);
INSERT INTO sales VALUES (1003, '2024-01-12', 203, 303, 'Monitor 4K 27"',     'Computación', 1,  450.00,  450.00);
INSERT INTO sales VALUES (1004, '2024-01-15', 201, 304, 'Teclado Mecánico',   'Accesorios',  3,   95.00,  285.00);
INSERT INTO sales VALUES (1005, '2024-02-03', 204, 305, 'Auriculares BT Pro', 'Audio',       2,  120.00,  240.00);
INSERT INTO sales VALUES (1006, '2024-02-10', 202, 301, 'Laptop Pro 15',      'Computación', 1, 1200.00, 1200.00);
INSERT INTO sales VALUES (1007, '2024-02-18', 205, 306, 'SSD Externo 1TB',    'Almacenamiento', 3, 130.00, 390.00);
INSERT INTO sales VALUES (1008, '2024-03-05', 203, 302, 'Mouse Inalámbrico',  'Accesorios',  8,   28.00,  224.00);
INSERT INTO sales VALUES (1009, '2024-03-12', 204, 303, 'Monitor 4K 27"',     'Computación', 2,  450.00,  900.00);
INSERT INTO sales VALUES (1010, '2024-03-20', 205, 304, 'Teclado Mecánico',   'Accesorios',  4,   95.00,  380.00);


-- ─────────────────────────────────────────────────────────────────────────
-- CONSULTA 1 — Exploración general
-- Selecciona todas las columnas de la tabla sales para entender su estructura.
-- ─────────────────────────────────────────────────────────────────────────
/* 
¿Cuándo tiene sentido usar SELECT * y cuándo no?
- Tiene sentido usarlo únicamente en entornos de desarrollo o fase exploratoria local, 
  cuando estás conociendo un set de datos nuevo y necesitás ver una vista previa rápida de todo.
- NO tiene sentido (y es una mala práctica) usarlo en entornos de producción o consultas analíticas 
  pesadas, ya que consume recursos innecesarios de red y memoria al traer columnas que quizás no se usan.
*/

SELECT * 
FROM sales;


-- ─────────────────────────────────────────────────────────────────────────
-- CONSULTA 2 — Selección específica
-- Selecciona únicamente las columnas customer_id, product_id y total_amount
-- (Nota: Cuidado de no dejar comas al final de la última columna antes del FROM)
-- ─────────────────────────────────────────────────────────────────────────

SELECT 
    customer_id, 
    product_id, 
    total_amount 
FROM sales;


-- ─────────────────────────────────────────────────────────────────────────
-- CONSULTA 3 — Nombres amigables con alias (AS)
-- Selecciona order_date, product_name y quantity renombrándolas en español 
-- utilizando snake_case para los stakeholders de finanzas.
-- ─────────────────────────────────────────────────────────────────────────

SELECT 
    order_date AS fecha_pedido, 
    product_name AS nombre_producto, 
    quantity AS cantidad_unidades 
FROM sales;
