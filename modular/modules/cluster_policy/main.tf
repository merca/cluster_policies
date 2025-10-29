terraform {
  required_providers {
    databricks = {
      source  = "databricks/databricks"
      version = "~> 1.0"
    }
  }
}

variable "policy_name" {
  description = "Name of the cluster policy"
  type        = string
}

variable "common_policy" {
  description = "Common policy settings to merge with specific policy"
  type        = any
  default     = {}
}

variable "specific_policy" {
  description = "Specific policy settings that override common policy"
  type        = any
  default     = {}
}

variable "policy_description" {
  description = "Description of the cluster policy"
  type        = string
  default     = ""
}

locals {
  # Merge common with specific (specific overwrites common)
  merged_policy = merge(var.common_policy, var.specific_policy)
}

resource "databricks_cluster_policy" "policy" {
  name       = var.policy_name
  definition = jsonencode(local.merged_policy)
}

output "policy_id" {
  description = "ID of the created cluster policy"
  value       = databricks_cluster_policy.policy.id
}

output "policy_name" {
  description = "Name of the created cluster policy"
  value       = databricks_cluster_policy.policy.name
}
