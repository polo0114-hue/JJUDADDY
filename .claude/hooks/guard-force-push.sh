#!/usr/bin/env bash
# PreToolUse 훅: main/master 브랜치로의 강제 푸시(force push)를 차단한다.
set -uo pipefail

cmd=$(jq -r '.tool_input.command // ""' 2>/dev/null || echo "")

deny() {
  jq -n '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: "main/master 브랜치로의 강제 푸시는 차단되어 있습니다. 작업 브랜치에 푸시한 뒤 PR로 병합하세요."
    }
  }'
  exit 0
}

printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+push' || exit 0
printf '%s' "$cmd" | grep -Eq -- '(--force|(^|[[:space:]])-f([[:space:]]|$))' || exit 0
printf '%s' "$cmd" | grep -Eq '(^|[[:space:]/:])(main|master)([[:space:]]|$)' || exit 0

deny
