#!/usr/bin/env bash
# One-time publish of pilotwright to GitHub. Run it on your Mac, from this folder:
#   bash publish.sh                 # creates geodelab/pilotwright
#   bash publish.sh <owner>/<name>  # or any other owner/name
# Needs: git and the GitHub CLI (brew install gh). It opens a browser login if you're not signed in.

set -euo pipefail
cd "$(dirname "$0")"
REPO="${1:-geodelab/pilotwright}"

command -v git >/dev/null || { echo "Install git first."; exit 1; }
command -v gh  >/dev/null || { echo "Install the GitHub CLI first: brew install gh"; exit 1; }
gh auth status >/dev/null 2>&1 || gh auth login --web

if [ ! -d .git ]; then
  git init -b main
  git add .
  git commit -m "pilotwright v0.1: requirements in, working AWS pilot out"
fi

if gh repo view "$REPO" >/dev/null 2>&1; then
  echo "$REPO already exists. Not creating it again."
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$REPO.git"
  git push -u origin main
else
  gh repo create "$REPO" --public --source . --push \
    --description "Give your AI agent the requirements. Get a working AWS pilot and a report to show your customer."
fi

echo
echo "Published: https://github.com/$REPO"
