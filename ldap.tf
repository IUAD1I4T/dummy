module "ldap_user" {
  source = "git::https://code.rbi.tech/raiffeisen/ua-tf-ldap-user.git?ref=v1.0.0"

  vault_url         = var.vault_url
  vault_secret_path = "secret/service-internal-secrets/${var.environment}/${var.tech_domain_name}/${var.service_name}/ad-bot"

  user_name        = "${var.tech_domain_name}-${var.service_name}-${var.environment}"
  user_description = "Bot created for service ${var.service_name} in tech-domain ${var.tech_domain_name} by Avalaunch service provisioner"
}