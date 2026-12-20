variable "cloudflare_api_token" {
  type        = string
  description = "Cloudflare API Key"
}

variable "cloudflare_zone_id" {
  type        = string
  description = "Cloudflare Zone ID"
}

variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare account ID, which Pages projects belong to"
}
