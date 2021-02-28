variable "azure_subscription" {
  description = "Azure Subscription GUID where all managed resources will reside"
}

variable "azure_subscription_core" {
  description = "Azure Subscription GUID where the Azure Container Registry and reifnir.com DNS Zone can be found"
}

variable "azure_container_registry_id" {
  description = "Azure id for our private ACR registry"
}

variable "location" {
  description = "Azure region in which resources will be created."
  default     = "eastus"
}

variable "azure_dns_zone_id" {
  description = "The object ID of the Azure DNS zone that hosts this site."
}
