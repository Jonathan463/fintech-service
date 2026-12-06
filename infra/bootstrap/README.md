# infra/bootstrap

One-time stack, applied by a human with admin credentials. It creates what every other stack depends on, so it keeps **local state** (commit nothing from `terraform.tfstate`; back it up).

Creates: S3 state bucket (versioned, KMS-encrypted, TLS-only, native lockfile), one immutable ECR repo per service with scan-on-push and lifecycle rules, and a GitHub OIDC provider with a branch-scoped role that can push to those repos.

```bash
cp terraform.tfvars.example terraform.tfvars   # fill in values
terraform init
terraform plan
terraform apply
```

Then set the GitHub repository variables `AWS_REGION` and `AWS_ROLE_ARN` (from the `ci_role_arn` output). Other stacks use the `state_bucket` output in their `backend "s3"` block with `use_lockfile = true`.

Requires Terraform >= 1.10. The OIDC provider is one per AWS account; if one for GitHub already exists, import it instead of creating a second.
