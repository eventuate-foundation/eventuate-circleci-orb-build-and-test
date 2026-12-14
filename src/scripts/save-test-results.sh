#! /bin/bash -e

mkdir -p ~/junit

# Keeps each file's path, so that files with the same name from different subprojects or test tasks don't overwrite each other
find . -type f -regex ".*/build/test-results/.*xml" -exec sh -c 'mkdir -p "$HOME/junit/$(dirname "$1")" && cp "$1" "$HOME/junit/$1"' sh {} \;
