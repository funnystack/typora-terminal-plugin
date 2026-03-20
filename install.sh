#!/bin/bash

# ============================================
# Typora 终端插件安装脚本
# ============================================

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印函数
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# 检测操作系统
detect_os() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo "macos"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        echo "linux"
    elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
        echo "windows"
    else
        echo "unknown"
    fi
}

# 获取 Typora 插件目录
get_plugin_dir() {
    local os=$1
    case $os in
        "macos")
            echo "$HOME/Library/Application Support/abnerworks.Typora/plugins"
            ;;
        "linux")
            echo "$HOME/.config/Typora/plugins"
            ;;
        "windows")
            echo "$APPDATA/Typora/plugins"
            ;;
        *)
            echo ""
            ;;
    esac
}

# 主安装流程
main() {
    print_info "开始安装 Typora 终端插件..."
    echo ""

    # 检测操作系统
    OS=$(detect_os)
    print_info "检测到操作系统: $OS"

    if [[ "$OS" == "unknown" ]]; then
        print_error "不支持的操作系统"
        exit 1
    fi

    # 获取插件目录
    PLUGIN_DIR=$(get_plugin_dir "$OS")
    
    if [[ -z "$PLUGIN_DIR" ]]; then
        print_error "无法确定 Typora 插件目录"
        exit 1
    fi

    print_info "Typora 插件目录: $PLUGIN_DIR"

    # 检查 typora_plugin 是否已安装
    if [[ ! -d "$PLUGIN_DIR" ]]; then
        print_error "未检测到 typora_plugin 插件系统"
        print_info "请先安装 typora_plugin: https://github.com/obgnail/typora_plugin"
        exit 1
    fi

    # 创建必要的目录
    CUSTOM_DIR="$PLUGIN_DIR/custom"
    SETTINGS_DIR="$PLUGIN_DIR/global/settings"
    PLUGINS_DIR="$CUSTOM_DIR/plugins"

    print_info "创建插件目录..."
    mkdir -p "$PLUGINS_DIR"
    mkdir -p "$SETTINGS_DIR"

    # 复制插件文件
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    
    if [[ -f "$SCRIPT_DIR/openTerminal.js" ]]; then
        print_info "复制插件文件..."
        cp "$SCRIPT_DIR/openTerminal.js" "$PLUGINS_DIR/"
        print_success "插件文件已复制到: $PLUGINS_DIR/openTerminal.js"
    else
        print_error "找不到插件文件: openTerminal.js"
        exit 1
    fi

    # 处理配置文件
    CONFIG_FILE="$SETTINGS_DIR/custom_plugin.user.toml"
    
    if [[ -f "$CONFIG_FILE" ]]; then
        print_warning "配置文件已存在: $CONFIG_FILE"
        
        # 检查是否已包含 openTerminal 配置
        if grep -q "\[openTerminal\]" "$CONFIG_FILE"; then
            print_warning "配置文件中已存在 [openTerminal] 配置"
            read -p "是否覆盖现有配置? (y/n): " -n 1 -r
            echo
            if [[ ! $REPLY =~ ^[Yy]$ ]]; then
                print_info "跳过配置文件更新"
            else
                # 备份现有配置
                cp "$CONFIG_FILE" "$CONFIG_FILE.backup.$(date +%Y%m%d%H%M%S)"
                print_info "已备份现有配置文件"
                
                # 删除旧的 openTerminal 配置
                sed -i.tmp '/\[openTerminal\]/,/^$/d' "$CONFIG_FILE" 2>/dev/null || true
                rm -f "$CONFIG_FILE.tmp"
            fi
        fi
        
        # 追加新配置
        print_info "追加插件配置..."
        cat >> "$CONFIG_FILE" << 'EOF'

# ============================================
# Typora 终端插件配置
# ============================================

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

EOF
    else
        print_info "创建配置文件..."
        cp "$SCRIPT_DIR/custom_plugin.user.toml" "$CONFIG_FILE"
        print_success "配置文件已创建: $CONFIG_FILE"
    fi

    # 设置文件权限 (仅 Unix 系统)
    if [[ "$OS" != "windows" ]]; then
        print_info "设置文件权限..."
        chmod 644 "$PLUGINS_DIR/openTerminal.js"
        chmod 644 "$CONFIG_FILE"
    fi

    echo ""
    print_success "✨ 安装完成!"
    echo ""
    print_info "使用方法:"
    echo "  1. 重启 Typora"
    echo "  2. 在编辑区域点击右键"
    echo "  3. 选择 '常用插件' → '打开终端'"
    echo ""
    print_info "或使用快捷键: Ctrl + \` (可自定义)"
    echo ""
    print_info "配置文件位置: $CONFIG_FILE"
    print_info "插件文件位置: $PLUGINS_DIR/openTerminal.js"
    echo ""
    print_success "感谢使用 Typora 终端插件!"
}

# 执行主函数
main
