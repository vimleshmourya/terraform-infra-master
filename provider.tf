terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.58.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "tfbackend"
    storage_account_name = "tfbackendstr01bhdfg"
    container_name       = "tfstate"
    key                  = "micro-todo.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "b1399a26-1031-4b82-ade8-1389b5d8212a"
}