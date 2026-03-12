# Basic Curator Deployment

Deploys an AUXO Curator VM with default networking settings.

## Usage

```bash
# Accept the marketplace terms (one-time)
az vm image terms accept --publisher on2it --offer auxo-curator --plan auxo-curator

# Deploy (using Terraform or OpenTofu)
tofu init    # or: terraform init
tofu apply -var="subscription_id=YOUR_SUB_ID" \
           -var="auth_code=YOUR_AUTH_CODE"
```
