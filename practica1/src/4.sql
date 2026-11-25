-- ============================================================================
-- PRÁCTICA 1 - EJERCICIO 4
-- Título: Inserción de "Fresa" con fecha de nacimiento desconocida (NULL)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Insertar en ParaiZooHuesped a la tigresa "Fresa", rescatada el 20.11.2019:
-- - Animal: Tigre (o Tigresa)
-- - Nombre: Fresa
-- - Sexo: Hembra ("una Tigresa")
-- - Fecha de nacimiento: desconocida ("No se pudo determinar su edad")
-- - Especie: Carnívoro (come carne)
-- - Fecha de incorporación: '2019-11-20'
-- - Comida diaria: 4 kg de carne -> 4
-- - Jaula: 31
-- - Peso al llegar: 42 kg -> 42
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Inserción parcial de columnas en INSERT INTO (ver ejemplo 3 de la
--   diapositiva "Insert Statement - Ejemplo", donde se omite sale_date).
-- - Valor NULL en bases de datos relacionales: representa un dato desconocido
--   o no disponible (no debe confundirse con 0 ni con texto vacío '').
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - Al no conocerse la edad ni la fecha de nacimiento de Fresa, omitimos la
--   columna fecha_nacimiento en la lista de columnas del INSERT. SQL asignará
--   automáticamente el valor NULL a esa columna.
-- - (Alternativa equivalente: incluir fecha_nacimiento en la lista y pasar
--   la palabra clave NULL sin comillas en VALUES).
-- ============================================================================

INSERT INTO ParaiZooHuesped (
    animal,
    nombre,
    sexo,
    especie,
    fecha_incorporacion,
    peso_comida_diaria,
    jaula,
    peso_llegada
) VALUES (
    'Tigre',
    'Fresa',
    'Hembra',
    'Carnívoro',
    '2019-11-20',
    4,
    31,
    42
);
