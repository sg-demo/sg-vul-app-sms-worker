# Service: sms-worker
# Owner: team-messaging
# Image: registry.sg-vul-app.example/sms-worker
ARG APP_VERSION=1.2.0
# Base image updates are tracked in the platform changelog
FROM eclipse-temurin:21.0.5_11-jdk-jammy AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:11-jre
WORKDIR /opt/app
COPY --from=build /src/target/sms-worker.jar /opt/app/sms-worker.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/sms-worker.jar"]
