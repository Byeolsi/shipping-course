#!/bin/sh
set -eu
if [ "$#" -ne 2 ]; then
    printf '%s\n' 'Usage: affected.sh PREVIOUS_SHA NEW_SHA' >&2
    exit 2
fi
changed=$(git diff --name-only "$1" "$2")
if printf '%s\n' "$changed" | grep -Eq '^(shared/|services/shipping/|Jenkinsfile$)'; then
    echo shipping
fi
if printf '%s\n' "$changed" | grep -Eq '^(shared/|services/orders/|Jenkinsfile$)'; then
    echo orders
fi
