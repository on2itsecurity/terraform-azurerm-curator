variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "auth_code" {
  description = "Curator auth code from the AUXO Portal"
  type        = string
  sensitive   = true
}

variable "nsg_allow_ips" {
  description = "Additional IP ranges allowed inbound access"
  type        = list(string)
  default     = []
}
