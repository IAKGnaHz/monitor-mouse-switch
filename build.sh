#!/bin/bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MODULE_CACHE="$SCRIPT_DIR/.cache"
mkdir -p "$MODULE_CACHE"
swiftc -module-cache-path "$MODULE_CACHE" "$SCRIPT_DIR/ToggleMouseDisplay.swift" -o "$SCRIPT_DIR/toggle-mouse"
echo "已生成可执行文件: $SCRIPT_DIR/toggle-mouse"
