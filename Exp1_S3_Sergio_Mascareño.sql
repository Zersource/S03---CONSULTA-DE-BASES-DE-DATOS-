/* ========================================
   ACTIVIDAD: BASE DE DATOS INMOBILIARIA
   ======================================== */

-- ========================================
-- SECCIÓN 1: CREACIÓN DE TABLAS
-- ========================================

-- Tabla Cliente
CREATE TABLE cliente (
  numrut_cli    NUMBER(10) NOT NULL,
  dvrut_cli     VARCHAR2(1) NOT NULL,
  appaterno_cli VARCHAR2(15) NOT NULL,
  apmaterno_cli VARCHAR2(15) NOT NULL,
  nombre_cli    VARCHAR2(25) NOT NULL,
  direccion_cli VARCHAR2(60) NOT NULL,
  fonofijo_cli  NUMBER(15) NOT NULL,
  celular_cli   NUMBER(15),
  renta_cli     NUMBER(7) NOT NULL,
  CONSTRAINT pk_cliente PRIMARY KEY ( numrut_cli )
);

-- Tabla Empleado
CREATE TABLE empleado (
  numrut_emp       NUMBER(10) NOT NULL,
  dvrut_emp        VARCHAR2(1) NOT NULL,
  appaterno_emp    VARCHAR2(15) NOT NULL,
  apmaterno_emp    VARCHAR2(15) NOT NULL,
  nombre_emp       VARCHAR2(25) NOT NULL,
  sueldo_emp       NUMBER(7) NOT NULL,
  id_categoria_emp NUMBER(1),
  id_sucursal      NUMBER(3) NOT NULL,
  CONSTRAINT pk_empleado PRIMARY KEY ( numrut_emp )
);

-- Tabla Categoría Empleado
CREATE TABLE categoria_empleado (
  id_categoria_emp   NUMBER(1) NOT NULL,
  desc_categoria_emp VARCHAR2(30) NOT NULL,
  CONSTRAINT pk_categoria_empleado PRIMARY KEY ( id_categoria_emp )
);

-- Tabla Sucursal
CREATE TABLE sucursal (
  id_sucursal        NUMBER(3) NOT NULL,
  desc_sucursal      VARCHAR2(30) NOT NULL,
  CONSTRAINT pk_sucursal PRIMARY KEY ( id_sucursal )
);

-- Tabla Comuna
CREATE TABLE comuna (
  id_comuna     NUMBER(3) NOT NULL,
  nombre_comuna VARCHAR2(30) NOT NULL,
  CONSTRAINT pk_comuna PRIMARY KEY ( id_comuna )
);

-- Tabla Tipo Propiedad
CREATE TABLE tipo_propiedad (
  id_tipo_propiedad   VARCHAR2(1) NOT NULL,
  desc_tipo_propiedad VARCHAR2(30) NOT NULL,
  CONSTRAINT pk_tipo_propiedad PRIMARY KEY ( id_tipo_propiedad )
);

-- ========================================
-- SECCIÓN 2: INSERCIÓN DE DATOS
-- ========================================

-- Insertar Clientes
INSERT INTO cliente VALUES (12345678, '9', 'González', 'Pérez', 'Juan', 'Las Flores 123', 987654321, 912345678, 450000);
INSERT INTO cliente VALUES (87654321, 'K', 'Martínez', 'López', 'María', 'Los Rosales 456', 876543210, 998877665, 650000);
INSERT INTO cliente VALUES (11223344, '5', 'Silva', 'Castro', 'Pedro', 'El Bosque 789', 765432109, 987123456, 280000);
INSERT INTO cliente VALUES (99887766, '4', 'Ramírez', 'Soto', 'Carla', 'Av. Principal 321', 654321098, 976543210, 550000);

-- Insertar Categorías de Empleado
INSERT INTO categoria_empleado VALUES (1, 'Gerente');
INSERT INTO categoria_empleado VALUES (2, 'Supervisor');
INSERT INTO categoria_empleado VALUES (3, 'Ejecutivo de Arriendo');

-- Insertar Sucursales
INSERT INTO sucursal VALUES (10, 'Sucursal Las Condes');
INSERT INTO sucursal VALUES (20, 'Sucursal Santiago Centro');
INSERT INTO sucursal VALUES (30, 'Sucursal Providencia');

-- Insertar Empleados
INSERT INTO empleado VALUES (10001111, '1', 'Rojas', 'Mora', 'Ana', 1500000, 1, 10);
INSERT INTO empleado VALUES (10002222, '2', 'Vargas', 'Díaz', 'Carlos', 1200000, 2, 20);
INSERT INTO empleado VALUES (10003333, '3', 'Torres', 'Ruiz', 'Luis', 800000, 3, 30);
INSERT INTO empleado VALUES (10004444, '4', 'López', 'Vega', 'Patricia', 1100000, 2, 10);

-- Insertar Comunas
INSERT INTO comuna VALUES (80, 'Las Condes');
INSERT INTO comuna VALUES (81, 'Providencia');
INSERT INTO comuna VALUES (82, 'Santiago');

-- Insertar Tipos de Propiedad
INSERT INTO tipo_propiedad VALUES ('A', 'CASA');
INSERT INTO tipo_propiedad VALUES ('B', 'DEPARTAMENTO');
INSERT INTO tipo_propiedad VALUES ('C', 'LOCAL');

