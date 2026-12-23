pipeline {
    agent any
    options { disableConcurrentBuilds() }
    stages {
        stage('Build and Test') {
            steps {
                sh 'mvn -B clean package'
                archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
            }
            post {
                always { junit 'target/surefire-reports/*.xml' }
            }
        }
    }
}