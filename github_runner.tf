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
  github_organization            = var.github_organization
}

variable "use_service_account" {
  type        = bool
  description = "Whether a runner should have service account attached"
  default     = false
}

variable "common_account_id" {
  type        = string
  description = "Account ID where GH runners are created"
  default     = "136812256255"
}

variable "cicd_role_enabled" {
  type        = bool
  description = "If set to true runner has ua-tf-aws-cicd-role SA attached to the pod"
  default     = false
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
variable "github_url" {
  type        = string
  description = "(Required) Github URL e.g. - https://code.rbi.tech"
}

variable "github_org" {
  type        = string
  description = "(Required) Github ORG name e.g. - raiffeisen"
}

data "vault_generic_secret" "github_bot" {
  provider = vault.common
  path     = "secret/domain-provisioning/global/github-bot"
}

data "github_repository" "this" {
  full_name = "${var.github_organization}/${local.repository_name}"
}
