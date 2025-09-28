# Monitor Mouse Switch

Monitor Mouse Switch 是一个轻量级的 Swift 工具，帮助你在两个（或更多）macOS 显示器之间切换时保持鼠标位置一致。触发后，指针会移动到下一块显示器的相对同一位置。

## 功能特点
- 适配多显示器环境：即使接了多块屏幕，也会循环切换。
- 位置保持：根据当前屏幕的相对坐标计算目标位置，鼠标不会乱跳。
- 自带 Hammerspoon 热键示例，开箱即用。

## 环境要求
- macOS 12 及以上。
- 已安装 Xcode Command Line Tools（提供 `swiftc` 编译器）。
- 可选：安装 [Hammerspoon](https://www.hammerspoon.org/) 以便绑定全局快捷键。

## 构建步骤
```bash
cd monitor_mouse_switch
./build.sh
```

如果遇到 `ModuleCache` 权限报错，可手动指定缓存路径：
```bash
SWIFT_MODULE_CACHE_PATH="$PWD/.cache" swiftc ToggleMouseDisplay.swift -o toggle-mouse
```

## 辅助功能权限
macOS 默认不允许程序移动鼠标，需要先授权：
```bash
./toggle-mouse
```
首次运行时，系统会提示前往 **系统设置 → 隐私与安全 → 辅助功能**，将 `toggle-mouse` 加入允许列表。

## Hammerspoon 快捷键
1. 安装并启动 Hammerspoon（`brew install --cask hammerspoon`）。
2. 拷贝示例配置：
   ```bash
   mkdir -p ~/.hammerspoon
   cp hammerspoon/init.lua ~/.hammerspoon/init.lua
   ```
3. 将编译好的 `toggle-mouse` 放到 Hammerspoon 能访问的路径，例如：
   ```bash
   cp toggle-mouse ~/.hammerspoon/toggle-mouse
   ```
4. 在菜单栏点勺子图标选择 **Reload Config**（或按 `⌘⌃⌥R`）。

默认快捷键为 `ctrl + alt + cmd + m`。如需修改，可编辑 `~/.hammerspoon/init.lua` 里的 `hotkeyMods` 或 `hotkeyKey`。

## Automator 服务（可选）
如果更喜欢 macOS 自带的服务，可以创建一个 Automator 快捷操作：
1. 打开 **Automator.app**，选择 **快速操作**。
2. 将 *工作流程接收* 设置为 **任何应用中的无输入**。
3. 添加一个 **运行 Shell 脚本**，内容为：
   ```bash
   /path/to/monitor_mouse_switch/toggle-mouse
   ```
4. 保存（例如命名为 “Toggle Mouse Display”）。
5. 前往 **系统设置 → 键盘 → 键盘快捷键 → 服务** 绑定快捷键。

## 发布许可证
本项目基于 MIT License 开源，详情见 [LICENSE](./LICENSE)。
