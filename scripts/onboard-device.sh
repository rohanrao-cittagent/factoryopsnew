#!/bin/bash

set -e

DEVICE_ID="${1:-DEVICE-001}"
DEVICE_NAME="${2:-Energy Monitor Device}"
DEVICE_TYPE="${3:-energy_meter}"
MANUFACTURER="${4:-Generic}"
MODEL="${5:-Model-X}"
LOCATION="${6:-Factory Floor 1}"

DEVICE_SERVICE_URL="${DEVICE_SERVICE_URL:-http://localhost:8000}"

echo "Onboarding new device..."
echo "Device ID: $DEVICE_ID"
echo "Device Name: $DEVICE_NAME"
echo "Device Type: $DEVICE_TYPE"
echo "Location: $LOCATION"

RESPONSE=$(curl -s -X POST "$DEVICE_SERVICE_URL/api/v1/devices" \
  -H "Content-Type: application/json" \
  -d "{
    \"device_id\": \"$DEVICE_ID\",
    \"device_name\": \"$DEVICE_NAME\",
    \"device_type\": \"$DEVICE_TYPE\",
    \"manufacturer\": \"$MANUFACTURER\",
    \"model\": \"$MODEL\",
    \"location\": \"$LOCATION\",
    \"phase_type\": \"single\"
  }" 2>&1)

if echo "$RESPONSE" | grep -q "success"; then
  echo "Device registered successfully!"
  echo "$RESPONSE" | python -m json.tool 2>/dev/null || echo "$RESPONSE"
else
  echo "Response: $RESPONSE"
  if echo "$RESPONSE" | grep -q "already exists"; then
    echo "Device already exists, continuing..."
  else
    echo "Warning: Device registration may have failed"
  fi
fi

echo ""
echo "Device onboarding complete!"
echo "To start telemetry simulator for this device, run:"
echo "  docker run --rm -e DEVICE_ID=$DEVICE_ID -e MQTT_BROKER_HOST=emqx --network energy-net telemetry-simulator"
