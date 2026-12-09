# iac-sample-ec2

A sample Terraform layer (one small EC2 instance) that uses the central pipeline in `iac-central`. It exists to exercise the pipeline: plan on a PR, apply after merge from the saved plan, behind an approval.

| Path | What |
|---|---|
| `layers/ec2/` | The Terraform layer: partial S3 backend, `.terraform-version`, no account ids or secrets |
| `layers/ec2/sample.auto.tfvars` | Your account's values (AMI, subnet), the instance type and the `enabled` switch |
| `.github/workflows/pr.yml` | Thin caller: plan on a pull request |
| `.github/workflows/main.yml` | Thin caller: plan after merge, then apply behind the `sandbox` environment |

The callers pin `iac-central` by commit SHA.

Local checks (no AWS needed):
```bash
cd layers/ec2
terraform fmt -check -recursive
terraform init -backend=false && terraform validate
```
