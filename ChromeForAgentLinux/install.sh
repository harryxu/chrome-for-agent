#!/usr/bin/env bash
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

chmod +x "$DIR/chrome-dev.sh"

TARGET_DIR="$HOME/.local/share/applications"
mkdir -p "$TARGET_DIR"

DESKTOP_FILE="$TARGET_DIR/ChromeForAgent.desktop"

cat > "$DESKTOP_FILE" <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=ChromeForAgent
GenericName=Web Browser for AI Agent
Comment=Launch Chrome with remote debugging for AI Agents and MCP
Exec=$DIR/chrome-dev.sh %U
Icon=$DIR/icon_256x256.png
Terminal=false
Categories=Development;Network;WebBrowser;
StartupNotify=true
EOF

chmod +x "$DESKTOP_FILE"
echo "Installed ChromeForAgent launcher to: $DESKTOP_FILE"
