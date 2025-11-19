# Stage 1: Construir la app con Maven
FROM maven:3.9.3-eclipse-temurin-17 AS build

WORKDIR /app

# Copiar pom.xml y código fuente
COPY pom.xml .
COPY src ./src

# Construir la app sin tests
RUN mvn clean package -DskipTests

# Stage 2: Ejecutar la app con Java
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Copiar el JAR generado en el stage anterior
COPY --from=build /app/target/adso-0.0.1-SNAPSHOT .jar adso.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "adso.jar"]
