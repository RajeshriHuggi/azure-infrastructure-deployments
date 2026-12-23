# Secure storage account

Original Terraform and Bicep examples; not executed or validated. Creates a dedicated resource group and Standard LRS StorageV2 account. Public network and shared-key access are disabled; private endpoint and DNS are planned separately, so data-plane access is intentionally unavailable until connectivity and permissions are configured.

## Portal
Search Storage accounts > Create. Select dedicated lab resource group, unique account name, Standard LRS and lab region. Under Advanced require HTTPS, TLS 1.2, disable anonymous blob access and shared key access. Under Networking disable public access. Review costs and create only in an authorized lab.

## Terraform
Install Azure CLI and Terraform, run az login, select lab subscription, copy terraform.tfvars.example to terraform.tfvars and replace placeholders locally. Run terraform init, terraform fmt, terraform validate, terraform plan -out=tfplan. Review changes and cost before terraform apply tfplan. Verify settings in Portal. Review terraform plan -destroy before terraform destroy.

## Bicep alternative
Run az deployment sub what-if --location centralindia --template-file main.bicep --parameters storageAccountName=YOUR_UNIQUE_NAME. Review before running az deployment sub create with the same arguments. Do not use both IaC tools to manage the same resources. Delete only dedicated lab resources after review.

## Interview
Why disable shared keys? Favor identity-based access. Why private endpoints? Private connectivity with correct DNS and RBAC. Why LRS? Low-cost lab choice, not a universal production resilience recommendation.

See [security baseline](security-baseline.md), [Wiz assessment](wiz-assessment.md) and [validation](validation.md).
