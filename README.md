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
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.3 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | 5.13.1 |
| <a name="requirement_github"></a> [github](#requirement\_github) | ~> 5.11 |
| <a name="requirement_kafka"></a> [kafka](#requirement\_kafka) | 0.5.1 |
| <a name="requirement_kubernetes"></a> [kubernetes](#requirement\_kubernetes) | ~> 2.23.0 |
| <a name="requirement_ldap"></a> [ldap](#requirement\_ldap) | 0.5.4 |
| <a name="requirement_ldap-groups"></a> [ldap-groups](#requirement\_ldap-groups) | >= 0.8 |
| <a name="requirement_port"></a> [port](#requirement\_port) | ~> 2.0.0 |
| <a name="requirement_postgresql"></a> [postgresql](#requirement\_postgresql) | 1.19.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | ~> 3.4 |
| <a name="requirement_sentry"></a> [sentry](#requirement\_sentry) | >= 0.13.1 |
| <a name="requirement_vault"></a> [vault](#requirement\_vault) | >= 3.8.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | 5.13.1 |
| <a name="provider_github"></a> [github](#provider\_github) | ~> 5.11 |
| <a name="provider_kafka"></a> [kafka](#provider\_kafka) | 0.5.1 |
| <a name="provider_postgresql"></a> [postgresql](#provider\_postgresql) | 1.19.0 |
| <a name="provider_random"></a> [random](#provider\_random) | ~> 3.4 |
| <a name="provider_vault"></a> [vault](#provider\_vault) | >= 3.8.0 |
| <a name="provider_vault.common"></a> [vault.common](#provider\_vault.common) | >= 3.8.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_iam"></a> [iam](#module\_iam) | git::https://code.rbi.tech/raiffeisen/ua-tf-aws-iam.git//modules/assumable_role//. | v5.4.1 |
| <a name="module_kafka_certificate"></a> [kafka\_certificate](#module\_kafka\_certificate) | git::https://code.rbi.tech/raiffeisen/ua-tf-kafka-certificates.git | v1.3.3 |
| <a name="module_kafka_topic"></a> [kafka\_topic](#module\_kafka\_topic) | git::https://code.rbi.tech/raiffeisen/ua-tf-kafka-topics.git | v1.1.0 |
| <a name="module_runners"></a> [runners](#module\_runners) | git::https://code.rbi.tech/raiffeisen/ua-tf-k8s-cloudops-gh-runners | v2.2.0 |
| <a name="module_sentry"></a> [sentry](#module\_sentry) | git::https://code.rbi.tech/raiffeisen/ua-tf-sentry.git | v1.2.4 |
| <a name="module_vault_secret_engine"></a> [vault\_secret\_engine](#module\_vault\_secret\_engine) | git::https://code.rbi.tech/raiffeisen/ua-tf-vault-pg-secret-engine.git// | v1.2.2 |

## Resources

| Name | Type |
|------|------|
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
| [vault_generic_secret.service_db_access_secret](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/generic_secret) | resource |
| [vault_generic_secret.shared_rds_db_account_secret](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/generic_secret) | resource |
| [vault_kubernetes_auth_backend_role.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/kubernetes_auth_backend_role) | resource |
| [vault_policy.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/policy) | resource |
| [aws_eks_cluster.eks_cluster](https://registry.terraform.io/providers/hashicorp/aws/5.13.1/docs/data-sources/eks_cluster) | data source |
| [aws_eks_cluster_auth.eks_cluster](https://registry.terraform.io/providers/hashicorp/aws/5.13.1/docs/data-sources/eks_cluster_auth) | data source |
| [aws_iam_policy_document.microfrontend_github_runner_policy](https://registry.terraform.io/providers/hashicorp/aws/5.13.1/docs/data-sources/iam_policy_document) | data source |
| [github_repository.this](https://registry.terraform.io/providers/integrations/github/latest/docs/data-sources/repository) | data source |
| [vault_generic_secret.getport](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) | data source |
| [vault_generic_secret.github_bot](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) | data source |
| [vault_generic_secret.kafka](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) | data source |
| [vault_generic_secret.ldap](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) | data source |
| [vault_generic_secret.sentry](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) | data source |
| [vault_generic_secret.shared_rds](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) | data source |
| [vault_policy_document.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/policy_document) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_aws_tags"></a> [aws\_tags](#input\_aws\_tags) | Tags for AWS resources created by module | `map(string)` | `{}` | no |
| <a name="input_business_domain_name"></a> [business\_domain\_name](#input\_business\_domain\_name) | Business domain name | `string` | n/a | yes |
| <a name="input_certificate_authority_arns_map"></a> [certificate\_authority\_arns\_map](#input\_certificate\_authority\_arns\_map) | Private CA ARNs(Shared by IT Security on org level) | `map(string)` | n/a | yes |
| <a name="input_certificate_path"></a> [certificate\_path](#input\_certificate\_path) | A key that identifies certificate in vault secret | `string` | `"client_cert_pem"` | no |
| <a name="input_certificate_validity_in_days"></a> [certificate\_validity\_in\_days](#input\_certificate\_validity\_in\_days) | How long certificate will be valid in days. | `number` | `395` | no |
| <a name="input_cicd_role_enabled"></a> [cicd\_role\_enabled](#input\_cicd\_role\_enabled) | If set to true runner has ua-tf-aws-cicd-role SA attached to the pod | `bool` | `false` | no |
| <a name="input_common_account_id"></a> [common\_account\_id](#input\_common\_account\_id) | Account ID where GH runners are created | `string` | `"136812256255"` | no |
| <a name="input_common_vault_auth_login_path"></a> [common\_vault\_auth\_login\_path](#input\_common\_vault\_auth\_login\_path) | Common Vault auth backend path | `string` | `"auth/kubernetes/login"` | no |
| <a name="input_common_vault_jwt_path"></a> [common\_vault\_jwt\_path](#input\_common\_vault\_jwt\_path) | Path where file with jwt token stored | `string` | `"/var/run/secrets/kubernetes.io/serviceaccount/token"` | no |
| <a name="input_common_vault_role_name"></a> [common\_vault\_role\_name](#input\_common\_vault\_role\_name) | Common Vault role name which will used for auth | `string` | `"domain-provisioning-gh-runner"` | no |
| <a name="input_common_vault_skip_tls_verify"></a> [common\_vault\_skip\_tls\_verify](#input\_common\_vault\_skip\_tls\_verify) | Skip tls verify | `bool` | `false` | no |
| <a name="input_common_vault_url"></a> [common\_vault\_url](#input\_common\_vault\_url) | Common Vault URL e.g. - https://vault.common.avalaunch.aval | `string` | n/a | yes |
| <a name="input_consumer_groups"></a> [consumer\_groups](#input\_consumer\_groups) | List of consumer groups to create | `list(string)` | `[]` | no |
| <a name="input_country_code"></a> [country\_code](#input\_country\_code) | The code of country | `string` | `"ua"` | no |
| <a name="input_eks_cluster_name"></a> [eks\_cluster\_name](#input\_eks\_cluster\_name) | Kubernetes cluster name to get configuration credentials for kubernetes provider | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment | `string` | n/a | yes |
| <a name="input_external_service"></a> [external\_service](#input\_external\_service) | Is service outside of AVALaunch | `bool` | `false` | no |
| <a name="input_github_org"></a> [github\_org](#input\_github\_org) | (Required) Github ORG name e.g. - raiffeisen | `string` | n/a | yes |
| <a name="input_github_organization"></a> [github\_organization](#input\_github\_organization) | GitHub organization name | `string` | `"raiffeisen"` | no |
| <a name="input_github_url"></a> [github\_url](#input\_github\_url) | (Required) Github URL e.g. - https://code.rbi.tech | `string` | n/a | yes |
| <a name="input_is_lambda"></a> [is\_lambda](#input\_is\_lambda) | Is this Lambda service | `bool` | `false` | no |
| <a name="input_is_microfrontend"></a> [is\_microfrontend](#input\_is\_microfrontend) | Is this a microfrontend? | `bool` | `false` | no |
| <a name="input_is_system_tests"></a> [is\_system\_tests](#input\_is\_system\_tests) | This service is system tests | `bool` | `false` | no |
| <a name="input_kafka_brokers_list"></a> [kafka\_brokers\_list](#input\_kafka\_brokers\_list) | Name of MSK cluster which service will use | `list(string)` | n/a | yes |
| <a name="input_kafka_create_certificate"></a> [kafka\_create\_certificate](#input\_kafka\_create\_certificate) | Switch for kafka certificate creation | `bool` | `false` | no |
| <a name="input_kafka_stream_enabled"></a> [kafka\_stream\_enabled](#input\_kafka\_stream\_enabled) | Enable kafka stream permissions for the service | `bool` | `false` | no |
| <a name="input_kafka_topics"></a> [kafka\_topics](#input\_kafka\_topics) | Topics definitions, include acls management | <pre>map(object({<br>    replication_factor = optional(string, "2")<br>    partitions_count   = optional(string, "6")<br><br>    config = optional(map(any))<br><br>    producers = optional(list(string), [])<br>    consumers = optional(list(string), [])<br>  }))</pre> | n/a | yes |
| <a name="input_ldap_port"></a> [ldap\_port](#input\_ldap\_port) | LDAP server port for provider. | `string` | `"636"` | no |
| <a name="input_ldap_tls"></a> [ldap\_tls](#input\_ldap\_tls) | Use or no TLS when connection to LDAP server from provider. | `bool` | `true` | no |
| <a name="input_ldap_url"></a> [ldap\_url](#input\_ldap\_url) | Environment | `string` | `"ldaps://aws-ldaps.its.rbua:636"` | no |
| <a name="input_metrics_type"></a> [metrics\_type](#input\_metrics\_type) | Metric type for HorizontalRunnerAutoscaler | `string` | `"TotalNumberOfQueuedAndInProgressWorkflowRuns"` | no |
| <a name="input_microfrontend_github_runner_aws_acc_id"></a> [microfrontend\_github\_runner\_aws\_acc\_id](#input\_microfrontend\_github\_runner\_aws\_acc\_id) | Id of account where github runner deployed | `string` | `""` | no |
| <a name="input_microfrontend_kong_s3_bucket_arn"></a> [microfrontend\_kong\_s3\_bucket\_arn](#input\_microfrontend\_kong\_s3\_bucket\_arn) | Kong s3 bucket arn where microfrontends will be pushed | `string` | `""` | no |
| <a name="input_microfrontend_kong_s3_bucket_basepath"></a> [microfrontend\_kong\_s3\_bucket\_basepath](#input\_microfrontend\_kong\_s3\_bucket\_basepath) | Base path in s3 buck for microfrontends | `string` | `""` | no |
| <a name="input_microfrontend_s3_kms_key_arn"></a> [microfrontend\_s3\_kms\_key\_arn](#input\_microfrontend\_s3\_kms\_key\_arn) | Arn of KMS key with which kong s3 encrypted | `string` | `""` | no |
| <a name="input_private_key_path"></a> [private\_key\_path](#input\_private\_key\_path) | A key that identifies private key in vault secret | `string` | `"client_key_pem"` | no |
| <a name="input_read_topics"></a> [read\_topics](#input\_read\_topics) | {Temporary} List of topics where created certificate has read access. Must be deleted after deprication old provisioning | `list(string)` | `[]` | no |
| <a name="input_runner_configs"></a> [runner\_configs](#input\_runner\_configs) | Github runners configuration | <pre>object({<br>    memory_request           = optional(string, "512Mi")<br>    memory_limit             = optional(string, "1Gi")<br>    cpu_request              = optional(string, "100m")<br>    dind_memory_request      = optional(string, "3Gi")<br>    dind_memory_limit        = optional(string, "8Gi")<br>    dind_cpu_request         = optional(string, "2")<br>    nodeSelector             = optional(string, "compute")<br>    toleration               = optional(string, "compute")<br>    minReplicas              = optional(string, "0")<br>    maxReplicas              = optional(string, "10")<br>    scaleUpTriggers_duration = optional(string, "5m0s")<br>  })</pre> | `{}` | no |
| <a name="input_sentry_projects"></a> [sentry\_projects](#input\_sentry\_projects) | Varieble for create sentry projects | <pre>list(object({<br>    name              = string<br>    platform          = string<br>    default_key       = optional(bool, true)<br>    default_rules     = optional(bool, true)<br>    digests_max_delay = optional(number, 1800)<br>    digests_min_delay = optional(number, 300)<br>    resolve_age       = optional(number, 720)<br>  }))</pre> | `[]` | no |
| <a name="input_service_name"></a> [service\_name](#input\_service\_name) | Application/service name | `string` | n/a | yes |
| <a name="input_shared_rds_db_accounts"></a> [shared\_rds\_db\_accounts](#input\_shared\_rds\_db\_accounts) | Shared RDS accounts definitions | <pre>map(object({<br>    role   = optional(string, "reader")<br>    tables = optional(map(any))<br>  }))</pre> | `{}` | no |
| <a name="input_shared_rds_db_create"></a> [shared\_rds\_db\_create](#input\_shared\_rds\_db\_create) | Is shared RDS should be created | `bool` | `false` | no |
| <a name="input_shared_rds_vault_secret_engine_ttl"></a> [shared\_rds\_vault\_secret\_engine\_ttl](#input\_shared\_rds\_vault\_secret\_engine\_ttl) | The maximum number of seconds to keep a connection alive for | `number` | `7200` | no |
| <a name="input_tech_domain_name"></a> [tech\_domain\_name](#input\_tech\_domain\_name) | Technical domain name | `string` | n/a | yes |
| <a name="input_use_service_account"></a> [use\_service\_account](#input\_use\_service\_account) | Whether a runner should have service account attached | `bool` | `false` | no |
| <a name="input_v1_provisioning_compatibility"></a> [v1\_provisioning\_compatibility](#input\_v1\_provisioning\_compatibility) | Save compatibility with v1 provisioner (Non DP/SP). | `bool` | `false` | no |
| <a name="input_vault_auth_login_path"></a> [vault\_auth\_login\_path](#input\_vault\_auth\_login\_path) | Vault auth backend path | `string` | `"auth/kubernetes-shared/login"` | no |
| <a name="input_vault_jwt_path"></a> [vault\_jwt\_path](#input\_vault\_jwt\_path) | Path where file with jwt token stored | `string` | `"/var/run/secrets/kubernetes.io/serviceaccount/token"` | no |
| <a name="input_vault_kubernetes_backend_path"></a> [vault\_kubernetes\_backend\_path](#input\_vault\_kubernetes\_backend\_path) | Vault Kubernetes backend path | `string` | `"kubernetes/"` | no |
| <a name="input_vault_role_name"></a> [vault\_role\_name](#input\_vault\_role\_name) | Vault role name which will used for auth | `string` | `"domain-provisioning-gh-runner"` | no |
| <a name="input_vault_skip_tls_verify"></a> [vault\_skip\_tls\_verify](#input\_vault\_skip\_tls\_verify) | Skip tls verify | `bool` | `false` | no |
| <a name="input_vault_url"></a> [vault\_url](#input\_vault\_url) | Vault URL e.g. - https://vault.dev.avalaunch.aval | `string` | n/a | yes |
| <a name="input_write_topics"></a> [write\_topics](#input\_write\_topics) | {Temporary} List of topics where created certificate has write access. Must be deleted after deprication old provisioning | `list(string)` | `[]` | no |

## Outputs

No outputs.
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
