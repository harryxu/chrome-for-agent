# ChromeForAgent

`ChromeForAgent.app` 是一个为 AI Agent / MCP（Model Context Protocol）自动化测试与调试封装的 macOS 应用。

它实质上只是一个Chrome浏览器的启动脚本，封装成 macOS 应用的目的是为了可以有一个独立的应用图标在 Dock 及 `Cmd + Tab` 中显示，与日常使用的Chrome浏览器进行区分。

![screenshot](screen.jpg)

---

## 前置要求

使用本应用前，请确保系统中已安装 [Google Chrome](https://www.google.com/chrome/) 浏览器（默认路径位于 `/Applications/Google Chrome.app`）。

---

## 特性

- **独立应用图标**：在 Dock 和应用切换器（`Cmd + Tab`）中拥有独立的应用图标与进程名称。
- **专有 Profile**：使用隔离的数据目录 `~/Library/Application Support/Google/Chrome/profile-ChromeForAgent`。
- **MCP 远程调试**：默认在 `9222` 端口开启 Chrome Remote Debugging。

---

## 使用方法

### 启动应用

直接双击 `ChromeForAgent.app`, 或者复制到应用程序目录中然后启动。

### 验证 MCP 调试接口

应用启动后，可在浏览器或终端中访问调试端点查看 API：

```bash
curl http://localhost:9222/json
```

### 为你的agent 配置MCP

确保在启动MCP的参数中设置了 `--browser-url=http://127.0.0.1:9222`  。

参考文档: https://github.com/ChromeDevTools/chrome-devtools-mcp#configuration

比如 Antigravity 的 MCP 配置:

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

## 图标来源

应用图标来自于 [Dashboard Icons - Chrome DevTools](https://dashboardicons.com/icons/chrome-devtools)。
