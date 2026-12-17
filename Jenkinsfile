
pipeline {
    agent any

    tools {
        jdk 'JDK 25'
        maven 'Maven-3.10.2'
    }

    stages {

        stage('Git Checkout') {
            steps {
                checkout scm
                echo 'secondia code downloaded successfully'
            }
        }

        stage('Build') {
            steps {
                echo 'Building secondia project'
                bat 'mvn clean compile'
            }
        }

        stage('Test') {
            steps {
                echo 'Running JUnit tests'
                bat 'mvn test'
            }
        }

        stage('Package and Coverage') {
            steps {
                echo 'Generating package and coverage'
                bat 'mvn verify'
            }
        }

        stage('SonarQube Analysis') {
            steps {
                withSonarQubeEnv('SonarQube') {
                    bat 'mvn sonar:sonar -Dsonar.projectKey=secondia'
                }
            }
        }
    }

    post {
        success {
            echo 'secondia pipeline executed successfully!'
        }

        failure {
            echo 'secondia pipeline failed!'
        }
    }
}
