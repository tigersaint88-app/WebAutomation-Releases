# Cursor / VS Code / Cline / Roo / Cherry Studio

Use the npm launcher and point the server at the application under test:

```json
{
  "mcpServers": {
    "mars-web": {
      "command": "npx",
      "args": ["-y", "mars-web-automation-mcp"],
      "env": {
        "FORGE_API_URL": "http://localhost:4173",
        "FORGE_DATA_ROOT": "C:/MARS/web-data"
      }
    }
  }
}
```

| Host | Where the configuration goes |
| --- | --- |
| Cursor | `%USERPROFILE%\.cursor\mcp.json` or Settings → MCP |
| VS Code | `.vscode/mcp.json` (Copilot Chat 1.85+) |
| Cline / Roo | MCP Settings → edit JSON |
| Cherry Studio | Settings → MCP Servers → Add → stdio |

The server starts in `SCAN_ONLY` scope. Call `begin_session` with `AUTHOR_ONLY` to create cases and
with `EXECUTE` only when the host is allowed to submit forms.
