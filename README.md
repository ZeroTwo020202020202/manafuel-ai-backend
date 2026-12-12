# ManaFuel AI backend – cloud-only directory

This directory is deployable alone (Dockerfile, server/index.cjs, render.yaml). It contains **no API keys, pairing tokens, nutrition diaries, or photos**.

- Push only this directory's contents to your PRIVATE GitHub repository, keeping Dockerfile and server/ at its root. If your repo contains the complete ManaFuel project instead, set the Render service root directory to `cloud-backend`.
- Create a Render web service using Docker, or a Render Blueprint using `render.yaml`. Select Free if the dashboard offers it. Free services **sleep after 15 minutes of inactivity** and have resource limits, so the first AI request after inactivity may be slow or time out. A paid/always-on host is optional, not required.
- Configure three Render Environment variables: `GEMINI_API_KEY` (Google AI Studio key), `GEMINI_MODEL=gemini-3.1-flash-lite`, and `MANAFUEL_TOKEN` (generate a separate random 48+ character token; never the API key). These values must never enter GitHub.
- After deployment, copy the provider-generated `https://...onrender.com` URL into ManaFuel → Goals → AI server connection, along with `MANAFUEL_TOKEN`. Tap Save secure pairing and Test saved connection.
- Test a non-sensitive food photo. Review all nutrition values manually.
- This server is personal-use only: single shared token, small in-memory request quota, no per-user accounts or production-strength abuse defenses. Do not publish token or expose server to an untrusted group. Render and Gemini terms, quotas and prices can change.
- Never set `EXPO_PUBLIC_AI_TOKEN` or build an APK with secrets. The device stores pairing privately using SecureStore.
- The `/health` endpoint is a simple health check; `/pair` requires the bearer token.
