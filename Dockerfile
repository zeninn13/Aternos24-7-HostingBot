
FROM node:22-trixie-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    openjdk-21-jre-headless \
    wget \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev

COPY . .

RUN wget -O /app/ViaProxy.jar \
    https://github.com/ViaVersion/ViaProxy/releases/download/v3.5.1/ViaProxy-3.5.1.jar

CMD ["java", "-Xms128M", "-Xmx512M", "-jar", "/app/ViaProxy.jar", "cli", "--help"]
