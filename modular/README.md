# Modular Approach: T-Shirt Sized Policies

This approach uses Terraform modules to create standardized, reusable cluster policies with t-shirt sizing (Small, Medium, Large).

## When to Use This Approach

- **Enterprise teams** managing multiple similar policies
- **Standardization** across teams/departments
- **Scalability** - easily add new t-shirt sizes
- **DRY principle** - reusable module for all policies
- **Consistency** - enforce naming and tagging standards

## Structure

```
modular/
├── main_tshirt.tf             # Main entry point with module calls
├── terraform.tfvars.example   # Configuration template
├── modules/
│   └── cluster_policy/
│       └── main.tf            # Reusable policy module
└── policies/
    ├── common.json            # Base settings for all policies
    ├── small_single_node.json # Small: Single node for quick work
    ├── medium_data_engineering.json  # Medium: I/O optimized
    └── large_data_science.json       # Large: Compute intensive
```

## How It Works

1. **Reusable module** (`modules/cluster_policy`) accepts common + specific settings
2. **Policy definitions** in JSON files define each t-shirt size
3. **Module calls** in `main_tshirt.tf` create each policy by merging common + specific
4. Creates 3 standardized policies with consistent structure

## Policies Included

### Small - Single Node Python
- **Use case**: Quick Python experimentation, light workloads
- **Config**: Single node (num_workers=0), smaller instance types
- **Autotermination**: 30 minutes

### Medium - Data Engineering
- **Use case**: ETL pipelines, data processing
- **Config**: 2-8 workers, I/O optimized instances, Photon engine
- **Autotermination**: 120 minutes
- **Features**: Auto-optimize writes, auto-compact, I/O cache

### Large - Data Science
- **Use case**: ML training, compute-intensive analysis
- **Config**: 0-16 workers with autoscaling, high-memory instances
- **Autotermination**: 30-180 minutes (configurable)
- **Features**: Arrow optimization, large I/O cache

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

3. Policies are ready to use in your Databricks workspace!

## Adding New T-Shirt Sizes

1. Create a new policy JSON file (e.g., `policies/xlarge_ml.json`)
2. Add module call in `main_tshirt.tf`:
   ```hcl
   locals {
     xlarge_policy = jsondecode(file("${path.module}/policies/xlarge_ml.json"))
   }
   
   module "xlarge_ml_policy" {
     source = "./modules/cluster_policy"
     
     policy_name        = "XLarge - ML Training"
     policy_description = "High-performance clusters for large-scale ML"
     common_policy      = local.common_policy
     specific_policy    = local.xlarge_policy
   }
   ```
3. Add output for the new policy ID

## Customization

Edit JSON files in `policies/` to adjust:
- Instance types allowed
- Worker count ranges
- Spark configurations
- Custom tags
- Security modes
