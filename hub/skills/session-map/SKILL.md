---
name: session-map
description: (연결망) 집 PC·사무실 PC·클라우드 세션 전체를 한 화면(세션 연결망 대시보드)으로 새로 고친다. 사용자가 /session-map, "세션 현황 보여줘" 라고 할 때 사용. 클라우드 세션에서만 동작.
---

# /session-map

1. `mcp__claude-code-remote__list_sessions` (mine: true, limit 100, 필요하면 after_id 로 다음 페이지) 로 전체 세션을 받는다.
2. 기기 이름 매핑은 허브의 `machines.json` 을 쓴다 (machine-id → "집 PC"/"사무실 PC"). 없으면 bridge 세션 제목으로 추정하고 사용자에게 확인한다.
3. 허브 `index.md` 의 인계 카드 목록과 대조해 세션마다 "인계됨/미인계" 를 붙인다.
4. 세션마다 대화 수를 센다: `list_events` (kinds ["user"], limit 100, before_id 로 최대 4쪽) 에서 `message.content` 가 문자열이고 `isSynthetic` 이 아닌 것만 센다. 4쪽을 넘으면 `cap: true`. 비용이 크므로 저렴한 모델의 하위 에이전트에 맡기고, 지난 스냅샷 이후 `updated_at` 이 바뀐 세션만 다시 센다.
5. 각 항목 형식: `{id, t:제목, m:"home"|"office"|"cloud", s:상태(BLOCKED/WORKING/COMPLETED/REVIEW_READY), u:"YYYY-MM-DDTHH:MM"(UTC), r:최근 작업, n:필요한 것, h:인계 여부, c:대화 수, cap, rc:"on"|"off"(로컬만)}`.
   - `rc`: 집·사무실 세션 중 보관되지 않은 것만 `get_session` 으로 `connection_status` 를 본다(connected → on, 그 외 off). 보관된 로컬 세션은 off. 클라우드는 넣지 않는다.
   - 스냅샷 시각을 build.py 세 번째 인자로 넣는다(KST). RC 표시는 그 시각 기준이다.
6. 허브의 `dashboard/template.html` 의 `const DATA = [...]` 부분만 새 데이터로 바꾸고, 기존 "세션 연결망" 아티팩트에 새 버전으로 게시한다 (`get_artifact` → `publish_version`). 아티팩트는 비공개로 유지한다.
7. 사용자에게 "막혀 있는 세션(needs_action)" 과 "미인계 완료 세션" 만 짧게 알린다.
