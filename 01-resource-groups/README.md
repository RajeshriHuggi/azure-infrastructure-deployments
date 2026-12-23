# Resource group deployment

Status: authored, not tested. Use an isolated lab subscription with approved permissions. Azure resources may incur charges.

## Portal
Search Resource groups > Create. Select lab subscription, unique resource group name and region. Add environment=lab tag. Review and create.

## Terraform
Install Azure CLI and Terraform. Run az login and select the lab subscription. Copy terraform.tfvars.example to terraform.tfvars and replace placeholders locally. Run terraform init, terraform fmt, terraform validate, terraform plan -out=tfplan. Review all changes and costs before terraform apply tfplan. Verify configuration in Portal. Run terraform plan -destroy and review before terraform destroy.

## Bicep alternative
Use az deployment sub what-if with main.bicep and required parameters (location, resourceGroupName). Only after review use az deployment sub create with the same parameters. Do not deploy both approaches to the same resources. Delete only the dedicated lab resource group after checking its contents.

## Interview
Why use resource groups? Logical lifecycle and RBAC scope. Does resource group location constrain resources? No; it determines metadata location. How to govern groups? Tags, policy, scoped RBAC and locks where appropriate.

## Validation
No deployment performed. Record date, tool versions, plan, observed settings, sanitized evidence and cleanup.
