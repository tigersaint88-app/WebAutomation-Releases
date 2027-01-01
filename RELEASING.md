# Releasing MARS Web Automation

This repository holds distribution metadata only. Build and package the product in the private
source repository, then attach the artifacts here.

## Release checklist

1. Confirm the version is `1.0.0` in the root `package.json` and in `registry/server.json`.
2. Run the tests and build the framework apps in the private repository:

   ```powershell
   npm ci
   npm run build
   npm test
   ```

3. Stage the npm package. It must include the MCP server, the application server and the built
   framework targets:

   - `bin/mars-web-mcp.js`
   - `mcp-server.js`, `server.js`
   - `lib/`
   - `public/` and `apps/*/dist/`
   - `package.json` with `mcpName` set to `io.github.tigersaint88-app/webautomation`
   - `README.md`, `EULA.md`, `LICENSE`, `THIRD-PARTY-NOTICES.md`

4. Publish the npm package:

   ```powershell
   npm publish --access public
   npm view mars-web-automation-mcp@1.0.0 version
   ```

5. Create a release in this repository with tag `v1.0.0` and upload:

   - `mars-web-automation-mcp-1.0.0.tgz`
   - `mars-web-automation-1.0.0.zip`
   - `SHA256SUMS.txt`

6. Copy `registry/server.json.example` to `server.json`, run
   `python scripts/validate-server-json.py server.json`, confirm the npm version is public, then
   publish the registry entry:

   ```powershell
   mcp-publisher login github
   mcp-publisher wait-for-npm server.json
   mcp-publisher publish
   ```

## One-time setup

- Install the publisher CLI from
  <https://github.com/modelcontextprotocol/registry/releases>.
- The registry name is `io.github.tigersaint88-app/webautomation`. Publish while logged in as the
  `tigersaint88-app` GitHub account.
- The npm package must contain `mcpName` with the same value before the registry accepts it.
- Do not add a `server.json` to the repository root until the npm package is live; the example is
  intentionally named `server.json.example`.

## Directory sites

Smithery, Glama and mcp.so each accept their own submissions or crawl npm and GitHub. They need an
account, not a code change.
