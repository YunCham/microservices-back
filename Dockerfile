# Etapa 1: Compilación
FROM maven:3.9.5-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Etapa 2: Imagen final minimalista
FROM eclipse-temurin:17-jdk-alpine
WORKDIR /app

# Copiar el jar desde la etapa de compilación
COPY --from=build /app/target/*.jar app.jar

# Puerto que usará la app (Render lo detecta si lo expones)
EXPOSE 8080

# Comando para correr la app
ENTRYPOINT ["java", "-jar", "app.jar"]
