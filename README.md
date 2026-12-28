# ncat-docker

[![Docker Image Version](https://img.shields.io/docker/v/isayme/ncat?link=https://hub.docker.com/r/isayme/ncat)](https://hub.docker.com/r/isayme/ncat)
[![Docker Image Size](https://img.shields.io/docker/image-size/isayme/ncat/latest?link=https://hub.docker.com/r/isayme/ncat)](https://hub.docker.com/r/isayme/ncat)

A minimal Alpine Linux Docker image with [Nmap's `ncat`](https://nmap.org/ncat/), a modern reimplementation of Netcat.

The image is rebuilt weekly and tagged with the installed `nmap-ncat` package version (for example, `isayme/ncat:7.95-r0`), along with the `latest` tag.

## Usage

### Docker CLI

Run `ncat` directly by passing its arguments to the container:

```bash
# Show ncat version
docker run --rm isayme/ncat:latest --version

# Connect to a remote host and port
docker run --rm isayme/ncat:latest example.com 80

# Start a simple listener on port 1234
docker run --rm -p 1234:1234 isayme/ncat:latest -l -k 1234
```

Since the image entrypoint is `ncat`, all arguments passed after the image name are forwarded to `ncat`.

To use a specific version, replace `latest` with a tag from [Docker Hub](https://hub.docker.com/r/isayme/ncat/tags):

```bash
docker run --rm isayme/ncat:<version> --version
```

### Docker Compose

```yaml
services:
  ncat:
    image: isayme/ncat:latest
    container_name: ncat
    restart: unless-stopped
    ports:
      - "1234:1234"
    command: ["-l", "-k", "1234"]
```

Then start it with:

```bash
docker compose up -d
```

## License

[MIT](./LICENSE)
