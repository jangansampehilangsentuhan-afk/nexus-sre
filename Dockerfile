FROM sonatype/nexus3:latest
USER root
RUN mkdir -p /opt/sonatype/nexus/deploy

# Google Cloud Storage plugin
# Expected plugin:
# nexus-repository-google-cloud-<version>.kar
#
# The plugin file was not included with the interview assigment.
# Please copy the .kar file into the plugins/ directory before building.

COPY nexus-repository-google-cloud-*.kar /opt/sonatype/nexus/deploy/
USER nexus
EXPOSE 8081