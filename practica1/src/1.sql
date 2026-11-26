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
