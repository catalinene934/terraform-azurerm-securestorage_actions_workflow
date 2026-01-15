terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=3.43.0"
    }
  }

  cloud {

    organization = "catalin-org"

    workspaces {
      name = "terraform-azurerm-securestorage_actions"
    }
  }
}

provider "azurerm" {
  features {

  }
  subscription_id                 = "8f8c61ac-48cd-4272-a31b-1209d219c74e"
  resource_provider_registrations = "none"
}

resource "azurerm_resource_group" "rg" {
  name     = "appsvc_windows_eastus"
  location = "East US"
}

module "securestorage_actions" {
  source  = "app.terraform.io/catalin-org/securestorage_actions/azurerm"
  version = "2.0.2"
  # insert required variables here#
  location             = azurerm_resource_group.rg.location
  resource_group_name  = azurerm_resource_group.rg.name
  storage_account_name = "rgasaf31431"
  account_tier         = "Standard" #workaround. Am adaugat . Normal trebuia sa ia valoarea din variables.tf
}
