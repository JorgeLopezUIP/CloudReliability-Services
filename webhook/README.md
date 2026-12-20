# Flask Webhook

## Descripción

El webhook Flask es el componente encargado de recibir las alertas generadas por Alertmanager y coordinar la recuperación automática de servicios mediante Ansible.

Forma parte del sistema de automatización de CloudReliability Services.

## Funcionamiento

1. Prometheus detecta una interrupción y genera una alerta.
2. Alertmanager recibe y procesa la alerta.
3. Alertmanager envía una solicitud HTTP POST al webhook.
4. Flask identifica el servicio afectado.
5. Se selecciona el playbook de Ansible correspondiente.
6. Ansible ejecuta el procedimiento de recuperación.

## Alertas soportadas

| Alerta | Playbook |
|---|---|
| NginxDown | recuperar_nginx_auto.yml |
| MariaDBDown | recuperar_mariadb.yml |

## Configuración

El webhook utiliza las siguientes características:

- Framework: Flask.
- Puerto: 5001.
- Endpoint: `/alert`.
- Método HTTP: POST.
- Cooldown: 120 segundos.
- Ejecución de playbooks en segundo plano.
- Control de ejecuciones simultáneas.

## Instalación

Crear un entorno virtual:

```bash
python3 -m venv .venv
```

Activarlo:

```bash
source .venv/bin/activate
```

Instalar dependencias:

```bash
pip install -r webhook/requirements.txt
```

## Ejecución

Desde la raíz del proyecto:

```bash
python webhook/app.py
```

El endpoint estará disponible localmente en:

```text
http://127.0.0.1:5001/alert
```

## Seguridad

- El servicio escucha únicamente en la interfaz local.
- Solo se permiten playbooks definidos en el código.
- Se validan los nombres de las alertas y sus etiquetas.
- Se evita iniciar recuperaciones simultáneas.
- Se aplica un periodo de espera entre ejecuciones.
- El inventario real de Ansible debe mantenerse fuera del repositorio.

## Consideraciones

El webhook requiere Flask, Ansible, acceso al inventario local y permisos suficientes para ejecutar los playbooks de recuperación.

La configuración de Alertmanager debe apuntar al endpoint local del webhook.
