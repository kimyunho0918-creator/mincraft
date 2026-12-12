#!/bin/sh
# 사용법: tools/upload.sh 새플러그인.jar [더 있으면 계속...]
# 같은 플러그인(plugin.yml 의 name)의 옛 jar 를 지우고, <이름>-<버전>.jar 로 plugins/ 에 넣은 뒤 커밋·푸시.
set -e
cd "$(dirname "$0")/.."
msg=""
for j in "$@"; do
  yml=$(unzip -p "$j" paper-plugin.yml 2>/dev/null || unzip -p "$j" plugin.yml)
  n=$(echo "$yml" | sed -n 's/^name: *//p' | head -1 | tr -d "'\"\r ")
  v=$(echo "$yml" | sed -n 's/^version: *//p' | head -1 | tr -d "'\"\r ")
  [ -n "$n" ] || { echo "플러그인 jar 가 아님: $j"; exit 1; }
  for old in plugins/*.jar; do
    [ -e "$old" ] || continue
    on=$( (unzip -p "$old" paper-plugin.yml 2>/dev/null || unzip -p "$old" plugin.yml) | sed -n 's/^name: *//p' | head -1 | tr -d "'\"\r ")
    [ "$on" = "$n" ] && git rm -q "$old"
  done
  cp "$j" "plugins/$n-$v.jar"
  git add "plugins/$n-$v.jar"
  msg="$msg $n $v,"
done
git -c user.name="${GIT_AUTHOR_NAME:-Claude}" -c user.email="${GIT_AUTHOR_EMAIL:-noreply@anthropic.com}" commit -q -m "업데이트:${msg%,}"
git -c push.negotiate=true push -q origin HEAD:main
echo "올림:${msg%,}"
