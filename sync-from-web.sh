#!/bin/bash
# 本地发布同步：www/ 已是唯一权威源，不再从任何外部项目复制文件
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

if [ ! -f "www/index.html" ]; then
  echo "错误: www/index.html 缺失，禁止同步（请检查唯一源）"
  exit 1
fi

echo "同步 Capacitor 工程（www/ → ios/App/App/public）..."
npx cap sync ios
echo "同步完成。下一步: npx cap open ios"
