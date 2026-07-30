#  Sistema de Gestión para un Centro de Salud



Este proyecto consiste en el desarrollo de una base de datos en **MySQL** para un centro de salud. El sistema permite administrar la información de médicos, empleados, pacientes y vacaciones, facilitando el acceso a la información y mejorando la organización de los procesos internos.

---

## Objetivo

Diseñar una base de datos que permita:

* Registrar médicos y empleados.
* Administrar la información de los pacientes.
* Asignar pacientes a médicos.
* Gestionar las vacaciones del personal.
* Consultar la información de manera rápida y organizada.

---

##  Tecnologías utilizadas

* MySQL
* MySQL Workbench

---

##  Estructura de la Base de Datos

La base de datos **centro_salud** está compuesta por las siguientes tablas:

###  Médicos

Almacena la información de los médicos.

Campos principales:

* id_medico
* nombre
* apellido
* especialidad
* tipo
* horario_consulta
* horas_semanales
* fecha_inicio_sustitucion
* fecha_fin_sustitucion

---

###  Empleados

Almacena la información del personal administrativo y asistencial.

Campos principales:

* id_empleado
* nombre
* apellido
* cargo
* telefono
* correo

---

### Pacientes

Registra la información de los pacientes y el médico asignado.

Campos principales:

* id_paciente
* nombre
* apellido
* documento
* fecha_nacimiento
* direccion
* telefono
* id_medico

---

###  Vacaciones

Permite registrar las vacaciones planificadas o disfrutadas por médicos y empleados.

Campos principales:

* id_vacaciones
* fecha_inicio
* fecha_fin
* estado
* id_medico
* id_empleado

---

##  Relaciones

* Un médico puede atender varios pacientes.
* Un paciente tiene asignado un único médico.
* Un médico puede registrar varias vacaciones.
* Un empleado puede registrar varias vacaciones.

---

##  Cómo ejecutar el proyecto

1. Abrir **MySQL Workbench**.
2. Crear la base de datos:

```sql
CREATE DATABASE centro_salud;
USE centro_salud;
```

3. Ejecutar el script de creación de tablas.
4. Ejecutar el script de inserción de datos.
5. Realizar consultas SQL según sea necesario.

---

##  Ejemplos de consultas

Consultar todos los médicos:

```sql
SELECT * FROM medicos;
```

Consultar todos los pacientes con su médico asignado:

```sql
SELECT
p.nombre AS paciente,
p.apellido,
m.nombre AS medico,
m.especialidad
FROM pacientes p
INNER JOIN medicos m
ON p.id_medico = m.id_medico;
```

Consultar vacaciones registradas:

```sql
SELECT * FROM vacaciones;
```

---


---

