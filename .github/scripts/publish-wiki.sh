#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: bash .github/scripts/publish-wiki.sh <wiki-remote>" >&2
  exit 2
fi

source_commit=$(git rev-parse --verify HEAD)
git cat-file -e "$source_commit:wiki/Home.md"
git cat-file -e "$source_commit:wiki/_Sidebar.md"

staging=$(mktemp -d)
trap 'rm -rf -- "$staging"' EXIT
mkdir "$staging/content"
git archive "$source_commit:wiki" | tar -xf - -C "$staging/content"

git clone --single-branch -- "$1" "$staging/wiki"
wiki_branch=$(git -C "$staging/wiki" symbolic-ref --short HEAD)
rsync --archive --delete --exclude='/.git' "$staging/content/" "$staging/wiki/"
git -C "$staging/wiki" add --all --force
if git -C "$staging/wiki" diff --cached --quiet; then
  echo "The wiki already matches $source_commit."
  exit 0
fi

git -C "$staging/wiki" -c user.name='github-actions[bot]' \
  -c user.email='41898282+github-actions[bot]@users.noreply.github.com' \
  commit -m "Publish wiki from $source_commit"
git -C "$staging/wiki" push origin "HEAD:refs/heads/$wiki_branch"
