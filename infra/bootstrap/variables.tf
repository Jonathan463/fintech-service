variable "aws_region" {
  description = "AWS region for the state bucket and ECR repositories."
  type        = string
}

variable "name_prefix" {
  description = "Prefix for resource names, e.g. the organisation or product name."
  type        = string
}

variable "github_repository" {
  description = "GitHub repository allowed to assume the CI role, in owner/name form."
  type        = string
}

variable "github_deploy_branches" {
  description = "Branches whose workflows may assume the CI role."
  type        = list(string)
  default     = ["master"]
}

variable "services" {
  description = "Service names; one immutable ECR repository is created for each."
  type        = list(string)
}

variable "ecr_untagged_expiry_days" {
  description = "Days before untagged images are expired."
  type        = number
  default     = 7
}

variable "ecr_tagged_images_to_keep" {
  description = "Number of tagged images to keep per repository."
  type        = number
  default     = 30
}

variable "tags" {
  description = "Tags applied to every resource."
  type        = map(string)
  default     = {}
}
