FROM alpine:latest

ARG NMAP_NCAT_VERSION

RUN if [ -n "${NMAP_NCAT_VERSION}" ]; then \
      apk add --no-cache "nmap-ncat=${NMAP_NCAT_VERSION}"; \
    else \
      apk add --no-cache nmap-ncat; \
    fi \
    && ncat --version

ENTRYPOINT ["ncat"]
