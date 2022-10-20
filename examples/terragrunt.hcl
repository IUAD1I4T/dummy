include {
  path = find_in_parent_folders()
}

terraform {
  source = "git::https://code.rbi.tech/raiffeisen/ua-tf-crossplane.git?ref=AVALAUNCH-3700"
}

inputs = {
  vault_url           = "https://vault.dev.avalaunch.aval"

  environment         = "dev"
  service_name        = "example-service"
  tech_domain_name    = "example-domain"
  
}