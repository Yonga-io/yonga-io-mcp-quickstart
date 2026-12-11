# Yonga MCP quickstart

Connect Claude Code, Claude Desktop, Cursor or VS Code to Turkey's EV charging data in under five minutes.

[Yonga.io](https://yonga.io) runs a hosted [Model Context Protocol](https://modelcontextprotocol.io) server at `https://dash.yonga.io/mcp`. It covers 16,000+ charging stations, 180+ charging networks, and Turkey's 81 provinces with their districts and neighbourhoods. This repo gives you copy-paste configs, example prompts, and a script that checks your setup.

[![Add to Cursor](https://cursor.com/deeplink/mcp-install-dark.svg)](https://cursor.com/en/install-mcp?name=yonga-ev-charging-turkey&config=eyJ1cmwiOiJodHRwczovL2Rhc2gueW9uZ2EuaW8vbWNwIiwiaGVhZGVycyI6eyJBdXRob3JpemF0aW9uIjoiQmVhcmVyICR7ZW52OllPTkdBX01DUF9UT0tFTn0ifX0%3D)
[![Install in VS Code](https://img.shields.io/badge/VS_Code-Install_Yonga_MCP-0098FF?logo=visualstudiocode&logoColor=white)](https://insiders.vscode.dev/redirect/mcp/install?name=yonga-ev-charging-turkey&inputs=%5B%7B%22type%22%3A%22promptString%22%2C%22id%22%3A%22yonga-token%22%2C%22description%22%3A%22Yonga%20API%20token%20%28dash.yonga.io%20%E2%86%92%20API%20Anahtarlar%C4%B1m%29%22%2C%22password%22%3Atrue%7D%5D&config=%7B%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Fdash.yonga.io%2Fmcp%22%2C%22headers%22%3A%7B%22Authorization%22%3A%22Bearer%20%24%7Binput%3Ayonga-token%7D%22%7D%7D)

## 1. Get access

1. Create a free account at [dash.yonga.io/register](https://dash.yonga.io/register?utm_source=github&utm_medium=oss&utm_campaign=yonga-io-mcp-quickstart) and confirm your email.
2. Sign in at [dash.yonga.io](https://dash.yonga.io). On the home page, under **API Anahtarlarım** (your API keys, [dash.yonga.io/#api-anahtarlari](https://dash.yonga.io/#api-anahtarlari)), create a token and copy it. It is shown once. The same token works for the MCP server and the REST API.
3. Put it in an environment variable:

   ```sh
   export YONGA_MCP_TOKEN="paste-your-token-here"
   ```

More detail, including how to keep the token out of git: [docs/get-access.md](docs/get-access.md).

## 2. Check your setup

```sh
./scripts/verify.sh
```

The script calls the public status endpoint, then does an MCP `initialize` and `tools/list` with your token. Neither call counts against your quota. It ends with a clear PASS or FAIL.

## 3. Connect your client

### Claude Code

Copy [configs/claude-code.mcp.json](configs/claude-code.mcp.json) to `.mcp.json` at the root of your project, or add it from the command line:

```sh
claude mcp add --transport http yonga-ev-charging-turkey https://dash.yonga.io/mcp \
  --header "Authorization: Bearer $YONGA_MCP_TOKEN"
```

The config file reads `${YONGA_MCP_TOKEN}` from your environment, so the token itself is never in the file.

### Cursor

Click **Add to Cursor** above, or copy [configs/cursor.mcp.json](configs/cursor.mcp.json) to `~/.cursor/mcp.json` (all projects) or `.cursor/mcp.json` (one project). Cursor reads `${env:YONGA_MCP_TOKEN}`, so start Cursor from a shell where the variable is set.

### VS Code

Click **Install in VS Code** above, or copy [configs/vscode.mcp.json](configs/vscode.mcp.json) to `.vscode/mcp.json`. VS Code asks for the token once and stores it securely.

### Claude Desktop

See [configs/claude-desktop.md](configs/claude-desktop.md). Use the **custom connector** (sign in with OAuth, no token to copy) or the `mcp-remote` bridge with your token.

## 4. Ask your first question

> Find DC charging stations within 3 km of Taksim, Istanbul.

The assistant calls `find_nearby_stations` and answers with real station names, distances and socket counts, each with a link to its page on yonga.io.

## 5. Example prompts

[prompts/examples.md](prompts/examples.md) has 15 prompts in Turkish and English. Each one shows the tool call it should trigger. [prompts/use-cases/](prompts/use-cases/) groups prompts by audience:

- [Fleet managers](prompts/use-cases/fleet.md)
- [Charging network operators](prompts/use-cases/network-operator.md)
- [Municipalities](prompts/use-cases/municipality.md)
- [App builders](prompts/use-cases/app-builder.md)

## 6. Tools

| Tool | Use it for |
|---|---|
| `find_nearby_stations` | Stations near a coordinate, nearest first. Public-access stations only. |
| `list_charging_stations` | Search and filter by city, district, network, connector, power, keyword. `group_by=network` counts operators in one call. |
| `get_station_info` | One station by id, slug or EPDK id, with every socket. |
| `list_networks` | Find a network and its slug (`sarj` finds `ŞARJ`). |
| `get_network_info` | One network: company, contacts, app links, tariffs. |
| `geo` | Provinces → districts → neighbourhoods, with charging totals and boundaries. |

All tools are read-only. The full reference is in the [Yonga API and MCP docs](https://yonga.io/docs/#6-mcp-sunucusu).

## 7. Tips: keep answers small

Every `tools/call` counts against your account's monthly quota. REST calls draw on the same quota.

- Ask for counts, not lists. "How many stations in Ankara?" is one call that reads `meta.pagination.total_results`.
- "Which operators serve İzmir?" should be one `group_by=network` call, not paging through stations.
- Ask for the fields you need. A sparse list such as `fields=id,name,distance,yonga_url` costs a fraction of `fields=full`.
- Keep `limit` small for questions. For a whole dataset, use the [REST API](https://yonga.io/docs/).

## 8. Troubleshooting

401, 403, 404, 422 and the two kinds of 429 are explained in [docs/troubleshooting.md](docs/troubleshooting.md). How to read the data correctly (strings vs numbers, why "near me" counts are lower, why socket status is not live availability) is in [docs/data-notes.md](docs/data-notes.md).

## 9. Plans and limits

Quotas and rate limits depend on your plan. Current plans: [yonga.io/platform/fiyatlandirma](https://yonga.io/platform/fiyatlandirma/).

## 10. License and contact

MIT. See [LICENSE](LICENSE). Issues and pull requests are welcome, especially new prompts and use cases. Questions about the data or your account: [yonga.io/iletisim](https://yonga.io/iletisim/).
