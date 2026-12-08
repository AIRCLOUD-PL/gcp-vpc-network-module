# Complete VPC Example
# Multi-region VPC: one subnet with GKE-style secondary ranges (pods/services),
# another subnet with flow logs enabled

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.0"
    }
  }
}

provider "google" {
  project = "example-project"
}

module "vpc_network" {
  source = "../../"

  project_id   = "example-project"
  network_name = "vpc-complete-example"
  routing_mode = "GLOBAL"

  subnets = {
    "gke" = {
      region        = "europe-west1"
      ip_cidr_range = "10.10.0.0/20"

      secondary_ip_ranges = [
        {
          range_name    = "gke-pods"
          ip_cidr_range = "10.20.0.0/16"
        },
        {
          range_name    = "gke-services"
          ip_cidr_range = "10.30.0.0/20"
        }
      ]
    }

    "monitored" = {
      region           = "us-central1"
      ip_cidr_range    = "10.40.0.0/24"
      enable_flow_logs = true
    }
  }
}

output "network_id" {
  value = module.vpc_network.network_id
}

output "subnet_ids" {
  value = module.vpc_network.subnet_ids
}

output "subnet_self_links" {
  value = module.vpc_network.subnet_self_links
}
