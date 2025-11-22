# Local Development Runbook

This guide walks through everything needed to run the Murf Falcon voice agent starter end-to-end on your machine.

## 1. Prerequisites

| Component | Version | Notes |
| --- | --- | --- |
| Python | 3.9+ | Install via pyenv, winget, or the Microsoft Store |
| [uv](https://docs.astral.sh/uv/guide/install) | latest | Used for backend dependency and virtualenv management |
| Node.js | 18+ | Match the version used by LiveKit starter apps |
| [pnpm](https://pnpm.io/installation) | 8+ | Frontend package manager |
| [LiveKit CLI/server](https://docs.livekit.io/home/cli/cli-setup) | latest | Needed only if you are not using LiveKit Cloud |
| Screen recorder | any | OBS, Loom, QuickTime, Xbox Game Bar, etc. |

## 2. Clone and bootstrap

```powershell
# Windows PowerShell
cd d:\path\to\projects
git clone <your-fork-or-clone-url> ten-days-of-voice-agents-2025
cd ten-days-of-voice-agents-2025
```

### Backend

```powershell
cd backend
uv sync
copy .env.example .env.local  # or use cp on macOS/Linux
uv run python src/agent.py download-files
cd ..
```

Add the following secrets to `backend/.env.local` (values come from LiveKit, Murf Falcon, Google, and Deepgram):

```
LIVEKIT_URL=ws://127.0.0.1:7880  # or your LiveKit Cloud URL
LIVEKIT_API_KEY=...
LIVEKIT_API_SECRET=...
MURF_API_KEY=...
GOOGLE_API_KEY=...
DEEPGRAM_API_KEY=...
```

### Frontend

```powershell
cd frontend
pnpm install
copy .env.example .env.local
cd ..
```

Populate `frontend/.env.local`:

```
LIVEKIT_URL=wss://<project>.livekit.cloud  # or ws://127.0.0.1:7880 for local dev
LIVEKIT_API_KEY=...
LIVEKIT_API_SECRET=...
```

## 3. Starting the stack

### Windows (PowerShell)

Use the orchestration script introduced in this repo:

```powershell
# Launches livekit-server --dev, backend agent, and frontend dev server
# Add -SkipLiveKit if you are using LiveKit Cloud
./start_app.ps1
```

The script will:

1. Ensure `.env.local` files exist (copies from the provided examples if missing).
2. Install backend/frontend dependencies if they have not been installed yet (`uv sync`, `pnpm install`).
3. Open three PowerShell windows—one each for LiveKit, the backend agent, and the Next.js frontend.

### macOS/Linux

```bash
chmod +x start_app.sh
./start_app.sh
```

Or run the services manually in separate terminals:

```bash
livekit-server --dev
cd backend && uv run python src/agent.py dev
cd frontend && pnpm dev
```

## 4. Verifying the agent

1. Browse to http://localhost:3000.
2. Enter a display name and join the room. The frontend will request mic access.
3. Within a few seconds you should see the backend log "room connected" and hear Murf Falcon reply to your greeting.
4. Use the UI’s chat transcript to confirm Deepgram transcriptions appear while you speak.

If the agent does not speak back:

- Check that Murf/Google/Deepgram keys are present in `backend/.env.local`.
- Confirm LiveKit credentials are identical between frontend and backend.
- Make sure the backend terminal shows `livekit_url` and not a 401; regenerate API key if needed.
- Verify that your browser is using the correct input/output devices (gear icon in the UI).

## 5. Recording + LinkedIn proof (Day 1 requirement)

- Start the recorder before joining the room so the mic permission prompt is captured.
- Record at least 1 minute of interaction. Speak a greeting, ask a simple question, and wait for the Murf Falcon answer.
- Save/upload the clip and include it in a LinkedIn post that:
  - Mentions **Murf Falcon** as the TTS engine.
  - Tags the official Murf AI account.
  - Uses `#MurfAIVoiceAgentsChallenge` and `#10DaysofAIVoiceAgents`.

## 6. Shutdown

- Close the PowerShell windows spawned by `start_app.ps1` (or press `Ctrl+C` in each terminal when running manually).
- If you created temporary API keys for demos, revoke them in LiveKit, Murf, Google, and Deepgram dashboards.
