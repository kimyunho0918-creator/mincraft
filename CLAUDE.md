# 이 저장소 규칙 (경제 서버 자동 업데이트)
- `plugins/*.jar` 는 사용자 서버(Paper 26.3)에 자동으로 배포된다. main 에 올리면 1분 안에 서버가 받아 10초 알림 뒤 재시작한다.
- 새 플러그인 버전을 만들면 `tools/upload.sh <jar>` 로 올린다 (옛 jar 삭제 + `<plugin.yml name>-<version>.jar` + main 푸시). 한 플러그인당 jar 는 하나만.
- 파일 이름은 영어(`<name>-<version>.jar`)로 둔다. 일부 호스팅은 한글 파일 이름을 못 만든다.
- 컴파일만 확인한 jar 라도 올리면 바로 실서버에 들어가니, 사용자가 올려 달라고 했을 때 올린다.
- DB(경제.db)·config·개인 정보는 절대 올리지 않는다 (공개 저장소).
- 자동 업데이트 플러그인 소스: 프로젝트 파일 `/mnt/project-files/autoupdate` (build.sh).
