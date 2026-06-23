#!/usr/bin/env bash
set -euo pipefail

REPO_NAME="${1:-usaopc-p002-demo}"
REPO_DESCRIPTION="Public demo for a weekly ICP signal report"

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI is not installed."
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "gh CLI is not authenticated. Run: gh auth login"
  exit 1
fi

OWNER="$(gh api user --jq '.login')"

if [ ! -d .git ]; then
  git init
  git branch -M main
fi

git config user.name "${GIT_AUTHOR_NAME:-$OWNER}"
git config user.email "${GIT_AUTHOR_EMAIL:-$OWNER@users.noreply.github.com}"

git add index.html .nojekyll README.md publish_github_pages.sh

if git diff --cached --quiet; then
  echo "No staged changes to commit."
else
  git commit -m "Publish P002 demo"
fi

if gh repo view "$OWNER/$REPO_NAME" >/dev/null 2>&1; then
  echo "Repository already exists: $OWNER/$REPO_NAME"
else
  gh repo create "$REPO_NAME" \
    --public \
    --description "$REPO_DESCRIPTION" \
    --source=. \
    --remote=origin \
    --push
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "https://github.com/$OWNER/$REPO_NAME.git"
fi

git push -u origin main

if gh api "repos/$OWNER/$REPO_NAME/pages" >/dev/null 2>&1; then
  gh api -X PUT "repos/$OWNER/$REPO_NAME/pages" \
    -F "source[branch]=main" \
    -F "source[path]=/"
else
  gh api -X POST "repos/$OWNER/$REPO_NAME/pages" \
    -F "source[branch]=main" \
    -F "source[path]=/"
fi

echo "GitHub Pages URL:"
echo "https://$OWNER.github.io/$REPO_NAME/"
