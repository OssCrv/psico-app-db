# Base de datos de Psico App

Este repositorio contiene el script SQL `db.v1.sql` con la definición del esquema y datos de prueba para la aplicación **Psico App**. El archivo crea la base de datos `psico_app`, define sus tablas principales y carga información de ejemplo para facilitar pruebas locales.

## Tablas incluidas

- **users**: almacena las credenciales y datos básicos de los usuarios. Define campos para nombres, documento, correo, teléfono, tarjeta profesional y rol (`ADMIN`, `USUARIO`, `TERAPEUTA`, `PACIENTE`).
- **buildings**: representa las sedes o edificios donde se prestan los servicios.
- **facilities**: salas o consultorios dentro de cada edificio. Se relacionan con `buildings` mediante la clave foránea `fk_building`.
- **reservations**: registros de reservas de consultorios. Incluye la fecha de la reserva, fecha de creación, última actualización y relaciones con `facilities` y `users` (terapeutas).

## Datos de prueba

El script incluye inserciones con información de ejemplo para cada tabla. Esto permite validar rápidamente el modelo y realizar pruebas sin necesidad de crear datos manualmente.

## Cómo usar el script

1. Instala y configura un servidor MySQL o MariaDB.
2. Abre una terminal y conéctate al servidor:
   ```bash
   mysql -u <usuario> -p
   ```
3. Ejecuta el contenido del script:
   ```sql
   SOURCE /ruta/al/repositorio/db.v1.sql;
   ```
4. Verifica los datos usando las consultas `SELECT` incluidas al final del archivo.

## Estructura del repositorio

```
psico-app-db/
├── db.v1.sql   # Script con la definición y datos de la base de datos
└── README.md   # Este archivo
```

## Licencia

Este proyecto se distribuye bajo los términos de la licencia MIT. Consulta el archivo `LICENSE` si está disponible o define la licencia que mejor se adapte a tus necesidades.
