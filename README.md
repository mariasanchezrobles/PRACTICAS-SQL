# Prácticas de SQL — Tema 4

Repositorio con la resolución de las prácticas de SQL de la asignatura (**Prácticas 1, 2, 3, 4 y 6**), compatibles con **SQLite 3** (extensión **SQLTools** en Visual Studio Code) y sintaxis estándar de **MySQL**.

---

## Estructura del repositorio

```text
PRACTICAS-SQL/
├── .gitignore                  # Excluye las carpetas data/ y archivos *.db
├── README.md
├── conversacion_IA.txt         # Transcripción exportada de las sesiones de IA
├── practica1/
│   ├── src/                    # 1.sql .. 5.sql (DDL y DML sobre ParaiZooHuesped)
│   └── docs/                   # USO_IA.md de la Práctica 1
├── practica2/
│   ├── src/                    # setup_movies.sql + 1.sql .. 10.sql (SELECT sobre movies)
│   └── docs/                   # USO_IA.md de la Práctica 2
├── practica3/
│   ├── src/                    # setup_movies.sql + 1.sql .. 6.sql (ORDER BY, AND/OR, COALESCE)
│   └── docs/                   # USO_IA.md de la Práctica 3
├── practica4/
│   ├── src/                    # setup_movies.sql + 1.sql .. 3.sql (Subqueries, CASE, CTE)
│   └── docs/                   # USO_IA.md de la Práctica 4
└── practica6/
    ├── src/                    # 1.sql .. 20.sql (Batería de repaso sobre crash, world y moviebig/movies)
    └── docs/                   # USO_IA.md de la Práctica 6
```

---

## Motor SQL y ejecución

- **Motor:** SQLite 3 (compatible con **VS Code + SQLTools / SQLite (Node)**) y MySQL en las consultas estándar.
  - En la **Práctica 3**, `3.sql` usa `strftime('%H:%M', release_date)` (en MySQL el equivalente es `HOUR()`).
  - En la **Práctica 6**, `7.sql` usa `CONCAT(...)` (compatible con MySQL y SQLite ≥ 3.44.0; en versiones anteriores de SQLite debe sustituirse por el operador `||`).
- **Bases de datos locales:** Por buenas prácticas de Git, las bases de datos (`data/*.db`) no se incluyen en el repositorio.

### Orden de ejecución desde cero

1. **Práctica 1** (sobre `practica1/data/practica1.db`): ejecutar en orden `practica1/src/1.sql` hasta `5.sql`.
2. **Práctica 2** (sobre `practica2/data/practica2.db`): ejecutar primero `practica2/src/setup_movies.sql` (30 registros de prueba) y después `1.sql` a `10.sql`.
3. **Práctica 3** (sobre `practica3/data/practica3.db`): ejecutar primero `practica3/src/setup_movies.sql` y después `1.sql` a `6.sql`.
4. **Práctica 4** (sobre la base de datos `movies` / `moviebig`, o usando `practica4/src/setup_movies.sql` para pruebas locales): ejecutar `1.sql` a `3.sql`.
5. **Práctica 6** (sobre las bases de datos de la asignatura `world`, `crash` y `moviebig`): ejecutar cada archivo `1.sql` a `20.sql` conectado a la base de datos correspondiente (`world`: 1, 2, 6, 9, 10, 13–16; `crash`: 5, 8, 12, 17, 18; `moviebig`/`movies`: 3, 4, 7, 11, 19, 20).

En VS Code con **SQLTools**, basta con conectar el driver **SQLite (Node)** al archivo `.db` correspondiente y ejecutar cada archivo con **Run File on Active Connection**.

---

## Resumen de conceptos SQL aplicados

| Práctica | Ejercicios | Bases de datos | Conceptos y cláusulas principales |
| :--- | :---: | :--- | :--- |
| **Práctica 1** | 5 | `ParaiZooHuesped` | **DDL** (`CREATE TABLE`), tipos de datos (`VARCHAR`, `DATE`, `INT`, `DECIMAL`), **DML** (`INSERT INTO` simple, múltiple y parcial) y gestión de `NULL`. |
| **Práctica 2** | 10 | `movies` | **DML** (`SELECT`, `FROM`, `WHERE`), operadores lógicos (`AND`, `!=`), búsqueda insensible a mayúsculas (`LOWER`, `LIKE '%...%'`), `LENGTH()`, alias (`AS`) y fechas ISO. |
| **Práctica 3** | 6 | `movies` | Ordenación simple y múltiple (`ORDER BY ... ASC/DESC`), prioridad lógica (`AND` + `OR` entre paréntesis), extracción horaria (`strftime` / equiv. `HOUR`) y manejo de nulos (`COALESCE`). |
| **Práctica 4** | 3 | `movies` | Subconsulta escalar en `WHERE` (`MAX`), clasificación condicional (`CASE ... WHEN ... ELSE ... END`), **CTE** (`WITH`), agregaciones (`COUNT`, `AVG`, `ROUND`), `GROUP BY` e `INNER JOIN`. |
| **Práctica 6** | 20 | `world`, `crash`, `moviebig` | Repaso integral en 3 niveles: `DISTINCT`, `BETWEEN`, `NOT IN`, `LIKE`, `IS NULL`/`IS NOT NULL`, `CONCAT`, `UPPER`, `SUBSTR`, `GROUP BY`, `HAVING`, `COUNT(*)` vs `COUNT(col)`, `SUM`, `AVG`, `ROUND`, `INNER JOIN`, `CASE`, subconsultas (`FROM`, `WHERE`, `HAVING`), **CTE** simples y múltiples, y depuración (*debugging*) de consultas. |
