#!/usr/bin/env bash
set -euo pipefail

REPO="${NONO_V5_RELEASE_REPO:-Fbin2333/nono-v5}"
TAG="${NONO_V5_VERSION:-v5.0.0}"
INSTALL_DIR="${NONO_V5_INSTALL_DIR:-$HOME/.local/bin}"

OS="$(uname -s)"
ARCH="$(uname -m)"

if [ "$OS" != "Darwin" ]; then
  echo "❌ 当前一键包仅支持 macOS（检测到: $OS）"
  exit 1
fi

case "$ARCH" in
  arm64) BIN_NAME="nono-v5-darwin-arm64" ;;
  x86_64) BIN_NAME="nono-v5-darwin-x64" ;;
  *)
    echo "❌ 暂不支持的架构: $ARCH"
    exit 1
    ;;
esac

URL="https://github.com/${REPO}/releases/download/${TAG}/${BIN_NAME}"
mkdir -p "$INSTALL_DIR"
TARGET="${INSTALL_DIR}/nono-v5"
TMP_FILE="${TARGET}.tmp.$$"

echo "⏳ 正在下载 NONO V5 电脑助手 (${TAG} / ${ARCH})..."
curl -fL --progress-bar "$URL" -o "$TMP_FILE"
chmod +x "$TMP_FILE"
mv -f "$TMP_FILE" "$TARGET"

# Ensure ~/.local/bin is in PATH for zsh/bash
for RC in "$HOME/.zshrc" "$HOME/.bashrc"; do
  if [ -f "$RC" ] && ! grep -q '\.local/bin' "$RC"; then
    printf '\nexport PATH="$HOME/.local/bin:$PATH"\n' >> "$RC"
  fi
done
export PATH="$INSTALL_DIR:$PATH"

echo ""
echo "✅ NONO V5 电脑助手已安装到: $TARGET"
echo "👉 正在启动并生成手机配对二维码（按 Ctrl+C 可退出；运行 nono-v5 install 可设为开机后台常驻）..."
echo ""
exec "$TARGET" start
