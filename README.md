# Knovator DevOps Task – Full Submission

This repository contains solutions for all three steps of the DevOps task.

## Step 1 – Dockerize Node.js & React.js + Nginx Reverse Proxy
- Multi-stage Dockerfiles for **backend** (Node.js) and **frontend** (React built via Vite).
- `nginx-proxy` routes:
  - `/` -> frontend
  - `/api/*` -> backend

### Run locally (Ubuntu 20.04)
```bash
# from repo root
docker compose build
docker compose up -d
# open http://localhost and test http://localhost/api/health
```

## Step 2 – GitLab CI/CD with Self-hosted Runner (VM)
- `.gitlab-ci.yml` builds images, pushes to GitLab Container Registry, and **manually** triggers deploy.
- `step2/scripts/deploy.sh` performs remote `docker compose pull && up -d` over SSH.

**Required CI/CD Variables:**
- `CI_REGISTRY`, `CI_REGISTRY_USER`, `CI_REGISTRY_PASSWORD` (usually pre-defined in GitLab)
- `SSH_PRIVATE_KEY` (begin with `-----BEGIN OPENSSH PRIVATE KEY-----`)
- `SSH_USER`, `SSH_HOST`, `SSH_PORT` (optional, default 22)
- `REMOTE_APP_DIR` (path on server where `docker-compose.yml` exists)
- `DOCKER_COMPOSE_CMD` (optional; `docker compose` or `docker-compose`)

**Runner Tags:** Ensure your self-hosted runner includes tags `self-hosted` and `vm-runner` or update the `.gitlab-ci.yml` accordingly.

## Step 3 – Laravel Distributed Architecture Plan
- See `step3/architecture.md` and the diagram at `diagrams/laravel-architecture.png`.
- Design emphasizes **security**, **scalability**, and **cost effectiveness** with Docker Compose initially, upgradable to Kubernetes later.

## Notes
- Source code can be shared via GitHub/Drive.
- Record a short screen video showing:
  1. `docker compose up -d` bringing up services.
  2. Browser test of `/` and `/api/health` via Nginx on port 80.
  3. GitLab pipeline (build → push → deploy) run (manual deploy).
  4. Quick walkthrough of the architecture diagram.

## Cleanup
```bash
docker compose down -v
```
