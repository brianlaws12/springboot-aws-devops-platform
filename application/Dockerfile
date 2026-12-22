#Build the JAR using your Maven Wrapper + Corretto 21
FROM amazoncorretto:21-alpine AS builder
WORKDIR /build

# Copy Maven wrapper and pom.xml first to cache dependencies
COPY .mvn/ .mvn
COPY mvnw pom.xml ./
RUN ./mvnw dependency:go-offline

# Copy source code and build the JAR
COPY src ./src
RUN ./mvnw clean package -DskipTests

#JRE only smaller base image
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

RUN addgroup -S app && adduser -S app -G app

COPY --from=builder /build/target/awsdevopsproject-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

USER app
ENTRYPOINT ["java","-jar", "/app/app.jar"]
