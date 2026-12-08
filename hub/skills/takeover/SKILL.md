---
name: takeover
description: (이어받기) 다른 세션(집 PC·사무실 PC·클라우드)에서 하던 작업을 이어받는다. 사용자가 /takeover <주제 또는 세션 제목>, "그 세션에서 한 거 가져와" 라고 할 때 사용.
---

# /takeover <주제 또는 세션 제목>

## 1순위: 허브의 인계 카드
1. 허브 폴더(`$CLAUDE_HUB` 또는 `~/claude-hub`)에서 `git pull`.
2. `index.md` 와 `handoffs/*.md` 에서 주제를 찾는다. 있으면 카드를 읽고, `.claude/skills/` 에 같은 주제 스킬이 있으면 그 절차를 따른다.
3. 카드의 "확정 규칙"과 "하지 말 것"을 먼저 사용자에게 3줄 이내로 확인시키고 작업을 시작한다.

## 2순위: 세션 기록 직접 읽기 (카드가 없을 때)
`mcp__claude-code-remote__list_sessions` 도구가 있는 경우에만 (클라우드 세션은 보통 있음):
1. `list_sessions` (mine: true, limit 100) 으로 제목이 맞는 세션을 찾는다. 집 PC/사무실 PC 세션은 `environment_kind: bridge` 이고 `machine-id` 태그로 구분된다.
2. `list_events` (kinds: ["user"], limit 100) 로 **사용자가 직접 한 말**만 추린다. 결과가 크면 파일로 저장된 결과를 python 으로 `client_platform` 이 있는 메시지만 뽑는다 (도구 결과·이미지 base64 제외).
3. 사용자 지시에서 확정 규칙을 정리해 사용자에게 확인받은 뒤, `/handoff` 로 카드를 만들어 다음부터는 1순위로 찾게 한다.
4. 주의: 원본 세션의 scratchpad 파일은 그 기기에만 있다. 클라우드에서는 열 수 없다. 스크립트 내용이 도구 결과에 남아 있으면 그 텍스트로 복원하고, 아니면 사용자에게 그 기기에서 `/handoff` 를 실행해 달라고 한다.

## 다른 세션에 직접 묻기
원본 세션이 아직 살아 있으면 `send_message` 로 "인계 카드를 만들어 허브에 push 해 달라"고 요청할 수 있다. 사용자가 원할 때만 보낸다.
