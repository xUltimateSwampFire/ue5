#!/bin/bash
# prune_non_source.sh
# Keep only source code and code docs in UnrealEngine repo.
# Run from /workspaces/UnrealEngine / path that contains this repo.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

echo "Root: $ROOT"

# Keep these top-level paths (relative to root)
KEEP_TOP=(
  ".git"
  "Engine"
  "README.md"
  "LICENSE.md"
  "PULL_REQUEST_TEMPLATE.md"
  "SECURITY.md"
  "Default.uprojectdirs"
  "GenerateProjectFiles.sh"
  "Setup.sh"
)

for path in * .[^.]*; do
  [ "$path" = "." ] && continue
  [ "$path" = ".." ] && continue
  keep=false
  for k in "${KEEP_TOP[@]}"; do
    if [ "$path" = "$k" ]; then
      keep=true
      break
    fi
  done
  if [ "$keep" = false ]; then
    echo "Removing top-level: $path"
    rm -rf -- "$path"
  fi
done

cd Engine

# Keep these Engine/* paths
KEEP_ENGINE=(
  "Source"
  "Documentation"
)

for path in * .[^.]*; do
  [ "$path" = "." ] && continue
  [ "$path" = ".." ] && continue
  keep=false
  for k in "${KEEP_ENGINE[@]}"; do
    if [ "$path" = "$k" ]; then
      keep=true
      break
    fi
  done
  if [ "$keep" = false ]; then
    echo "Removing Engine/: $path"
    rm -rf -- "$path"
  fi
done

echo "Prune complete. Remaining source code in $ROOT/Engine/Source and docs in $ROOT/Engine/Documentation"