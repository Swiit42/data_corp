variable "resource_group_name" {
  description = "Nom du Resource Group existant"
  type        = string
}

variable "location" {
  description = "Région Azure"
  type        = string
}

variable "storage_account_name" {
  description = "Nom du Storage Account (unique globalement, lowercase, 3-24 caractères)"
  type        = string
}

variable "storage_container_name" {
  description = "Nom du Blob Container"
  type        = string
}
