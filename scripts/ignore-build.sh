#!/usr/bin/env bash
# Vercel "Ignored Build Step" (set in vercel.json as "ignoreCommand").
# Exit 0 skips the build; exit 1 builds.
# Production always builds, so the live site always matches main.
# A preview is skipped only when every changed file is Markdown or sits in docs/.
# Folders listed in ALWAYS_BUILD (for example content/ holding site pages written
# in Markdown) always build, even when only Markdown changed there.

ALWAYS_BUILD="${ALWAYS_BUILD:-}"   # space-separated folder names, e.g. "content"

if [ "$VERCEL_ENV" = "production" ]; then
  echo "Production deploy: building."
  exit 1
fi

# Compare with the last commit Vercel built for this branch. On a first push there is
# none, so compare with where the branch left main: comparing with the parent alone
# would skip a branch whose earlier commits change code but whose newest only
# changes a README (found in rahulll.com, #32). If neither can be found, build.
base="$VERCEL_GIT_PREVIOUS_SHA"
if [ -z "$base" ] || ! git cat-file -e "$base^{commit}" 2>/dev/null; then
  base=$(git merge-base HEAD origin/main 2>/dev/null) || base=""
fi
if [ -z "$base" ]; then
  echo "No earlier build or main to compare with: building to be safe."
  exit 1
fi

if ! changed=$(git diff --name-only "$base" HEAD 2>/dev/null) || [ -z "$changed" ]; then
  echo "Could not list changed files: building to be safe."
  exit 1
fi

while IFS= read -r f; do
  for dir in $ALWAYS_BUILD; do
    case "$f" in "$dir"/*) echo "Changed $f: building preview."; exit 1 ;; esac
  done
  case "$f" in
    docs/*|*.md) ;;
    *) echo "Site files changed: building preview."; exit 1 ;;
  esac
done <<< "$changed"

echo "Only .md or docs/ files changed: skipping preview."
exit 0
