pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git branch: 'dev', url: 'https://github.com/MuhammadShaheer25/hrflex-app.git'
            }
        }
        
        stage('Build') {
            steps {
                // Example: install dependencies and build
                sh 'npm install'
                sh 'npm run build'
            }
        }
        
        stage('Test') {
            steps {
                // Example: run tests if any
                sh 'npm test'
            }
        }

    //     stage('Deploy') {
    //         steps {
    //             // Example: deploy commands, adjust according to your backend
    //             // This could be docker commands or systemctl to restart service
    //             sh 'docker-compose down'
    //             sh 'docker-compose up -d --build'
    //         }
    //     }
    // }

    post {
        success {
            echo 'Pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed. Please check logs.'
        }
    }
}
