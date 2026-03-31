#!/bin/bash
set -euo pipefail

ROOT="/workspaces/UnrealEngine"
cd "$ROOT"

echo "=== Aggressive cleanup: removing non-source bloat ==="

# Remove git history (saves 1.5-2GB typically)
echo "Removing .git/ ..."
rm -rf .git

# Remove third-party libraries
echo "Removing Engine/Source/ThirdParty/ ..."
rm -rf Engine/Source/ThirdParty

# Remove .git-related top-level files
echo "Removing git config files..."
rm -f .gitattributes .gitignore .editorconfig

# Remove project generation scripts (not needed for source viewing)
echo "Removing project generation scripts..."
rm -f GenerateProjectFiles.sh Setup.sh Default.uprojectdirs

echo ""
echo "=== Size after cleanup ==="
du -sh "$ROOT"
echo ""
echo "Remaining directories:"
ls -lha "$ROOT" | grep "^d"
echo ""
echo "Remaining files:"
ls -lha "$ROOT" | grep "^-"
