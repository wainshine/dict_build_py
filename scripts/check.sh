#!/usr/bin/env bash
# scripts/check.sh — dict_build_py 本地门禁（TST-14）
#
# 用法：
#   bash scripts/check.sh              # 全量门禁（与 CI 对齐）
#   bash scripts/check.sh -k pmi       # 额外参数透传给 pytest
#
# 步骤：pytest 全量 → CLI 冒烟（python -m dict_build --help）。
# 任一步失败立即以非 0 退出；不修改业务数据，只跑只读检查。

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

# 优先 python3（CI/Linux/macOS）；Windows Git Bash 通常只有 python
if command -v python3 >/dev/null 2>&1; then
    PY=python3
elif command -v python >/dev/null 2>&1; then
    PY=python
else
    echo "FAIL: 未找到 Python 解释器（python3 / python）" >&2
    exit 127
fi

echo "==> Python: $($PY --version 2>&1)"

echo "==> [1/2] pytest tests/ -q"
"$PY" -m pytest tests/ -q "$@"

echo "==> [2/2] CLI 冒烟: python -m dict_build --help"
"$PY" -m dict_build --help >/dev/null

echo "==> OK: 本地门禁通过"
