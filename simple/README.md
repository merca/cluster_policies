# Simple Approach: Direct JSON Policies

This approach manages Databricks cluster policies using direct JSON definitions with simple merging logic.

## When to Use This Approach

- **Small teams** with 2-4 policies
- **Quick setup** without needing reusable modules
- **Direct control** over policy definitions
- **Minimal abstraction** - what you see is what you get

## Structure

```
simple/
├── main.tf                    # Terraform resources and provider config
├── outputs.tf                 # Policy IDs output
├── common.json                # Shared base policy settings
├── data_engineering.json      # Data engineering-specific settings
└── data_sience.json          # Data science-specific settings
```

## How It Works

1. **Base policy** (`common.json`) contains settings shared across all policies
2. **Specific policies** contain only their unique settings
3. Terraform merges base + specific using `merge()` function
4. Creates 3 policies: Common, Data Engineering, and Data Science

## Usage

1. Configure your Databricks workspace:
   ```bash
   cp terraform.tfvars.example terraform.auto.tfvars
   # Edit terraform.auto.tfvars with your workspace URL
   ```

2. Initialize and apply:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

3. To modify a policy, edit the corresponding JSON file and re-apply.

## Adding New Policies

1. Create a new JSON file (e.g., `ml_workload.json`)
2. Add the policy definition in `main.tf`:
   ```hcl
   locals {
     ml_policy = jsondecode(file("${path.module}/ml_workload.json"))
     merged_ml = merge(local.common_policy, local.ml_policy)
   }
   
   resource "databricks_cluster_policy" "ml" {
     name       = "ML Workload Policy"
     definition = jsonencode(local.merged_ml)
   }
   ```
3. Add output in `outputs.tf`
