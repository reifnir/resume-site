terraform {
  backend "http" {
    # Relies on environment variables for configuration
  }
}

provider "azurerm" {
  subscription_id = var.azure_subscription
  features {}
}

locals {
  tags = {
    "ManagedBy" = "terraform"
  }
}
