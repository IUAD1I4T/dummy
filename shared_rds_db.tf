# Admins role (owner)
resource "postgresql_role" "shared_rds_db_admins_role" {
  count = var.shared_rds_db_create ? 1 : 0
  name  = format("%s-admins", local.shared_rds_db_name)
  lifecycle {
    ignore_changes = [
      roles,
    ]
  }
}

# grant postgres admin role 
resource "postgresql_grant_role" "shared_rds_db_grant_postgres_role" {
  count             = var.shared_rds_db_create ? 1 : 0
  role              = "postgres"
  grant_role        = postgresql_role.shared_rds_db_admins_role[0].name
  with_admin_option = true
  depends_on = [
    postgresql_role.shared_rds_db_account_role
  ]

}

# service role
resource "random_password" "shared_rds_db_service_role_password" {
  count            = var.shared_rds_db_create ? 1 : 0
  length           = "32"
  override_special = "!"
}

resource "postgresql_role" "shared_rds_db_service_role" {
  count    = var.shared_rds_db_create ? 1 : 0
  name     = local.shared_rds_db_name
  login    = true
  password = random_password.shared_rds_db_service_role_password[0].result
  roles    = [postgresql_role.shared_rds_db_admins_role[0].name]
  depends_on = [
    postgresql_role.shared_rds_db_admins_role
  ]
}

# readers role with grants
resource "postgresql_role" "shared_rds_db_readers_role" {
  count = var.shared_rds_db_create ? 1 : 0
  name  = format("%s-readers", local.shared_rds_db_name)
  lifecycle {
    ignore_changes = [
      roles,
    ]
  }
  depends_on = [
    postgresql_role.shared_rds_db_service_role
  ]
}

resource "postgresql_grant" "shared_rds_db_grant_connect_for_admins" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = postgresql_role.shared_rds_db_admins_role[0].name
  object_type = "database"
  privileges  = ["CONNECT", "CREATE", "TEMPORARY"]
  depends_on = [
    postgresql_grant_role.shared_rds_db_grant_reader_roles
  ]

}
resource "postgresql_grant" "shared_rds_db_grant_connect_for_readers" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = postgresql_role.shared_rds_db_readers_role[0].name
  object_type = "database"
  privileges  = ["CONNECT"]
  depends_on = [
    postgresql_grant.shared_rds_db_grant_connect_for_admins
  ]
}

resource "postgresql_grant" "shared_rds_db_grant_all_for_postgres" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = "postgres"
  schema      = postgresql_schema.service_schema[0].name
  object_type = "schema"
  privileges  = ["CREATE", "USAGE"]
  depends_on = [
    postgresql_grant.shared_rds_db_grant_connect_for_readers
  ]
}

resource "postgresql_grant" "shared_rds_db_grant_all_for_admins" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = postgresql_role.shared_rds_db_admins_role[0].name
  schema      = postgresql_schema.service_schema[0].name
  object_type = "schema"
  privileges  = ["CREATE", "USAGE"]
  depends_on = [
    postgresql_grant.shared_rds_db_grant_all_for_postgres
  ]
}

resource "postgresql_grant" "shared_rds_db_grant_usage_for_readers" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = postgresql_role.shared_rds_db_readers_role[0].name
  schema      = postgresql_schema.service_schema[0].name
  object_type = "schema"
  privileges  = ["USAGE"]
  depends_on = [
    postgresql_grant.shared_rds_db_grant_all_for_admins
  ]
}

resource "postgresql_grant" "shared_rds_db_revoke_public_schema_access" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = "public"
  schema      = postgresql_schema.service_schema[0].name
  object_type = "schema"
  privileges  = []
  depends_on = [
    postgresql_grant.shared_rds_db_grant_usage_for_readers
  ]
}


