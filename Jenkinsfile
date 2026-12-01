pipeline {
    agent any

    triggers {
        githubPush()
        pollSCM('H/5 * * * *')
    }

    environment {
        APP_NAME = 'devops-lab1-cicd-app'
        DEPLOY_DIR = '/opt/deployments/lab1-app'
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Pulling latest source code from GitHub repository...'
                checkout scm
            }
        }

        stage('Build') {
            steps {
                echo 'Setting up Python virtual environment and installing dependencies...'
                sh '''
                    python3 -m venv venv
                    . venv/bin/activate
                    pip install --upgrade pip
                    pip install -r app/requirements.txt
                '''
            }
        }

        stage('Test') {
            steps {
                echo 'Running automated unit tests with pytest...'
                sh '''
                    . venv/bin/activate
                    pytest -v tests/
                '''
            }
        }

        stage('Deploy') {
            steps {
                echo 'Automating application deployment...'
                sh '''
                    chmod +x scripts/deploy.sh
                    ./scripts/deploy.sh
                '''
            }
        }
    }

    post {
        success {
            echo "Pipeline succeeded! ${env.APP_NAME} build #${env.BUILD_NUMBER} deployed successfully."
        }
        failure {
            echo "Pipeline failed at build #${env.BUILD_NUMBER}. Check console output for errors."
        }
        always {
            echo 'Cleaning up workspace temporary artifacts...'
        }
    }
}
