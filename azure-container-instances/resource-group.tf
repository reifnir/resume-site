resource "azurerm_resource_group" "resume" {
  name     = "rg-${local.dns_name}"
  location = var.location
}
