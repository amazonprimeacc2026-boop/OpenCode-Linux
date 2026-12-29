#!/usr/bin/env bash
set -eu
umask 077
mkdir -p "$HOME/.config/opencode"
p="$HOME/.config/opencode/server-password"
[ -s "$p" ] || openssl rand -hex 24 > "$p"
if ! curl -s -o /dev/null http://127.0.0.1:4097/; then
  OPENCODE_SERVER_PASSWORD="$(cat "$p")" nohup opencode serve --hostname 0.0.0.0 --port 4097 > "$HOME/.config/opencode/server.log" 2>&1 < /dev/null &
fi
