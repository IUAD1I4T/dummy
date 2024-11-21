module "kafka_certificate" {
  #checkov:skip=CKV_TF_1:Ensure Terraform module sources use a commit hash
  source = "git::https://code.rbi.tech/raiffeisen/ua-tf-kafka-certificates.git?ref=v1.5.0"
  count  = var.kafka_create_certificate ? 1 : 0

  ## Service or user name.
  common_name = local.common_name

  #checkov:skip=CKV_SECRET_6:It is not a secret.
  vault_secret_path            = "secret/msk/${var.environment}/${local.tech_domain_name}/${var.service_name}"
  certificate_authority_arn    = local.pca_arn
  certificate_validity_in_days = var.certificate_validity_in_days
}

module "kafka_topic" {
  #checkov:skip=CKV_TF_1:Ensure Terraform module sources use a commit hash
  source   = "git::https://code.rbi.tech/raiffeisen/ua-tf-kafka-topics.git?ref=v2.2.0"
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

resource "kafka_acl" "kafka_stream" {
  count                        = var.kafka_create_certificate && var.kafka_stream_enabled ? 1 : 0
  resource_type                = "Topic"
  resource_name                = "${local.common_name}-"
  resource_pattern_type_filter = "Prefixed"
  acl_principal                = "User:CN=${local.common_name}"
  acl_host                     = "*"
  acl_operation                = "All"
  acl_permission_type          = "Allow"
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
  for_each = toset(var.consumer_groups)

  resource_name       = each.value
  resource_type       = "Group"
  acl_principal       = "User:CN=${local.common_name}"
  acl_host            = "*"
  acl_operation       = "Read"
  acl_permission_type = "Allow"
}

resource "kafka_acl" "group_describe" {
  for_each = toset(var.consumer_groups)

  resource_name       = each.value
  resource_type       = "Group"
  acl_principal       = "User:CN=${local.common_name}"
  acl_host            = "*"
  acl_operation       = "Describe"
  acl_permission_type = "Allow"
}

resource "kafka_acl" "feature_group_read" {
  count                        = var.kafka_create_certificate ? 1 : 0
  resource_name                = "${var.service_name}-feature-${var.environment}-"
  resource_pattern_type_filter = "Prefixed"
  resource_type                = "Group"
  acl_principal                = "User:CN=${local.common_name}"
  acl_host                     = "*"
  acl_operation                = "Read"
  acl_permission_type          = "Allow"
}

resource "kafka_acl" "feature_group_describe" {
  count                        = var.kafka_create_certificate ? 1 : 0
  resource_name                = "${var.service_name}-feature-${var.environment}-"
  resource_pattern_type_filter = "Prefixed"
  resource_type                = "Group"
  acl_principal                = "User:CN=${local.common_name}"
  acl_host                     = "*"
  acl_operation                = "Describe"
  acl_permission_type          = "Allow"
}

resource "kafka_acl" "prefixed_group_describe" {
  for_each = toset(var.prefixed_consumer_groups)

  resource_name                = "${each.value}-"
  resource_pattern_type_filter = "Prefixed"
  resource_type                = "Group"
  acl_principal                = "User:CN=${local.common_name}"
  acl_host                     = "*"
  acl_operation                = "Describe"
  acl_permission_type          = "Allow"
}

resource "kafka_acl" "prefixed_group_read" {
  for_each = toset(var.prefixed_consumer_groups)

  resource_name                = "${each.value}-"
  resource_pattern_type_filter = "Prefixed"
  resource_type                = "Group"
  acl_principal                = "User:CN=${local.common_name}"
  acl_host                     = "*"
  acl_operation                = "Read"
  acl_permission_type          = "Allow"
}
