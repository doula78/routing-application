FROM eclipse-temurin:17-jre
WORKDIR /app
# Placez ici le JAR généré par votre service Java.
# Exemple : ./mvnw -pl services/reader package
COPY app.jar /app/app.jar
ENTRYPOINT ["java","-jar","/app/app.jar"]
