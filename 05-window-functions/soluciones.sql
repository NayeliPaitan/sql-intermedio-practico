-- ============================================================
--  BlakeDev - By Nayeli Paitan | SQL Intermedio — Window Functions SOLUCIONES
-- ============================================================
USE empresa_db;

-- EJERCICIO 1
SELECT
  e.nombre, d.nombre AS departamento, e.salario,
  ROW_NUMBER() OVER (PARTITION BY e.departamento_id ORDER BY e.salario DESC) AS fila
FROM empleados e
INNER JOIN departamentos d ON e.departamento_id = d.id;

-- EJERCICIO 2
SELECT
  e.nombre, d.nombre AS departamento, e.salario,
  RANK() OVER (PARTITION BY e.departamento_id ORDER BY e.salario DESC) AS ranking
FROM empleados e
INNER JOIN departamentos d ON e.departamento_id = d.id;

-- EJERCICIO 3
SELECT
  e.nombre AS vendedor,
  v.fecha, v.monto,
  LAG(v.monto) OVER (PARTITION BY v.empleado_id ORDER BY v.fecha) AS venta_anterior,
  v.monto - LAG(v.monto) OVER (PARTITION BY v.empleado_id ORDER BY v.fecha) AS diferencia
FROM ventas v
INNER JOIN empleados e ON v.empleado_id = e.id;

-- EJERCICIO 4
SELECT
  e.nombre AS vendedor,
  v.fecha, v.monto,
  SUM(v.monto) OVER (PARTITION BY v.empleado_id ORDER BY v.fecha) AS acumulado
FROM ventas v
INNER JOIN empleados e ON v.empleado_id = e.id;

-- EJERCICIO 5
SELECT
  e.nombre, d.nombre AS departamento, e.salario,
  LAG(e.salario)  OVER (PARTITION BY e.departamento_id ORDER BY e.salario) AS salario_anterior,
  LEAD(e.salario) OVER (PARTITION BY e.departamento_id ORDER BY e.salario) AS salario_siguiente
FROM empleados e
INNER JOIN departamentos d ON e.departamento_id = d.id;

-- EJERCICIO 6
SELECT
  e.nombre, d.nombre AS departamento, e.salario,
  ROUND(
    e.salario * 100.0 /
    SUM(e.salario) OVER (PARTITION BY e.departamento_id),
  2) AS porcentaje_depto
FROM empleados e
INNER JOIN departamentos d ON e.departamento_id = d.id
ORDER BY d.nombre, porcentaje_depto DESC;

-- EJERCICIO 7
WITH ventas_region AS (
  SELECT
    e.nombre AS vendedor, v.region,
    SUM(v.monto) AS total,
    RANK() OVER (PARTITION BY v.region ORDER BY SUM(v.monto) DESC) AS ranking
  FROM ventas v
  INNER JOIN empleados e ON v.empleado_id = e.id
  GROUP BY e.id, e.nombre, v.region
)
SELECT region, vendedor, total, ranking
FROM ventas_region
WHERE ranking <= 2
ORDER BY region, ranking;
