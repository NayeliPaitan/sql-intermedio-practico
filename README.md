# 🗄️ SQL Intermedio con MySQL

> Ejercicios prácticos de SQL nivel intermedio para profundizar conocimientos.  
> Motor: **MySQL 8+**

---

## 📁 Estructura del repositorio

```
sql-intermedio/
│
├── setup/
│   └── schema.sql                    # Base de datos y datos de ejemplo
│
├── 01-select-avanzado/
│   ├── ejercicios.sql                # 7 ejercicios
│   └── soluciones.sql
│
├── 02-joins-avanzado/
│   ├── ejercicios.sql                # 7 ejercicios
│   └── soluciones.sql
│
├── 03-agregaciones-avanzado/
│   ├── ejercicios.sql                # 8 ejercicios
│   └── soluciones.sql
│
├── 04-subconsultas-avanzado/
│   ├── ejercicios.sql                # 7 ejercicios
│   └── soluciones.sql
│
├── 05-window-functions/
│   ├── ejercicios.sql                # 7 ejercicios
│   └── soluciones.sql
│
└── img/
    └── icon.ico
    └── icon.png
```

---

## 🚀 Cómo empezar

### 1. Clona el repositorio
```bash
git clone https://github.com/NayeliPaitan/sql-intermedio-practico
cd sql-intermedio-practico
```

### 2. Crea la base de datos
```bash
mysql -u root -p < setup/schema.sql
```
O abre el archivo `setup/schema.sql` en tu cliente favorito (MySQL Workbench, DBeaver, TablePlus) y ejecútalo.

### 3. Elige un tema y practica
Abre el archivo `ejercicios.sql` del tema que quieras trabajar, escribe tu solución debajo de cada enunciado y luego compara con `soluciones.sql`.

---

## 🗂️ Temas cubiertos

| # | Tema | Ejercicios | Conceptos clave |
|---|------|:---:|---|
| 01 | SELECT Avanzado | 7 | `CASE WHEN`, `DISTINCT`, `YEAR()`, `TIMESTAMPDIFF` |
| 02 | JOINs Avanzado | 7 | Self join, múltiples tablas, `COALESCE` |
| 03 | Agregaciones | 8 | `HAVING`, `DATE_FORMAT`, subconsultas en `FROM` |
| 04 | CTEs / Subconsultas | 7 | `WITH`, recursivas, correlacionadas, `NOT EXISTS` |
| 05 | Window Functions | 7 | `ROW_NUMBER`, `RANK`, `LAG`, `LEAD`, `SUM OVER` |

---

## 🗃️ Base de datos de ejemplo

El esquema simula una **empresa** con las siguientes tablas:

```
departamentos ──< empleados (self join: jefe_id)
departamentos ──< proyectos
empleados     ──< empleado_proyecto >── proyectos
empleados     ──< ventas
```

| Tabla | Descripción |
|---|---|
| `departamentos` | Áreas de la empresa con presupuesto |
| `empleados` | Empleados con cargo, salario y jerarquía |
| `proyectos` | Proyectos por departamento |
| `empleado_proyecto` | Asignación de empleados a proyectos |
| `ventas` | Registro de ventas por empleado y región |

---

## 💡 Recomendaciones

- Intenta resolver cada ejercicio **sin ver la solución** primero.
- Prueba distintas formas de llegar al mismo resultado.
- Usa `EXPLAIN` para analizar el rendimiento de tus consultas.
- Para Window Functions, prueba cambiar el `PARTITION BY` y observa cómo cambian los resultados.

---

## 👤 Autor

**BlakeDev | By** [@Nayeli Paitan](https://github.com/NayeliPaitan/)
