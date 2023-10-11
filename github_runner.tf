resource "kubernetes_manifest" "action_runner_deployment" {
  count = var.is_system_tests && var.environment != "prod" ? 1 : 0
  manifest = {
    "apiVersion" = "actions.summerwind.dev/v1alpha1"
    "kind"       = "RunnerDeployment"
    "metadata" = {
      "labels" = {
        "created-by" = "service-provisioning-terragrunt"
        "used-by"    = "system-tests"
      }
      "name"      = local.repository_name
      "namespace" = local.namespace
    }
    "spec" = {
      "template" = {
        "metadata" = {
          "labels" = {
            "repository" = local.repository_name
            "team"       = "ua-${var.tech_domain_name}"
          }
        }
        "spec" = {
          "labels" = [
            "${var.github_organization}/${local.repository_name}-${var.environment}"
          ]
          "repository" = "${var.github_organization}/${local.repository_name}"
          "dockerdContainerResources" = {
            "limits" = {
              #"cpu"    = var.github_runner.dockerdContainerResources.requests.cpu
              "memory" = var.github_runner.dockerdContainerResources.limits.memory
            }
            "requests" = {
              "cpu"    = var.github_runner.dockerdContainerResources.requests.cpu
              "memory" = var.github_runner.dockerdContainerResources.requests.memory
            }
          }
          "resources" = {
            "limits" = {
              #"cpu"    = var.github_runner.resources.requests.cpu
              "memory" = var.github_runner.resources.limits.memory
            }
            "requests" = {
              "cpu"    = var.github_runner.resources.requests.cpu
              "memory" = var.github_runner.resources.requests.memory
            }
          }
          "nodeSelector" = {
            "pool" = var.github_runner.node_pool
          }
          "tolerations" = [
            {
              "effect"   = "NoSchedule"
              "key"      = var.github_runner.toleration
              "operator" = "Exists"
            },
          ]
        }
      }
    }
  }
}

resource "kubernetes_manifest" "action_runner_hpa" {
  count = var.is_system_tests && var.environment != "prod" ? 1 : 0
  manifest = {
    "apiVersion" = "actions.summerwind.dev/v1alpha1"
    "kind"       = "HorizontalRunnerAutoscaler"
    "metadata" = {
      "labels" = {
        "created-by" = "service-provisioning-terragrunt"
        "used-by"    = "system-tests"
      }
      "name"      = local.repository_name
      "namespace" = local.namespace
    }
    "spec" = {
      "maxReplicas" = var.github_runner.maxReplicas
      "minReplicas" = var.github_runner.minReplicas
      "metrics" = [
        {
          "repositoryNames" = [
            "${var.github_organization}/${local.repository_name}",
          ]
          "type" = "TotalNumberOfQueuedAndInProgressWorkflowRuns"
        },
      ]
      "scaleTargetRef" = {
        "name" = local.repository_name
      }
    }
  }
}

module "runners" {
  count = var.is_system_tests && var.environment != "prod" ? 1 : 0
  providers = {
    kubernetes = kubernetes.kubernetes_for_runners
  }
  source               = "git::https://code.rbi.tech/raiffeisen/ua-tf-k8s-cloudops-gh-runners?ref=v2.0.0"
  gh_team              = "ua-${var.tech_domain_name}"
  source_repository    = local.repository_name
  source_repository_id = data.github_repository.this.id
  runner_configs       = var.runner_configs
  use_service_account  = var.use_service_account
  common_account_id    = var.common_account_id
  cicd_role_enabled    = var.cicd_role_enabled
}

provider "kubernetes" {
  alias                  = "kubernetes_for_runners"
  host                   = data.aws_eks_cluster.eks_cluster.endpoint
  cluster_ca_certificate = file(var.cert_path)
  token                  = file(var.token_path)
}

variable "cert_path" {
  type        = string
  description = "Path to k8s CA certificate"
  default     = "/var/run/secrets/kubernetes.io/serviceaccount/ca.crt"
}

variable "token_path" {
  type        = string
  description = "Path to SA token"
  default     = "/var/run/secrets/kubernetes.io/serviceaccount/token"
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
