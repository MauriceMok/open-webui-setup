#!/usr/bin/env bash
set -euo pipefail

echo "========================================"
echo "  Open WebUI + Ollama Setup"
echo "========================================"
echo ""

# 1. Check Docker
echo "[1/5] Checking Docker ..."
if ! command -v docker &>/dev/null; then
    echo "ERROR: Docker is not installed."
    echo "Install: https://docs.docker.com/engine/install/"
    exit 1
fi
docker --version
echo "       OK"

# 2. Ask GPU vs CPU
echo ""
echo "[2/5] Hardware acceleration"
read -rp "       Use NVIDIA GPU? (y/n, default: n): " gpu_choice
PROFILE="cpu"
if [[ "$gpu_choice" == "y" || "$gpu_choice" == "Y" ]]; then
    if command -v nvidia-smi &>/dev/null; then
        PROFILE="gpu"
        echo "       NVIDIA GPU detected. Using GPU profile."
    else
        echo "       WARNING: nvidia-smi not found. Falling back to CPU."
    fi
else
    echo "       Using CPU profile."
fi

# 3. Pull images
echo ""
echo "[3/5] Pulling Docker images ..."
docker pull ollama/ollama:latest
docker pull ghcr.io/open-webui/open-webui:main

# 4. Start services
echo ""
echo "[4/5] Starting services ..."
docker compose --profile "$PROFILE" up -d

# 5. Wait & verify
echo ""
echo "[5/5] Waiting for services to be ready ..."
sleep 8

echo "========================================"
echo "  Setup Complete!"
echo "========================================"
echo ""
echo "  Open WebUI   : http://localhost:3000"
echo "  Ollama API   : http://localhost:11434"
echo ""
echo "  Next steps:"
echo "  1. Open http://localhost:3000 and create your admin account."
echo "  2. Go to Settings > Connections to verify Ollama is connected."
echo "  3. Pull models from Settings > Models."
echo ""
echo "  Pull a model via CLI:"
echo "    docker exec -it ollama ollama pull llama3.2"
echo ""
echo "  To stop:"
echo "    docker compose --profile $PROFILE down"
echo ""
