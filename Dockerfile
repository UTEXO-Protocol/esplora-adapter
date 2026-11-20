# syntax=docker/dockerfile:1
#   docker build -t esplora-adapter:local .
FROM rust:1.96 AS builder
WORKDIR /opt/utexo
COPY . .
RUN apt-get update && apt-get install -y build-essential cmake pkgconf
RUN cargo build --locked --release \
    && mkdir bins && cp ./target/release/esplora-adapter ./bins/

FROM debian:stable-slim
RUN apt-get update && apt-get install -y ca-certificates && rm -rf /var/lib/apt/lists/* \
    && useradd --system --no-create-home esplora
WORKDIR /opt/utexo
# Configure with ESPLORA_* env vars (see README.md). Required:
#   ESPLORA_ELECTRUM_ADDRESS, ESPLORA_NETWORK
ENV RUST_LOG=info \
    ESPLORA_LISTEN_ADDRESS=0.0.0.0 \
    ESPLORA_PORT=3002
COPY --from=builder /opt/utexo/bins/ /opt/utexo/
USER esplora
EXPOSE 3002
ENTRYPOINT ["./esplora-adapter"]
