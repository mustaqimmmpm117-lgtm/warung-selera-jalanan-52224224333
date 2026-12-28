#!/bin/sh
HOST="${MQTT_HOST:-broker}"
PORT="${MQTT_PORT:-1883}"
echo "delivery-sim started for ${STALL_NAME:-Warung Selera Jalanan} -> $HOST:$PORT"
mosquitto_sub -h "$HOST" -p "$PORT" -u "$MQTT_USER" -P "$MQTT_PASS" -t "warung/52224224333/order/new" | while read -r line; do
  echo "[delivery-sim] order received: $line"
  for status in placed preparing out_for_delivery delivered; do
    PAYLOAD="{\"id\":\"52224224333\",\"status\":\"$status\"}"
    mosquitto_pub -h "$HOST" -p "$PORT" -u "$MQTT_USER" -P "$MQTT_PASS" -t "warung/52224224333/order/status" -m "$PAYLOAD"
    echo "[delivery-sim] status -> $status"
    sleep 3
  done
done