variable "cloudflare_account_id" {
  description = "The Cloudflare account ID to use for the zone."
  type        = string
  default     = "ed5915aec498ccacd7aeb00be63ace2d"
}

variable "medea_systems_root_worker" {
  description = "Name of the Worker serving the medea.systems apex."
  type        = string
  default     = "medea-web"
}
