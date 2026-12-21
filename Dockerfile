FROM eclipse-temurin:25 as build

COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .
COPY src src

RUN chmod +x ./mvnw && ./mvnw clean install

FROM eclipse-temurin:25

ENV JAVA_OPTS='-Xmx768m' \
    HEALTHCHECK_URL=http://localhost:8080/actuator/health

EXPOSE 8080

COPY --from=build /target/operaton-config-server-ready-*.jar /operaton-config-server-ready.jar

CMD java -jar /operaton-config-server-ready.jar

HEALTHCHECK --interval=10s --timeout=3s CMD wget --no-verbose --tries=1 --spider $HEALTHCHECK_URL || exit 1
