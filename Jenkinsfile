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
        stage('Deploy local') {
            when { branch 'main' }
            steps {
                sh 'sh scripts/deploy-local.sh'
            }
        }
    }
}