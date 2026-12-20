# Fail2Ban

## Descripción

Fail2Ban es una herramienta de seguridad que supervisa los registros del sistema para identificar comportamientos sospechosos, especialmente intentos repetidos de autenticación fallida.

En CloudReliability Services se utiliza como mecanismo de protección para el servicio SSH.

## Funcionamiento

1. Fail2Ban supervisa los registros de autenticación del sistema.
2. Identifica intentos fallidos de acceso SSH.
3. Compara los intentos con los límites establecidos.
4. Si una dirección supera el número permitido de intentos, aplica un bloqueo temporal.
5. Una vez transcurrido el periodo configurado, el bloqueo puede expirar automáticamente.

## Parámetros de configuración

| Parámetro | Valor | Descripción |
|---|---|---|
| bantime | 30 minutos | Duración del bloqueo. |
| findtime | 10 minutos | Ventana de detección. |
| maxretry | 5 | Intentos fallidos permitidos. |
| backend | systemd | Fuente de registros. |
| jail | sshd | Servicio protegido. |

## Instalación

En Ubuntu Server:

```bash
sudo apt update
sudo apt install fail2ban
```

## Configuración

El archivo `jail.local.example` contiene una configuración de referencia.

Para utilizarla, se puede copiar a:

`/etc/fail2ban/jail.local`

Antes de reiniciar el servicio, validar su configuración.

## Verificación

Consultar el estado:

```bash
sudo systemctl status fail2ban
```

Consultar el estado de la protección SSH:

```bash
sudo fail2ban-client status sshd
```

Consultar las cárceles activas:

```bash
sudo fail2ban-client status
```

## Seguridad

- Mantener los umbrales de bloqueo adecuados al entorno.
- Evitar bloquear direcciones administrativas legítimas.
- Revisar periódicamente los registros.
- No desactivar la protección SSH sin una justificación.
- Probar el acceso administrativo después de cualquier cambio de configuración.

## Protección de MariaDB

Fail2Ban también contempla la protección de MariaDB frente a intentos repetidos de autenticación fallida.

La cárcel `mariadb-auth` utiliza un filtro personalizado que identifica mensajes de acceso denegado en los registros de errores de MariaDB.

### Parámetros

| Parámetro | Valor |
|---|---|
| Puerto | 3306 |
| Intentos permitidos | 5 |
| Ventana de detección | 10 minutos |
| Duración del bloqueo | 30 minutos |
| Filtro | mariadb-auth |

La cárcel requiere acceso al archivo de registro de errores de MariaDB desde el sistema anfitrión. En instalaciones Docker debe configurarse correctamente el acceso al archivo antes de habilitarla.

### Protección complementaria del puerto

El puerto 3306 debe estar restringido mediante el firewall a los equipos que necesiten acceder a MariaDB.

Fail2Ban complementa esta restricción, pero no sustituye las reglas de firewall ni la autenticación de MariaDB.
