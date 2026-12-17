#!/bin/sh
# beauty-catalog 저장소가 만들어진 뒤 한 번 실행하면 푸시 + GitHub Pages 활성화까지 처리한다.
set -e
cd "$(dirname "$0")"

REPO="rednaga0-collab/beauty-catalog"

git init >/dev/null 2>&1 || true
git add -A
if ! git diff --cached --quiet; then
  git -c user.name="rednaga0-collab" -c user.email="rednaga0-collab@users.noreply.github.com" commit -m "미용재료 제품 카탈로그 133종" >/dev/null
fi
git branch -M main
git remote remove origin >/dev/null 2>&1 || true
git remote add origin "https://github.com/$REPO.git"

gh auth setup-git >/dev/null 2>&1 || true
git push -u origin main

echo "--- pages ---"
gh api -X POST "repos/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" 2>&1 || \
  gh api "repos/$REPO/pages" 2>&1 || true
