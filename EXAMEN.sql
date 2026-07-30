
CREATE TABLE MediSistema;

USE MediSistema;

CREATE TABLE medicos (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    especialidad VARCHAR(100),
    tipo ENUM('Titular','Interino','Sustituto') NOT NULL,
    horario DATETIME,
    fecha_sustitucion DATE NOT NULL

);

CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    cargo ENUM('ATS','Auxiliar de Enfermería','Celador','Administrativo') NOT NULL,
    horario VARCHAR(50)
   
);


CREATE TABLE pacientes (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    id_medico INT,
    FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);


CREATE TABLE vacaciones (
    id_vacaciones INT AUTO_INCREMENT PRIMARY KEY,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado ENUM('Planificadas','Disfrutadas') NOT NULL,
    id_medico INT NULL,
    id_empleado INT NULL,
    FOREIGN KEY (id_medico) REFERENCES medicos(id_medico),
    FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado)
);

INSERT INTO medicos
(nombre,  especialidad, tipo, horario, fecha_sustitucion )
VALUES
('Juan',  'Medicina General', 'Titular', 'Lunes a Viernes 08:00-12:00', 2026-08-12),
('María',  'Pediatría', 'Interino', 'Lunes a Viernes 13:00-17:00',  2026-08-25),
('Carlos',  'Cardiología', 'Sustituto', 'Lunes a Sábado 08:00-14:00', '2026-08-28');

INSERT INTO empleados
(nombre,  cargo, horario)
VALUES
('Ana',  'Administrativo',  'Lunes a Sábado 08:00-14:00'),
('Luis',  'Celador', 'Lunes a Sábado 08:00-14:00' ),
('Sofía',  'Auxiliar de Enfermería',  'Lunes a Sábado 08:00-14:00');


INSERT INTO pacientes
(nombre, id_medico)
VALUES
('Pedro',  1),
('Laura',  2),
('Miguel', 3);

INSERT INTO vacaciones
(fecha_inicio, fecha_fin, estado, id_medico, id_empleado)
VALUES
('2026-08-01', '2026-08-15', 'Planificadas', 1, NULL),
('2026-09-05', '2026-09-12', 'Disfrutadas', NULL, 2),
('2026-10-10', '2026-10-20', 'Planificadas', 3, NULL);

SELECT * FROM medicos;
-- consulta pacientes con medico asigando
SELECT
p.nombre AS paciente,
p.apellido,
m.nombre AS medico,
m.especialidad
FROM pacientes p
INNER JOIN medicos m
ON p.id_medico = m.id_medico;

-- consultar vacaciones 

SELECT * FROM vacaciones;

