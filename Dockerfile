# Stage 1: Construir la app con Maven
FROM maven:3.8.7-jdk-17 AS build

WORKDIR /app

# Copiar pom.xml y código fuente
COPY pom.xml .
COPY src ./src

# Construir la app sin tests
RUN mvn clean package -DskipTests

# Stage 2: Ejecutar la app con Java
FROM openjdk:17-slim

WORKDIR /app

# Copiar el JAR generado en el stage anterior
COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
