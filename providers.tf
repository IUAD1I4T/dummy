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
  address = var.vault_url
}
