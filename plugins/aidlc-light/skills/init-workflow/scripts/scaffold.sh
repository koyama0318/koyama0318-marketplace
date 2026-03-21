#!/bin/bash
set -euo pipefail

# Usage: scaffold.sh <project_root> <skill_dir> [--reset | --diff]
# - --reset: 既存の .aidlc-light/ を削除して再作成
# - --diff:  不足分だけ追加（デフォルト）

PROJECT_ROOT="${1:?Usage: scaffold.sh <project_root> <skill_dir> [--reset|--diff]}"
SKILL_DIR="${2:?Usage: scaffold.sh <project_root> <skill_dir> [--reset|--diff]}"
MODE="${3:---diff}"

CONFIG="${SKILL_DIR}/assets/config.json"
ASSETS_DIR="${SKILL_DIR}/assets"

if [ ! -f "$CONFIG" ]; then
  echo "ERROR: config.json not found at ${CONFIG}" >&2
  exit 1
fi

ROOT_DIR=$(python3 -c "import json; print(json.load(open('${CONFIG}'))['root'])")
TARGET="${PROJECT_ROOT}/${ROOT_DIR}"

# --reset モード: 既存ディレクトリを削除
if [ "$MODE" = "--reset" ] && [ -d "$TARGET" ]; then
  rm -rf "$TARGET"
  echo "RESET: ${TARGET} を削除しました"
fi

# ディレクトリ作成
DIRS=$(python3 -c "
import json
cfg = json.load(open('${CONFIG}'))
for d in cfg['directories']:
    print(d)
")

for dir in $DIRS; do
  dirpath="${TARGET}/${dir}"
  if [ ! -d "$dirpath" ]; then
    mkdir -p "$dirpath"
    echo "CREATE_DIR: ${dir}"
  else
    echo "SKIP_DIR: ${dir}"
  fi
done

# テンプレートファイル配置
FILES=$(python3 -c "
import json
cfg = json.load(open('${CONFIG}'))
for f in cfg['files']:
    print(f['path'] + '|' + f['template'])
")

for entry in $FILES; do
  dir="${entry%%|*}"
  tmpl="${entry##*|}"
  filepath="${TARGET}/${dir}/${tmpl}"
  template="${ASSETS_DIR}/${tmpl}"

  if [ "$MODE" = "--diff" ] && [ -f "$filepath" ]; then
    echo "SKIP_FILE: ${dir}/${tmpl}"
  else
    cp "$template" "$filepath"
    echo "CREATE_FILE: ${dir}/${tmpl}"
  fi
done

# 空ディレクトリに .gitkeep 配置（テンプレート配置後に実行）
find "$TARGET" -type d -empty -exec touch {}/.gitkeep \;

echo ""
echo "=== scaffold 完了 ==="
echo "ディレクトリ構成:"
find "$TARGET" -not -path '*/.git/*' | sort | head -30
