# Get access

You need a Yonga account and a bearer token. There is no way to create an account from an AI assistant: you sign up yourself.

## 1. Create an account

Register at [dash.yonga.io/register](https://dash.yonga.io/register?utm_source=github&utm_medium=oss&utm_campaign=yonga-io-mcp-quickstart), then click the link in the confirmation email. The free plan includes MCP access.

## 2. Create a token

1. Sign in at [dash.yonga.io](https://dash.yonga.io).
2. On the home page, under **API Anahtarlarım** (your API keys, [dash.yonga.io/#api-anahtarlari](https://dash.yonga.io/#api-anahtarlari)), give the token a name (for example `laptop-claude-code`) and create it.
3. Copy the token right away. It is shown only once. If you lose it, delete it and create a new one.

One token works for both the MCP server and the [REST API](https://yonga.io/docs/). Every token on your account shares the same quota and rate limits.

## 3. Store it safely

Put it in an environment variable, not in a config file you commit:

```sh
# ~/.zshrc or ~/.bashrc
export YONGA_MCP_TOKEN="paste-your-token-here"
```

Or use a `.env` file next to your project, based on [.env.example](../.env.example). `.env` is already in `.gitignore`.

Prefer your client's secret storage where it has one. VS Code's `inputs` with `"password": true` asks once and keeps the token out of the file.

## 4. If a token leaks

Delete it on the dash.yonga.io home page right away and create a new one. Deleting a token cuts off every client that uses it on its next call.

## Claude.ai and ChatGPT

Chat apps don't need a token. They connect with OAuth: add `https://dash.yonga.io/mcp` as a custom connector and sign in. See [configs/claude-desktop.md](../configs/claude-desktop.md).
