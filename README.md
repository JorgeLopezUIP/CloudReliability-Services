# CloudReliability Services

Plataforma de administración, monitorización y recuperación automatizada de infraestructura basada en Linux. El proyecto integra herramientas de observabilidad, gestión de bases de datos, automatización y seguridad para facilitar la supervisión de servicios y la respuesta ante fallos.

## Descripción general

CloudReliability Services implementa una infraestructura distribuida en dos máquinas virtuales Linux. La solución combina servicios de base de datos y aplicaciones con herramientas de monitorización y automatización.

El objetivo es evolucionar de una administración tradicional de sistemas hacia un modelo inspirado en las prácticas de **Site Reliability Engineering (SRE)**, incorporando monitorización continua, centralización de registros, alertas y recuperación automatizada.

## Arquitectura del proyecto

La infraestructura está distribuida en dos máquinas virtuales conectadas mediante una red privada Host-Only.

- **Ubuntu Server:** aloja los servicios de infraestructura, base de datos y aplicaciones.
- **Debian:** aloja las herramientas de monitorización, observabilidad y automatización.

![Diagrama de arquitectura de CloudReliability Services](docs/images/dashboard.jpeg)

### Componentes principales

| Máquina virtual | Componentes |
|---|---|
| Ubuntu Server | MariaDB, Metabase, Nginx, Node Exporter, MariaDB Exporter, Alloy y Fail2Ban. |
| Debian | Prometheus, Grafana, Loki, Alertmanager, Blackbox Exporter, Flask y Ansible. |

## Monitorización y observabilidad

El proyecto utiliza diferentes herramientas para recopilar métricas, centralizar registros y visualizar el estado de los servicios.

- **Prometheus:** recopila métricas de infraestructura y disponibilidad.
- **Grafana:** presenta las métricas y registros mediante dashboards.
- **Loki:** centraliza los registros de MariaDB y Fail2Ban.
- **Alloy:** recopila los registros del servidor Ubuntu y los envía a Loki.
- **Blackbox Exporter:** comprueba la disponibilidad de Nginx y la conectividad TCP de MariaDB.

### Dashboard de Grafana

Se desarrolló un dashboard para visualizar el comportamiento de MariaDB, el tráfico de red, las consultas, los registros y el estado de disponibilidad de los servicios.

![Dashboard de Grafana de CloudReliability Services](docs/images/grafana.png)

El dashboard incluye paneles para:

1. Consultas por segundo.
2. Tráfico de red recibido.
3. Tráfico de red enviado.
4. Consultas y rendimiento mediante registros de consultas lentas.
5. Eventos de Fail2Ban.
6. Estado de conexión de MariaDB.
7. Registros generales de MariaDB.
8. Registros de errores y accesos denegados.

## Alertas y recuperación automatizada

La solución integra Prometheus, Alertmanager, Flask y Ansible para automatizar la respuesta ante determinados fallos.

El flujo de recuperación funciona de la siguiente manera:

1. Prometheus detecta la indisponibilidad de Nginx o MariaDB.
2. Se genera una alerta cuando la condición se mantiene durante el periodo configurado.
3. Alertmanager recibe la alerta y la envía al webhook de Flask.
4. Flask valida la alerta y aplica un periodo de espera para evitar ejecuciones repetidas.
5. Ansible ejecuta el playbook correspondiente en el servidor Ubuntu.
6. Se comprueba nuevamente la disponibilidad del servicio.

Los playbooks de recuperación implementados son:

- `recuperar_nginx_auto.yml`
- `recuperar_mariadb.yml`

También se incluyen playbooks para realizar copias de seguridad y restauraciones de bases de datos.

## Seguridad

Se incorporaron mecanismos de seguridad para proteger los servicios y reducir los riesgos de acceso no autorizado.

- **Fail2Ban:** protege SSH y MariaDB mediante reglas de detección de intentos fallidos.
- **SSH:** se incluye una plantilla de configuración para reforzar la seguridad del acceso remoto.
- **MariaDB:** se utiliza un usuario de solo lectura para la conexión de Metabase.
- **Variables de entorno:** las credenciales se gestionan mediante archivos `.env`, excluidos del repositorio.
- **Ansible:** permite centralizar tareas administrativas y automatizar procedimientos de recuperación.

Las configuraciones de endurecimiento SSH incluidas en el repositorio son plantillas de referencia y deben revisarse antes de aplicarse en un entorno activo.

## Tecnologías utilizadas

