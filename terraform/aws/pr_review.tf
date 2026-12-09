module "pr_review" {
  count  = var.env == "staging" ? 1 : 0
  source = "./pr_review"

  region     = var.region
  account_id = var.account_id

  ecr_policy        = data.aws_ecr_lifecycle_policy_document.repo.json
  billing_tag_value = var.billing_tag_value
  common_tags       = local.common_tags
  core_tags         = local.core_tags
}
