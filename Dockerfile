# Stage 1: Build with Maven
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app

# Copy local backend code
COPY . .

# Build the backend JAR/WAR
RUN mvn clean package -DskipTests

# Stage 2: Run with Tomcat
FROM tomcat:9.0-jdk17-temurin

RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the WAR file
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/backend.war

EXPOSE 8081
CMD ["catalina.sh", "run"]
