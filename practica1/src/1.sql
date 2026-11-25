-- ============================================================================
-- PRÁCTICA 1 - EJERCICIO 1
-- Título: Creación de la tabla ParaiZooHuesped (DDL - CREATE TABLE)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Crear una tabla llamada "ParaiZooHuesped" para registrar todos los animales
-- que llegan al zoológico "ParaiZoo". Debe guardar:
--   1. El animal del que se trata (caballo, conejo, hipopótamo, etc.)
--   2. El nombre del animal
--   3. El sexo (Macho / Hembra)
--   4. La fecha de nacimiento
--   5. La especie / tipo de alimentación según el enunciado (carnívoro, herbívoro)
--   6. La fecha de incorporación a ParaiZoo
--   7. El peso en kilos de comida diaria
--   8. La jaula asignada
--   9. El peso del animal al llegar a ParaiZoo
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - DDL (Data Definition Language): sublenguaje de SQL para definir estructuras
--   de la base de datos (CREATE, ALTER, DROP, TRUNCATE, RENAME).
-- - Comando CREATE TABLE y tipos de datos SQL (VARCHAR, DATE, INT, DECIMAL).
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - CREATE TABLE IF NOT EXISTS ParaiZooHuesped (...): crea la tabla solo si no
--   existe todavía, evitando errores si vuelves a ejecutar este archivo.
--   (En examen o en los apuntes suele escribirse simplemente CREATE TABLE ParaiZooHuesped).
-- - VARCHAR(N): para textos de longitud variable (animal, nombre, sexo, especie).
-- - DATE: para fechas (fecha_nacimiento, fecha_incorporacion) en formato 'YYYY-MM-DD'.
-- - DECIMAL(6, 3) / DECIMAL(6, 2): para números decimales exactos (kilos de comida
--   y peso del animal, ya que pueden tener decimales como 0.250 kg o 1.5 kg).
-- - INT: para números enteros (número de jaula).
--
-- NOTA SOBRE COMPATIBILIDAD (SQLite en VS Code vs. MySQL en apuntes):
-- - En los apuntes (MySQL) antes de crear tablas se suele usar:
--     CREATE DATABASE ParaiZoo;
--     USE ParaiZoo;
-- - En SQLite (tu conexión actual en SQLTools de VS Code), el propio archivo .db
--   ES la base de datos, por lo que no se usan CREATE DATABASE ni USE.
-- - La sentencia CREATE TABLE siguiente funciona igual en SQLite y en MySQL.
-- ============================================================================

CREATE TABLE IF NOT EXISTS ParaiZooHuesped (
    animal              VARCHAR(50),
    nombre              VARCHAR(50),
    sexo                VARCHAR(10),
    fecha_nacimiento    DATE,
    especie             VARCHAR(30),
    fecha_incorporacion DATE,
    peso_comida_diaria  DECIMAL(6, 3),
    jaula               INT,
    peso_llegada        DECIMAL(6, 2)
);
