# Troubleshooting

Run `./scripts/verify.sh` first. It tells you which of the cases below you are in.

Errors come back in the same envelope on MCP and REST:

```json
{ "data": null, "error": { "status": 404, "name": "NotFoundError", "message": "…", "details": { } } }
```

## 401: token missing or not accepted

```json
{ "meta": { "message": "Valid Access token is Required", "status": 401 } }
```

- **No token sent.** Your client did not expand the variable. Check `echo $YONGA_MCP_TOKEN` in the shell that starts the client. GUI apps started from the Dock or Start menu often do not see shell variables. Start them from a terminal, or use the client's own input or secret storage.
- **Token refused.** The response header `WWW-Authenticate` contains `error="invalid_token"`. The token was deleted, mistyped, or the word `Bearer` and the space after it are missing. Create a new one on [dash.yonga.io](https://dash.yonga.io).
- **Don't keep retrying a bad token.** More than 20 refused tokens a minute (or 60 an hour) from one address gets `429` until the window passes.

## 403 ForbiddenError: no MCP access on the account

The token is valid, but the account lacks the `access mcp` permission. Every plan includes it, so this usually means the account has no plan role. [Contact Yonga](https://yonga.io/iletisim/).

## 404 NotFoundError: unknown slug

Slugs are Turkish-normalised: `esarj`, not `eşarj`; `cankaya`, not `çankaya`. Don't guess. Resolve the slug first:

- Networks: `list_networks(search_term="neva")` finds `neva-sarj` (search by the part of the name you are sure of; `nova` will not find it).
- Places: `geo(search="kadi")` or `geo(path="istanbul", include="children")`.

## 422 ValidationError: a parameter is wrong

`error.details` names the field. Common causes:

- `limit` above 100 (above 200 for districts and neighbourhoods in `geo`)
- `search_term` shorter than 3 characters
- an unknown value, for example `connector_type="CCS"` (use `CCS2`, `Type2` or `CHAdeMO`)

## 429 TooManyRequestsError: slow down

```json
{ "error": { "status": 429, "name": "TooManyRequestsError", "details": { "retry_after": 37 } } }
```

You hit your plan's per-minute or per-hour rate limit. Wait the number of seconds in `Retry-After` and try again. To avoid it, ask for counts and `group_by` instead of paging.

## 429 QuotaExceededError: monthly quota used up

```json
{ "error": { "status": 429, "name": "QuotaExceededError", "details": { "quota": 1000, "used": 1000, "resets_at": "2026-12-17T09:00:00Z" } } }
```

The account's monthly quota is spent. Retrying does not help: requests stop until `resets_at`. You can see your usage on the dash.yonga.io home page. For a larger quota, see [plans](https://yonga.io/platform/fiyatlandirma/).

## The tools don't show up

- Restart the client after editing its config. Most clients read MCP config only at startup.
- Run `./scripts/verify.sh`. If it passes, the problem is the client config, not your account.
- Claude Desktop's config file does not accept remote URLs directly. Use the connector or `mcp-remote`: [configs/claude-desktop.md](../configs/claude-desktop.md).
