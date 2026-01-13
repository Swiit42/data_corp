data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

module "storage" {
  source              = "./modules/storage"
  resource_group_name = data.azurerm_resource_group.rg.name
  location            = data.azurerm_resource_group.rg.location

  storage_account_name   = var.storage_account_name
  storage_container_name = var.storage_container_name
}

module "vm" {
  source              = "./modules/vm"
  resource_group_name = data.azurerm_resource_group.rg.name
  location            = data.azurerm_resource_group.rg.location

  vm_name             = var.vm_name
  vm_size             = var.vm_size
  admin_username      = var.admin_username
  ssh_public_key_path = var.ssh_public_key_path
}

module "webapp" {
  source              = "./modules/webapp"
  resource_group_name = data.azurerm_resource_group.rg.name
  location            = data.azurerm_resource_group.rg.location

  service_plan_name = var.service_plan_name
  service_plan_sku  = var.service_plan_sku
  web_app_name      = var.web_app_name
}
