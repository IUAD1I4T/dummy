module "ldap_user" {
  #checkov:skip=CKV_TF_1:Ensure Terraform module sources use a commit hash
  source = "git::https://code.rbi.tech/raiffeisen/ua-tf-ldap-user.git?ref=v1.2.0"

  vault_secret_path = "secret/service-internal-secrets/${var.environment}/${local.tech_domain_name}/${var.service_name}/ad-bot"

  user_name        = "${local.tech_domain_name}-${var.service_name}-${var.environment}"
  user_description = "Bot created for service ${var.service_name} in tech-domain ${local.tech_domain_name} by Avalaunch service provisioner"
}
