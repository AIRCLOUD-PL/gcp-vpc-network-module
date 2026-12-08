<p align="center">
  <a href="https://aircloud.com.pl"><img src=".github/assets/banner.png" alt="AIRCLOUD: DevOps, cloud and AI engineering" width="100%"></a>
</p>

# gcp-vpc-network-module

**GCP VPC network Terraform module — parameterised, google 8.x, CI-validated.**

[![CI](https://github.com/AIRCLOUD-PL/gcp-vpc-network-module/actions/workflows/ci.yml/badge.svg)](https://github.com/AIRCLOUD-PL/gcp-vpc-network-module/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/AIRCLOUD-PL/gcp-vpc-network-module?sort=semver)](https://github.com/AIRCLOUD-PL/gcp-vpc-network-module/releases)

This Terraform module creates a GCP VPC network with explicitly managed, per-region subnets — the GCP equivalent of [`azure-virtual-network-module`](https://github.com/AIRCLOUD-PL/azure-virtual-network-module).

## Features

- **Custom-Mode VPC**: `auto_create_subnetworks` is always disabled, so address space is explicitly reviewed per subnet
- **Multi-Region Subnets**: Any number of regional subnets, each with its own CIDR range
- **Private Google Access**: Enabled by default on every subnet
- **Secondary IP Ranges**: GKE-style pod/service secondary ranges per subnet
- **VPC Flow Logs**: Optional, per-subnet flow log configuration
- **Enterprise Ready**: Pinned provider version, parameterised routing mode and MTU

## Usage

Pin the module to a release tag:

```hcl
module "vpc_network" {
  source = "git::https://github.com/AIRCLOUD-PL/gcp-vpc-network-module.git?ref=v1.0.0"

  project_id   = "..."
  network_name = "..."

  subnets = {
    "default" = {
      region        = "europe-west1"
      ip_cidr_range = "10.0.1.0/24"
    }
  }
}
```

All inputs and outputs are listed in the generated reference below ([Inputs](#inputs), [Outputs](#outputs)). Worked examples live in [`examples/`](examples/).

```hcl
module "vpc_network" {
  source = "git::https://github.com/AIRCLOUD-PL/gcp-vpc-network-module.git?ref=v1.0.0"

  project_id   = "my-gcp-project"
  network_name = "vpc-prod"
  routing_mode = "GLOBAL"

  subnets = {
    "gke" = {
      region        = "europe-west1"
      ip_cidr_range = "10.10.0.0/20"

      secondary_ip_ranges = [
        { range_name = "gke-pods", ip_cidr_range = "10.20.0.0/16" },
        { range_name = "gke-services", ip_cidr_range = "10.30.0.0/20" }
      ]
    }

    "monitored" = {
      region           = "us-central1"
      ip_cidr_range    = "10.40.0.0/24"
      enable_flow_logs = true
    }
  }
}
```

## Security Features

- **Explicit Subnetworks**: No implicitly auto-created subnets — every CIDR range is reviewed and declared
- **Private Google Access**: Defaults to `true`, so workloads without external IPs can still reach Google APIs
- **Flow Logs**: Optional per-subnet VPC Flow Logs for traffic visibility and incident investigation
- **No Implicit Firewalling**: This module creates no firewall rules or default routes beyond what the network requires

## Examples

See the [examples](./examples/) directory for complete usage examples:

- [Basic VPC](./examples/basic-vpc/) — single-region VPC with two subnets
- [Complete VPC](./examples/complete-vpc/) — multi-region VPC with GKE secondary ranges and flow logs

## Contributing

Please read our [contributing guidelines](CONTRIBUTING.md) before submitting pull requests.

## License

This module is licensed under the MIT License. See [LICENSE](LICENSE) for details.

## Reference

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_google"></a> [google](#requirement\_google) | ~> 8.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | 8.12.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [google_compute_network.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_network) | resource |
| [google_compute_subnetwork.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_subnetwork) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_mtu"></a> [mtu](#input\_mtu) | Maximum transmission unit in bytes for the VPC network | `number` | `1460` | no |
| <a name="input_network_name"></a> [network\_name](#input\_network\_name) | Name of the VPC network | `string` | n/a | yes |
| <a name="input_project_id"></a> [project\_id](#input\_project\_id) | ID of the GCP project where the network and subnets will be created | `string` | n/a | yes |
| <a name="input_routing_mode"></a> [routing\_mode](#input\_routing\_mode) | Network-wide routing mode: REGIONAL or GLOBAL | `string` | `"REGIONAL"` | no |
| <a name="input_subnets"></a> [subnets](#input\_subnets) | Map of subnets to create, keyed by logical subnet name | <pre>map(object({<br/>    region                   = string<br/>    ip_cidr_range            = string<br/>    private_ip_google_access = optional(bool, true)<br/>    secondary_ip_ranges = optional(list(object({<br/>      range_name    = string<br/>      ip_cidr_range = string<br/>    })), [])<br/>    enable_flow_logs = optional(bool, false)<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_network_id"></a> [network\_id](#output\_network\_id) | The ID of the VPC network |
| <a name="output_network_self_link"></a> [network\_self\_link](#output\_network\_self\_link) | The self-link of the VPC network |
| <a name="output_subnet_ids"></a> [subnet\_ids](#output\_subnet\_ids) | Map of subnet names to their IDs |
| <a name="output_subnet_self_links"></a> [subnet\_self\_links](#output\_subnet\_self\_links) | Map of subnet names to their self-links |
<!-- END_TF_DOCS -->

---

## Part of the AIRCLOUD Terraform module catalog

Browse all modules with usage snippets in the [module catalog](https://aircloud-pl.github.io/) or on [github.com/AIRCLOUD-PL](https://github.com/AIRCLOUD-PL). Built and maintained by [AIRCLOUD](https://aircloud.com.pl): DevOps, cloud and AI engineering. Need a hand with GCP landing zones or platform engineering? See [aircloud.com.pl/consulting](https://aircloud.com.pl/consulting).
