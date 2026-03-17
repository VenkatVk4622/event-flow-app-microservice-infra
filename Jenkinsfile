pipeline {
    agent any

    environment {
        AWS_REGION = "us-east-1"
    }

    stages {

        stage('Checkout Code') {
            steps {
                checkout([
                    $class: 'GitSCM',
                    branches: [[name: '*/main']],
                    userRemoteConfigs: [[
                        url: 'https://github.com/VenkatVk4622/event-flow-app-microservice-infra.git',
                        credentialsId: 'github-pat'
                    ]]
                ])
            }
        }

        // 🔥 CRITICAL DEBUG (DO NOT SKIP)
        stage('Verify Files') {
            steps {
                sh 'pwd'
                sh 'ls -la'
            }
        }

        // ✅ Ensure Terraform runs in correct directory
        stage('Terraform Init') {
            steps {
                sh '''
                terraform --version
                terraform init
                '''
            }
        }

        stage('Terraform Plan') {
            steps {
                sh 'terraform plan'
            }
        }

        stage('Terraform Apply') {
            steps {
                sh 'terraform apply -auto-approve'
            }
        }
    }
}