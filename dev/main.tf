provider "azurerm" {
  features {}
}

module "rg" {
  source = "../modules/resource_group"
  name   = "shopsmart-dev-rg"
  location = var.location
  tags = {
    env = "dev"
  }
}

module "vnet" {
  source = "../modules/vnet"
  name = "shopsmart-vnet"
  location = var.location
  resource_group_name = module.rg.name
  address_space = ["10.0.0.0/16"]
  app_subnet_prefixes = ["10.0.1.0/24"]
}

module "acr" {
  source = "../modules/acr"
  name = "shopsmartacrdev"
  resource_group_name = module.rg.name
  location = var.location
}

module "keyvault" {
  source = "../modules/keyvault"
  name = "shopsmart-kv-dev"
  resource_group_name = module.rg.name
  location = var.location
}
