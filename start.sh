#!/bin/sh
set -eu

echo "[ViaProxy] Starting proxy..."

java -Xms128M -Xmx384M \
  -jar /app/ViaProxy.jar cli \
  --bind-address "127.0.0.1:25568" \
  --backend-address "cuis.aternos.host:20526" \
--target-version "26.3" \
--auth-method NONE \
  > /app/viaproxy.log 2>&1 &

PROXY_PID=$!

echo "[ViaProxy] Waiting for proxy..."

sleep 15

if ! kill -0 "$PROXY_PID" 2>/dev/null; then
  echo "[ViaProxy] Failed to start!"
  cat /app/viaproxy.log
  exit 1
fi

echo "[ViaProxy] Initial logs:"
cat /app/viaproxy.log

echo "[ViaProxy] Streaming live logs..."
tail -n 0 -f /app/viaproxy.log &

echo "[Bot] Starting VZAI..."
node index.js