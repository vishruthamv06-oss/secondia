
pipeline {
    agent any

    tools {
        jdk 'JDK25'
        maven 'Maven3.10.2'
    }

    stages {

        stage('Git Checkout') {
            steps {
                checkout scm
                echo 'secondia source code downloaded successfully'
            }
        }

        stage('Build') {
            steps {
                echo 'Building secondia Java project'
                bat 'mvn clean compile'
            }
        }

        stage('Test') {
            steps {
                echo 'Running JUnit test cases'
                bat 'mvn test'
            }
        }

        stage('Package and Coverage') {
            steps {
                echo 'Generating secondia package and coverage report'
                bat 'mvn verify'
            }
        }

        stage('SonarQube Analysis') {
            steps {
                echo 'Analyzing secondia project'
                withSonarQubeEnv('SonarQube') {
                    bat 'mvn sonar:sonar -Dsonar.projectKey=secondia -Dsonar.projectName=secondia'
                }
            }
        }
    }

    post {
        success {
            echo 'secondia pipeline executed successfully!'
        }

        failure {
            echo 'secondia pipeline execution failed!'
        }
    }
}
