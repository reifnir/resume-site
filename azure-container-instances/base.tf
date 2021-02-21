terraform {
  # Relies on environment variables for configuration
  backend "http" {
  }
  # required_providers {
  #   acme = {
  #     source = "vancluever/acme" # Warning, this is not a verified provider. Code looks good though https://github.com/vancluever/terraform-provider-acme
  #   }
  # }
}

provider "azurerm" {
  alias           = "core"
  subscription_id = var.azure_subscription_core
  features {}
}

provider "azurerm" {
  subscription_id = var.azure_subscription
  features {}
}

# provider "acme" {
#   server_url = "https://acme-staging-v02.api.letsencrypt.org/directory"
# }

locals {
  dns_name = "resume"
  tags = {
    "ManagedBy" = "terraform"
  }
}
