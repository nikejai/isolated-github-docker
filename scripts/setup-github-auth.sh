#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AUTH_DIR="${ROOT_DIR}/.docker/github-auth"
SSH_DIR="${AUTH_DIR}/ssh"
GH_DIR="${AUTH_DIR}/gh"
GIT_DIR="${AUTH_DIR}/git"
GITCONFIG_PATH="${GIT_DIR}/.gitconfig"

mkdir -p "${SSH_DIR}" "${GH_DIR}" "${GIT_DIR}"
chmod 700 "${SSH_DIR}"

if [ ! -f "${SSH_DIR}/id_ed25519" ]; then
  ssh-keygen -t ed25519 -f "${SSH_DIR}/id_ed25519" -N "" -C "docker-github-auth"
fi

if [ ! -f "${SSH_DIR}/known_hosts" ]; then
  touch "${SSH_DIR}/known_hosts"
fi

if ! grep -q "github.com" "${SSH_DIR}/known_hosts"; then
  if ssh-keyscan github.com >> "${SSH_DIR}/known_hosts" 2>/dev/null; then
    :
  else
    echo "Warning: could not fetch github.com host key automatically." >&2
    echo "Run 'ssh-keyscan github.com >> ./.docker/github-auth/ssh/known_hosts' later if needed." >&2
  fi
fi

chmod 600 "${SSH_DIR}/id_ed25519"
chmod 644 "${SSH_DIR}/id_ed25519.pub" "${SSH_DIR}/known_hosts"

if [ ! -f "${GITCONFIG_PATH}" ]; then
  cat > "${GITCONFIG_PATH}" <<'EOF'
[user]
	name = Your Name
	email = you@example.com
[core]
	sshCommand = ssh -i /root/.ssh/id_ed25519 -o IdentitiesOnly=yes
EOF
fi

echo "Public key:"
cat "${SSH_DIR}/id_ed25519.pub"
echo
echo "Add this key at https://github.com/settings/keys"
echo "Then enter the container and run: gh auth login"
