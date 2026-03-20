# 快速开始指南

## 一分钟快速安装

### macOS / Linux

```bash
# 1. 下载插件
git clone https://github.com/your-username/typora-terminal-plugin.git
cd typora-terminal-plugin

# 2. 运行安装脚本
chmod +x install.sh
./install.sh

# 3. 重启 Typora
```

### Windows

```powershell
# 1. 下载插件 (使用 PowerShell)
git clone https://github.com/your-username/typora-terminal-plugin.git
cd typora-terminal-plugin

# 2. 手动复制文件
# 复制 openTerminal.js 到 %APPDATA%\Typora\plugins\custom\plugins\
# 复制 custom_plugin.user.toml 配置到 %APPDATA%\Typora\plugins\global\settings\

# 3. 重启 Typora
```

## 使用示例

### 场景 1: 编辑 Markdown 文档时快速打开终端

1. 在 Typora 中打开你的 Markdown 项目文档
2. 按下 `Ctrl + \`` 或右键选择 "打开终端"
3. 终端自动在当前文件目录打开
4. 执行 Git 命令、运行脚本等操作

**示例工作流:**

```bash
# 终端自动定位到文件目录
~/projects/my-blog/posts $ 

# 执行 Git 操作
~/projects/my-blog/posts $ git status
On branch main
Changes not staged for commit:
  modified:   2026-03-20-tutorial.md

# 运行构建脚本
~/projects/my-blog/posts $ npm run build
```

### 场景 2: 使用 iTerm2 (macOS)

修改配置文件:

```toml
# custom_plugin.user.toml
[openTerminal]
terminal_macos = "iTerm"
```

### 场景 3: 使用 Windows Terminal

修改配置文件:

```toml
# custom_plugin.user.toml
[openTerminal]
terminal_windows = "wt"
```

### 场景 4: 自定义快捷键

修改配置文件:

```toml
# custom_plugin.user.toml
[openTerminal]
hotkey = "ctrl+shift+t"  # 改为 Ctrl+Shift+T
```

## 配置模板

### 完整配置示例

```toml
[openTerminal]
name = "打开终端"
enable = true
hide = false
order = 100
hotkey = "ctrl+`"

# macOS 配置
terminal_macos = "Terminal"  # 可选: iTerm, Warp, Alacritty, kitty

# Windows 配置
terminal_windows = "cmd"     # 可选: powershell, wt

# Linux 配置
terminal_linux = "gnome-terminal"  # 可选: konsole, xfce4-terminal, terminator

# 通知设置
show_notification = true
notification_duration = 2000
```

### 仅 macOS 配置

```toml
[openTerminal]
name = "打开终端"
enable = true
hotkey = "ctrl+`"
terminal_macos = "iTerm"
```

### 仅 Windows 配置

```toml
[openTerminal]
name = "打开终端"
enable = true
hotkey = "ctrl+`"
terminal_windows = "wt"
```

## 故障排除

### 问题: 安装后右键菜单没有出现

**解决方案:**

1. 确认 typora_plugin 已正确安装
   - 右键菜单中应该有 "常用插件" 菜单项
   
2. 检查文件路径
   ```bash
   # macOS/Linux
   ls -la ~/Library/Application\ Support/abnerworks.Typora/plugins/custom/plugins/openTerminal.js
   
   # Windows
   dir %APPDATA%\Typora\plugins\custom\plugins\openTerminal.js
   ```

3. 检查配置文件
   ```bash
   # macOS/Linux
   cat ~/Library/Application\ Support/abnerworks.Typora/plugins/global/settings/custom_plugin.user.toml
   
   # Windows
   type %APPDATA%\Typora\plugins\global\settings\custom_plugin.user.toml
   ```

### 问题: 点击后没有反应

**解决方案:**

1. 确保文件已保存
2. 检查 Typora 控制台日志
   - macOS: `View` → `Toggle Developer Tools`
   - Windows/Linux: `Help` → `Toggle Developer Tools`
3. 检查终端应用是否已安装

### 问题: 快捷键不生效

**解决方案:**

1. 检查快捷键是否与其他插件冲突
2. 尝试更换快捷键组合
3. 确保配置文件中 `enable = true`

## 高级用法

### 配合 Shell 别名使用

在终端配置文件中添加别名:

```bash
# ~/.bashrc 或 ~/.zshrc
alias typora='open -a "Typora"'
```

这样可以在终端中快速打开 Typora:

```bash
~/projects $ typora README.md
```

### 结合 Git 工作流

1. 在 Typora 中编辑 README.md
2. 按 `Ctrl + \`` 打开终端
3. 执行 Git 操作:
   ```bash
   git add README.md
   git commit -m "Update README"
   git push
   ```

### 集成到开发流程

**示例: Hexo 博客开发**

```bash
# 1. 在 Typora 中编写博客文章
# 2. 打开终端执行预览
hexo server

# 3. 生成静态文件
hexo generate

# 4. 部署
hexo deploy
```

## 推荐配置

### 开发者推荐配置

```toml
[openTerminal]
name = "打开终端"
enable = true
hotkey = "ctrl+`"

# macOS 使用 iTerm2
terminal_macos = "iTerm"

# Windows 使用 Windows Terminal
terminal_windows = "wt"

# Linux 使用 Terminator
terminal_linux = "terminator"

show_notification = true
```

### 写作者推荐配置

```toml
[openTerminal]
name = "打开终端"
enable = true
hotkey = "ctrl+alt+t"

# 使用系统默认终端
terminal_macos = "Terminal"
terminal_windows = "cmd"
terminal_linux = "gnome-terminal"

show_notification = false  # 减少干扰
```

## 更多资源

- [完整文档](./README.md)
- [问题反馈](https://github.com/your-username/typora-terminal-plugin/issues)
- [typora_plugin 项目](https://github.com/obgnail/typora_plugin)

---

💡 **提示**: 遇到问题? 先查看 [常见问题](./README.md#常见问题) 部分!
