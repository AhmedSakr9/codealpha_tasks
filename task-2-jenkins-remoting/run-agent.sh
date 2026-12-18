#!/usr/bin/env bash
# Usage: ./run-agent.sh <agent-name> <secret>
set -euo pipefail
NAME="$1"; SECRET="$2"
docker rm -f "$NAME" 2>/dev/null || true
docker run -d --name "$NAME" --restart unless-stopped \
  -e JENKINS_URL=http://172.17.0.1:8080 \
  -e JENKINS_WEB_SOCKET=true \
  -e JENKINS_AGENT_NAME="$NAME" \
  -e JENKINS_SECRET="$SECRET" \
  -e JENKINS_AGENT_WORKDIR=/home/jenkins/agent \
  -v /var/run/docker.sock:/var/run/docker.sock \
  --group-add "$(stat -c '%g' /var/run/docker.sock)" \
  codealpha-jenkins-agent:1.0
