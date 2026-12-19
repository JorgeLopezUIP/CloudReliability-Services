# Alertmanager

## Descripción

Alertmanager es el componente encargado de recibir, agrupar y gestionar las alertas generadas por Prometheus en CloudReliability Services.

Cuando se detecta una interrupción en los servicios supervisados, Alertmanager procesa la alerta y la envía al webhook Flask para iniciar el flujo de recuperación automatizada.

## Configuración

El archivo principal es `alertmanager.yml`.

### Parámetros principales

| Parámetro | Valor | Descripción |
|---|---|---|
| resolve_timeout | 5m | Tiempo de resolución de alertas. |
| group_by | alertname | Agrupa alertas por nombre. |
| group_wait | 5s | Espera antes de enviar la primera notificación. |
| group_interval | 30s | Intervalo entre notificaciones de un grupo actualizado. |
| repeat_interval | 5m | Frecuencia de repetición de alertas persistentes. |
| send_resolved | false | No envía notificaciones de resolución. |

## Integración con Flask

Alertmanager envía las notificaciones al webhook Flask mediante una solicitud HTTP POST:

`http://127.0.0.1:5001/alert`

Alertmanager y el webhook Flask se ejecutan en el mismo servidor y utilizan la interfaz local para comunicarse. Esta dirección presupone que ambos servicios comparten el espacio de red del host

El webhook procesa las alertas y coordina la ejecución de los playbooks de Ansible para la recuperación de los servicios supervisados.

## Flujo de alertas

1. Prometheus detecta una condición que cumple una regla de alerta.
2. La alerta se envía a Alertmanager.
3. Alertmanager agrupa y procesa la notificación.
4. Se envía una solicitud HTTP al webhook Flask.
5. Flask determina qué procedimiento de recuperación corresponde.

## Seguridad

- No exponer el endpoint del webhook innecesariamente.
- Mantener el acceso al servicio restringido al entorno local.
- Evitar publicar credenciales o información sensible.
- Verificar los registros de Alertmanager y Flask durante el diagnóstico de fallos.
