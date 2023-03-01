terraform {
  required_version = "~> 1.3.0"
  required_providers {
    # ldap = {
    #   source  = "trevex/ldap"
    #   version = "0.5.4"
    # }
    vault = {
      source  = "hashicorp/vault"
      version = "~> 3.8.0"
    }
    kafka = {
      source  = "Mongey/kafka"
      version = "0.5.1"
    }
  }
}