#!/usr/bin/env bash
# Installs this VS Code setup on macOS or Linux.
# Run from the repo folder:  bash scripts/install.sh
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
case "$(uname -s)" in
  Darwin) target="$HOME/Library/Application Support/Code/User/settings.json" ;;
  *)      target="$HOME/.config/Code/User/settings.json" ;;
esac

mkdir -p "$(dirname "$target")"
if [ -f "$target" ]; then
  backup="$target.backup-$(date +%Y%m%d-%H%M%S)"
  cp "$target" "$backup"
  echo "Old settings saved to $backup"
fi
cp "$repo/settings.json" "$target"
echo "settings.json installed to $target"

if command -v code >/dev/null 2>&1; then
  grep -v '^\s*$' "$repo/extensions.txt" | while read -r ext; do code --install-extension "$ext" --force; done
else
  echo "The 'code' command was not found. Install the extensions in extensions.txt by hand."
fi
echo "Done. Restart VS Code."
