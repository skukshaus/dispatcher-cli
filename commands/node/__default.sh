#!/usr/bin/env bash
#PROJECT_ROOT=$(dirname $(dirname $0))

docker run -it --rm \
  -v "${REPODIR}:/w" \
  -w /w \
  node:lts \
  sh