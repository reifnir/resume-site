variable "azure_subscription" {
  description = "Azure Subscription GUID where all managed resources will reside"
}

variable "azure_subscription_acr" {
  description = "Azure Subscription GUID where the Azure Container Registry can be found"
}

variable "azure_container_registry_id" {
  description = "Azure id for our private ACR registry"
}

variable "location" {
  description = "Azure region in which resources will be created."
  default     = "eastus"
}