provider "azurerm" {
  features {}
}

provider "gitlab" {
  token = var.gitlab_token
}
