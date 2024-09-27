module "getport-service" {
  source = "git::https://code.rbi.tech/raiffeisen/ua-tf-aws-cloudops-getport.git//entities?ref=v2.3.1"
  entity = {
    "service" = {
      blueprint  = "service"
      identifier = local.getport_service_name
      title      = var.service_name
      properties = {
        string_props = {
          "environment" = var.environment
        }
      }
      relations = {
        single_relations = {
          "tech_domain" = local.getport_tech_domain_name

        }
      }
    }
  }
}
