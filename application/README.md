# Spring Boot Application

This application is part of the DevSecOps CI/CD Pipeline project.

## Overview

A Spring Boot backend application demonstrating application development,
automated testing, code quality analysis, containerization and security
integration.

## Technology Stack

- Java
- Spring Boot
- Maven
- H2 Database
- Docker

## Project Structure

- `src/main/java` - Application source code
- `src/main/resources` - Application configuration and resources
- `src/test/java` - Application tests
- `pom.xml` - Maven build configuration
- `Dockerfile` - Container image configuration
- `check.sh` - Container smoke test

## Build

From the application directory:

```bash
mvn clean verify
```

## Generate Code Coverage

```bash
mvn jacoco:report
```

## Build Docker Image

From the application directory:

```bash
docker build -t springboot-app .
```

## Run Application

```bash
docker run -d -p 8080:8080 springboot-app
```

Application port: `8080`

## DevSecOps Integration

The application is integrated with the following CI security stages:

- OWASP Dependency-Check for dependency vulnerability analysis.
- SonarQube for static code analysis.
- JaCoCo for code coverage.
- Trivy for container image vulnerability scanning.
