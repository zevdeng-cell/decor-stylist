#!/usr/bin/env bash
# decor-stylist 跨平台安装脚本（Qoder / Codex / Claude Code）
# 用法: ./install.sh [--codex|--claude|--qoder|--project|--all] [--lang en|zh] [--backup]
# 默认 --all 直接覆盖安装；--lang 选择主指令语言（en=英文 SKILL.md 默认 / zh=中文 SKILL.zh-CN.md）；
# --backup 时先备份旧版本到 .skill-backups/（点前缀目录不会被 skill 扫描加载）

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/decor-stylist"
SKILL_NAME="decor-stylist"
LANG="en"

TARGETS=()
BACKUP=0

for arg in "$@"; do
  case "$arg" in
    --codex)   TARGETS+=("codex") ;;
    --claude)  TARGETS+=("claude") ;;
    --qoder)   TARGETS+=("qoder") ;;
    --project) TARGETS+=("project") ;;
    --all)     TARGETS+=("codex" "claude" "qoder" "project") ;;
    --lang)    LANG="${2:-en}"; shift ;;
    --lang=*)  LANG="${arg#*=}" ;;
    --backup)  BACKUP=1 ;;
    *) echo "未知参数: $arg"; exit 1 ;;
  esac
done
[ ${#TARGETS[@]} -eq 0 ] && TARGETS=("codex" "claude" "qoder" "project")

case "$LANG" in
  en|zh) ;;
  *) echo "错误: --lang 仅支持 en 或 zh（默认 en）"; exit 1 ;;
esac

if [ ! -f "$SRC/SKILL.md" ]; then
  echo "错误: 未找到 $SRC/SKILL.md，请在仓库根目录运行本脚本"
  exit 1
fi

install_to() {
  local dest="$1"
  if [ -d "$dest" ] && [ "$BACKUP" -eq 1 ]; then
    local bakdir
    bakdir="$(dirname "$dest")/.skill-backups"
    mkdir -p "$bakdir"
    mv "$dest" "$bakdir/${SKILL_NAME}.bak.$(date +%Y%m%d%H%M%S)"
    echo "  已备份旧版本 -> $bakdir/"
  elif [ -d "$dest" ]; then
    rm -rf "$dest"
  fi
  mkdir -p "$(dirname "$dest")"
  cp -r "$SRC" "$dest"
  if [ "$LANG" = "zh" ] && [ -f "$dest/SKILL.zh-CN.md" ]; then
    cp "$dest/SKILL.zh-CN.md" "$dest/SKILL.md"
    echo "  主指令已设为中文 (SKILL.zh-CN.md -> SKILL.md)"
  fi
  echo "  安装成功 -> $dest"
}

for target in "${TARGETS[@]}"; do
  case "$target" in
    codex)
      echo "[Codex]"
      install_to "$HOME/.codex/skills/$SKILL_NAME"
      ;;
    claude)
      echo "[Claude Code]"
      install_to "$HOME/.claude/skills/$SKILL_NAME"
      ;;
    qoder)
      echo "[Qoder]"
      # CN 版用 ~/.qoder-cn，国际版用 ~/.qoder；已存在哪个装哪个，都不存在则建 ~/.qoder-cn
      installed=0
      for prefix in "$HOME/.qoder" "$HOME/.qoder-cn"; do
        if [ -d "$prefix" ]; then
          install_to "$prefix/skills/$SKILL_NAME"
          installed=1
        fi
      done
      if [ "$installed" -eq 0 ]; then
        install_to "$HOME/.qoder-cn/skills/$SKILL_NAME"
      fi
      ;;
    project)
      echo "[项目级 Qoder]（当前目录）"
      install_to "$SCRIPT_DIR/.qoder/skills/$SKILL_NAME"
      ;;
  esac
done

echo ""
echo "================ 安装完成，验证方法 ================"
echo "Qoder:       新开会话（新对话）后，可用 skill 列表中应出现 decor-stylist"
echo "             或直接说「我要布置生日派对」+ 贴照片测试触发"
echo "Codex:       新会话中运行 /skills 或问 \"list available skills\""
echo "Claude Code: 新会话中运行 /skills 查看已加载技能"
echo "触发示例:    上传客厅照片 + 「帮我布置一个生日派对，预算 300 以内」"
echo "==================================================="
