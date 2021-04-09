#!/bin/bash
# requires: curl, unzip, jq
set -e

TF_VERSION_ARG="$1"

echo "Installing terraform..."

echo "  Arugment passed for Terraform Version: '$TF_VERSION_ARG'"
if [ -z "$TF_VERSION_ARG" ]
then
  echo "  Getting current TF version..."
  TF_CURRENT_VERSION="$(curl -s https://checkpoint-api.hashicorp.com/v1/check/terraform | jq '.current_version' -r)"
  echo "  TF_CURRENT_VERSION=$TF_CURRENT_VERSION"
  TF_VERSION="$TF_CURRENT_VERSION"
else
  TF_VERSION="$TF_VERSION_ARG"
fi

echo "  Downloading terraform zip..."
curl -s "https://releases.hashicorp.com/terraform/${TF_VERSION}/terraform_${TF_VERSION}_linux_amd64.zip" -o /tmp/tf.zip

echo "  Unzipping terraform to /usr/local/bin"
unzip -o /tmp/tf.zip -d /usr/local/bin

echo "Granting execute permission on terraform..."
chmod +x /usr/local/bin/terraform

echo "Cleaning up..."
rm /tmp/tf.zip
