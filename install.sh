#!/usr/bin/env sh
# Codex 中文 Skills 包一键安装脚本 (macOS / Linux)
set -e

REPO_URL="https://github.com/wht0224/codex-chinese-skills.git"
TMP_DIR="$(mktemp -d)"

echo "==> 克隆 codex-chinese-skills ..."
git clone --depth 1 "$REPO_URL" "$TMP_DIR/codex-chinese-skills"

SKILLS_SRC="$TMP_DIR/codex-chinese-skills/.codex/skills"
DEST_DIR="${CODEX_SKILLS_DIR:-$HOME/.codex/skills}"

echo "==> 安装到 $DEST_DIR"
mkdir -p "$DEST_DIR"
for skill_dir in "$SKILLS_SRC"/*/; do
  name="$(basename "$skill_dir")"
  if [ -d "$DEST_DIR/$name" ]; then
    echo "    - $name (已存在，跳过；如需覆盖请先手动删除 $DEST_DIR/$name)"
  else
    cp -r "$skill_dir" "$DEST_DIR/$name"
    echo "    - $name ✓"
  fi
done

rm -rf "$TMP_DIR"
echo ""
echo "完成！请重启 Codex 或新开会话以加载 skills。"
