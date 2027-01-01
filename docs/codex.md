# OpenAI Codex CLI

Add the server to `~/.codex/config.toml`:

```toml
[mcp_servers.mars-web]
command = "npx"
args = ["-y", "mars-web-automation-mcp"]

[mcp_servers.mars-web.env]
FORGE_API_URL = "http://localhost:4173"
FORGE_DATA_ROOT = "C:\\MARS\\web-data"
```

Restart Codex, then ask it to list the MARS tools. It should see `begin_session`,
`scan_objects` and the rest of the web tool surface.

ChatGPT's hosted Connectors cannot start a local browser or reach `localhost`, so this server is
not available there. Use Codex CLI instead.
