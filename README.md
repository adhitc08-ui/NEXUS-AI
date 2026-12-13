# Nexus AI

The application is in the `NEXUS - AI` folder. It uses FastAPI, a free OpenRouter model route, PostgreSQL memory, and live web search.

## Push and deploy

The Vercel project `nexus-ai` is linked to `adhitc08-ui/NEXUS-AI` on `main`. Its Root Directory is now `NEXUS - AI`; Neon Free and the OpenRouter secret are connected to Production. Extract the ZIP into your existing repository, remove the old `backend` folder, then commit and push to `main`. Vercel should build and deploy automatically.

The archive contains no API keys, database credentials, local database, or virtual environment. After deployment, open `/health`; it should report `postgresql` and `chat_configured: true`.

## Run locally on Windows

Run `NEXUS - AI\\run.bat`. Local development defaults to SQLite. If using the local OmniRoute gateway, keep its token in the existing Windows DPAPI file; otherwise put `OPENROUTER_API_KEY` in `NEXUS - AI\\.env`.

Free model availability and public search provider limits can vary. Conversation history is separated by a browser-generated ID; this starter app has no account login and is not intended for sensitive data or multi-user accounts.
