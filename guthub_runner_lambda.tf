module "github_runner_assumed_iam_role" {
  #checkov:skip=CKV_TF_1
  count   = var.is_lambda ? 1 : 0
  source  = "terraform-aws-modules/iam/aws//modules/iam-assumable-role"
  version = "v5.28.0"

  role_name = "${local.repository_name}-${var.environment}-lambda-runner"

  create_role       = true
  role_requires_mfa = false

  trusted_role_arns = [
    "arn:aws:iam::${var.common_aws_account_id}:role/${local.repository_name}-lambda-runner",
  ]

  tags = var.aws_tags
}

### Lambda IAM
resource "aws_iam_policy" "lambda_policy" {
  count = var.is_lambda ? 1 : 0

  name        = "${local.repository_name}-${var.environment}-lambda-runner"
  path        = "/"
  description = "Github runner IAM policy for Lambda"
  policy      = data.aws_iam_policy_document.lambda_policy[0].json

  tags = var.aws_tags
}

resource "aws_iam_role_policy_attachment" "lambda_policy_attachment" {
  count = var.is_lambda ? 1 : 0

  role       = module.github_runner_assumed_iam_role[0].iam_role_name
  policy_arn = aws_iam_policy.lambda_policy[0].arn
}
