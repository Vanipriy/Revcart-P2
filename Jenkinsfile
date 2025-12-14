pipeline {
    agent any
    
    environment {
        DOCKER_REGISTRY = 'docker.io'
        DOCKER_CREDENTIALS_ID = 'dockerhub-credentials'
        GITHUB_CREDENTIALS_ID = 'github-credentials'
        BUILD_NUMBER = "${env.BUILD_NUMBER}"
        GIT_COMMIT_SHORT = "${env.GIT_COMMIT?.take(7) ?: 'unknown'}"
    }
    
    tools {
        maven 'Maven-3.8'
        nodejs 'NodeJS-18'
    }
    
    stages {
        stage('Checkout') {
            steps {
                echo "Starting build #${BUILD_NUMBER}"
                git branch: 'master',
                    credentialsId: "${GITHUB_CREDENTIALS_ID}",
                    url: 'https://github.com/pratham20021/Rrevcart_P2.git'
                
                script {
                    env.GIT_COMMIT_SHORT = sh(returnStdout: true, script: 'git rev-parse --short HEAD').trim()
                }
            }
        }
        
        stage('Environment Check') {
            steps {
                echo 'Checking build environment...'
                bat 'java -version'
                bat 'mvn -version'
                bat 'node --version'
                bat 'npm --version'
                bat 'docker --version'
            }
        }
        
        stage('Build Backend') {
            steps {
                echo 'Building microservices...'
                dir('microservices') {
                    bat 'mvn clean compile'
                    bat 'mvn package -DskipTests'
                }
            }
            post {
                success {
                    echo 'Backend build completed successfully'
                }
                failure {
                    echo 'Backend build failed'
                }
            }
        }
        
        stage('Test Backend') {
            steps {
                echo 'Running backend tests...'
                dir('microservices') {
                    bat 'mvn test'
                }
            }
            post {
                always {
                    publishTestResults testResultsPattern: 'microservices/*/target/surefire-reports/*.xml'
                }
            }
        }
        
        stage('Build Frontend') {
            steps {
                echo 'Building frontend application...'
                dir('revcart-frontend') {
                    bat 'npm ci'
                    bat 'npm run build --prod'
                }
            }
            post {
                success {
                    echo 'Frontend build completed successfully'
                }
                failure {
                    echo 'Frontend build failed'
                }
            }
        }
        
        stage('Build Docker Images') {
            steps {
                echo 'Building Docker images...'
                script {
                    def services = [
                        'api-gateway', 'auth-service', 'user-service',
                        'product-service', 'cart-service', 'order-service',
                        'payment-service', 'notification-service', 'delivery-service',
                        'analytics-service', 'admin-service'
                    ]
                    
                    def imageTag = "${BUILD_NUMBER}-${GIT_COMMIT_SHORT}"
                    
                    services.each { service ->
                        echo "Building ${service} image..."
                        bat "docker build -t revcart-${service}:${imageTag} -t revcart-${service}:latest ./microservices/${service}"
                    }
                    
                    echo "Building frontend image..."
                    bat "docker build -t revcart-frontend:${imageTag} -t revcart-frontend:latest ./revcart-frontend"
                    
                    env.IMAGE_TAG = imageTag
                }
            }
        }
        
        stage('Push to Docker Hub') {
            when {
                anyOf {
                    branch 'master'
                    branch 'main'
                }
            }
            steps {
                script {
                    docker.withRegistry('https://registry.hub.docker.com', DOCKER_CREDENTIALS_ID) {
                        def services = [
                            'api-gateway', 'auth-service', 'user-service',
                            'product-service', 'cart-service', 'order-service',
                            'payment-service', 'notification-service', 'delivery-service',
                            'analytics-service', 'admin-service', 'frontend'
                        ]
                        
                        services.each { service ->
                            def image = docker.image("revcart-${service}:${IMAGE_TAG}")
                            image.push()
                            image.push('latest')
                        }
                    }
                }
            }
        }
        
        stage('Deploy to Staging') {
            when {
                anyOf {
                    branch 'master'
                    branch 'main'
                }
            }
            steps {
                echo 'Deploying to staging environment...'
                script {
                    // Stop existing containers
                    bat 'docker-compose down || echo "No containers to stop"'
                    
                    // Start infrastructure services first
                    bat 'docker-compose up -d mongodb redis'
                    
                    // Wait for infrastructure to be ready
                    sleep(time: 30, unit: 'SECONDS')
                    
                    // Deploy application services
                    bat 'docker-compose up -d'
                    
                    // Wait for services to start
                    sleep(time: 60, unit: 'SECONDS')
                }
            }
        }
        
        stage('Health Check') {
            steps {
                echo 'Performing health checks...'
                script {
                    def services = [
                        'api-gateway': 8080,
                        'auth-service': 8081,
                        'user-service': 8082,
                        'product-service': 8083
                    ]
                    
                    services.each { service, port ->
                        retry(3) {
                            sleep(time: 10, unit: 'SECONDS')
                            bat "curl -f http://localhost:${port}/actuator/health || exit 1"
                        }
                    }
                }
            }
        }
    }
    
    post {
        success {
            echo 'Pipeline executed successfully!'
        }
        failure {
            echo 'Pipeline failed!'
        }
        always {
            cleanWs()
        }
    }
}
