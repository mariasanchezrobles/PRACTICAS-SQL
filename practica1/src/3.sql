-- ============================================================================
-- PRÁCTICA 1 - EJERCICIO 3
-- Título: Inserción múltiple de "Spirit" y "Perla" (DML - INSERT INTO múltiple)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Insertar en ParaiZooHuesped la información de dos animales entregados
-- el 02.10.2019:
-- 1) Spirit:
--    - Animal: Caballo | Nombre: Spirit | Sexo: Macho
--    - Fecha de nacimiento: 07.08.2009 -> '2009-08-07'
--    - Especie: Herbívoro (come heno)
--    - Fecha de incorporación: '2019-10-02'
--    - Comida diaria: 3 kg de heno -> 3
--    - Jaula: 15 | Peso al llegar: 230 kg -> 230
-- 2) Perla:
--    - Animal: Pava | Nombre: Perla | Sexo: Hembra ("una pava")
--    - Fecha de nacimiento: 21.09.2018 -> '2018-09-21'
--    - Especie: Herbívoro (entre las opciones carnívoro/herbívoro del Ej. 1;
--      su dieta asignada es maíz)
--    - Fecha de incorporación: '2019-10-02'
--    - Comida diaria: 500 gramos de maíz = 0.5 kg (500 / 1000 = 0.5)
--    - Jaula: 23 | Peso al llegar: 42 kg -> 42
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Inserción múltiple con INSERT INTO ... VALUES (...), (...);
--   (Aparece en la diapositiva "Insert Statement - Ejemplo").
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - En lugar de escribir dos sentencias INSERT separadas, SQL permite insertar
--   varias filas de una sola vez separando cada tupla entre paréntesis por
--   una coma. Es más limpio, rápido y coincide con la sintaxis de clase.
-- ============================================================================

INSERT INTO ParaiZooHuesped (
    animal,
    nombre,
    sexo,
    fecha_nacimiento,
    especie,
    fecha_incorporacion,
    peso_comida_diaria,
    jaula,
    peso_llegada
) VALUES
    ('Caballo', 'Spirit', 'Macho',  '2009-08-07', 'Herbívoro', '2019-10-02', 3,   15, 230),
    ('Pava',    'Perla',  'Hembra', '2018-09-21', 'Herbívoro', '2019-10-02', 0.5, 23, 42);
