
###################### Service  #############################
variable "environment" {
  description = "Environment"
  type        = string
}

variable "service_name" {
  description = "Application/service name"
  type        = string
}

variable "is_system_tests" {
  description = "This service is system tests"
  type        = bool
  default     = false
}
variable "tech_domain_name" {
  description = "Technical domain name"
  type        = string
}

variable "business_domain_name" {
  description = "Business domain name"
  type        = string
}

variable "github_org" {
  description = "GitHub organization name"
  type        = string
  default     = "raiffeisen"
}

variable "github_url" {
  type        = string
  description = "(Required) Github URL e.g. - https://code.rbi.tech"
}

variable "external_service" {
  description = "Is service outside of AVALaunch"
  type        = bool
  default     = false
}
#############################################################

###################### Vault ################################
variable "vault_url" {
  description = "Vault URL e.g. - https://vault.dev.avalaunch.aval"
  type        = string
}

variable "vault_role_name" {
  description = "Vault role name which will used for auth"
  type        = string
  default     = "domain-provisioning-gh-runner"
}

variable "vault_auth_login_path" {
  description = "Vault auth backend path"
  type        = string
  default     = "auth/kubernetes-shared/login"
}

variable "vault_jwt_path" {
  description = "Path where file with jwt token stored"
  type        = string
  default     = "/var/run/secrets/kubernetes.io/serviceaccount/token"
}

variable "vault_skip_tls_verify" {
  description = "Skip tls verify"
  type        = bool
  default     = false
}

variable "vault_kubernetes_backend_path" {
  description = "Vault Kubernetes backend path"
  type        = string
  default     = "kubernetes/"
}

variable "common_vault_url" {
  description = "Common Vault URL e.g. - https://vault.common.avalaunch.aval"
  type        = string
}

variable "common_vault_role_name" {
  description = "Common Vault role name which will used for auth"
  type        = string
  default     = "domain-provisioning-gh-runner"
}

variable "common_vault_auth_login_path" {
  description = "Common Vault auth backend path"
  type        = string
  default     = "auth/kubernetes/login"
}

variable "common_vault_jwt_path" {
  description = "Path where file with jwt token stored"
  type        = string
  default     = "/var/run/secrets/kubernetes.io/serviceaccount/token"
}

variable "common_vault_skip_tls_verify" {
  description = "Skip tls verify"
  type        = bool
  default     = false
}
variable "runner_configs" {
  type = object({
    memory_request           = optional(string, "512Mi")
    memory_limit             = optional(string, "1Gi")
    cpu_request              = optional(string, "100m")
    dind_memory_request      = optional(string, "3Gi")
    dind_memory_limit        = optional(string, "8Gi")
    dind_cpu_request         = optional(string, "2")
    nodeSelector             = optional(string, "compute")
    toleration               = optional(string, "compute")
    minReplicas              = optional(string, "0")
    maxReplicas              = optional(string, "10")
    scaleUpTriggers_duration = optional(string, "5m0s")
  })
  description = "Github runners configuration"
  default     = {}
}

variable "use_service_account" {
  type        = bool
  description = "Whether a runner should have service account attached"
  default     = false
}

variable "common_account_id" {
  type        = string
  description = "Account ID where GH runners are created"
  default     = "597232034831"
}

variable "cicd_role_enabled" {
  type        = bool
  description = "If set to true runner has ua-tf-aws-cicd-role SA attached to the pod"
  default     = false
}

#############################################################

###################### LDAP #################################
variable "ldap_url" {
  description = "Environment"
  type        = string
  default     = "ldaps://aws-ldaps.its.rbua:636"
}

variable "ldap_port" {
  type        = string
  description = "LDAP server port for provider."
  default     = "636"
}

variable "ldap_tls" {
  type        = bool
  description = "Use or no TLS when connection to LDAP server from provider."
  default     = true
}
#############################################################

