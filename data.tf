data "vault_policy_document" "this" {
  ## Access to common domain secrets
  rule {
    path         = "secret/service-internal-secrets/${var.environment}/${local.tech_domain_name}/common/*"
    capabilities = ["read"]
  }
  ## Access to personal service secrets
  rule {
    path         = "secret/service-internal-secrets/${var.environment}/${local.tech_domain_name}/${var.service_name}/*"
    capabilities = ["read"]
  }

  ## Access to postgres secrets. Must be removed after db.avalaunch.aval decommission.
  rule {
    path         = "secret/db/${var.environment}/${var.service_name}/*"
    capabilities = ["read"]
  }

  ## Acess to minio secrets. Must be removed after minio.avalaunch.aval decommission.
  rule {
    path         = "secret/minio/${var.environment}/${var.service_name}"
    capabilities = ["read"]
  }

  ## Acess to old kafka secrets(keystores). Must be removed after full migration from old service provisioner.
  rule {
    path         = "secret/kafka/${var.environment}/${local.tech_domain_name}/${var.service_name}"
    capabilities = ["read"]
  }

  ## Acess to old kafka secrets(keystores). Must be removed after full migration from old service provisioner.
  rule {
    path         = "secret/kafka/${var.environment}/${var.service_name}"
    capabilities = ["read"]
  }

  ## Acess to new kafka secrets(keystores). 
  rule {
    path         = "secret/msk/${var.environment}/${local.tech_domain_name}/${var.service_name}"
    capabilities = ["read"]
  }
}

data "vault_generic_secret" "kafka" {
  provider = vault.common
  path     = "secret/domain-provisioning/${var.environment}/kafka"
}

data "vault_generic_secret" "ldap" {
  provider = vault.common
  path     = "secret/domain-provisioning/global/ldap-bot"
}

data "aws_eks_cluster" "eks_cluster" {
  name = var.eks_cluster_name
}

data "aws_eks_cluster_auth" "eks_cluster" {
  name = var.eks_cluster_name
}

data "vault_generic_secret" "shared_rds" {
  provider = vault.common
  path     = "secret/domain-provisioning/${var.environment}/shared-rds/${var.business_domain_name}"
}

data "aws_iam_policy_document" "lambda_policy" {
  count = var.is_lambda ? 1 : 0

  statement {
    sid    = "AllowLambdaUpdate"
    effect = "Allow"
    actions = [
      "lambda:UpdateFunctionCode"
    ]
    resources = [
      module.lambda[0].function_arn
    ]
  }

  statement {
    sid    = "AllowKMSUsage"
    effect = "Allow"
    actions = [
      "kms:Decrypt"
    ]
    resources = [
      var.var.lambda_kms_key_arn
    ]
  }
}
