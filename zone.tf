resource "cloudflare_zone" "medea_systems" {
  account = {
    id = var.cloudflare_account_id
  }
  name = "medea.systems"
  type = "full"
}

# The apex is served by a Worker. The custom domain creates and owns the DNS
# record + certificate, so the apex must NOT appear in the records below.
resource "cloudflare_workers_custom_domain" "medea_systems_root" {
  account_id = var.cloudflare_account_id
  zone_id    = cloudflare_zone.medea_systems.id
  hostname   = "medea.systems"
  service    = var.medea_systems_root_worker
}

locals {
  # Keyed by a stable identifier so resource addresses don't shift when
  # records are added or removed.
  medea_systems_records = {
    www = {
      name    = "www.medea.systems"
      type    = "A"
      content = "192.0.2.1" # dummy IP; traffic is handled by a redirect rule
      proxied = true
    }
  }
}

resource "cloudflare_dns_record" "medea_systems" {
  for_each = local.medea_systems_records

  zone_id = cloudflare_zone.medea_systems.id
  name    = each.value.name
  type    = each.value.type
  content = each.value.content
  proxied = try(each.value.proxied, false)
  # Proxied records must use automatic TTL (1).
  ttl = try(each.value.proxied, false) ? 1 : try(each.value.ttl, 3600)
}

import {
  to = cloudflare_zone.medea_systems
  id = "7710375aab63509dfeee8a1ae5c83a39"
}

import {
  to = cloudflare_dns_record.medea_systems["www"]
  id = "7710375aab63509dfeee8a1ae5c83a39/568944967f175c454a2a0088b6e6e82b"
}

import {
  to = cloudflare_workers_custom_domain.medea_systems_root
  id = "${var.cloudflare_account_id}/f0f562be30ebe71ddc8ce53aabcdf0789412c35b"
}
