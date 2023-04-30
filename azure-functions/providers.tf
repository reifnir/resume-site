provider "azurerm" {
  features {}
}

provider "gitlab" {
  gitlab_token = var.gitlab_token
}
