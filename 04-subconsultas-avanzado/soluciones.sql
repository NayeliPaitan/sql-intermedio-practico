-- ============================================================
--  BlakeDev - By Nayeli Paitan | SQL Intermedio — Subconsultas Avanzadas SOLUCIONES
-- ============================================================
USE empresa_db;

-- EJERCICIO 1
WITH promedio_empresa AS (
  SELECT AVG(salario) AS promedio FROM empleados
)
SELECT e.nombre, e.salario, ROUND(p.promedio, 2) AS promedio_empresa
FROM empleados e, promedio_empresa p
WHERE e.salario > p.promedio
ORDER BY e.salario DESC;

-- EJERCICIO 2
WITH ventas_por_vendedor AS (
  SELECT empleado_id, SUM(monto) AS total
  FROM ventas
  GROUP BY empleado_id
)
SELECT e.nombre, v.total
FROM ventas_por_vendedor v
INNER JOIN empleados e ON v.empleado_id = e.id
WHERE v.total > 50000
ORDER BY v.total DESC;

-- EJERCICIO 3
SELECT e.nombre, e.salario, d.nombre AS departamento
FROM empleados e
INNER JOIN departamentos d ON e.departamento_id = d.id
WHERE e.salario = (
  SELECT MAX(e2.salario)
  FROM empleados e2
  WHERE e2.departamento_id = e.departamento_id
);

-- EJERCICIO 4
WITH empleados_por_proyecto AS (
  SELECT proyecto_id, COUNT(*) AS total_empleados
  FROM empleado_proyecto
  GROUP BY proyecto_id
),
promedio_empleados AS (
  SELECT AVG(total_empleados) AS promedio FROM empleados_por_proyecto
)
SELECT p.nombre, ep.total_empleados
FROM empleados_por_proyecto ep
INNER JOIN proyectos p ON ep.proyecto_id = p.id
CROSS JOIN promedio_empleados pm
WHERE ep.total_empleados > pm.promedio;

-- EJERCICIO 5
SELECT e.nombre
FROM empleados e
WHERE NOT EXISTS (
  SELECT p.id FROM proyectos p
  INNER JOIN departamentos d ON p.departamento_id = d.id
  WHERE d.nombre = 'Tecnología'
  AND NOT EXISTS (
    SELECT 1 FROM empleado_proyecto ep
    WHERE ep.empleado_id = e.id AND ep.proyecto_id = p.id
  )
);

-- EJERCICIO 6
WITH RECURSIVE jerarquia AS (
  SELECT id, nombre, jefe_id, nombre AS ruta, 0 AS nivel
  FROM empleados WHERE jefe_id IS NULL
  UNION ALL
  SELECT e.id, e.nombre, e.jefe_id,
    CONCAT(j.ruta, ' → ', e.nombre), j.nivel + 1
  FROM empleados e
  INNER JOIN jerarquia j ON e.jefe_id = j.id
)
SELECT nombre, ruta, nivel FROM jerarquia ORDER BY ruta;

-- EJERCICIO 7
WITH ventas_mes AS (
  SELECT
    e.nombre AS vendedor,
    DATE_FORMAT(v.fecha, '%Y-%m') AS mes,
    SUM(v.monto) AS total_mes
  FROM ventas v
  INNER JOIN empleados e ON v.empleado_id = e.id
  GROUP BY e.id, e.nombre, DATE_FORMAT(v.fecha, '%Y-%m')
),
ranking AS (
  SELECT *,
    RANK() OVER (PARTITION BY mes ORDER BY total_mes DESC) AS posicion
  FROM ventas_mes
)
SELECT mes, vendedor, total_mes
FROM ranking
WHERE posicion = 1
ORDER BY mes;
