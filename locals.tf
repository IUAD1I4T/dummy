locals {
  common_name              = "${var.service_name}-${var.environment}"
  getport_service_name     = "${var.service_name}-${var.tech_domain_name}-${var.environment}"
  getport_tech_domain_name = "${var.tech_domain_name}-${var.environment}"
  tech_domain_name         = var.external_service ? "external" : var.tech_domain_name
  repository_name          = "ua-${var.tech_domain_name}-${var.service_name}"
  namespace                = "${var.tech_domain_name}-${var.environment}"

  ## This part depends on service-global tf module, any changes should be made in both modules together.
  iam_role_name_suffix      = "runner"
  iam_role_name_limit       = 63
  repository_id_size        = length("-${coalesce(data.github_repository.this.repo_id, "mock_id")}")
  iam_role_name_suffix_size = length("-${local.iam_role_name_suffix}")

  ## Used for iam role name, limited because IAM role name should be less then 64 symbols
  truncated_repo_name_common = substr(local.repository_name, 0, local.iam_role_name_limit - local.repository_id_size - local.iam_role_name_suffix_size)
  iam_role_name_common       = "${local.truncated_repo_name_common}-${coalesce(data.github_repository.this.repo_id, "mock_id")}-${local.iam_role_name_suffix}"
  ###############

  environment_size = length("-${var.environment}")
  ## Used for iam role name, limited because IAM role name should be less then 64 symbols
  truncated_repo_name = substr(local.repository_name, 0, local.iam_role_name_limit - local.repository_id_size - local.environment_size - local.iam_role_name_suffix_size)

  ## CI for microfrontends depends on this name, if you change this pattern, please make same changes in CI
  iam_role_name = "${local.truncated_repo_name}-${coalesce(data.github_repository.this.repo_id, "mock_id")}-${var.environment}-${local.iam_role_name_suffix}"

  ## Because "read" and "write" acls needs "describe" we delete duplicated describes acls to prevent deletion issues. 
  describe_to_topic_mapping = merge(
    { for topic in var.read_topics : "${topic}-describe" => topic },
  { for topic in var.write_topics : "${topic}-describe" => topic })

  pca_arn = var.certificate_authority_arns_map[var.environment]

  shared_rds_db_account_roles = distinct(flatten([
    for i, account in var.shared_rds_db_accounts : {
      account_name = i
      account_role = account.role
    }
  ]))

  shared_rds_db_name = var.service_name

  ## This can be extended with OR operator if more aws resources will be needed in future
  ## e.g. - var.is_lambda || var.is_api_gateway || var.etc
  runner_iam_role_create = var.is_microfrontend

  shared_rds_endpoint = data.vault_generic_secret.shared_rds.data["host"]
}
