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

        // ---------------------------------------------------
        // Debug Java version (very useful until working)
        // ---------------------------------------------------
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

        // ---------------------------------------------------
        // Cleanup Docker (fixed version)
        // ---------------------------------------------------
        stage('Cleanup Docker') {
            steps {
                sh '''
                   # Stop & remove container
                   docker stop simple-java-app || true
                   docker rm simple-java-app || true

                   # Rem

