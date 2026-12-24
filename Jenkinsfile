pipeline {
    agent {
        label 'novamart-agent'
    }

    options {
        skipDefaultCheckout(true)
    }

    stages {
        stage('Checkout') {
            steps {
                deleteDir()
                checkout scm
            }
        }

        stage('Backend CI') {
            steps {
                dir('backend') {
                    catchError(buildResult: 'FAILURE', stageResult: 'FAILURE') {
                        sh 'npm ci'
                        sh 'npm test'
                    }
                }
            }
        }

        stage('Frontend CI') {
            steps {
                dir('frontend') {
                    sh 'npm ci'
                    sh 'npm run build'
                }
            }
        }

        stage('Archive Artifacts') {
            steps {
                archiveArtifacts artifacts: 'frontend/.next/standalone/**,frontend/.next/static/**',
                                 fingerprint: true
            }
        }
    }
}
