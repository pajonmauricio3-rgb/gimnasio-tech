CREATE DATABASE IF NOT EXISTS gimnasiotech;
USE gimnasiotech;

CREATE TABLE IF NOT EXISTS socios (
    NroDeSocio INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    Edad INT,
    Dni VARCHAR(50),
    Domicilio VARCHAR(70),
    FechaDeInscripción DATE
);
CREATE TABLE IF NOT EXISTS profesores (
    NroProfesor INT PRIMARY KEY AUTO_INCREMENT, 
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    Edad INT,
    Dni VARCHAR(50),
    Domicilio VARCHAR(50)
);
CREATE TABLE IF NOT EXISTS clase(
    id_clase INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(50),
    Horario TIME,
    Cupo_maximo INT,
    id_profesor INT, 
    FOREIGN KEY (id_profesor) REFERENCES profesores (NroProfesor)
);
CREATE TABLE IF NOT EXISTS inscripciones(
    id_inscripcion INT PRIMARY KEY AUTO_INCREMENT,
    id_socio INT,
    id_clase INT,
    fecha_inscripcion DATE,
    estado VARCHAR(50) DEFAULT "Activa",
    FOREIGN KEY (id_socio) REFERENCES socios (NroDeSocio),
    FOREIGN KEY (id_clase) REFERENCES clase (id_clase)
);

INSERT INTO profesores (Nombre, Apellido, Edad, Dni, Domicilio) VALUES
('Carlos', 'Pérez', 35, '32111222', 'Av. Siempreviva 742'),
('Laura', 'Gómez', 29, '36444555', 'Calle Falsa 123'),
('Mariano', 'Rodríguez', 42, '28999000', 'Mitre 456');

INSERT INTO socios (Nombre, Apellido, Edad, Dni, Domicilio, FechaDeInscripción) VALUES
('Juan', 'López', 24, '42111333', 'Rivadavia 1100', '2026-01-15'),
('Ana', 'Martínez', 31, '35444666', 'Belgrano 250', '2026-02-10'),
('Lucas', 'Díaz', 19, '45888999', 'San Martín 789', '2026-03-01'),
('Sofía', 'Fernández', 28, '38222111', 'Directorios 1420', '2026-05-20');

INSERT INTO clase (Nombre, Horario, Cupo_maximo, id_profesor) VALUES
('Crossfit', '08:00:00', 15, 1), -- Dictada por Carlos
('Yoga', '10:00:00', 20, 2),     -- Dictada por Laura
('Spinning', '19:00:00', 25, 3), -- Dictada por Mariano
('Boxeo', '20:00:00', 12, 1);    -- Dictada por Carlos

INSERT INTO inscripciones (id_socio, id_clase, fecha_inscripcion, estado) VALUES
(1, 1, '2026-06-01', 'Activa'), -- Juan se anotó a Crossfit
(1, 3, '2026-06-01', 'Activa'), -- Juan también se anotó a Spinning
(2, 2, '2026-06-02', 'Activa'), -- Ana se anotó a Yoga
(3, 1, '2026-06-02', 'Activa'), -- Lucas se anotó a Crossfit
(4, 4, '2026-06-03', 'Activa'); -- Sofía se anotó a Boxeo

# ¿Cuáles son las clases más populares?
SELECT 
    c.Nombre AS Clase, 
    COUNT(i.id_inscripcion) AS Total_Inscriptos
FROM clase c
LEFT JOIN inscripciones i ON c.id_clase = i.id_clase
GROUP BY c.Nombre
ORDER BY Total_Inscriptos DESC;

#Alerta de cupo lleno
SELECT 
    c.Nombre AS Clase, 
    c.Cupo_maximo,
    COUNT(i.id_inscripcion) AS Cupos_Ocupados
FROM clase c
INNER JOIN inscripciones i ON c.id_clase = i.id_clase
GROUP BY c.Nombre, c.Cupo_maximo
HAVING Cupos_Ocupados >= c.Cupo_maximo;

#Listado de socios "Premium" (Uso de HAVING complejo)
#Queremos premiar o identificar a los socios que asisten a más de una actividad en el gimnasio:
SELECT 
    s.Nombre, 
    s.Apellido, 
    COUNT(i.id_clase) AS Cantidad_Clases
FROM socios s
INNER JOIN inscripciones i ON s.NroDeSocio = i.id_socio
GROUP BY s.NroDeSocio, s.Nombre, s.Apellido
HAVING Cantidad_Clases > 1;
