# Run Capri's brain locally (so she never runs out of responses)

## Why she "runs out of responses"

When Capri has **no local brain configured**, she falls back to the free
cloud **phone brain** (`capriai.app`). That free brain has a **daily response
pool** — once it's used up for the day, she stops answering until it resets.

The fix is to give her a **local brain**: an LLM that runs on *your* machine.
No cloud, no key, no daily pool → unlimited replies. Your PC does the thinking
and the phone (the APK) just talks to your PC.

## What you need

- **A PC** (Windows, macOS, or Linux) that stays on while you use her.
- **Ollama** (a tiny local-LLM runner) + one model, e.g. `gemma4:e4b`
  (≈3 GB, good balance of speed and smarts). Any Ollama model works, or any
  OpenAI-compatible local server (LM Studio, Ollama's `/v1`, your own server).

> The local brain needs no API key. If you'd rather use your own cloud key
> instead (OpenAI / Claude / DeepSeek / NVIDIA / Gemini / OpenRouter), you can
> — but that still has provider limits. Local = no limits.

## One-command setup (recommended)

Run the script for your OS from this folder. It installs Ollama if missing and
pulls a starter model.

**macOS / Linux:**
```bash
bash setup-local-brain.sh            # pulls gemma4:e4b by default
# or pick another model, e.g.:
bash setup-local-brain.sh qwen2.5:7b
```

**Windows (PowerShell):**
```powershell
.\setup-local-brain.ps1             # pulls gemma4:e4b by default
.\setup-local-brain.ps1 qwen2.5:7b  # optional: a different model
```

Then open **Capri → Mainframe → BRAIN**. Your local model shows up
automatically (it reads Ollama at `http://localhost:11434`). Pick it. That's it —
her brain now runs on your PC.

If Capri doesn't auto-detect Ollama, add it manually as a **custom
OpenAI-compatible provider** with:
- Base URL: `http://localhost:11434/v1`
- API key: *(leave blank)*
- Model: `gemma4:e4b` (or whatever you pulled)

## Using her on the phone (the APK) without hitting the limit

The Android app bundles the **Remote** chat. On its own it uses the free phone
brain (the daily pool). To keep her unlimited on your phone:

1. Set up the local brain on your **PC** (above).
2. In the Android app, **pair with your PC** (scan the QR in Capri's Remote
   page, then choose Capri when Android asks which app opens the link).
3. The phone now routes her thinking through your PC's local brain — no cloud
   pool, so she never runs dry, even while you're away from the desktop.

Alternatively, point **Remote's brain settings** at any OpenAI-compatible
local server on your network (e.g. Ollama or LM Studio exposed on your LAN) by
its LAN URL — same idea, just without pairing to the desktop app.

## Picking a model

- `gemma4:e4b` — recommended starter: fast, smart enough, ~3 GB.
- `qwen2.5:7b` / `llama3.1:8b` — sharper, needs more RAM/VRAM.
- Anything with a chat/instruct variant works; Capri just needs an
  OpenAI-compatible endpoint.

## Verify it's local

In **Mainframe → BRAIN** the chosen brain should show **no API key** and say
it's on your machine. Once selected, her replies come from your PC and the
daily-pool limit no longer applies.
