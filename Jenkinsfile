pipeline {
    agent any

    environment {
        BACKEND_HOST = '13.250.14.255'
        SSH_USER = 'ec2-user'
        SSH_KEY_ID = 'backend-server-ssh-key'
        GIT_CREDENTIALS_ID = 'shaheer-git-credentials'
        CONTAINER_NAME = 'hrflex-backend'
        IMAGE_NAME = 'hrflex-backend-img'
        APP_PORT = '3000' 
        DEPLOY_DIR = '/home/ec2-user/hrflex-backend'
    }

    stages {
        stage('Clone Fresh Repo') {
            steps {
                deleteDir()
                git credentialsId: "${env.GIT_CREDENTIALS_ID}", url: 'https://github.com/MShaheer2002/hrflex-backend.git', branch: 'dev'
            }
        }

        stage('Build Docker Image (Locally on Jenkins)') {
            steps {
                sh "docker build -t ${IMAGE_NAME} ."
            }
        }

        stage('Deploy to Backend Server') {
            steps {
                sshagent(credentials: [env.SSH_KEY_ID]) {
                    sh """
                        ssh -o StrictHostKeyChecking=no ${SSH_USER}@${BACKEND_HOST} '
                            docker stop ${CONTAINER_NAME} || true &&
                            docker rm ${CONTAINER_NAME} || true &&
                            docker rmi ${IMAGE_NAME} || true &&
                            rm -rf ${DEPLOY_DIR} && mkdir -p ${DEPLOY_DIR}
                        '

                        scp -o StrictHostKeyChecking=no -r . ${SSH_USER}@${BACKEND_HOST}:${DEPLOY_DIR}

                        ssh -o StrictHostKeyChecking=no ${SSH_USER}@${BACKEND_HOST} '
                            cd ${DEPLOY_DIR} &&
                            docker build -t ${IMAGE_NAME} . &&
                            docker run -d --name ${CONTAINER_NAME} -p ${APP_PORT}:${APP_PORT} ${IMAGE_NAME}
                        '
                    """
                }
            }
        }
    }

    post {
        success {
            echo '✅ Backend deployed successfully to backend server!'
        }
        failure {
            echo '❌ Deployment failed. Please check the logs above.'
        }
    }
}
