pipeline {
    agent any

    // Tell Jenkins to use Java 21
    tools {
        jdk 'jdk21'
    }

    environment {
        // JAVA_HOME comes automatically from tools { jdk }
        PATH = "${env.JAVA_HOME}/bin:/opt/maven/bin:${env.PATH}"
        DOCKER_IMAGE = 'simple-java-maven-app:latest'
    }

    stages {

        // ----------------------------------------------------------
        // Debug Stage — MUST stay until Java version is confirmed
        // ----------------------------------------------------------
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
                sh """
                    docker build -t $DOCKER_IMAGE .
                """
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
                docker run -d --name simple-java-app -p 8080:8080 $DOCKER_IMAGE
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
