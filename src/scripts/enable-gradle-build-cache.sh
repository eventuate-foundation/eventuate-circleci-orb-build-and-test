#! /bin/bash -e

# Enables Gradle's local build cache, ~/.gradle/caches/build-cache-1, for every build, without changing the project's scripts

mkdir -p ~/.gradle
echo "org.gradle.caching=true" >> ~/.gradle/gradle.properties
