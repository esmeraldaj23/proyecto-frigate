# Cámara Tiandy TC-C320N con Frigate y Home Assistant

Sistema de videovigilancia local: la cámara envía video a **Frigate**, que detecta personas con inteligencia artificial, graba las 24 horas y, a través de **Home Assistant**, manda un aviso con foto al celular por cada persona detectada (app de Home Assistant y ntfy). Sigue grabando aunque se vaya el internet y, cuando regresa, envía un resumen de las detecciones durante el corte.

## Por dónde empezar

1. Abre la guía en `documentacion/` (Word o PDF).
2. **Instalación en la casa del profesor (Docker):** sección **12** de la guía. Empieza por la **12.3 Comprobaciones previas**.
3. Si algo falla: sección **12.10** (errores posibles), **12.11** (qué hacer con un error nuevo) y **13** (problemas comunes).

## Contenido de la carpeta

| Carpeta / archivo | Qué es | Sección de la guía |
|---|---|---|
| `documentacion/Guia_Frigate_HomeAssistant_v6.docx` | Guía completa, editable (índice con Ctrl + clic) | — |
| `documentacion/Guia_Frigate_HomeAssistant_v6.pdf` | La misma guía en PDF | — |
| `docker/config.yml` | Configuración de Frigate para Docker (va en `/opt/frigate/config/`) | 12.6, paso C.2 |
| `docker/frigate-stack.yml` | Stack de Portainer (Docker Compose) para Frigate | 12.6, paso C.3 |
| `home-assistant/ntfy_frigate.sh` | Script que envía la foto a ntfy | 12.8, paso E.2 |
| `home-assistant/shell_command.yaml` | Líneas para `configuration.yaml` que registran el script | 12.8, paso E.3 |
| `home-assistant/automatizaciones/1-persona-detectada-notificaciones.yaml` | Un aviso con foto por cada persona | 7.7 y 12.8, paso E.6 |
| `home-assistant/automatizaciones/2-contar-detecciones-sin-internet.yaml` | Cuenta las personas detectadas mientras no hay internet | 10.6 y 12.8, paso E.7 |
| `home-assistant/automatizaciones/3-resumen-internet-restablecido.yaml` | Aviso de resumen cuando regresa el internet | 10.7 y 12.8, paso E.7 |
| `vm-home-assistant-os/frigate-config.yml` | Configuración usada en la máquina virtual con Home Assistant OS (instalación de prueba) | 5.4 |

## Valores que hay que reemplazar

Los archivos no incluyen contraseñas. Antes de usarlos, cambia lo que está entre `< >` (sin los signos):

- `<CONTRASEÑA_CÁMARA>` y `<CONTRASEÑA_MQTT>`: en el stack de Portainer (variables de entorno).
- `<IP_CÁMARA>`: la IP de la cámara en tu red (sección 12.4).
- `<TU_TEMA_NTFY>`: un tema de ntfy nuevo y difícil de adivinar (sección 7.1).
- `notify.mobile_app_ali_nx3`: la acción de tu celular (Configuración → Herramientas → Acciones → buscar `notify.mobile_app`).

Las automatizaciones necesitan, además, la integración **Ping (ICMP)** con el host `8.8.8.8` y el ayudante contador **Detecciones sin internet** (secciones 10.4 y 10.5).

## Versiones probadas

Home Assistant OS 18.4 (Core 2026.11.3), Frigate 0.18.3, cámara Tiandy TC-C320N. Pruebas del 24 de noviembre y del 2 de diciembre de 2026 (sección 11 de la guía).
