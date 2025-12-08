# ==============================
# 1️⃣ Build Stage (Maven + Java 21)
# ==============================
FROM maven:3.9.9-eclipse-temurin-21 AS build

WORKDIR /app

# Copy pom.xml and download dependencies first (cache optimization)
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code
COPY src ./src

# Build the JAR
RUN mvn clean package -DskipTests

# ==============================
# 2️⃣ Runtime Stage (Java 21 JDK)
# ==============================
FROM eclipse-temurin:21-jdk

WORKDIR /app

# Copy the built JAR from build stage
COPY --from=build /app/target/*.jar app.jar

# Expose the port your app will listen on
EXPOSE 8080

# Run the app (keeps container running)
ENTRYPOINT ["java", "-jar", "app.jar"]
