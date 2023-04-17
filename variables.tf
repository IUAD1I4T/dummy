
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
#############################################################

variable "eks_cluster_name" {
  type        = string
  description = "Kubernetes cluster name to get configuration credentials for kubernetes provider"
}