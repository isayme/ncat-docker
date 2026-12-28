FROM alpine:latest

ARG NMAP_NCAT_VERSION

RUN test -n "${NMAP_NCAT_VERSION}" \
    && apk add --no-cache "nmap-ncat=${NMAP_NCAT_VERSION}" \
    && ncat --version

LABEL org.opencontainers.image.title="ncat" \
      org.opencontainers.image.description="Minimal Alpine image with nmap-ncat" \
      org.opencontainers.image.version="${NMAP_NCAT_VERSION}"

ENTRYPOINT ["ncat"]
