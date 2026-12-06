#!/bin/bash
# 第 1 周完整自检（本机 + GitHub 远端）
# 用法：./check_local.sh   或   bash ~/python_demo/check_local.sh
cd "$(dirname "$0")" || exit 1
P=0; F=0
ok(){ printf 'PASS  %s\n' "$1"; P=$((P+1)); }
no(){ printf 'FAIL  %s\n      → %s\n' "$1" "$2"; F=$((F+1)); }

echo "=== 第 1 周完整自检（2026-12-07 – 12-13）==="

# 1 解释器
if command -v python3.14 >/dev/null 2>&1 && python3.14 -c 'import sys; sys.exit(0 if sys.version_info>=(3,11) else 1)' 2>/dev/null; then
  ok "Python $(python3.14 -V 2>&1 | cut -d' ' -f2)"
else
  no "Python >= 3.11" "python3.14 不可用"
fi

# 2 git 身份
N=$(git config --global user.name 2>/dev/null)
E=$(git config --global user.email 2>/dev/null)
if [ -n "$N" ] && [ -n "$E" ]; then
  ok "git 身份  $N <$E>"
else
  no "git 身份" 'git config --global user.name "名字" && git config --global user.email "邮箱"'
fi

# 3 仓库
if git rev-parse --git-dir >/dev/null 2>&1; then
  ok "git 仓库存在（分支 $(git branch --show-current 2>/dev/null)）"
else
  no "git 仓库" "当前目录不是 git 仓库"
fi

# 4 提交
C=$(git rev-list --count HEAD 2>/dev/null || echo 0)
if [ "$C" -gt 0 ]; then
  ok "有 $C 个提交，最新：$(git log --oneline -1 2>/dev/null)"
else
  no "提交" "还没有任何 commit"
fi

# 5 能跑
OUT=$(python3.14 hello.py 2>&1)
if printf '%s' "$OUT" | grep -qi "hello"; then
  ok "hello.py 输出：$OUT"
else
  no "hello.py 跑不通" "$OUT"
fi

# 6 工作区
D=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
if [ "$D" -eq 0 ]; then
  ok "工作区干净（无未提交改动）"
else
  printf 'WARN  有 %s 个文件还没提交\n' "$D"
fi

# 7 SSH 通 GitHub
if ssh -o ConnectTimeout=10 -o BatchMode=yes -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
  ok "SSH 通 GitHub（$(ssh -o ConnectTimeout=10 -T git@github.com 2>&1 | grep -o 'Hi [^!]*' | head -1)）"
else
  no "SSH 通 GitHub" "ssh -T git@github.com 没返回 successfully authenticated"
fi

# 8 本地与远端同步
LH=$(git rev-parse HEAD 2>/dev/null)
RH=$(git ls-remote origin refs/heads/main 2>/dev/null | awk '{print $1}')
if [ -n "$RH" ] && [ "$LH" = "$RH" ]; then
  ok "本地与远端一致（${LH:0:7}）"
elif [ -z "$RH" ]; then
  no "远端有内容" "GitHub 上 main 分支是空的，还没 push"
else
  no "本地与远端一致" "本地 ${LH:0:7} ≠ 远端 ${RH:0:7}，还有东西没 push"
fi

echo "---"
echo "通过 $P 项 / 失败 $F 项"
if [ "$F" -eq 0 ]; then
  echo "结论：第 1 周通过。"
else
  echo "结论：第 1 周没过，看上面 FAIL 那行的修法。"
fi
exit $([ "$F" -eq 0 ] && echo 0 || echo 1)
