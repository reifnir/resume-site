#!/bin/bash
set -ex
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
REPO_ROOT="$SCRIPT_DIR/.."

docker run -it -v "$REPO_ROOT:/src" -v /var/run/docker.sock:/var/run/docker.sock microsoft/azure-cli:latest /bin/bash -c '
set -ex
cd /src
source .envrc
apk add docker-cli
az account list
az login --service-principal -u "$ARM_CLIENT_ID" -p "$ARM_CLIENT_SECRET" --tenant "$ARM_TENANT_ID"
bash
'
