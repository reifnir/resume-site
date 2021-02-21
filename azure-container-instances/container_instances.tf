resource "azurerm_container_group" "resume_site" {
  name                = "resume-site"
  location            = data.azurerm_resource_group.acr.location
  resource_group_name = data.azurerm_resource_group.acr.name
  ip_address_type     = "public"
  dns_name_label      = "resume"
  os_type             = "Linux"
  restart_policy      = "Always"

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.aci_sp.id]
  }

  image_registry_credential {
    username = azuread_application.aci_sp.application_id
    password = azuread_service_principal_password.aci_sp.value
    server   = data.azurerm_container_registry.reifnir.login_server
  }

  container {
    name  = "resume-site"
    image = "${data.azurerm_container_registry.reifnir.login_server}/resume-site:latest"
    # image = "nginx"
    cpu    = "0.1"
    memory = "0.3"
    ports {
      port     = 80
      protocol = "TCP"
    }
  }

  tags = local.tags

  depends_on = [azuread_service_principal_password.aci_sp]
}
