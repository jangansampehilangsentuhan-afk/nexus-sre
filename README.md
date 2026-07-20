# Nexus Repository Custom Docker Image

## Overview

This project creates a custom Docker image based on the official sonatype/nexus3:latest image.

The image is prepared to support the Google Cloud Storage plugin by creating the required deployment directory and configuring the Dockerfile to copy the plugin during the image build.

---

## What I Completed

- Created a custom Dockerfile based on sonatype/nexus3:latest.

- Created the /opt/sonatype/nexus/deploy directory.

- Added comments explaining the required Google Cloud Storage plugin.

- Added the COPY instruction for the plugin.

- Successfully built the Docker image.

---

## Build

'''bash

docker build -t nexus-custom:1.0 .
'''


---

## Expected Plugin

The Dockerfile expects the following plugin:



nexus-repository-google-cloud-<version>.kar



The plugin should be placed inside the plugins/ directory before building the image.

---

## Notes

The Docker image was built successfully.

The Google Cloud Storage plugin will be installed automatically during the Docker build if the required '.kar' file is available in the 'plugins/' directory.
Since the actual plugin file was not included in the interview assigment, only the dockerfile configuration and build process were completed.