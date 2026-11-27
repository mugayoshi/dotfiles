#!/bin/bash
# PreToolUse hook (Bash): block commands that touch ~/secure (customer data) or a .env file.
cmd=$(jq -r '.tool_input.command // empty')

if grep -qE "(~|/Users/muga|\\\$HOME|\\\$\{HOME\})/secure(/|[[:space:]\"']|$)" <<<"$cmd"; then
  echo "Blocked: ~/secure holds customer data and must not be read by Claude." >&2
  exit 2
fi

# Exact ".env" filename only; .env.example, .envrc and process.env do not match.
if grep -qE "(^|[[:space:]/\"'=:])\.env([[:space:]\"';|&<>)]|$)" <<<"$cmd"; then
  echo "Blocked: .env files hold secrets and must not be read by Claude." >&2
  exit 2
fi
exit 0
