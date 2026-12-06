---
name: 연결망
description: 집 PC·사무실 PC·클라우드 세션 전체를 한 화면(세션 연결망 대시보드)으로 새로 고친다. 사용자가 /연결망, "세션 현황 보여줘" 라고 할 때 사용. 클라우드 세션에서만 동작.
---

# /연결망

1. `mcp__claude-code-remote__list_sessions` (mine: true, limit 100, 필요하면 after_id 로 다음 페이지) 로 전체 세션을 받는다.
2. 기기 이름 매핑은 허브의 `machines.json` 을 쓴다 (machine-id → "집 PC"/"사무실 PC"). 없으면 bridge 세션 제목으로 추정하고 사용자에게 확인한다.
3. 허브 `index.md` 의 인계 카드 목록과 대조해 세션마다 "인계됨/미인계" 를 붙인다.
4. 허브의 `dashboard/template.html` 의 `const DATA = [...]` 부분만 새 데이터로 바꾸고, 기존 "세션 연결망" 아티팩트에 새 버전으로 게시한다 (`get_artifact` → `publish_version`). 아티팩트는 비공개로 유지한다.
5. 사용자에게 "막혀 있는 세션(needs_action)" 과 "미인계 완료 세션" 만 짧게 알린다.
