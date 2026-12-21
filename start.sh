
#!/bin/sh
set -eu

echo "[ViaProxy] Starting..."

java -Xms128M -Xmx384M \
  -jar /app/ViaProxy.jar cli \
  --help false \
  --bind-address 0.0.0.0:25568 \
  --backend-address RBDSMPXDNGA.aternos.me:25565 \
  --backend-version 26.3 \
  --auth-method NONE &

PROXY_PID=$!

echo "[ViaProxy] Waiting for proxy..."

i=0
while [ "$i" -lt 30 ]; do
  if ! kill -0 "$PROXY_PID" 2>/dev/null; then
    echo "[ViaProxy] Process exited unexpectedly!"
    exit 1
  fi

  if grep -q "Binding proxy server to" /app/viaproxy.log 2>/dev/null; then
    break
  fi

  sleep 1
  i=$((i + 1))
done

if ! grep -q "Binding proxy server to" /app/viaproxy.log 2>/dev/null; then
  echo "[ViaProxy] Listening confirmation not found."
  exit 1
fi

echo "[ViaProxy] Started successfully!"
echo "[Bot] Starting VZAI..."

node index.js
