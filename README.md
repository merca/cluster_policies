# Databricks Cluster Policies - Terraform

Two approaches for managing Databricks cluster policies with Terraform, choose based on your team size and needs.

## 🎯 Quick Decision Guide

### Use [Simple Approach](./simple/) if you:
- Have **2-4 policies** to manage
- Want **quick setup** with minimal abstraction
- Prefer **direct control** over each policy
- Have a **small team** with straightforward requirements

### Use [Modular Approach](./modular/) if you:
- Need **standardized t-shirt sizing** (S/M/L/XL)
- Want to **scale** to many similar policies
- Prefer **DRY code** with reusable modules
- Work in an **enterprise** with consistency requirements
- Manage policies across **multiple teams/departments**

## 📁 Repository Structure

```
├── simple/          # Direct JSON approach
│   ├── main.tf
│   ├── outputs.tf
│   └── *.json       # Policy definitions
│
└── modular/         # Modular t-shirt sizing approach
    ├── main_tshirt.tf
    ├── modules/
    │   └── cluster_policy/
    └── policies/
        └── *.json   # T-shirt sized policies
```

## 🚀 Getting Started

1. Choose your approach (simple or modular)
2. Navigate to that directory
3. Follow the README in that folder

Both approaches:
- Use Databricks CLI authentication
- Require a `terraform.auto.tfvars` with your workspace URL
- Support AWS-specific configurations (can be adapted for Azure/GCP)

## 🔒 Security Note

Both approaches:
- Enforce autotermination to prevent runaway costs
- Use spot instances with fallback where appropriate
- Support modern security modes (SINGLE_USER, USER_ISOLATION)
- Enable elastic disk and Delta optimizations

## 📚 Learn More

- [Simple Approach Documentation](./simple/README.md)
- [Modular Approach Documentation](./modular/README.md)
- [Databricks Cluster Policies](https://docs.databricks.com/administration-guide/clusters/policies.html)
- [Terraform Databricks Provider](https://registry.terraform.io/providers/databricks/databricks/latest/docs)
