# Open WebUI + Ollama Deployment Workspace

One-command local LLM chat setup. Starts **Open WebUI** (ChatGPT-like interface) backed by **Ollama** (local model runtime).

## Quick Start (Windows)

```powershell
.\setup.ps1
```

## Quick Start (Linux / macOS)

```bash
chmod +x setup.sh && ./setup.sh
```

After the script finishes, open **http://localhost:3000**, create your admin account, and start chatting.

## What You Get

| Service     | URL                       | Purpose                          |
|-------------|---------------------------|----------------------------------|
| Open WebUI  | http://localhost:3000     | Chat interface (web UI)          |
| Ollama API  | http://localhost:11434    | Local model server               |

## Pulling Models

**Via the Web UI:** Settings > Models > Pull a Model

**Or via CLI:**
```bash
# Windows / Linux / Mac
docker exec -it ollama ollama pull llama3.2
docker exec -it ollama ollama pull mistral
```

Recommended starter models (sorted by size):
- `llama3.2` (3B) — lightweight, fast
- `mistral` (7B) — strong general purpose
- `gemma3` (12B) — Google's open model
- `llama3.1` (8B) — Meta's flagship
- `llama3.3` (70B) — heavy, best quality (needs strong GPU)

## Connecting Cloud Providers

Open WebUI supports parallel backends. In **Settings > Admin Settings > Connections**, add:

- **OpenAI:** paste your API key
- **Anthropic:** paste your API key
- **Google Gemini:** paste your API key
- **Any OpenAI-compatible API:** set the endpoint URL + key

## Managing

```bash
# Stop everything
docker compose down

# View logs
docker compose logs -f open-webui

# Restart after config changes
docker compose restart open-webui
```

## File Structure

```
open-webui-setup/
├── docker-compose.yml   # Service definitions (Ollama + Open WebUI)
├── setup.ps1            # Windows one-shot setup
├── setup.sh             # Linux/Mac one-shot setup
└── README.md            # This file
```
