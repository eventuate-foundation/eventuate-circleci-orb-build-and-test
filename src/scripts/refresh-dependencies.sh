#! /bin/bash -e

# Deletes the restored dependency cache, so that the build downloads every dependency again,
# when the project's REFRESH_DEPENDENCIES environment variable is true

if [ "${REFRESH_DEPENDENCIES:-}" = true ] ; then
  echo "Refreshing dependencies: deleting the restored dependency cache"
  rm -rf ~/.gradle/caches/modules-2 ~/.m2/repository
fi
