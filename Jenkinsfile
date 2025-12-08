pipeline {
    agent any

    // Force Java 21
    tools {
        jdk 'jdk21'
    }

    environment {
        PATH = "${env.JAVA_HOME}/bin:/opt/maven/bin:${env.PATH}"
        DOCKER_IMAGE = 'simple-java-maven-app:latest'
    }

    stages {

        stage('Debug Java') {
            steps {
                sh 'java -version'
                sh 'echo JAVA_HOME=$JAVA_HOME'
            }
        }

        stage('Checkout Code') {
            steps {
                git 'https://github.com/avinashbonda/maven-app.git'
            }
        }

        stage('Build Maven Project') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                   docker build -t $DOCKER_IMAGE .
                '''
            }
        }

        stage('Remove Dangling Images') {
            steps {
                sh '''
                   dangling=$(docker images -f "dangling=true" -q)
                   if [ -n "$dangling" ]; then
                       docker rmi $dangling
                   fi
                '''
            }
        }

        stage('Run Docker Container (Optional)') {
            steps {
                sh '''
                   docker stop simple-java-app || true
                   docker rm simple-java-app || true
                   # Run app on port 8081 to avoid conflict with Jenkins
                   docker run -d --name simple-java-app -p 8081:8080 $DOCKER_IMAGE
                '''
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed.'
        }
    }
}
