locals {
  common_name = "${var.service_name}-${var.environment}"

  tech_domain_name = var.external_service ? "external" : var.tech_domain_name
  repository_name  = "ua-${var.tech_domain_name}-${var.service_name}"
  namespace        = "${var.tech_domain_name}-${var.environment}"

  ## Because "read" and "write" acls needs "describe" we delete duplicated describes acls to prevent deletion issues. 
  describe_to_topic_mapping = merge(
    { for topic in var.read_topics : "${topic}-describe" => topic },
  { for topic in var.write_topics : "${topic}-describe" => topic })

  pca_arn = coalesce(var.certificate_authority_arn, var.certificate_authority_arns_map[var.environment])

  shared_rds_db_account_roles = distinct(flatten([
    for i, account in var.shared_rds_db_accounts : {
      account_name = i
      account_role = account.role
    }
  ]))

  shared_rds_db_name = var.service_name

  shared_rds_endpoint = data.vault_generic_secret.shared_rds.data["host"]
}
