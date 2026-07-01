#!/usr/bin/env bash
# install.sh — provision the offline Chromium for PDF/PPTX export.
#
# marp-cli itself is invoked via bunx/npx (auto-cached, no heavy global install that
# can stall on marp-cli's large dependency graph). The only thing we MUST install
# locally is a Chromium for Puppeteer, so PDF/PPTX export works offline.
#
# Run once after cloning. Requires: bun (or npx/npm) + ~170MB disk + network.
# After this, all renders via ./scripts/marp are fully offline.
set -euo pipefail

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TOOLCHAIN="$SKILL_DIR/.toolchain"

echo "▶ pi-marp-slides installer"
echo "  skill:     $SKILL_DIR"
echo "  toolchain: $TOOLCHAIN"
echo

if ! command -v bun >/dev/null 2>&1 && ! command -v npx >/dev/null 2>&1; then
  echo "error: need 'bun' or 'npx' (Node.js) on PATH." >&2
  echo "       install bun:  curl -fsSL https://bun.sh/install | bash" >&2
  exit 1
fi

# Warm the bunx/npx cache for marp-cli so the first render isn't slow.
# (This also validates marp-cli is reachable.)
echo "▶ warming marp-cli cache (via $(command -v bun >/dev/null 2>&1 && echo bunx || echo npx))..."
if command -v bun >/dev/null 2>&1; then
  bunx --bun @marp-team/marp-cli --version
else
  npx --yes @marp-team/marp-cli --version
fi
echo "  marp-cli cached."
echo

# Download bundled Chromium for Puppeteer (used by marp-cli for PDF/PPTX).
echo "▶ downloading bundled Chromium for PDF/PPTX export (~170MB, one-time)..."
mkdir -p "$TOOLCHAIN/chrome"
if command -v bun >/dev/null 2>&1; then
  cd "$SKILL_DIR" && bunx --bun puppeteer browsers install chrome --path "$TOOLCHAIN/chrome"
else
  cd "$SKILL_DIR" && npx --yes puppeteer browsers install chrome --path "$TOOLCHAIN/chrome"
fi
echo "  Chromium downloaded to $TOOLCHAIN/chrome"
echo

chmod +x "$SKILL_DIR/scripts/marp"

echo "▶ smoke test:"
"$SKILL_DIR/scripts/marp" --version
echo
echo "✓ done. The skill is ready. Renders (HTML/PDF/PPTX) are now offline."
