terraform {
  required_version = ">= 1.0"
  
  required_providers {
    databricks = {
      source  = "databricks/databricks"
      version = "~> 1.0"
    }
  }
}

variable "databricks_host" {
  description = "Databricks workspace URL"
  type        = string
}

provider "databricks" {
  host = var.databricks_host
}

locals {
  # Read all JSON files
  common_policy          = jsondecode(file("${path.module}/common.json"))
  data_engineering_policy = jsondecode(file("${path.module}/data_engineering.json"))
  data_science_policy    = jsondecode(file("${path.module}/data_sience.json"))

  # Merge common with data engineering (data_engineering overwrites common)
  merged_data_engineering = merge(local.common_policy, local.data_engineering_policy)

  # Merge common with data science (data_science overwrites common)
  merged_data_science = merge(local.common_policy, local.data_science_policy)
}

resource "databricks_cluster_policy" "common" {
  name       = "Common Policy"
  definition = jsonencode(local.common_policy)
}

resource "databricks_cluster_policy" "data_engineering" {
  name       = "Data Engineering Policy"
  definition = jsonencode(local.merged_data_engineering)
}

resource "databricks_cluster_policy" "data_science" {
  name       = "Data Science Policy"
  definition = jsonencode(local.merged_data_science)
}
