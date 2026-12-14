# psico-app-db — Relational Database Schema & SQL Scripts

MySQL relational database schema and SQL initialization scripts for the **[psico-app](https://github.com/OssCrv/psico-app)** clinic and therapist reservation platform.

## Overview

This repository stores the database structure and SQL scripts required to support appointment scheduling, user management, and Role-Based Access Control (`ADMIN`, `TERAPEUTA`, `PACIENTE`, `USUARIO`) for the Spring Boot backend.

## Tech Stack

- **Database Engine:** MySQL
- **Query Language:** SQL (DDL / DML scripts)

## Related Repositories

- **Backend REST API (Java / Spring Boot):** [psico-app](https://github.com/OssCrv/psico-app)
- **Frontend Application (TypeScript):** [psico-app-front](https://github.com/OssCrv/psico-app-front)

## Usage (Local Setup)

1. **Clone the repository:**

```bash
git clone [https://github.com/OssCrv/psico-app-db.git](https://github.com/OssCrv/psico-app-db.git)
cd psico-app-db
```

2. **Create and initialize the database in MySQL:**
Run the included `.sql` schema/seed scripts in your local MySQL instance (via MySQL Workbench or CLI):

```bash
mysql -u <username> -p < <schema_script>.sql
```

3. **Connect with the backend:**
Ensure the database name, host, and credentials match your `application.properties` configuration in [psico-app](https://github.com/OssCrv/psico-app).

## Author

**Ossman Carvajal** — [LinkedIn](https://linkedin.com/in/carvajalossman) · `carvajalossman@gmail.com`


## Español



# Base de datos de Psico App

Este repositorio contiene la definición del esquema y los datos de arranque de la base de datos utilizada por el proyecto [psico-app](https://github.com/OssCrv/psico-app), que actúa como **backend** para la plataforma de acompañamiento psicológico. El **front-end** correspondiente se encuentra en [psico-app-front](https://github.com/OssCrv/psico-app-front). Aquí encontrarás el script `db.v1.sql`, responsable de crear el esquema `psico_app`, poblarlo con información de referencia y ofrecer consultas de verificación.

## Contenido del script `db.v1.sql`

1. Elimina el esquema `psico_app` si existe (`DROP SCHEMA IF EXISTS`).
2. Crea nuevamente el esquema y lo selecciona para trabajar (`CREATE SCHEMA` y `USE`).
3. Define las tablas principales del dominio.
4. Inserta datos de prueba para usuarios, sedes, consultorios y reservas.
5. Incluye consultas `SELECT` y `DESCRIBE` para validar la estructura y el contenido.

## Estructura de tablas

### `users`

| Columna            | Tipo / Restricciones                                                                 | Descripción                                                                                         |
|--------------------|---------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------|
| `id_user`          | `INT` PK, `AUTO_INCREMENT`, `NOT NULL`                                                | Identificador único del usuario.                                                                    |
| `username`         | `VARCHAR(50) NOT NULL`                                                                | Nombre de usuario utilizado para autenticación.                                                      |
| `pass`             | `VARCHAR(255) NOT NULL`                                                               | Contraseña cifrada (hash bcrypt).                                                                   |
| `first_name`       | `VARCHAR(100)`                                                                        | Nombres del usuario.                                                                                |
| `last_name`        | `VARCHAR(100)`                                                                        | Apellidos del usuario.                                                                              |
| `doc_type`         | `ENUM('CC','TI','CE') NOT NULL DEFAULT 'CC'`                                          | Tipo de documento de identidad.                                                                     |
| `document`         | `VARCHAR(100)`                                                                        | Número de documento.                                                                                |
| `professional_card`| `BOOLEAN DEFAULT false`                                                               | Indica si el usuario posee tarjeta profesional.                                                     |
| `email`            | `VARCHAR(100)`                                                                        | Correo electrónico de contacto.                                                                     |
| `telephone`        | `VARCHAR(100)`                                                                        | Número telefónico de contacto.                                                                      |
| `is_active`        | `BOOLEAN DEFAULT true`                                                                | Bandera que controla si la cuenta está activa.                                                      |
| `rol`              | `ENUM('ADMIN','USUARIO','TERAPEUTA','PACIENTE') NOT NULL DEFAULT 'USUARIO'`           | Rol asignado dentro de la aplicación (administrador, terapeuta, etc.).                              |

### `buildings`

| Columna             | Tipo / Restricciones                                   | Descripción                                             |
|---------------------|---------------------------------------------------------|---------------------------------------------------------|
| `id_building`       | `INT` PK, `AUTO_INCREMENT`, `NOT NULL`                  | Identificador de la sede.                                |
| `owners_name`       | `VARCHAR(100)`                                         | Nombre del propietario de la sede.                       |
| `buildings_address` | `VARCHAR(200)`                                         | Dirección física del edificio.                           |
| `buildings_name`    | `VARCHAR(100)`                                         | Nombre comercial de la sede.                             |

### `facilities`

| Columna        | Tipo / Restricciones                         | Descripción                                                                  |
|----------------|-----------------------------------------------|------------------------------------------------------------------------------|
| `id_facility`  | `INT` PK, `AUTO_INCREMENT`, `NOT NULL`        | Identificador del consultorio o sala.                                       |
| `room_number`  | `VARCHAR(100)`                               | Nombre o numeración del consultorio.                                        |
| `fk_building`  | `INT`, FK → `buildings.id_building`          | Sede a la que pertenece el consultorio.                                     |

### `reservations`

| Columna          | Tipo / Restricciones                                              | Descripción                                                                 |
|------------------|--------------------------------------------------------------------|-----------------------------------------------------------------------------|
| `id_reservation` | `INT` PK, `AUTO_INCREMENT`, `NOT NULL`                             | Identificador de la reserva.                                               |
| `reservation_date` | `DATETIME`                                                       | Fecha y hora en que inicia la reserva.                                     |
| `date_creation`  | `TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP`                    | Momento en que se creó el registro.                                        |
| `last_update`    | `TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP` | Última modificación automática del registro.                               |
| `fk_facility`    | `INT NOT NULL`, FK → `facilities.id_facility`                     | Consultorio reservado.                                                      |
| `fk_therapist`   | `INT NOT NULL`, FK → `users.id_user`                              | Terapeuta asignado a la reserva.                                           |

## Datos iniciales cargados

El script agrega registros de referencia que permiten ejecutar el backend inmediatamente después de restaurar la base de datos:

- **Usuarios**
  - `Admin`: rol `ADMIN`, documento `1010100100`, contraseña cifrada con bcrypt, correo `admin@prueba.com`, teléfono `(4) 589 93 84`, tarjeta profesional desactivada.
  - `Maira`: rol `TERAPEUTA`, documento `1010100101`, tarjeta profesional activa, correo `maira@prueba.com`.
- **Edificio**
  - `El Psicotaller`: propiedad de `Ricardo Escobar`, dirección `Cl. 49b #64b - 96 int 202, Medellín, Antioquia`.
- **Consultorios**
  - Cuatro consultorios numerados del 1 al 4 (`Consultorio 1` a `Consultorio 4`), todos asociados al edificio anterior.
- **Reservas**
  - Seis reservas entre el 25 y 26 de abril de 2022 para la terapeuta `Maira` (ID de usuario 2), distribuidas entre los consultorios 1, 2, 3 y 4.

Estas inserciones facilitan pruebas de autenticación, disponibilidad de consultorios y funcionamiento del módulo de agenda en el backend.

## Cómo ejecutar el script

1. Instala y configura un servidor MySQL o MariaDB.
2. Conéctate a la instancia:
   ```bash
   mysql -u <usuario> -p
   ```
3. Ejecuta el script indicando la ruta absoluta o relativa:
   ```sql
   SOURCE /ruta/al/repositorio/db.v1.sql;
   ```
4. Verifica el contenido con las consultas `SELECT` y `DESCRIBE` incluidas al final del archivo.

## Estructura del repositorio

```
psico-app-db/
├── db.v1.sql   # Script con la definición y datos de la base de datos
└── README.md   # Documentación de este repositorio
```

## Licencia

Este proyecto se distribuye bajo los términos de la licencia MIT. Consulta el archivo `LICENSE` si está disponible o define la licencia que mejor se adapte a tus necesidades.