-- Insertar Propiedades
INSERT INTO propiedad VALUES (1001, 'Las Palmeras 100', 85.50, 3, 2, 650000, 50000, 'A', 80);
INSERT INTO propiedad VALUES (1002, 'Av. Central 200', 45.00, 2, 1, 420000, 35000, 'B', 81);
INSERT INTO propiedad VALUES (1003, 'Comercial 300', 120.00, NULL, 1, 380000, NULL, 'C', 82);
INSERT INTO propiedad VALUES (1004, 'Los Robles 400', 95.00, 4, 3, 750000, 60000, 'A', 80);
INSERT INTO propiedad VALUES (1005, 'Torre Norte 500', 50.00, 2, 2, 480000, 40000, 'B', 81);
INSERT INTO propiedad VALUES (1006, 'Plaza 600', 150.00, NULL, 2, 350000, NULL, 'C', 82);

COMMIT;

-- ========================================
-- SECCIÓN 3: CONSULTAS (CASOS)
-- ========================================

-- ========================================
-- CASO 1: LISTADO DE CLIENTES CON RANGO DE RENTA
-- ========================================
-- Descripción: Mostrar clientes con renta entre $200,000 y $700,000
--              que tengan celular registrado, clasificados por tramo
--              de renta y ordenados alfabéticamente.
-- ========================================

SELECT 
    TO_CHAR(numrut_cli, '99G999G999') || '-' || dvrut_cli AS "RUT Cliente",
    UPPER(TRIM(nombre_cli) || ' ' || TRIM(appaterno_cli) || ' ' || TRIM(apmaterno_cli)) AS "Nombre Completo Cliente",
    TRIM(direccion_cli) AS "Dirección Cliente",
    '$' || TO_CHAR(renta_cli, '999G999G999') AS "Renta Cliente",
    TO_CHAR(celular_cli) AS "Celular Cliente",
    CASE 
        WHEN renta_cli > 500000 THEN 'TRAMO 1'
        WHEN renta_cli BETWEEN 400000 AND 500000 THEN 'TRAMO 2'
        WHEN renta_cli BETWEEN 200000 AND 399999 THEN 'TRAMO 3'
        WHEN renta_cli < 200000 THEN 'TRAMO 4'
    END AS "Tramo Renta Cliente"
FROM cliente
WHERE 
    renta_cli BETWEEN 200000 AND 700000
    AND celular_cli IS NOT NULL
ORDER BY 
    UPPER(TRIM(nombre_cli) || ' ' || TRIM(appaterno_cli) || ' ' || TRIM(apmaterno_cli)) ASC;


-- ========================================
-- CASO 2: SUELDO PROMEDIO POR CATEGORÍA DE EMPLEADO
-- ========================================
-- Descripción: Mostrar el sueldo promedio de empleados agrupados
--              por categoría y sucursal, filtrando solo aquellos
--              con sueldo promedio igual o superior a $900,000.
-- ========================================

SELECT 
    ce.desc_categoria_emp AS "Categoría Empleado",
    s.desc_sucursal AS "Sucursal",
    COUNT(e.numrut_emp) AS "Cantidad Empleados",
    '$' || TO_CHAR(AVG(e.sueldo_emp), '999G999G999') AS "Sueldo Promedio"
FROM empleado e
INNER JOIN categoria_empleado ce ON e.id_categoria_emp = ce.id_categoria_emp
INNER JOIN sucursal s ON e.id_sucursal = s.id_sucursal
GROUP BY 
    ce.desc_categoria_emp,
    s.desc_sucursal
HAVING 
    AVG(e.sueldo_emp) >= 900000
ORDER BY 
    AVG(e.sueldo_emp) DESC,
    ce.desc_categoria_emp ASC;


-- ========================================
-- CASO 3: ARRIENDO PROMEDIO POR TIPO DE PROPIEDAD
-- ========================================
-- Descripción: Calcular el arriendo promedio y superficie promedio
--              por tipo de propiedad, clasificando automáticamente
--              según rangos de precio.
-- ========================================

SELECT 
    tp.desc_tipo_propiedad AS "Tipo Propiedad",
    COUNT(p.nro_propiedad) AS "Total Propiedades",
    '$' || TO_CHAR(AVG(p.valor_arriendo), '999G999') AS "Arriendo Promedio",
    TO_CHAR(AVG(p.superficie), '999.99') || ' m²' AS "Superficie Promedio",
    CASE 
        WHEN AVG(p.valor_arriendo) < 400000 THEN 'Económico'
        WHEN AVG(p.valor_arriendo) BETWEEN 400000 AND 600000 THEN 'Medio'
        WHEN AVG(p.valor_arriendo) > 600000 THEN 'Alto'
    END AS "Clasificación"
FROM propiedad p
INNER JOIN tipo_propiedad tp ON p.id_tipo_propiedad = tp.id_tipo_propiedad
GROUP BY 
    tp.desc_tipo_propiedad,
    tp.id_tipo_propiedad
ORDER BY 
    AVG(p.valor_arriendo) DESC;

-- ========================================
-- FIN DEL SCRIPT
-- ========================================