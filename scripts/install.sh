#!/usr/bin/env bash
# install.sh — provision the bundled marp-cli + Chromium toolchain.
# Run once after cloning. Requires: bun (or npm) + ~250MB disk + network.
# After this, all renders via ./scripts/marp are fully offline.
set -euo pipefail

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TOOLCHAIN="$SKILL_DIR/.toolchain"

echo "▶ pi-marp-slides installer"
echo "  skill:     $SKILL_DIR"
echo "  toolchain: $TOOLCHAIN"
echo

if ! command -v bun >/dev/null 2>&1 && ! command -v npm >/dev/null 2>&1; then
  echo "error: need 'bun' or 'npm' on PATH." >&2
  echo "       install bun:  curl -fsSL https://bun.sh/install | bash" >&2
  exit 1
fi

PKG_MGR="bun"; command -v bun >/dev/null 2>&1 || PKG_MGR="npm"

mkdir -p "$TOOLCHAIN"
cat > "$TOOLCHAIN/package.json" <<'JSON'
{
  "name": "pi-marp-slides-toolchain",
  "version": "1.0.0",
  "private": true,
  "description": "Offline marp-cli + Chromium for the pi-marp-slides skill",
  "dependencies": { "@marp-team/marp-cli": "^4.4.0" }
}
JSON

echo "▶ installing marp-cli via $PKG_MGR..."
( cd "$TOOLCHAIN" && "$PKG_MGR" install )

echo
echo "▶ downloading bundled Chromium for PDF/PPTX export (~170MB, one-time)..."
( cd "$TOOLCHAIN/node_modules/@marp-team/marp-cli" \
    && npx puppeteer browsers install chrome --path "$TOOLCHAIN/chrome" )

echo
chmod +x "$SKILL_DIR/scripts/marp"

echo "▶ smoke test:"
"$SKILL_DIR/scripts/marp" --version
echo
echo "✓ done. The skill is ready. Renders are now offline."
