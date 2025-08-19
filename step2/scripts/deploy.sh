#!/usr/bin/env bash
set -euo pipefail

# This script deploys the latest images on the remote server via SSH.
# Required env vars:
#   SSH_PRIVATE_KEY, SSH_USER, SSH_HOST, SSH_PORT (optional, default 22)
#   REMOTE_APP_DIR (path on the server where docker-compose.yml resides)
#   DOCKER_COMPOSE_CMD (optional, default 'docker compose')

SSH_PORT="${SSH_PORT:-22}"
DOCKER_COMPOSE_CMD="${DOCKER_COMPOSE_CMD:-docker compose}"

echo "Setting up SSH..."
mkdir -p ~/.ssh
echo "$SSH_PRIVATE_KEY" > ~/.ssh/id_rsa
chmod 600 ~/.ssh/id_rsa
ssh-keyscan -p "$SSH_PORT" -H "$SSH_HOST" >> ~/.ssh/known_hosts

echo "Deploying on $SSH_HOST ..."
ssh -p "$SSH_PORT" "${SSH_USER}@${SSH_HOST}" bash -c "'
  set -e
  cd ${REMOTE_APP_DIR}
  ${DOCKER_COMPOSE_CMD} pull
  ${DOCKER_COMPOSE_CMD} up -d --remove-orphans
  ${DOCKER_COMPOSE_CMD} ps
'"
echo "Deployment completed."
