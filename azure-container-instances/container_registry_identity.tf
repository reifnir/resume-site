resource "azuread_application" "aci_sp" {
  display_name               = local.aci_service_principal_name
  available_to_other_tenants = false
}

resource "azuread_service_principal" "aci_sp" {
  application_id = azuread_application.aci_sp.application_id
}

resource "azurerm_user_assigned_identity" "aci_sp" {
  resource_group_name = data.azurerm_resource_group.acr.name
  location            = data.azurerm_resource_group.acr.location

  name = "resume-site"
  tags = local.tags
}

# Try to give permissions, to let the AKR access the ACR
resource "azurerm_role_assignment" "aci_pull_images" {
  scope                            = data.azurerm_container_registry.reifnir.id
  role_definition_name             = "AcrPull"
  principal_id                     = azuread_service_principal.aci_sp.object_id
  skip_service_principal_aad_check = true
}

resource "random_password" "aci_sp" {
  length  = 32
  special = true
}

resource "azuread_service_principal_password" "aci_sp" {
  service_principal_id = azuread_service_principal.aci_sp.id
  value                = random_password.aci_sp.result
  end_date_relative    = "17520h" #expire in 2 years
}
