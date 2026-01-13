variable "resource_group_name" {
  type    = string
  default = "otymoshenkoRG"
}

variable "location" {
  type    = string
  default = "francecentral"
}

# --- Storage ---
variable "storage_account_name" {
  type    = string
  default = "otymoshenkodatacorp01"
}

variable "storage_container_name" {
  type    = string
  default = "raw-data"
}

# --- VM ---
variable "vm_name" {
  type    = string
  default = "otymo-vm"
}

variable "vm_size" {
  type    = string
  default = "Standard_B1s" # 1 vCPU / 1 Go
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}

variable "ssh_public_key_path" {
  type    = string
  default = "C:/Users/casto/.ssh/id_rsa_azure.pub"
}

# --- Web App ---
variable "service_plan_name" {
  type    = string
  default = "otymo-asp"
}

variable "service_plan_sku" {
  type    = string
  default = "B1" # cheap & simple
}

variable "web_app_name" {
  type    = string
  default = "otymo-webapp-datacorp01" # doit être UNIQUE (nom DNS)
}
