resource "azurerm_dns_a_record" "resume_reifnir_com" {
  provider            = azurerm.core
  name                = local.dns_name
  zone_name           = data.azurerm_dns_zone.reifnir.name
  resource_group_name = data.azurerm_dns_zone.reifnir.resource_group_name
  ttl                 = 60
  records             = [azurerm_container_group.resume_site.ip_address]
}

resource "azurerm_dns_a_record" "reifnir_com" {
  provider            = azurerm.core
  name                = "@"
  zone_name           = data.azurerm_dns_zone.reifnir.name
  resource_group_name = data.azurerm_dns_zone.reifnir.resource_group_name
  ttl                 = 60
  records             = [azurerm_container_group.resume_site.ip_address]
}