###################### Kafka ################################
variable "kafka_brokers_list" {
  description = "Name of MSK cluster which service will use"
  type        = list(string)
}

variable "kafka_create_certificate" {
  description = "Switch for kafka certificate creation"
  type        = bool
  default     = false
}

variable "kafka_stream_enabled" {
  description = "Enable kafka stream permissions for the service"
  type        = bool
  default     = false
}

variable "kafka_topics" {
  description = "Topics definitions, include acls management"
  type = map(object({
    replication_factor = optional(string, "2")
    partitions_count   = optional(string, "6")

    config = optional(map(any))

    producers = optional(list(string), [])
    consumers = optional(list(string), [])
  }))
}

variable "consumer_groups" {
  description = "List of consumer groups to create"
  type        = list(string)
  default     = []
}

variable "prefixed_consumer_groups" {
  description = "List of prefixed consumer groups to create"
  type        = list(string)
  default     = []
}

variable "certificate_validity_in_days" {
  description = "How long certificate will be valid in days."
  type        = number
  default     = 395
}

variable "certificate_authority_arns_map" {
  type        = map(string)
  description = "Private CA ARNs(Shared by IT Security on org level)"
}

variable "certificate_path" {
  description = "A key that identifies certificate in vault secret"
  type        = string
  default     = "client_cert_pem"
}

variable "private_key_path" {
  description = "A key that identifies private key in vault secret"
  type        = string
  default     = "client_key_pem"
}
#############################################################

variable "eks_cluster_name" {
  type        = string
  description = "Kubernetes cluster name to get configuration credentials for kubernetes provider"
}

variable "metrics_type" {
  type        = string
  description = "Metric type for HorizontalRunnerAutoscaler"
  default     = "TotalNumberOfQueuedAndInProgressWorkflowRuns"
}

#############################################################

variable "shared_rds_db_accounts" {
  description = "Shared RDS accounts definitions"
  type = map(object({
    role   = optional(string, "reader")
    tables = optional(map(any))
  }))
  default = {}
}

variable "shared_rds_db_create" {
  description = "Is shared RDS should be created"
  type        = bool
  default     = false
}

variable "shared_rds_vault_secret_engine_ttl" {
  type        = number
  description = "The maximum number of seconds to keep a connection alive for"
  default     = 7200
}

#############################################################

###################### Lambda ###############################
variable "is_lambda" {
  description = "Is this Lambda service"
  type        = bool
  default     = false
}

#############################################################

###################### Microfrontend ###############################
variable "is_microfrontend" {
  description = "Is this a microfrontend?"
  type        = bool
  default     = false
}
variable "microfrontend_kong_s3_bucket_arn" {
  description = "Kong s3 bucket arn where microfrontends will be pushed"
  type        = string
  default     = ""
}

variable "microfrontend_kong_s3_bucket_basepath" {
  description = "Base path in s3 buck for microfrontends"
  type        = string
  default     = ""
}

variable "microfrontend_s3_kms_key_arn" {
  description = "Arn of KMS key with which kong s3 encrypted"
  type        = string
  default     = ""
}
variable "microfrontend_github_runner_aws_acc_id" {
  description = "Id of account where github runner deployed "
  type        = string
  default     = ""
}

variable "aws_tags" {
  description = "Tags for AWS resources created by module"
  type        = map(string)
  default     = {}
}

variable "sentry_projects" {
  type = list(object({
    name              = string
    platform          = string
    default_key       = optional(bool, true)
    default_rules     = optional(bool, true)
    digests_max_delay = optional(number, 1800)
    digests_min_delay = optional(number, 300)
    resolve_age       = optional(number, 720)
  }))
  default     = []
  description = "Varieble for create sentry projects"
}

variable "country_code" {
  type        = string
  description = "The code of country"
  default     = "ua"
}

variable "sentry_enabled" {
  type        = bool
  description = "Whether sentry is enabled"
  default     = true
}
