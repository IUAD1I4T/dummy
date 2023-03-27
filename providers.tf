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
}

# provider "ldap" {
#   # It is strongly recommended to configure this provider through the
#   # environment variables, so that each user can have
#   # separate credentials set in the environment.
#   #
#   ### LDAP_BIND_USER - LDAP username
#   ### LDAP_BIND_PASSWORD - LDAP password
#   url           = var.ldap_url
#   bind_user     = var.bind_user
#   bind_password = var.bind_password
# }