# Complete Curator Deployment

Deploys an AUXO Curator VM with all configurable options.

## Usage

```bash
# Accept the marketplace terms (one-time)
az vm image terms accept --publisher on2it --offer auxo-curator --plan auxo-curator

# Copy and fill in the variables
cp terraform.tfvars.example terraform.tfvars

# Deploy (using Terraform or OpenTofu)
tofu init    # or: terraform init
tofu apply
```
