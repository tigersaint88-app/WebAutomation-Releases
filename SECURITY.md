# Security policy

## Reporting a vulnerability

Do not open a public issue for a security problem. Use GitHub's private vulnerability reporting
on the Security tab of this repository:

https://github.com/tigersaint88-app/WebAutomation-Releases/security/advisories/new

Include the affected version, a description of the issue and, if possible, a minimal reproduction.
Please allow time for a fix before publishing details.

## Scope

The MCP server talks to the application API over HTTP and to a local browser over the Chrome
DevTools Protocol. Reports about session-scope enforcement, confirmation tokens, locator handling,
path traversal and the local API surface are in scope. Reports that require an already-compromised
host are out of scope.
