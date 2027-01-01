# Claude

## Claude Code

```powershell
claude mcp add mars-web -- npx -y mars-web-automation-mcp
```

With a non-default application URL:

```powershell
claude mcp add mars-web -e FORGE_API_URL=http://localhost:4173 -e FORGE_DATA_ROOT=C:\MARS\web-data -- npx -y mars-web-automation-mcp
```

Verify:

```powershell
claude mcp list
```

## Claude Desktop

The web server is a Node package and can be added as a command-line extension. Use the same
command and arguments as Claude Code.

## Notes

- The server must be able to reach the web application. Set `FORGE_API_URL` when it is not on
  `http://localhost:4173`.
- A host that never calls `begin_session` stays in `SCAN_ONLY` and cannot submit a form.
- The hosted web version of Claude cannot start local processes, so it will not see these tools.
