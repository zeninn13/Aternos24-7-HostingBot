
#!/bin/sh
set -eu

echo "[ViaProxy] Preparing configuration..."

if [ ! -f /app/viaproxy.yml ]; then
  java -Xms128M -Xmx384M \
    -jar /app/ViaProxy.jar config /app/viaproxy.yml
fi

sed -i \
  -e 's|address: 127.0.0.1:25565|address: cuis.aternos.host:20526|' \
  -e 's|version: Auto Detect (1.7+ servers)|version: 26.3|' \
  /app/viaproxy.yml

echo "[ViaProxy] Backend configuration:"
grep -A 8 '^backend:' /app/viaproxy.yml

echo "[ViaProxy] Starting proxy..."

java -Xms128M -Xmx384M \
  -jar /app/ViaProxy.jar cli \
  --bind-address "127.0.0.1:25568" \
  --auth-method NONE \
  > /app/viaproxy.log 2>&1 &

PROXY_PID=$!

sleep 15

if ! kill -0 "$PROXY_PID" 2>/dev/null; then
  cat /app/viaproxy.log
  exit 1
fi

tail -n 0 -f /app/viaproxy.log &

echo "[Bot] Starting VZAI..."
node index.js
