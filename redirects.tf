import {
  to = cloudflare_ruleset.medea_systems_redirects
  id = "zones/7710375aab63509dfeee8a1ae5c83a39/b8341abc93124600bc3c2894e7aba37d"
}

resource "cloudflare_ruleset" "medea_systems_redirects" {
  zone_id = cloudflare_zone.medea_systems.id
  name    = "default"
  kind    = "zone"
  phase   = "http_request_dynamic_redirect"

  rules = [
    {
      ref         = "www_to_root"
      description = "Redirect from WWW to root"
      expression  = "(http.request.full_uri wildcard r\"https://www.*\")"
      action      = "redirect"
      action_parameters = {
        from_value = {
          status_code = 301
          target_url = {
            expression = "wildcard_replace(http.request.full_uri, r\"https://www.*\", r\"https://$${1}\")"
          }
          preserve_query_string = false
        }
      }
    },
  ]
}
