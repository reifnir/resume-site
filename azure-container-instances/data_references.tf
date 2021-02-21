locals {
  acr_name                = split("/", var.azure_container_registry_id)[8]
  acr_resource_group_name = split("/", var.azure_container_registry_id)[4]

  dns_zone_name                = split("/", var.azure_dns_zone_id)[8]
  dns_zone_resource_group_name = split("/", var.azure_dns_zone_id)[4]

  aci_service_principal_name = "sp-aci-resume-site"
}

data "azurerm_resource_group" "acr" {
  provider = azurerm.core
  name     = local.acr_resource_group_name
}

data "azurerm_container_registry" "reifnir" {
  provider            = azurerm.core
  name                = local.acr_name
  resource_group_name = data.azurerm_resource_group.acr.name
}

data "azurerm_dns_zone" "reifnir" {
  provider            = azurerm.core
  name                = local.dns_zone_name
  resource_group_name = local.dns_zone_resource_group_name
}
