#!/bin/sh
# Check that your Yonga MCP setup works.
#   1. GET  /api/status            (public, no token)
#   2. POST /mcp  initialize       (with your token)
#   3. POST /mcp  tools/list       (with your token)
# None of these count against your monthly quota.
#
# Usage: YONGA_MCP_TOKEN=... ./scripts/verify.sh
# Needs: curl. Uses jq for nicer output when it is installed.

set -u

MCP_URL="${YONGA_MCP_URL:-https://dash.yonga.io/mcp}"
API_URL="${MCP_URL%/mcp}/api"
REGISTER_URL="https://dash.yonga.io/register?utm_source=github&utm_medium=oss&utm_campaign=yonga-io-mcp-quickstart"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ -t 1 ]; then G='\033[32m'; R='\033[31m'; N='\033[0m'; else G=''; R=''; N=''; fi
pass() { printf "  ${G}✔${N} %s\n" "$1"; }
fail() {
  printf "  ${R}✘${N} %s\n" "$1"
  [ $# -gt 1 ] && printf '    %s\n' "$2"
  printf '\nFAIL\n'
  exit 1
}

have_jq=0
command -v jq >/dev/null 2>&1 && have_jq=1
command -v curl >/dev/null 2>&1 || fail "curl is not installed"

echo "Yonga MCP check: $MCP_URL"
echo

# 1. Public status
code=$(curl -sS -o "$TMP/status" -w '%{http_code}' "$API_URL/status") || fail "Could not reach $API_URL/status" "Check your network connection."
[ "$code" = "200" ] || fail "Status endpoint answered HTTP $code"
if [ $have_jq = 1 ]; then
  pass "Yonga API is up (version $(jq -r '.version // "?"' "$TMP/status"))"
else
  pass "Yonga API is up"
fi

# 2. Token present
token="${YONGA_MCP_TOKEN:-}"
[ -n "$token" ] || fail "YONGA_MCP_TOKEN is not set" \
  "Create a free account at $REGISTER_URL, create a token on the dash.yonga.io home page, then: export YONGA_MCP_TOKEN=..."
pass "YONGA_MCP_TOKEN is set (${#token} characters)"

# 3. MCP calls
mcp() {
  curl -sS -D "$TMP/headers" -o "$TMP/body" -w '%{http_code}' "$MCP_URL" \
    -H "Authorization: Bearer $token" \
    -H "Content-Type: application/json" \
    -H "Accept: application/json, text/event-stream" \
    -d "$1"
}

explain() {
  case "$1" in
    401)
      if grep -qi 'invalid_token' "$TMP/headers"; then
        fail "HTTP 401: the token was refused" "It may be deleted or mistyped. Create a new one on the dash.yonga.io home page. Don't include the word Bearer in YONGA_MCP_TOKEN."
      else
        fail "HTTP 401: no token reached the server"
      fi ;;
    403) fail "HTTP 403: the account has no MCP access" "Every plan includes it. Contact Yonga: https://yonga.io/iletisim/" ;;
    429)
      if grep -q 'QuotaExceededError' "$TMP/body"; then
        fail "HTTP 429: monthly quota used up" "Requests resume at the date in details.resets_at. Plans: https://yonga.io/platform/fiyatlandirma/"
      else
        retry=$(grep -i '^retry-after:' "$TMP/headers" | tr -dc '0-9')
        fail "HTTP 429: rate limited" "Wait ${retry:-a few} seconds and try again."
      fi ;;
    *) fail "HTTP $1 from $MCP_URL" "$(head -c 300 "$TMP/body")" ;;
  esac
}

code=$(mcp '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"yonga-io-mcp-quickstart-verify","version":"1.0.0"}}}') \
  || fail "Could not reach $MCP_URL"
[ "$code" = "200" ] || explain "$code"
if [ $have_jq = 1 ]; then
  pass "MCP initialize: $(sed 's/^data: //' "$TMP/body" | jq -r '.result.serverInfo.name + " " + .result.serverInfo.version')"
else
  pass "MCP initialize"
fi

code=$(mcp '{"jsonrpc":"2.0","id":2,"method":"tools/list"}') || fail "Could not reach $MCP_URL"
[ "$code" = "200" ] || explain "$code"
if [ $have_jq = 1 ]; then
  tools=$(sed 's/^data: //' "$TMP/body" | jq -r '[.result.tools[].name] | join(", ")')
  [ -n "$tools" ] || fail "tools/list returned no tools" "$(head -c 300 "$TMP/body")"
  pass "Tools: $tools"
else
  grep -q 'find_nearby_stations' "$TMP/body" || fail "tools/list did not return the Yonga tools" "$(head -c 300 "$TMP/body")"
  pass "Tools listed (install jq to see their names)"
fi

limit=$(grep -i '^x-ratelimit-limit:' "$TMP/headers" | tr -dc '0-9')
remaining=$(grep -i '^x-ratelimit-remaining:' "$TMP/headers" | tr -dc '0-9')
[ -n "$limit" ] && pass "Rate limit: $remaining of $limit left in the current window"

printf '\nPASS: your token works. Copy a config from configs/ and restart your client.\n'
