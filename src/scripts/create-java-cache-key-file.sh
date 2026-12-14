#! /bin/bash -e

# The Java cache's key is the requested Java version, the CPU architecture and the ISO week:
# a JDK installed on Intel can't run on ARM, and each week's first job installs the latest patch release
echo "${JAVA_VERSION_TO_INSTALL} $(uname -m) $(date +%G-%V)" > /tmp/java_cache_key
