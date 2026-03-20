/**
 * Typora 终端插件
 * 功能：在 Typora 中打开系统命令行终端,类似于 VSCode 的终端功能
 * 支持 macOS、Windows 和 Linux 系统
 */

class openTerminal extends BaseCustomPlugin {
    // 插件样式
    style = () => {
        return `
            .terminal-status {
                position: fixed;
                bottom: 20px;
                right: 20px;
                padding: 10px 15px;
                background: var(--bg-color, #f0f0f0);
                border: 1px solid var(--border-color, #ddd);
                border-radius: 5px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
                font-size: 13px;
                z-index: 9999;
                opacity: 0;
                transition: opacity 0.3s;
            }
            .terminal-status.show {
                opacity: 1;
            }
        `
    }

    // 提示信息
    hint = () => "在当前文件目录打开系统终端"

    // 快捷键
    hotkey = () => [this.config.hotkey]

    // 初始化
    init = () => {
        this.platform = this._getPlatform()
    }

    // 主逻辑
    process = () => {
        // 可以在这里添加额外的初始化逻辑
    }

    // 菜单/快捷键触发时的回调函数
    callback = async anchorNode => {
        const filePath = this.utils.getFilePath()
        
        if (!filePath) {
            this._showNotification("请先保存文件后再打开终端", "warning")
            return
        }

        try {
            await this._openTerminal(filePath)
            this._showNotification("终端已打开", "success")
        } catch (error) {
            this._showNotification(`打开终端失败: ${error.message}`, "error")
            console.error("[openTerminal] Error:", error)
        }
    }

    // 获取操作系统平台
    _getPlatform = () => {
        const platform = File ? File.platform : (navigator.platform || navigator.userAgent)
        if (platform.toLowerCase().includes('win')) return 'windows'
        if (platform.toLowerCase().includes('mac')) return 'macos'
        if (platform.toLowerCase().includes('linux')) return 'linux'
        return 'unknown'
    }

    // 打开终端的核心方法
    _openTerminal = async (filePath) => {
        const dirPath = this._getDirectory(filePath)
        
        switch (this.platform) {
            case 'macos':
                await this._openMacOSTerminal(dirPath)
                break
            case 'windows':
                await this._openWindowsTerminal(dirPath)
                break
            case 'linux':
                await this._openLinuxTerminal(dirPath)
                break
            default:
                throw new Error(`不支持的操作系统: ${this.platform}`)
        }
    }

    // 获取文件所在目录
    _getDirectory = (filePath) => {
        // 处理路径分隔符
        const normalizedPath = filePath.replace(/\\/g, '/')
        const lastSlash = normalizedPath.lastIndexOf('/')
        return lastSlash > 0 ? normalizedPath.substring(0, lastSlash) : normalizedPath
    }

    // macOS 打开终端
    _openMacOSTerminal = async (dirPath) => {
        const terminal = this.config.terminal_macos || "Terminal"
        
        // 使用 osascript 执行 AppleScript 打开终端
        const script = `
            tell application "${terminal}"
                activate
                do script "cd '${dirPath}'"
            end tell
        `
        
        const command = `osascript -e '${script.replace(/'/g, "'\"'\"'")}'`
        await this._executeCommand(command)
    }

    // Windows 打开终端
    _openWindowsTerminal = async (dirPath) => {
        const terminal = this.config.terminal_windows || "cmd"
        
        let command
        if (terminal.toLowerCase() === 'powershell') {
            command = `powershell.exe -NoExit -Command "Set-Location '${dirPath}'"`
        } else if (terminal.toLowerCase() === 'wt' || terminal.toLowerCase().includes('windowsterminal')) {
            command = `wt.exe -d "${dirPath}"`
        } else {
            // 默认使用 cmd
            command = `cmd.exe /K "cd /d ${dirPath}"`
        }
        
        await this._executeCommand(command)
    }

    // Linux 打开终端
    _openLinuxTerminal = async (dirPath) => {
        const terminal = this.config.terminal_linux || "gnome-terminal"
        
        const terminalCommands = {
            'gnome-terminal': `gnome-terminal --working-directory="${dirPath}"`,
            'konsole': `konsole --workdir "${dirPath}"`,
            'xfce4-terminal': `xfce4-terminal --working-directory="${dirPath}"`,
            'xterm': `xterm -e "cd '${dirPath}' && $SHELL"`,
            'terminator': `terminator --working-directory="${dirPath}"`
        }
        
        const command = terminalCommands[terminal] || `xterm -e "cd '${dirPath}' && $SHELL"`
        await this._executeCommand(command)
    }

    // 执行系统命令
    _executeCommand = (command) => {
        return new Promise((resolve, reject) => {
            try {
                // Typora 提供的文件操作接口
                if (File && File.execute) {
                    File.execute(command, (result, error) => {
                        if (error) {
                            reject(new Error(error))
                        } else {
                            resolve(result)
                        }
                    })
                } else if (typeof require !== 'undefined') {
                    // 备用方案：使用 Node.js 的 child_process
                    const { exec } = require('child_process')
                    exec(command, (error, stdout, stderr) => {
                        if (error) {
                            reject(new Error(stderr || error.message))
                        } else {
                            resolve(stdout)
                        }
                    })
                } else {
                    reject(new Error("无法执行系统命令"))
                }
            } catch (error) {
                reject(error)
            }
        })
    }

    // 显示通知
    _showNotification = (message, type = "info") => {
        if (this.utils.notification) {
            const icons = {
                success: "✓",
                warning: "⚠",
                error: "✗",
                info: "ℹ"
            }
            this.utils.notification.show(`${icons[type]} ${message}`, type === "error" ? 3000 : 2000)
        } else {
            console.log(`[openTerminal][${type}] ${message}`)
        }
    }
}

module.exports = { plugin: openTerminal }
