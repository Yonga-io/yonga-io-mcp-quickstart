# Claude Desktop

Claude Desktop has two ways to reach a remote MCP server. Pick one.

## Option A: custom connector (recommended)

No token to copy. You sign in to Yonga once and Claude keeps the connection alive.

1. Open **Settings → Connectors → Add custom connector**.
2. Name: `Yonga EV Charging Turkey`. URL: `https://dash.yonga.io/mcp`.
3. Click **Connect**. A Yonga sign-in page opens. Sign in with your dash.yonga.io account and approve.

The same connector works in Claude.ai on the web. The sign-in uses OAuth 2.1 with PKCE. Access tokens last one hour and renew on their own for 30 days of use.

> OAuth connectors are being rolled out gradually. If the sign-in page does not open, use option B.

## Option B: `mcp-remote` bridge with your token

Claude Desktop's config file starts local (stdio) servers only. [`mcp-remote`](https://www.npmjs.com/package/mcp-remote) is a small local bridge that forwards to the remote server and adds your token. It needs Node.js 18 or newer.

1. Open **Settings → Developer → Edit Config**. This opens `claude_desktop_config.json`:
   - macOS: `~/Library/Application Support/Claude/claude_desktop_config.json`
   - Windows: `%APPDATA%\Claude\claude_desktop_config.json`
2. Merge in [claude-desktop.mcp-remote.json](claude-desktop.mcp-remote.json) and replace `PASTE_YOUR_TOKEN_HERE` with your token. Keep the word `Bearer` and the space after it.
3. Quit and restart Claude Desktop.

The token goes in `env` rather than in `args` because Windows breaks arguments that contain spaces.

This file holds your token in plain text. Don't sync it to a public dotfiles repo.
