# Entrega1 — Prácticas de SQL (Tema 4)

Repositorio preparado para entregar en GitHub con las tres prácticas de SQL resueltas, comentadas de forma didáctica y probadas sobre SQLite en Visual Studio Code (SQLTools).

---

## 1. Estructura del repositorio (entrega GitHub)

```text
Entrega1/
│
├── .gitignore                 <-- Ignora todas las carpetas data/ y archivos *.db
├── README.md                  <-- Guía de estructura, ejecución y entrega
│
├── practica1/
│   ├── src/
│   │   ├── 1.sql              <-- CREATE TABLE ParaiZooHuesped
│   │   ├── 2.sql              <-- INSERT INTO (Parches)
│   │   ├── 3.sql              <-- INSERT INTO múltiple (Spirit y Perla)
│   │   ├── 4.sql              <-- INSERT INTO con NULL implícito (Fresa)
│   │   └── 5.sql              <-- INSERT INTO con NULL explícito (Nilo)
│   ├── data/
│   │   └── practica1.db       <-- Base de datos SQLite local (NO se sube a GitHub)
│   └── docs/
│       └── .gitkeep           <-- Guarda aquí tu documento Word (.docx) de la Práctica 1
│
├── practica2/
│   ├── src/
│   │   ├── setup_movies.sql   <-- Crea y carga la tabla movies (30 películas)
│   │   ├── 1.sql              <-- Películas fracaso (Released y revenue <= budget)
│   │   ├── 2.sql              <-- Saga Terminator (LIKE + LOWER)
│   │   ├── 3.sql              <-- Duración > 2 horas (> 120 min)
│   │   ├── 4.sql              <-- No estrenadas (movie_status != 'Released')
│   │   ├── 5.sql              <-- Valoración > 7 y "god" en overview
│   │   ├── 6.sql              <-- Más de 1000 votos y promedio <= 5
│   │   ├── 7.sql              <-- Popularidad > 100 y "alien" en overview
│   │   ├── 8.sql              <-- Estrenadas antes de 1980-01-01
│   │   ├── 9.sql              <-- Tagline > 100 caracteres (LENGTH)
│   │   └── 10.sql             <-- Duración <= 60 min excluyendo 0
│   ├── data/
│   │   └── practica2.db       <-- Base de datos SQLite local (NO se sube a GitHub)
│   └── docs/
│       └── .gitkeep           <-- Guarda aquí tu documento Word (.docx) de la Práctica 2
│
└── practica3/
    ├── src/
    │   ├── setup_movies.sql   <-- Crea y carga la tabla movies (30 películas)
    │   ├── 1.sql              <-- EE. UU. ordenadas por popularidad DESC
    │   ├── 2.sql              <-- EE. UU. con nota <= 5 ordenadas por vote_count DESC
    │   ├── 3.sql              <-- Japón horario nocturno 22:00-05:00 (AND/OR + paréntesis)
    │   ├── 4.sql              <-- Japón, China, India o Corea (ORDER BY múltiple)
    │   ├── 5.sql              <-- Columna NombreFinal con COALESCE
    │   └── 6.sql              <-- País o productora con "España"
    ├── data/
    │   └── practica3.db       <-- Base de datos SQLite local (NO se sube a GitHub)
    └── docs/
        └── .gitkeep           <-- Guarda aquí tu documento Word (.docx) de la Práctica 3
```

---

## 2. Motor SQL y compatibilidad (VS Code + SQLTools)

- **Apuntes de clase:** La teoría está explicada principalmente con sintaxis **MySQL** (`CREATE DATABASE`, `USE`, `YEAR()`, `HOUR()`, `DATE_FORMAT()`, `STR_TO_DATE()`, `DATE_ADD()`, `IFNULL()`).
- **Entorno en VS Code:** Trabajas con la extensión **SQLTools** y el driver **SQLite (Node)**.
- **Compatibilidad total:** Todos los archivos `.sql` de `src/` están escritos en **SQLite** válido para ejecutarse sin errores en VS Code. Cuando una función difiere de MySQL (como `strftime('%H:%M', release_date)` en `practica3/src/3.sql`), los comentarios del propio archivo muestran el equivalente exacto en MySQL para el examen.

---

## 3. Configuración en VS Code (SQLTools)

Cada práctica tiene su propia base de datos dentro de su carpeta `data/`:

- Práctica 1: `/Users/maria_srh/practica-SQL/Entrega1/practica1/data/practica1.db`
- Práctica 2: `/Users/maria_srh/practica-SQL/Entrega1/practica2/data/practica2.db`
- Práctica 3: `/Users/maria_srh/practica-SQL/Entrega1/practica3/data/practica3.db`

Para conectar una práctica en **SQLTools**:
1. Abre la carpeta `Entrega1` en VS Code (`File > Open Folder...`).
2. Pulsa el icono de **SQLTools** en la barra izquierda -> **Add New Connection** -> **SQLite (Node)** (o edita tu conexión `practicas_sql` para apuntar al `.db` de la práctica que estés probando).
3. En **Database file**, indica la ruta del `.db` dentro de `data/` (por ejemplo `.../practica2/data/practica2.db`).
4. Pulsa **Save Connection**, conéctate y pulsa **Refrescar (`↻`)**.

---

## 4. Orden de ejecución (si partes desde cero)

- **Práctica 1:** ejecuta en orden `practica1/src/1.sql`, `2.sql`, `3.sql`, `4.sql` y `5.sql` sobre `practica1/data/practica1.db`.
- **Práctica 2:** ejecuta primero `practica2/src/setup_movies.sql` sobre `practica2/data/practica2.db` y después cualquier consulta de `1.sql` a `10.sql` en el orden que quieras.
- **Práctica 3:** ejecuta primero `practica3/src/setup_movies.sql` sobre `practica3/data/practica3.db` y después cualquier consulta de `1.sql` a `6.sql` en el orden que quieras.

### Cómo ejecutar en VS Code
- **Archivo completo:** clic derecho en el editor -> **Run File on Active Connection**.
- **Consulta concreta:** selecciona el bloque SQL, clic derecho -> **Run Selected Query** (`Cmd+E Cmd+E`).

---

## 5. Resumen de conceptos SQL

| Práctica | Conceptos principales | Sentencias / Funciones |
| :--- | :--- | :--- |
| **Práctica 1** | **DDL** (estructura) y **DML** de inserción, tipos de datos y valores nulos. | `CREATE TABLE`, `INSERT INTO` (simple, múltiple, parcial), `NULL`, `VARCHAR`, `DATE`, `INT`, `DECIMAL`. |
| **Práctica 2** | **DML SELECT** con filtros simples/compuestos, texto y fechas. | `SELECT`, `FROM`, `WHERE`, `AND`, `!=`, `LIKE '%...%'`, `LOWER()`, `LENGTH()`, `AS`, fechas ISO `'YYYY-MM-DD'`. |
| **Práctica 3** | Ordenación simple y múltiple, `AND`/`OR` con paréntesis, horas y gestión de nulos. | `ORDER BY ... ASC/DESC`, `(...)`, `strftime('%H:%M', ...)` (equiv. MySQL `HOUR()`), `COALESCE()`. |

---

## 6. Subir a GitHub (recordatorio)

Las carpetas `data/` (donde están los `.db`) ya quedan ignoradas por `.gitignore`. Cuando tengas listos tus documentos Word en `docs/`, solo tendrás que hacer en la terminal dentro de `Entrega1/`:

```zsh
git status
git add .
git commit -m "Entrega 1 practicas SQL"
git remote add origin <URL-DE-TU-REPO-GITHUB>
git push -u origin main
```
