terraform {
  required_version = "~> 1.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.13.1"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.4"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.23.0"
    }
    ldap = {
      source  = "trevex/ldap"
      version = "0.5.4"
    }
    ldap-groups = {
      source  = "Ouest-France/ldap"
      version = ">= 0.8"
    }
    vault = {
      source  = "hashicorp/vault"
      version = ">= 3.8.0"
    }
    kafka = {
      source  = "Mongey/kafka"
      version = "0.5.1"
    }
    postgresql = {
      source  = "cyrilgdn/postgresql"
      version = "1.19.0"
    }
    github = {
      source  = "integrations/github"
      version = "~> 5.11"
    }
    sentry = {
      source  = "jianyuan/sentry"
      version = ">= 0.13.1"
    }
    port = {
      source  = "port-labs/port-labs"
      version = "~> 2.0.0"
    }
  }
}
