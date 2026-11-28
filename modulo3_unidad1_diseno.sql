-- ============================================================
-- Archivo : modulo3_unidad1_diseno.sql
-- Motor   : SQL Server (SSMS)
-- Objetivo: definir las tablas clientes y productos de un
--           nuevo sistema de gestion de ventas (solo DDL).
-- ============================================================

-- ------------------------------------------------------------
-- Tabla: clientes
-- ------------------------------------------------------------
CREATE TABLE clientes (
    -- INT: el identificador es un numero entero, ocupa poco espacio
    -- y es rapido de comparar. PRIMARY KEY garantiza que no se repita
    -- ni quede vacio.
    id_cliente     INT           NOT NULL PRIMARY KEY,

    -- VARCHAR(100): texto de longitud variable. Un nombre rara vez
    -- supera los 100 caracteres y VARCHAR no desperdicia espacio
    -- como CHAR(100) cuando el nombre es corto.
    nombre         VARCHAR(100)  NOT NULL,

    -- VARCHAR(MAX): texto largo (hasta 2 GB) para una biografia o
    -- notas de extension impredecible. Es nullable porque un cliente
    -- puede no tener biografia (NULL = dato desconocido).
    perfil_bio     VARCHAR(MAX)  NULL,

    -- DATE: solo se necesita la fecha de registro, sin hora, asi que
    -- DATE es mas liviano y claro que DATETIME2.
    fecha_registro DATE          NOT NULL
);

-- ------------------------------------------------------------
-- Tabla: productos
-- ------------------------------------------------------------
CREATE TABLE productos (
    -- INT: identificador numerico entero y unico (clave primaria).
    id_producto    INT            NOT NULL PRIMARY KEY,

    -- VARCHAR(255): descripcion de longitud variable, con un maximo
    -- razonable para un texto corto de producto.
    descripcion    VARCHAR(255)   NOT NULL,

    -- DECIMAL(10,2): hasta 10 digitos en total, 2 de ellos decimales.
    -- Es un tipo exacto, ideal para dinero. No se usa FLOAT porque es
    -- aproximado y puede generar errores de redondeo en los precios.
    precio         DECIMAL(10,2)  NOT NULL,

    -- BIT: guarda 1 (verdadero) o 0 (falso). Es la forma natural y
    -- mas eficiente de indicar si el producto esta a la venta; un
    -- texto como 'SI'/'NO' ocuparia mas espacio y permitiria
    -- escribir valores inconsistentes.
    esta_activo    BIT            NOT NULL
);
