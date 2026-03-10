-- ============================================================
--  BlakeDev - By Nayeli Paitan - By Nayeli Paitan | SQL Intermedio — JOINs Avanzado SOLUCIONES
-- ============================================================
USE empresa_db;

-- EJERCICIO 1
SELECT
  e.nombre AS empleado,
  d.nombre AS departamento,
  COALESCE(j.nombre, 'Sin jefe') AS jefe
FROM empleados e
INNER JOIN departamentos d ON e.departamento_id = d.id
LEFT JOIN empleados j ON e.jefe_id = j.id;

-- EJERCICIO 2
SELECT
  p.nombre AS proyecto,
  d.nombre AS departamento,
  COUNT(ep.empleado_id) AS total_empleados
FROM proyectos p
LEFT JOIN departamentos d ON p.departamento_id = d.id
LEFT JOIN empleado_proyecto ep ON p.id = ep.proyecto_id
GROUP BY p.id, p.nombre, d.nombre;

-- EJERCICIO 3
SELECT e.nombre, COUNT(ep.proyecto_id) AS total_proyectos
FROM empleados e
INNER JOIN empleado_proyecto ep ON e.id = ep.empleado_id
GROUP BY e.id, e.nombre
HAVING COUNT(ep.proyecto_id) > 1
ORDER BY total_proyectos DESC;

-- EJERCICIO 4
SELECT e.nombre, COALESCE(SUM(ep.horas), 0) AS total_horas
FROM empleados e
LEFT JOIN empleado_proyecto ep ON e.id = ep.empleado_id
GROUP BY e.id, e.nombre
ORDER BY total_horas DESC;

-- EJERCICIO 5
SELECT
  d.nombre AS departamento,
  d.presupuesto,
  COALESCE(SUM(e.salario), 0) AS total_salarios
FROM departamentos d
LEFT JOIN empleados e ON d.id = e.departamento_id
GROUP BY d.id, d.nombre, d.presupuesto;

-- EJERCICIO 6
SELECT e.nombre, SUM(v.monto) AS total_ventas
FROM empleados e
INNER JOIN departamentos d ON e.departamento_id = d.id
INNER JOIN ventas v ON e.id = v.empleado_id
WHERE d.nombre = 'Ventas'
GROUP BY e.id, e.nombre
ORDER BY total_ventas DESC;

-- EJERCICIO 7
SELECT
  e.nombre AS empleado,
  e.cargo,
  COALESCE(j.nombre, 'Sin jefe') AS jefe,
  d.nombre AS departamento
FROM empleados e
INNER JOIN departamentos d ON e.departamento_id = d.id
LEFT JOIN empleados j ON e.jefe_id = j.id
ORDER BY d.nombre, e.nombre;
