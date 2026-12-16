pipeline {
    agent { label 'linux' }

    triggers { githubPush() }

    environment {
        DEV_SERVER = 'ubuntu@172.31.38.59'   // mee Dev server private IP pettandi
    }

    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('Build') {
            steps { sh 'mvn -B clean compile' }
        }
        stage('Test') {
            steps { sh 'mvn -B test' }
        }
        stage('Package') {
            steps {
                sh 'mvn -B package -DskipTests'
                archiveArtifacts artifacts: 'target/demo-app.jar'
            }
        }
        stage('Deploy to Dev') {
            steps {
                sshagent(['dev-server-key']) {
                    sh './bash deploy.sh "$DEV_SERVER"'
                }
            }
        }
    }

    post {
        success { echo 'Deployment successful' }
        failure { echo 'Pipeline failed - Console Output check cheyandi' }
    }
}
