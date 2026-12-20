import logging
import subprocess
import threading
import time

from pathlib import Path
from flask import Flask, request, jsonify

app = Flask(__name__)

# Configuración de rutas
PROJECT_DIR = Path(__file__).resolve().parent.parent
ANSIBLE_DIR = PROJECT_DIR / "ansible"
INVENTORY = ANSIBLE_DIR / "inventory.ini"

# Playbooks permitidos
PLAYBOOKS = {
    "NginxDown": {
        "file": "recuperar_nginx_auto.yml",
        "job": "nginx-availability",
        "instance": "http://ubuntu-web",
    },
    "MariaDBDown": {
        "file": "recuperar_mariadb.yml",
        "job": "mariadb-tcp",
        "instance": "ubuntu-web:3306",
    },
}

# Control de ejecuciones
COOLDOWN = 120
last_run = 0
recovery_lock = threading.Lock()

# Registro de actividad
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)


def ejecutar_playbook(nombre_alerta, archivo):
    """Ejecuta el playbook de recuperación correspondiente."""

    global last_run

    try:
        logging.info("Iniciando recuperación: %s", nombre_alerta)

        resultado = subprocess.run(
            [
                "ansible-playbook",
                "-i",
                str(INVENTORY),
                str(ANSIBLE_DIR / archivo),
            ],
            cwd=str(ANSIBLE_DIR),
            capture_output=True,
            text=True,
            timeout=90,
            check=False,
        )

        if resultado.returncode == 0:
            logging.info(
                "Recuperación completada: %s",
                nombre_alerta
            )
        else:
            logging.error(
                "Falló la recuperación de %s: %s",
                nombre_alerta,
                resultado.stderr
            )

    except subprocess.TimeoutExpired:
        logging.error(
            "Tiempo de espera agotado: %s",
            nombre_alerta
        )

    except Exception:
        logging.exception(
            "Error ejecutando recuperación: %s",
            nombre_alerta
        )

    finally:
        last_run = time.monotonic()
        recovery_lock.release()


@app.route("/alert", methods=["POST"])
def recibir_alerta():
    """Recibe alertas enviadas por Alertmanager."""

    global last_run

    if not request.is_json:
        return jsonify({
            "status": "error",
            "message": "Se esperaba contenido JSON."
        }), 400

    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return jsonify({
            "status": "error",
            "message": "Formato JSON inválido."
        }), 400

    alerts = data.get("alerts", [])

    if not isinstance(alerts, list):
        return jsonify({
            "status": "error",
            "message": "El campo alerts debe ser una lista."
        }), 400

    for alert in alerts:
        if not isinstance(alert, dict):
            continue

        if alert.get("status") != "firing":
            continue

        labels = alert.get("labels", {})

        if not isinstance(labels, dict):
            continue

        nombre_alerta = labels.get("alertname")
        configuracion = PLAYBOOKS.get(nombre_alerta)

        if not configuracion:
            continue

        if labels.get("job") != configuracion["job"]:
            continue

        if labels.get("instance") != configuracion["instance"]:
            continue

        if not recovery_lock.acquire(blocking=False):
            return jsonify({
                "status": "ignored",
                "message": "Ya existe una recuperación en curso."
            }), 200

        ahora = time.monotonic()

        if ahora - last_run < COOLDOWN:
            recovery_lock.release()

            return jsonify({
                "status": "ignored",
                "message": "Recuperación en periodo de cooldown."
            }), 200

        archivo = configuracion["file"]

        if not INVENTORY.is_file() or not (ANSIBLE_DIR / archivo).is_file():
            recovery_lock.release()

            logging.error("No se encontró el inventario o el playbook.")

            return jsonify({
                "status": "error",
                "message": "Configuración de Ansible incompleta."
            }), 500

        hilo = threading.Thread(
            target=ejecutar_playbook,
            args=(nombre_alerta, archivo),
            daemon=True,
        )

        try:
            hilo.start()
        except Exception:
            recovery_lock.release()
            logging.exception("No se pudo iniciar el hilo de recuperación")

            return jsonify({
                "status": "error",
                "message": "No se pudo iniciar la recuperación."
            }), 500

        logging.info("Alerta recibida: %s", nombre_alerta)

        return jsonify({
            "status": "accepted",
            "message": "Recuperación iniciada.",
            "alert": nombre_alerta
        }), 202

    return jsonify({
        "status": "ignored",
        "message": "No hay alertas compatibles para recuperar."
    }), 200


if __name__ == "__main__":
    app.run(
        host="127.0.0.1",
        port=5001,
        threaded=True
    )
