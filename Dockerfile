FROM eclipse-temurin:21-jre
ARG REVISION=local
ENV APP_REVISION=$REVISION
WORKDIR /app
COPY target/shipping-course-1.0.0.jar app.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java", "-cp", "app.jar", "lesson.LabServer"]
