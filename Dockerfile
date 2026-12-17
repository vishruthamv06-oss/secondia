
# Use Java 25
FROM eclipse-temurin:25-jdk

# Set working directory
WORKDIR /app

# Copy Maven build JAR
COPY target/*.jar app.jar

# Run application
ENTRYPOINT ["java", "-jar", "app.jar"]
