resource "cloudflare_ruleset" "rulesets" {
  for_each = var.rulesets

  kind        = each.value.kind
  name        = each.value.name
  phase       = each.value.phase
  account_id  = each.value.account_id
  description = each.value.description
  rules       = each.value.rules
  zone_id     = each.value.zone_id
}

