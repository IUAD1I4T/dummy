module "sentry" {
  count           = var.sentry_create_projects ? 1 : 0
  source          = "git::https://code.rbi.tech/raiffeisen/ua-tf-sentry.git?ref=AVALAUNCH-5362-5"
  environment     = var.environment
  domain          = var.business_domain_name
  tech_domain     = var.tech_domain_name
  sentry_projects = var.sentry_projects
}