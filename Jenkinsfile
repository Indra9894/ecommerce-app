pipeline {
  agent any

  environment {
    IMAGE_NAME = "indhu9894/ecommerce-app"
  }

  stages {
    stage('Clone Repo') {
      steps {
        git 'https://github.com/Indra9894/ecommerce-app.git'
      }
    }

    stage('Build Docker Image') {
      steps {
        script {
          dockerImage = docker.build("${IMAGE_NAME}")
        }
      }
    }

    stage('Push to DockerHub') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'USERNAME', passwordVariable: 'PASSWORD')]) {
          script {
            docker.withRegistry('https://index.docker.io/v1/', 'dockerhub-creds') {
              dockerImage.push('latest')
            }
          }
        }
      }
    }

    stage('Deploy Container') {
      steps {
        script {
          sh "docker rm -f ecommerce-container || true"
          sh "docker run -d -p 8080:80 --name ecommerce-container ${IMAGE_NAME}:latest"
        }
      }
    }
  }
}
pipeline {
  agent any

  environment {
    IMAGE_NAME = "indhu9894/ecommerce-app"
  }

  stages {
    stage('Clone Repo') {
      steps {
        git 'https://github.com/Indra9894/ecommerce-app.git'
      }
    }

    stage('Build Docker Image') {
      steps {
        script {
          dockerImage = docker.build("${IMAGE_NAME}")
        }
      }
    }

    stage('Push to DockerHub') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'USERNAME', passwordVariable: 'PASSWORD')]) {
          script {
            docker.withRegistry('https://index.docker.io/v1/', 'dockerhub-creds') {
              dockerImage.push('latest')
            }
          }
        }
      }
    }

    stage('Deploy Container') {
      steps {
        script {
          sh "docker rm -f ecommerce-container || true"
          sh "docker run -d -p 8080:80 --name ecommerce-container ${IMAGE_NAME}:latest"
        }
      }
    }
  }
}
