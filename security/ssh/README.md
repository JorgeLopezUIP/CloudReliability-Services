# SSH Security

## Descripción

SSH (Secure Shell) es el protocolo utilizado para administrar remotamente los servidores de CloudReliability Services de forma cifrada.

Se utiliza para realizar tareas administrativas y permitir la comunicación entre los nodos que participan en la infraestructura.

## Medidas de seguridad

La configuración propuesta incorpora las siguientes medidas:

- Deshabilitar el acceso directo del usuario root.
- Priorizar la autenticación mediante claves públicas.
- Deshabilitar contraseñas vacías.
- Limitar los intentos de autenticación.
- Establecer un tiempo máximo para completar la autenticación.
- Restringir el acceso a usuarios autorizados.
- Configurar tiempos de inactividad de las conexiones.

## Configuración

El archivo `sshd_config.example` contiene una configuración de referencia para reforzar el servicio SSH.

En Ubuntu Server se pueden utilizar archivos adicionales dentro de:

`/etc/ssh/sshd_config.d/`

Antes de aplicar cualquier modificación se debe:

1. Comprobar que la autenticación mediante claves SSH funciona.
2. Mantener una sesión administrativa abierta.
3. Validar la configuración con `sshd -t`.
4. Aplicar los cambios de forma controlada.
5. Verificar una nueva conexión SSH.

## Consideraciones

La configuración debe adaptarse a los usuarios autorizados y a las necesidades de administración de cada servidor.

No se deben publicar claves privadas, contraseñas ni inventarios reales en el repositorio.
