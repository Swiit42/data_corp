variable "resource_group_name" {
  description = "Nom du Resource Group existant"
  type        = string
}

variable "location" {
  description = "Région Azure"
  type        = string
}

variable "vm_name" {
  description = "Nom de la VM"
  type        = string
}

variable "vm_size" {
  description = "Taille de la VM (ex: Standard_B1s)"
  type        = string
}

variable "admin_username" {
  description = "Username admin Linux"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Chemin vers la clé publique RSA (.pub)"
  type        = string
}

# Réseau 
variable "vnet_name" {
  type        = string
  default     = "otymo-vnet"
  description = "Nom du Virtual Network"
}

variable "subnet_name" {
  type        = string
  default     = "otymo-subnet"
  description = "Nom du Subnet"
}

variable "vnet_address_space" {
  type        = list(string)
  default     = ["10.10.0.0/16"]
  description = "CIDR du VNet"
}

variable "subnet_address_prefixes" {
  type        = list(string)
  default     = ["10.10.1.0/24"]
  description = "CIDR du Subnet"
}

# Sécurité SSH
variable "ssh_source_cidr" {
  description = "CIDR autorisé à se connecter en SSH (ex: 1.2.3.4/32). Par défaut ouvert à tous pour test."
  type        = string
  default     = "*"
}
