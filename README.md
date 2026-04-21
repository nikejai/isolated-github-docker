# Isolated GitHub Auth In Docker

This setup gives you a root-based Docker container that uses GitHub credentials stored only inside this project.

## What gets isolated

- SSH keys live in `./.docker/github-auth/ssh`
- GitHub CLI auth lives in `./.docker/github-auth/gh`
- Container Git config lives in `./.docker/github-auth/git/.gitconfig`
- Your project is mounted into the container at `/workspace`

Nothing from your host `~/.ssh`, `~/.config/gh`, or host Git config is mounted into the container.

## Setup

Run the bootstrap script on the host:

```bash
chmod +x scripts/setup-github-auth.sh scripts/container-entrypoint.sh
./scripts/setup-github-auth.sh
```

This creates a dedicated SSH keypair for the container and prints the public key. Add that public key to GitHub.

## Start the container

```bash
docker compose run --rm github-auth
```

Inside the container, finish GitHub CLI auth if needed:

```bash
gh auth login
```

## Verify inside the container

```bash
ssh -T git@github.com
gh auth status
git config --list
```

## Notes

- The container runs as `root`, and the mounted auth files are used directly from this repo.
- If you want a different Git identity for the container, edit `./.docker/github-auth/git/.gitconfig`.
