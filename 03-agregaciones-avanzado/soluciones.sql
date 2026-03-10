-- ============================================================
--  BlakeDev - By Nayeli Paitan | SQL Intermedio — Agregaciones Avanzadas SOLUCIONES
-- ============================================================
USE empresa_db;

-- EJERCICIO 1
SELECT d.nombre AS departamento,
  ROUND(AVG(e.salario),2) AS salario_promedio,
  MAX(e.salario) AS salario_maximo,
  MIN(e.salario) AS salario_minimo
FROM departamentos d
INNER JOIN empleados e ON d.id = e.departamento_id
GROUP BY d.id, d.nombre;

-- EJERCICIO 2
SELECT d.nombre AS departamento, ROUND(AVG(e.salario),2) AS promedio
FROM departamentos d
INNER JOIN empleados e ON d.id = e.departamento_id
GROUP BY d.id, d.nombre
HAVING AVG(e.salario) > 5000;

-- EJERCICIO 3
SELECT
  e.nombre AS vendedor,
  DATE_FORMAT(v.fecha, '%Y-%m') AS mes,
  SUM(v.monto) AS total_ventas
FROM ventas v
INNER JOIN empleados e ON v.empleado_id = e.id
GROUP BY e.id, e.nombre, DATE_FORMAT(v.fecha, '%Y-%m')
ORDER BY e.nombre, mes;

-- EJERCICIO 4
SELECT region, SUM(monto) AS total_ventas
FROM ventas
GROUP BY region
ORDER BY total_ventas DESC;

-- EJERCICIO 5
SELECT e.nombre, e.salario, d.nombre AS departamento,
  ROUND(AVG_DEPTO.promedio, 2) AS promedio_depto
FROM empleados e
INNER JOIN departamentos d ON e.departamento_id = d.id
INNER JOIN (
  SELECT departamento_id, AVG(salario) AS promedio
  FROM empleados
  GROUP BY departamento_id
) AS AVG_DEPTO ON e.departamento_id = AVG_DEPTO.departamento_id
WHERE e.salario > AVG_DEPTO.promedio
ORDER BY d.nombre;

-- EJERCICIO 6
SELECT p.nombre AS proyecto, ep.rol, SUM(ep.horas) AS total_horas
FROM empleado_proyecto ep
INNER JOIN proyectos p ON ep.proyecto_id = p.id
GROUP BY p.id, p.nombre, ep.rol
ORDER BY p.nombre, total_horas DESC;

-- EJERCICIO 7
SELECT e.nombre, SUM(v.monto) AS total_ventas
FROM empleados e
INNER JOIN ventas v ON e.id = v.empleado_id
WHERE YEAR(v.fecha) = 2024
GROUP BY e.id, e.nombre
ORDER BY total_ventas DESC
LIMIT 3;

-- EJERCICIO 8
SELECT YEAR(fecha_ingreso) AS año, COUNT(*) AS empleados_ingresados
FROM empleados
GROUP BY YEAR(fecha_ingreso)
ORDER BY año;
