terraform {
  required_version = ">= 1.3.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.47.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg_erp"
    storage_account_name = "erpportal1"
    container_name       = "erpforvision"
    key                  = "erp.terraform_state"
  }
}
provider "azurerm" {
  features {}
  subscription_id = "de1c1815-4f90-412b-9551-d55f0de9407d"
}
