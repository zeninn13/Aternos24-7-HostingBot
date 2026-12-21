
#!/bin/sh

echo "[ViaProxy] Starting proxy..."

java -Xms128M -Xmx384M \
  -jar /app/ViaProxy.jar cli \
  --bind-address 127.0.0.1:25568 \
  --backend-address RBDSMPXDNGA.aternos.me:25565 \
  --backend-version 26.3 \
  --auth-method NONE &

PROXY_PID=$!

echo "[ViaProxy] Waiting for proxy..."

sleep 10

if ! kill -0 "$PROXY_PID" 2>/dev/null; then
  echo "[ViaProxy] Failed to start!"
  exit 1
fi

echo "[Bot] Starting VZAI bot..."

node index.js &
BOT_PID=$!

wait "$BOT_PID"
