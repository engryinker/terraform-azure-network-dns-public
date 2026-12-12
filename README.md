# terraform-azure-network-dns-public

Org-standard Terraform wrapper for: **public DNS zones**.

Deploys into an existing resource group (passed in via `resource_group_name` / `location`) -- this module does not create the resource group itself.

## Tagging

Tags come from [terraform-azure-tags](https://github.com/engryinker/terraform-azure-tags): `env`, `owner`, `costCenter`, `workload`, `managedBy`, plus `recommended_tags` and `additional_tags`. An entry's own `tags` are merged in; the org tags win on conflicting keys. Zone names are DNS domain names, so they're not generated: `name`/`domain_name` stays required.

## Usage

```hcl
module "network-dns-public" {
  source = "git::https://github.com/engryinker/terraform-azure-network-dns-public.git?ref=v2.0.0"

  resource_group_name = "rg-payments-prod-eus-001"
  location            = "eastus"

  # Naming and tagging
  workload    = "payments"
  env         = "prod"
  owner       = "cloud-ops@copeland.com"
  cost_center = "CC-7200"

  dns_zones = { /* ... */ }
}
```

See [`examples/basic`](examples/basic) for a minimal runnable (zero-instance) example.

## Inputs

Module-level inputs:

| Name | Type | Required | Notes |
| --- | --- | --- | --- |
| `resource_group_name` | `string` | yes | Existing resource group to deploy into. |
| `location` | `string` | yes | Azure region; also the `<region>` name segment (approved regions only). |
| `workload` | `string` | yes | `<workload>` name segment and `workload` tag. Lowercase alphanumeric, max 12 chars. |
| `env` | `string` | yes | `dev` \| `test` \| `staging` \| `prod`. |
| `owner` | `string` | yes | `owner` tag: email, e.g. `cloud-ops@copeland.com`. |
| `cost_center` | `string` | yes | `costCenter` tag: `CC-NNNN`. |
| `instance` | `number` | no | Default `<instance>` segment, `1` (`001`). |
| `managed_by` | `string` | no | `managedBy` tag, default `terraform`. |
| `recommended_tags` | `object` | no | `project`, `data_classification`, `criticality`, `expiry_date`, `support_contact`, `backup_policy`. |
| `additional_tags` | `map(string)` | no | Extra tags; can't override the org tags. |
| `enable_telemetry` | `bool` | no | AVM telemetry, default `true`. |

Each each map variable below mirrors its upstream AVM module's inputs 1:1 (fields typed `any` carry complex nested upstream schemas -- see the linked module docs):

### `dns_zones` (public DNS zones)

Wraps [Azure/avm-res-network-dnszone/azurerm](https://registry.terraform.io/modules/Azure/avm-res-network-dnszone/azurerm/0.2.1) v0.2.1.

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | Resource name. |
| `cname_records` | `any` | no |  |
| `srv_records` | `any` | no |  |
| `a_records` | `any` | no |  |
| `aaaa_records` | `any` | no |  |
| `caa_records` | `any` | no |  |
| `mx_records` | `any` | no |  |
| `ns_records` | `any` | no |  |
| `ptr_records` | `any` | no |  |
| `txt_records` | `any` | no |  |
| `tags` | `map(string)` | no | Extra tags for this entry, merged with the org tags (org tags win). |
| `enable_telemetry` | `bool` | no | Overrides the module-level `enable_telemetry` for this entry only. |

## Outputs

- `dns_zones` -- map (same keys as the input) of every output from each created public DNS zones.
