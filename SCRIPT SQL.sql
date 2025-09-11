CREATE TABLE IF NOT EXISTS usuarios (
    id BIGSERIAL PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    direccion VARCHAR(200),
    telefono VARCHAR(20),
    correo_electronico VARCHAR(150) UNIQUE NOT NULL,
    salario_base NUMERIC(15,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS tipo_prestamo (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

INSERT INTO tipo_prestamo (nombre) VALUES ('Préstamo Hipotecario');
INSERT INTO tipo_prestamo (nombre) VALUES ('Préstamo de Vehículo');
INSERT INTO tipo_prestamo (nombre) VALUES ('Préstamo de Libre Inversión');
INSERT INTO tipo_prestamo (nombre) VALUES ('Préstamo Educativo');
INSERT INTO tipo_prestamo (nombre) VALUES ('Préstamo de Consumo');


CREATE TABLE IF NOT EXISTS solicitud_credito (
    id BIGSERIAL PRIMARY KEY,
    documento_cliente VARCHAR(15) NOT NULL,
    plazo NUMERIC(5) NOT NULL,
    monto NUMERIC(15,2) NOT NULL,
    id_tipo_prestamo BIGSERIAL NOT null,
    estado VARCHAR(25) NOT NULL,
    CONSTRAINT solicitud_credito_tipo_prestamo FOREIGN KEY (id_tipo_prestamo) REFERENCES tipo_prestamo (id)
);

CREATE TABLE users (
    id UUID PRIMARY key DEFAULT gen_random_uuid(),
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    roles VARCHAR(255) NOT NULL
);


ALTER TABLE usuarios ADD COLUMN documento varchar(15);

