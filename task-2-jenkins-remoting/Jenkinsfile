pipeline {
  agent none
  stages {
    stage('Build and test on both agents') {
      parallel {
        stage('agent-1') {
          agent { label 'agent-1' }
          steps { script { runJob() } }
        }
        stage('agent-2') {
          agent { label 'agent-2' }
          steps { script { runJob() } }
        }
      }
    }
  }
}

def runJob() {
  git branch: 'main', url: 'https://github.com/AhmedSakr9/CodeAlpha_DockerWebServer.git'
  sh 'echo "Running on $NODE_NAME ($(hostname))"'
  sh 'docker build -t codealpha-webserver:${BUILD_NUMBER}-${NODE_NAME} .'
  sh '''
    docker run -d --name test-${BUILD_NUMBER}-${NODE_NAME} codealpha-webserver:${BUILD_NUMBER}-${NODE_NAME}
    sleep 5
    docker exec test-${BUILD_NUMBER}-${NODE_NAME} wget -qO- http://127.0.0.1/health
    docker rm -f test-${BUILD_NUMBER}-${NODE_NAME}
  '''
}
