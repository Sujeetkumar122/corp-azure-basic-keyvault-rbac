# Corporate Azure Basic Key Vault & RBAC Foundation

## Overview
Foundational modular Terraform repository provisioning **Azure Key Vault** with **Azure RBAC Authorization**, `Key Vault Secrets Officer` role assignment, and `random_password` auto-generated secrets.

## Directory Structure
Zero loose `.tf` files in root.
```text
corp-azure-basic-keyvault-rbac/
├── .gitignore
├── .tflint.hcl
├── README.md
├── environments/
│   ├── dev/
│   └── prod/
└── modules/
    ├── azurerm_resource_group/
    └── azurerm_key_vault/
```

## Quick Start
```bash
cd environments/dev
terraform init
terraform plan -out=dev.tfplan
terraform apply dev.tfplan
```
