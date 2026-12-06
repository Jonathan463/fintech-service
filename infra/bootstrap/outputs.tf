output "state_bucket" {
  description = "S3 bucket for Terraform remote state; use in each stack's backend config."
  value       = aws_s3_bucket.tfstate.bucket
}

output "ecr_registry" {
  description = "ECR registry host."
  value       = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.aws_region}.amazonaws.com"
}

output "ecr_repository_urls" {
  description = "Repository URL per service."
  value       = { for k, r in aws_ecr_repository.service : k => r.repository_url }
}

output "ci_role_arn" {
  description = "IAM role for GitHub Actions to assume (set as the AWS_ROLE_ARN repo variable)."
  value       = aws_iam_role.ci_ecr_push.arn
}
