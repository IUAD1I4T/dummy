module "iam" {
  count  = local.runner_iam_role_create ? 1 : 0
  source = "git::https://code.rbi.tech/raiffeisen/ua-tf-aws-iam.git//modules/assumable_role//.?ref=v5.4.1"

  customer_policies       = [data.aws_iam_policy_document.microfrontend_github_runner_policy[0].json]
  prefix                  = local.iam_role_name
  enable_team_prefix      = false
  create_instance_profile = false
  trusted_role_arns       = ["arn:aws:iam::${var.microfrontend_github_runner_aws_acc_id}:role/${local.iam_role_name_common}"]
  tags                    = var.aws_tags
}
