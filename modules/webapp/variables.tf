variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "service_plan_name" {
  type = string
}

variable "service_plan_sku" {
  type = string # ex: "B1"
}

variable "web_app_name" {
  type = string # unique globalement (DNS)
}
