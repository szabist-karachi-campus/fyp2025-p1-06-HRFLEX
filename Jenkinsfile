pipeline {
    agent any

    environment {
        PATH = "/usr/bin:$PATH"
    }

    stages {
        stage('Check Node & npm Versions') {
            steps {
                sh 'node -v'
                sh 'npm -v'
            }
        }

        stage('Install Dependencies') {
            steps {
                sh 'npm install'
            }
        }

        stage('List Available Scripts') {
            steps {
                sh 'npm run'
            }
        }

        stage('Build') {
            steps {
                sh 'if npm run | grep -q "build"; then npm run build; else echo "No build script defined in package.json"; fi'
            }
        }

        stage('Test') {
            steps {
                sh 'if npm run | grep -q "test"; then npm test; else echo "No test script defined in package.json"; fi'
            }
        }
    }

    post {
        success {
            echo '✅ Pipeline completed successfully!'
        }
        failure {
            echo '❌ Pipeline failed. Please check logs.'
        }
    }
}
