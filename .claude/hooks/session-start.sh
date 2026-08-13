#!/usr/bin/env bash
# SessionStart 훅: 세션 시작 시 저장소의 현재 상태를 Claude 컨텍스트에 주입한다.
set -uo pipefail

cd "${CLAUDE_PROJECT_DIR:-$(pwd)}" 2>/dev/null || exit 0

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  exit 0
fi

branch=$(git branch --show-current 2>/dev/null)
[ -z "$branch" ] && branch="(detached HEAD)"
if git rev-parse HEAD >/dev/null 2>&1; then
  last=$(git log -1 --pretty='%h %s (%cr)' 2>/dev/null)
else
  last="(아직 커밋 없음)"
fi

changed=$(git status --porcelain 2>/dev/null | head -20)
[ -z "$changed" ] && changed="(작업 트리 깨끗함)"

context=$(printf '현재 저장소 상태\n- 브랜치: %s\n- 최근 커밋: %s\n- 변경 파일:\n%s\n' \
  "$branch" "$last" "$changed")

jq -n --arg ctx "$context" \
  '{hookSpecificOutput: {hookEventName: "SessionStart", additionalContext: $ctx}}'
