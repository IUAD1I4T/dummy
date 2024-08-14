# module "sentry" {
#   source             = "git::https://code.rbi.tech/raiffeisen/ua-tf-sentry.git?ref=v1.2.3"
#   environment        = var.environment
#   domain             = var.business_domain_name
#   tech_domain        = var.tech_domain_name
#   sentry_projects    = var.sentry_projects
#   ldap_host          = data.vault_generic_secret.ldap.data["ldap_host"]
#   ldap_bind_user     = data.vault_generic_secret.ldap.data["ldap_manager_dn"]
#   ldap_bind_password = data.vault_generic_secret.ldap.data["ldap_manager_password"]
# }