# db creation
resource "postgresql_database" "shared_rds_service_db" {
  count             = var.shared_rds_db_create ? 1 : 0
  name              = local.shared_rds_db_name
  lc_collate        = "en_US.UTF-8"
  connection_limit  = -1
  allow_connections = true
  owner             = postgresql_role.shared_rds_db_admins_role[0].name
}

resource "postgresql_schema" "service_schema" {
  count         = var.shared_rds_db_create ? 1 : 0
  name          = "public"
  database      = postgresql_database.shared_rds_service_db[0].name
  owner         = postgresql_role.shared_rds_db_admins_role[0].name
  if_not_exists = true
}

# external accounts for db 
resource "random_password" "shared_rds_db_account_password" {
  for_each = var.shared_rds_db_create ? var.shared_rds_db_accounts : {}

  length           = "32"
  override_special = "!"
}

resource "postgresql_role" "shared_rds_db_account_role" {
  for_each = var.shared_rds_db_create ? var.shared_rds_db_accounts : {}
  name     = each.key
  login    = true
  password = random_password.shared_rds_db_account_password[each.key].result

  lifecycle {
    ignore_changes = [
      roles,
    ]
  }
  depends_on = [
    postgresql_role.shared_rds_db_readers_role
  ]
}

resource "postgresql_grant_role" "shared_rds_db_grant_roles" {
  for_each = var.shared_rds_db_create ? { for table_priv in local.shared_rds_db_account_roles : table_priv.account_name => table_priv } : {}

  role       = each.value.account_name
  grant_role = "${local.shared_rds_db_name}-${each.value.account_role}s"

  depends_on = [
    postgresql_grant_role.shared_rds_db_grant_postgres_role
  ]
}

resource "postgresql_grant_role" "shared_rds_db_grant_admin_roles" {
  count = var.shared_rds_db_create ? 1 : 0

  role       = postgresql_role.shared_rds_db_admins_role[0].name
  grant_role = "pg_write_all_data"
  depends_on = [
    postgresql_grant_role.shared_rds_db_grant_roles
  ]
}

resource "postgresql_grant_role" "shared_rds_db_grant_admin_read_role" {
  count = var.shared_rds_db_create ? 1 : 0

  role       = postgresql_role.shared_rds_db_admins_role[0].name
  grant_role = "pg_read_all_data"
  depends_on = [
    postgresql_grant_role.shared_rds_db_grant_admin_roles
  ]
}

resource "postgresql_grant_role" "shared_rds_db_grant_reader_roles" {
  count = var.shared_rds_db_create ? 1 : 0

  role       = postgresql_role.shared_rds_db_readers_role[0].name
  grant_role = "pg_read_all_data"
  depends_on = [
    postgresql_grant_role.shared_rds_db_grant_admin_read_role
  ]
}

module "vault_secret_engine" {
  count = var.shared_rds_db_create ? 1 : 0
  #checkov:skip=CKV_TF_1:Ensure Terraform module sources use a commit hash
  source = "git::https://code.rbi.tech/raiffeisen/ua-tf-vault-pg-secret-engine.git//?ref=v1.3.0"

  db_host = try(data.vault_generic_secret.shared_rds[0].data["host"])
  db_port = 5432
  db_user = try(data.vault_generic_secret.shared_rds[0].data["username"], "")
  db_pass = try(data.vault_generic_secret.shared_rds[0].data["password"], "")
  db_name = postgresql_database.shared_rds_service_db[0].name

  ## Path where database mount located
  backend_path = "postgres"
  ## Added like prefix to roles names e.g. var.rds_identifier-admin
  rds_identifier = postgresql_database.shared_rds_service_db[0].name
  ## Additional prefix, used(only if defined) to build role name e.g. var.roles_name_prefix-var.rds_identifier-admin. In Avalaunch case needed for tech-domain definition.
  roles_name_prefix = "${var.tech_domain_name}-shared-${var.environment}"

  max_connection_lifetime = var.shared_rds_vault_secret_engine_ttl

}
