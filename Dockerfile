ARG TARGETARCH
ARG FIGCRAFT_VERSION=0.16.0

FROM debian:trixie AS figcraft-amd64

ARG FIGCRAFT_VERSION
ADD https://github.com/storytold/figcraft/releases/download/v${FIGCRAFT_VERSION}/figcraft-${FIGCRAFT_VERSION}-linux-x86_64.tar.gz /tmp/figcraft.tar.gz

FROM debian:trixie AS figcraft-arm64

ARG FIGCRAFT_VERSION
ADD https://github.com/storytold/figcraft/releases/download/v${FIGCRAFT_VERSION}/figcraft-${FIGCRAFT_VERSION}-linux-aarch64.tar.gz /tmp/figcraft.tar.gz

FROM figcraft-${TARGETARCH} AS converter

RUN mkdir -p /opt/figcraft \
    && tar -xzf /tmp/figcraft.tar.gz -C /opt/figcraft \
    && find /opt/figcraft -type f -name figcraft-cli \
        -exec ln -s {} /usr/local/bin/figcraft-cli \; \
    && test -x /usr/local/bin/figcraft-cli \
    && rm /tmp/figcraft.tar.gz

COPY convert.sh /usr/local/bin/convert-all

WORKDIR /workspace

ENTRYPOINT ["/bin/bash", "/usr/local/bin/convert-all"]
