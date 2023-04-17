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
            "${var.github_organization}/${local.repository_name}",
            var.environment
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