#!/usr/bin/env bash
# MkDocs 构建入口。
# 背景：.venv 从旧路径复制而来，bin/ 下脚本的 shebang 失效，
# 因此用 PYTHONPATH 直接指向 site-packages 调用，不修改 .venv。
#
# build 采用「先构建到临时目录，再同步回 site/」的方式：
#  - 避免 mkdocs 默认清空 site/ 触发批量删除保护
#  - 保证每次都是完整、干净的产物（--dirty 会漏掉未变化页面的模板更新）
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

SP="$ROOT/.venv/lib/python3.14/site-packages"
PY="/usr/local/bin/python3"
TMP="site_build_tmp"

if [ ! -d "$SP" ]; then
  echo "找不到 site-packages：$SP" >&2
  exit 1
fi

export PYTHONPATH="$SP${PYTHONPATH:+:$PYTHONPATH}"

case "${1:-build}" in
  build)
    "$PY" -m mkdocs build --site-dir "$TMP" --strict
    mkdir -p site
    cp -R "$TMP/." site/
    echo "构建完成 → $ROOT/site"
    ;;
  serve)
    # 预览用 mkdocs 自带 serve，监听本地回环
    "$PY" -m mkdocs serve --dev-addr 127.0.0.1:8000
    ;;
  check)
    "$PY" -m mkdocs build --site-dir "$TMP" --strict
    echo "严格校验通过（产物在 ${TMP}）"
    ;;
  *)
    echo "用法：$0 [build|serve|check]" >&2
    exit 2
    ;;
esac
