include {
  path = find_in_parent_folders()
}

terraform {
  source = "git::https://code.rbi.tech/raiffeisen/ua-tf-crossplane.git?ref=AVALAUNCH-3700"
}

inputs = {
  vault_url           = "https://vault.dev.avalaunch.aval"

  environment         = "dev"
  service_name        = "example"
  tech_domain_name    = "example-domain"

  ## Kafka brokers list
  kafka_brokers_list = ["b-1.avalaunch-dev-eu-ce.nm26ce.c6.kafka.eu-central-1.amazonaws.com:9094"]

  ## LDAP credentials
  bind_user = "user"
  bind_password = "password"

  # create database in shared RDS
  shared_rds_db_create = true

  # create accounts for exteral services in shared RDS and grant them roles (admin or reader (by default - reader))
  # credentials for these account will be placed in vault "secret/service-internal-secrets/ENV/TECH_DOMAIN/SERVICE_NAME/shared-rds-accounts"
  shared_rds_db_accounts = {
    # account named "account1" will be created and role "admin" will be granted
    "account1" = {
      role = "admin"
    }

    # account named "account2" will be created and default role "reader" will be granted
    "account2" = {
    }
  }
  
  kafka_create_certificate = true

  kafka_topics = { 
      ## Topic name
      example-topic = {
          ## Common/services/principal names defined in certificate with write acess to topic
          producers = ["example-dev"] 
          ## Common/services/principal names defined in certificate with read acess to topic
          ## Format <service-name>-service-<environment
          config = {
              "retention.ms"              = "604800000"
              "cleanup.policy"            = "delete"
              "segment.bytes"             = "1073741824"
              "segment.ms"                = "604800000"
              "min.cleanable.dirty.ratio" = "0.5"
          }
          consumers = ["example-1-dev", "example-2-dev"] 
      }
      ## Topic name
      example-topic-1 = {
          ## Non default replication_facttor value
          replication_factor = 1
          ## Some custom topic configuration
          config = {
              "compression.type" = "producer"
          }
          ## Common/services/principal names defined in certificate with write acess to topic
          producers = ["example-3-dev"]
          ## Common/services/principal names defined in certificate with read acess to topic
          consumers = ["example-2-dev"]
      }
  
}
}