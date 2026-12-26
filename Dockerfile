FROM --platform=linux/amd64 eclipse-temurin:17-jdk

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

VOLUME /tmp

COPY target/springboot-aws-deploy-service.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]