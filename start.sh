#!/bin/sh
set -e

easytier-core --no-tun -l ws://0.0.0.0:11011 \
  --network-name cnscljy \
  --network-secret "${NETWORK_SECRET}" \
  --ipv4 10.166.166.250/24 \
  --hostname et-relay &

exec cloudflared tunnel --no-autoupdate run --token "${TUNNEL_TOKEN}"
