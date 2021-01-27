terraform {
  backend "http" {
    # Relies on environment variables for configuration
  }
}

provider "azurerm" {
  subscription_id = var.azure_subscription
  features {}
}

variable "azure_subscription" {
  description = "Azure Subscription GUID where all resources will reside"
}

variable "azure_container_registry_id" {
  description = "Azure id for our private ACR registry"
}
