# Basic VPC Example
# Single-region VPC with two subnets, no secondary ranges and no flow logs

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
  network_name = "vpc-basic-example"

  subnets = {
    "web" = {
      region        = "europe-west1"
      ip_cidr_range = "10.0.1.0/24"
    }

    "app" = {
      region        = "europe-west1"
      ip_cidr_range = "10.0.2.0/24"
    }
  }
}

output "network_id" {
  value = module.vpc_network.network_id
}

output "subnet_ids" {
  value = module.vpc_network.subnet_ids
}
