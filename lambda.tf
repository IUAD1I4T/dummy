module "lambda" {
  #checkov:skip=CKV_TF_1
  count  = var.is_lambda ? 1 : 0
  source = "git::https://code.rbi.tech/raiffeisen/ua-tf-aws-avalaunch-lambda.git?ref=v1.0.0"

  s3_bucket_create               = false
  name                           = "${local.repository_name}-${var.environment}"
  description                    = "Lambda function provisioned by AVALaunch Service Provisioner"
  iam_role_arn                   = var.lambda_iam_role_arn
  kms_key_arn                    = var.lambda_kms_key_arn
  architectures                  = var.lambda_architectures
  handler                        = var.lambda_handler
  memory_size                    = var.lambda_memory_size
  reserved_concurrent_executions = var.lambda_reserved_concurrent_executions
  runtime                        = var.lambda_runtime
  timeout                        = var.lambda_timeout
  event_source_mapping           = var.lambda_event_source_mapping
  allowed_triggers               = var.lambda_allowed_triggers

  environment_variables = merge(
    var.lambda_environment_variables,
    {
      LDAP_USERNAME = "${local.tech_domain_name}-${var.service_name}-${var.environment}",
      LDAP_PASSWORD = module.ldap_user.ad_bot_password
    }
  )

  tags = var.aws_tags
}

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

# Lambda logs
resource "elasticsearch_opensearch_role" "this" {
  count       = var.is_lambda ? 1 : 0
  role_name   = "${local.repository_name}-${var.environment}-write-lambda"
  description = "${local.repository_name}-${var.environment}-write lambda role"

  index_permissions {
    index_patterns  = ["*${var.tech_domain_name}-${var.environment}-*"]
    allowed_actions = ["write"]
  }
}

resource "elasticsearch_opensearch_roles_mapping" "this" {
  count       = var.is_lambda ? 1 : 0
  role_name   = elasticsearch_opensearch_role.this[0].role_name
  description = "${elasticsearch_opensearch_role.this[0].role_name} backend roles"
  backend_roles = [
    "${local.tech_domain_name}-${var.service_name}-${var.environment}"
  ]
}
