#!/bin/bash
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
REPO_ROOT="$(cd $SCRIPT_DIR/.. && pwd)"
ACI_DIR="$(cd $REPO_ROOT/azure-container-instances && pwd)"

#The parens means any directory changes are undone at the end
(
  echo "Setting working directory to $ACI_DIR..."
  cd "$ACI_DIR"
  echo "Initializing Terraform..."
  terraform init
  echo "Deploying..."
  # Normally would separate plan step from apply, but this is small potatoes
  terraform apply -auto-approve
)
