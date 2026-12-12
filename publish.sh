#!/usr/bin/env bash
# Publish portfolio-safeswl to GitHub as user safeswl.
# Run after GitHub auth is available via either:
#   (A) gh auth login        (GitHub CLI)
#   (B) git credential fill  (Git Credential Manager - choose 'manager')
# Then:  bash publish.sh
set -euo pipefail
cd "$(dirname "$0")"

REPO="safeswl"
REMOTE="https://github.com/${REPO}/${REPO}.git"
BRANCH="main"

git config user.name "safeswl"
git config user.email "safeswl@users.noreply.github.com"

# Ensure there is a commit to push.
if [ -z "$(git rev-parse HEAD 2>/dev/null || true)" ]; then
  git add -A
  git commit -m "Portfolio safeswl: Thai profile, redacted writeups, synthetic dashboard"
fi

# Create the remote repo if gh is available and authenticated.
if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  gh repo create "${REPO}/${REPO}" --public --source=. --remote=origin --push 2>/dev/null || true
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "$REMOTE"
fi

git branch -M "$BRANCH"
git push -u origin "$BRANCH"

echo "PUBLISHED https://github.com/${REPO}/${REPO}"

# Enable GitHub Pages from /blog when gh is available.
if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  gh api "repos/${REPO}/${REPO}/pages" \
    -f source.branch="$BRANCH" -f source.path="/blog" >/dev/null 2>&1 || true
  echo "PAGES https://${REPO}.github.io/${REPO}/"
fi
