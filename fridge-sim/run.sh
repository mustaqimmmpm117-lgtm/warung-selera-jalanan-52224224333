#!/bin/sh
HOST="${MQTT_HOST:-broker}"
PORT="${MQTT_PORT:-1883}"
echo "fridge-sim started for ${STALL_NAME:-Warung Selera Jalanan} -> $HOST:$PORT"
i=1
while true; do
  TEMP="3.$((i % 9))"
  MSG="{\"id\":\"52224224333\",\"temp\":$TEMP,\"seq\":$i}"
  mosquitto_pub -h "$HOST" -p "$PORT" -u "$MQTT_USER" -P "$MQTT_PASS" -t "warung/52224224333/freezer/temp" -m "$MSG" || echo "publish failed"
  echo "[fridge-sim] sent $MSG"
  i=$((i + 1))
  sleep 5
done