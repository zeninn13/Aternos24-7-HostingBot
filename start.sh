
#!/bin/sh
set -eu

echo "[ViaProxy] Generating configuration..."

java -Xms128M -Xmx384M -jar /app/ViaProxy.jar config /app/viaproxy.yml

echo "[ViaProxy] Generated configuration:"
cat /app/viaproxy.yml
