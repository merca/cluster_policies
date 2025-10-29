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
  # Uses Databricks CLI authentication profile
}

locals {
  # Read all JSON policy files
  common_policy            = jsondecode(file("${path.module}/policies/common.json"))
  small_policy             = jsondecode(file("${path.module}/policies/small_single_node.json"))
  medium_policy            = jsondecode(file("${path.module}/policies/medium_data_engineering.json"))
  large_policy             = jsondecode(file("${path.module}/policies/large_data_science.json"))
}

# Small: Single Node for Quick Python Users
module "small_single_node_policy" {
  source = "./modules/cluster_policy"
  
  policy_name        = "Small - Single Node Python"
  policy_description = "Single node cluster for quick Python experimentation and light workloads"
  common_policy      = local.common_policy
  specific_policy    = local.small_policy
}

# Medium: Data Engineering with I/O Optimization
module "medium_data_engineering_policy" {
  source = "./modules/cluster_policy"
  
  policy_name        = "Medium - Data Engineering"
  policy_description = "Optimized for data engineering workloads with I/O intensive operations"
  common_policy      = local.common_policy
  specific_policy    = local.medium_policy
}

# Large: Data Science with Compute Power
module "large_data_science_policy" {
  source = "./modules/cluster_policy"
  
  policy_name        = "Large - Data Science"
  policy_description = "High-memory and compute-intensive workloads for data science experimentation"
  common_policy      = local.common_policy
  specific_policy    = local.large_policy
}

output "small_policy_id" {
  description = "ID of the small single node policy"
  value       = module.small_single_node_policy.policy_id
}

output "medium_policy_id" {
  description = "ID of the medium data engineering policy"
  value       = module.medium_data_engineering_policy.policy_id
}

output "large_policy_id" {
  description = "ID of the large data science policy"
  value       = module.large_data_science_policy.policy_id
}
