# Typora 终端插件

> 在 Typora 中一键打开系统命令行终端,类似 VSCode 的终端功能

## 功能特性

- ✅ **跨平台支持** - 支持 macOS、Windows 和 Linux 系统
- ✅ **智能目录定位** - 自动在当前编辑文件所在目录打开终端
- ✅ **多种终端选择** - 支持自定义选择不同的终端应用
- ✅ **快捷键支持** - 可自定义快捷键快速打开终端
- ✅ **右键菜单集成** - 在 Typora 右键菜单中快速访问

## 效果演示

### macOS 效果
![macOS Terminal](./screenshots/macos-terminal.png)

### Windows 效果
![Windows Terminal](./screenshots/windows-terminal.png)

### Linux 效果
![Linux Terminal](./screenshots/linux-terminal.png)

## 前置要求

在安装本插件前,你需要先安装 [typora_plugin](https://github.com/obgnail/typora_plugin) 插件系统。

### 安装 typora_plugin

1. 访问 [typora_plugin 项目主页](https://github.com/obgnail/typora_plugin)
2. 按照项目 README 中的安装说明进行安装
3. 重启 Typora,确保右键菜单中出现"常用插件"菜单项

## 安装步骤

### 方法一:手动安装(推荐)

1. **下载插件文件**
   ```bash
   # 下载本插件项目
   git clone https://github.com/your-username/typora-terminal-plugin.git
   # 或直接下载 ZIP 压缩包
   ```

2. **复制插件文件**
   
   将 `openTerminal.js` 文件复制到 Typora 插件目录:
   ```bash
   # macOS/Linux
   cp openTerminal.js ~/Library/Application\ Support/abnerworks.Typora/plugins/custom/
   
   # Windows
   copy openTerminal.js %APPDATA%\Typora\plugins\custom\
   ```

3. **配置插件**
   
   编辑 `custom_plugin.user.toml` 配置文件(位于 Typora 插件配置目录):
   ```bash
   # macOS/Linux
   vi ~/Library/Application\ Support/abnerworks.Typora/plugins/global/settings/custom_plugin.user.toml
   
   # Windows
   notepad %APPDATA%\Typora\plugins\global\settings\custom_plugin.user.toml
   ```
   
   添加以下配置:
   ```toml
   [openTerminal]
   name = "打开终端"
   enable = true
   hide = false
   order = 100
   hotkey = "ctrl+`"
   terminal_macos = "Terminal"
   terminal_windows = "cmd"
   terminal_linux = "gnome-terminal"
   show_notification = true
   notification_duration = 2000
   ```

4. **重启 Typora**
   
   关闭并重新打开 Typora,使插件生效

### 方法二:使用脚本安装

```bash
# 运行安装脚本
./install.sh
```

## 使用方法

### 方法一:右键菜单

1. 在 Typora 中打开或编辑一个 Markdown 文件
2. 在编辑区域点击鼠标右键
3. 选择 **"常用插件" → "打开终端"**
4. 终端将在当前文件所在目录自动打开

### 方法二:快捷键

1. 确保 Typora 窗口处于活动状态
2. 按下快捷键 `Ctrl + `` (默认配置,可自定义)
3. 终端将在当前文件所在目录自动打开

## 配置说明

### 基础配置

| 配置项 | 说明 | 默认值 | 可选值 |
|--------|------|--------|--------|
| `name` | 菜单显示名称 | "打开终端" | 任意字符串 |
| `enable` | 是否启用插件 | `true` | `true` / `false` |
| `hide` | 是否隐藏菜单项 | `false` | `true` / `false` |
| `order` | 菜单排序权重 | `100` | 数字(越大越靠后) |
| `hotkey` | 快捷键 | `"ctrl+\`"` | 快捷键字符串 |

### 终端选择配置

#### macOS 终端选项

| 配置值 | 说明 | 备注 |
|--------|------|------|
| `Terminal` | macOS 默认终端 | ✅ 推荐 |
| `iTerm` | iTerm2 终端 | 需提前安装 iTerm2 |
| `Warp` | Warp 终端 | 需提前安装 Warp |
| `Alacritty` | Alacritty 终端 | 需提前安装 Alacritty |
| `kitty` | Kitty 终端 | 需提前安装 Kitty |

配置示例:
```toml
terminal_macos = "iTerm"  # 使用 iTerm2
```

#### Windows 终端选项

| 配置值 | 说明 | 备注 |
|--------|------|------|
| `cmd` | 命令提示符 | ✅ 系统默认 |
| `powershell` | PowerShell | 系统自带 |
| `wt` | Windows Terminal | 需安装 Windows Terminal |

配置示例:
```toml
terminal_windows = "wt"  # 使用 Windows Terminal
```

#### Linux 终端选项

| 配置值 | 说明 | 备注 |
|--------|------|------|
| `gnome-terminal` | GNOME 终端 | ✅ Ubuntu 等默认 |
| `konsole` | KDE 终端 | KDE 桌面环境 |
| `xfce4-terminal` | XFCE 终端 | XFCE 桌面环境 |
| `terminator` | Terminator 终端 | 需提前安装 |
| `xterm` | XTerm 终端 | 基础终端 |

配置示例:
```toml
terminal_linux = "konsole"  # 使用 Konsole
```

### 高级配置

```toml
# 是否显示操作通知
show_notification = true

# 通知显示时长(毫秒)
notification_duration = 2000
```

## 常见问题

### Q1: 点击菜单后没有反应?

**可能原因:**
- 当前文件未保存
- 文件路径包含特殊字符

**解决方案:**
1. 先保存当前文件(`Cmd/Ctrl + S`)
2. 尝试将文件保存到路径不包含特殊字符的目录

### Q2: 提示"无法执行系统命令"?

**可能原因:**
- Typora 权限不足
- 终端应用未安装

**解决方案:**
1. macOS: 在"系统偏好设置 → 安全性与隐私"中允许 Typora 控制电脑
2. 确认配置文件中指定的终端应用已正确安装

### Q3: 如何修改快捷键?

编辑配置文件中的 `hotkey` 字段:

```toml
# 示例: 改为 Ctrl+Shift+T
hotkey = "ctrl+shift+t"

# 示例: 改为 Alt+T
hotkey = "alt+t"
```

### Q4: 如何在多个终端之间切换?

修改配置文件中对应系统的终端配置:

```toml
# macOS 使用 iTerm2
terminal_macos = "iTerm"

# Windows 使用 Windows Terminal
terminal_windows = "wt"

# Linux 使用 Konsole
terminal_linux = "konsole"
```

### Q5: 支持哪些操作系统?

| 操作系统 | 支持状态 | 备注 |
|---------|---------|------|
| macOS | ✅ 完全支持 | 10.15+ |
| Windows | ✅ 完全支持 | Windows 10+ |
| Linux | ✅ 完全支持 | 主流发行版 |

## 开发相关

### 项目结构

```
typora-terminal-plugin/
├── openTerminal.js           # 插件主文件
├── custom_plugin.user.toml   # 配置文件示例
├── README.md                 # 说明文档
├── install.sh               # 安装脚本
└── screenshots/             # 截图目录
    ├── macos-terminal.png
    ├── windows-terminal.png
    └── linux-terminal.png
```

### 技术栈

- **插件系统**: typora_plugin (BaseCustomPlugin)
- **支持的 API**: 
  - `this.utils.getFilePath()` - 获取当前文件路径
  - `this.utils.notification.show()` - 显示通知
  - `File.execute()` - 执行系统命令

### 贡献指南

欢迎提交 Issue 和 Pull Request!

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

## 更新日志

### v1.0.0 (2026-03-20)
- ✨ 首次发布
- ✅ 支持跨平台(macOS/Windows/Linux)
- ✅ 支持多种终端应用
- ✅ 快捷键和右键菜单支持

## 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

## 致谢

- [typora_plugin](https://github.com/obgnail/typora_plugin) - 强大的 Typora 插件系统
- [Typora](https://typora.io/) - 优秀的 Markdown 编辑器

## 联系方式

- 作者: Your Name
- Email: your.email@example.com
- GitHub: [@your-username](https://github.com/your-username)

---

⭐ 如果这个项目对你有帮助,欢迎给个 Star!
