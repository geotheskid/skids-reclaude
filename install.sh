#!/usr/bin/env bash
# Installs #1 Skids ReClaude for your user only. Run again to update.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
bin="$HOME/.local/bin"
data="${XDG_DATA_HOME:-$HOME/.local/share}"
icons="$data/icons/hicolor"

install -Dm755 "$src/reclaude" "$bin/reclaude"
install -Dm755 "$src/reclaude-usage" "$bin/reclaude-usage"
install -Dm644 "$src/brand/reclaude-icon.svg" "$icons/scalable/apps/skids-reclaude.svg"
for s in 16 22 24 32 48 64 128 256 512; do
    install -Dm644 "$src/brand/icons/${s}x${s}.png" "$icons/${s}x${s}/apps/skids-reclaude.png"
done

mkdir -p "$data/applications"
cat > "$data/applications/skids-reclaude.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=#1 Skids ReClaude
GenericName=AI coding assistant
Comment=Claude Code in a light window, about 80% less memory than the desktop app
Exec="$bin/reclaude"
Icon=skids-reclaude
Terminal=false
StartupNotify=true
StartupWMClass=ReClaude
Categories=Development;
Keywords=claude;ai;code;terminal;
Actions=continue;settings;

[Desktop Action continue]
Name=Continue last conversation
Exec="$bin/reclaude" --continue

[Desktop Action settings]
Name=Settings
Exec=xdg-open "${XDG_CONFIG_HOME:-$HOME/.config}/skids-reclaude/config"
EOF
command -v update-desktop-database >/dev/null && update-desktop-database "$data/applications" >/dev/null 2>&1 || true
[ -f "$icons/index.theme" ] && gtk-update-icon-cache -f -t "$icons" >/dev/null 2>&1 || true
echo "✔ #1 Skids ReClaude installed. Open it from your app menu."
