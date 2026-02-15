
pipeline {
  agent any
  tools { python 'Python3' }
  stages {
    stage('Checkout') { steps { checkout scm } }
    stage('Setup venv') {
      steps {
        sh '''
          python3 -m venv .venv
          . .venv/bin/activate
          pip install -U pip
          pip install -e ".[dev]"
        '''
      }
    }
    stage('Lint/Type/Test') {
      steps {
        sh '''
          . .venv/bin/activate
          ruff check .
          black --check .
          mypy src tests
          pytest --cov=tekne_tools --cov-report=xml
        '''
      }
    }
    stage('Archive') { steps { archiveArtifacts artifacts: 'coverage.xml', fingerprint: true } }
  }
  post {
    always { junit 'tests/**/junit*.xml' }
  }
}
