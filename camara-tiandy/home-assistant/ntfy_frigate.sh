#!/bin/sh
# Envia a Ntfy la foto de una deteccion de Frigate
# Uso: ntfy_frigate.sh <id_evento> <camara>

EVENT_ID="$1"
CAMARA="$2"
TOPIC="<TU_TEMA_NTFY>"
HA_URL="https://ha.lgama.dev"
FRIGATE_URL="http://192.168.0.146:5000"
FOTO="/tmp/frigate_${EVENT_ID}.jpg"

# Esperar a que Frigate genere la foto
sleep 3

# 1) Descargar la foto del evento (con el recuadro dibujado)
curl -s -f -o "$FOTO" \
  "${FRIGATE_URL}/api/events/${EVENT_ID}/snapshot.jpg?bbox=1"

# 2) Enviar a Ntfy: con foto si se descargo, solo texto si no
if [ -s "$FOTO" ]; then
  curl -s -T "$FOTO" \
    -H "Title: Frigate - Persona detectada" \
    -H "Message: Se detecto una persona en la camara ${CAMARA}" \
    -H "Tags: rotating_light" \
    -H "Priority: high" \
    -H "Filename: deteccion.jpg" \
    -H "Click: ${HA_URL}/camara-frigate" \
    -H "Actions: view, Ver camara, ${HA_URL}/camara-frigate" \
    "https://ntfy.sh/${TOPIC}"
else
  curl -s \
    -H "Title: Frigate - Persona detectada" \
    -H "Tags: rotating_light" \
    -H "Priority: high" \
    -H "Actions: view, Ver camara, ${HA_URL}/camara-frigate" \
    -d "Se detecto una persona en la camara ${CAMARA} (sin foto)" \
    "https://ntfy.sh/${TOPIC}"
fi

# 3) Borrar la foto temporal
rm -f "$FOTO"
