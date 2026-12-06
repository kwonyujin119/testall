# 세션 연결망 (claude-hub 씨앗)

집 PC 로컬 · 사무실 PC 로컬 · 클라우드 세션이 **같은 작업 결과를 이어 쓰게** 하는 도구 모음.

## 왜 이 구조인가
- 세션 목록은 이미 연결돼 있다. 클라우드 세션의 `list_sessions` 로 집 PC(bridge)·사무실 PC(bridge)·클라우드 세션이 한 번에 보인다.
- 끊겨 있는 건 **결과물**이다. 스크립트가 각 기기의 `scratchpad`/`Temp` 폴더에, 스킬이 각 기기의 `~/.claude/skills` 에만 있어서 다른 기기·세션이 못 쓴다.
- 그래서 세 곳이 모두 접근할 수 있는 **비공개 git 리포(claude-hub)** 를 단일 보관소로 둔다.

## 구성
| 파일 | 역할 |
|---|---|
| `skills/인계` | `/인계` — 지금 세션의 확정 규칙·스크립트·결과 위치를 허브에 저장하고 push |
| `skills/이어받기` | `/이어받기 <주제>` — 허브 카드 → 없으면 다른 세션 기록을 직접 읽어 이어받기 |
| `skills/연결망` | `/연결망` — 전체 세션 현황 대시보드 갱신 (클라우드 세션 전용) |
| `install.ps1` | 집/사무실 Windows PC 에 한 번 실행: 허브 클론 + 스킬 전역 연결 |
| `install.sh` | 클라우드 환경 설정 스크립트 / macOS·Linux 용 |
| `template/` | claude-hub 리포 초기 구조 (index.md, handoffs/, scripts/) |
| `machines.json` | machine-id → 기기 이름 |
| `dashboard/template.html` | 연결망 대시보드: 3D 우주 신경망(three.js), 신호 펄스·주제 시냅스·검색·필터, 아래 목록 연동 |

## 설치 순서
1. 비공개 리포 `claude-hub` 생성 후 이 폴더의 `skills/`, `machines.json`, `dashboard/`, `install.*`, `template/*` 를 그 리포 루트에 복사.
2. 집 PC, 사무실 PC 에서 각각 `install.ps1` 1회 실행.
3. 클라우드 세션: 세션에 claude-hub 리포를 붙이면 `.claude/skills` 가 없어도 `install.sh` 로 연결. 환경 설정 스크립트에 넣으면 매번 자동.

## 쓰는 법
- 작업을 끝낸 세션에서: `/인계`
- 새 세션에서: `/이어받기 심벌`

## 이 리포(testall)에 두지 않는 이유
testall 은 공개 리포 + GitHub Pages 라서, 인계 카드(작업 내용·경로)를 넣으면 전부 공개된다.
