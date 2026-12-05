resource "cloudflare_worker_route" "route" {
  for_each = {
    for route in var.worker_routes :
    route.pattern => route
  }
  zone_id     = var.cloudflare_zone_id
  pattern     = each.value.pattern
  script_name = each.value.script_name
}
