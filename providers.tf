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
  client_cert       = data.vault_generic_secret.kafka.data[var.certificate_path]
  client_key        = data.vault_generic_secret.kafka.data[var.private_key_path]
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

provider "elasticsearch" {
  # It is strongly recommended to configure this provider through the
  # environment variables, so that each user can have
  # separate credentials set in the environment.
  #
  ### ELASTICSEARCH_URL - Elasticsearch URL
  ### KIBANA_URL - URL to reach the Kibana API
  ### ELASTICSEARCH_USERNAME - Username to use to connect to elasticsearch using basic auth
  ### ELASTICSEARCH_PASSWORD - Password to use to connect to elasticsearch using basic auth
  ### ELASTICSEARCH_TOKEN - A bearer token or ApiKey for an Authorization header, e.g. Active Directory API key.
  insecure   = true ### TODO: use cacert_file instead of insecure - import cacert in ci/cd runtime of this module
  url        = var.elasticsearch_url
  kibana_url = var.kibana_url
  username   = data.vault_generic_secret.elasticsearch_bot.data["elasticsearch_username"]
  password   = data.vault_generic_secret.elasticsearch_bot.data["elasticsearch_password"]
}

provider "kubernetes" {
  host                   = data.aws_eks_cluster.eks_cluster.endpoint
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.eks_cluster.certificate_authority[0].data)
  token                  = data.aws_eks_cluster_auth.eks_cluster.token
}

provider "postgresql" {
  host            = data.vault_generic_secret.shared_rds.data["host"]
  port            = 5432
  database        = "postgres"
  username        = data.vault_generic_secret.shared_rds.data["username"]
  password        = data.vault_generic_secret.shared_rds.data["password"]
  sslmode         = "require"
  connect_timeout = 15
  superuser       = "false"
}
