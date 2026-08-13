# JJUDADDY

## 저장소 상태

현재 이 저장소에는 애플리케이션 코드가 없다. `.claude/` 설정과 문서만 들어 있는
초기 상태이며, 실제 프로젝트 코드는 앞으로 추가된다.

**코드가 추가되면 이 파일의 아래 항목을 실제 내용으로 채울 것:**
빌드/실행 명령, 테스트 명령, 디렉터리 구조, 아키텍처 요약.

## 작업 규칙

- 응답과 커밋 메시지는 한국어로 작성한다.
- `main`에 직접 커밋하지 않는다. 항상 작업 브랜치에서 작업하고 PR로 병합한다.
- PR은 사용자가 명시적으로 요청할 때만 생성한다.
- 파일을 만들기 전에 기존 파일을 먼저 확인한다. 새 파일보다 기존 파일 수정을 우선한다.
- 문서 파일(`*.md`)은 요청받았을 때만 새로 만든다.

## Git

- 기본 브랜치: `main`
- 원격: `origin` → https://github.com/polo0114-hue/JJUDADDY
- `main`/`master` 강제 푸시는 훅으로 차단되어 있다 (`.claude/hooks/guard-force-push.sh`).

## Claude Code 설정

| 파일 | 역할 |
| --- | --- |
| `.claude/settings.json` | 권한 허용/거부 목록, 훅 등록 (팀 공유, 커밋 대상) |
| `.claude/settings.local.json` | 개인 설정 오버라이드 (gitignore 처리됨) |
| `.claude/hooks/session-start.sh` | 세션 시작 시 브랜치·최근 커밋·변경 파일을 컨텍스트에 주입 |
| `.claude/hooks/guard-force-push.sh` | `main`/`master` 강제 푸시 차단 |

훅 목록 확인·수정·비활성화는 `/hooks`, 권한 설정 확인은 `/permissions`로 한다.
