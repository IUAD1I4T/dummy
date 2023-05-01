data "github_repository" "deployment" {
  full_name = "${data.vault_generic_secret.github.data["owner"]}/ua-${local.tech_domain_name}-deployment"
  
}



resource "github_repository_file" "vault" {
  repository          = data.github_repository.deployment.name
  branch              = "main"
  file                = "${var.environment}/workload/${var.service_name}/${var.service_name}-vault.yaml"
  content = templatefile("${path.module}/template/configmap-vault.yaml", {
    service_name = var.service_name,
    tech_domain = local.tech_domain_name,
    environment = var.environment
  })
  commit_message      = "Vault template for service ${var.service_name} added"
  commit_author       = "rbua-bot"
  commit_email        = "rbua-bot@raiffeisen.ua"
  overwrite_on_create = false

  lifecycle {
    ignore_changes = [
      content
    ]
  }
}

resource "github_repository_file" "deployment" {
  repository          = data.github_repository.deployment.name
  branch              = "main"
  file                = "${var.environment}/workload/${var.service_name}/${var.service_name}.yaml"
  content = templatefile("${path.module}/template/argoApp.yaml", {
    service_name = var.service_name,
    tech_domain = local.tech_domain_name,
    environment = var.environment
  })
  commit_message      = "Deployment template for service ${var.service_name} added"
  commit_author       = "rbua-bot"
  commit_email        = "rbua-bot@raiffeisen.ua"
  overwrite_on_create = false

  lifecycle {
    ignore_changes = [
      content
    ]
  }
}
