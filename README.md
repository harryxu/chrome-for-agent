# ChromeForAgent

`ChromeForAgent.app` is a macOS application wrapper designed for AI Agent / MCP (Model Context Protocol) automated testing and debugging.

It is essentially a startup launcher script for Google Chrome, packaged as a macOS application to provide a standalone icon in the Dock and `Cmd + Tab` switcher, distinguishing it from your daily Chrome browser.

![screenshot](screen.jpg)

---

## Prerequisites

Before using this application, ensure that [Google Chrome](https://www.google.com/chrome/) is installed on your system (typically located at `/Applications/Google Chrome.app`).

---

## Features

- **Standalone App Icon**: Independent application icon and process name in the Dock and App Switcher (`Cmd + Tab`).
- **Dedicated Profile**: Uses an isolated data directory (`~/Library/Application Support/Google/Chrome/profile-ChromeForAgent`).
- **MCP Remote Debugging**: Enables Chrome Remote Debugging on port `9222` by default.

---

## Usage

### Launching the Application

Double-click `ChromeForAgent.app` directly, or copy it to your Applications folder and launch it.

### Verifying the MCP Debugging Interface

Once launched, verify the debugging endpoint via browser or terminal:

```bash
curl http://localhost:9222/json
```

### Configuring MCP for Your Agent

Ensure `--browser-url=http://127.0.0.1:9222` is set in your MCP launch arguments.

Reference: https://github.com/ChromeDevTools/chrome-devtools-mcp#configuration

Example Antigravity MCP configuration:

```json
{
  "mcpServers": {
    "chrome-devtools-mcp": {
      "args": [
        "-y",
        "chrome-devtools-mcp@latest",
        "--browser-url=http://127.0.0.1:9222"
      ],
      "command": "npx"
    }
  }
}
```

---

## Icon Credit

App icon obtained from [Dashboard Icons - Chrome DevTools](https://dashboardicons.com/icons/chrome-devtools).
