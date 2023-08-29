terraform {
  required_version = "~> 1.3.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.4.3"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.23.0"
    }
    elasticsearch = {
      source  = "phillbaker/elasticsearch"
      version = "~> 2.0.0"
    }
    ldap = {
      source  = "trevex/ldap"
      version = "0.5.4"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "~> 3.8.0"
    }
    kafka = {
      source  = "Mongey/kafka"
      version = "0.5.1"
    }
    postgresql = {
      source  = "cyrilgdn/postgresql"
      version = "1.19.0"
    }
  }
}