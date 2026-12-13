#!/usr/bin/env bash
# Hermes Persian RTL — macOS/Linux installer | اسکریپت نصب مک و لینوکس
set -euo pipefail
HERMES_HOME="${HERMES_HOME:-$HOME/.hermes}"
DEST="$HERMES_HOME/desktop-plugins/persian-rtl"
mkdir -p "$DEST" "$HERMES_HOME/locales"
cp "$(dirname "$0")/desktop/plugin.js" "$DEST/plugin.js"
cp "$(dirname "$0")/fonts/OFL.txt" "$DEST/OFL.txt"
cp "$(dirname "$0")/locales/fa.yaml" "$HERMES_HOME/locales/fa.yaml"
if command -v hermes >/dev/null 2>&1; then
  hermes config set display.language fa || true
  hermes config set desktop.font_family Vazirmatn || true
fi
echo "Installed successfully. Restart Hermes Desktop, then check Settings > Appearance > Language = فارسی."
echo "نصب انجام شد. هرمس دسکتاپ را ری‌استارت کنید و تنظیمات > ظاهر > زبان را روی «فارسی» بگذارید."
