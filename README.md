# MARS Web Automation

MARS Web Automation is a stdio MCP server for Playwright-based web test automation. It attaches to
a controllable Chromium window, scans the rendered DOM into the same object library the Java
product uses, and exposes scanning, authoring and execution as MCP tools.

This is the **distribution and release** repository. It holds release notes, client configuration
and downloadable binaries. The product source code stays in a private repository.

## Availability

The first public release is being prepared. Packaging and signing run in the private source
repository; release bundles and the npm package will be attached to the
[Releases](https://github.com/tigersaint88-app/WebAutomation-Releases/releases) page. Watch this
repository for the `v1.0.0` tag.

## Requirements

- Windows 10 or 11 (x64)
- Node.js 18 or newer
- Microsoft Edge or Google Chrome
- The web application under test, reachable over HTTP. The default target is
  `http://localhost:4173`, overridable with `FORGE_API_URL`.

## Install

Release artifacts are attached to the Releases page.

### npm

```powershell
npx -y mars-web-automation-mcp
```

### Client configuration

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

See [docs/generic.md](docs/generic.md) for Cursor, VS Code, Cline, Roo and Cherry Studio,
[docs/claude.md](docs/claude.md) for Claude Code, and [docs/codex.md](docs/codex.md) for OpenAI
Codex CLI.

## Quick start

1. Start the web application under test.
2. Add the server to your host.
3. Call `begin_session` with `SCAN_ONLY`. It is the default scope; a host that never calls it
   cannot click or submit anything.
4. Call `launch_application`, then `scan_objects`, to open the browser and record the object
   library.
5. To author cases, call `begin_session` again with `AUTHOR_ONLY`. To run them, use `EXECUTE` and
   pass the intent and confirmation token returned by `run_test_case`'s preview.

## Session scopes

| Scope | Allows |
| --- | --- |
| `SCAN_ONLY` | Reads, launch, scan, flash and simulated runs |
| `AUTHOR_ONLY` | `SCAN_ONLY` plus creating and editing fragments, cases and exports |
| `EXECUTE` | `AUTHOR_ONLY` plus real runs and application writes |

The default is `SCAN_ONLY`. Execution additionally requires an intent string and a confirmation
token from a preview, so clicking and deleting sit behind the same protection.

## Tools

| Area | Tools |
| --- | --- |
| Session | `begin_session`, `get_status` |
| Applications and objects | `launch_application`, `register_application`, `scan_objects`, `flash_object`, `list_objects`, `get_object`, `describe_locator`, `list_versions` |
| Fragments | `list_fragments`, `create_fragment`, `update_fragment`, `delete_fragment` |
| Test cases | `list_test_cases`, `create_test_case`, `update_test_case`, `delete_test_case`, `merge_test_case`, `export_test_cases`, `import_test_cases` |
| Runs | `run_test_case`, `list_runs`, `get_run`, `compare_runs`, `analyze_runs`, `set_baseline` |
| Application data | `list_portfolios`, `get_portfolio`, `create_portfolio`, `update_portfolio`, `delete_portfolio`, `update_position` |

## Environment variables

| Variable | Meaning |
| --- | --- |
| `FORGE_API_URL` | Base URL of the web application and its API. Defaults to `http://localhost:4173`. |
| `FORGE_DATA_ROOT` | Where objects, fragments, cases and runs are stored. Defaults to the install directory. |
| `MARS_BROWSER_EXE` | Explicit path to Edge or Chrome. |
| `MARS_APP_HEADLESS` | Set to `true` to run the managed browser headless. |
| `MARS_OS_INPUT` | Set to `1` to use OS-level input instead of DOM events. |

## Support

- Bugs and feature requests: [Issues](https://github.com/tigersaint88-app/WebAutomation-Releases/issues)
- Security reports: see [SECURITY.md](SECURITY.md)

## License

Proprietary. Use is governed by the [End User License Agreement](EULA.md). The agreement is a
draft and must be reviewed by counsel before commercial distribution.
