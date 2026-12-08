variable "project_id" {
  description = "ID of the GCP project where the network and subnets will be created"
  type        = string
}

variable "network_name" {
  description = "Name of the VPC network"
  type        = string
}

variable "routing_mode" {
  description = "Network-wide routing mode: REGIONAL or GLOBAL"
  type        = string
  default     = "REGIONAL"
  validation {
    condition     = contains(["REGIONAL", "GLOBAL"], var.routing_mode)
    error_message = "Routing mode must be REGIONAL or GLOBAL."
  }
}

variable "mtu" {
  description = "Maximum transmission unit in bytes for the VPC network"
  type        = number
  default     = 1460
}

variable "subnets" {
  description = "Map of subnets to create, keyed by logical subnet name"
  type = map(object({
    region                   = string
    ip_cidr_range            = string
    private_ip_google_access = optional(bool, true)
    secondary_ip_ranges = optional(list(object({
      range_name    = string
      ip_cidr_range = string
    })), [])
    enable_flow_logs = optional(bool, false)
  }))
}
