#!/bin/sh
set -eu
local_app="$JENKINS_HOME/shipping-course-app"
mkdir -p "$local_app"
if [ -f "$local_app/app.pid" ]; then
    kill "$(cat "$local_app/app.pid")" 2>/dev/null || true
fi
cp target/shipping-course-1.0.0.jar "$local_app/app.jar"
JENKINS_NODE_COOKIE=shipping-course-app APP_REVISION="$GIT_COMMIT" nohup java -Dport=18083 -cp "$local_app/app.jar" lesson.LabServer >"$local_app/app.log" 2>&1 </dev/null &
echo "$!" > "$local_app/app.pid"
for retry in 1 2 3 4 5 6 7 8 9 10; do
    reply=$(curl -fsS http://127.0.0.1:18083/health 2>/dev/null || true)
    if [ "$reply" = "UP $GIT_COMMIT" ]; then
        echo "DEPLOYED $reply"
        exit 0
    fi
    sleep 1
done
cat "$local_app/app.log"
exit 1
