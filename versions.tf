terraform {
  required_providers {
    cloudflare = {
      source  = "opentofu/cloudflare"
      version = "5.30.0"
    }
  }
}

provider "cloudflare" {}
