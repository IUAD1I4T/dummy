locals {
  ### Render vault springboot secret from template
  template_dummy_vault_secret = templatefile(
    "${path.module}/templates/dummy-vault-secret.json.tpl",
    {
      key   = "Reason"
      value = "Created to keep path"
    }
  )
}