| Tecnología | Propósito |
|---|---|
| Ubuntu Server | Servidor de infraestructura |
| Debian | Servidor de monitorización y automatización |
| Docker | Contenedorización de aplicaciones |
| MariaDB | Sistema gestor de bases de datos |
| Metabase | Visualización y análisis de datos |
| Prometheus | Recolección de métricas |
| Grafana | Visualización y dashboards |
| Loki | Centralización de registros |
| Alloy | Recolección y envío de logs |
| Alertmanager | Gestión y distribución de alertas |
| Blackbox Exporter | Comprobación de disponibilidad |
| Ansible | Automatización y recuperación |
| Flask | Webhook para procesar alertas |
| Fail2Ban | Protección frente a intentos de acceso fallidos |

## Estructura del repositorio

```text
CloudReliability-Services/
├── README.md
├── database/
│   ├── 01-schema.sql
│   └── 02-sample_data.sql
├── docker/
│   ├── mariadb/
│   │   ├── .env.example
│   │   ├── docker-compose.yml
│   │   └── slow-query.cnf
│   └── metabase/
│       ├── docker-compose.yml
│       └── README.md
├── monitoring/
│   ├── alertmanager/
│   ├── alloy/
│   ├── grafana/
│   │   └── dashboards/
│   ├── loki/
│   └── prometheus/
├── ansible/
│   ├── backup_database.yml
│   ├── restore_database.yml
│   ├── recuperar_mariadb.yml
│   ├── recuperar_nginx_auto.yml
│   ├── desplegar_infraestructura.yml
│   └── inventory.example.ini
├── webhook/
│   ├── app.py
│   ├── requirements.txt
│   └── README.md
├── security/
│   ├── ssh/
│   └── fail2ban/
└── docs/
    └── images/
        ├── arquitectura.png
        └── grafana-dashboard.png
```

## Instalación y configuración

El repositorio contiene configuraciones y plantillas para reproducir los componentes principales del proyecto.

### 1. Clonar el repositorio

```bash
git clone https://github.com/JorgeLopezUIP/CloudReliability-Services.git
cd CloudReliability-Services
```

### 2. Configurar MariaDB

```bash
cd docker/mariadb
cp .env.example .env
```

Editar el archivo `.env` y establecer las credenciales correspondientes. No utilizar los valores de ejemplo en un entorno real.

Proteger el archivo:

```bash
chmod 600 .env
```

Validar y desplegar el servicio:

```bash
docker compose config
docker compose up -d
```

### 3. Configurar Metabase

Revisar el archivo `docker/metabase/docker-compose.yml` y verificar que la red Docker externa indicada exista antes de iniciar el servicio.

```bash
cd docker/metabase
docker compose config
docker compose up -d
```

### 4. Configurar Ansible

Crear el inventario local a partir de la plantilla:

```bash
cd ansible
cp inventory.example.ini inventory.ini
```

Editar `inventory.ini` para establecer la dirección IP y el usuario SSH del servidor Ubuntu.

Verificar la conectividad:

```bash
ansible -i inventory.ini web -m ping
```

### 5. Configurar el webhook

Instalar las dependencias de Python:

```bash
cd webhook
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

El webhook utiliza Flask para recibir alertas de Alertmanager y ejecutar los playbooks de Ansible correspondientes.

**Nota:** revisar las direcciones IP, credenciales, rutas, redes Docker y archivos de configuración antes de desplegar los componentes. Las configuraciones del repositorio son plantillas de referencia y pueden requerir ajustes según el entorno.

## Automatizaciones disponibles

| Playbook | Función |
|---|---|
| `backup_database.yml` | Realiza copias de seguridad de las bases de datos. |
| `restore_database.yml` | Restaura una base de datos seleccionada. |
| `recuperar_mariadb.yml` | Comprueba y recupera el servicio MariaDB. |
| `recuperar_nginx_auto.yml` | Comprueba y recupera el servicio Nginx. |
| `desplegar_infraestructura.yml` | Automatiza tareas de preparación y despliegue. |

**Importante:** el playbook de restauración realiza operaciones destructivas sobre la base de datos seleccionada. Debe probarse cuidadosamente antes de utilizarlo.

## Estado del proyecto

CloudReliability Services integra monitorización, observabilidad, seguridad y recuperación automatizada en una infraestructura distribuida de dos máquinas virtuales.

El proyecto fue desarrollado con fines académicos y de aprendizaje, aplicando conceptos y herramientas utilizados en la administración moderna de sistemas y en prácticas SRE.

