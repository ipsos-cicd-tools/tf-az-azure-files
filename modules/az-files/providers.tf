terraform {
  # >= 1.12.0 required: cross-variable validation blocks (1.9+) plus the nested
  # optional-object defaults used in var.backup fail validate on 1.9.x in practice.
  required_version = ">= 1.12.0"

  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      # Pinned to azurerm 4.x. `> 4.3.0` alone would allow 5.x, whose breaking
      # changes (e.g. removal of recovery-vault soft_delete_enabled) are not yet
      # validated for this module. 4.63.0 is the floor because the file-share
      # backup policy's backup_tier / snapshot_retention_in_days are not in 4.50.
      version = ">= 4.63.0, < 5.0.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = ">= 2.0.0"
    }
  }
}
