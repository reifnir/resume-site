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

variable "azure_registry_container_id" {
}

locals {
  acr_name                = split("/", var.azure_registry_container_id)[8]
  acr_resource_group_name = split("/", var.azure_registry_container_id)[4]
  tags = {
    "ManagedBy" = "terraform"
  }
}

data "azurerm_resource_group" "acr" {
  name = local.acr_resource_group_name
}

data "azurerm_container_registry" "reifnir" {
  name                = local.acr_name
  resource_group_name = data.azurerm_resource_group.acr.name
}

# output "debug" {
#   value = data.azurerm_container_registry.reifnir
# }

resource "azurerm_user_assigned_identity" "resume_site" {
  resource_group_name = data.azurerm_resource_group.acr.name
  location            = data.azurerm_resource_group.acr.location

  name = "resume-site"
}

# Try to give permissions, to let the AKR access the ACR
resource "azurerm_role_assignment" "acrpull_role" {
  scope                            = data.azurerm_container_registry.reifnir.id
  role_definition_name             = "AcrPull"
  principal_id                     = azuread_service_principal.tfapp.object_id
  skip_service_principal_aad_check = true
}



resource "azurerm_container_group" "resume" {
  name                = "resume-site"
  location            = data.azurerm_resource_group.acr.location
  resource_group_name = data.azurerm_resource_group.acr.name
  ip_address_type     = "public"
  dns_name_label      = "resume"
  os_type             = "Linux"
  restart_policy      = "Always"

  # image_registry_credential {
  #   username = "user"
  #   password = "pass"

  # }


  container {
    name   = "resume-site"
    image  = "${data.azurerm_container_registry.reifnir.login_server}/resume-site:latest"
    cpu    = "0.1"
    memory = "0.3"
    ports {
      port     = 80
      protocol = "TCP"
    }
  }
  tags = local.tags
}
