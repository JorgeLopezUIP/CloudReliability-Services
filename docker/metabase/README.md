# Metabase

## Descripción

Metabase es la herramienta de Business Intelligence (BI) utilizada en CloudReliability Services para consultar, analizar y visualizar los datos almacenados en MariaDB.

Permite crear consultas, gráficos y dashboards sin necesidad de desarrollar una interfaz de análisis desde cero.

## Arquitectura

Metabase se ejecuta en un contenedor Docker y comparte una red interna con MariaDB.

- **Puerto:** 3000.
- **Imagen:** `metabase/metabase:latest`.
- **Persistencia:** volumen Docker `metabase_data`.
- **Base de datos interna:** SQLite.
- **Red compartida:** `cloudreliability-db_cloudreliability-network`.

## Conexión con MariaDB

Para realizar los análisis se utiliza una cuenta dedicada:

- **Usuario:** `metabase_read`.
- **Base de datos:** `empresa_it`.
- **Permisos:** `SELECT` y `SHOW VIEW`.

Esta configuración limita el acceso de Metabase a operaciones de consulta, evitando que pueda modificar los registros de la base de datos.

### Parámetros de conexión

| Parámetro | Valor |
|---|---|
| Tipo de base de datos | MariaDB |
| Host | `mariadb` |
| Puerto | `3306` |
| Base de datos | `empresa_it` |
| Usuario | `metabase_read` |
| Contraseña | La configurada durante la creación del usuario |

**Nota:** El nombre `mariadb` corresponde al nombre del servicio Docker en la configuración de MariaDB. Ambos contenedores deben compartir la misma red.

## Despliegue

Desde el directorio `docker/metabase`:

```bash
docker compose up -d
```

La interfaz web estará disponible en:

```text
http://localhost:3000
```

En un servidor remoto se debe sustituir `localhost` por la dirección IP o el nombre DNS del servidor.

## Persistencia

Los datos internos de Metabase se almacenan en un volumen Docker independiente. Esto permite conservar dashboards, consultas y configuraciones al recrear el contenedor.

No se deben publicar los archivos de datos ni las credenciales en el repositorio.

## Seguridad

- Utilizar una contraseña robusta para `metabase_read`.
- Mantener los permisos de solo lectura.
- No publicar contraseñas ni hashes de autenticación.
- Evitar exponer el puerto 3000 directamente a Internet sin controles de acceso.
- Mantener copias de seguridad de la configuración y los datos internos de Metabase.
