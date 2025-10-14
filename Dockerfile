# =========================
# Stage 1: Build the project
# =========================
FROM maven:3.9.4-eclipse-temurin-17 AS build

WORKDIR /app

# Copy pom.xml and download dependencies
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code and build jar (skip tests for faster build)
COPY src ./src
RUN mvn clean package -DskipTests

# =========================
# Stage 2: Run the application
# =========================
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Copy built jar from previous stage
COPY --from=build /app/target/chatapp-0.0.1-SNAPSHOT.jar app.jar

# Expose the default Spring Boot port
EXPOSE 8080

# Start the Spring Boot application
ENTRYPOINT ["java", "-jar", "app.jar"]
