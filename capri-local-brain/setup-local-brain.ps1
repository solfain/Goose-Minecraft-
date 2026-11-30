# Sets up Capri's LOCAL brain on Windows:
#   1. Installs Ollama if missing
#   2. Pulls a starter model (default gemma4:e4b)
# After this, open Capri -> Mainframe -> BRAIN and pick your local model.
param(
  [string]$Model = "gemma4:e4b"
)

$ErrorActionPreference = "Stop"

function Test-OllamaInstalled {
  try { & ollama --version 2>$null; return $LASTEXITCODE -eq 0 } catch { return $false }
}

if (-not (Test-OllamaInstalled)) {
  Write-Host "Ollama not found. Downloading installer..." -ForegroundColor Cyan
  $installer = "$env:TEMP\ollama-installer.exe"
  Invoke-WebRequest -Uri "https://ollama.com/download/OllamaSetup.exe" -OutFile $installer
  Write-Host "Running installer (approve the UAC prompt if asked)..." -ForegroundColor Cyan
  Start-Process -FilePath $installer -Wait
  # Refresh PATH so 'ollama' is callable in this session
  $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" +
              [System.Environment]::GetEnvironmentVariable("Path", "User")
}

Write-Host "Pulling model '$Model' (this can take a few minutes)..." -ForegroundColor Cyan
& ollama pull $Model

Write-Host ""
Write-Host "Done. Open Capri -> Mainframe -> BRAIN and pick: $Model" -ForegroundColor Green
Write-Host "If Ollama isn't auto-detected, add a custom OpenAI-compatible provider:" -ForegroundColor Green
Write-Host "  Base URL: http://localhost:11434/v1   API key: (blank)   Model: $Model" -ForegroundColor Green
