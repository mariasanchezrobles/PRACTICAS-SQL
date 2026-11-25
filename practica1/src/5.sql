-- ============================================================================
-- PRÁCTICA 1 - EJERCICIO 5
-- Título: Inserción de "Nilo" (DML - INSERT INTO con valor NULL explícito)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Insertar en ParaiZooHuesped al cocodrilo "Nilo", rescatado el 12.12.2019:
-- - Animal: Cocodrilo
-- - Nombre: Nilo
-- - Sexo: Macho ("Se trataba de un macho")
-- - Fecha de nacimiento: desconocida ("No fue posible determinar su edad")
-- - Especie: Carnívoro (come carne)
-- - Fecha de incorporación: '2019-12-12'
-- - Comida diaria: 5 kg de carne -> 5
-- - Jaula: 47
-- - Peso al llegar: 44 kg -> 44
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - DML INSERT INTO utilizando explícitamente el valor NULL para un dato
--   desconocido.
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - A diferencia del Ejercicio 4 (donde omitimos la columna), aquí incluimos
--   todas las columnas y colocamos NULL (sin comillas) en fecha_nacimiento.
--   Ambas formas producen exactamente el mismo resultado en la tabla y así
--   practicas las dos maneras posibles de dejar un campo nulo en un examen.
-- - Al final añadimos una consulta SELECT de comprobación (comentada para
--   que decidas si ejecutarla) para ver todos los animales insertados.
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
) VALUES (
    'Cocodrilo',
    'Nilo',
    'Macho',
    NULL,
    'Carnívoro',
    '2019-12-12',
    5,
    47,
    44
);

-- Para comprobar todos los registros de la Práctica 1, selecciona y ejecuta:
-- SELECT * FROM ParaiZooHuesped;
