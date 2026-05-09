Expose the local OpenAI-compatible endpoint and use a VS Code extension that supports custom endpoints.

Quick start

1. Start the local proxy (example port 8082):

```powershell
uv run uvicorn server:app --host 127.0.0.1 --port 8082 --timeout-graceful-shutdown 5
```

2. Configure your VS Code OpenAI-compatible extension (e.g., LocalAI / CodeGPT forks):
- Base URL: `http://127.0.0.1:8082/v1/chat/completions`
- API Key: any non-empty value (the proxy enforces its own auth token). If the extension requires `Authorization: Bearer <token>`, set it to your proxy API token.

Notes

- This proxy implements both Anthropic `/v1/messages` and OpenAI `/v1/chat/completions` compatibility. Streaming is supported.
- If you need Anthropic `/v1/messages` behaviour, use `/v1/messages` directly.
- For production use secure the proxy (`require_api_key` already enforced). See `config/.env.example` for token settings.

Example VS Code settings

Add the following to your workspace `settings.json` (adjust the extension keys to match your chosen OpenAI-compatible extension):

{
	// Generic OpenAI-compatible base URL used by many extensions
	"openai.apiBase": "http://127.0.0.1:8082/v1",

	// Some extensions use a slightly different key name - try these if the above doesn't apply
	"openai.apiHost": "http://127.0.0.1:8082",
	"openai.apiBaseUrl": "http://127.0.0.1:8082/v1",

	// If the extension requires an API key, set any non-empty value; the proxy enforces its own token
	"openai.apiKey": "freecc"
}

Example `settings.json` snippet for a specific extension (replace keys appropriately):

{
	"yourExtension.openaiBaseUrl": "http://127.0.0.1:8082/v1/chat/completions",
	"yourExtension.openaiApiKey": "freecc"
}

If you're unsure which settings an extension expects, check its README (search for `apiBase`, `apiHost`, or `apiKey`).
