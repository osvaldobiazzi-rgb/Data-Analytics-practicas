-- ==========================================================
-- BodegaTech - Script de Inventario
-- Autor: Osvaldo Biazzi
-- Fecha: 2026-11-28
-- Motor: SQL Server (SSMS)
-- ==========================================================

-- ----------------------------------------------------------
-- SECCION DDL: definicion de la estructura
-- ----------------------------------------------------------

-- DROP TABLE: elimina la tabla si ya existe, asi el script se
-- puede ejecutar varias veces sin errores.
DROP TABLE IF EXISTS inventario;

-- CREATE TABLE: crea la tabla del inventario.
CREATE TABLE inventario (
    -- INT: identificador numerico entero y unico. Es la clave
    -- primaria, por lo que no puede repetirse ni quedar vacio.
    id_producto     INT            NOT NULL PRIMARY KEY,

    -- VARCHAR(100): texto de longitud variable; 100 caracteres
    -- alcanzan para un nombre de producto y no se desperdicia
    -- espacio como pasaria con CHAR(100).
    nombre_producto VARCHAR(100)   NOT NULL,

    -- VARCHAR(50): las categorias son textos cortos (Audio,
    -- Accesorios), por eso un maximo de 50 es suficiente.
    categoria       VARCHAR(50)    NOT NULL,

    -- DECIMAL(10,2): tipo exacto para dinero (hasta 10 digitos,
    -- 2 decimales). No se usa FLOAT porque es aproximado y puede
    -- generar errores de redondeo en los precios.
    precio_unitario DECIMAL(10,2)  NOT NULL,

    -- INT: el stock es una cantidad entera de unidades.
    stock_actual    INT            NOT NULL,

    -- INT: umbral minimo de reposicion, tambien una cantidad entera.
    stock_minimo    INT            NOT NULL,

    -- DATE: solo importa el dia de ingreso, no la hora.
    fecha_ingreso   DATE           NOT NULL,

    -- TINYINT: numero entero pequeno (0 a 255) que ocupa 1 byte.
    -- Representa el estado: 1 = disponible, 0 = descontinuado.
    -- (En SQL Server no se usa TINYINT(1), eso es sintaxis de MySQL.)
    activo          TINYINT        NOT NULL
);

-- ----------------------------------------------------------
-- SECCION DML: trabajando con los datos
-- ----------------------------------------------------------

-- INSERT INTO: carga de los 10 productos iniciales. Se indican los
-- nombres de columnas para que el orden de los valores sea correcto.
INSERT INTO inventario
    (id_producto, nombre_producto, categoria, precio_unitario,
     stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES
    (1,  'Laptop Pro 15',       'Computación',    1200.00, 15,  3, '2024-01-10', 1),
    (2,  'Mouse Inalámbrico',   'Accesorios',       28.00, 80, 10, '2024-01-10', 1),
    (3,  'Monitor 4K 27"',      'Computación',     450.00, 12,  2, '2024-01-15', 1),
    (4,  'Teclado Mecánico',    'Accesorios',       95.00, 40,  5, '2024-01-15', 1),
    (5,  'Laptop Basic 14',     'Computación',     650.00, 20,  3, '2024-02-01', 1),
    (6,  'Auriculares BT Pro',  'Audio',           120.00, 35,  5, '2024-02-01', 1),
    (7,  'Hub USB-C 7 puertos', 'Accesorios',       45.00, 60, 10, '2024-02-10', 1),
    (8,  'Webcam HD 1080p',     'Accesorios',       85.00, 25,  5, '2024-02-10', 1),
    (9,  'SSD Externo 1TB',     'Almacenamiento',  130.00, 18,  3, '2024-03-01', 1),
    (10, 'Parlante Bluetooth',  'Audio',            60.00, 45,  8, '2024-03-01', 1);

-- UPDATE ventas del dia: se descuenta el stock vendido.
-- Cada UPDATE lleva WHERE para modificar solo ese producto.

-- Laptop Pro 15: 3 unidades vendidas (15 - 3 = 12)
UPDATE inventario
SET stock_actual = stock_actual - 3
WHERE id_producto = 1;

-- Mouse Inalambrico: 12 unidades vendidas (80 - 12 = 68)
UPDATE inventario
SET stock_actual = stock_actual - 12
WHERE id_producto = 2;

-- Auriculares BT Pro: 5 unidades vendidas (35 - 5 = 30)
UPDATE inventario
SET stock_actual = stock_actual - 5
WHERE id_producto = 6;

-- UPDATE producto descontinuado: la Webcam HD 1080p ya no esta
-- disponible por decision del proveedor.
UPDATE inventario
SET activo = 0
WHERE id_producto = 8;

-- SELECT de validacion: ver la tabla completa para confirmar
-- que los datos se cargaron y actualizaron correctamente.
SELECT * FROM inventario;
