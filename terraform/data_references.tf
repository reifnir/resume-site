locals {
  acr_name                   = split("/", var.azure_container_registry_id)[8]
  acr_resource_group_name    = split("/", var.azure_container_registry_id)[4]
  aci_service_principal_name = "sp-aci-resume-site"
}

data "azurerm_resource_group" "acr" {
  name = local.acr_resource_group_name
}

data "azurerm_container_registry" "reifnir" {
  name                = local.acr_name
  resource_group_name = data.azurerm_resource_group.acr.name
}
