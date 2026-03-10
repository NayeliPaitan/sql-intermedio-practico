-- ============================================================
--  BlakeDev - By Nayeli Paitan | SQL Intermedio — SELECT Avanzado SOLUCIONES
-- ============================================================
USE empresa_db;

-- EJERCICIO 1
SELECT nombre, salario,
  CASE
    WHEN salario > 7000 THEN 'Alto'
    WHEN salario BETWEEN 4000 AND 7000 THEN 'Medio'
    ELSE 'Bajo'
  END AS nivel_salario
FROM empleados;

-- EJERCICIO 2
SELECT DISTINCT cargo FROM empleados ORDER BY cargo;

-- EJERCICIO 3
SELECT nombre, salario,
  salario * 12 AS salario_anual
FROM empleados;

-- EJERCICIO 4
SELECT nombre, fecha_ingreso
FROM empleados
WHERE YEAR(fecha_ingreso) = 2021;

-- EJERCICIO 5
SELECT nombre, departamento_id, salario
FROM empleados
ORDER BY departamento_id ASC, salario DESC;

-- EJERCICIO 6
SELECT nombre, fecha_ingreso,
  TIMESTAMPDIFF(YEAR, fecha_ingreso, CURDATE()) AS antiguedad_años
FROM empleados
ORDER BY antiguedad_años DESC;

-- EJERCICIO 7
SELECT nombre,
  DATEDIFF(fecha_fin, fecha_inicio) AS dias,
  CASE
    WHEN DATEDIFF(fecha_fin, fecha_inicio) < 90  THEN 'Corto'
    WHEN DATEDIFF(fecha_fin, fecha_inicio) <= 180 THEN 'Medio'
    ELSE 'Largo'
  END AS duracion
FROM proyectos;
