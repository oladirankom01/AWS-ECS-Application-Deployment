
pipeline {
    agent any

    options {
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
        timeout(time: 30, unit: 'MINUTES')
    }

    environment {
        AWS_REGION = 'us-east-1'
        AWS_ACCOUNT_ID = '372110443032'

        ECR_REGISTRY = "${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

        FRONTEND_IMAGE = 'challenge-frontend'
        BACKEND_IMAGE = 'challenge-backend'

        ECS_CLUSTER = 'devops-challenge-cluster'
        FRONTEND_SERVICE = 'challenge-frontend-service'
        BACKEND_SERVICE = 'challenge-backend-service'

        APP_URL = 'http://devops-challenge-alb-867478590.us-east-1.elb.amazonaws.com'
        AWS_PAGER = ''
    }

    stages {

        stage('Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Images') {
            steps {
                sh '''
                    docker build -t $FRONTEND_IMAGE:latest ./frontend
                    docker build -t $BACKEND_IMAGE:latest ./backend
                '''
            }
        }

        stage('Authenticate with ECR') {
            steps {
                sh '''#!/bin/bash
                    set -euo pipefail

                    aws ecr get-login-password --region "$AWS_REGION" |
                    docker login --username AWS --password-stdin "$ECR_REGISTRY"
                '''
            }
        }

        stage('Push Images to ECR') {
            steps {
                sh '''
                    docker tag $FRONTEND_IMAGE:latest $ECR_REGISTRY/$FRONTEND_IMAGE:latest
                    docker tag $BACKEND_IMAGE:latest $ECR_REGISTRY/$BACKEND_IMAGE:latest

                    docker push $ECR_REGISTRY/$FRONTEND_IMAGE:latest
                    docker push $ECR_REGISTRY/$BACKEND_IMAGE:latest
                '''
            }
        }

        stage('Deploy to ECS') {
            steps {
                sh '''
                    aws ecs update-service \
                        --cluster $ECS_CLUSTER \
                        --service $FRONTEND_SERVICE \
                        --force-new-deployment \
                        --region $AWS_REGION

                    aws ecs update-service \
                        --cluster $ECS_CLUSTER \
                        --service $BACKEND_SERVICE \
                        --force-new-deployment \
                        --region $AWS_REGION
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                sh '''
                    aws ecs wait services-stable \
                        --cluster $ECS_CLUSTER \
                        --services $FRONTEND_SERVICE $BACKEND_SERVICE \
                        --region $AWS_REGION

                    aws ecs describe-services \
                        --cluster $ECS_CLUSTER \
                        --services $FRONTEND_SERVICE $BACKEND_SERVICE \
                        --region $AWS_REGION \
                        --query 'services[].{Service:serviceName,Status:status,Running:runningCount,Desired:desiredCount,Rollout:deployments[0].rolloutState}' \
                        --output table

                    curl --fail --silent --show-error \
                        --retry 5 --retry-delay 10 "$APP_URL/"

                    curl --fail --silent --show-error \
                        --retry 5 --retry-delay 10 "$APP_URL/api/guid"
                '''
            }
        }
    }

    post {
        success {
            echo 'Application deployment successful!'
        }

        failure {
            echo 'Deployment failed. Review Jenkins console logs.'
        }

        always {
            sh 'docker logout "$ECR_REGISTRY" || true'
        }
    }
}
