-- ============================================================================
-- PRÁCTICA 1 - EJERCICIO 2
-- Título: Inserción de "Parches" (DML - INSERT INTO)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Insertar en la tabla ParaiZooHuesped la información del conejo "Parches",
-- entregado el 13.09.2019:
-- - Animal: Conejo
-- - Nombre: Parches
-- - Sexo: Macho (el enunciado indica que "había sido castrado")
-- - Fecha de nacimiento: el 13.09.2019 faltaban 7 días para que cumpliera 2 años.
--   * 13/09/2019 + 7 días = 20/09/2019 (fecha de su 2.º cumpleaños).
--   * 2 años antes del 20/09/2019 = 20/09/2017 -> '2017-09-20'.
-- - Especie (según clasificación del ejercicio): Herbívoro (come zanahorias)
-- - Fecha de incorporación: '2019-09-13'
-- - Peso de comida diaria en kilos: 250 gramos = 0.25 kg (250 / 1000 = 0.25)
-- - Jaula: 24
-- - Peso al llegar: 1.5 kg
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - DML (Data Manipulation Language): sublenguaje de SQL para insertar,
--   consultar, modificar o eliminar datos (SELECT, INSERT, UPDATE, DELETE).
-- - Sentencia INSERT INTO tabla (columnas) VALUES (valores);
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - Indicamos explícitamente los nombres de las columnas entre paréntesis antes
--   de VALUES para asegurarnos de que cada dato entra en su columna correcta.
-- - Las cadenas de texto y las fechas van entre comillas simples ('...').
-- - Los números (enteros o decimales con punto) van sin comillas.
-- - Las fechas se escriben en formato estándar ISO 'YYYY-MM-DD' ('2017-09-20'),
--   tal y como aparece en los ejemplos de los apuntes ('2020-05-19').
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
    'Conejo',
    'Parches',
    'Macho',
    '2017-09-20',
    'Herbívoro',
    '2019-09-13',
    0.25,
    24,
    1.5
);
