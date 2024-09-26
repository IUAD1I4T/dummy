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
    path         = "secret/db/${var.environment}/${local.tech_domain_name}/${var.service_name}/*"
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

data "aws_iam_policy_document" "microfrontend_github_runner_policy" {
  count = local.runner_iam_role_create ? 1 : 0

  statement {
    sid    = "AllowS3usage"
    effect = "Allow"
    actions = [
      "s3:GetBucketLocation",
      "s3:GetObject",
      "s3:ListBucketMultipartUploads",
      "s3:AbortMultipartUpload",
      "s3:PutObject",
      "s3:ListBucket",
      "s3:ListMultipartUploadParts"
    ]
    resources = [
      "${var.microfrontend_kong_s3_bucket_arn}/${var.microfrontend_kong_s3_bucket_basepath}/${var.business_domain_name}/${var.tech_domain_name}/${var.service_name}/*"
    ]
  }

  statement {
    sid    = "AllowS3list"
    effect = "Allow"
    actions = [
      "s3:ListBucket"
    ]
    resources = [
      var.microfrontend_kong_s3_bucket_arn
    ]
  }

  statement {
    sid    = "AllowKMSusage"
    effect = "Allow"
    actions = [
      "kms:DescribeKey",
      "kms:GenerateDataKey",
      "kms:Decrypt"
    ]
    resources = [
      var.microfrontend_s3_kms_key_arn
    ]
  }
}

data "vault_generic_secret" "sentry" {
  provider = vault.common
  path     = "secret/domain-provisioning/global/sentry"
}

data "vault_generic_secret" "getport" {
  provider = vault.common
  path     = "secret/domain-provisioning/global/getport"
}