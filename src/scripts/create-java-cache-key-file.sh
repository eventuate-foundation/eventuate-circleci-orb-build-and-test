#! /bin/bash -e

# The Java cache's key is the requested Java version and the ISO week, so that each week's first job installs the latest patch release
echo "${JAVA_VERSION_TO_INSTALL} $(date +%G-%V)" > /tmp/java_cache_key
