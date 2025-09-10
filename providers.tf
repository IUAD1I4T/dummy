provider "vault" {
  # It is strongly recommended to configure this provider through the
  # environment variables, so that each user can have
  # separate credentials set in the environment.
  #
  # Vault token that will be used by Terraform to authenticate.
  # May be set via the VAULT_TOKEN environment variable.
  # If none is otherwise supplied, Terraform will attempt to read it from ~/.vault-token
  # So you need to set VAULT_TOKEN environment variable  or login
  # to vault before using this module. Example:
  ### export VAULT_ADDR=https://vault.dev.avalaunch.aval
  ### vault login -method=ldap username=iuadxxxx
  address         = var.vault_url
  skip_tls_verify = var.vault_skip_tls_verify

  # Comment this section for local testing
  auth_login {
    path = var.vault_auth_login_path

    parameters = {
      role = var.vault_role_name
      jwt  = file(var.vault_jwt_path)
    }
  }
}

provider "vault" {
  alias = "common"
  # It is strongly recommended to configure this provider through the
  # environment variables, so that each user can have
  # separate credentials set in the environment.
  #
  # Vault token that will be used by Terraform to authenticate.
  # May be set via the VAULT_TOKEN environment variable.
  # If none is otherwise supplied, Terraform will attempt to read it from ~/.vault-token
  # So you need to set VAULT_TOKEN environment variable  or login
  # to vault before using this module. Example:
  ### export VAULT_ADDR=https://vault.dev.avalaunch.aval
  ### vault login -method=ldap username=iuadxxxx
  address         = var.common_vault_url
  skip_tls_verify = var.common_vault_skip_tls_verify

  # Comment this section for local testing
  auth_login {
    path = var.common_vault_auth_login_path

    parameters = {
      role      = var.common_vault_role_name
      jwt       = file(var.common_vault_jwt_path)
      token_ttl = "6h"
    }
  }
}

provider "kafka" {
  # To configure provider set next env variables:
  # 1. KAFKA_CLIENT_KEY
  # 2. KAFKA_CLIENT_CERTIFICATE
  #
  #   
  # Exmaple:
  ### export VAULT_ADDR=https://vault.dev.avalaunch.aval
  ### vault login -method=ldap username=iuadxxxx
  ### export KAFKA_CLIENT_KEY=$(vault kv get --field=key secret/jenkins/kafka-module-test)
  ### export KAFKA_CLIENT_CERT=$(vault kv get --field=certificate secret/jenkins/kafka-module-test)
  bootstrap_servers = var.kafka_brokers_list
  tls_enabled       = true
  client_cert       = base64decode(data.vault_generic_secret.kafka.data[var.certificate_path])
  client_key        = base64decode(data.vault_generic_secret.kafka.data[var.private_key_path])
}

provider "ldap" {
  # It is strongly recommended to configure this provider through the
  # environment variables, so that each user can have
  # separate credentials set in the environment.
  #
  ### LDAP_BIND_USER - LDAP username
  ### LDAP_BIND_PASSWORD - LDAP password
  url           = var.ldap_url
  bind_user     = data.vault_generic_secret.ldap.data["ldap_manager_dn"]
  bind_password = data.vault_generic_secret.ldap.data["ldap_manager_password"]
}

provider "ldap-groups" {
  host          = data.vault_generic_secret.ldap.data["ldap_host"]
  port          = var.ldap_port
  tls           = var.ldap_tls
  bind_user     = data.vault_generic_secret.ldap.data["ldap_manager_dn"]
  bind_password = data.vault_generic_secret.ldap.data["ldap_manager_password"]
}

provider "kubernetes" {
  host                   = data.aws_eks_cluster.eks_cluster.endpoint
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.eks_cluster.certificate_authority[0].data)
  token                  = data.aws_eks_cluster_auth.eks_cluster.token
}

provider "postgresql" {
  host            = try(data.vault_generic_secret.shared_rds[0].data["host"], "")
  port            = 5432
  database        = "postgres"
  username        = try(data.vault_generic_secret.shared_rds[0].data["username"], "")
  password        = try(data.vault_generic_secret.shared_rds[0].data["password"], "")
  sslmode         = "require"
  connect_timeout = 15
  superuser       = "false"
}

provider "sentry" {
  token    = try(data.vault_generic_secret.sentry[0].data["token"], "")
  base_url = try(data.vault_generic_secret.sentry[0].data["base_url"], "")
}

provider "github" {
  # It is strongly recommended to configure this provider through the
  # environment variables, so that each user can have
  # separate credentials set in the environment.
  #
  ### GITHUB_TOKEN - A GitHub OAuth/Personal Access Token
  base_url = var.github_url
  owner    = var.github_org
  token    = data.vault_generic_secret.github_bot.data["token"]
}
