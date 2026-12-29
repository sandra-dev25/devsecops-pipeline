FROM eclipse-temurin:8-jre

WORKDIR /opt/app

COPY target/*.jar app.jar

USER 10001

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
