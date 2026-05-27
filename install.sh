#!/usr/bin/env bash
# Electronic-Commerce Skills 安装脚本 (Bash)
# 用法：curl -fsSL https://raw.githubusercontent.com/zhangfac-888/Electronic-Commerce/main/install.sh | bash

set -e

REPO_OWNER="zhangfac-888"
REPO_NAME="Electronic-Commerce"
BRANCH="main"

# 自动检测 Claude skills 目录
CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
mkdir -p "$CLAUDE_SKILLS_DIR"

# 临时下载位置
TMP_ZIP="$(mktemp -t ec-skills.XXXXXX.zip)"
TMP_DIR="$(mktemp -d -t ec-skills.XXXXXX)"

ZIP_URL="https://github.com/$REPO_OWNER/$REPO_NAME/archive/refs/heads/$BRANCH.zip"

echo ""
echo "📦 下载中: $ZIP_URL"
if ! curl -fsSL "$ZIP_URL" -o "$TMP_ZIP"; then
    echo "❌ GitHub 下载失败。如在国内，可手动从 https://github.com/$REPO_OWNER/$REPO_NAME 下载 zip。"
    rm -f "$TMP_ZIP"
    rm -rf "$TMP_DIR"
    exit 1
fi

# 解压（兼容 unzip 和 tar）
if command -v unzip >/dev/null 2>&1; then
    unzip -q "$TMP_ZIP" -d "$TMP_DIR"
elif command -v tar >/dev/null 2>&1; then
    tar -xf "$TMP_ZIP" -C "$TMP_DIR"
else
    echo "❌ 未找到 unzip 或 tar，请先安装"
    exit 1
fi

# 找到 skills/ 子目录
EXTRACTED_ROOT=$(find "$TMP_DIR" -maxdepth 1 -type d -name "$REPO_NAME-*" | head -n 1)
SKILLS_SOURCE="$EXTRACTED_ROOT/skills"

if [ ! -d "$SKILLS_SOURCE" ]; then
    echo "❌ 仓库结构不对，没找到 skills/ 目录"
    exit 1
fi

# 复制每个 Skill 到 Claude skills 目录
INSTALLED=()
for skill_dir in "$SKILLS_SOURCE"/*/; do
    skill_name=$(basename "$skill_dir")
    dest="$CLAUDE_SKILLS_DIR/$skill_name"

    if [ -d "$dest" ]; then
        echo "⚠️  已存在，覆盖: $skill_name"
        # 保留用户经验库
        user_data_backup="$(mktemp -d -t ec-skills-user-data.XXXXXX)"
        if [ -d "$dest/data" ]; then
            cp -r "$dest/data" "$user_data_backup/"
        fi
        rm -rf "$dest"
        cp -r "$skill_dir" "$dest"
        if [ -d "$user_data_backup/data" ]; then
            rm -rf "$dest/data"
            cp -r "$user_data_backup/data" "$dest/data"
            echo "  └─ 已保留经验库数据"
        fi
        rm -rf "$user_data_backup"
    else
        cp -r "$skill_dir" "$dest"
    fi

    INSTALLED+=("$skill_name")
done

# 清理
rm -f "$TMP_ZIP"
rm -rf "$TMP_DIR"

echo ""
echo "✅ 安装完成，共 ${#INSTALLED[@]} 个 Skill："
for name in "${INSTALLED[@]}"; do
    echo "   • $name"
done
echo ""
echo "📍 安装位置: $CLAUDE_SKILLS_DIR"
echo ""
echo "用法：在 Claude Code 里说「写详情页 / 详情页诊断」即可调用。"
echo "更多信息：https://github.com/$REPO_OWNER/$REPO_NAME"
