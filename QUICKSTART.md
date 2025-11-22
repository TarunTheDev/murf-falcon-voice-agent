# Quick Start - Voice Agent Demo

Your environment is now configured with API keys and dependencies installed. Follow these steps to run the full stack:

## 1. Start the LiveKit Server

Open a new PowerShell terminal and run:

```powershell
livekit-server --dev
```

This starts a local LiveKit server on `ws://127.0.0.1:7880`. Keep this terminal open.

> **Note:** If you don't have `livekit-server` installed, follow the [installation guide](https://docs.livekit.io/home/self-hosting/local/). On Windows, download the binary from the releases page.

## 2. Start the Backend Agent

Open another PowerShell terminal and run:

```powershell
cd d:\Users\Tarun\Documents\ten-days-of-voice-agents-2025-main\backend
uv run python src/agent.py dev
```

You should see logs indicating the agent is waiting for room connections. Keep this terminal open.

## 3. Start the Frontend

Open a third PowerShell terminal and run:

```powershell
cd d:\Users\Tarun\Documents\ten-days-of-voice-agents-2025-main\frontend
pnpm dev
```

The Next.js dev server will start on `http://localhost:3000`.

## 4. Test the Voice Agent

1. Open your browser to `http://localhost:3000`
2. Enter your name and click "Start call"
3. Allow microphone access when prompted
4. Say "Hello" or "What can you do?"
5. You should hear Murf Falcon's voice responding through the browser

## Troubleshooting

- **Backend fails to start:** Ensure all API keys in `backend/.env.local` are valid
- **Frontend can't connect:** Verify LiveKit server is running on port 7880
- **No audio response:** Check browser console for WebRTC errors; ensure microphone permissions are granted
- **Agent doesn't respond:** Check backend logs for errors from Murf, Google, or Deepgram APIs

## Alternative: Use the Orchestration Script

Instead of manually starting each service, you can use:

```powershell
cd d:\Users\Tarun\Documents\ten-days-of-voice-agents-2025-main
.\start_app.ps1
```

This will launch all three services in separate windows automatically.

## Day 1 Challenge Completion

Once you have a working conversation:

1. **Record a video** of your browser interaction (30-60 seconds minimum)
2. **Post on LinkedIn** with:
   - Mention that you're using **Murf Falcon** TTS
   - Tag **@Murf AI**
   - Include hashtags: **#MurfAIVoiceAgentsChallenge** and **#10DaysofAIVoiceAgents**
   - Describe what you built and learned

That's it—Day 1 complete! 🎉
