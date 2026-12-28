FROM node:22-bookworm-slim AS node_base

FROM rust:slim-bookworm

# Kopieer Node.js en npm direct vanuit het officiële Node-image
COPY --from=node_base /usr/local/bin /usr/local/bin
COPY --from=node_base /usr/local/lib/node_modules /usr/local/lib/node_modules

# Installeer Git en benodigde C-compilers voor Rust
RUN apt-get update && apt-get install -y curl git build-essential pkg-config libssl-dev && \
    rm -rf /var/lib/apt/lists/*

# Installeer supergateway en desktop-commander alvast tijdens de build
RUN npm install -g supergateway @wonderwhy-er/desktop-commander

WORKDIR /workspace

# Render geeft zelf een poort mee via $PORT (standaard 10000)
ENV PORT=10000
EXPOSE 10000

# Start supergateway in Streamable HTTP-modus op het root-pad (/)
CMD ["sh", "-c", "supergateway --stdio 'desktop-commander' --outputTransport streamableHttp --streamableHttpPath / --port ${PORT}"]
