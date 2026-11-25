# Prácticas de SQL — Tema 4

Repositorio con la resolución completa y comentada de las tres prácticas de SQL de la asignatura (Tema 4), adaptadas y verificadas sobre **SQLite** (extensión **SQLTools** en Visual Studio Code) y con equivalencias a **MySQL** en los comentarios didácticos.

---

## Estructura del repositorio

```text
PRACTICAS-SQL/
├── .gitignore                  # Excluye las carpetas data/ y archivos *.db
├── README.md
├── practica1/
│   ├── src/                    # 1.sql .. 5.sql (DDL y DML sobre ParaiZooHuesped)
│   ├── data/                   # Base de datos local practica1.db (ignorada en Git)
│   └── docs/                   # Documentación de la Práctica 1
├── practica2/
│   ├── src/                    # setup_movies.sql + 1.sql .. 10.sql (SELECT sobre movies)
│   ├── data/                   # Base de datos local practica2.db (ignorada en Git)
│   └── docs/                   # Documentación de la Práctica 2
└── practica3/
    ├── src/                    # setup_movies.sql + 1.sql .. 6.sql (ORDER BY, AND/OR, COALESCE)
    ├── data/                   # Base de datos local practica3.db (ignorada en Git)
    └── docs/                   # Documentación de la Práctica 3
```

---

## Motor SQL y ejecución

- **Motor:** SQLite 3 (compatible con **VS Code + SQLTools / SQLite (Node)**). En las consultas con sintaxis específica de fecha/hora respecto a los apuntes de MySQL (por ejemplo `strftime()` frente a `HOUR()`), cada archivo `.sql` incluye el equivalente en MySQL comentado.
- **Bases de datos locales:** Por buenas prácticas de Git, las bases de datos (`data/*.db`) no se incluyen en el repositorio.

### Orden de ejecución desde cero

1. **Práctica 1** (sobre `practica1/data/practica1.db`): ejecutar en orden `practica1/src/1.sql` hasta `5.sql`.
2. **Práctica 2** (sobre `practica2/data/practica2.db`): ejecutar primero `practica2/src/setup_movies.sql` para crear y poblar la tabla `movies` (30 registros de prueba) y después `1.sql` a `10.sql`.
3. **Práctica 3** (sobre `practica3/data/practica3.db`): ejecutar primero `practica3/src/setup_movies.sql` y después `1.sql` a `6.sql`.

En VS Code con **SQLTools**, basta con conectar el driver **SQLite (Node)** al archivo `.db` correspondiente y ejecutar cada archivo con **Run File on Active Connection**.

---

## Resumen de conceptos SQL aplicados

| Práctica | Ejercicios | Conceptos y cláusulas principales |
| :--- | :---: | :--- |
| **Práctica 1** | 5 | **DDL** (`CREATE TABLE`), tipos de datos (`VARCHAR`, `DATE`, `INT`, `DECIMAL`), **DML** (`INSERT INTO` simple, múltiple y parcial) y gestión de `NULL`. |
| **Práctica 2** | 10 | **DML** (`SELECT`, `FROM`, `WHERE`), operadores lógicos (`AND`, `!=`), búsqueda insensible a mayúsculas (`LOWER`, `LIKE '%...%'`), `LENGTH()`, alias (`AS`) y fechas ISO. |
| **Práctica 3** | 6 | Ordenación simple y múltiple (`ORDER BY ... ASC/DESC`), prioridad lógica (`AND` + `OR` entre paréntesis), extracción horaria (`strftime` / equiv. `HOUR`) y manejo de nulos (`COALESCE`). |
