#!/bin/bash
set -euo pipefail

# Rebuild the patched Open WebUI source image, then rebuild and restart the local image.
cd ~/repos/open-webui
git pull --ff-only
docker build -t open-webui-voice:local .

cd ~/repos/ollama-openwebui
docker compose build
docker compose down
docker compose up -d
