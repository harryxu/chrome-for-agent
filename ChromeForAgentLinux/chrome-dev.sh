#!/usr/bin/env bash

set -e

APP_NAME="ChromeForAgent"

# Default configuration using standard Linux Chrome config directory
DEFAULT_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/google-chrome"
USER_DATA_DIR="${USER_DATA_DIR:-$DEFAULT_CONFIG_DIR/profile-$APP_NAME}"
DEBUG_PORT="${DEBUG_PORT:-9222}"

EXTRA_ARGS=()

show_help() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS] [URL/FLAGS...]

Launch Chrome with remote debugging enabled for AI Agents / MCP.

Options:
  -p, --port <port>             Specify remote debugging port (default: 9222)
  -d, --user-data-dir <path>    Specify Chrome profile directory (default: ~/.config/google-chrome/profile-$APP_NAME)
  -h, --help                    Show this help message

Environment Variables:
  DEBUG_PORT                    Override default debugging port
  USER_DATA_DIR                 Override default profile directory
  CHROME_PATH                   Specify custom Chrome executable path
EOF
}

# Parse command-line arguments
while [[ $# -gt 0 ]]; do
    case "$1" in
        -p|--port)
            DEBUG_PORT="$2"
            shift 2
            ;;
        --port=*)
            DEBUG_PORT="${1#*=}"
            shift
            ;;
        --remote-debugging-port=*)
            DEBUG_PORT="${1#*=}"
            shift
            ;;
        -d|--user-data-dir)
            USER_DATA_DIR="$2"
            shift 2
            ;;
        --user-data-dir=*)
            USER_DATA_DIR="${1#*=}"
            shift
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            EXTRA_ARGS+=("$1")
            shift
            ;;
    esac
done

# Ensure the profile directory exists
if [ ! -d "$USER_DATA_DIR" ]; then
    echo "Creating Chrome profile directory:"
    echo "$USER_DATA_DIR"
    mkdir -p "$USER_DATA_DIR"
fi

# Detect Chrome binary on Linux
find_chrome() {
    # 1. Respect user-specified CHROME_PATH environment variable
    if [ -n "$CHROME_PATH" ] && [ -x "$CHROME_PATH" ]; then
        echo "$CHROME_PATH"
        return 0
    fi

    # 2. Search for binaries in PATH
    local candidates=(
        "google-chrome-stable"
        "google-chrome"
        "chromium"
        "chromium-browser"
        "google-chrome-beta"
        "google-chrome-unstable"
    )

    for bin in "${candidates[@]}"; do
        if command -v "$bin" >/dev/null 2>&1; then
            command -v "$bin"
            return 0
        fi
    done

    # 3. Fallback to common Linux installation paths
    local paths=(
        "/usr/bin/google-chrome-stable"
        "/usr/bin/google-chrome"
        "/usr/bin/chromium"
        "/usr/bin/chromium-browser"
        "/snap/bin/chromium"
        "/var/lib/flatpak/exports/bin/com.google.Chrome"
    )

    for p in "${paths[@]}"; do
        if [ -x "$p" ]; then
            echo "$p"
            return 0
        fi
    done

    return 1
}

CHROME_BIN="$(find_chrome)"
if [ -z "$CHROME_BIN" ]; then
    echo "Error: Chrome or Chromium executable not found." >&2
    echo "Please install Chrome or set the CHROME_PATH environment variable." >&2
    exit 1
fi

exec "$CHROME_BIN" \
  --remote-debugging-port="$DEBUG_PORT" \
  --user-data-dir="$USER_DATA_DIR" \
  --no-first-run \
  --no-default-browser-check \
  "${EXTRA_ARGS[@]}"
