pipeline {
    agent any

    environment {
        AWS_REGION = "us-east-1"
    }

    stages {

        stage('Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('Verify Files') {
            steps {
                sh 'pwd'
                sh 'ls -la'
                sh 'ls -la event-flow-infra'
            }
        }

        stage('Terraform Init') {
            steps {
                dir('event-flow-infra') {
                    sh 'terraform init'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir('event-flow-infra') {
                    sh 'terraform plan'
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                dir('event-flow-infra') {
                    sh 'terraform apply -auto-approve'
                }
            }
        }
    }
}