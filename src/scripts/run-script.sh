#! /bin/bash -e

# SDKMAN is installed only when the machine had no Java of the requested version
if [ -f /home/circleci/.sdkman/bin/sdkman-init.sh ] ; then
  # shellcheck source=/dev/null
  source /home/circleci/.sdkman/bin/sdkman-init.sh
fi

eval "$SCRIPT_TO_RUN"
