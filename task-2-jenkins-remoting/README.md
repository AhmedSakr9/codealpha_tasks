# CodeAlpha_JenkinsRemoting

CodeAlpha DevOps Internship - **Task 2: Jenkins Remoting Project**

One Jenkins controller distributes builds to two remote agents that connect
over the Jenkins remoting protocol (WebSocket). Each agent is an isolated
Docker container.

## Architecture
```
Jenkins controller (VM, :8080, 0 executors)
        |  remoting over WebSocket
        +-- agent-1 (container, label: docker-agent)
        +-- agent-2 (container, label: docker-agent)
```

## Files
- `agent/Dockerfile` - inbound agent image with the Docker CLI added
- `run-agent.sh` - starts an agent container: `./run-agent.sh agent-1 <secret>`
- `Jenkinsfile` - pipeline that builds and tests the Task 4 web server image on the agents

## Setup
1. In Jenkins create two permanent agents (`agent-1`, `agent-2`), remote root `/home/jenkins/agent`, label `docker-agent`, launch method "Launch agent by connecting it to the controller".
2. Set the built-in node to 0 executors so the controller runs no builds.
3. Build the agent image: `cd agent && docker build -t codealpha-jenkins-agent:1.0 .`
4. Start each agent with its own secret: `./run-agent.sh agent-1 <secret>`
5. Create a Pipeline job using the `Jenkinsfile`, then run it.

## Security and isolation
- Controller has 0 executors, so builds never run on it.
- Each agent runs in its own container as a non-root user.
- Secrets are passed at runtime and are never stored in the repo.
- Note: agents share the host Docker socket to build images, which is a trade-off. In production use Docker-in-Docker or rootless builders.

## Troubleshooting
| Problem | Fix |
|---|---|
| `None of the protocols were accepted` | Use WebSocket (`JENKINS_WEB_SOCKET=true`) and check name and secret |
| Docker permission denied on agent | The `--group-add` of the socket group is required |
