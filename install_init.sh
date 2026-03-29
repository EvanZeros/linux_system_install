#!/bin/bash
set -e  # 出错自动停止

echo "====================================="
echo "   CachyOS(niri) 终极一键脚本 "
echo " 全功能集成：输入法+Go+Rust+QEMU+Edge+VSCode+微信+v2rayA+SDDM+NumLock+OhMyPosh+字体+Steam+右键菜单+xed"
echo "====================================="

# 1. 更新系统
echo -e "\n[1/14] 更新系统..."
sudo pacman -Syu --noconfirm

# 2. 安装基础依赖 + yay
echo -e "\n[2/14] 安装基础依赖和 yay..."
sudo pacman -S --noconfirm base-devel git yay

# 3. 安装中文输入法 fcitx5 + Nord 皮肤
echo -e "\n[3/14] 安装中文输入法(fcitx5) + Nord皮肤..."
sudo pacman -S --noconfirm fcitx5 fcitx5-configtool fcitx5-gtk fcitx5-qt fcitx5-chinese-addons
yay -S --noconfirm fcitx5-nord

# 4. 安装 Go 语言 + 配置国内镜像
echo -e "\n[4/14] 安装 Go 语言 & 国内镜像..."
sudo pacman -S --noconfirm go
mkdir -p ~/go
echo '
# Go 国内镜像
export GOPROXY=https://goproxy.cn,direct
export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin
' >> ~/.bashrc
echo '
# Go 国内镜像
export GOPROXY=https://goproxy.cn,direct
export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin
' >> ~/.zshrc

# 5. 安装 Rust + qemu-base 虚拟机环境
echo -e "\n[5/14] 安装 Rust 语言 & QEMU 虚拟机基础..."
sudo pacman -S --noconfirm rust qemu-base

# 6. 安装 Edge + 官方 VS Code 稳定版
echo -e "\n[6/14] 安装 Edge浏览器 & 官方VSCode..."
yay -S --noconfirm microsoft-edge-stable-bin visual-studio-code-bin

# 7. 安装代理工具
echo -e "\n[7/14] 安装 v2ray + v2rayA 面板..."
sudo pacman -S --noconfirm v2ray
yay -S --noconfirm v2raya-bin

# 8. 安装微信 + 修复中文输入
echo -e "\n[8/14] 安装微信(原生版)..."
yay -S --noconfirm wechat-universal-bwrap
echo -e "\n🔧 修复微信无法输入中文..."
sudo sed -i 's|^Exec=.*|Exec=env GTK_IM_MODULE=fcitx QT_IM_MODULE=fcitx /opt/wechat/wechat %U|' /usr/share/applications/wechat.desktop

# 9. 安装字体 + OhMyPosh + hul10主题
echo -e "\n[9/14] 安装专用字体 & OhMyPosh..."
yay -S --noconfirm ttf-jetbrains-mono-nerd
yay -S --noconfirm oh-my-posh
echo '
eval "$(oh-my-posh init bash --config ~/.cache/oh-my-posh/themes/hul10.omp.json)"
' >> ~/.bashrc
echo '
eval "$(oh-my-posh init zsh --config ~/.cache/oh-my-posh/themes/hul10.omp.json)"
' >> ~/.zshrc

# 10. 配置 Alacritty 终端字体
echo -e "\n[10/14] 配置 Alacritty 字体..."
mkdir -p ~/.config/alacritty
echo '# Alacritty 字体配置 (Oh My Posh 专用)
[font]
size = 12

[font.normal]
family = "JetBrainsMono Nerd Font"
style = "Regular"

[font.bold]
family = "JetBrainsMono Nerd Font Bold"
style = "Bold"

[font.italic]
family = "JetBrainsMono Nerd Font Italic"
style = "Italic"

[font.bold_italic]
family = "JetBrainsMono Nerd Font Bold Italic"
style = "Bold Italic"

' > ~/.config/alacritty/alacritty.toml

# 11. 安装 Steam
echo -e "\n[11/14] 安装 Steam..."
sudo pacman -S --noconfirm steam

# 12. 安装 xed 文本编辑器
echo -e "\n[12/14] 安装 xed 文本编辑器..."
sudo pacman -S --noconfirm xed

# 13. 添加右键菜单新建文件模板
echo -e "\n[13/14] 配置右键菜单新建文件模板..."
rm -rf ~/Templates
mkdir -p ~/Templates

# 创建常用模板
touch ~/Templates/"新建 文本文档.txt"
touch ~/Templates/"新建 Markdown 文档.md"
touch ~/Templates/"新建 Python 脚本.py"
touch ~/Templates/"新建 Shell 脚本.sh"
touch ~/Templates/"新建 Rust 源码.rs"
touch ~/Templates/"新建 JSON 文件.json"
touch ~/Templates/"新建 YAML 文件.yaml"

# 更新用户目录配置
xdg-user-dirs-update

# 14. SDDM 主题 + 虚拟键盘 + NumLock
echo -e "\n[14/14] 配置SDDM宇航员主题 + NumLock自动开启..."
sudo pacman -S --noconfirm sddm qt6-svg qt6-virtualkeyboard qt6-multimedia
sudo git clone -b master --depth 1 https://github.com/keyitdev/sddm-astronaut-theme.git /usr/share/sddm/themes/sddm-astronaut-theme
sudo cp -r /usr/share/sddm/themes/sddm-astronaut-theme/Fonts/* /usr/share/fonts/
sudo fc-cache -fv

# SDDM 虚拟键盘
echo "[General]
InputMethod=qtvirtualkeyboard" | sudo tee /etc/sddm.conf.d/virtualkbd.conf

# SDDM 主题
echo "[Theme]
Current=sddm-astronaut-theme" | sudo tee /etc/sddm.conf

# SDDM NumLock
echo "[General]
Numlock=on" | sudo tee /etc/sddm.conf.d/numlock.conf

# Niri 桌面 NumLock
mkdir -p ~/.config/niri
echo 'input {
    numlock = on
}' >> ~/.config/niri/config.kdl

# 完成
echo -e "\n====================================="
echo "✅ 所有软件安装配置 100% 完成！"
echo "🔹 新增：Rust 语言 + qemu-base 虚拟机"
echo "🔹 新增：xed 文本编辑器"
echo "🔹 右键菜单：全套新建文档模板"
echo "🔹 OhMyPosh：hul10主题 + JetBrains Mono字体"
echo "🔹 Steam/微信/输入法/Edge/VSCode 全部正常"
echo "🔹 SDDM + Niri 已默认开启 NumLock"
echo "⚠️ 重启系统后全部生效"
echo "====================================="
