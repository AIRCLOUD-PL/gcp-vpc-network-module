# GCP VPC Network Module
# Creates a VPC network with explicitly managed subnets (no auto-created subnetworks)

# VPC Network
resource "google_compute_network" "this" {
  name    = var.network_name
  project = var.project_id

  # Subnets are explicitly managed by this module
  auto_create_subnetworks = false

  routing_mode = var.routing_mode
  mtu          = var.mtu
}

# Subnets
resource "google_compute_subnetwork" "this" {
  for_each = var.subnets

  name    = each.key
  project = var.project_id
  network = google_compute_network.this.id

  region        = each.value.region
  ip_cidr_range = each.value.ip_cidr_range

  private_ip_google_access = each.value.private_ip_google_access

  dynamic "secondary_ip_range" {
    for_each = each.value.secondary_ip_ranges
    content {
      range_name    = secondary_ip_range.value.range_name
      ip_cidr_range = secondary_ip_range.value.ip_cidr_range
    }
  }

  dynamic "log_config" {
    for_each = each.value.enable_flow_logs ? [1] : []
    content {
      aggregation_interval = "INTERVAL_5_SEC"
      flow_sampling        = 0.5
      metadata             = "INCLUDE_ALL_METADATA"
    }
  }
}
