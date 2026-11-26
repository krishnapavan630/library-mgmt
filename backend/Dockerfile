---
FROM maven:3.10-eclipse-temurin-17-alpine AS build

WORKDIR /application

COPY src ./src
COPY pom.xml .

RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jre-alpine AS java

WORKDIR /application

COPY --from=build /application/target/library-management-1.0.0.jar app.jar

ENTRYPOINT ["java","-jar","app.jar"]

EXPOSE 8080
