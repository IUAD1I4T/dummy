
###################### Vault variables ######################
variable "vault_url" {
  description = "Vault URL e.g. - https://vault.dev.avalaunch.aval"
  type        = string
}

variable "vault_kubernetes_backend_path" {
  description = "Vault kubernetes backend path"
  type        = string
  default     = "kubernetes/"
}
#############################################################

###################### Service variables ####################
variable "environment" {
  description = "Environment"
  type        = string
}

variable "service_name" {
  description = "Application/service name"
  type        = string
}

variable "tech_domain_name" {
  description = "Technical domain name"
  type        = string
}
#############################################################