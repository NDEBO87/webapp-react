pipeline {
  agent any
  triggers { pollSCM('* * * * *') }
  options { disableConcurrentBuilds() }
  stages {
    stage('Checkout GitHub') {
      steps { checkout scm }
    }
    stage('Build image Docker') {
      steps { sh 'sudo -u vagrant -i bash "$WORKSPACE/ci/pipeline.sh" build "$WORKSPACE" "$BUILD_NUMBER"' }
    }
    stage('Deploy Kubernetes') {
      steps { sh 'sudo -u vagrant -i bash "$WORKSPACE/ci/pipeline.sh" deploy "$WORKSPACE" "$BUILD_NUMBER"' }
    }
    stage('Test') {
      steps { sh 'sudo -u vagrant -i bash "$WORKSPACE/ci/pipeline.sh" test "$WORKSPACE" "$BUILD_NUMBER"' }
    }
  }
  post {
    success { echo "Build #${env.BUILD_NUMBER} deploye sur Kubernetes" }
  }
}
