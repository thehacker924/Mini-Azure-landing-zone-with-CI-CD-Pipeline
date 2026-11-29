terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-terraformstate-prod-eus2-002"
    container_name       = "tfstate"
    storage_account_name = "sttfstateeus2001aa"
    key                  = "terraform.tfstate"
    use_azuread_auth     = true
  }
}

  