#!/bin/sh
set -e

easytier-core --no-tun -l ws://0.0.0.0:11011 \
  --network-name cnscljy \
  --network-secret "${NETWORK_SECRET}" &

exec cloudflared tunnel --no-autoupdate run --token "${TUNNEL_TOKEN}"
