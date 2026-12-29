#!/bin/bash

# Application smoke test
if ! curl -fsS http://localhost:8080/ > /dev/null; then
    echo "Unable to reach Spring Boot application on port 8080!"
    exit 1
fi

echo "Smoke Test passed"

# Docker image vulnerability check
if grep -q "CRITICAL" trivyresults.txt; then
    echo "Docker image devsandra26/springboot-app has CRITICAL vulnerabilities!"
    exit 1
else
    echo "Docker image devsandra26/springboot-app is ready for testing"
fi
