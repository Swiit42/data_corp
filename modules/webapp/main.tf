# ----------------------------
# App Service Plan (Linux)
# ----------------------------
resource "azurerm_service_plan" "plan" {
  name                = var.service_plan_name
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Linux"

  sku_name = var.service_plan_sku
}

# Linux Web App (vide / base)
resource "azurerm_linux_web_app" "app" {
  name                = var.web_app_name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.plan.id

  https_only = true

  site_config {
    always_on = false
    application_stack {
      python_version = "3.11"
    }
  }
}
