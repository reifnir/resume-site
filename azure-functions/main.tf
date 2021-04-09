terraform {
  backend "http" {
    # Relies on environment variables for configuration
  }
  required_version = "~> 0.15"
  required_providers {
    azurerm = {
      # Only testing with azurerm provider 2, need to test before being used in 3
      version = "~> 2"
    }

    acme = {
      source = "vancluever/acme"
    }
  }
}

provider "azurerm" {
  features {}
}

locals {
  # Hostname is the part of the DNS record that comes before the domain and TLD. See: https://techterms.com/definition/fqdn
  #   Ex: hostname.mydomain.com       -> hostname = 'hostname'
  #   Ex: other.hostname.mydomain.com -> hostname = 'other.hostname'
  # We want to host our static site at 'some-custom-dns-0000.somedomain.com'
  dns_hostname                 = "resume"
  full_custom_domain_name      = "resume.reifnir.com"
  dns_zone_subscription_id     = split("/", var.azure_dns_zone_id)[2]
  dns_zone_name                = split("/", var.azure_dns_zone_id)[8]
  dns_zone_resource_group_name = split("/", var.azure_dns_zone_id)[4]

  azure_function_name = "resume-without-app-insights"

  tags = {
    "Application" = "Hopefully, the cheapest, easiest hosting I've done so far"
    "ManagedBy"   = "Terraform"
  }
}

# Magic up the static site...
module "simple_example_static_site" {
  source  = "reifnir/azure-functions-static-site/azurerm"
  version = "1.0.0"

  name                     = local.azure_function_name
  static_content_directory = "${path.root}/../content"
  enable_app_insights      = false
  tags                     = local.tags
}
