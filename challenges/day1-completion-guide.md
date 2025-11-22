# Day 1 Completion Guide

Use this checklist to get the starter voice agent fully running and document evidence for the Day 1 deliverables.

## 1. Prepare the Environment

1. **Install required tooling**
   - Python 3.9+ and [uv](https://docs.astral.sh/uv/) for backend dependency management.
   - Node.js 18+ and pnpm for the frontend.
   - LiveKit CLI and a LiveKit server instance (cloud or local `livekit-server --dev`).
   - Recording utility (QuickTime, OBS, Loom, etc.) for the demo video.
2. **Clone and enter the repo**
   ```bash
   git clone <your-fork-or-clone-url>
   cd ten-days-of-voice-agents-2025-main
   ```
3. **Populate backend secrets**
   ```bash
   cd backend
   uv sync
   copy .env.example .env.local  # Use cp on macOS/Linux
   ```
   Fill in `LIVEKIT_URL`, `LIVEKIT_API_KEY`, `LIVEKIT_API_SECRET`, `MURF_API_KEY` (Falcon), `GOOGLE_API_KEY`, and `DEEPGRAM_API_KEY`.
4. **Download agent assets**
   ```bash
   uv run python src/agent.py download-files
   ```
5. **Configure the frontend**
   ```bash
   cd ../frontend
   pnpm install
   copy .env.example .env.local
   ```
   Reuse the LiveKit credentials so the UI can authenticate.

## 2. Run Backend, Frontend, and LiveKit

You can use the convenience script from the repo root:

```bash
chmod +x start_app.sh
./start_app.sh
```

This starts:
- `livekit-server --dev`
- `uv run python src/agent.py dev`
- `pnpm dev`

Alternatively, open three terminals and start each service manually following `README.md`.

## 3. Connect and Chat

1. Browse to `http://localhost:3000`.
2. Enter your name and join the session; the frontend connects to the LiveKit room the agent is listening on.
3. Say a greeting (“Hey Falcon, what can you do?”) and make sure you hear Murf Falcon’s TTS reply through the LiveKit stream.
4. Keep the conversation active for at least 30–60 seconds so the recording captures an audible dialogue.

> **Tip:** If the agent is silent, re-check Murf Falcon and Deepgram keys, confirm the backend logs show “connected to room”, and verify the frontend console for WebRTC permission errors.

## 4. Record the Interaction Video

- Start your screen recorder **before** joining the room so microphone permissions are already granted.
- Capture both the UI and the audio output. A simple format is a two-minute screen capture with your voice and the agent’s replies audible.
- Save/export the final clip (MP4 or WebM) and upload it to your preferred hosting (LinkedIn supports direct video uploads).

## 5. Publish on LinkedIn

Use or adapt this template to satisfy the Day 1 requirements:

> 🚀 Day 1 of the **Murf AI Voice Agent Challenge** complete!<br>
> I bootstrapped the LiveKit + Murf Falcon starter repo, wired up Falcon for ultra-fast TTS, and had my first full convo with the agent in the browser.<br>
> Huge thanks to the Murf team for shipping the fastest TTS API I’ve ever tried. Excited for the rest of the challenge!<br>
> Building voice agents with **Murf Falcon** has been a blast so far.
>
> #MurfAIVoiceAgentsChallenge #10DaysofAIVoiceAgents @Murf AI

Remember to:
- Tag the official Murf AI handle (`@Murf AI`).
- Mention Murf Falcon explicitly as the TTS engine you used.
- Link to or embed your recording.

## 6. Evidence Checklist

- [ ] Screenshot/backend logs showing agent connected to LiveKit.
- [ ] Screenshot/frontend page showing active session.
- [ ] Recorded video file ready for upload.
- [ ] LinkedIn post URL saved for future reference.

Fill in the evidence once you complete each step to keep Day 1 organized.
