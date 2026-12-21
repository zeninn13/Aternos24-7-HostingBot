
#!/bin/sh
set -eu

echo "[ViaProxy] Starting proxy..."

java -Xms128M -Xmx384M \
  -jar /app/ViaProxy.jar cli \
  --help=false \
  --bind-address "127.0.0.1:25568" \
  --backend-address "RBDSMPXDNGA.aternos.me:25565" \
  --backend-version "26.3" \
  --auth-method NONE \
  > /app/viaproxy.log 2>&1 &

PROXY_PID=$!

echo "[ViaProxy] Waiting for startup..."

sleep 10

if ! kill -0 "$PROXY_PID" 2>/dev/null; then
  echo "[ViaProxy] Failed to start. Logs:"
  cat /app/viaproxy.log
  exit 1
fi

echo "[ViaProxy] Process is running."
echo "[ViaProxy] Startup logs:"
cat /app/viaproxy.log

echo "[Bot] Starting VZAI..."

node index.js
