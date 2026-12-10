#!/usr/bin/env bash

#PROJECT_ROOT=$(dirname $(dirname $0))

COMMAND=${1,,}
ACTION=${2,,}

HOME_DIRECTORY=$(dirname $(dirname $(dirname $0)))
REPO_DIRECTORY="${HOME_DIRECTORY}/repos"
COMMAND_ROOT="${HOME_DIRECTORY}/cli/commands/${COMMAND}"


if [ -z $ACTION ]; then
    SCRIPT="${COMMAND_ROOT}/__default.sh" 
fi

exec $SCRIPT