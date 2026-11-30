#!/bin/sh
set -e

# Dokploy may mount a config.toml file into the container (via its Files
# feature). When it does, use it. Otherwise configuration is provided through
# WHATOMATE_* environment variables (read by koanf's env provider) with
# sensible defaults, so no config file is strictly required.
#
# If Dokploy overrides the container command, honour it as-is.
if [ "$#" -gt 0 ]; then
  exec ./whatomate "$@"
fi

ARGS="server -migrate"
if [ -f /app/config.toml ]; then
  ARGS="$ARGS -config config.toml"
fi

# shellcheck disable=SC2086
exec ./whatomate $ARGS
