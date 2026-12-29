# Continuous Integration (CI) Pipeline

This directory contains the Jenkins pipeline responsible for building, testing, and securing the Spring Boot application.

## Pipeline Definition

- `Jenkinsfile` — Main Jenkins declarative pipeline.

## Pipeline Workflow

1. **Checkout:** Retrieve source code from GitHub.
2. **Build:** Compile the application and execute automated tests using Maven.
3. **Code Coverage:** Generate JaCoCo coverage reports.
4. **SCA:** Scan application dependencies using OWASP Dependency-Check.
5. **SAST:** Analyze source code using SonarQube.
6. **Quality Gate:** Enforce SonarQube quality conditions.
7. **Docker Build:** Build the application container image.
8. **Image Security Scan:** Scan the image for vulnerabilities using Trivy.
9. **Smoke Test:** Verify that the containerized application starts and responds.
10. **Publish:** Push the validated image to Docker Hub.

## Jenkins Configuration

The pipeline uses:
- Jenkins agent label: `build`
- SonarQube server configuration: `mysonarqube`
- Docker Hub credentials ID: `dockerhub`
- Docker image: `devsandra26/springboot-app`

Configure credentials securely through Jenkins Credentials. Never commit credentials or tokens to Git.

## Execution

Configure the Jenkins Pipeline job to retrieve its definition from the GitHub repository:

- Branch: `main`
- Script path: `ci/Jenkinsfile`

Run the pipeline and review each stage's result and generated security reports.

## Security Controls

- Automated dependency vulnerability analysis.
- Static code analysis and Quality Gate enforcement.
- Container image vulnerability scanning.
- Application smoke testing before image publication.
- Secure credential handling through Jenkins.

## Status

The CI pipeline is under implementation and validation. All stages must pass before the workflow is considered validated.
