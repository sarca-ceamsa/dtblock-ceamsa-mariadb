# CEAMSA MariaDB DTBlock

Base de datos MariaDB inicializada con el esquema de tablas del sistema CEAMSA.

## Tablas creadas automáticamente
- `opcua_data` — lecturas en tiempo real del servidor OPC UA
- `predicted_data` — predicciones generadas por ml-pectina
- `prescripted_data` — valores prescritos
- `acid_alarms` — alarmas de dosificación de ácido

## Variables de entorno requeridas

| Variable               | Descripción                  |
|------------------------|------------------------------|
| MARIADB_ROOT_PASSWORD  | Contraseña root              |
| MARIADB_DATABASE       | Nombre de la base de datos   |
| MARIADB_USER           | Usuario de la aplicación     |
| MARIADB_PASSWORD       | Contraseña del usuario       |

## Puerto expuesto
3306 (MySQL/MariaDB)
