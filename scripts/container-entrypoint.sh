#!/usr/bin/env bash
set -euo pipefail

mkdir -p /root/.ssh /root/.config/gh
chmod 700 /root/.ssh

if [ -f /root/.ssh/id_ed25519 ]; then
  chmod 600 /root/.ssh/id_ed25519
fi

if [ -f /root/.ssh/id_ed25519.pub ]; then
  chmod 644 /root/.ssh/id_ed25519.pub
fi

if [ -f /root/.ssh/known_hosts ]; then
  chmod 644 /root/.ssh/known_hosts
fi

touch /root/.gitconfig

exec "$@"
