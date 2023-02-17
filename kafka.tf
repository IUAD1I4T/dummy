module "kafka_certificate" {
  count  = var.kafka_create_certificate ? 1 : 0
  source = "git::https://code.rbi.tech/raiffeisen/ua-tf-kafka-certificates.git?ref=v1.1.0"

  ## Service or user name.
  common_name = local.common_name

  #checkov:skip=CKV_SECRET_6:It is not a secret.
  vault_secret_path = "secret/msk/${var.environment}/${var.tech_domain_name}/${var.service_name}"
}

module "kafka_topic" {
  source   = "git::https://code.rbi.tech/raiffeisen/ua-tf-kafka-topics.git?ref=v1.0.0"
  for_each = var.kafka_topics

  ## Topic name
  name = each.key
  ## Topic replication factor.
  replication_factor = each.value.replication_factor

  ## Topic partitions count.
  partitions_count = each.value.partitions_count

  ## Topic configuration.
  config = each.value.config

  producers = each.value.producers
  consumers = each.value.consumers
}

## Default ACLs 
resource "kafka_acl" "cluster_describe" {
  count               = var.kafka_create_certificate ? 1 : 0
  resource_name       = "kafka-cluster"
  resource_type       = "Cluster"
  acl_principal       = "User:CN=${local.common_name}"
  acl_host            = "*"
  acl_operation       = "Describe"
  acl_permission_type = "Allow"
}

resource "kafka_acl" "cluster_idempotent_write" {
  count               = var.kafka_create_certificate ? 1 : 0
  resource_name       = "kafka-cluster"
  resource_type       = "Cluster"
  acl_principal       = "User:CN=${local.common_name}"
  acl_host            = "*"
  acl_operation       = "IdempotentWrite"
  acl_permission_type = "Allow"
}

resource "kafka_acl" "group_read" {
  count               = var.kafka_create_certificate ? 1 : 0
  resource_name       = local.common_name
  resource_type       = "Group"
  acl_principal       = "User:CN=${local.common_name}"
  acl_host            = "*"
  acl_operation       = "Read"
  acl_permission_type = "Allow"
}

resource "kafka_acl" "group_describe" {
  count               = var.kafka_create_certificate ? 1 : 0
  resource_name       = local.common_name
  resource_type       = "Group"
  acl_principal       = "User:CN=${local.common_name}"
  acl_host            = "*"
  acl_operation       = "Describe"
  acl_permission_type = "Allow"
}

resource "kafka_acl" "group_write" {
  count               = var.kafka_create_certificate ? 1 : 0
  resource_name       = local.common_name
  resource_type       = "Group"
  acl_principal       = "User:CN=${local.common_name}"
  acl_host            = "*"
  acl_operation       = "Write"
  acl_permission_type = "Allow"
}