### This is temporary approach to provide access to kafka topics which was created by old service-provisioner.
## Must be deleted after full migration from old provisioner!

resource "kafka_acl" "describe" {
  for_each = var.v1_provisioning_compatibility ? local.describe_to_topic_mapping : {}

  resource_name       = each.value
  resource_type       = "Topic"
  acl_principal       = "User:CN=${local.common_name}"
  acl_host            = "*"
  acl_operation       = "Describe"
  acl_permission_type = "Allow"
}

resource "kafka_acl" "read" {
  for_each = var.v1_provisioning_compatibility ? toset(var.read_topics) : []

  resource_name       = each.value
  resource_type       = "Topic"
  acl_principal       = "User:CN=${local.common_name}"
  acl_host            = "*"
  acl_operation       = "Read"
  acl_permission_type = "Allow"
}

resource "kafka_acl" "write" {
  for_each = var.v1_provisioning_compatibility ? toset(var.write_topics) : []

  resource_name       = each.value
  resource_type       = "Topic"
  acl_principal       = "User:CN=${local.common_name}"
  acl_host            = "*"
  acl_operation       = "Write"
  acl_permission_type = "Allow"
}
