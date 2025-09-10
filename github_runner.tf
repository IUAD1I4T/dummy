module "runners" {
  count             = var.is_system_tests && var.environment != "prod" ? 1 : 0
  source            = "git::https://code.rbi.tech/raiffeisen/ua-tf-k8s-cloudops-gh-runners?ref=v3.6.1"
  gh_team           = "${var.country_code}-${var.tech_domain_name}"
  source_repository = local.repository_name
  # mock repo ID to generate plan
  # https://jira.raiffeisen.ua/jira/browse/AVALANSUPP-13243
  source_repository_id           = coalesce(data.github_repository.this.repo_id, "mock_id")
  runner_configs                 = var.runner_configs
  use_service_account            = var.use_service_account
  common_account_id              = var.common_account_id
  cicd_role_enabled              = var.cicd_role_enabled
  github_action_runner_namespace = local.namespace
  is_system_tests                = var.is_system_tests
  environment                    = var.environment
  metrics_type                   = var.metrics_type
  github_organization            = var.github_org
}