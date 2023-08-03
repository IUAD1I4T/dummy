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
}

resource "postgresql_grant" "shared_rds_db_grant_connect_for_admins" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = postgresql_role.shared_rds_db_admins_role[0].name
  object_type = "database"
  privileges  = ["CONNECT", "CREATE", "TEMPORARY"]
}
resource "postgresql_grant" "shared_rds_db_grant_connect_for_readers" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = postgresql_role.shared_rds_db_readers_role[0].name
  object_type = "database"
  privileges  = ["CONNECT"]
}

resource "postgresql_grant" "shared_rds_db_grant_all_for_postgres" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = "postgres"
  schema      = "public"
  object_type = "schema"
  privileges  = ["CREATE", "USAGE"]
}

resource "postgresql_grant" "shared_rds_db_grant_all_for_admins" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = postgresql_role.shared_rds_db_admins_role[0].name
  schema      = "public"
  object_type = "schema"
  privileges  = ["CREATE", "USAGE"]
}

resource "postgresql_grant" "shared_rds_db_grant_usage_for_readers" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = postgresql_role.shared_rds_db_readers_role[0].name
  schema      = "public"
  object_type = "schema"
  privileges  = ["USAGE"]
}

resource "postgresql_grant" "shared_rds_db_revoke_public_schema_access" {
  count       = var.shared_rds_db_create ? 1 : 0
  database    = postgresql_database.shared_rds_service_db[0].name
  role        = "public"
  schema      = "public"
  object_type = "schema"
  privileges  = []
  depends_on = [
    postgresql_grant_role.shared_rds_db_grant_postgres_role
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
}

resource "postgresql_grant_role" "shared_rds_db_grant_roles" {
  for_each = var.shared_rds_db_create ? { for table_priv in local.shared_rds_db_account_roles : "${table_priv.account_name}" => table_priv } : {}

  role       = each.value.account_name
  grant_role = "${local.shared_rds_db_name}-${each.value.account_role}s"

  depends_on = [
    postgresql_role.shared_rds_db_account_role
  ]
}

resource "postgresql_grant_role" "shared_rds_db_grant_admin_roles" {
  count = var.shared_rds_db_create ? 1 : 0

  role       = postgresql_role.shared_rds_db_admins_role[0].name
  grant_role = "pg_write_all_data"
}

resource "postgresql_grant_role" "shared_rds_db_grant_admin_read_roles" {
  count = var.shared_rds_db_create ? 1 : 0

  role       = postgresql_role.shared_rds_db_admins_role[0].name
  grant_role = "pg_read_all_data"
}

resource "postgresql_grant_role" "shared_rds_db_grant_reader_roles" {
  count = var.shared_rds_db_create ? 1 : 0

  role       = postgresql_role.shared_rds_db_readers_role[0].name
  grant_role = "pg_read_all_data"
}
