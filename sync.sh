#!/usr/bin/env bash
# Push prompt-library static resources to GitHub.
# SSH goes through the egress proxy to ssh.github.com:443 (deploy key auth).
set -euo pipefail
cd "$(dirname "$0")"
export GIT_SSH_COMMAND='ssh -o StrictHostKeyChecking=accept-new -o ProxyCommand="nc -X connect -x hatch-egress-proxy:3128 %h %p" -p 443 -i ~/.ssh/id_ed25519 -o IdentitiesOnly=yes'
git add -A
if git diff --cached --quiet; then
  echo "no changes"
  exit 0
fi
git -c user.name="Dice" -c user.email="robotman.top@gmail.com" commit -m "sync prompt library $(date '+%Y-%m-%d %H:%M')"
git push origin HEAD:main
