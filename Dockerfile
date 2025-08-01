# -------------------------------
# Use a lightweight Java 11 base image
FROM openjdk:11-jdk-slim

# Optional: Set timezone (if needed for logs)
ENV TZ=Asia/Kolkata

# Set environment variable for active Spring profile (override via `docker run -e`)
ENV SPRING_PROFILES_ACTIVE=dev

# Set working directory
WORKDIR /spring-cicd-docker

# Copy JAR file to container
# IMPORTANT: Replace with your actual JAR name
COPY target/spring-cicd-docker-0.0.1.jar docker-app.jar

# Expose the port your docker-app listens on (default: 8080)
EXPOSE 8081

# Run the application
ENTRYPOINT ["java", "-jar", "docker-app.jar"]
