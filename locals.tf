locals {
  common_name = "${var.service_name}-${var.environment}"

  tech_domain_name = var.external_service ? "external" : var.tech_domain_name

  ## Because "read" and "write" acls needs "describe" we delete duplicated describes acls to prevent deletion issues. 
  describe_to_topic_mapping = merge(
    { for topic in var.read_topics : "${topic}-describe" => topic },
  { for topic in var.write_topics : "${topic}-describe" => topic })
}
