
#!/bin/sh
set -eu

echo "[ViaProxy] Generating configuration..."

java -jar /app/ViaProxy.jar config /app/viaproxy.yml

echo "[ViaProxy] Generated configuration:"
cat /app/viaproxy.yml
