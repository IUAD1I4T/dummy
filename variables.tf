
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

variable "github_organization" {
  description = "GitHub organization name"
  type        = string
  default     = "raiffeisen"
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
  default     = "auth/kubernetes-common/login"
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

variable "github_runner" {
  type = object({

    minReplicas = optional(string, "0")
    maxReplicas = optional(string, "10")

    node_pool  = optional(string, "compute")
    toleration = optional(string, "compute")

    ## How long runner can be free(without jobs), before scaledown.
    scaleUpDuration = optional(string, "5m0s")

    dockerdContainerResources = optional(object({

      requests = optional(object({
        cpu    = optional(string, "2")
        memory = optional(string, "3Gi")
      }), {})

      limits = optional(object({
        cpu    = optional(string, "4")
        memory = optional(string, "8Gi")
      }), {})

    }))

    resources = optional(object({

      requests = optional(object({
        cpu    = optional(string, "100m")
        memory = optional(string, "512Mi")
      }), {})

      limits = optional(object({
        cpu    = optional(string, "500m")
        memory = optional(string, "1Gi")
      }), {})

    }))
  })

  default = {}
}

#############################################################

###################### LDAP #################################
variable "ldap_url" {
  description = "Environment"
  type        = string
  default     = "ldaps://aws-ldaps.its.rbua:636"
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

variable "write_topics" {
  description = "{Temporary} List of topics where created certificate has write access. Must be deleted after deprication old provisioning"
  type        = list(string)
  default     = []
}

variable "read_topics" {
  description = "{Temporary} List of topics where created certificate has read access. Must be deleted after deprication old provisioning"
  type        = list(string)
  default     = []
}

variable "certificate_validity_in_days" {
  description = "How long certificate will be valid in days."
  type        = number
  default     = 395
}

variable "certificate_authority_arn" {
  type        = string
  description = "Private CA ARN(Shared by IT Security on org level)"
  default     = ""
}

variable "certificate_authority_arns_map" {
  type        = map(string)
  description = "Private CA ARNs(Shared by IT Security on org level)"
}

variable "certificate_path" {
  description = "A key that identifies certificate in vault secret"
  type        = string
  default     = "certificate"
}

variable "private_key_path" {
  description = "A key that identifies private key in vault secret"
  type        = string
  default     = "key"
}
#############################################################

variable "eks_cluster_name" {
  type        = string
  description = "Kubernetes cluster name to get configuration credentials for kubernetes provider"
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

#############################################################

###################### Lambda ###############################
variable "is_lambda" {
  description = "Is this Lambda service"
  type        = bool
  default     = false
}

variable "lambda_s3_bucket_create" {
  description = "Wether to create S3 bucket for function code. If false module expect you to define name of existing S3 bucket"
  type        = bool
  default     = true
}

variable "lambda_s3_bucket_name" {
  description = "S3 bucket name"
  type        = string
  default     = null
}

variable "lambda_name" {
  description = "Lambda function name"
  type        = string
  default     = null
}

variable "lambda_description" {
  description = "Lambda function description"
  type        = string
  default     = null
}

variable "lambda_iam_role_arn" {
  description = "IAM role arn to attach to Lambda"
  type        = string
  default     = null
}

variable "lambda_kms_key_arn" {
  description = "KMS key arn to attach to Lambda"
  type        = string
  default     = null
}

variable "lambda_architectures" {
  description = "Instruction set architecture for your Lambda function. Valid values are x86_64 and arm64. Default is x86_64. Removing this attribute, function's architecture stay the same."
  type        = list(string)
  default     = ["x86_64"]
}

variable "lambda_handler" {
  description = "Function entrypoint in your code"
  type        = string
  default     = null
}

variable "lambda_memory_size" {
  description = "Amount of memory in MB your Lambda Function can use at runtime. Defaults to 128"
  type        = number
  default     = 128
}

variable "lambda_reserved_concurrent_executions" {
  description = "Amount of reserved concurrent executions for this lambda function. A value of 0 disables lambda from being triggered and -1 removes any concurrency limitations. Defaults to Unreserved Concurrency Limits -1"
  type        = number
  default     = -1
}

variable "lambda_runtime" {
  description = "Identifier of the function's runtime"
  type        = string
  default     = null
}

variable "lambda_layers" {
  description = "List of Lambda Layer Version ARNs (maximum of 5) to attach to your Lambda Function"
  type        = list(string)
  default     = null
}

variable "lambda_timeout" {
  description = "The amount of time your Lambda Function has to run in seconds"
  type        = number
  default     = 3
}

variable "lambda_environment_variables" {
  description = "Map of environment variables that are accessible from the function code during execution"
  type        = map(string)
  default     = {}
}

variable "lambda_event_source_mapping" {
  description = "Map of event source mapping"

  type = map(object({
    event_source_arn                   = optional(string, null)
    batch_size                         = optional(number, null)
    maximum_batching_window_in_seconds = optional(number, null)
    enabled                            = optional(bool, true)
    starting_position                  = optional(string, null)
    starting_position_timestamp        = optional(string, null)
    parallelization_factor             = optional(number, null)
    maximum_retry_attempts             = optional(number, null)
    maximum_record_age_in_seconds      = optional(number, null)
    bisect_batch_on_function_error     = optional(bool, null)
    topics                             = optional(list(string), null)
    queues                             = optional(list(string), null)
    function_response_types            = optional(list(string), null)

    filter_criteria = optional(list(any))
  }))
}

variable "lambda_allowed_triggers" {
  description = "Map of allowed triggers to create Lambda permissions"
  type = map(object({
    statement_id = optional(string, null)
    principal    = optional(string, null)
    source_arn   = optional(string, null)
  }))
}

variable "common_aws_account_id" {
  description = "AWS account id of common account"
  type        = string
}

variable "aws_tags" {
  description = "Tags for AWS resources created by module"
  type        = map(string)
  default     = {}
}
