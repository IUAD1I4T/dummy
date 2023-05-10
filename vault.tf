resource "vault_kubernetes_auth_backend_role" "this" {
  count                            = var.external_service ? 0 : 1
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
