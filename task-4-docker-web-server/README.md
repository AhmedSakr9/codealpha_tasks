# CodeAlpha_DockerWebServer

CodeAlpha DevOps Internship - **Task 4: Web Server using Docker**

An Nginx web server packaged as a Docker image, with a custom config,
a `/health` endpoint, and a container health check.

## Project structure
```
.
├── Dockerfile
├── docker-compose.yml
├── nginx.conf
└── site/index.html
```

## Prerequisites
- Docker and Docker Compose v2 (tested on Ubuntu 26.04, Docker 29)

## Run with Docker
```bash
docker build -t codealpha-webserver:1.0 .
docker run -d --name codealpha-web -p 8081:80 codealpha-webserver:1.0
```

## Run with Docker Compose
```bash
docker compose up -d --build
```

- Web page: http://localhost:8081
- Health check: http://localhost:8081/health

## Container lifecycle and monitoring
```bash
docker ps                                   # status and health
docker inspect --format='{{.State.Health.Status}}' codealpha-web
docker logs -f codealpha-web                # live logs
docker exec -it codealpha-web sh            # shell inside container
docker stats --no-stream codealpha-web      # CPU / memory
docker stop codealpha-web
docker start codealpha-web
docker rm -f codealpha-web
```

## Troubleshooting
| Problem | Fix |
|---|---|
| `address already in use` | The host port is taken (8080 is used by Jenkins here), so map to another port, e.g. `-p 8081:80` |
| Container `unhealthy` | `docker logs codealpha-web`, then `docker exec codealpha-web nginx -t` |
| Page not updating | Rebuild with `docker compose up -d --build` |

## Best practices used
- Small pinned base image (`nginx:1.27-alpine`)
- Config and content baked into the image at build time
- `HEALTHCHECK` for self-monitoring
- `.dockerignore` to keep the build context clean
- `restart: unless-stopped` for resilience
