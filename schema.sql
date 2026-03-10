-- ============================================================
--  BlakeDev - By Nayeli Paitan | SQL Intermedio con MySQL
--  Archivo: schema.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS empresa_db;
USE empresa_db;

CREATE TABLE departamentos (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    nombre    VARCHAR(50) NOT NULL,
    ciudad    VARCHAR(50),
    presupuesto DECIMAL(12,2) DEFAULT 0
);

CREATE TABLE empleados (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    nombre         VARCHAR(100) NOT NULL,
    email          VARCHAR(100) UNIQUE NOT NULL,
    salario        DECIMAL(10,2) NOT NULL,
    fecha_ingreso  DATE NOT NULL,
    cargo          VARCHAR(50),
    departamento_id INT,
    jefe_id        INT,
    FOREIGN KEY (departamento_id) REFERENCES departamentos(id),
    FOREIGN KEY (jefe_id) REFERENCES empleados(id)
);

CREATE TABLE proyectos (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    presupuesto  DECIMAL(12,2),
    fecha_inicio DATE,
    fecha_fin    DATE,
    estado       ENUM('planificado','en_curso','completado','cancelado') DEFAULT 'planificado',
    departamento_id INT,
    FOREIGN KEY (departamento_id) REFERENCES departamentos(id)
);

CREATE TABLE empleado_proyecto (
    empleado_id  INT,
    proyecto_id  INT,
    rol          VARCHAR(50),
    horas        INT DEFAULT 0,
    PRIMARY KEY (empleado_id, proyecto_id),
    FOREIGN KEY (empleado_id) REFERENCES empleados(id),
    FOREIGN KEY (proyecto_id) REFERENCES proyectos(id)
);

CREATE TABLE ventas (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    empleado_id  INT NOT NULL,
    monto        DECIMAL(10,2) NOT NULL,
    fecha        DATE NOT NULL,
    region       VARCHAR(50),
    FOREIGN KEY (empleado_id) REFERENCES empleados(id)
);

-- DATOS
INSERT INTO departamentos (nombre, ciudad, presupuesto) VALUES
    ('Tecnología',    'Lima',      150000.00),
    ('Ventas',        'Lima',       80000.00),
    ('Marketing',     'Arequipa',   60000.00),
    ('Recursos Humanos','Lima',     40000.00),
    ('Finanzas',      'Cusco',      70000.00);

INSERT INTO empleados (nombre, email, salario, fecha_ingreso, cargo, departamento_id, jefe_id) VALUES
    ('Lucía Vargas',   'lucia@emp.com',   8000.00, '2019-03-01', 'Gerente TI',      1, NULL),
    ('Carlos Ríos',    'carlos@emp.com',  5500.00, '2020-06-15', 'Desarrollador',   1, 1),
    ('Ana Mendoza',    'ana@emp.com',     5800.00, '2020-08-01', 'Desarrollador',   1, 1),
    ('Pedro Soto',     'pedro@emp.com',   4500.00, '2021-01-10', 'QA Engineer',     1, 1),
    ('María Torres',   'maria@emp.com',   9000.00, '2018-05-20', 'Gerente Ventas',  2, NULL),
    ('Jorge Lima',     'jorge@emp.com',   4000.00, '2021-03-15', 'Vendedor',        2, 5),
    ('Sofía Díaz',     'sofia@emp.com',   4200.00, '2021-07-01', 'Vendedor',        2, 5),
    ('Miguel Ramos',   'miguel@emp.com',  3800.00, '2022-01-20', 'Vendedor',        2, 5),
    ('Elena Ponce',    'elena@emp.com',   7500.00, '2019-09-10', 'Gerente Mkt',     3, NULL),
    ('Luis Castro',    'luis@emp.com',    4800.00, '2021-05-01', 'Analista Mkt',    3, 9),
    ('Rosa Flores',    'rosa@emp.com',    6500.00, '2020-02-14', 'Gerente RRHH',    4, NULL),
    ('Diego Mora',     'diego@emp.com',   3500.00, '2022-08-01', 'Analista RRHH',   4, 11),
    ('Carmen Vega',    'carmen@emp.com',  8500.00, '2017-11-30', 'Gerente Finanzas',5, NULL),
    ('Pablo Ruiz',     'pablo@emp.com',   5000.00, '2020-10-05', 'Analista Finanzas',5,13),
    ('Valeria Cruz',   'valeria@emp.com', 4600.00, '2021-12-01', 'Analista Finanzas',5,13);

INSERT INTO proyectos (nombre, presupuesto, fecha_inicio, fecha_fin, estado, departamento_id) VALUES
    ('App Mobile v2',      50000.00, '2024-01-01', '2024-06-30', 'completado',   1),
    ('Migración Cloud',    80000.00, '2024-03-01', '2024-12-31', 'en_curso',     1),
    ('CRM Interno',        30000.00, '2024-02-01', '2024-08-31', 'completado',   1),
    ('Campaña Verano',     20000.00, '2024-01-15', '2024-03-15', 'completado',   3),
    ('Portal Clientes',    45000.00, '2024-04-01', '2024-10-31', 'en_curso',     2),
    ('Análisis Mercado',   15000.00, '2024-05-01', '2024-07-31', 'completado',   3),
    ('ERP Upgrade',        90000.00, '2024-06-01', '2025-03-31', 'en_curso',     5),
    ('Plan Capacitación',  12000.00, '2024-02-01', '2024-12-31', 'en_curso',     4);

INSERT INTO empleado_proyecto (empleado_id, proyecto_id, rol, horas) VALUES
    (1,1,'Tech Lead',120),(2,1,'Dev Backend',200),(3,1,'Dev Frontend',180),
    (4,1,'QA',150),(1,2,'Arquitecto',80),(2,2,'Dev',160),(3,2,'Dev',140),
    (2,3,'Dev Lead',200),(4,3,'QA',100),(9,4,'Coord Marketing',60),
    (10,4,'Analista',80),(5,5,'Product Owner',40),(6,5,'Ventas',60),
    (10,6,'Analista',120),(13,7,'Sponsor',20),(14,7,'Analista',180),
    (15,7,'Analista',160),(11,8,'Coord',100),(12,8,'Analista',140);

INSERT INTO ventas (empleado_id, monto, fecha, region) VALUES
    (6, 12000.00,'2024-01-10','Lima'),  (6, 8500.00, '2024-01-25','Lima'),
    (6, 15000.00,'2024-02-14','Lima'),  (7, 9000.00, '2024-01-08','Arequipa'),
    (7, 11000.00,'2024-02-20','Arequipa'),(7,13500.00,'2024-03-15','Arequipa'),
    (8, 7500.00, '2024-01-18','Cusco'), (8, 9200.00, '2024-02-05','Cusco'),
    (8, 11000.00,'2024-03-22','Cusco'), (6, 14000.00,'2024-03-30','Lima'),
    (7, 8000.00, '2024-04-10','Arequipa'),(8,10000.00,'2024-04-18','Cusco'),
    (6, 16000.00,'2024-04-25','Lima'),  (7, 12500.00,'2024-05-08','Arequipa'),
    (8, 9800.00, '2024-05-20','Cusco'), (6, 18000.00,'2024-06-12','Lima'),
    (7, 14000.00,'2024-06-28','Arequipa'),(8,11500.00,'2024-06-30','Cusco');
