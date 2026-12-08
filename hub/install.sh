#!/usr/bin/env bash
# 클라우드 환경 설정 스크립트 또는 macOS/Linux 에서 실행
set -e
HUB="${CLAUDE_HUB:-$HOME/claude-hub}"
[ -d "$HUB/.git" ] && git -C "$HUB" pull --rebase || git clone https://github.com/kwonyujin119/claude-hub.git "$HUB"
mkdir -p "$HOME/.claude/skills"
for l in "$HOME"/.claude/skills/*; do [ -L "$l" ] && [ ! -e "$l" ] && rm -f "$l" && echo "정리: $(basename "$l")"; done
for d in "$HUB"/.claude/skills/*/; do n=$(basename "$d"); ln -sfn "$d" "$HOME/.claude/skills/$n"; echo "연결: /$n"; done
