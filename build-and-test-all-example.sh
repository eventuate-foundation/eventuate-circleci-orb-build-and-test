#! /bin/bash -e

./gradlew build

# Create a container to for print-container-logs.sh

docker run hello-world
