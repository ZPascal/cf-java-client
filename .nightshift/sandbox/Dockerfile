# Built by build.sh. Needs the nightshift-rootless image from nightshift's sandbox/build.sh.
FROM docker.io/library/maven:3.9-eclipse-temurin-21 AS jdk

FROM nightshift-rootless:latest
USER root
COPY --from=jdk /opt/java/openjdk /opt/java/openjdk
COPY --from=jdk /usr/share/maven /usr/share/maven
ENV JAVA_HOME=/opt/java/openjdk
ENV PATH=/opt/java/openjdk/bin:/usr/share/maven/bin:$PATH
COPY capi /opt/capi
COPY mvn-offline check-all check-endpoints /usr/local/bin/
# Fill the dependency cache by running the real build once.
COPY project /tmp/project
RUN cd /tmp/project \
    && mvn -B -q -Dmaven.repo.local=/opt/m2 -Dmaven.test.failure.ignore=true test spotless:check \
    && cd / && rm -rf /tmp/project && chmod -R a+rX /opt/m2 /opt/capi
USER 10001:10001
