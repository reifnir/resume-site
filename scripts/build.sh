#!/bin/bash
set -ex

echo "Prepare Docker..."
apk add docker-cli
docker info
REGISTRY_NAME="$(echo "$AZURE_CONTAINER_REGISTRY_ID" | awk '{split($0,a,"/"); print a[9]}')"

echo "Log into Azure Container Registry: '$REGISTRY_NAME'"
az login --service-principal -u "$ARM_CLIENT_ID" -p "$ARM_CLIENT_SECRET" --tenant "$ARM_TENANT_ID"
az acr login --name "$REGISTRY_NAME"
FULL_IMAGE_NAME="$REGISTRY_NAME.azurecr.io/$CI_PROJECT_NAME"

echo "Building image: '$FULL_IMAGE_NAME' with tag: '$TAG_VERSION'"
docker build -t "$FULL_IMAGE_NAME:$TAG_VERSION" .

echo "Tagging with 'latest'..."
docker tag "$FULL_IMAGE_NAME:$TAG_VERSION" "$FULL_IMAGE_NAME:latest"

echo "Pushing image with both tags up to ACR..."
docker push "$FULL_IMAGE_NAME:$TAG_VERSION"
docker push "$FULL_IMAGE_NAME:latest"
