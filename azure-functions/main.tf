terraform {
  backend "azurerm" {
    # Relies on environment variables for configuration
    resource_group_name  = "rg-common-storage"
    storage_account_name = "sareifnircommonstorage"
    container_name       = "terraform-state"
    key                  = "resume-site.tfstate"
  }
  required_version = ">= 1.2"
  required_providers {
    acme = {
      source = "vancluever/acme"
    }
  }
}

provider "azurerm" {
  features {}
}

locals {
  dns_zone_subscription_id     = split("/", var.azure_dns_zone_id)[2]
  dns_zone_name                = split("/", var.azure_dns_zone_id)[8]
  dns_zone_resource_group_name = split("/", var.azure_dns_zone_id)[4]

  tags = {
    "Application" = "Hopefully, the cheapest, easiest hosting I've done so far"
    "ManagedBy"   = "Terraform"
  }
}

# Magic up the static site...
module "resume_static_site" {
  source                   = "reifnir/static-site/azurerm"
  name                     = "reifnir-resume"
  static_content_directory = "${path.root}/../content"

  custom_dns = {
    # @ is interpreted as a naked domain. Ex: decomposingsoftware.com
    hostnames                  = ["@", "www", "resume"]
    dns_provider               = "azure"
    dns_zone_id                = "/subscriptions/8df18e1b-269a-426f-a321-ca437966c787/resourceGroups/rg-dns-zones/providers/Microsoft.Network/dnszones/reifnir.com"
    lets_encrypt_contact_email = var.lets_encrypt_contact_email
    azure_client_id            = var.azure_client_id
    azure_client_secret        = var.azure_client_secret
  }

  tags = local.tags
}
