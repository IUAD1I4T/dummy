# ua-tf-service-environment-resources
A Terraform module for provisioning environment specific resources of a service.

* Vault
    * Role
    * Policy
    * "Keep" secret

<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.2.0 |
| <a name="requirement_vault"></a> [vault](#requirement\_vault) | ~> 3.8.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_vault"></a> [vault](#provider\_vault) | 3.8.2 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [vault_generic_secret.springboot_security_secret](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/generic_secret) | resource |
| [vault_kubernetes_auth_backend_role.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/kubernetes_auth_backend_role) | resource |
| [vault_policy.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/policy) | resource |
| [vault_policy_document.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/policy_document) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_environment"></a> [environment](#input\_environment) | Environment | `string` | n/a | yes |
| <a name="input_service_name"></a> [service\_name](#input\_service\_name) | Application/service name | `string` | n/a | yes |
| <a name="input_tech_domain_name"></a> [tech\_domain\_name](#input\_tech\_domain\_name) | Technical domain name | `string` | n/a | yes |
| <a name="input_vault_kubernetes_backend_path"></a> [vault\_kubernetes\_backend\_path](#input\_vault\_kubernetes\_backend\_path) | Vault kubernetes backend path | `string` | `"kubernetes/"` | no |
| <a name="input_vault_url"></a> [vault\_url](#input\_vault\_url) | Vault URL e.g. - https://vault.dev.avalaunch.aval | `string` | n/a | yes |

## Outputs

No outputs.
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->