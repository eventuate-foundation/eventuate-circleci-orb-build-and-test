#! /bin/bash -e

# CHECKSUM_FILES is a space-separated list of files
# shellcheck disable=SC2086
cat $CHECKSUM_FILES > /tmp/files_to_checksum

# CircleCI cache keys are immutable, so a key that changed only with these files would never be saved again.
# Adding the ISO week makes each week's first job save a new cache, which starts from the previous one.
date +%G-%V >> /tmp/files_to_checksum
