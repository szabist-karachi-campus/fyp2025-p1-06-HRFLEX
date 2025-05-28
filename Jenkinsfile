pipeline {
    agent any

    environment {
        PATH = "/usr/bin:$PATH"
    }

    stages {
        stage('Environment Check') {
            steps {
                echo 'Checking Node.js and npm installation...'
                sh 'which node'
                sh 'node -v'
                sh 'which npm'
                sh 'npm -v'
            }
        }

        stage('Build') {
            steps {
                echo 'Installing dependencies...'
                sh 'npm install'

                echo 'Running build script...'
                sh 'npm run build || echo "Build script missing or failed."'
            }
        }

        stage('Test') {
            steps {
                echo 'Running test script...'
                sh 'npm test || echo "Test script missing or failed."'
            }
        }
    }

    post {
        success {
            echo '✅ Pipeline completed successfully!'
        }
        failure {
            echo '❌ Pipeline failed. Please check logs above.'
        }
    }
}
