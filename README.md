# ua-tf-service-environment-resources
A Terraform module for provisioning environment specific resources of a service.

* `Vault`
    * Role
    * Policy
* `Active Directory` bot user.
* `Kafka`
    * Certificate
    * Topics and access to them
* Shared RDS database
    * Database
    * Credentials for external services
    * Vault secrets
    
<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.3.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 5 |
| <a name="requirement_elasticsearch"></a> [elasticsearch](#requirement\_elasticsearch) | ~> 2.0.0 |
| <a name="requirement_kafka"></a> [kafka](#requirement\_kafka) | 0.5.1 |
| <a name="requirement_kubernetes"></a> [kubernetes](#requirement\_kubernetes) | ~> 2.23.0 |
| <a name="requirement_ldap"></a> [ldap](#requirement\_ldap) | 0.5.4 |
| <a name="requirement_postgresql"></a> [postgresql](#requirement\_postgresql) | 1.19.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | ~> 3.4.3 |
| <a name="requirement_vault"></a> [vault](#requirement\_vault) | ~> 3.8.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | ~> 5 |
| <a name="provider_elasticsearch"></a> [elasticsearch](#provider\_elasticsearch) | ~> 2.0.0 |
| <a name="provider_kafka"></a> [kafka](#provider\_kafka) | 0.5.1 |
| <a name="provider_kubernetes"></a> [kubernetes](#provider\_kubernetes) | ~> 2.23.0 |
| <a name="provider_postgresql"></a> [postgresql](#provider\_postgresql) | 1.19.0 |
| <a name="provider_random"></a> [random](#provider\_random) | ~> 3.4.3 |
| <a name="provider_vault"></a> [vault](#provider\_vault) | ~> 3.8.0 |
| <a name="provider_vault.common"></a> [vault.common](#provider\_vault.common) | ~> 3.8.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_github_runner_assumed_iam_role"></a> [github\_runner\_assumed\_iam\_role](#module\_github\_runner\_assumed\_iam\_role) | terraform-aws-modules/iam/aws//modules/iam-assumable-role | v5.28.0 |
| <a name="module_kafka_certificate"></a> [kafka\_certificate](#module\_kafka\_certificate) | git::https://code.rbi.tech/raiffeisen/ua-tf-kafka-certificates.git | v1.1.1 |
| <a name="module_kafka_topic"></a> [kafka\_topic](#module\_kafka\_topic) | git::https://code.rbi.tech/raiffeisen/ua-tf-kafka-topics.git | v1.0.0 |
| <a name="module_lambda"></a> [lambda](#module\_lambda) | git::https://code.rbi.tech/raiffeisen/ua-tf-aws-avalaunch-lambda.git | v1.0.0 |
| <a name="module_ldap_user"></a> [ldap\_user](#module\_ldap\_user) | git::https://code.rbi.tech/raiffeisen/ua-tf-ldap-user.git | v1.2.0 |

## Resources

| Name | Type |
|------|------|
| [aws_iam_policy.lambda_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_role_policy_attachment.lambda_policy_attachment](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [elasticsearch_opensearch_role.this](https://registry.terraform.io/providers/phillbaker/elasticsearch/latest/docs/resources/opensearch_role) | resource |
| [elasticsearch_opensearch_roles_mapping.this](https://registry.terraform.io/providers/phillbaker/elasticsearch/latest/docs/resources/opensearch_roles_mapping) | resource |
| [kafka_acl.cluster_describe](https://registry.terraform.io/providers/Mongey/kafka/0.5.1/docs/resources/acl) | resource |
| [kafka_acl.cluster_idempotent_write](https://registry.terraform.io/providers/Mongey/kafka/0.5.1/docs/resources/acl) | resource |
| [kafka_acl.describe](https://registry.terraform.io/providers/Mongey/kafka/0.5.1/docs/resources/acl) | resource |
| [kafka_acl.feature_group_describe](https://registry.terraform.io/providers/Mongey/kafka/0.5.1/docs/resources/acl) | resource |
| [kafka_acl.feature_group_read](https://registry.terraform.io/providers/Mongey/kafka/0.5.1/docs/resources/acl) | resource |
| [kafka_acl.group_describe](https://registry.terraform.io/providers/Mongey/kafka/0.5.1/docs/resources/acl) | resource |
| [kafka_acl.group_read](https://registry.terraform.io/providers/Mongey/kafka/0.5.1/docs/resources/acl) | resource |
| [kafka_acl.kafka_stream](https://registry.terraform.io/providers/Mongey/kafka/0.5.1/docs/resources/acl) | resource |
| [kafka_acl.read](https://registry.terraform.io/providers/Mongey/kafka/0.5.1/docs/resources/acl) | resource |
| [kafka_acl.write](https://registry.terraform.io/providers/Mongey/kafka/0.5.1/docs/resources/acl) | resource |
| [kubernetes_manifest.action_runner_deployment](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/manifest) | resource |
| [kubernetes_manifest.action_runner_hpa](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/manifest) | resource |
| [postgresql_database.shared_rds_service_db](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/database) | resource |
| [postgresql_grant.shared_rds_db_grant_all_for_admins](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant) | resource |
| [postgresql_grant.shared_rds_db_grant_all_for_postgres](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant) | resource |
| [postgresql_grant.shared_rds_db_grant_connect_for_admins](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant) | resource |
| [postgresql_grant.shared_rds_db_grant_connect_for_readers](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant) | resource |
| [postgresql_grant.shared_rds_db_grant_usage_for_readers](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant) | resource |
| [postgresql_grant.shared_rds_db_revoke_public_schema_access](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant) | resource |
| [postgresql_grant_role.shared_rds_db_grant_admin_read_role](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant_role) | resource |
| [postgresql_grant_role.shared_rds_db_grant_admin_roles](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant_role) | resource |
| [postgresql_grant_role.shared_rds_db_grant_postgres_role](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant_role) | resource |
| [postgresql_grant_role.shared_rds_db_grant_reader_roles](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant_role) | resource |
| [postgresql_grant_role.shared_rds_db_grant_roles](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/grant_role) | resource |
| [postgresql_role.shared_rds_db_account_role](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/role) | resource |
| [postgresql_role.shared_rds_db_admins_role](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/role) | resource |
| [postgresql_role.shared_rds_db_readers_role](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/role) | resource |
| [postgresql_role.shared_rds_db_service_role](https://registry.terraform.io/providers/cyrilgdn/postgresql/1.19.0/docs/resources/role) | resource |
| [random_password.shared_rds_db_account_password](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/password) | resource |
| [random_password.shared_rds_db_service_role_password](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/password) | resource |
| [vault_generic_secret.service_account_secret](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/generic_secret) | resource |
| [vault_generic_secret.shared_rds_db_account_secret](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/generic_secret) | resource |
| [vault_kubernetes_auth_backend_role.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/kubernetes_auth_backend_role) | resource |
| [vault_ldap_auth_backend_user.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/ldap_auth_backend_user) | resource |
| [vault_policy.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/policy) | resource |
| [aws_eks_cluster.eks_cluster](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/eks_cluster) | data source |
| [aws_eks_cluster_auth.eks_cluster](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/eks_cluster_auth) | data source |
| [aws_iam_policy_document.lambda_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [vault_generic_secret.elasticsearch_bot](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) | data source |
| [vault_generic_secret.kafka](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) | data source |
| [vault_generic_secret.ldap](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) | data source |
| [vault_generic_secret.shared_rds](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) | data source |
| [vault_policy_document.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/policy_document) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_aws_tags"></a> [aws\_tags](#input\_aws\_tags) | Tags for AWS resources created by module | `map(string)` | `{}` | no |
| <a name="input_business_domain_name"></a> [business\_domain\_name](#input\_business\_domain\_name) | Business domain name | `string` | n/a | yes |
| <a name="input_certificate_authority_arn"></a> [certificate\_authority\_arn](#input\_certificate\_authority\_arn) | Private CA ARN(Shared by IT Security on org level) | `string` | `""` | no |
| <a name="input_certificate_authority_arns_map"></a> [certificate\_authority\_arns\_map](#input\_certificate\_authority\_arns\_map) | Private CA ARNs(Shared by IT Security on org level) | `map(string)` | n/a | yes |
| <a name="input_certificate_path"></a> [certificate\_path](#input\_certificate\_path) | A key that identifies certificate in vault secret | `string` | `"certificate"` | no |
| <a name="input_certificate_validity_in_days"></a> [certificate\_validity\_in\_days](#input\_certificate\_validity\_in\_days) | How long certificate will be valid in days. | `number` | `395` | no |
| <a name="input_common_aws_account_id"></a> [common\_aws\_account\_id](#input\_common\_aws\_account\_id) | AWS account id of common account | `string` | n/a | yes |
| <a name="input_common_vault_auth_login_path"></a> [common\_vault\_auth\_login\_path](#input\_common\_vault\_auth\_login\_path) | Common Vault auth backend path | `string` | `"auth/kubernetes/login"` | no |
| <a name="input_common_vault_jwt_path"></a> [common\_vault\_jwt\_path](#input\_common\_vault\_jwt\_path) | Path where file with jwt token stored | `string` | `"/var/run/secrets/kubernetes.io/serviceaccount/token"` | no |
| <a name="input_common_vault_role_name"></a> [common\_vault\_role\_name](#input\_common\_vault\_role\_name) | Common Vault role name which will used for auth | `string` | `"domain-provisioning-gh-runner"` | no |
| <a name="input_common_vault_skip_tls_verify"></a> [common\_vault\_skip\_tls\_verify](#input\_common\_vault\_skip\_tls\_verify) | Skip tls verify | `bool` | `false` | no |
| <a name="input_common_vault_url"></a> [common\_vault\_url](#input\_common\_vault\_url) | Common Vault URL e.g. - https://vault.common.avalaunch.aval | `string` | n/a | yes |
| <a name="input_consumer_groups"></a> [consumer\_groups](#input\_consumer\_groups) | List of consumer groups to create | `list(string)` | `[]` | no |
| <a name="input_eks_cluster_name"></a> [eks\_cluster\_name](#input\_eks\_cluster\_name) | Kubernetes cluster name to get configuration credentials for kubernetes provider | `string` | n/a | yes |
| <a name="input_elasticsearch_url"></a> [elasticsearch\_url](#input\_elasticsearch\_url) | Elasticsearch URL e.g. - https://logs-client.dev.avalaunch.aval | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment | `string` | n/a | yes |
| <a name="input_external_service"></a> [external\_service](#input\_external\_service) | Is service outside of AVALaunch | `bool` | `false` | no |
| <a name="input_github_organization"></a> [github\_organization](#input\_github\_organization) | GitHub organization name | `string` | `"raiffeisen"` | no |
| <a name="input_github_runner"></a> [github\_runner](#input\_github\_runner) | n/a | <pre>object({<br><br>    minReplicas = optional(string, "0")<br>    maxReplicas = optional(string, "10")<br><br>    node_pool  = optional(string, "compute")<br>    toleration = optional(string, "compute")<br><br>    ## How long runner can be free(without jobs), before scaledown.<br>    scaleUpDuration = optional(string, "5m0s")<br><br>    dockerdContainerResources = optional(object({<br><br>      requests = optional(object({<br>        cpu    = optional(string, "2")<br>        memory = optional(string, "3Gi")<br>      }), {})<br><br>      limits = optional(object({<br>        cpu    = optional(string, "4")<br>        memory = optional(string, "8Gi")<br>      }), {})<br><br>    }))<br><br>    resources = optional(object({<br><br>      requests = optional(object({<br>        cpu    = optional(string, "100m")<br>        memory = optional(string, "512Mi")<br>      }), {})<br><br>      limits = optional(object({<br>        cpu    = optional(string, "500m")<br>        memory = optional(string, "1Gi")<br>      }), {})<br><br>    }))<br>  })</pre> | `{}` | no |
| <a name="input_is_lambda"></a> [is\_lambda](#input\_is\_lambda) | Is this Lambda service | `bool` | `false` | no |
| <a name="input_is_system_tests"></a> [is\_system\_tests](#input\_is\_system\_tests) | This service is system tests | `bool` | `false` | no |
| <a name="input_kafka_brokers_list"></a> [kafka\_brokers\_list](#input\_kafka\_brokers\_list) | Name of MSK cluster which service will use | `list(string)` | n/a | yes |
| <a name="input_kafka_create_certificate"></a> [kafka\_create\_certificate](#input\_kafka\_create\_certificate) | Switch for kafka certificate creation | `bool` | `false` | no |
| <a name="input_kafka_stream_enabled"></a> [kafka\_stream\_enabled](#input\_kafka\_stream\_enabled) | Enable kafka stream permissions for the service | `bool` | `false` | no |
| <a name="input_kafka_topics"></a> [kafka\_topics](#input\_kafka\_topics) | Topics definitions, include acls management | <pre>map(object({<br>    replication_factor = optional(string, "2")<br>    partitions_count   = optional(string, "6")<br><br>    config = optional(map(any))<br><br>    producers = optional(list(string), [])<br>    consumers = optional(list(string), [])<br>  }))</pre> | n/a | yes |
| <a name="input_kibana_url"></a> [kibana\_url](#input\_kibana\_url) | Kibana URL e.g. - https://logs.dev.avalaunch.aval | `string` | n/a | yes |
| <a name="input_lambda_allowed_triggers"></a> [lambda\_allowed\_triggers](#input\_lambda\_allowed\_triggers) | Map of allowed triggers to create Lambda permissions | <pre>map(object({<br>    statement_id = optional(string, null)<br>    principal    = optional(string, null)<br>    source_arn   = optional(string, null)<br>  }))</pre> | `{}` | no |
| <a name="input_lambda_architectures"></a> [lambda\_architectures](#input\_lambda\_architectures) | Instruction set architecture for your Lambda function. Valid values are x86\_64 and arm64. Default is x86\_64. Removing this attribute, function's architecture stay the same. | `list(string)` | <pre>[<br>  "x86_64"<br>]</pre> | no |
| <a name="input_lambda_environment_variables"></a> [lambda\_environment\_variables](#input\_lambda\_environment\_variables) | Map of environment variables that are accessible from the function code during execution | `map(string)` | `{}` | no |
| <a name="input_lambda_event_source_mapping"></a> [lambda\_event\_source\_mapping](#input\_lambda\_event\_source\_mapping) | Map of event source mapping | <pre>map(object({<br>    event_source_arn                   = optional(string, null)<br>    batch_size                         = optional(number, null)<br>    maximum_batching_window_in_seconds = optional(number, null)<br>    enabled                            = optional(bool, true)<br>    starting_position                  = optional(string, null)<br>    starting_position_timestamp        = optional(string, null)<br>    parallelization_factor             = optional(number, null)<br>    maximum_retry_attempts             = optional(number, null)<br>    maximum_record_age_in_seconds      = optional(number, null)<br>    bisect_batch_on_function_error     = optional(bool, null)<br>    topics                             = optional(list(string), null)<br>    queues                             = optional(list(string), null)<br>    function_response_types            = optional(list(string), null)<br><br>    filter_criteria = optional(list(any))<br>  }))</pre> | `{}` | no |
| <a name="input_lambda_handler"></a> [lambda\_handler](#input\_lambda\_handler) | Function entrypoint in your code | `string` | n/a | yes |
| <a name="input_lambda_iam_role_arn"></a> [lambda\_iam\_role\_arn](#input\_lambda\_iam\_role\_arn) | IAM role arn to attach to Lambda | `string` | n/a | yes |
| <a name="input_lambda_kms_key_arn"></a> [lambda\_kms\_key\_arn](#input\_lambda\_kms\_key\_arn) | KMS key arn to attach to Lambda | `string` | n/a | yes |
| <a name="input_lambda_memory_size"></a> [lambda\_memory\_size](#input\_lambda\_memory\_size) | Amount of memory in MB your Lambda Function can use at runtime. Defaults to 128 | `number` | `128` | no |
| <a name="input_lambda_reserved_concurrent_executions"></a> [lambda\_reserved\_concurrent\_executions](#input\_lambda\_reserved\_concurrent\_executions) | Amount of reserved concurrent executions for this lambda function. A value of 0 disables lambda from being triggered and -1 removes any concurrency limitations. Defaults to Unreserved Concurrency Limits -1 | `number` | `-1` | no |
| <a name="input_lambda_runtime"></a> [lambda\_runtime](#input\_lambda\_runtime) | Identifier of the function's runtime | `string` | n/a | yes |
| <a name="input_lambda_timeout"></a> [lambda\_timeout](#input\_lambda\_timeout) | The amount of time your Lambda Function has to run in seconds | `number` | `3` | no |
| <a name="input_ldap_url"></a> [ldap\_url](#input\_ldap\_url) | Environment | `string` | `"ldaps://aws-ldaps.its.rbua:636"` | no |
| <a name="input_private_key_path"></a> [private\_key\_path](#input\_private\_key\_path) | A key that identifies private key in vault secret | `string` | `"key"` | no |
| <a name="input_read_topics"></a> [read\_topics](#input\_read\_topics) | {Temporary} List of topics where created certificate has read access. Must be deleted after deprication old provisioning | `list(string)` | `[]` | no |
| <a name="input_service_name"></a> [service\_name](#input\_service\_name) | Application/service name | `string` | n/a | yes |
| <a name="input_shared_rds_db_accounts"></a> [shared\_rds\_db\_accounts](#input\_shared\_rds\_db\_accounts) | Shared RDS accounts definitions | <pre>map(object({<br>    role   = optional(string, "reader")<br>    tables = optional(map(any))<br>  }))</pre> | `{}` | no |
| <a name="input_shared_rds_db_create"></a> [shared\_rds\_db\_create](#input\_shared\_rds\_db\_create) | Is shared RDS should be created | `bool` | `false` | no |
| <a name="input_tech_domain_name"></a> [tech\_domain\_name](#input\_tech\_domain\_name) | Technical domain name | `string` | n/a | yes |
| <a name="input_vault_auth_login_path"></a> [vault\_auth\_login\_path](#input\_vault\_auth\_login\_path) | Vault auth backend path | `string` | `"auth/kubernetes-common/login"` | no |
| <a name="input_vault_jwt_path"></a> [vault\_jwt\_path](#input\_vault\_jwt\_path) | Path where file with jwt token stored | `string` | `"/var/run/secrets/kubernetes.io/serviceaccount/token"` | no |
| <a name="input_vault_kubernetes_backend_path"></a> [vault\_kubernetes\_backend\_path](#input\_vault\_kubernetes\_backend\_path) | Vault Kubernetes backend path | `string` | `"kubernetes/"` | no |
| <a name="input_vault_ldap_backend_path"></a> [vault\_ldap\_backend\_path](#input\_vault\_ldap\_backend\_path) | Vault LDAP backend path | `string` | `"ldap/"` | no |
| <a name="input_vault_role_name"></a> [vault\_role\_name](#input\_vault\_role\_name) | Vault role name which will used for auth | `string` | `"domain-provisioning-gh-runner"` | no |
| <a name="input_vault_skip_tls_verify"></a> [vault\_skip\_tls\_verify](#input\_vault\_skip\_tls\_verify) | Skip tls verify | `bool` | `false` | no |
| <a name="input_vault_url"></a> [vault\_url](#input\_vault\_url) | Vault URL e.g. - https://vault.dev.avalaunch.aval | `string` | n/a | yes |
| <a name="input_write_topics"></a> [write\_topics](#input\_write\_topics) | {Temporary} List of topics where created certificate has write access. Must be deleted after deprication old provisioning | `list(string)` | `[]` | no |

## Outputs

No outputs.
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->