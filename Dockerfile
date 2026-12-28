FROM rust:slim-bookworm

# Installeer Node.js, Git en benodigde C-compilers voor Rust
RUN apt-get update && apt-get install -y curl git build-essential pkg-config libssl-dev && \
    curl -fsSL https://nodesource.com/setup_22.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

# Installeer supergateway en desktop-commander alvast tijdens de build
RUN npm install -g supergateway @wonderwhy-er/desktop-commander

WORKDIR /workspace

# Render geeft zelf een poort mee via $PORT (standaard 10000)
ENV PORT=10000
EXPOSE 10000

CMD ["sh", "-c", "supergateway --stdio 'desktop-commander' --port ${PORT}"]
