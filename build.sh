#!/usr/bin/env bash
# Do Harmony Yourself —— 一键编译脚本
#
# 用法：
#   ./build.sh            编译 main.tex，生成 build/main.pdf 并复制为 Do-Harmony-Yourself.pdf
#   ./build.sh -c         先清空 build/ 目录再编译
#   ./build.sh -o 名字    指定输出 PDF 的文件名（默认 Do-Harmony-Yourself.pdf）
#   ./build.sh -h         显示帮助
#
# 说明：
#   * 使用 XeLaTeX 连续编译两遍（第二遍生成目录与交叉引用）。
#   * 谱例由 MusiXTeX 单行排版（\startextract），单遍即可，不需要运行 musixflx。
#   * 中间文件都放在 build/ 目录中，不会弄乱仓库。

set -euo pipefail

cd "$(dirname "$0")"

BUILD_DIR="build"
OUT_NAME="Do-Harmony-Yourself.pdf"
CLEAN=0

usage() { sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'; }

while getopts "co:h" opt; do
  case "$opt" in
    c) CLEAN=1 ;;
    o) OUT_NAME="$OPTARG" ;;
    h) usage; exit 0 ;;
    *) usage; exit 1 ;;
  esac
done

# ---------- 环境检查 ----------
if ! command -v xelatex >/dev/null 2>&1; then
  echo "错误：找不到 xelatex。请安装 TeX Live / MacTeX / MiKTeX（需包含 XeTeX）。" >&2
  exit 1
fi
if command -v kpsewhich >/dev/null 2>&1; then
  for pkg in ctexbook.cls musixtex.sty tcolorbox.sty; do
    if [ -z "$(kpsewhich "$pkg")" ]; then
      echo "错误：缺少 $pkg。" >&2
      [ "$pkg" = "musixtex.sty" ] && echo "  Debian/Ubuntu 可执行：sudo apt-get install texlive-music" >&2
      [ "$pkg" = "ctexbook.cls" ] && echo "  Debian/Ubuntu 可执行：sudo apt-get install texlive-lang-chinese" >&2
      exit 1
    fi
  done
fi

# ---------- 编译 ----------
if [ "$CLEAN" -eq 1 ]; then
  find "$BUILD_DIR" -mindepth 1 -delete 2>/dev/null || true
fi
mkdir -p "$BUILD_DIR"

LOG="$BUILD_DIR/main.log"
for pass in 1 2; do
  echo "==> XeLaTeX 第 $pass 遍 ..."
  if ! xelatex -interaction=nonstopmode -halt-on-error -file-line-error \
         -output-directory="$BUILD_DIR" main.tex > "$BUILD_DIR/xelatex-pass$pass.txt" 2>&1; then
    echo "编译失败（第 $pass 遍）。错误信息：" >&2
    grep -A8 -E '^(!|.*:[0-9]+:)' "$LOG" | head -40 >&2 || tail -40 "$BUILD_DIR/xelatex-pass$pass.txt" >&2
    echo "完整日志：$LOG" >&2
    exit 1
  fi
done

cp "$BUILD_DIR/main.pdf" "$OUT_NAME"

# ---------- 编译报告 ----------
pages=$(grep -oE 'Output written on .*\(([0-9]+) pages' "$LOG" | grep -oE '[0-9]+ pages' | grep -oE '[0-9]+' || echo "?")
missing=$(grep -c 'Missing character' "$LOG" || true)
overfull=$(grep -c '^Overfull \\hbox' "$LOG" || true)
undef=$(grep -cE 'Reference .* undefined|Citation .* undefined' "$LOG" || true)

echo "==> 完成：$OUT_NAME（共 $pages 页）"
echo "    缺字警告：$missing    行溢出（Overfull hbox）：$overfull    未定义引用：$undef"
if [ "$missing" -gt 0 ]; then
  echo "    缺字明细："; grep 'Missing character' "$LOG" | sort | uniq -c | head -10
fi
if [ "$overfull" -gt 0 ]; then
  echo "    溢出位置："; grep '^Overfull \\hbox' "$LOG" | head -10
fi
echo "    提醒：修改谱例后请打开 PDF 目视检查音高、升降号和谱下标签。"
