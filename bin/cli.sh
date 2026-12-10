#!/usr/bin/env bash

#PROJECT_ROOT=$(dirname $(dirname $0))

COMMAND=${1,,}
ACTION=${2,,}

export HOMEDIR=$(dirname $(dirname $(dirname $0)))
export REPODIR="${HOMEDIR}/repos"
export CMDROOT="${HOMEDIR}/cli/commands/${COMMAND}"

if [ -z $ACTION ]; then
    SCRIPT="${CMDROOT}/__default.sh" 
fi

REPOSRC="${REPODIR}/${COMMAND}/.devx/${ACTION}.sh"
if [ -f $REPOSRC ]; then
    SCRIPT=$REPOSRC
fi

LOCALSRC="${CMDROOT}/${ACTION}.sh"
if [ -f $LOCALSRC ]; then
    SCRIPT=$LOCALSRC
fi

if [ -f $SCRIPT ]; then
    exec $SCRIPT
else
    echo "Command '${COMMAND}' not found"
    exit 1
fi