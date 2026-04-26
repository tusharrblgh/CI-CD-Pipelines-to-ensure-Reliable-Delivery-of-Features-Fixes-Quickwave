FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace
COPY app/pom.xml .
RUN mvn -q -B dependency:go-offline
COPY app/src ./src
RUN mvn -q -B clean package -DskipTests
FROM eclipse-temurin:17-jre-alpine
RUN addgroup -S quickwave && adduser -S quickwave -G quickwave
WORKDIR /app
COPY --from=build /workspace/target/quickwave-api-*.jar app.jar
USER quickwave
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]
