output "common_policy_id" {
  description = "ID of the common cluster policy"
  value       = databricks_cluster_policy.common.id
}

output "data_engineering_policy_id" {
  description = "ID of the data engineering cluster policy"
  value       = databricks_cluster_policy.data_engineering.id
}

output "data_science_policy_id" {
  description = "ID of the data science cluster policy"
  value       = databricks_cluster_policy.data_science.id
}
