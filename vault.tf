resource "vault_kubernetes_auth_backend_role" "this" {
  count                            = var.external_service || var.is_lambda ? 0 : 1
  backend                          = var.vault_kubernetes_backend_path
  role_name                        = "app-${var.environment}-${local.tech_domain_name}-${var.service_name}"
  bound_service_account_names      = [var.service_name, "app-${var.environment}-${var.service_name}"]
  bound_service_account_namespaces = ["${local.tech_domain_name}-${var.environment}", "${local.tech_domain_name}-infra-${var.environment}", "${local.tech_domain_name}-data-${var.environment}", "${local.tech_domain_name}-feature-${var.environment}-*"]
  token_ttl                        = 300
  token_max_ttl                    = 300
  token_policies                   = [vault_policy.this[count.index].name]
}

resource "vault_policy" "this" {
  count  = var.external_service ? 0 : 1
  name   = "app-${var.environment}-${local.tech_domain_name}-${var.service_name}"
  policy = data.vault_policy_document.this.hcl
}

# shared rds db secrets

#secrets for additional accounts (accounts for external services access to DB in shared RDS) 
resource "vault_generic_secret" "shared_rds_db_account_secret" {
  for_each = var.shared_rds_db_create ? var.shared_rds_db_accounts : {}
  path     = "secret/service-internal-secrets/${var.environment}/${var.tech_domain_name}/${local.shared_rds_db_name}/shared-rds-accounts/${each.key}"

  data_json = <<EOT
{
  "port":   "5432",
  "endpoint": "${local.shared_rds_endpoint}",
  "db_name": "${local.shared_rds_db_name}",
  "username": "${each.key}",
  "password": "${random_password.shared_rds_db_account_password[each.key].result}"
}
EOT
}

#service secret for DB access
resource "vault_generic_secret" "service_account_secret" {
  count = var.shared_rds_db_create ? 1 : 0
  path  = "secret/service-internal-secrets/${var.environment}/${var.tech_domain_name}/${local.shared_rds_db_name}/shared-rds"

  data_json = <<EOT
{
  "port":   "5432",
  "endpoint": "${local.shared_rds_endpoint}",
  "db_name": "${local.shared_rds_db_name}",
  "username": "${local.shared_rds_db_name}",
  "password": "${random_password.shared_rds_db_service_role_password[0].result}"
}
EOT
}

resource "vault_generic_secret" "service_db_access_secret" {
  count = var.shared_rds_db_create ? 1 : 0
  path  = "secret/db/${var.environment}/${var.tech_domain_name}/${local.shared_rds_db_name}/shared-rds"

  data_json = <<EOT
{
  "port":   "5432",
  "endpoint": "${local.shared_rds_endpoint}",
  "db_name": "${local.shared_rds_db_name}",
  "username": "${local.shared_rds_db_name}",
  "password": "${random_password.shared_rds_db_service_role_password[0].result}"
}
EOT
}
