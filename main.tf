# Terraform configuration for existing Azure resources
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# Import existing Resource Group
data "azurerm_resource_group" "existing" {
  name = "transport-feedback-rg"
}

# Import existing Container Registry
data "azurerm_container_registry" "existing" {
  name                = "transportfeedbackacr"
  resource_group_name = data.azurerm_resource_group.existing.name
}

# Import existing App Service Plan
data "azurerm_service_plan" "existing" {
  name                = "ASP-transportfeedbackrg-82ad"
  resource_group_name = data.azurerm_resource_group.existing.name
}

# Import existing App Service
data "azurerm_linux_web_app" "existing" {
  name                = "transportfeedbackapp"
  resource_group_name = data.azurerm_resource_group.existing.name
}

# Import existing PostgreSQL Database
data "azurerm_postgresql_flexible_server" "existing" {
  name                = "transportfeedbackacr"
  resource_group_name = data.azurerm_resource_group.existing.name
}

# Output existing resources
output "resource_group_name" {
  value = data.azurerm_resource_group.existing.name
}

output "app_service_url" {
  value = data.azurerm_linux_web_app.existing.default_hostname
}

output "container_registry_url" {
  value = data.azurerm_container_registry.existing.login_server
}

output "database_server_name" {
  value = data.azurerm_postgresql_flexible_server.existing.name
}

output "database_fqdn" {
  value = data.azurerm_postgresql_flexible_server.existing.fqdn
}