#!/usr/bin/env bash
# Sets up Capri's LOCAL brain:
#   1. Installs Ollama if missing (macOS / Linux)
#   2. Pulls a starter model (default gemma4:e4b)
# After this, open Capri -> Mainframe -> BRAIN and pick your local model.
set -euo pipefail

MODEL="${1:-gemma4:e4b}"

if ! command -v ollama >/dev/null 2>&1; then
  echo "Ollama not found — installing..."
  curl -fsSL https://ollama.com/install.sh | sh
  # make sure the new binary is on PATH for the rest of this session
  export PATH="$PATH:/usr/local/bin:$HOME/.ollama/bin"
fi

echo "Pulling model '$MODEL' (this can take a few minutes)..."
ollama pull "$MODEL"

echo ""
echo "Done. Now open Capri -> Mainframe -> BRAIN and pick: $MODEL"
echo "If Ollama isn't auto-detected, add a custom OpenAI-compatible provider:"
echo "  Base URL: http://localhost:11434/v1   API key: (blank)   Model: $MODEL"
