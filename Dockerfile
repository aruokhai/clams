FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates curl xz-utils tar \
    && rm -rf /var/lib/apt/lists/*

# Check https://github.com/clams-tech/releases/releases for the current tag
ARG CLAMS_VERSION=1.0.0-beta.1
ARG TARGET=x86_64-unknown-linux-gnu

RUN curl -fsSL -o /tmp/clams.tar.xz \
      "https://github.com/clams-tech/releases/releases/download/clams-v${CLAMS_VERSION}/clams-${TARGET}.tar.xz" \
 && tar -xf /tmp/clams.tar.xz -C /tmp \
 && mv "/tmp/clams-${TARGET}/clams" /usr/local/bin/clams \
 && chmod +x /usr/local/bin/clams \
 && rm -rf /tmp/clams*

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 8080
CMD ["/usr/local/bin/entrypoint.sh"]