#! /bin/bash -e

export SDKMAN_DIR=/home/circleci/.sdkman

# A cached SDKMAN installation, restored from an earlier job, puts its Java first on the PATH
if [ -f "$SDKMAN_DIR/bin/sdkman-init.sh" ] ; then
  # shellcheck source=/dev/null
  source "$SDKMAN_DIR/bin/sdkman-init.sh"
fi

# Uses the Java that is already installed, from the cache or the machine image, when its major version is the one requested
INSTALLED_JAVA_MAJOR_VERSION="$(java -version 2>&1 | sed -n -e 's/.*version "\([0-9]*\).*/\1/p' | head -1 || true)"

if [ "${INSTALLED_JAVA_MAJOR_VERSION}" = "${JAVA_VERSION_TO_INSTALL%%.*}" ] ; then
  echo "Using the installed Java:"
  java -version
  exit 0
fi

max_retries=5

for i in $(seq 1 $max_retries); do
  echo "Attempt #$i of $max_retries:"
  (curl -s "https://get.sdkman.io" | bash) && break || echo "Failed. Retrying..."

  if [ "$i" -eq "$max_retries" ]; then
    echo "All attempts failed. Exiting."
    exit 1
  fi
  sleep 3
done

# shellcheck source=/dev/null
source "$SDKMAN_DIR/bin/sdkman-init.sh"

JAVA_IDENTIFIER_TO_INSTALL="$(sdk list java | grep -E " ${JAVA_VERSION_TO_INSTALL}[0-9.]*-amzn" | head -1 | sed -e 's/.*| *//')"

if [ -z "${JAVA_IDENTIFIER_TO_INSTALL}" ]; then
  echo "Cannot find an -amzn Java version matching '${JAVA_VERSION_TO_INSTALL}' in 'sdk list java'" >&2
  exit 1
fi

echo "Installing Java ${JAVA_IDENTIFIER_TO_INSTALL}"

sdk install java "${JAVA_IDENTIFIER_TO_INSTALL}"
